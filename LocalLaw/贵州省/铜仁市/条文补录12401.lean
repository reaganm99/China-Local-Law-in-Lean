import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十九条（节选）　在河岸保护区内建设或者维护公路、桥梁及其配套设施，造成植被、河道损坏的，由县级人民政府水行政、交通运输、住房城乡建设等主管部门按照各自职责，责令施工单位恢复。
明列经办方与办理记录
-/
def check_93fc3bbf704f_29 : Rule :=
  ⟨"在河岸保护区内建设或者维护公路、桥梁及其配套设施，造成植被、河道损坏的，", "县级人民政府水行政、交通运输、住房城乡建设等主管部门", .listed, "按照各自职责，责令施工单位恢复"⟩
theorem rule_93fc3bbf704f_29 (e : Evidence) :
    recorded check_93fc3bbf704f_29 e = true ↔ e.inScope check_93fc3bbf704f_29.context = true ∧
      e.sameMatter = true ∧ required check_93fc3bbf704f_29 e :=
  recorded_iff check_93fc3bbf704f_29 e
example : tests check_93fc3bbf704f_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
