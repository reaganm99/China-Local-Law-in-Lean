import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第一条（节选）　为了预防和处理中小学校学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，依据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_44043b58d5e1_1 : Rule :=
  ⟨["预防和处理中小学校学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序"], some "依据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_44043b58d5e1_1 (e : Review) :
    linked check_44043b58d5e1_1 e = true ↔ e.sameVersion = true ∧ check_44043b58d5e1_1.goals ≠ [] ∧
      (∀ g ∈ check_44043b58d5e1_1.goals, e.supported g = true) ∧
      (∀ s, check_44043b58d5e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_44043b58d5e1_1.background = some s → e.identified s = true) :=
  linked_iff check_44043b58d5e1_1 e
set_option maxRecDepth 4096 in
example : tests check_44043b58d5e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
