import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第三条（节选）　促进智能传感产业发展应当贯彻新发展理念，坚持政府引导、市场主导、创新驱动、应用牵引、产业协同、集聚发展的原则，
多项原则分项复核
-/
def check_7617de8bee8e_3 : Rule :=
  ⟨"促进智能传感产业发展应当贯彻新发展理念，", "坚持", "政府引导", "市场主导", ["创新驱动", "应用牵引", "产业协同", "集聚发展"]⟩
theorem rule_7617de8bee8e_3 (e : Evidence) :
    review check_7617de8bee8e_3 e = .met ↔ confirmed check_7617de8bee8e_3 e :=
  met_iff check_7617de8bee8e_3 e
example : tests check_7617de8bee8e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第四条（节选）　停车管理坚持统筹规划、合理供给、科学管理、严格执法、方便公众的原则，
多项原则分项复核
-/
def check_ee42c72bc1f9_4 : Rule :=
  ⟨"停车管理", "坚持", "统筹规划", "合理供给", ["科学管理", "严格执法", "方便公众"]⟩
theorem rule_ee42c72bc1f9_4 (e : Evidence) :
    review check_ee42c72bc1f9_4 e = .met ↔ confirmed check_ee42c72bc1f9_4 e :=
  met_iff check_ee42c72bc1f9_4 e
example : tests check_ee42c72bc1f9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十八条（节选）　设置摊点群应当坚持促进就业、方便居民、合理布局和属地管理的原则，
多项原则分项复核
-/
def check_06a49b6dc57f_18 : Rule :=
  ⟨"设置摊点群应当", "坚持", "促进就业", "方便居民", ["合理布局和属地管理"]⟩
theorem rule_06a49b6dc57f_18 (e : Evidence) :
    review check_06a49b6dc57f_18 e = .met ↔ confirmed check_06a49b6dc57f_18 e :=
  met_iff check_06a49b6dc57f_18 e
example : tests check_06a49b6dc57f_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
