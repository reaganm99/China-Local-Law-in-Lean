import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十一条（节选）　违反本条例第三十一条、第三十二条第一款规定，擅自从事殡仪服务或者制造、销售殡葬用品的，由民政部门会同市场监督管理部门依法查处。
牵头方与会同方的同案记录
-/
def check_e2dbbb55ca39_41 : Rule :=
  ⟨"违反本条例第三十一条、第三十二条第一款规定，擅自从事殡仪服务或者制造、销售殡葬用品的，", "民政部门", .joined "市场监督管理部门", "依法查处"⟩
theorem rule_e2dbbb55ca39_41 (e : Evidence) :
    recorded check_e2dbbb55ca39_41 e = true ↔ e.inScope check_e2dbbb55ca39_41.context = true ∧
      e.sameMatter = true ∧ required check_e2dbbb55ca39_41 e :=
  recorded_iff check_e2dbbb55ca39_41 e
example : tests check_e2dbbb55ca39_41 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
