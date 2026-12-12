import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第三条（节选）　乡村民宿产业发展坚持生态优先、文化为根、以人为本、融合发展、规范有序的基本原则。
多项原则分项复核
-/
def check_f379102c28b8_3 : Rule :=
  ⟨"乡村民宿产业发展", "坚持", "生态优先", "文化为根", ["以人为本", "融合发展", "规范有序的基本"]⟩
theorem rule_f379102c28b8_3 (e : Evidence) :
    review check_f379102c28b8_3 e = .met ↔ confirmed check_f379102c28b8_3 e :=
  met_iff check_f379102c28b8_3 e
example : tests check_f379102c28b8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第四条（节选）　风景名胜区管理实行严格保护、科学规划、统一管理、永续利用的原则。
多项原则分项复核
-/
def check_1477b432ceba_4 : Rule :=
  ⟨"风景名胜区管理", "实行", "严格保护", "科学规划", ["统一管理", "永续利用"]⟩
theorem rule_1477b432ceba_4 (e : Evidence) :
    review check_1477b432ceba_4 e = .met ↔ confirmed check_1477b432ceba_4 e :=
  met_iff check_1477b432ceba_4 e
example : tests check_1477b432ceba_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三条（节选）　无废城市建设工作坚持党委领导、政府主导、多元共治、依法治理、协同推进的原则。
多项原则分项复核
-/
def check_2460bbe74fb5_3 : Rule :=
  ⟨"无废城市建设工作", "坚持", "党委领导", "政府主导", ["多元共治", "依法治理", "协同推进"]⟩
theorem rule_2460bbe74fb5_3 (e : Evidence) :
    review check_2460bbe74fb5_3 e = .met ↔ confirmed check_2460bbe74fb5_3 e :=
  met_iff check_2460bbe74fb5_3 e
example : tests check_2460bbe74fb5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第四条（节选）　风景区管理实行严格保护、科学规划、统一管理、绿色发展、永续利用的原则。
多项原则分项复核
-/
def check_d08131d3167d_4 : Rule :=
  ⟨"风景区管理", "实行", "严格保护", "科学规划", ["统一管理", "绿色发展", "永续利用"]⟩
theorem rule_d08131d3167d_4 (e : Evidence) :
    review check_d08131d3167d_4 e = .met ↔ confirmed check_d08131d3167d_4 e :=
  met_iff check_d08131d3167d_4 e
example : tests check_d08131d3167d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第三条（节选）　风景区的规划、建设、保护、利用和管理，坚持科学规划、统一管理、依法保护、永续利用、服务公众的原则。
多项原则分项复核
-/
def check_fd76dc0af5b4_3 : Rule :=
  ⟨"风景区的规划、建设、保护、利用和管理，", "坚持", "科学规划", "统一管理", ["依法保护", "永续利用", "服务公众"]⟩
theorem rule_fd76dc0af5b4_3 (e : Evidence) :
    review check_fd76dc0af5b4_3 e = .met ↔ confirmed check_fd76dc0af5b4_3 e :=
  met_iff check_fd76dc0af5b4_3 e
example : tests check_fd76dc0af5b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
