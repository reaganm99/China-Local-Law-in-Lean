import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第一条（节选）　为了保障和规范长春市人民代表大会常务委员会（以下简称市人大常委会）依法行使人事任免权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_ca8334b4bb06_1 : Rule :=
  ⟨["保障和规范长春市人民代表大会常务委员会（以下简称市人大常委会）依法行使人事任免权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规", some "结合本市实际"⟩
theorem rule_ca8334b4bb06_1 (e : Review) :
    linked check_ca8334b4bb06_1 e = true ↔ e.sameVersion = true ∧ check_ca8334b4bb06_1.goals ≠ [] ∧
      (∀ g ∈ check_ca8334b4bb06_1.goals, e.supported g = true) ∧
      (∀ s, check_ca8334b4bb06_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca8334b4bb06_1.background = some s → e.identified s = true) :=
  linked_iff check_ca8334b4bb06_1 e
set_option maxRecDepth 4096 in
example : tests check_ca8334b4bb06_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第一条（节选）　为了规范和保障市人民代表大会依法行使职权，根据宪法以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规，结合本市实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_ba56b5dabdff_1 : Rule :=
  ⟨["规范和保障市人民代表大会依法行使职权"], some "根据宪法以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_ba56b5dabdff_1 (e : Review) :
    linked check_ba56b5dabdff_1 e = true ↔ e.sameVersion = true ∧ check_ba56b5dabdff_1.goals ≠ [] ∧
      (∀ g ∈ check_ba56b5dabdff_1.goals, e.supported g = true) ∧
      (∀ s, check_ba56b5dabdff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ba56b5dabdff_1.background = some s → e.identified s = true) :=
  linked_iff check_ba56b5dabdff_1 e
set_option maxRecDepth 4096 in
example : tests check_ba56b5dabdff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
