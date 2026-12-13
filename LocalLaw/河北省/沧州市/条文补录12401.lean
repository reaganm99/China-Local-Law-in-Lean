import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十二条（节选）　立法规划和年度立法计划由市人民代表大会常务委员会主任会议通过后向社会公布。
明列经办方与办理记录
-/
def check_97292c2c5e99_12 : Rule :=
  ⟨"立法规划和年度立法计划", "市人民代表大会常务委员会主任会议", .listed, "通过后向社会公布"⟩
theorem rule_97292c2c5e99_12 (e : Evidence) :
    recorded check_97292c2c5e99_12 e = true ↔ e.inScope check_97292c2c5e99_12.context = true ∧
      e.sameMatter = true ∧ required check_97292c2c5e99_12 e :=
  recorded_iff check_97292c2c5e99_12 e
example : tests check_97292c2c5e99_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第七十二条（节选）　地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民代表大会常务委员会作出决定后报省人民代表大会常务委员会审查批准。
明列经办方与办理记录
-/
def check_97292c2c5e99_72 : Rule :=
  ⟨"地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "市人民代表大会常务委员会", .listed, "作出决定后报省人民代表大会常务委员会审查批准"⟩
theorem rule_97292c2c5e99_72 (e : Evidence) :
    recorded check_97292c2c5e99_72 e = true ↔ e.inScope check_97292c2c5e99_72.context = true ∧
      e.sameMatter = true ∧ required check_97292c2c5e99_72 e :=
  recorded_iff check_97292c2c5e99_72 e
example : tests check_97292c2c5e99_72 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
