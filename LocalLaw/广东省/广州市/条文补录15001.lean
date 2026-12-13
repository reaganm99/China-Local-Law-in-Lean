import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十八条（节选）　开发区重点产业目录由管委会制定公布并动态调整。
明列经办方与办理记录
-/
def check_fcb849798720_18 : Rule :=
  ⟨"开发区重点产业目录", "管委会", .listed, "制定公布并动态调整"⟩
theorem rule_fcb849798720_18 (e : Evidence) :
    recorded check_fcb849798720_18 e = true ↔ e.inScope check_fcb849798720_18.context = true ∧
      e.sameMatter = true ∧ required check_fcb849798720_18 e :=
  recorded_iff check_fcb849798720_18 e
example : tests check_fcb849798720_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
