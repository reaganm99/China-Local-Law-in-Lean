import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十五条（节选）　恢复火烧迹地的森林、草原植被，由县级以上地方人民政府制定计划并组织实施。
明列经办方与办理记录
-/
def check_16a9b8ecc40f_35 : Rule :=
  ⟨"恢复火烧迹地的森林、草原植被，", "县级以上地方人民政府", .listed, "制定计划并组织实施"⟩
theorem rule_16a9b8ecc40f_35 (e : Evidence) :
    recorded check_16a9b8ecc40f_35 e = true ↔ e.inScope check_16a9b8ecc40f_35.context = true ∧
      e.sameMatter = true ∧ required check_16a9b8ecc40f_35 e :=
  recorded_iff check_16a9b8ecc40f_35 e
example : tests check_16a9b8ecc40f_35 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
