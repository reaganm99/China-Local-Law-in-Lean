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

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十二条（节选）　市人民政府自然资源和规划部门核发建设工程规划许可证时，应当征求市国土空间规划委员会的意见。
阶段义务
-/
def check_0208da6facf8_12 : Clause := .duty "市人民政府自然资源和规划部门核发建设工程规划许可证时" "" "征求市国土空间规划委员会的意见"
theorem rule_0208da6facf8_12 (f : Key → Fact) :
    evaluate check_0208da6facf8_12 f = .opposed ↔ Opposed check_0208da6facf8_12 f :=
  opposed_iff _ _
example : probes check_0208da6facf8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_1085f4ddfce7_25 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_1085f4ddfce7_25 (f : Key → Fact) :
    evaluate check_1085f4ddfce7_25 f = .opposed ↔ Opposed check_1085f4ddfce7_25 f :=
  opposed_iff _ _
example : probes check_1085f4ddfce7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十六条（节选）　爱国卫生义务监督员在履行职务时，应当出示由市爱卫会统一制发的证件。
阶段义务
-/
def check_5f325bef89f7_16 : Clause := .duty "爱国卫生义务监督员在履行职务时" "" "出示由市爱卫会统一制发的证件"
theorem rule_5f325bef89f7_16 (f : Key → Fact) :
    evaluate check_5f325bef89f7_16 f = .opposed ↔ Opposed check_5f325bef89f7_16 f :=
  opposed_iff _ _
example : probes check_5f325bef89f7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第九条（节选）　供水、供电、供气等单位停止服务时，不得影响居民生活正常用水、用电、用气。
阶段禁止
-/
def check_bb257f50462f_9 : Clause := .ban "供水、供电、供气等单位停止服务时" "" "影响居民生活正常用水、用电、用气"
theorem rule_bb257f50462f_9 (f : Key → Fact) :
    evaluate check_bb257f50462f_9 f = .opposed ↔ Opposed check_bb257f50462f_9 f :=
  opposed_iff _ _
example : probes check_bb257f50462f_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
