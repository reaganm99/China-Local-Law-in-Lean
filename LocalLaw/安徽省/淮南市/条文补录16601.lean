import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第一条（节选）　为了有效预防中小学校学生人身伤害事故，保障学生人身安全，妥善处理学生人身伤害事故，维护学校正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》和《中华人民共和国侵权责任法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_328fb01f80c8_1 : Rule :=
  ⟨["有效预防中小学校学生人身伤害事故，保障学生人身安全，妥善处理学生人身伤害事故，维护学校正常的教育教学秩序"], some "根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》和《中华人民共和国侵权责任法》等法律、法规", some "结合本市实际"⟩
theorem rule_328fb01f80c8_1 (e : Review) :
    linked check_328fb01f80c8_1 e = true ↔ e.sameVersion = true ∧ check_328fb01f80c8_1.goals ≠ [] ∧
      (∀ g ∈ check_328fb01f80c8_1.goals, e.supported g = true) ∧
      (∀ s, check_328fb01f80c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_328fb01f80c8_1.background = some s → e.identified s = true) :=
  linked_iff check_328fb01f80c8_1 e
set_option maxRecDepth 4096 in
example : tests check_328fb01f80c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
