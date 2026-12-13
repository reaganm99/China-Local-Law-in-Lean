import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十七条（节选）　县级以上人民政府及其有关部门应当按照鼓励创新和发展、确保质量和安全的原则，
并列原则分项复核
-/
def check_07de1756cc35_57 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", "按照", "鼓励创新和发展", "确保质量和安全", []⟩
theorem rule_07de1756cc35_57 (e : Evidence) :
    review check_07de1756cc35_57 e = .met ↔ confirmed check_07de1756cc35_57 e :=
  met_iff check_07de1756cc35_57 e
example : tests check_07de1756cc35_57 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
