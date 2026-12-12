import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第八条（节选）　编制绿化规划应当遵循自然规律，宜林则林、宜草则草，坚持全面规划、突出重点、分类指导、分步实施的原则，
多项原则分项复核
-/
def check_97f37fe3d4c7_8 : Rule :=
  ⟨"编制绿化规划应当遵循自然规律，宜林则林、宜草则草，", "坚持", "全面规划", "突出重点", ["分类指导", "分步实施"]⟩
theorem rule_97f37fe3d4c7_8 (e : Evidence) :
    review check_97f37fe3d4c7_8 e = .met ↔ confirmed check_97f37fe3d4c7_8 e :=
  met_iff check_97f37fe3d4c7_8 e
example : tests check_97f37fe3d4c7_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三条（节选）　促进文化旅游融合发展应当以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以文塑旅、以旅彰文，坚持守正创新、提质增效、融合发展原则，
多项原则分项复核
-/
def check_1e7beb315855_3 : Rule :=
  ⟨"促进文化旅游融合发展应当以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以文塑旅、以旅彰文，", "坚持", "守正创新", "提质增效", ["融合发展"]⟩
theorem rule_1e7beb315855_3 (e : Evidence) :
    review check_1e7beb315855_3 e = .met ↔ confirmed check_1e7beb315855_3 e :=
  met_iff check_1e7beb315855_3 e
example : tests check_1e7beb315855_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
