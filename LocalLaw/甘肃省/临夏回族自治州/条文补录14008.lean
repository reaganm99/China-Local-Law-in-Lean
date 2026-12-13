import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规，结合临夏州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3ff74e0b5e16_1 : Rule :=
  ⟨["加强养犬管理", "规范养犬行为", "保障公民健康和人身安全", "维护市容环境卫生和社会公共秩序"], some "根据有关法律、法规", some "结合临夏州实际"⟩
theorem rule_3ff74e0b5e16_1 (e : Review) :
    linked check_3ff74e0b5e16_1 e = true ↔ e.sameVersion = true ∧ check_3ff74e0b5e16_1.goals ≠ [] ∧
      (∀ g ∈ check_3ff74e0b5e16_1.goals, e.supported g = true) ∧
      (∀ s, check_3ff74e0b5e16_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3ff74e0b5e16_1.background = some s → e.identified s = true) :=
  linked_iff check_3ff74e0b5e16_1 e
set_option maxRecDepth 4096 in
example : tests check_3ff74e0b5e16_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第一条（节选）　为了加强古树名木和古树后续资源保护，传承历史文化，持续推进生态文明建设，促进林业资源的合理开发利用，助力发展地方生态文化旅游产业，根据《中华人民共和国森林法》《中华人民共和国环境保护法》和国务院《城市绿化条例》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c4951651c347_1 : Rule :=
  ⟨["加强古树名木和古树后续资源保护", "传承历史文化", "持续推进生态文明建设", "促进林业资源的合理开发利用", "助力发展地方生态文化旅游产业"], some "根据《中华人民共和国森林法》《中华人民共和国环境保护法》和国务院《城市绿化条例》等法律法规", some "结合自治州实际"⟩
theorem rule_c4951651c347_1 (e : Review) :
    linked check_c4951651c347_1 e = true ↔ e.sameVersion = true ∧ check_c4951651c347_1.goals ≠ [] ∧
      (∀ g ∈ check_c4951651c347_1.goals, e.supported g = true) ∧
      (∀ s, check_c4951651c347_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c4951651c347_1.background = some s → e.identified s = true) :=
  linked_iff check_c4951651c347_1 e
set_option maxRecDepth 4096 in
example : tests check_c4951651c347_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第一条（节选）　为了加强机动车停车管理，规范城市停车秩序，促进城市停车设施建设和综合交通体系协调发展，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规，结合本自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2801b7164ddf_1 : Rule :=
  ⟨["加强机动车停车管理", "规范城市停车秩序", "促进城市停车设施建设和综合交通体系协调发展"], some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规", some "结合本自治州实际"⟩
theorem rule_2801b7164ddf_1 (e : Review) :
    linked check_2801b7164ddf_1 e = true ↔ e.sameVersion = true ∧ check_2801b7164ddf_1.goals ≠ [] ∧
      (∀ g ∈ check_2801b7164ddf_1.goals, e.supported g = true) ∧
      (∀ s, check_2801b7164ddf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2801b7164ddf_1.background = some s → e.identified s = true) :=
  linked_iff check_2801b7164ddf_1 e
set_option maxRecDepth 4096 in
example : tests check_2801b7164ddf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
