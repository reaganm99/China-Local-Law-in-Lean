import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十七条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_77da23ff9927_67 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_77da23ff9927_67 (e : Evidence) :
    recorded check_77da23ff9927_67 e = true ↔ e.inScope check_77da23ff9927_67.context = true ∧
      e.sameMatter = true ∧ required check_77da23ff9927_67 e :=
  recorded_iff check_77da23ff9927_67 e
example : tests check_77da23ff9927_67 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十四条（节选）　市人民代表大会专门委员会和常务委员会工作机构，应当根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时对有关地方性法规提出清理的意见，由常务委员会法制工作机构进行汇总，向主任会议提出清理意见的报告。
明列经办方与办理记录
-/
def check_77da23ff9927_74 : Rule :=
  ⟨"市人民代表大会专门委员会和常务委员会工作机构，应当根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时对有关地方性法规提出清理的意见，", "常务委员会法制工作机构", .listed, "进行汇总，向主任会议提出清理意见的报告"⟩
theorem rule_77da23ff9927_74 (e : Evidence) :
    recorded check_77da23ff9927_74 e = true ↔ e.inScope check_77da23ff9927_74.context = true ∧
      e.sameMatter = true ∧ required check_77da23ff9927_74 e :=
  recorded_iff check_77da23ff9927_74 e
example : tests check_77da23ff9927_74 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第七条（节选）　未设村（居）民委员会的园区，由园区管理委员会履行有关职责。
明列经办方与办理记录
-/
def check_0c0536d35958_7 : Rule :=
  ⟨"未设村（居）民委员会的园区，", "园区管理委员会", .listed, "履行有关职责"⟩
theorem rule_0c0536d35958_7 (e : Evidence) :
    recorded check_0c0536d35958_7 e = true ↔ e.inScope check_0c0536d35958_7.context = true ∧
      e.sameMatter = true ∧ required check_0c0536d35958_7 e :=
  recorded_iff check_0c0536d35958_7 e
example : tests check_0c0536d35958_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
