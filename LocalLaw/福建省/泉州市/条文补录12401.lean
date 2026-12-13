import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十三条（节选）　统一规划或者规范标准由市人民政府组织制定并公布。
明列经办方与办理记录
-/
def check_b690f3e35f83_23 : Rule :=
  ⟨"统一规划或者规范标准", "市人民政府", .listed, "组织制定并公布"⟩
theorem rule_b690f3e35f83_23 (e : Evidence) :
    recorded check_b690f3e35f83_23 e = true ↔ e.inScope check_b690f3e35f83_23.context = true ∧
      e.sameMatter = true ∧ required check_b690f3e35f83_23 e :=
  recorded_iff check_b690f3e35f83_23 e
example : tests check_b690f3e35f83_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
