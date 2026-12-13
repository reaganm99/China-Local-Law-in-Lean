import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第二十九条（节选）　提案人应当在年度立法计划安排的时间提出地方性法规案，未能按时提出的，由有关委员会或者市人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_c0867edde735_29 : Rule :=
  ⟨"提案人应当在年度立法计划安排的时间提出地方性法规案，未能按时提出的，", "有关委员会", .either "市人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_c0867edde735_29 (e : Evidence) :
    recorded check_c0867edde735_29 e = true ↔ e.inScope check_c0867edde735_29.context = true ∧
      e.sameMatter = true ∧ required check_c0867edde735_29 e :=
  recorded_iff check_c0867edde735_29 e
example : tests check_c0867edde735_29 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十八条（节选）　违反本条例规定的其他行为，由有关行政主管部门依照相关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_92702e30a3cb_18 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关行政主管部门", .listed, "依照相关法律、法规的规定处理"⟩
theorem rule_92702e30a3cb_18 (e : Evidence) :
    recorded check_92702e30a3cb_18 e = true ↔ e.inScope check_92702e30a3cb_18.context = true ∧
      e.sameMatter = true ∧ required check_92702e30a3cb_18 e :=
  recorded_iff check_92702e30a3cb_18 e
example : tests check_92702e30a3cb_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
