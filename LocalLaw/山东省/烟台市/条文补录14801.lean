import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十四条（节选）　城市公共供水设施的安全保护范围由城市供水行政主管部门划定。
明列经办方与办理记录
-/
def check_331ac3496683_14 : Rule :=
  ⟨"城市公共供水设施的安全保护范围", "城市供水行政主管部门", .listed, "划定"⟩
theorem rule_331ac3496683_14 (e : Evidence) :
    recorded check_331ac3496683_14 e = true ↔ e.inScope check_331ac3496683_14.context = true ∧
      e.sameMatter = true ∧ required check_331ac3496683_14 e :=
  recorded_iff check_331ac3496683_14 e
example : tests check_331ac3496683_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
