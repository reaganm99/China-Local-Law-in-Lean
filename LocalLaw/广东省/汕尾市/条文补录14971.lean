import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第一条（节选）　为了促进基层公共卫生服务高质量发展，保障城乡居民享有优质、均衡、普惠的公共卫生服务，提高城乡居民健康水平，根据《中华人民共和国基本医疗卫生与健康促进法》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e4d13a3da7b5_1 : Rule :=
  ⟨["促进基层公共卫生服务高质量发展，保障城乡居民享有优质、均衡、普惠的公共卫生服务，提高城乡居民健康水平"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律法规", some "结合本市实际"⟩
theorem rule_e4d13a3da7b5_1 (e : Review) :
    linked check_e4d13a3da7b5_1 e = true ↔ e.sameVersion = true ∧ check_e4d13a3da7b5_1.goals ≠ [] ∧
      (∀ g ∈ check_e4d13a3da7b5_1.goals, e.supported g = true) ∧
      (∀ s, check_e4d13a3da7b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e4d13a3da7b5_1.background = some s → e.identified s = true) :=
  linked_iff check_e4d13a3da7b5_1 e
set_option maxRecDepth 4096 in
example : tests check_e4d13a3da7b5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第一条（节选）　为了规范和加强居住出租房屋安全管理，保护公民、法人和其他组织的人身、财产安全，维护社会秩序和公共安全，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1f7a8b958c6a_1 : Rule :=
  ⟨["规范和加强居住出租房屋安全管理，保护公民、法人和其他组织的人身、财产安全，维护社会秩序和公共安全"], some "根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》等法律法规", some "结合本市实际"⟩
theorem rule_1f7a8b958c6a_1 (e : Review) :
    linked check_1f7a8b958c6a_1 e = true ↔ e.sameVersion = true ∧ check_1f7a8b958c6a_1.goals ≠ [] ∧
      (∀ g ∈ check_1f7a8b958c6a_1.goals, e.supported g = true) ∧
      (∀ s, check_1f7a8b958c6a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f7a8b958c6a_1.background = some s → e.identified s = true) :=
  linked_iff check_1f7a8b958c6a_1 e
set_option maxRecDepth 4096 in
example : tests check_1f7a8b958c6a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
