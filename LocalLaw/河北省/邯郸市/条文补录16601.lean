import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第一条（节选）　为了深入开展爱国卫生运动，改善人居环境，预防控制疾病，推进健康邯郸建设，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6106e8ddad70_1 : Rule :=
  ⟨["深入开展爱国卫生运动，改善人居环境，预防控制疾病，推进健康邯郸建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_6106e8ddad70_1 (e : Review) :
    linked check_6106e8ddad70_1 e = true ↔ e.sameVersion = true ∧ check_6106e8ddad70_1.goals ≠ [] ∧
      (∀ g ∈ check_6106e8ddad70_1.goals, e.supported g = true) ∧
      (∀ s, check_6106e8ddad70_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6106e8ddad70_1.background = some s → e.identified s = true) :=
  linked_iff check_6106e8ddad70_1 e
set_option maxRecDepth 4096 in
example : tests check_6106e8ddad70_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第一条（节选）　为加强防洪工作，维护人民群众的生命和财产安全，保障经济建设顺利进行，根据《中华人民共和国防洪法》、《河北省实施〈中华人民共和国防洪法〉办法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2870ed6439a8_1 : Rule :=
  ⟨["加强防洪工作，维护人民群众的生命和财产安全，保障经济建设顺利进行"], some "根据《中华人民共和国防洪法》、《河北省实施〈中华人民共和国防洪法〉办法》等法律、法规", some "结合本市实际"⟩
theorem rule_2870ed6439a8_1 (e : Review) :
    linked check_2870ed6439a8_1 e = true ↔ e.sameVersion = true ∧ check_2870ed6439a8_1.goals ≠ [] ∧
      (∀ g ∈ check_2870ed6439a8_1.goals, e.supported g = true) ∧
      (∀ s, check_2870ed6439a8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2870ed6439a8_1.background = some s → e.identified s = true) :=
  linked_iff check_2870ed6439a8_1 e
set_option maxRecDepth 4096 in
example : tests check_2870ed6439a8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
