import LocalLaw.Conditional

namespace LocalLaw.PolicyScope
open LocalLaw.Conditional (Fact)

/-- 仅检验引文能否支持关于所列事项的某种表述，不能仅凭政策用语认定义务或给付请求权。 -/
inductive Claim where
  | encourage | support | guide | advocate | compulsory | automaticGrant
  deriving DecidableEq

inductive Limit where
  | none | qualification (q : String) | method (m : String)

structure Rule where
  lead : String
  terms : List Claim
  limit : Limit
  matter : String

/-- 原文列举、选择关系、目的、对象及修饰范围应整体核实。
    明示条件和方式另行取证，方式不等于唯一获准的途径。 -/
structure Record where
  scope : Fact
  wholeMatter : Fact
  qualifies : String → Fact
  usesMethod : String → Fact

abbrev Evidence := Rule → Record

def extra (r : Rule) (x : Record) : Fact :=
  match r.limit with
  | .none => .yes
  | .qualification q => x.qualifies q
  | .method m => x.usesMethod m

def stated (r : Rule) (claims : List Claim) : Bool :=
  !claims.isEmpty && claims.all (fun c => r.terms.contains c)

inductive Result where
  | notStated | outside | pending | matchesText
  deriving DecidableEq

def review (r : Rule) (e : Evidence) (claims : List Claim) : Result :=
  let x := e r
  if !stated r claims then .notStated
  else if .no ∈ [x.scope, x.wholeMatter, extra r x] then .outside
  else if .unknown ∈ [x.scope, x.wholeMatter, extra r x] then .pending
  else .matchesText

def applies (r : Rule) (e : Evidence) (claims : List Claim) : Prop :=
  stated r claims = true ∧ (e r).scope = .yes ∧ (e r).wholeMatter = .yes ∧ extra r (e r) = .yes

theorem matches_iff (r : Rule) (e : Evidence) (cs : List Claim) :
    review r e cs = .matchesText ↔ applies r e cs := by
  cases h : stated r cs <;> cases a : (e r).scope <;> cases b : (e r).wholeMatter <;>
    cases c : extra r (e r) <;> simp [review, applies, h, a, b, c]

def tests (r : Rule) : List Result :=
  let f := fun cs s m q t => review r (fun _ => ⟨s,m,fun _ => q,fun _ => t⟩) cs
  let ask := fun c => f [c] .yes .yes .yes .yes
  [ask .encourage, ask .support, ask .guide, ask .advocate,
   f r.terms .yes .yes .yes .yes, f (.compulsory :: r.terms) .yes .yes .yes .yes,
   ask .automaticGrant, f r.terms .yes .yes .no .yes, f r.terms .yes .yes .yes .no,
   f r.terms .yes .yes .unknown .unknown, f r.terms .yes .unknown .yes .yes,
   f r.terms .no .yes .yes .yes, f r.terms .yes .no .yes .yes]

example : stated ⟨"", [.encourage, .guide], .none, "公益服务"⟩ [.guide, .encourage] = true := rfl
example : stated ⟨"", [.encourage, .guide], .none, "公益服务"⟩ [.support, .guide] = false := rfl

end LocalLaw.PolicyScope
