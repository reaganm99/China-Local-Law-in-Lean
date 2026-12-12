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

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十五条（节选）　政府组织建设的，市、县（市、区）人民政府应当统筹建设用地和建设费用。
条件义务
-/
def check_1854fdbb75aa_25 : Clause := .duty "政府组织建设的" "市、县（市、区）人民政府" "统筹建设用地和建设费用"
theorem rule_1854fdbb75aa_25 (f : Key → Fact) :
    evaluate check_1854fdbb75aa_25 f = .opposed ↔ Opposed check_1854fdbb75aa_25 f :=
  opposed_iff _ _
example : probes check_1854fdbb75aa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十四条（节选）　水污染突发事件已经或者可能涉及相邻行政区域的，事件发生地市、县人民政府和生态环境、水行政等相关部门应当立即通知相邻市、县人民政府和生态环境、水行政等相关部门。
条件义务
-/
def check_47cf90c40795_34 : Clause := .duty "水污染突发事件已经或者可能涉及相邻行政区域的" "事件发生地市、县人民政府和生态环境、水行政等相关部门" "立即通知相邻市、县人民政府和生态环境、水行政等相关部门"
theorem rule_47cf90c40795_34 (f : Key → Fact) :
    evaluate check_47cf90c40795_34 f = .opposed ↔ Opposed check_47cf90c40795_34 f :=
  opposed_iff _ _
example : probes check_47cf90c40795_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十四条（节选）　需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续。
条件义务
-/
def check_9c84fe52b9f0_14 : Clause := .duty "需要移动位置、扩大面积、延长时间的" "" "提前办理变更审批手续"
theorem rule_9c84fe52b9f0_14 (f : Key → Fact) :
    evaluate check_9c84fe52b9f0_14 f = .opposed ↔ Opposed check_9c84fe52b9f0_14 f :=
  opposed_iff _ _
example : probes check_9c84fe52b9f0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十八条（节选）　举办节日庆典、文体娱乐等大型活动临时占用城市道路及其他公共场所的，应当经城市市容和环境卫生主管部门批准。
条件义务
-/
def check_9c84fe52b9f0_18 : Clause := .duty "举办节日庆典、文体娱乐等大型活动临时占用城市道路及其他公共场所的" "" "经城市市容和环境卫生主管部门批准"
theorem rule_9c84fe52b9f0_18 (f : Key → Fact) :
    evaluate check_9c84fe52b9f0_18 f = .opposed ↔ Opposed check_9c84fe52b9f0_18 f :=
  opposed_iff _ _
example : probes check_9c84fe52b9f0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十五条（节选）　城市公共服务设施和市政基础设施更新涉及利用集体土地的，应当随同项目一并研究。
条件义务
-/
def check_5c2b80da91fe_25 : Clause := .duty "城市公共服务设施和市政基础设施更新涉及利用集体土地的" "" "随同项目一并研究"
theorem rule_5c2b80da91fe_25 (f : Key → Fact) :
    evaluate check_5c2b80da91fe_25 f = .opposed ↔ Opposed check_5c2b80da91fe_25 f :=
  opposed_iff _ _
example : probes check_5c2b80da91fe_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当建立激励引导机制，并保障其合法权益。
并列义务
-/
def check_5c2b80da91fe_28 : Clause := .both "市、县（市）、区人民政府" "建立激励引导机制" "保障其合法权益"
theorem rule_5c2b80da91fe_28 (f : Key → Fact) :
    evaluate check_5c2b80da91fe_28 f = .opposed ↔ Opposed check_5c2b80da91fe_28 f :=
  opposed_iff _ _
example : probes check_5c2b80da91fe_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二条（节选）　各县（市）人民政府应当将辖区内实施城市化管理的区域向社会公布，并报市人民政府备案。
并列义务
-/
def check_075d1a84ec31_2 : Clause := .both "各县（市）人民政府" "将辖区内实施城市化管理的区域向社会公布" "报市人民政府备案"
theorem rule_075d1a84ec31_2 (f : Key → Fact) :
    evaluate check_075d1a84ec31_2 f = .opposed ↔ Opposed check_075d1a84ec31_2 f :=
  opposed_iff _ _
example : probes check_075d1a84ec31_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十一条（节选）　违法行为涉嫌构成犯罪的，应当依法移送司法机关。
条件义务
-/
def check_075d1a84ec31_11 : Clause := .duty "违法行为涉嫌构成犯罪的" "" "依法移送司法机关"
theorem rule_075d1a84ec31_11 (f : Key → Fact) :
    evaluate check_075d1a84ec31_11 f = .opposed ↔ Opposed check_075d1a84ec31_11 f :=
  opposed_iff _ _
example : probes check_075d1a84ec31_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十八条（节选）　当事人提出的事实、理由或者证据成立的，城管执法部门应当采纳。
条件义务
-/
def check_075d1a84ec31_28 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "城管执法部门" "采纳"
theorem rule_075d1a84ec31_28 (f : Key → Fact) :
    evaluate check_075d1a84ec31_28 f = .opposed ↔ Opposed check_075d1a84ec31_28 f :=
  opposed_iff _ _
example : probes check_075d1a84ec31_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二十二条（节选）　公共服务设施适宜立体绿化的，应当实施立体绿化。
条件义务
-/
def check_8fc54c951ed8_22 : Clause := .duty "公共服务设施适宜立体绿化的" "" "实施立体绿化"
theorem rule_8fc54c951ed8_22 (f : Key → Fact) :
    evaluate check_8fc54c951ed8_22 f = .opposed ↔ Opposed check_8fc54c951ed8_22 f :=
  opposed_iff _ _
