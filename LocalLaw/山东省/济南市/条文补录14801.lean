import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十条（节选）　对制止和举报盗窃、损毁、违法收购井盖设施行为的有功人员，由市政设施管理部门给予奖励。
明列经办方与办理记录
-/
def check_50cc0b53432a_10 : Rule :=
  ⟨"对制止和举报盗窃、损毁、违法收购井盖设施行为的有功人员，", "市政设施管理部门", .listed, "给予奖励"⟩
theorem rule_50cc0b53432a_10 (e : Evidence) :
    recorded check_50cc0b53432a_10 e = true ↔ e.inScope check_50cc0b53432a_10.context = true ∧
      e.sameMatter = true ∧ required check_50cc0b53432a_10 e :=
  recorded_iff check_50cc0b53432a_10 e
example : tests check_50cc0b53432a_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第五条（节选）　具体区域由县（区）人民政府划定并公布。
明列经办方与办理记录
-/
def check_ce7f697be9e7_5 : Rule :=
  ⟨"具体区域", "县（区）人民政府", .listed, "划定并公布"⟩
theorem rule_ce7f697be9e7_5 (e : Evidence) :
    recorded check_ce7f697be9e7_5 e = true ↔ e.inScope check_ce7f697be9e7_5.context = true ∧
      e.sameMatter = true ∧ required check_ce7f697be9e7_5 e :=
  recorded_iff check_ce7f697be9e7_5 e
example : tests check_ce7f697be9e7_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
