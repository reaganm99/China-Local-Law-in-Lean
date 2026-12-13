import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十四条（节选）　未能在年度立法计划安排的时间提出地方性法规案的，由有关委员会或者市人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_79d7e9ae22cb_34 : Rule :=
  ⟨"未能在年度立法计划安排的时间提出地方性法规案的，", "有关委员会", .either "市人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_79d7e9ae22cb_34 (e : Evidence) :
    recorded check_79d7e9ae22cb_34 e = true ↔ e.inScope check_79d7e9ae22cb_34.context = true ∧
      e.sameMatter = true ∧ required check_79d7e9ae22cb_34 e :=
  recorded_iff check_79d7e9ae22cb_34 e
example : tests check_79d7e9ae22cb_34 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十九条（节选）　县（市、区）人民政府可以就本辖区内需要立法的事项组织起草地方性法规草案，报请市人民政府，由市人民政府提出法规案。
明列经办方与办理记录
-/
def check_79d7e9ae22cb_69 : Rule :=
  ⟨"县（市、区）人民政府可以就本辖区内需要立法的事项组织起草地方性法规草案，报请市人民政府，", "市人民政府", .listed, "提出法规案"⟩
theorem rule_79d7e9ae22cb_69 (e : Evidence) :
    recorded check_79d7e9ae22cb_69 e = true ↔ e.inScope check_79d7e9ae22cb_69.context = true ∧
      e.sameMatter = true ∧ required check_79d7e9ae22cb_69 e :=
  recorded_iff check_79d7e9ae22cb_69 e
example : tests check_79d7e9ae22cb_69 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
