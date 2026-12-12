import LocalLaw.Measures

namespace LocalLaw.Communications
open LocalLaw.Conditional (Fact)
open LocalLaw.Measures (Result compareFacts negative)

inductive Operation where
  | publish | notify | report | deliver | register
  deriving DecidableEq

structure Rule where
  context : String
  firstModifier : Option String
  before : String
  secondModifier : Option String
  operation : Operation
  verb : String
  after : String

/-- 外部根据完整原句核对主体、事项、时点和例外。动作前后的修饰内容必须一起解释。
    仅有登记不能替代报告，仅有公布也不能替代单独送达。 -/
structure Record where
  due : Fact
  performed : Operation → String → Fact
  subjectAndRecipient : String → String → Fact
  conforms : String → Fact

abbrev Evidence := Rule → Record

def modifier (x : Record) : Option String → Fact
  | none => .yes
  | some s => x.conforms s

def requirements (r : Rule) (x : Record) : List Fact :=
  [x.performed r.operation r.verb, x.subjectAndRecipient r.before r.after,
   modifier x r.firstModifier, modifier x r.secondModifier]

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).due with
  | .no => .outside
  | .unknown => .pending
  | .yes => compareFacts (requirements r (e r))

def gap (r : Rule) (e : Evidence) : Prop :=
  (e r).due = .yes ∧ .no ∈ requirements r (e r)

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missing ↔ gap r e := by
  cases h : (e r).due <;> simp [review, gap, h, negative]

def tests (r : Rule) : List Result :=
  let f := fun op s a c => review r (fun _ =>
    ⟨s,fun k _ => if k == op then .yes else .no,fun _ _ => a,fun _ => c⟩)
  let test := fun op => f op .yes .yes .yes
  [test .publish, test .notify, test .report, test .deliver, test .register,
   f r.operation .yes .no .yes, f r.operation .yes .unknown .yes,
   f r.operation .yes .yes .no, f r.operation .yes .yes .unknown,
   f r.operation .no .yes .yes, f r.operation .unknown .yes .yes]

example : review ⟨"会议结束", none, "向甲机构", none, .report, "报告", "处理情况"⟩
    (fun _ => ⟨.yes,fun _ _ => .yes,fun s _ => if s == "向乙机构" then .yes else .no,fun _ => .yes⟩) =
    .missing := rfl
end LocalLaw.Communications
