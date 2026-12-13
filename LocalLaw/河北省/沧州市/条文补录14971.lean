import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第一条（节选）　为了规范本市地方立法活动，提高地方立法质量，全面推进依法治市，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，依照《中华人民共和国立法法》（以下简称《立法法》）和《河北省地方立法条例》的有关规定，结合沧州实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_97292c2c5e99_1 : Rule :=
  ⟨["规范本市地方立法活动，提高地方立法质量，全面推进依法治市，发挥立法的引领和推动作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，依照《中华人民共和国立法法》（以下简称《立法法》）和《河北省地方立法条例》的有关规定", some "结合沧州实际"⟩
theorem rule_97292c2c5e99_1 (e : Review) :
    linked check_97292c2c5e99_1 e = true ↔ e.sameVersion = true ∧ check_97292c2c5e99_1.goals ≠ [] ∧
      (∀ g ∈ check_97292c2c5e99_1.goals, e.supported g = true) ∧
      (∀ s, check_97292c2c5e99_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97292c2c5e99_1.background = some s → e.identified s = true) :=
  linked_iff check_97292c2c5e99_1 e
set_option maxRecDepth 4096 in
example : tests check_97292c2c5e99_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第一条（节选）　为了加强对排水与污水处理的管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f9432a4443f3_1 : Rule :=
  ⟨["加强对排水与污水处理的管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全"], some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律法规", some "结合本市实际"⟩
theorem rule_f9432a4443f3_1 (e : Review) :
    linked check_f9432a4443f3_1 e = true ↔ e.sameVersion = true ∧ check_f9432a4443f3_1.goals ≠ [] ∧
      (∀ g ∈ check_f9432a4443f3_1.goals, e.supported g = true) ∧
      (∀ s, check_f9432a4443f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9432a4443f3_1.background = some s → e.identified s = true) :=
  linked_iff check_f9432a4443f3_1 e
set_option maxRecDepth 4096 in
example : tests check_f9432a4443f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
