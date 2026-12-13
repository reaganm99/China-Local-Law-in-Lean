import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十条（节选）　无市场开办者管理服务的农贸市场，由乡镇以上人民政府指定相关单位履行管理服务职能。
明列经办方与办理记录
-/
def check_f239a5ad7142_20 : Rule :=
  ⟨"无市场开办者管理服务的农贸市场，", "乡镇以上人民政府", .listed, "指定相关单位履行管理服务职能"⟩
theorem rule_f239a5ad7142_20 (e : Evidence) :
    recorded check_f239a5ad7142_20 e = true ↔ e.inScope check_f239a5ad7142_20.context = true ∧
      e.sameMatter = true ∧ required check_f239a5ad7142_20 e :=
  recorded_iff check_f239a5ad7142_20 e
example : tests check_f239a5ad7142_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
