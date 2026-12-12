import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第三条（节选）　公共交通应当坚持公益属性，遵循政府主导、统筹规划、优先发展、安全便捷、绿色智慧的原则。
多项原则分项复核
-/
def check_80299e21f8eb_3 : Rule :=
  ⟨"公共交通应当坚持公益属性，", "遵循", "政府主导", "统筹规划", ["优先发展", "安全便捷", "绿色智慧"]⟩
theorem rule_80299e21f8eb_3 (e : Evidence) :
    review check_80299e21f8eb_3 e = .met ↔ confirmed check_80299e21f8eb_3 e :=
  met_iff check_80299e21f8eb_3 e
example : tests check_80299e21f8eb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第三条（节选）　商业网点的规划、建设和管理活动，遵循科学规划、合理布局、功能完善、业态优化、便民利民的原则。
多项原则分项复核
-/
def check_0b16ab7dc0c1_3 : Rule :=
  ⟨"商业网点的规划、建设和管理活动，", "遵循", "科学规划", "合理布局", ["功能完善", "业态优化", "便民利民"]⟩
theorem rule_0b16ab7dc0c1_3 (e : Evidence) :
    review check_0b16ab7dc0c1_3 e = .met ↔ confirmed check_0b16ab7dc0c1_3 e :=
  met_iff check_0b16ab7dc0c1_3 e
example : tests check_0b16ab7dc0c1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三条（节选）　房屋安全管理遵循安全使用、预防为主、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_706422380809_3 : Rule :=
  ⟨"房屋安全管理", "遵循", "安全使用", "预防为主", ["属地管理", "综合治理"]⟩
theorem rule_706422380809_3 (e : Evidence) :
    review check_706422380809_3 e = .met ↔ confirmed check_706422380809_3 e :=
  met_iff check_706422380809_3 e
example : tests check_706422380809_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三条（节选）　电动自行车管理遵循源头治理、保障安全、方便群众、协同共治的原则。
多项原则分项复核
-/
def check_0f57e5f208ac_3 : Rule :=
  ⟨"电动自行车管理", "遵循", "源头治理", "保障安全", ["方便群众", "协同共治"]⟩
theorem rule_0f57e5f208ac_3 (e : Evidence) :
    review check_0f57e5f208ac_3 e = .met ↔ confirmed check_0f57e5f208ac_3 e :=
  met_iff check_0f57e5f208ac_3 e
example : tests check_0f57e5f208ac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
