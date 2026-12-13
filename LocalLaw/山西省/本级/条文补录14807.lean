import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第一条（节选）　为实施《中华人民共和国义务教育法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_2a9cad52974b_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合本省实际"⟩
theorem rule_2a9cad52974b_1 (e : Review) :
    linked check_2a9cad52974b_1 e = true ↔ e.sameVersion = true ∧ check_2a9cad52974b_1.goals ≠ [] ∧
      (∀ g ∈ check_2a9cad52974b_1.goals, e.supported g = true) ∧
      (∀ s, check_2a9cad52974b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a9cad52974b_1.background = some s → e.identified s = true) :=
  linked_iff check_2a9cad52974b_1 e
set_option maxRecDepth 4096 in
example : tests check_2a9cad52974b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
