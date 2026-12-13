import Mathlib

/-- Lists of a given length with entries between one and the given bound. -/
def ballantinePartLists (bound : ℕ) : ℕ → Finset (List ℕ)
  | 0 => {[]}
  | length + 1 =>
      (Finset.Icc 1 bound).biUnion fun part =>
        (ballantinePartLists bound length).image (List.cons part)

/-- The partitions of a weight, written as weakly decreasing lists. -/
def ballantinePartitions (weight : ℕ) : Finset (List ℕ) :=
  ((Finset.range (weight + 1)).biUnion (ballantinePartLists weight)).filter
    fun parts => parts.sum = weight ∧ List.Pairwise (fun a b => b ≤ a) parts

/-- One product for each choice of distinct positions in the list. -/
def ballantineSymmetricProducts : List ℕ → ℕ → Multiset ℕ
  | [], degree => if degree = 0 then {1} else 0
  | _ :: _, 0 => {1}
  | part :: rest, degree + 1 =>
      (ballantineSymmetricProducts rest degree).map (fun value => part * value) +
        ballantineSymmetricProducts rest (degree + 1)

/-- A finite set of image partitions. Each image partition is a multiset of parts. -/
def ballantineSymmetricImage (degree weight : ℕ) : Finset (Multiset ℕ) :=
  ((ballantinePartitions weight).filter (fun parts => degree ≤ parts.length)).image
    (fun parts => ballantineSymmetricProducts parts degree)

def ballantinePartitionMultiplicity (part weight : ℕ) : ℤ :=
  Int.ofNat ((ballantinePartitions weight).sum (fun parts => List.count part parts))

def ballantineImageMultiplicity (part degree weight : ℕ) : ℤ :=
  Int.ofNat
    ((ballantineSymmetricImage degree weight).sum (fun parts => Multiset.count part parts))

def ballantineForwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, values, n => values n
  | order + 1, values, n =>
      ballantineForwardDifference order values (n + 1) -
        ballantineForwardDifference order values n

/-- The fifth identity of Conjecture 18 in Elementary symmetric partitions. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 2 ≤ k →
    ballantineForwardDifference (k - 1)
      (fun weight =>
        ballantineImageMultiplicity 10 k weight +
          ballantineImageMultiplicity 10 k (weight + 1)) n =
      ballantinePartitionMultiplicity 5 n +
        (ballantinePartitionMultiplicity 10 n + ballantinePartitionMultiplicity 10 (n + 1))
