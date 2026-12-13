import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十一条（节选）　鼓励单位和个人开展“拗九节”等孝道文化传承活动，挖掘闽都传统习俗的文化内涵和道德魅力，弘扬孝老爱亲传统美德，提升家庭文明水平。
地方治理明确措施的记录
-/
def check_f90cb62a7e56_21 : Rule :=
  ⟨"鼓励单位和个人开展“拗九节”等孝道文化传承活动，挖掘闽都传统习俗的文化内涵和道德魅力，", ["弘扬"], "孝老爱亲传统美德"⟩
theorem rule_f90cb62a7e56_21 (e : Evidence) (f : String → Fact) :
    ((review check_f90cb62a7e56_21 e).1 = .recorded ↔
      check_f90cb62a7e56_21.verbs ≠ [] ∧ e.scope check_f90cb62a7e56_21.context = .yes ∧
      e.sameSubject check_f90cb62a7e56_21.subject = .yes ∧
      ∀ v ∈ check_f90cb62a7e56_21.verbs, e.measure v check_f90cb62a7e56_21.subject = .yes) ∧
    review check_f90cb62a7e56_21 {e with outcome := f} = ((review check_f90cb62a7e56_21 e).1, f check_f90cb62a7e56_21.subject) :=
  ⟨recorded_iff check_f90cb62a7e56_21 e, outcome_independent check_f90cb62a7e56_21 e f⟩
example : tests check_f90cb62a7e56_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十八条（节选）　鼓励国（境）内外的组织和个人投资或者捐资，支持本市科学技术进步事业的发展，其合法权益受法律保护。
鼓励和支持措施的记录
-/
def check_22c06a0b0122_18 : Rule :=
  ⟨"鼓励国（境）内外的组织和个人投资或者捐资，", ["支持"], "本市科学技术进步事业的发展"⟩
theorem rule_22c06a0b0122_18 (e : Evidence) (f : String → Fact) :
    ((review check_22c06a0b0122_18 e).1 = .recorded ↔
      check_22c06a0b0122_18.verbs ≠ [] ∧ e.scope check_22c06a0b0122_18.context = .yes ∧
      e.sameSubject check_22c06a0b0122_18.subject = .yes ∧
      ∀ v ∈ check_22c06a0b0122_18.verbs, e.measure v check_22c06a0b0122_18.subject = .yes) ∧
    review check_22c06a0b0122_18 {e with outcome := f} = ((review check_22c06a0b0122_18 e).1, f check_22c06a0b0122_18.subject) :=
  ⟨recorded_iff check_22c06a0b0122_18 e, outcome_independent check_22c06a0b0122_18 e f⟩
example : tests check_22c06a0b0122_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
