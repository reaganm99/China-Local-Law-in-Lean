import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第三条（节选）　爱国卫生工作坚持以人民健康为中心，遵循政府主导、部门协作、社会动员、预防为主、科学治理的原则。
多项原则分项复核
-/
def check_76e8e76704ba_3 : Rule :=
  ⟨"爱国卫生工作坚持以人民健康为中心，", "遵循", "政府主导", "部门协作", ["社会动员", "预防为主", "科学治理"]⟩
theorem rule_76e8e76704ba_3 (e : Evidence) :
    review check_76e8e76704ba_3 e = .met ↔ confirmed check_76e8e76704ba_3 e :=
  met_iff check_76e8e76704ba_3 e
example : tests check_76e8e76704ba_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
