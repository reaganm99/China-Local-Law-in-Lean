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

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第四十一条（节选）　建设单位在建设工程开工前，应当向城建档案管理机构或者供热企业查明有关地下供热管线的情况。
阶段义务
-/
def check_baf467034e26_41 : Clause := .duty "建设单位在建设工程开工前" "" "向城建档案管理机构或者供热企业查明有关地下供热管线的情况"
theorem rule_baf467034e26_41 (f : Key → Fact) :
    evaluate check_baf467034e26_41 f = .opposed ↔ Opposed check_baf467034e26_41 f :=
  opposed_iff _ _
example : probes check_baf467034e26_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十三条（节选）　编制地方立法规划和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_deea71102baa_13 : Clause := .duty "编制地方立法规划和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_deea71102baa_13 (f : Key → Fact) :
    evaluate check_deea71102baa_13 f = .opposed ↔ Opposed check_deea71102baa_13 f :=
  opposed_iff _ _
example : probes check_deea71102baa_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_deea71102baa_41 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_deea71102baa_41 (f : Key → Fact) :
    evaluate check_deea71102baa_41 f = .opposed ↔ Opposed check_deea71102baa_41 f :=
  opposed_iff _ _
example : probes check_deea71102baa_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十三条（节选）　城市绿地建设首次引进外来植物种类时，应当组织有关专家进行专业论证。
阶段义务
-/
def check_b2c5ca888163_13 : Clause := .duty "城市绿地建设首次引进外来植物种类时" "" "组织有关专家进行专业论证"
theorem rule_b2c5ca888163_13 (f : Key → Fact) :
    evaluate check_b2c5ca888163_13 f = .opposed ↔ Opposed check_b2c5ca888163_13 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十四条（节选）　城市新区建设和旧城区改建时，应当按照国家有关标准建设公园、游园等绿地。
阶段义务
-/
def check_b2c5ca888163_14 : Clause := .duty "城市新区建设和旧城区改建时" "" "按照国家有关标准建设公园、游园等绿地"
theorem rule_b2c5ca888163_14 (f : Key → Fact) :
    evaluate check_b2c5ca888163_14 f = .opposed ↔ Opposed check_b2c5ca888163_14 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十三条（节选）　在制定涉及大汶口文化遗址的保护措施、审批与大汶口文化遗址有关的建设工程、决定与大汶口文化遗址保护有关的其他重大事项时，应当听取专家意见。
阶段义务
-/
def check_99aad82d84eb_13 : Clause := .duty "在制定涉及大汶口文化遗址的保护措施、审批与大汶口文化遗址有关的建设工程、决定与大汶口文化遗址保护有关的其他重大事项时" "" "听取专家意见"
theorem rule_99aad82d84eb_13 (f : Key → Fact) :
    evaluate check_99aad82d84eb_13 f = .opposed ↔ Opposed check_99aad82d84eb_13 f :=
  opposed_iff _ _
example : probes check_99aad82d84eb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十五条（节选）　在制定年度土地利用计划时，应当保障养老服务设施用地。
阶段义务
-/
def check_640fdb30557a_15 : Clause := .duty "在制定年度土地利用计划时" "" "保障养老服务设施用地"
theorem rule_640fdb30557a_15 (f : Key → Fact) :
    evaluate check_640fdb30557a_15 f = .opposed ↔ Opposed check_640fdb30557a_15 f :=
  opposed_iff _ _
example : probes check_640fdb30557a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十四条（节选）　未经许可，任何单位和个人不得擅自设置大型户外广告设施。
批准或同意等前提
-/
def check_95b86cd61084_14 : Clause := .ban "未经许可" "任何单位和个人" "擅自设置大型户外广告设施"
theorem rule_95b86cd61084_14 (f : Key → Fact) :
    evaluate check_95b86cd61084_14 f = .opposed ↔ Opposed check_95b86cd61084_14 f :=
  opposed_iff _ _
example : probes check_95b86cd61084_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第七条（节选）　市、县（市、区）人民政府制定行业发展政策措施和开展实施效果评价时，应当充分听取行业协会商会、行业联盟的意见。
阶段义务
-/
def check_54774c10cd03_7 : Clause := .duty "市、县（市、区）人民政府制定行业发展政策措施和开展实施效果评价时" "" "充分听取行业协会商会、行业联盟的意见"
theorem rule_54774c10cd03_7 (f : Key → Fact) :
    evaluate check_54774c10cd03_7 f = .opposed ↔ Opposed check_54774c10cd03_7 f :=
  opposed_iff _ _
example : probes check_54774c10cd03_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十六条（节选）　暴雨红色预警信号生效期间，预警范围内的中小学校、幼儿园、托育机构、校外培训机构应当停课。
阶段义务
-/
def check_64e73dee8304_26 : Clause := .duty "暴雨红色预警信号生效期间" "预警范围内的中小学校、幼儿园、托育机构、校外培训机构" "停课"
theorem rule_64e73dee8304_26 (f : Key → Fact) :
    evaluate check_64e73dee8304_26 f = .opposed ↔ Opposed check_64e73dee8304_26 f :=
  opposed_iff _ _
example : probes check_64e73dee8304_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第三十条（节选）　雷雨天气时，危险化学品企业不得装卸油、气储罐。
阶段禁止
-/
def check_64e73dee8304_30 : Clause := .ban "雷雨天气时" "危险化学品企业" "装卸油、气储罐"
theorem rule_64e73dee8304_30 (f : Key → Fact) :
    evaluate check_64e73dee8304_30 f = .opposed ↔ Opposed check_64e73dee8304_30 f :=
  opposed_iff _ _
example : probes check_64e73dee8304_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十五条（节选）　计划草案报送审批前，应当依法向社会公示。
阶段义务
-/
def check_0b36fc171dda_15 : Clause := .duty "计划草案报送审批前" "" "依法向社会公示"
theorem rule_0b36fc171dda_15 (f : Key → Fact) :
    evaluate check_0b36fc171dda_15 f = .opposed ↔ Opposed check_0b36fc171dda_15 f :=
  opposed_iff _ _
example : probes check_0b36fc171dda_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
