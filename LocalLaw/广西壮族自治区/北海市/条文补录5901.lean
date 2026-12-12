import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三条（节选）　涠洲岛生态环境保护坚持保护优先、科学规划、合理利用、绿色发展的原则。
多项原则分项复核
-/
def check_f3bf2095b7ad_3 : Rule :=
  ⟨"涠洲岛生态环境保护", "坚持", "保护优先", "科学规划", ["合理利用", "绿色发展"]⟩
theorem rule_f3bf2095b7ad_3 (e : Evidence) :
    review check_f3bf2095b7ad_3 e = .met ↔ confirmed check_f3bf2095b7ad_3 e :=
  met_iff check_f3bf2095b7ad_3 e
example : tests check_f3bf2095b7ad_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十五条（节选）　建筑物临街立面的修缮应当遵循修旧如旧、以存其真、以复其貌的原则，
多项原则分项复核
-/
def check_8ac48433caf4_15 : Rule :=
  ⟨"建筑物临街立面的修缮应当", "遵循", "修旧如旧", "以存其真", ["以复其貌"]⟩
theorem rule_8ac48433caf4_15 (e : Evidence) :
    review check_8ac48433caf4_15 e = .met ↔ confirmed check_8ac48433caf4_15 e :=
  met_iff check_8ac48433caf4_15 e
example : tests check_8ac48433caf4_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
