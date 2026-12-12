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

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十四条（节选）　市人民政府编制立法计划时，应当加强与常务委员会立法计划的衔接。
阶段义务
-/
def check_e2c60e2ae236_14 : Clause := .duty "市人民政府编制立法计划时" "" "加强与常务委员会立法计划的衔接"
theorem rule_e2c60e2ae236_14 (f : Key → Fact) :
    evaluate check_e2c60e2ae236_14 f = .opposed ↔ Opposed check_e2c60e2ae236_14 f :=
  opposed_iff _ _
example : probes check_e2c60e2ae236_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十八条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_e2c60e2ae236_38 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_e2c60e2ae236_38 (f : Key → Fact) :
    evaluate check_e2c60e2ae236_38 f = .opposed ↔ Opposed check_e2c60e2ae236_38 f :=
  opposed_iff _ _
example : probes check_e2c60e2ae236_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十七条（节选）　有关单位接到投诉、举报后，应当及时处理。
阶段义务
-/
def check_1e8ce9ade0f5_37 : Clause := .duty "有关单位接到投诉、举报后" "" "及时处理"
theorem rule_1e8ce9ade0f5_37 (f : Key → Fact) :
    evaluate check_1e8ce9ade0f5_37 f = .opposed ↔ Opposed check_1e8ce9ade0f5_37 f :=
  opposed_iff _ _
example : probes check_1e8ce9ade0f5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十二条（节选）　古桂花树移植后，古桂花树主管部门应当及时办理移植登记、变更养护责任人和更新档案。
阶段义务
-/
def check_1d395759dc42_22 : Clause := .duty "古桂花树移植后" "古桂花树主管部门" "及时办理移植登记、变更养护责任人和更新档案"
theorem rule_1d395759dc42_22 (f : Key → Fact) :
    evaluate check_1d395759dc42_22 f = .opposed ↔ Opposed check_1d395759dc42_22 f :=
  opposed_iff _ _
example : probes check_1d395759dc42_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十五条（节选）　市、县（市）人民政府在批准山体保护规划前，应当先提请同级人民代表大会常务委员会审议。
阶段义务
-/
def check_a8a6ce332521_15 : Clause := .duty "市、县（市）人民政府在批准山体保护规划前" "" "先提请同级人民代表大会常务委员会审议"
theorem rule_a8a6ce332521_15 (f : Key → Fact) :
    evaluate check_a8a6ce332521_15 f = .opposed ↔ Opposed check_a8a6ce332521_15 f :=
  opposed_iff _ _
example : probes check_a8a6ce332521_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十八条（节选）　在山体修复治理过程中，不得对修复治理区域周边的生态环境造成损害。
阶段禁止
-/
def check_a8a6ce332521_28 : Clause := .ban "在山体修复治理过程中" "" "对修复治理区域周边的生态环境造成损害"
theorem rule_a8a6ce332521_28 (f : Key → Fact) :
    evaluate check_a8a6ce332521_28 f = .opposed ↔ Opposed check_a8a6ce332521_28 f :=
  opposed_iff _ _
example : probes check_a8a6ce332521_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第八条（节选）　未经依法批准，不得在淦河流域新设、改设、扩大排污口。
批准或同意等前提
-/
def check_a89886fb643f_8 : Clause := .ban "未经依法批准" "" "在淦河流域新设、改设、扩大排污口"
theorem rule_a89886fb643f_8 (f : Key → Fact) :
    evaluate check_a89886fb643f_8 f = .opposed ↔ Opposed check_a89886fb643f_8 f :=
  opposed_iff _ _
example : probes check_a89886fb643f_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十一条（节选）　西凉湖水位接近最低生态水位时，应当按照有关规定采取补水、限制取水等措施。
阶段义务
-/
def check_d9d13e4a2565_11 : Clause := .duty "西凉湖水位接近最低生态水位时" "" "按照有关规定采取补水、限制取水等措施"
theorem rule_d9d13e4a2565_11 (f : Key → Fact) :
    evaluate check_d9d13e4a2565_11 f = .opposed ↔ Opposed check_d9d13e4a2565_11 f :=
  opposed_iff _ _
example : probes check_d9d13e4a2565_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第十八条（节选）　未经依法批准，不得在陆水流域新建、改建、扩建取水工程或者设施。
批准或同意等前提
-/
def check_4f9ed77475b2_18 : Clause := .ban "未经依法批准" "" "在陆水流域新建、改建、扩建取水工程或者设施"
theorem rule_4f9ed77475b2_18 (f : Key → Fact) :
    evaluate check_4f9ed77475b2_18 f = .opposed ↔ Opposed check_4f9ed77475b2_18 f :=
  opposed_iff _ _
example : probes check_4f9ed77475b2_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
