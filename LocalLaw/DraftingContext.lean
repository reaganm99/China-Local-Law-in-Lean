import LocalLaw.Conditional

namespace LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

structure Rule where
  purpose : String
  named : List String
  general : Option String
  locality : String

inductive Point where
  | aim (text : String)
  | title (name : String)
  | general (text : String)
  | localFacts (text : String)

/-- 目的、具名依据、概括依据和地方实际具有不同角色。概括性引述不能替代明列的文件。
核对的是立法说明中的对应关系，不对被引文件创设义务，也不推断法规效力。 -/
def points (r : Rule) : List Point :=
  [.aim r.purpose, .localFacts r.locality] ++ r.named.map Point.title ++
    r.general.toList.map Point.general

inductive Result where
  | consistent | pending | mismatch
  deriving DecidableEq

def combine : Fact → Result → Result
  | .yes, tail => tail
  | .no, _ => .mismatch
  | .unknown, .mismatch => .mismatch
  | .unknown, _ => .pending

def checkAll (e : Point → Fact) (xs : List Point) : Result :=
  xs.foldr (fun x acc => combine (e x) acc) .consistent

theorem all_iff (e : Point → Fact) (xs : List Point) :
    checkAll e xs = .consistent ↔ ∀ x ∈ xs, e x = .yes := by
  induction xs with
  | nil => simp [checkAll]
  | cons x xs ih =>
    change combine (e x) (checkAll e xs) = .consistent ↔ _
    simp only [List.forall_mem_cons, ← ih]
    cases e x <;> cases checkAll e xs <;> simp [combine]

def review (r : Rule) (e : Point → Fact) : Result := checkAll e (points r)

theorem consistent_iff (r : Rule) (e : Point → Fact) :
    review r e = .consistent ↔ e (.aim r.purpose) = .yes ∧ e (.localFacts r.locality) = .yes ∧
    (∀ s ∈ r.named, e (.title s) = .yes) ∧ (∀ s ∈ r.general, e (.general s) = .yes) := by
  unfold review
  rw [all_iff]
  simp only [points, List.forall_mem_append, List.forall_mem_map]
  simp [and_assoc]

def tests (r : Rule) : List Result :=
  [review r (fun _ => .yes), review r (fun _ => .unknown), review r (fun _ => .no),
   review r (fun | .aim _ => .no | _ => .yes),
   review r (fun | .localFacts _ => .unknown | _ => .yes),
   review r (fun | .aim _ => .unknown | .localFacts _ => .no | _ => .yes),
   review r (fun | .title _ => .no | _ => .yes),
   review r (fun | .title _ => .unknown | _ => .yes),
   review r (fun | .general _ => .no | _ => .yes),
   review r (fun | .general _ => .unknown | _ => .yes)]

end LocalLaw.DraftingContext
