import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，践行和发展全过程人民民主，全面推进依法治市，建设法治克拉玛依，根据宪法、《中华人民共和国立法法》等有关法律的规定，结合克拉玛依市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cfaec50ad22c_1 : Rule :=
  ⟨["规范市人民代表大会及其常务委员会立法活动", "完善立法程序", "提高立法质量和效率", "发挥立法的引领和推动作用", "践行和发展全过程人民民主", "全面推进依法治市", "建设法治克拉玛依"], some "根据宪法、《中华人民共和国立法法》等有关法律的规定", some "结合克拉玛依市实际"⟩
theorem rule_cfaec50ad22c_1 (e : Review) :
    linked check_cfaec50ad22c_1 e = true ↔ e.sameVersion = true ∧ check_cfaec50ad22c_1.goals ≠ [] ∧
      (∀ g ∈ check_cfaec50ad22c_1.goals, e.supported g = true) ∧
      (∀ s, check_cfaec50ad22c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfaec50ad22c_1.background = some s → e.identified s = true) :=
  linked_iff check_cfaec50ad22c_1 e
set_option maxRecDepth 4096 in
example : tests check_cfaec50ad22c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第一条（节选）　为了加强和规范区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《新疆维吾尔自治区街道人大工作条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_896356ca6346_1 : Rule :=
  ⟨["加强和规范区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《新疆维吾尔自治区街道人大工作条例》等法律、法规", some "结合本市实际"⟩
theorem rule_896356ca6346_1 (e : Review) :
    linked check_896356ca6346_1 e = true ↔ e.sameVersion = true ∧ check_896356ca6346_1.goals ≠ [] ∧
      (∀ g ∈ check_896356ca6346_1.goals, e.supported g = true) ∧
      (∀ s, check_896356ca6346_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_896356ca6346_1.background = some s → e.identified s = true) :=
  linked_iff check_896356ca6346_1 e
set_option maxRecDepth 4096 in
example : tests check_896356ca6346_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
