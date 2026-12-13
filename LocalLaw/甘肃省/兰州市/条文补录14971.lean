import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第一条（节选）　为了贯彻落实总体国家安全观，树牢安全发展理念，有效防范化解城市发展中的安全风险，增强城市安全管理能力，保障人民群众生命财产安全，促进城市安全发展，根据《中华人民共和国安全生产法》《中华人民共和国突发事件应对法》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8329ec8dcfcf_1 : Rule :=
  ⟨["贯彻落实总体国家安全观，树牢安全发展理念，有效防范化解城市发展中的安全风险，增强城市安全管理能力，保障人民群众生命财产安全，促进城市安全发展"], some "根据《中华人民共和国安全生产法》《中华人民共和国突发事件应对法》等法律、法规", some "结合本市实际"⟩
theorem rule_8329ec8dcfcf_1 (e : Review) :
    linked check_8329ec8dcfcf_1 e = true ↔ e.sameVersion = true ∧ check_8329ec8dcfcf_1.goals ≠ [] ∧
      (∀ g ∈ check_8329ec8dcfcf_1.goals, e.supported g = true) ∧
      (∀ s, check_8329ec8dcfcf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8329ec8dcfcf_1.background = some s → e.identified s = true) :=
  linked_iff check_8329ec8dcfcf_1 e
set_option maxRecDepth 4096 in
example : tests check_8329ec8dcfcf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第一条（节选）　为了加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》《气象灾害防御条例》和《甘肃省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_dd3e8bf2a08b_1 : Rule :=
  ⟨["加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》《气象灾害防御条例》和《甘肃省气象灾害防御条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_dd3e8bf2a08b_1 (e : Review) :
    linked check_dd3e8bf2a08b_1 e = true ↔ e.sameVersion = true ∧ check_dd3e8bf2a08b_1.goals ≠ [] ∧
      (∀ g ∈ check_dd3e8bf2a08b_1.goals, e.supported g = true) ∧
      (∀ s, check_dd3e8bf2a08b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dd3e8bf2a08b_1.background = some s → e.identified s = true) :=
  linked_iff check_dd3e8bf2a08b_1 e
set_option maxRecDepth 4096 in
example : tests check_dd3e8bf2a08b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
