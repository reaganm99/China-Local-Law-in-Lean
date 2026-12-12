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

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十三条（节选）　规划、设计新建住宅小区时，应当按照不低于开发建设住宅总建筑面积的千分之二至千分之三的比例确定物业服务用房。
阶段义务
-/
def check_7aabbf2f887c_13 : Clause := .duty "规划、设计新建住宅小区时" "" "按照不低于开发建设住宅总建筑面积的千分之二至千分之三的比例确定物业服务用房"
theorem rule_7aabbf2f887c_13 (f : Key → Fact) :
    evaluate check_7aabbf2f887c_13 f = .opposed ↔ Opposed check_7aabbf2f887c_13 f :=
  opposed_iff _ _
example : probes check_7aabbf2f887c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第七条（节选）　年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_212ad163d4c3_7 : Clause := .duty "年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_212ad163d4c3_7 (f : Key → Fact) :
    evaluate check_212ad163d4c3_7 f = .opposed ↔ Opposed check_212ad163d4c3_7 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第八条（节选）　提出立法建议项目时，应当同时提供立法的必要性、可行性、合法性和法规拟规范的主要内容等说明。
阶段义务
-/
def check_212ad163d4c3_8 : Clause := .duty "提出立法建议项目时" "" "同时提供立法的必要性、可行性、合法性和法规拟规范的主要内容等说明"
theorem rule_212ad163d4c3_8 (f : Key → Fact) :
    evaluate check_212ad163d4c3_8 f = .opposed ↔ Opposed check_212ad163d4c3_8 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十三条（节选）　专门委员会之间对地方性法规案中的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_212ad163d4c3_33 : Clause := .duty "专门委员会之间对地方性法规案中的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_212ad163d4c3_33 (f : Key → Fact) :
    evaluate check_212ad163d4c3_33 f = .opposed ↔ Opposed check_212ad163d4c3_33 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五十六条（节选）　地方性法规公布后，应当及时在常务委员会公报、嘉峪关人大网站和《嘉峪关日报》上刊载。
阶段义务
-/
def check_212ad163d4c3_56 : Clause := .duty "地方性法规公布后" "" "及时在常务委员会公报、嘉峪关人大网站和《嘉峪关日报》上刊载"
theorem rule_212ad163d4c3_56 (f : Key → Fact) :
    evaluate check_212ad163d4c3_56 f = .opposed ↔ Opposed check_212ad163d4c3_56 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十一条（节选）　市人民政府有关主管部门在核定建设工程项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_8abb29f24d27_21 : Clause := .duty "市人民政府有关主管部门在核定建设工程项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_8abb29f24d27_21 (f : Key → Fact) :
    evaluate check_8abb29f24d27_21 f = .opposed ↔ Opposed check_8abb29f24d27_21 f :=
  opposed_iff _ _
example : probes check_8abb29f24d27_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
