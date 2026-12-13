import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第一条（节选）　为了相对集中行使行政处罚权，规范城市管理综合行政执法，提高城市管理水平和效率，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》和有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_48651fa8bb4e_1 : Rule :=
  ⟨["相对集中行使行政处罚权，规范城市管理综合行政执法，提高城市管理水平和效率，促进依法行政，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_48651fa8bb4e_1 (e : Review) :
    linked check_48651fa8bb4e_1 e = true ↔ e.sameVersion = true ∧ check_48651fa8bb4e_1.goals ≠ [] ∧
      (∀ g ∈ check_48651fa8bb4e_1.goals, e.supported g = true) ∧
      (∀ s, check_48651fa8bb4e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_48651fa8bb4e_1.background = some s → e.identified s = true) :=
  linked_iff check_48651fa8bb4e_1 e
set_option maxRecDepth 4096 in
example : tests check_48651fa8bb4e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第一条（节选）　为了防御气象灾害，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》和《陕西省气象条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d54a50f9525d_1 : Rule :=
  ⟨["防御气象灾害，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》和《陕西省气象条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_d54a50f9525d_1 (e : Review) :
    linked check_d54a50f9525d_1 e = true ↔ e.sameVersion = true ∧ check_d54a50f9525d_1.goals ≠ [] ∧
      (∀ g ∈ check_d54a50f9525d_1.goals, e.supported g = true) ∧
      (∀ s, check_d54a50f9525d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d54a50f9525d_1.background = some s → e.identified s = true) :=
  linked_iff check_d54a50f9525d_1 e
set_option maxRecDepth 4096 in
example : tests check_d54a50f9525d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第一条（节选）　为了规范特种行业治安管理，维护社会治安秩序，促进特种行业健康发展，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_89ac5b2ca3da_1 : Rule :=
  ⟨["规范特种行业治安管理，维护社会治安秩序，促进特种行业健康发展，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_89ac5b2ca3da_1 (e : Review) :
    linked check_89ac5b2ca3da_1 e = true ↔ e.sameVersion = true ∧ check_89ac5b2ca3da_1.goals ≠ [] ∧
      (∀ g ∈ check_89ac5b2ca3da_1.goals, e.supported g = true) ∧
      (∀ s, check_89ac5b2ca3da_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89ac5b2ca3da_1.background = some s → e.identified s = true) :=
  linked_iff check_89ac5b2ca3da_1 e
set_option maxRecDepth 4096 in
example : tests check_89ac5b2ca3da_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
