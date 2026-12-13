import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第五十条（节选）　违反本条例规定，在燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，由自然资源管理部门会同燃气管理部门依照有关城乡规划的法律、法规进行查处。
牵头方与会同方的同案记录
-/
def check_874ad26f884a_50 : Rule :=
  ⟨"违反本条例规定，在燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，", "自然资源管理部门", .joined "燃气管理部门", "依照有关城乡规划的法律、法规进行查处"⟩
theorem rule_874ad26f884a_50 (e : Evidence) :
    recorded check_874ad26f884a_50 e = true ↔ e.inScope check_874ad26f884a_50.context = true ∧
      e.sameMatter = true ∧ required check_874ad26f884a_50 e :=
  recorded_iff check_874ad26f884a_50 e
example : tests check_874ad26f884a_50 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
