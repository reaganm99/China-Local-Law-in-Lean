import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三条（节选）　苏仙岭―万华岩风景名胜区及其划分的一级保护区、二级保护区、三级保护区和外围保护地带的具体范围按照国务院批准的《苏仙岭―万华岩风景名胜区总体规划》确定，设立界桩、标牌，并由市人民政府向社会公布。
明列经办方与办理记录
-/
def check_2e11101802d3_3 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区及其划分的一级保护区、二级保护区、三级保护区和外围保护地带的具体范围按照国务院批准的《苏仙岭―万华岩风景名胜区总体规划》确定，设立界桩、标牌，并", "市人民政府", .listed, "向社会公布"⟩
theorem rule_2e11101802d3_3 (e : Evidence) :
    recorded check_2e11101802d3_3 e = true ↔ e.inScope check_2e11101802d3_3.context = true ∧
      e.sameMatter = true ∧ required check_2e11101802d3_3 e :=
  recorded_iff check_2e11101802d3_3 e
example : tests check_2e11101802d3_3 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
