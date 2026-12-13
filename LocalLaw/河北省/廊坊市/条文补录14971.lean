import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第一条（节选）　为了规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民身体健康和生命安全，根据《中华人民共和国执业医师法》《医疗机构管理条例》等有关法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_47fff0524dc5_1 : Rule :=
  ⟨["规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民身体健康和生命安全"], some "根据《中华人民共和国执业医师法》《医疗机构管理条例》等有关法律法规", some "结合本市实际"⟩
theorem rule_47fff0524dc5_1 (e : Review) :
    linked check_47fff0524dc5_1 e = true ↔ e.sameVersion = true ∧ check_47fff0524dc5_1.goals ≠ [] ∧
      (∀ g ∈ check_47fff0524dc5_1.goals, e.supported g = true) ∧
      (∀ s, check_47fff0524dc5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47fff0524dc5_1.background = some s → e.identified s = true) :=
  linked_iff check_47fff0524dc5_1 e
set_option maxRecDepth 4096 in
example : tests check_47fff0524dc5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
