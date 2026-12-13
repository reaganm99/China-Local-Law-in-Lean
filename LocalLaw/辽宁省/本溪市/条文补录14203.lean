import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第一条（节选）　为了优先发展城市公共交通，规范城市公共交通秩序，保障运营安全，维护乘客、经营者及从业人员的合法权益，促进城市交通与城市经济社会协调发展，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_85417078c8b3_1 : Rule :=
  ⟨["优先发展城市公共交通", "规范城市公共交通秩序", "保障运营安全", "维护乘客、经营者及从业人员的合法权益", "促进城市交通与城市经济社会协调发展"], none, some "结合本市实际"⟩
theorem rule_85417078c8b3_1 (e : Review) :
    linked check_85417078c8b3_1 e = true ↔ e.sameVersion = true ∧ check_85417078c8b3_1.goals ≠ [] ∧
      (∀ g ∈ check_85417078c8b3_1.goals, e.supported g = true) ∧
      (∀ s, check_85417078c8b3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85417078c8b3_1.background = some s → e.identified s = true) :=
  linked_iff check_85417078c8b3_1 e
set_option maxRecDepth 4096 in
example : tests check_85417078c8b3_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
