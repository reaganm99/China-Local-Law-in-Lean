import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第四条（节选）　市、县（市）、区人民政府应当将重点文物保护单位维修、考古调查、发掘、文物征集、陈列、科学研究、宣传、奖励等项文物事业费和文物基建经费，分别列入本级财政年度预算，由同级文物行政管理部门统一掌握，专款专用，严格管理。
明列经办方与办理记录
-/
def check_57bc783eebab_4 : Rule :=
  ⟨"市、县（市）、区人民政府应当将重点文物保护单位维修、考古调查、发掘、文物征集、陈列、科学研究、宣传、奖励等项文物事业费和文物基建经费，分别列入本级财政年度预算，", "同级文物行政管理部门", .listed, "统一掌握，专款专用，严格管理"⟩
theorem rule_57bc783eebab_4 (e : Evidence) :
    recorded check_57bc783eebab_4 e = true ↔ e.inScope check_57bc783eebab_4.context = true ∧
      e.sameMatter = true ∧ required check_57bc783eebab_4 e :=
  recorded_iff check_57bc783eebab_4 e
example : tests check_57bc783eebab_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
