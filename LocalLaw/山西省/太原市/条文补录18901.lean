import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十条（节选）　商业网点的建设采取政府引导、社会筹资、鼓励和吸引外资等多种形式。
专门事项的工作原则与地方行动
-/
def check_8a78364c442b_10 : Rule :=
  ⟨"商业网点的建设", ["采取"], "政府引导、社会筹资、鼓励和吸引外资等多种形式"⟩
theorem rule_8a78364c442b_10 (e : Evidence) (f : String → Fact) :
    ((review check_8a78364c442b_10 e).1 = .recorded ↔
      check_8a78364c442b_10.verbs ≠ [] ∧ e.scope check_8a78364c442b_10.context = .yes ∧
      e.sameSubject check_8a78364c442b_10.subject = .yes ∧
      ∀ v ∈ check_8a78364c442b_10.verbs, e.measure v check_8a78364c442b_10.subject = .yes) ∧
    review check_8a78364c442b_10 {e with outcome := f} = ((review check_8a78364c442b_10 e).1, f check_8a78364c442b_10.subject) :=
  ⟨recorded_iff check_8a78364c442b_10 e, outcome_independent check_8a78364c442b_10 e f⟩
example : tests check_8a78364c442b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第三条（节选）　雷电灾害防御工作坚持以人为本、科学防御、政府主导、部门联动、社会参与的原则。
专门事项的工作原则与地方行动
-/
def check_16545f4b3045_3 : Rule :=
  ⟨"雷电灾害防御工作", ["坚持"], "以人为本、科学防御、政府主导、部门联动、社会参与的原则"⟩
theorem rule_16545f4b3045_3 (e : Evidence) (f : String → Fact) :
    ((review check_16545f4b3045_3 e).1 = .recorded ↔
      check_16545f4b3045_3.verbs ≠ [] ∧ e.scope check_16545f4b3045_3.context = .yes ∧
      e.sameSubject check_16545f4b3045_3.subject = .yes ∧
      ∀ v ∈ check_16545f4b3045_3.verbs, e.measure v check_16545f4b3045_3.subject = .yes) ∧
    review check_16545f4b3045_3 {e with outcome := f} = ((review check_16545f4b3045_3 e).1, f check_16545f4b3045_3.subject) :=
  ⟨recorded_iff check_16545f4b3045_3 e, outcome_independent check_16545f4b3045_3 e f⟩
example : tests check_16545f4b3045_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
