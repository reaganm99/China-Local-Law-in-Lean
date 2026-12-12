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

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三十六条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_72594047bd5b_36 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_72594047bd5b_36 (f : Key → Fact) :
    evaluate check_72594047bd5b_36 f = .opposed ↔ Opposed check_72594047bd5b_36 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十四条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_72594047bd5b_44 : Clause := .duty "专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_72594047bd5b_44 (f : Key → Fact) :
    evaluate check_72594047bd5b_44 f = .opposed ↔ Opposed check_72594047bd5b_44 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十八条（节选）　养犬人认领犬只时，应当承担犬只在收容留检场所发生的饲养、免疫、医疗等费用。
阶段义务
-/
def check_f16a70cecd1a_38 : Clause := .duty "养犬人认领犬只时" "" "承担犬只在收容留检场所发生的饲养、免疫、医疗等费用"
theorem rule_f16a70cecd1a_38 (f : Key → Fact) :
    evaluate check_f16a70cecd1a_38 f = .opposed ↔ Opposed check_f16a70cecd1a_38 f :=
  opposed_iff _ _
example : probes check_f16a70cecd1a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十四条（节选）　市、县（市）人民政府批准保护规划之前，应当报经省人民政府住房和城乡建设主管部门审查同意。
阶段义务
-/
def check_08d775fd3901_34 : Clause := .duty "市、县（市）人民政府批准保护规划之前" "" "报经省人民政府住房和城乡建设主管部门审查同意"
theorem rule_08d775fd3901_34 (f : Key → Fact) :
    evaluate check_08d775fd3901_34 f = .opposed ↔ Opposed check_08d775fd3901_34 f :=
  opposed_iff _ _
example : probes check_08d775fd3901_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十三条（节选）　市容环卫行政主管部门依法实施行政执法活动时，当事人应当予以配合。
阶段义务
-/
def check_76429ab315e3_63 : Clause := .duty "市容环卫行政主管部门依法实施行政执法活动时" "当事人" "予以配合"
theorem rule_76429ab315e3_63 (f : Key → Fact) :
    evaluate check_76429ab315e3_63 f = .opposed ↔ Opposed check_76429ab315e3_63 f :=
  opposed_iff _ _
example : probes check_76429ab315e3_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十六条（节选）　县（市、区）人民政府住房城乡建设主管部门在对新建、改建、扩建城镇污水集中处理设施及配套管网初步设计进行审查时，应当征求市人民政府住房城乡建设主管部门的意见。
阶段义务
-/
def check_958467b713fd_16 : Clause := .duty "县（市、区）人民政府住房城乡建设主管部门在对新建、改建、扩建城镇污水集中处理设施及配套管网初步设计进行审查时" "" "征求市人民政府住房城乡建设主管部门的意见"
theorem rule_958467b713fd_16 (f : Key → Fact) :
    evaluate check_958467b713fd_16 f = .opposed ↔ Opposed check_958467b713fd_16 f :=
  opposed_iff _ _
example : probes check_958467b713fd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
