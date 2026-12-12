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

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_d653614b330a_30 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_d653614b330a_30 (f : Key → Fact) :
    evaluate check_d653614b330a_30 f = .opposed ↔ Opposed check_d653614b330a_30 f :=
  opposed_iff _ _
example : probes check_d653614b330a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二十六条（节选）　在取得管廊运营维护单位同意前，工程建设单位不得施工建设。
阶段禁止
-/
def check_370a73ff2613_26 : Clause := .ban "在取得管廊运营维护单位同意前" "工程建设单位" "施工建设"
theorem rule_370a73ff2613_26 (f : Key → Fact) :
    evaluate check_370a73ff2613_26 f = .opposed ↔ Opposed check_370a73ff2613_26 f :=
  opposed_iff _ _
example : probes check_370a73ff2613_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第七条（节选）　自然资源主管部门或者有关部门在编制其他专项规划时，应当与城市山体保护专项规划相衔接。
阶段义务
-/
def check_32e302150251_7 : Clause := .duty "自然资源主管部门或者有关部门在编制其他专项规划时" "" "与城市山体保护专项规划相衔接"
theorem rule_32e302150251_7 (f : Key → Fact) :
    evaluate check_32e302150251_7 f = .opposed ↔ Opposed check_32e302150251_7 f :=
  opposed_iff _ _
example : probes check_32e302150251_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十条（节选）　在实施相关规划、审批建设项目用地时，应当尽量少占、不占城市山体。
阶段义务
-/
def check_32e302150251_10 : Clause := .duty "在实施相关规划、审批建设项目用地时" "" "尽量少占、不占城市山体"
theorem rule_32e302150251_10 (f : Key → Fact) :
    evaluate check_32e302150251_10 f = .opposed ↔ Opposed check_32e302150251_10 f :=
  opposed_iff _ _
example : probes check_32e302150251_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十二条（节选）　建设项目施工时，应当按照批准的设计或者规划划定的位置和界限进行。
阶段义务
-/
def check_39885dfe01e3_12 : Clause := .duty "建设项目施工时" "" "按照批准的设计或者规划划定的位置和界限进行"
theorem rule_39885dfe01e3_12 (f : Key → Fact) :
    evaluate check_39885dfe01e3_12 f = .opposed ↔ Opposed check_39885dfe01e3_12 f :=
  opposed_iff _ _
example : probes check_39885dfe01e3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第十七条（节选）　建设单位组织勘察、设计、施工、监理等单位实施工程验收时，应当将海绵城市建设内容纳入工程竣工验收范围。
阶段义务
-/
def check_e478f5c14a75_17 : Clause := .duty "建设单位组织勘察、设计、施工、监理等单位实施工程验收时" "" "将海绵城市建设内容纳入工程竣工验收范围"
theorem rule_e478f5c14a75_17 (f : Key → Fact) :
    evaluate check_e478f5c14a75_17 f = .opposed ↔ Opposed check_e478f5c14a75_17 f :=
  opposed_iff _ _
example : probes check_e478f5c14a75_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第十九条（节选）　海绵城市设施验收合格后，建设单位应当及时将海绵城市设施以及相关资料移交运营维护责任主体。
阶段义务
-/
def check_e478f5c14a75_19 : Clause := .duty "海绵城市设施验收合格后" "建设单位" "及时将海绵城市设施以及相关资料移交运营维护责任主体"
theorem rule_e478f5c14a75_19 (f : Key → Fact) :
    evaluate check_e478f5c14a75_19 f = .opposed ↔ Opposed check_e478f5c14a75_19 f :=
  opposed_iff _ _
example : probes check_e478f5c14a75_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第四条（节选）　编制国民经济和社会发展规划、国土空间规划等规划时，应当优先考虑集中式饮用水水源的保护。
阶段义务
-/
def check_057b76f6d51c_4 : Clause := .duty "编制国民经济和社会发展规划、国土空间规划等规划时" "" "优先考虑集中式饮用水水源的保护"
theorem rule_057b76f6d51c_4 (f : Key → Fact) :
    evaluate check_057b76f6d51c_4 f = .opposed ↔ Opposed check_057b76f6d51c_4 f :=
  opposed_iff _ _
example : probes check_057b76f6d51c_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
