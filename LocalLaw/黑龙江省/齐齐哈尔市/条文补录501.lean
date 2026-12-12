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

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十九条（节选）　法规案提请常务委员会会议初次审议前，有关专门委员会应当就立法的必要性、拟解决的主要问题以及修改意见等向常务委员会党组汇报。
阶段义务
-/
def check_10332f7df3b4_39 : Clause := .duty "法规案提请常务委员会会议初次审议前" "有关专门委员会" "就立法的必要性、拟解决的主要问题以及修改意见等向常务委员会党组汇报"
theorem rule_10332f7df3b4_39 (f : Key → Fact) :
    evaluate check_10332f7df3b4_39 f = .opposed ↔ Opposed check_10332f7df3b4_39 f :=
  opposed_iff _ _
example : probes check_10332f7df3b4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十六条（节选）　地方性法规审议通过后，应当向省人民代表大会常务委员会提交报请批准的书面报告、法规文本及其说明。
阶段义务
-/
def check_10332f7df3b4_46 : Clause := .duty "地方性法规审议通过后" "" "向省人民代表大会常务委员会提交报请批准的书面报告、法规文本及其说明"
theorem rule_10332f7df3b4_46 (f : Key → Fact) :
    evaluate check_10332f7df3b4_46 f = .opposed ↔ Opposed check_10332f7df3b4_46 f :=
  opposed_iff _ _
example : probes check_10332f7df3b4_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第十六条（节选）　再生资源回收经营者在经营活动中发现有公安机关通报寻查的赃物或者赃物嫌疑的物品时，应当立即报告公安机关。
阶段义务
-/
def check_e06515dc428c_16 : Clause := .duty "再生资源回收经营者在经营活动中发现有公安机关通报寻查的赃物或者赃物嫌疑的物品时" "" "立即报告公安机关"
theorem rule_e06515dc428c_16 (f : Key → Fact) :
    evaluate check_e06515dc428c_16 f = .opposed ↔ Opposed check_e06515dc428c_16 f :=
  opposed_iff _ _
example : probes check_e06515dc428c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十六条（节选）　建设单位在办理修复改造危旧房屋规划审批手续时，应当向住建部门提交对历史街区传统格局和历史风貌产生影响的评估报告。
阶段义务
-/
def check_7677cf8e5ebb_26 : Clause := .duty "建设单位在办理修复改造危旧房屋规划审批手续时" "" "向住建部门提交对历史街区传统格局和历史风貌产生影响的评估报告"
theorem rule_7677cf8e5ebb_26 (f : Key → Fact) :
    evaluate check_7677cf8e5ebb_26 f = .opposed ↔ Opposed check_7677cf8e5ebb_26 f :=
  opposed_iff _ _
example : probes check_7677cf8e5ebb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十六条（节选）　重要城乡规划批准前，城乡规划行政主管部门应当组织专家和有关部门进行论证和技术审查。
阶段义务
-/
def check_50564963874a_16 : Clause := .duty "重要城乡规划批准前" "城乡规划行政主管部门" "组织专家和有关部门进行论证和技术审查"
theorem rule_50564963874a_16 (f : Key → Fact) :
    evaluate check_50564963874a_16 f = .opposed ↔ Opposed check_50564963874a_16 f :=
  opposed_iff _ _
example : probes check_50564963874a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十四条（节选）　申请规划核实前，建设单位或者个人应当委托具有相应资质的测绘单位对建设工程进行竣工测量。
阶段义务
-/
def check_50564963874a_44 : Clause := .duty "申请规划核实前" "建设单位或者个人" "委托具有相应资质的测绘单位对建设工程进行竣工测量"
theorem rule_50564963874a_44 (f : Key → Fact) :
    evaluate check_50564963874a_44 f = .opposed ↔ Opposed check_50564963874a_44 f :=
  opposed_iff _ _
example : probes check_50564963874a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十二条（节选）　燃气安全事故隐患消除后，管道燃气经营企业应当在二十四小时内恢复供气。
阶段义务
-/
def check_4cbf957d3e1e_12 : Clause := .duty "燃气安全事故隐患消除后" "管道燃气经营企业" "在二十四小时内恢复供气"
theorem rule_4cbf957d3e1e_12 (f : Key → Fact) :
    evaluate check_4cbf957d3e1e_12 f = .opposed ↔ Opposed check_4cbf957d3e1e_12 f :=
  opposed_iff _ _
example : probes check_4cbf957d3e1e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第十三条（节选）　未经有关部门批准，不得在旅游区（点）采矿。
批准或同意等前提
-/
def check_ce9593fa4c29_13 : Clause := .ban "未经有关部门批准" "" "在旅游区（点）采矿"
theorem rule_ce9593fa4c29_13 (f : Key → Fact) :
    evaluate check_ce9593fa4c29_13 f = .opposed ↔ Opposed check_ce9593fa4c29_13 f :=
  opposed_iff _ _
example : probes check_ce9593fa4c29_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十八条（节选）　未经批准，任何单位和个人不得出租、转让、炒买炒卖墓穴。
批准或同意等前提
-/
def check_4c6156388635_18 : Clause := .ban "未经批准" "任何单位和个人" "出租、转让、炒买炒卖墓穴"
theorem rule_4c6156388635_18 (f : Key → Fact) :
    evaluate check_4c6156388635_18 f = .opposed ↔ Opposed check_4c6156388635_18 f :=
  opposed_iff _ _
example : probes check_4c6156388635_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第九条（节选）　建设者在提交项目建议书时，应当同时向市、县（市）水行政主管部门提交水资源论证报告。
阶段义务
-/
def check_a63113e4cea6_9 : Clause := .duty "建设者在提交项目建议书时" "" "同时向市、县（市）水行政主管部门提交水资源论证报告"
theorem rule_a63113e4cea6_9 (f : Key → Fact) :
    evaluate check_a63113e4cea6_9 f = .opposed ↔ Opposed check_a63113e4cea6_9 f :=
  opposed_iff _ _
example : probes check_a63113e4cea6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十八条（节选）　强制拆除违法建设时，违法建设治理机关应当通知当事人到场并取走违法建设内的财物。
阶段义务
-/
def check_8245e507c89a_18 : Clause := .duty "强制拆除违法建设时" "违法建设治理机关" "通知当事人到场并取走违法建设内的财物"
theorem rule_8245e507c89a_18 (f : Key → Fact) :
    evaluate check_8245e507c89a_18 f = .opposed ↔ Opposed check_8245e507c89a_18 f :=
  opposed_iff _ _
example : probes check_8245e507c89a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第六条（节选）　未经批准，任何单位和公民不得养犬。
批准或同意等前提
-/
def check_4db21f02bdcc_6 : Clause := .ban "未经批准" "任何单位和公民" "养犬"
theorem rule_4db21f02bdcc_6 (f : Key → Fact) :
    evaluate check_4db21f02bdcc_6 f = .opposed ↔ Opposed check_4db21f02bdcc_6 f :=
  opposed_iff _ _
example : probes check_4db21f02bdcc_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
