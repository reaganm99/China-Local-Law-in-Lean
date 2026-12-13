import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取常务委员会或者提案人说明后，由各代表团进行审议。
指定主体实际经办的核对
-/
def check_77fa3048e858_19 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案，大会全体会议听取常务委员会或者提案人说明后，由", "各代表团", "进行审议", .routine⟩
theorem rule_77fa3048e858_19 (e : Evidence) :
    completed check_77fa3048e858_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_77fa3048e858_19.scope = .yes ∧
    e.identity check_77fa3048e858_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77fa3048e858_19.office check_77fa3048e858_19.task = .yes ∧
    e.recorded check_77fa3048e858_19.office check_77fa3048e858_19.task = .yes ∧ routeCheck check_77fa3048e858_19.route e = .yes :=
  completed_iff check_77fa3048e858_19 e
example : tests check_77fa3048e858_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十三条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
指定主体作出决定的核对
-/
def check_77fa3048e858_63 : Rule :=
  ⟨"常务委员会工作机构研究拟订地方性法规解释草案，由", "主任会议", "决定列入常务委员会会议议程", .decision⟩
theorem rule_77fa3048e858_63 (e : Evidence) :
    completed check_77fa3048e858_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_77fa3048e858_63.scope = .yes ∧
    e.identity check_77fa3048e858_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77fa3048e858_63.office check_77fa3048e858_63.task = .yes ∧
    e.recorded check_77fa3048e858_63.office check_77fa3048e858_63.task = .yes ∧ routeCheck check_77fa3048e858_63.route e = .yes :=
  completed_iff check_77fa3048e858_63 e
example : tests check_77fa3048e858_63 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十四条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
指定主体实际经办的核对
-/
def check_77fa3048e858_64 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由", "法制委员会", "根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿", .routine⟩
theorem rule_77fa3048e858_64 (e : Evidence) :
    completed check_77fa3048e858_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_77fa3048e858_64.scope = .yes ∧
    e.identity check_77fa3048e858_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77fa3048e858_64.office check_77fa3048e858_64.task = .yes ∧
    e.recorded check_77fa3048e858_64.office check_77fa3048e858_64.task = .yes ∧ routeCheck check_77fa3048e858_64.route e = .yes :=
  completed_iff check_77fa3048e858_64 e
example : tests check_77fa3048e858_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
