import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第一条（节选）　为加强企业民主决策、民主管理和民主监督，促进企业发展，根据本市实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_ed16f8c80978_1 : Rule :=
  ⟨["加强企业民主决策、民主管理和民主监督，促进企业发展"], none, some "根据本市实际"⟩
theorem rule_ed16f8c80978_1 (e : Review) :
    linked check_ed16f8c80978_1 e = true ↔ e.sameVersion = true ∧ check_ed16f8c80978_1.goals ≠ [] ∧
      (∀ g ∈ check_ed16f8c80978_1.goals, e.supported g = true) ∧
      (∀ s, check_ed16f8c80978_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed16f8c80978_1.background = some s → e.identified s = true) :=
  linked_iff check_ed16f8c80978_1 e
set_option maxRecDepth 4096 in
example : tests check_ed16f8c80978_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第一条（节选）　为了保证《中华人民共和国集会游行示威法》在本行政区的实施，制定本规定。
首条整组目的和明示背景核对
-/
def check_833d1365f39a_1 : Rule :=
  ⟨["保证《中华人民共和国集会游行示威法》在本行政区的实施"], none, none⟩
theorem rule_833d1365f39a_1 (e : Review) :
    linked check_833d1365f39a_1 e = true ↔ e.sameVersion = true ∧ check_833d1365f39a_1.goals ≠ [] ∧
      (∀ g ∈ check_833d1365f39a_1.goals, e.supported g = true) ∧
      (∀ s, check_833d1365f39a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_833d1365f39a_1.background = some s → e.identified s = true) :=
  linked_iff check_833d1365f39a_1 e
set_option maxRecDepth 4096 in
example : tests check_833d1365f39a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第一条（节选）　为了规范医疗急救行为，提高医疗急救服务能力和水平，健全医疗急救体系，促进医疗急救事业发展，保障公民生命健康权益，根据有关法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_02613bc8e383_1 : Rule :=
  ⟨["规范医疗急救行为，提高医疗急救服务能力和水平，健全医疗急救体系，促进医疗急救事业发展，保障公民生命健康权益"], some "根据有关法律法规", some "结合本市实际"⟩
theorem rule_02613bc8e383_1 (e : Review) :
    linked check_02613bc8e383_1 e = true ↔ e.sameVersion = true ∧ check_02613bc8e383_1.goals ≠ [] ∧
      (∀ g ∈ check_02613bc8e383_1.goals, e.supported g = true) ∧
      (∀ s, check_02613bc8e383_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_02613bc8e383_1.background = some s → e.identified s = true) :=
  linked_iff check_02613bc8e383_1 e
set_option maxRecDepth 4096 in
example : tests check_02613bc8e383_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第一条（节选）　为了加强雷电灾害防御，有效避免和减轻雷电灾害损失，保障人民生命财产和公共安全，根据《中华人民共和国气象法》《气象灾害防御条例》《山西省气象灾害防御条例》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_16545f4b3045_1 : Rule :=
  ⟨["加强雷电灾害防御，有效避免和减轻雷电灾害损失，保障人民生命财产和公共安全"], some "根据《中华人民共和国气象法》《气象灾害防御条例》《山西省气象灾害防御条例》等法律法规", some "结合本市实际"⟩
theorem rule_16545f4b3045_1 (e : Review) :
    linked check_16545f4b3045_1 e = true ↔ e.sameVersion = true ∧ check_16545f4b3045_1.goals ≠ [] ∧
      (∀ g ∈ check_16545f4b3045_1.goals, e.supported g = true) ∧
      (∀ s, check_16545f4b3045_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16545f4b3045_1.background = some s → e.identified s = true) :=
  linked_iff check_16545f4b3045_1 e
set_option maxRecDepth 4096 in
example : tests check_16545f4b3045_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
