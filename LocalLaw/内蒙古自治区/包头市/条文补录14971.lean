import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第一条（节选）　为加强本市商业网点规划、建设、管理，促进商业网点合理布局、有序发展，增强城市综合服务功能，发展商贸经济，方便人民生活，根据本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_16cacf10d39e_1 : Rule :=
  ⟨["加强本市商业网点规划、建设、管理，促进商业网点合理布局、有序发展，增强城市综合服务功能，发展商贸经济，方便人民生活"], none, some "根据本市实际"⟩
theorem rule_16cacf10d39e_1 (e : Review) :
    linked check_16cacf10d39e_1 e = true ↔ e.sameVersion = true ∧ check_16cacf10d39e_1.goals ≠ [] ∧
      (∀ g ∈ check_16cacf10d39e_1.goals, e.supported g = true) ∧
      (∀ s, check_16cacf10d39e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16cacf10d39e_1.background = some s → e.identified s = true) :=
  linked_iff check_16cacf10d39e_1 e
set_option maxRecDepth 4096 in
example : tests check_16cacf10d39e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民群众生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》、《内蒙古自治区气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fbcaefad7311_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民群众生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》、《内蒙古自治区气象灾害防御条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_fbcaefad7311_1 (e : Review) :
    linked check_fbcaefad7311_1 e = true ↔ e.sameVersion = true ∧ check_fbcaefad7311_1.goals ≠ [] ∧
      (∀ g ∈ check_fbcaefad7311_1.goals, e.supported g = true) ∧
      (∀ s, check_fbcaefad7311_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fbcaefad7311_1.background = some s → e.identified s = true) :=
  linked_iff check_fbcaefad7311_1 e
set_option maxRecDepth 4096 in
example : tests check_fbcaefad7311_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第一条（节选）　为了治理货物运输超限超载行为，消除道路交通和公路安全隐患，确保公路完好和畅通，保障人民群众生命财产安全，根据《中华人民共和国安全生产法》《中华人民共和国公路法》《中华人民共和国道路交通安全法》《中华人民共和国道路运输条例》《公路安全保护条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9192bddd54e8_1 : Rule :=
  ⟨["治理货物运输超限超载行为，消除道路交通和公路安全隐患，确保公路完好和畅通，保障人民群众生命财产安全"], some "根据《中华人民共和国安全生产法》《中华人民共和国公路法》《中华人民共和国道路交通安全法》《中华人民共和国道路运输条例》《公路安全保护条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_9192bddd54e8_1 (e : Review) :
    linked check_9192bddd54e8_1 e = true ↔ e.sameVersion = true ∧ check_9192bddd54e8_1.goals ≠ [] ∧
      (∀ g ∈ check_9192bddd54e8_1.goals, e.supported g = true) ∧
      (∀ s, check_9192bddd54e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9192bddd54e8_1.background = some s → e.identified s = true) :=
  linked_iff check_9192bddd54e8_1 e
set_option maxRecDepth 4096 in
example : tests check_9192bddd54e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
