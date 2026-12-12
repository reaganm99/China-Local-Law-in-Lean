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

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十一条（节选）　有关监管部门接到信息后，应当及时启动事中事后监管。
阶段义务
-/
def check_51c0390a6eaf_41 : Clause := .duty "有关监管部门接到信息后" "" "及时启动事中事后监管"
theorem rule_51c0390a6eaf_41 (f : Key → Fact) :
    evaluate check_51c0390a6eaf_41 f = .opposed ↔ Opposed check_51c0390a6eaf_41 f :=
  opposed_iff _ _
example : probes check_51c0390a6eaf_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0d01e7fd8e81_32 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0d01e7fd8e81_32 (f : Key → Fact) :
    evaluate check_0d01e7fd8e81_32 f = .opposed ↔ Opposed check_0d01e7fd8e81_32 f :=
  opposed_iff _ _
example : probes check_0d01e7fd8e81_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十九条（节选）　市城市规划区内公园绿地、风景林地、道路绿地等绿化工程在设计时，建设单位应当征求社会公众的意见。
阶段义务
-/
def check_ff61b9dc1ac9_19 : Clause := .duty "市城市规划区内公园绿地、风景林地、道路绿地等绿化工程在设计时" "建设单位" "征求社会公众的意见"
theorem rule_ff61b9dc1ac9_19 (f : Key → Fact) :
    evaluate check_ff61b9dc1ac9_19 f = .opposed ↔ Opposed check_ff61b9dc1ac9_19 f :=
  opposed_iff _ _
example : probes check_ff61b9dc1ac9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十五条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_4142b0dcd456_15 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_4142b0dcd456_15 (f : Key → Fact) :
    evaluate check_4142b0dcd456_15 f = .opposed ↔ Opposed check_4142b0dcd456_15 f :=
  opposed_iff _ _
example : probes check_4142b0dcd456_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第三十九条（节选）　设置期限届满后，应当及时拆除。
阶段义务
-/
def check_4142b0dcd456_39 : Clause := .duty "设置期限届满后" "" "及时拆除"
theorem rule_4142b0dcd456_39 (f : Key → Fact) :
    evaluate check_4142b0dcd456_39 f = .opposed ↔ Opposed check_4142b0dcd456_39 f :=
  opposed_iff _ _
example : probes check_4142b0dcd456_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第十二条（节选）　整改完毕后，建设单位应当及时组织复验。
阶段义务
-/
def check_c8b7975faa86_12 : Clause := .duty "整改完毕后" "建设单位" "及时组织复验"
theorem rule_c8b7975faa86_12 (f : Key → Fact) :
    evaluate check_c8b7975faa86_12 f = .opposed ↔ Opposed check_c8b7975faa86_12 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第十六条（节选）　设立业主大会、召开业主大会会议时，街道办事处、乡镇人民政府和社区居民委员会应当给予指导、协助。
阶段义务
-/
def check_c8b7975faa86_16 : Clause := .duty "设立业主大会、召开业主大会会议时" "街道办事处、乡镇人民政府和社区居民委员会" "给予指导、协助"
theorem rule_c8b7975faa86_16 (f : Key → Fact) :
    evaluate check_c8b7975faa86_16 f = .opposed ↔ Opposed check_c8b7975faa86_16 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十二条（节选）　相关部门采取应急措施时，物业服务人应当予以协助。
阶段义务
-/
def check_c8b7975faa86_42 : Clause := .duty "相关部门采取应急措施时" "物业服务人" "予以协助"
theorem rule_c8b7975faa86_42 (f : Key → Fact) :
    evaluate check_c8b7975faa86_42 f = .opposed ↔ Opposed check_c8b7975faa86_42 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十四条（节选）　物业产权转移时，业主应当结清物业服务费。
阶段义务
-/
def check_c8b7975faa86_44 : Clause := .duty "物业产权转移时" "业主" "结清物业服务费"
theorem rule_c8b7975faa86_44 (f : Key → Fact) :
    evaluate check_c8b7975faa86_44 f = .opposed ↔ Opposed check_c8b7975faa86_44 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
