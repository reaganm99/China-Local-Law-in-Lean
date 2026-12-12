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

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第二十六条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_bb2df585d2b3_26 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_bb2df585d2b3_26 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_26 f = .opposed ↔ Opposed check_bb2df585d2b3_26 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第三十条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_bb2df585d2b3_30 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_bb2df585d2b3_30 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_30 f = .opposed ↔ Opposed check_bb2df585d2b3_30 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十三条（节选）　传统村落和历史建筑批准公布后，所在地县（区）人民政府应当依法组织编制保护规划。
阶段义务
-/
def check_a45f5beba1f6_13 : Clause := .duty "传统村落和历史建筑批准公布后" "所在地县（区）人民政府" "依法组织编制保护规划"
theorem rule_a45f5beba1f6_13 (f : Key → Fact) :
    evaluate check_a45f5beba1f6_13 f = .opposed ↔ Opposed check_a45f5beba1f6_13 f :=
  opposed_iff _ _
example : probes check_a45f5beba1f6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第六条（节选）　在实施新城区建设和旧城区改造时，应当将农贸市场作为公共服务设施一并规划、建设。
阶段义务
-/
def check_24c5a6cae68f_6 : Clause := .duty "在实施新城区建设和旧城区改造时" "" "将农贸市场作为公共服务设施一并规划、建设"
theorem rule_24c5a6cae68f_6 (f : Key → Fact) :
    evaluate check_24c5a6cae68f_6 f = .opposed ↔ Opposed check_24c5a6cae68f_6 f :=
  opposed_iff _ _
example : probes check_24c5a6cae68f_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十条（节选）　责任区和责任人确定后，应当书面通知责任人。
阶段义务
-/
def check_4d364b380e72_10 : Clause := .duty "责任区和责任人确定后" "" "书面通知责任人"
theorem rule_4d364b380e72_10 (f : Key → Fact) :
    evaluate check_4d364b380e72_10 f = .opposed ↔ Opposed check_4d364b380e72_10 f :=
  opposed_iff _ _
example : probes check_4d364b380e72_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第九条（节选）　有关部门、单位接到报告后，应当及时依法处理。
阶段义务
-/
def check_eac6d953b157_9 : Clause := .duty "有关部门、单位接到报告后" "" "及时依法处理"
theorem rule_eac6d953b157_9 (f : Key → Fact) :
    evaluate check_eac6d953b157_9 f = .opposed ↔ Opposed check_eac6d953b157_9 f :=
  opposed_iff _ _
example : probes check_eac6d953b157_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
