import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人以及其他当事人的合法权益，推进物业管理和基层社会治理有效结合，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5f4a28452e50_1 : Rule :=
  ⟨["规范物业管理活动", "维护业主、物业服务人以及其他当事人的合法权益", "推进物业管理和基层社会治理有效结合"], some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_5f4a28452e50_1 (e : Review) :
    linked check_5f4a28452e50_1 e = true ↔ e.sameVersion = true ∧ check_5f4a28452e50_1.goals ≠ [] ∧
      (∀ g ∈ check_5f4a28452e50_1.goals, e.supported g = true) ∧
      (∀ s, check_5f4a28452e50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f4a28452e50_1.background = some s → e.identified s = true) :=
  linked_iff check_5f4a28452e50_1 e
set_option maxRecDepth 4096 in
example : tests check_5f4a28452e50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
