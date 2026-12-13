import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第一条（节选）　为了加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》和《湖北省气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_319b0441d5e1_1 : Rule :=
  ⟨["加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》和《湖北省气象灾害防御条例》等法律、法规", some "结合本市实际"⟩
theorem rule_319b0441d5e1_1 (e : Review) :
    linked check_319b0441d5e1_1 e = true ↔ e.sameVersion = true ∧ check_319b0441d5e1_1.goals ≠ [] ∧
      (∀ g ∈ check_319b0441d5e1_1.goals, e.supported g = true) ∧
      (∀ s, check_319b0441d5e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_319b0441d5e1_1.background = some s → e.identified s = true) :=
  linked_iff check_319b0441d5e1_1 e
set_option maxRecDepth 4096 in
example : tests check_319b0441d5e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第一条（节选）　为了加强水上治安管理，保障公民、法人和其他组织的人身财产安全，维护社会治安秩序，根据国家有关规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8cc97f50a3f3_1 : Rule :=
  ⟨["加强水上治安管理，保障公民、法人和其他组织的人身财产安全，维护社会治安秩序"], some "根据国家有关规定", some "结合本市实际"⟩
theorem rule_8cc97f50a3f3_1 (e : Review) :
    linked check_8cc97f50a3f3_1 e = true ↔ e.sameVersion = true ∧ check_8cc97f50a3f3_1.goals ≠ [] ∧
      (∀ g ∈ check_8cc97f50a3f3_1.goals, e.supported g = true) ∧
      (∀ s, check_8cc97f50a3f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8cc97f50a3f3_1.background = some s → e.identified s = true) :=
  linked_iff check_8cc97f50a3f3_1 e
set_option maxRecDepth 4096 in
example : tests check_8cc97f50a3f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
