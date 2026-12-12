import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第七条（节选）　自治州、县（市）人民政府应当落实保障民族团结进步工作经费，并列入同级财政预算。
并列义务
-/
def check_663943060dda_7 : Clause := .both "自治州、县（市）人民政府" "落实保障民族团结进步工作经费" "列入同级财政预算"
theorem rule_663943060dda_7 (f : Key → Fact) :
    evaluate check_663943060dda_7 f = .opposed ↔ Opposed check_663943060dda_7 f :=
  opposed_iff _ _
example : probes check_663943060dda_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第二十四条（节选）　用人单位发现从业人员有吸毒行为的，应当及时向公安机关报告。
条件义务
-/
def check_baacb5e44359_24 : Clause := .duty "用人单位发现从业人员有吸毒行为的" "" "及时向公安机关报告"
theorem rule_baacb5e44359_24 (f : Key → Fact) :
    evaluate check_baacb5e44359_24 f = .opposed ↔ Opposed check_baacb5e44359_24 f :=
  opposed_iff _ _
example : probes check_baacb5e44359_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会报告或者向提案人说明。
条件义务
-/
def check_c870e5fa9ef4_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会报告或者向提案人说明"
theorem rule_c870e5fa9ef4_24 (f : Key → Fact) :
    evaluate check_c870e5fa9ef4_24 f = .opposed ↔ Opposed check_c870e5fa9ef4_24 f :=
  opposed_iff _ _
example : probes check_c870e5fa9ef4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十一条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_c870e5fa9ef4_31 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_c870e5fa9ef4_31 (f : Key → Fact) :
    evaluate check_c870e5fa9ef4_31 f = .opposed ↔ Opposed check_c870e5fa9ef4_31 f :=
  opposed_iff _ _
example : probes check_c870e5fa9ef4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四十三条（节选）　地方性法规明确要求自治州人民政府制定配套规章的，自治州人民政府应当自地方性法规施行之日起一年内制定规章。
条件义务
-/
def check_c870e5fa9ef4_43 : Clause := .duty "地方性法规明确要求自治州人民政府制定配套规章的" "自治州人民政府" "自地方性法规施行之日起一年内制定规章"
theorem rule_c870e5fa9ef4_43 (f : Key → Fact) :
    evaluate check_c870e5fa9ef4_43 f = .opposed ↔ Opposed check_c870e5fa9ef4_43 f :=
  opposed_iff _ _
example : probes check_c870e5fa9ef4_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
