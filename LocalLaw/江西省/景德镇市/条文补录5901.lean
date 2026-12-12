import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三条（节选）　地下管线建设和管理遵循政府主导、统一规划、统筹建设、信息共享、保障安全、节约资源的原则。
多项原则分项复核
-/
def check_cb9c55c4cc90_3 : Rule :=
  ⟨"地下管线建设和管理", "遵循", "政府主导", "统一规划", ["统筹建设", "信息共享", "保障安全", "节约资源"]⟩
theorem rule_cb9c55c4cc90_3 (e : Evidence) :
    review check_cb9c55c4cc90_3 e = .met ↔ confirmed check_cb9c55c4cc90_3 e :=
  met_iff check_cb9c55c4cc90_3 e
example : tests check_cb9c55c4cc90_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第三条（节选）　道路交通安全工作，应当坚持以人为本、协同共治、依法管理的原则，
多项原则分项复核
-/
def check_25e421d70eb8_3 : Rule :=
  ⟨"道路交通安全工作，应当", "坚持", "以人为本", "协同共治", ["依法管理"]⟩
theorem rule_25e421d70eb8_3 (e : Evidence) :
    review check_25e421d70eb8_3 e = .met ↔ confirmed check_25e421d70eb8_3 e :=
  met_iff check_25e421d70eb8_3 e
example : tests check_25e421d70eb8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三条（节选）　风景名胜区遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_c261f9d6802e_3 : Rule :=
  ⟨"风景名胜区", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_c261f9d6802e_3 (e : Evidence) :
    review check_c261f9d6802e_3 e = .met ↔ confirmed check_c261f9d6802e_3 e :=
  met_iff check_c261f9d6802e_3 e
example : tests check_c261f9d6802e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
