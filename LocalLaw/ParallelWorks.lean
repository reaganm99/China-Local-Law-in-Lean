import LocalLaw.AfterApproval
namespace LocalLaw.ParallelWorks
open LocalLaw.Conditional (Fact)

inductive Step where
  | plan | design | build | construct | inspect | deliver | use | produceAndUse
  | deliverAndUse | inspectAndUse | implement | putInService | operate | install
  deriving DecidableEq

structure Rule where
  subject : String
  reference : String
  first : Step
  remaining : List Step

/-- 只有原文所列阶段才参加比较。输入须在同一项目、分期和统一粒度内，
    由外部认定满足“同时”或“同步”的对应阶段使用相同编号。无记录用 none。
    不把阶段一致解释为必须在同一自然日内完成。 -/
structure Record where
  relevant : Fact
  compared : String → Step → Option Nat
  reference : String → Step → Option Nat

abbrev Evidence := Rule → Record

def same : Option Nat → Option Nat → Fact
  | some n, some m => if n = m then .yes else .no
  | _, _ => .unknown

def compareOne (r : Rule) (x : Record) (s : Step) : Fact :=
  same (x.compared r.subject s) (x.reference r.reference s)

def review (r : Rule) (e : Evidence) : Standards.Result :=
  match (e r).relevant with
  | .no => .outside
  | .unknown => .pending
  | .yes => Standards.assess ((r.first :: r.remaining).map (compareOne r (e r)))

def coordinated (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.relevant = .yes ∧ ∀ s ∈ r.first :: r.remaining,
    ∃ n, x.compared r.subject s = some n ∧ x.reference r.reference s = some n

theorem same_iff (u v : Option Nat) :
    same u v = .yes ↔ ∃ n, u = some n ∧ v = some n := by
  cases u <;> cases v <;> simp [same,eq_comm]

theorem coordinated_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ coordinated r e := by
  cases h : (e r).relevant <;>
    simp [review,h,coordinated,AfterApproval.met_iff,compareOne,same_iff]

def tests (r : Rule) : List Standards.Result :=
  let f := fun a start rest refTime => review r (fun _ =>
    ⟨a,fun _ s => if s == r.first then start else rest,fun _ _ => refTime⟩)
  let n := some 7
  let g := fun x y => f .yes x y n
  [g n n,g (some 6) n,g (some 8) n,g none n,g n (some 6),g n none,g (some 6) none,
   f .no n n n,f .unknown n n n,f .yes n n none]

example : same none none = .unknown := rfl
end LocalLaw.ParallelWorks
