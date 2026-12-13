import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第一条（节选）　为了加强水生态监测，保护与修复水生态系统，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、法规，结合本市实际,制定本条例。
首条整组目的和明示背景核对
-/
def check_06f057ae29d9_1 : Rule :=
  ⟨["加强水生态监测，保护与修复水生态系统，促进经济社会可持续发展"], some "根据《中华人民共和国水法》等法律、法规", some "结合本市实际"⟩
theorem rule_06f057ae29d9_1 (e : Review) :
    linked check_06f057ae29d9_1 e = true ↔ e.sameVersion = true ∧ check_06f057ae29d9_1.goals ≠ [] ∧
      (∀ g ∈ check_06f057ae29d9_1.goals, e.supported g = true) ∧
      (∀ s, check_06f057ae29d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06f057ae29d9_1.background = some s → e.identified s = true) :=
  linked_iff check_06f057ae29d9_1 e
set_option maxRecDepth 4096 in
example : tests check_06f057ae29d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第一条（节选）　为了规范院前医疗急救行为，提高院前医疗急救服务水平，加强院前医疗急救监督管理，促进院前医疗急救事业发展，保障人民群众生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f83d7fcb1036_1 : Rule :=
  ⟨["规范院前医疗急救行为，提高院前医疗急救服务水平，加强院前医疗急救监督管理，促进院前医疗急救事业发展，保障人民群众生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_f83d7fcb1036_1 (e : Review) :
    linked check_f83d7fcb1036_1 e = true ↔ e.sameVersion = true ∧ check_f83d7fcb1036_1.goals ≠ [] ∧
      (∀ g ∈ check_f83d7fcb1036_1.goals, e.supported g = true) ∧
      (∀ s, check_f83d7fcb1036_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f83d7fcb1036_1.background = some s → e.identified s = true) :=
  linked_iff check_f83d7fcb1036_1 e
set_option maxRecDepth 4096 in
example : tests check_f83d7fcb1036_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第一条（节选）　为了加强雷电灾害防御，避免、减轻雷电灾害造成的损失，保护人民生命财产安全，根据《中华人民共和国气象法》、《气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3f0691cf53a6_1 : Rule :=
  ⟨["加强雷电灾害防御，避免、减轻雷电灾害造成的损失，保护人民生命财产安全"], some "根据《中华人民共和国气象法》、《气象灾害防御条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_3f0691cf53a6_1 (e : Review) :
    linked check_3f0691cf53a6_1 e = true ↔ e.sameVersion = true ∧ check_3f0691cf53a6_1.goals ≠ [] ∧
      (∀ g ∈ check_3f0691cf53a6_1.goals, e.supported g = true) ∧
      (∀ s, check_3f0691cf53a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f0691cf53a6_1.background = some s → e.identified s = true) :=
  linked_iff check_3f0691cf53a6_1 e
set_option maxRecDepth 4096 in
example : tests check_3f0691cf53a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
