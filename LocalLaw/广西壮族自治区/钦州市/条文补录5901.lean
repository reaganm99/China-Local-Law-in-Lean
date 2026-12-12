import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十六条（节选）　历史文化街区保护范围内临街建筑外立面的修缮，应当遵循修旧如旧、以存其真、以复其貌的原则，
多项原则分项复核
-/
def check_c2d1111a3d47_16 : Rule :=
  ⟨"历史文化街区保护范围内临街建筑外立面的修缮，应当", "遵循", "修旧如旧", "以存其真", ["以复其貌"]⟩
theorem rule_c2d1111a3d47_16 (e : Evidence) :
    review check_c2d1111a3d47_16 e = .met ↔ confirmed check_c2d1111a3d47_16 e :=
  met_iff check_c2d1111a3d47_16 e
example : tests check_c2d1111a3d47_16 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
