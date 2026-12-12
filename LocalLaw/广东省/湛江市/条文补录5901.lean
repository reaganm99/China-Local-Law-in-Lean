import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三条（节选）　本市物业管理纳入基层社会治理体系，坚持党建引领、政府指导、协商共建、科技支撑的工作原则，
多项原则分项复核
-/
def check_fe565ba2ea69_3 : Rule :=
  ⟨"本市物业管理纳入基层社会治理体系，", "坚持", "党建引领", "政府指导", ["协商共建", "科技支撑的工作"]⟩
theorem rule_fe565ba2ea69_3 (e : Evidence) :
    review check_fe565ba2ea69_3 e = .met ↔ confirmed check_fe565ba2ea69_3 e :=
  met_iff check_fe565ba2ea69_3 e
example : tests check_fe565ba2ea69_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
