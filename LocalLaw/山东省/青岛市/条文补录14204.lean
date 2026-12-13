import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第一条（节选）　为加强公路路政管理,保障公路完好、安全和畅通,根据《中华人民共和国公路法》等法律、法规的规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_f40cfcc2e551_1 : Rule :=
  ⟨["加强公路路政管理", "保障公路完好、安全和畅通"], some "根据《中华人民共和国公路法》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_f40cfcc2e551_1 (e : Review) :
    linked check_f40cfcc2e551_1 e = true ↔ e.sameVersion = true ∧ check_f40cfcc2e551_1.goals ≠ [] ∧
      (∀ g ∈ check_f40cfcc2e551_1.goals, e.supported g = true) ∧
      (∀ s, check_f40cfcc2e551_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f40cfcc2e551_1.background = some s → e.identified s = true) :=
  linked_iff check_f40cfcc2e551_1 e
set_option maxRecDepth 4096 in
example : tests check_f40cfcc2e551_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第一条（节选）　为了规范劳动和社会保障（以下称劳动保障）监察工作，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fd76a97fb452_1 : Rule :=
  ⟨["规范劳动和社会保障（以下称劳动保障）监察工作"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_fd76a97fb452_1 (e : Review) :
    linked check_fd76a97fb452_1 e = true ↔ e.sameVersion = true ∧ check_fd76a97fb452_1.goals ≠ [] ∧
      (∀ g ∈ check_fd76a97fb452_1.goals, e.supported g = true) ∧
      (∀ s, check_fd76a97fb452_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fd76a97fb452_1.background = some s → e.identified s = true) :=
  linked_iff check_fd76a97fb452_1 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
