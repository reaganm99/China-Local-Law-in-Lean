import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第一条（节选）　为了优化涉企服务，维护企业合法权益，激发企业活力，持续打造市场化、法治化、国际化的营商环境，促进经济高质量发展，根据国务院《优化营商环境条例》和其他有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_99ca78556179_1 : Rule :=
  ⟨["优化涉企服务", "维护企业合法权益", "激发企业活力", "持续打造市场化、法治化、国际化的营商环境", "促进经济高质量发展"], some "根据国务院《优化营商环境条例》和其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_99ca78556179_1 (e : Review) :
    linked check_99ca78556179_1 e = true ↔ e.sameVersion = true ∧ check_99ca78556179_1.goals ≠ [] ∧
      (∀ g ∈ check_99ca78556179_1.goals, e.supported g = true) ∧
      (∀ s, check_99ca78556179_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99ca78556179_1.background = some s → e.identified s = true) :=
  linked_iff check_99ca78556179_1 e
set_option maxRecDepth 4096 in
example : tests check_99ca78556179_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第一条（节选）　为了加强南孔文化的传承发展，彰显衢州“南孔圣地”的历史地位，弘扬中华优秀传统文化，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a7216d840af1_1 : Rule :=
  ⟨["加强南孔文化的传承发展", "彰显衢州“南孔圣地”的历史地位", "弘扬中华优秀传统文化", "培育和践行社会主义核心价值观"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_a7216d840af1_1 (e : Review) :
    linked check_a7216d840af1_1 e = true ↔ e.sameVersion = true ∧ check_a7216d840af1_1.goals ≠ [] ∧
      (∀ g ∈ check_a7216d840af1_1.goals, e.supported g = true) ∧
      (∀ s, check_a7216d840af1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a7216d840af1_1.background = some s → e.identified s = true) :=
  linked_iff check_a7216d840af1_1 e
set_option maxRecDepth 4096 in
example : tests check_a7216d840af1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第一条（节选）　为了建设现代田园城市和国家生态园林城市，增进人民身心健康，促进城市绿化事业可持续发展，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_18d95c5a4659_1 : Rule :=
  ⟨["建设现代田园城市和国家生态园林城市", "增进人民身心健康", "促进城市绿化事业可持续发展"], some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_18d95c5a4659_1 (e : Review) :
    linked check_18d95c5a4659_1 e = true ↔ e.sameVersion = true ∧ check_18d95c5a4659_1.goals ≠ [] ∧
      (∀ g ∈ check_18d95c5a4659_1.goals, e.supported g = true) ∧
      (∀ s, check_18d95c5a4659_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_18d95c5a4659_1.background = some s → e.identified s = true) :=
  linked_iff check_18d95c5a4659_1 e
set_option maxRecDepth 4096 in
example : tests check_18d95c5a4659_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第一条（节选）　为了提升海绵城市建设管理水平，增强城市雨洪自然调节能力，涵养水资源，保护和改善水生态环境，促进人与自然和谐共生，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bf81089d071e_1 : Rule :=
  ⟨["提升海绵城市建设管理水平", "增强城市雨洪自然调节能力", "涵养水资源", "保护和改善水生态环境", "促进人与自然和谐共生"], some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_bf81089d071e_1 (e : Review) :
    linked check_bf81089d071e_1 e = true ↔ e.sameVersion = true ∧ check_bf81089d071e_1.goals ≠ [] ∧
      (∀ g ∈ check_bf81089d071e_1.goals, e.supported g = true) ∧
      (∀ s, check_bf81089d071e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf81089d071e_1.background = some s → e.identified s = true) :=
  linked_iff check_bf81089d071e_1 e
set_option maxRecDepth 4096 in
example : tests check_bf81089d071e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
