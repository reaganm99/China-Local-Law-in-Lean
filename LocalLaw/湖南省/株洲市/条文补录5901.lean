import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四条（节选）　城市综合管理坚持以人为本、依法治理、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_28ac0bec9152_4 : Rule :=
  ⟨"城市综合管理", "坚持", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_28ac0bec9152_4 (e : Evidence) :
    review check_28ac0bec9152_4 e = .met ↔ confirmed check_28ac0bec9152_4 e :=
  met_iff check_28ac0bec9152_4 e
example : tests check_28ac0bec9152_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
