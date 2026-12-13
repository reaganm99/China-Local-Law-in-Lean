import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b8060134f688_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》《气象灾害防御条例》等法律、法规", some "结合本市实际"⟩
theorem rule_b8060134f688_1 (e : Review) :
    linked check_b8060134f688_1 e = true ↔ e.sameVersion = true ∧ check_b8060134f688_1.goals ≠ [] ∧
      (∀ g ∈ check_b8060134f688_1.goals, e.supported g = true) ∧
      (∀ s, check_b8060134f688_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8060134f688_1.background = some s → e.identified s = true) :=
  linked_iff check_b8060134f688_1 e
set_option maxRecDepth 4096 in
example : tests check_b8060134f688_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第一条（节选）　为了预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4cd48f082797_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_4cd48f082797_1 (e : Review) :
    linked check_4cd48f082797_1 e = true ↔ e.sameVersion = true ∧ check_4cd48f082797_1.goals ≠ [] ∧
      (∀ g ∈ check_4cd48f082797_1.goals, e.supported g = true) ∧
      (∀ s, check_4cd48f082797_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cd48f082797_1.background = some s → e.identified s = true) :=
  linked_iff check_4cd48f082797_1 e
set_option maxRecDepth 4096 in
example : tests check_4cd48f082797_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第一条（节选）　为弘扬正气，维护社会治安，鼓励公民见义勇为，根据国家有关规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e96743a807c9_1 : Rule :=
  ⟨["弘扬正气，维护社会治安，鼓励公民见义勇为"], some "根据国家有关规定", some "结合本市实际"⟩
theorem rule_e96743a807c9_1 (e : Review) :
    linked check_e96743a807c9_1 e = true ↔ e.sameVersion = true ∧ check_e96743a807c9_1.goals ≠ [] ∧
      (∀ g ∈ check_e96743a807c9_1.goals, e.supported g = true) ∧
      (∀ s, check_e96743a807c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e96743a807c9_1.background = some s → e.identified s = true) :=
  linked_iff check_e96743a807c9_1 e
set_option maxRecDepth 4096 in
example : tests check_e96743a807c9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
