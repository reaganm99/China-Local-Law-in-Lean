import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第三条（节选）　度假区的建设与发展坚持合理开发、科学管理、注重特色、严格保护的原则，
多项原则分项复核
-/
def check_12f93dcd5b03_3 : Rule :=
  ⟨"度假区的建设与发展", "坚持", "合理开发", "科学管理", ["注重特色", "严格保护"]⟩
theorem rule_12f93dcd5b03_3 (e : Evidence) :
    review check_12f93dcd5b03_3 e = .met ↔ confirmed check_12f93dcd5b03_3 e :=
  met_iff check_12f93dcd5b03_3 e
example : tests check_12f93dcd5b03_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