example : probes check_8fc54c951ed8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二十八条（节选）　经批准砍伐的，申请人应当按照伐一补三的原则在实施方案确定的地点补植树木。
条件义务
-/
def check_8fc54c951ed8_28 : Clause := .duty "经批准砍伐的" "申请人" "按照伐一补三的原则在实施方案确定的地点补植树木"
theorem rule_8fc54c951ed8_28 (f : Key → Fact) :
    evaluate check_8fc54c951ed8_28 f = .opposed ↔ Opposed check_8fc54c951ed8_28 f :=
  opposed_iff _ _
example : probes check_8fc54c951ed8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十五条（节选）　未经检测或者检测不符合规定标准的，不得燃用。
条件禁止
-/
def check_69e1f0ff1adc_15 : Clause := .ban "未经检测或者检测不符合规定标准的" "" "燃用"
theorem rule_69e1f0ff1adc_15 (f : Key → Fact) :
    evaluate check_69e1f0ff1adc_15 f = .opposed ↔ Opposed check_69e1f0ff1adc_15 f :=
  opposed_iff _ _
example : probes check_69e1f0ff1adc_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十七条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_69e1f0ff1adc_27 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_69e1f0ff1adc_27 (f : Key → Fact) :
    evaluate check_69e1f0ff1adc_27 f = .opposed ↔ Opposed check_69e1f0ff1adc_27 f :=
  opposed_iff _ _
example : probes check_69e1f0ff1adc_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十六条（节选）　市、县（市）、区人民政府及其有关部门应当落实国家和省规定的有关养老服务的税收优惠和行政事业性收费减免政策，并对落实情况进行监督检查。
并列义务
-/
def check_0f3e22b9d0dd_26 : Clause := .both "市、县（市）、区人民政府及其有关部门" "落实国家和省规定的有关养老服务的税收优惠和行政事业性收费减免政策" "对落实情况进行监督检查"
theorem rule_0f3e22b9d0dd_26 (f : Key → Fact) :
    evaluate check_0f3e22b9d0dd_26 f = .opposed ↔ Opposed check_0f3e22b9d0dd_26 f :=
  opposed_iff _ _
example : probes check_0f3e22b9d0dd_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十二条（节选）　因法律的制定、废止、修改或者政务服务有关部门职能承接、下放、取消、调整等事由变动政务服务事项的，政务服务有关部门应当及时提出更新目录的意见、建议。
条件义务
-/
def check_d835a1b409e5_12 : Clause := .duty "因法律的制定、废止、修改或者政务服务有关部门职能承接、下放、取消、调整等事由变动政务服务事项的" "政务服务有关部门" "及时提出更新目录的意见、建议"
theorem rule_d835a1b409e5_12 (f : Key → Fact) :
    evaluate check_d835a1b409e5_12 f = .opposed ↔ Opposed check_d835a1b409e5_12 f :=
  opposed_iff _ _
example : probes check_d835a1b409e5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十六条（节选）　申请材料不齐全或者不符合法定形式的，政务服务有关部门或者综合政务服务机构应当当场一次性书面告知申请人需要补齐补正的全部材料和时限要求。
条件义务
-/
def check_d835a1b409e5_36 : Clause := .duty "申请材料不齐全或者不符合法定形式的" "政务服务有关部门或者综合政务服务机构" "当场一次性书面告知申请人需要补齐补正的全部材料和时限要求"
theorem rule_d835a1b409e5_36 (f : Key → Fact) :
    evaluate check_d835a1b409e5_36 f = .opposed ↔ Opposed check_d835a1b409e5_36 f :=
  opposed_iff _ _
example : probes check_d835a1b409e5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第五十条（节选）　政务服务热线事项不属于本单位职责范围的，应当在24小时内退回热线工作机构并说明退回原因。
条件义务
-/
def check_d835a1b409e5_50 : Clause := .duty "政务服务热线事项不属于本单位职责范围的" "" "在24小时内退回热线工作机构并说明退回原因"
theorem rule_d835a1b409e5_50 (f : Key → Fact) :
    evaluate check_d835a1b409e5_50 f = .opposed ↔ Opposed check_d835a1b409e5_50 f :=
  opposed_iff _ _
example : probes check_d835a1b409e5_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第八条（节选）　燃气发展规划确需修改的，应当按照原程序报批、备案。
条件义务
-/
def check_d80167cab51c_8 : Clause := .duty "燃气发展规划确需修改的" "" "按照原程序报批、备案"
theorem rule_d80167cab51c_8 (f : Key → Fact) :
    evaluate check_d80167cab51c_8 f = .opposed ↔ Opposed check_d80167cab51c_8 f :=
  opposed_iff _ _
example : probes check_d80167cab51c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十七条（节选）　企业事业单位、行业协会以及其他社会组织应当依法定期排查、及时消除本单位、本行业存在的社会风险隐患，并向主管部门报告。
并列义务
-/
def check_04113739a785_17 : Clause := .both "企业事业单位、行业协会以及其他社会组织" "依法定期排查、及时消除本单位、本行业存在的社会风险隐患" "向主管部门报告"
theorem rule_04113739a785_17 (f : Key → Fact) :
    evaluate check_04113739a785_17 f = .opposed ↔ Opposed check_04113739a785_17 f :=
  opposed_iff _ _
example : probes check_04113739a785_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第十二条（节选）　未取得服务许可的，不得从事餐厨垃圾收集、运输和处理活动。
条件禁止
-/
def check_e2ec6d5a174b_12 : Clause := .ban "未取得服务许可的" "" "从事餐厨垃圾收集、运输和处理活动"
theorem rule_e2ec6d5a174b_12 (f : Key → Fact) :
    evaluate check_e2ec6d5a174b_12 f = .opposed ↔ Opposed check_e2ec6d5a174b_12 f :=
  opposed_iff _ _
example : probes check_e2ec6d5a174b_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
