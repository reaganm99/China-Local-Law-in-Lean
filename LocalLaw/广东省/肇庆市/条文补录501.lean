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

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第七条（节选）　建设单位在编制住宅小区建设项目设计方案时，应当在规划设计图纸中标注配套建设养老服务设施的具体位置和建设面积。
阶段义务
-/
def check_f491f052fffd_7 : Clause := .duty "建设单位在编制住宅小区建设项目设计方案时" "" "在规划设计图纸中标注配套建设养老服务设施的具体位置和建设面积"
theorem rule_f491f052fffd_7 (f : Key → Fact) :
    evaluate check_f491f052fffd_7 f = .opposed ↔ Opposed check_f491f052fffd_7 f :=
  opposed_iff _ _
example : probes check_f491f052fffd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十四条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_b2c79f8cedf7_14 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_b2c79f8cedf7_14 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_14 f = .opposed ↔ Opposed check_b2c79f8cedf7_14 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十九条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_b2c79f8cedf7_49 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_b2c79f8cedf7_49 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_49 f = .opposed ↔ Opposed check_b2c79f8cedf7_49 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十五条（节选）　活动结束后，应当及时清理现场、恢复原状。
阶段义务
-/
def check_ee056cda4e03_25 : Clause := .duty "活动结束后" "" "及时清理现场、恢复原状"
theorem rule_ee056cda4e03_25 (f : Key → Fact) :
    evaluate check_ee056cda4e03_25 f = .opposed ↔ Opposed check_ee056cda4e03_25 f :=
  opposed_iff _ _
example : probes check_ee056cda4e03_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十三条（节选）　应急预案启动后，全市各级各单位防汛责任人应当按照应急预案规定到岗到位。
阶段义务
-/
def check_05738ec084b0_33 : Clause := .duty "应急预案启动后" "全市各级各单位防汛责任人" "按照应急预案规定到岗到位"
theorem rule_05738ec084b0_33 (f : Key → Fact) :
    evaluate check_05738ec084b0_33 f = .opposed ↔ Opposed check_05738ec084b0_33 f :=
  opposed_iff _ _
example : probes check_05738ec084b0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十九条（节选）　暴雨红色预警信号生效期间，预警范围内的中小学校、幼儿园、托育机构应当停课。
阶段义务
-/
def check_05738ec084b0_39 : Clause := .duty "暴雨红色预警信号生效期间" "预警范围内的中小学校、幼儿园、托育机构" "停课"
theorem rule_05738ec084b0_39 (f : Key → Fact) :
    evaluate check_05738ec084b0_39 f = .opposed ↔ Opposed check_05738ec084b0_39 f :=
  opposed_iff _ _
example : probes check_05738ec084b0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十条（节选）　暴雨灾害发生后，各有关部门和单位应当迅速组织恢复被损坏的通信、交通、供电、供水、供气和医疗等公共设施。
阶段义务
-/
def check_05738ec084b0_40 : Clause := .duty "暴雨灾害发生后" "各有关部门和单位" "迅速组织恢复被损坏的通信、交通、供电、供水、供气和医疗等公共设施"
theorem rule_05738ec084b0_40 (f : Key → Fact) :
    evaluate check_05738ec084b0_40 f = .opposed ↔ Opposed check_05738ec084b0_40 f :=
  opposed_iff _ _
example : probes check_05738ec084b0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第二十五条（节选）　运输瓶装燃气时，驾驶人员应当随车携带员工证件以及从业人员资格证。
阶段义务
-/
def check_bffdb70d1a41_25 : Clause := .duty "运输瓶装燃气时" "驾驶人员" "随车携带员工证件以及从业人员资格证"
theorem rule_bffdb70d1a41_25 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_25 f = .opposed ↔ Opposed check_bffdb70d1a41_25 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十八条（节选）　燃气经营企业在接到有关部门的燃气事故抢险、抢修通知后，应当在规定时间内抵达指定地点参与抢险、抢修。
阶段义务
-/
def check_bffdb70d1a41_48 : Clause := .duty "燃气经营企业在接到有关部门的燃气事故抢险、抢修通知后" "" "在规定时间内抵达指定地点参与抢险、抢修"
theorem rule_bffdb70d1a41_48 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_48 f = .opposed ↔ Opposed check_bffdb70d1a41_48 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
