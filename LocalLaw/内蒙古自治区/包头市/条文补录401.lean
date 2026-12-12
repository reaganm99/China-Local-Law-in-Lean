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

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十四条（节选）　举办者发现专利违法行为的，应当向市管理专利工作的部门举报。
条件义务
-/
def check_511dfeb2afa4_34 : Clause := .duty "举办者发现专利违法行为的" "" "向市管理专利工作的部门举报"
theorem rule_511dfeb2afa4_34 (f : Key → Fact) :
    evaluate check_511dfeb2afa4_34 f = .opposed ↔ Opposed check_511dfeb2afa4_34 f :=
  opposed_iff _ _
example : probes check_511dfeb2afa4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_3cb1c0258161_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_3cb1c0258161_29 (f : Key → Fact) :
    evaluate check_3cb1c0258161_29 f = .opposed ↔ Opposed check_3cb1c0258161_29 f :=
  opposed_iff _ _
example : probes check_3cb1c0258161_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十六条（节选）　对有关专门委员会的重要意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_3cb1c0258161_36 : Clause := .duty "对有关专门委员会的重要意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_3cb1c0258161_36 (f : Key → Fact) :
    evaluate check_3cb1c0258161_36 f = .opposed ↔ Opposed check_3cb1c0258161_36 f :=
  opposed_iff _ _
example : probes check_3cb1c0258161_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_3cb1c0258161_63 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_3cb1c0258161_63 (f : Key → Fact) :
    evaluate check_3cb1c0258161_63 f = .opposed ↔ Opposed check_3cb1c0258161_63 f :=
  opposed_iff _ _
example : probes check_3cb1c0258161_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十二条（节选）　要求保密的，调查委员会应当予以保密。
条件义务
-/
def check_d46332588422_72 : Clause := .duty "要求保密的" "调查委员会" "予以保密"
theorem rule_d46332588422_72 (f : Key → Fact) :
    evaluate check_d46332588422_72 f = .opposed ↔ Opposed check_d46332588422_72 f :=
  opposed_iff _ _
example : probes check_d46332588422_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十七条（节选）　已经在线收取规范化电子材料的，不得要求申请人再提供纸质材料。
条件禁止
-/
def check_bdab6769688f_27 : Clause := .ban "已经在线收取规范化电子材料的" "" "要求申请人再提供纸质材料"
theorem rule_bdab6769688f_27 (f : Key → Fact) :
    evaluate check_bdab6769688f_27 f = .opposed ↔ Opposed check_bdab6769688f_27 f :=
  opposed_iff _ _
example : probes check_bdab6769688f_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十九条（节选）　确需实施单项检查的，应当严格履行批准程序。
条件义务
-/
def check_bdab6769688f_49 : Clause := .duty "确需实施单项检查的" "" "严格履行批准程序"
theorem rule_bdab6769688f_49 (f : Key → Fact) :
    evaluate check_bdab6769688f_49 f = .opposed ↔ Opposed check_bdab6769688f_49 f :=
  opposed_iff _ _
example : probes check_bdab6769688f_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五十条（节选）　能够通过非现场监管的，不得入企检查。
条件禁止
-/
def check_bdab6769688f_50 : Clause := .ban "能够通过非现场监管的" "" "入企检查"
theorem rule_bdab6769688f_50 (f : Key → Fact) :
    evaluate check_bdab6769688f_50 f = .opposed ↔ Opposed check_bdab6769688f_50 f :=
  opposed_iff _ _
example : probes check_bdab6769688f_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十四条（节选）　新建、改建、扩建重大建设工程需要用水或者新增用水量的，建设单位应当在立项前向供水主管部门报送用水合理性评估和用水方案。
条件义务
-/
def check_dd076b7da067_14 : Clause := .duty "新建、改建、扩建重大建设工程需要用水或者新增用水量的" "建设单位" "在立项前向供水主管部门报送用水合理性评估和用水方案"
theorem rule_dd076b7da067_14 (f : Key → Fact) :
    evaluate check_dd076b7da067_14 f = .opposed ↔ Opposed check_dd076b7da067_14 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十八条（节选）　承担供水设施的勘察、设计、施工、监理单位应当具有相应的资质和执业资格，并严格执行国家和自治区有关技术标准和规范。
并列义务
-/
def check_dd076b7da067_18 : Clause := .both "承担供水设施的勘察、设计、施工、监理单位" "具有相应的资质和执业资格" "严格执行国家和自治区有关技术标准和规范"
theorem rule_dd076b7da067_18 (f : Key → Fact) :
    evaluate check_dd076b7da067_18 f = .opposed ↔ Opposed check_dd076b7da067_18 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_dd076b7da067_21 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_dd076b7da067_21 (f : Key → Fact) :
    evaluate check_dd076b7da067_21 f = .opposed ↔ Opposed check_dd076b7da067_21 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十二条（节选）　供水单位应当在安全保护范围内设置安全警示标志，并采取相应的保护措施。
并列义务
-/
def check_dd076b7da067_22 : Clause := .both "供水单位" "在安全保护范围内设置安全警示标志" "采取相应的保护措施"
theorem rule_dd076b7da067_22 (f : Key → Fact) :
    evaluate check_dd076b7da067_22 f = .opposed ↔ Opposed check_dd076b7da067_22 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十九条（节选）　因施工给相关单位和个人造成财产损失的，应当恢复原状或者给予补偿。
条件义务
-/
def check_dd076b7da067_29 : Clause := .duty "因施工给相关单位和个人造成财产损失的" "" "恢复原状或者给予补偿"
theorem rule_dd076b7da067_29 (f : Key → Fact) :
    evaluate check_dd076b7da067_29 f = .opposed ↔ Opposed check_dd076b7da067_29 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十三条（节选）　造成道路、绿化等设施损毁的，应当恢复原状或者给予补偿。
条件义务
-/
def check_dd076b7da067_33 : Clause := .duty "造成道路、绿化等设施损毁的" "" "恢复原状或者给予补偿"
theorem rule_dd076b7da067_33 (f : Key → Fact) :
    evaluate check_dd076b7da067_33 f = .opposed ↔ Opposed check_dd076b7da067_33 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十五条（节选）　因抢修供水设施给相关单位和个人造成财产损失的，应当恢复原状或者给予补偿。
条件义务
-/
def check_dd076b7da067_35 : Clause := .duty "因抢修供水设施给相关单位和个人造成财产损失的" "" "恢复原状或者给予补偿"
theorem rule_dd076b7da067_35 (f : Key → Fact) :
    evaluate check_dd076b7da067_35 f = .opposed ↔ Opposed check_dd076b7da067_35 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十七条（节选）　确需移位的，应当征得供水单位同意。
条件义务
-/
def check_dd076b7da067_57 : Clause := .duty "确需移位的" "" "征得供水单位同意"
theorem rule_dd076b7da067_57 (f : Key → Fact) :
    evaluate check_dd076b7da067_57 f = .opposed ↔ Opposed check_dd076b7da067_57 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_62d4cfe243e5_10 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_62d4cfe243e5_10 (f : Key → Fact) :
    evaluate check_62d4cfe243e5_10 f = .opposed ↔ Opposed check_62d4cfe243e5_10 f :=
  opposed_iff _ _
example : probes check_62d4cfe243e5_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十七条（节选）　供热单位按照市和旗县区人民政府、稀土高新技术产业开发区管理机构的决定提前供热或者延期停热的，市和旗县区人民政府、稀土高新技术产业开发区管理机构应当给予适当补贴。
条件义务
-/
def check_62d4cfe243e5_17 : Clause := .duty "供热单位按照市和旗县区人民政府、稀土高新技术产业开发区管理机构的决定提前供热或者延期停热的" "市和旗县区人民政府、稀土高新技术产业开发区管理机构" "给予适当补贴"
theorem rule_62d4cfe243e5_17 (f : Key → Fact) :
    evaluate check_62d4cfe243e5_17 f = .opposed ↔ Opposed check_62d4cfe243e5_17 f :=
  opposed_iff _ _
example : probes check_62d4cfe243e5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十九条（节选）　热源单位给供热单位造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_62d4cfe243e5_19 : Clause := .duty "热源单位给供热单位造成损失的" "" "依法承担赔偿责任"
theorem rule_62d4cfe243e5_19 (f : Key → Fact) :
    evaluate check_62d4cfe243e5_19 f = .opposed ↔ Opposed check_62d4cfe243e5_19 f :=
  opposed_iff _ _
example : probes check_62d4cfe243e5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第三十二条（节选）　供热单位应当在四十八小时内予以解决，并将解决结果反馈热用户和督办单位。
并列义务
-/
def check_62d4cfe243e5_32 : Clause := .both "供热单位" "在四十八小时内予以解决" "将解决结果反馈热用户和督办单位"
theorem rule_62d4cfe243e5_32 (f : Key → Fact) :
    evaluate check_62d4cfe243e5_32 f = .opposed ↔ Opposed check_62d4cfe243e5_32 f :=
  opposed_iff _ _
example : probes check_62d4cfe243e5_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十六条（节选）　用人单位根据实际需要安排劳动者在法定正常工作时间以外工作的，应当按照《中华人民共和国劳动法》第四十四条规定支付劳动者延长工作时间的工资。
条件义务
-/
def check_14d503fd401a_16 : Clause := .duty "用人单位根据实际需要安排劳动者在法定正常工作时间以外工作的" "" "按照《中华人民共和国劳动法》第四十四条规定支付劳动者延长工作时间的工资"
theorem rule_14d503fd401a_16 (f : Key → Fact) :
    evaluate check_14d503fd401a_16 f = .opposed ↔ Opposed check_14d503fd401a_16 f :=
  opposed_iff _ _
example : probes check_14d503fd401a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第三十一条（节选）　各级工会组织发现用人单位有拖欠或者克扣工资等违法行为的，应当要求其改正。
条件义务
-/
def check_14d503fd401a_31 : Clause := .duty "各级工会组织发现用人单位有拖欠或者克扣工资等违法行为的" "" "要求其改正"
theorem rule_14d503fd401a_31 (f : Key → Fact) :
    evaluate check_14d503fd401a_31 f = .opposed ↔ Opposed check_14d503fd401a_31 f :=
  opposed_iff _ _
example : probes check_14d503fd401a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十条（节选）　确需变更的，必须经商业网点行政主管部门审核后按原审批程序报批。
条件义务
-/
def check_16cacf10d39e_10 : Clause := .duty "确需变更的" "" "经商业网点行政主管部门审核后按原审批程序报批"
theorem rule_16cacf10d39e_10 (f : Key → Fact) :
    evaluate check_16cacf10d39e_10 f = .opposed ↔ Opposed check_16cacf10d39e_10 f :=
  opposed_iff _ _
example : probes check_16cacf10d39e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十九条（节选）　确因城市建设、改造需要拆除的，应当经商网点行政主管部门批准。
条件义务
-/
def check_16cacf10d39e_19 : Clause := .duty "确因城市建设、改造需要拆除的" "" "经商网点行政主管部门批准"
theorem rule_16cacf10d39e_19 (f : Key → Fact) :
    evaluate check_16cacf10d39e_19 f = .opposed ↔ Opposed check_16cacf10d39e_19 f :=
  opposed_iff _ _
example : probes check_16cacf10d39e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七条（节选）　城乡规划主管部门应当及时受理规划查询，并按照政府信息公开有关规定提供相关信息。
并列义务
-/
def check_4bcc27febdad_7 : Clause := .both "城乡规划主管部门" "及时受理规划查询" "按照政府信息公开有关规定提供相关信息"
theorem rule_4bcc27febdad_7 (f : Key → Fact) :
    evaluate check_4bcc27febdad_7 f = .opposed ↔ Opposed check_4bcc27febdad_7 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十四条（节选）　给当事人造成损失的，应当依法给予赔偿。
条件义务
-/
def check_4bcc27febdad_44 : Clause := .duty "给当事人造成损失的" "" "依法给予赔偿"
theorem rule_4bcc27febdad_44 (f : Key → Fact) :
    evaluate check_4bcc27febdad_44 f = .opposed ↔ Opposed check_4bcc27febdad_44 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十五条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向市、旗县区人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_4bcc27febdad_45 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向市、旗县区人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府申请办理建设工程规划许可证"
theorem rule_4bcc27febdad_45 (f : Key → Fact) :
    evaluate check_4bcc27febdad_45 f = .opposed ↔ Opposed check_4bcc27febdad_45 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十二条（节选）　城乡公共服务设施确需结合规划道路、河道、绿化等公共用地进行安排的，城乡规划主管部门应当报市人民政府批准。
条件义务
-/
def check_4bcc27febdad_52 : Clause := .duty "城乡公共服务设施确需结合规划道路、河道、绿化等公共用地进行安排的" "城乡规划主管部门" "报市人民政府批准"
theorem rule_4bcc27febdad_52 (f : Key → Fact) :
    evaluate check_4bcc27febdad_52 f = .opposed ↔ Opposed check_4bcc27febdad_52 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十四条（节选）　毗邻机场、气象台（站）、地震台（站）、电台、电视台和通讯设施新建、扩建、改建建设工程的，应当在净空、视距、传输、抗干扰、隐蔽伪装等方面符合其专业控制要求。
条件义务
-/
def check_4bcc27febdad_54 : Clause := .duty "毗邻机场、气象台（站）、地震台（站）、电台、电视台和通讯设施新建、扩建、改建建设工程的" "" "在净空、视距、传输、抗干扰、隐蔽伪装等方面符合其专业控制要求"
theorem rule_4bcc27febdad_54 (f : Key → Fact) :
    evaluate check_4bcc27febdad_54 f = .opposed ↔ Opposed check_4bcc27febdad_54 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第六十一条（节选）　修改苏木乡、嘎查村庄规划的，应当按照原审批程序报批。
条件义务
-/
def check_4bcc27febdad_61 : Clause := .duty "修改苏木乡、嘎查村庄规划的" "" "按照原审批程序报批"
theorem rule_4bcc27febdad_61 (f : Key → Fact) :
    evaluate check_4bcc27febdad_61 f = .opposed ↔ Opposed check_4bcc27febdad_61 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第六十五条（节选）　需要调整的，应当向城乡规划主管部门提出书面申请。
条件义务
-/
def check_4bcc27febdad_65 : Clause := .duty "需要调整的" "" "向城乡规划主管部门提出书面申请"
theorem rule_4bcc27febdad_65 (f : Key → Fact) :
    evaluate check_4bcc27febdad_65 f = .opposed ↔ Opposed check_4bcc27febdad_65 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十三条（节选）　因撤销行政许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_4bcc27febdad_73 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_4bcc27febdad_73 (f : Key → Fact) :
    evaluate check_4bcc27febdad_73 f = .opposed ↔ Opposed check_4bcc27febdad_73 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十一条（节选）　新建、改建、扩建道路的，建设单位应当按照城市公共交通发展专项规划建设首末站、中途停靠站、公共汽车专用道。
条件义务
-/
def check_843d252c2bb0_11 : Clause := .duty "新建、改建、扩建道路的" "建设单位" "按照城市公共交通发展专项规划建设首末站、中途停靠站、公共汽车专用道"
theorem rule_843d252c2bb0_11 (f : Key → Fact) :
    evaluate check_843d252c2bb0_11 f = .opposed ↔ Opposed check_843d252c2bb0_11 f :=
  opposed_iff _ _
example : probes check_843d252c2bb0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十六条（节选）　客运线路和站点进行调整的，运营企业应当根据调整情况对相关站牌及时进行设置、调整。
条件义务
-/
def check_843d252c2bb0_16 : Clause := .duty "客运线路和站点进行调整的" "运营企业" "根据调整情况对相关站牌及时进行设置、调整"
theorem rule_843d252c2bb0_16 (f : Key → Fact) :
    evaluate check_843d252c2bb0_16 f = .opposed ↔ Opposed check_843d252c2bb0_16 f :=
  opposed_iff _ _
example : probes check_843d252c2bb0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十七条（节选）　运营企业利用城市公共汽车客运服务设施和车辆设置广告的，不得有覆盖站牌标识和车辆运营标识、妨碍车辆安全行驶等情形。
条件禁止
-/
def check_843d252c2bb0_17 : Clause := .ban "运营企业利用城市公共汽车客运服务设施和车辆设置广告的" "" "有覆盖站牌标识和车辆运营标识、妨碍车辆安全行驶等情形"
theorem rule_843d252c2bb0_17 (f : Key → Fact) :
    evaluate check_843d252c2bb0_17 f = .opposed ↔ Opposed check_843d252c2bb0_17 f :=
  opposed_iff _ _
example : probes check_843d252c2bb0_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十六条（节选）　对城市更新项目实施方案进行审查时涉及有关部门管理事项的，应当征求有关部门意见。
条件义务
-/
def check_ece0151f5db6_16 : Clause := .duty "对城市更新项目实施方案进行审查时涉及有关部门管理事项的" "" "征求有关部门意见"
theorem rule_ece0151f5db6_16 (f : Key → Fact) :
    evaluate check_ece0151f5db6_16 f = .opposed ↔ Opposed check_ece0151f5db6_16 f :=
  opposed_iff _ _
example : probes check_ece0151f5db6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十九条（节选）　老旧小区既有多层住宅加装电梯的，应当依法由业主表决确定。
条件义务
-/
def check_ece0151f5db6_19 : Clause := .duty "老旧小区既有多层住宅加装电梯的" "" "依法由业主表决确定"
theorem rule_ece0151f5db6_19 (f : Key → Fact) :
    evaluate check_ece0151f5db6_19 f = .opposed ↔ Opposed check_ece0151f5db6_19 f :=
  opposed_iff _ _
example : probes check_ece0151f5db6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十条（节选）　涉及历史文化街区、名镇名村、传统村落、不可移动文物、历史建筑、古树名木的，应当按照有关法律、法规予以保护和合理利用。
条件义务
-/
def check_ece0151f5db6_30 : Clause := .duty "涉及历史文化街区、名镇名村、传统村落、不可移动文物、历史建筑、古树名木的" "" "按照有关法律、法规予以保护和合理利用"
theorem rule_ece0151f5db6_30 (f : Key → Fact) :
    evaluate check_ece0151f5db6_30 f = .opposed ↔ Opposed check_ece0151f5db6_30 f :=
  opposed_iff _ _
example : probes check_ece0151f5db6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十六条（节选）　需要无偿移交基础设施和公共服务设施等的，有关部门和单位应当做好移交接收工作和后续管理工作。
条件义务
-/
def check_ece0151f5db6_36 : Clause := .duty "需要无偿移交基础设施和公共服务设施等的" "有关部门和单位" "做好移交接收工作和后续管理工作"
theorem rule_ece0151f5db6_36 (f : Key → Fact) :
    evaluate check_ece0151f5db6_36 f = .opposed ↔ Opposed check_ece0151f5db6_36 f :=
  opposed_iff _ _
example : probes check_ece0151f5db6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第七条（节选）　市、区人民政府城市绿化主管部门应当向社会公开投诉、举报的受理渠道，并依法及时处理。
并列义务
-/
def check_fb6ea4ccd338_7 : Clause := .both "市、区人民政府城市绿化主管部门" "向社会公开投诉、举报的受理渠道" "依法及时处理"
theorem rule_fb6ea4ccd338_7 (f : Key → Fact) :
    evaluate check_fb6ea4ccd338_7 f = .opposed ↔ Opposed check_fb6ea4ccd338_7 f :=
  opposed_iff _ _
example : probes check_fb6ea4ccd338_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第二十九条（节选）　经维修治理后仍不达标的，应当停止使用。
条件义务
-/
def check_c5a1cc5473a8_29 : Clause := .duty "经维修治理后仍不达标的" "" "停止使用"
theorem rule_c5a1cc5473a8_29 (f : Key → Fact) :
    evaluate check_c5a1cc5473a8_29 f = .opposed ↔ Opposed check_c5a1cc5473a8_29 f :=
  opposed_iff _ _
example : probes check_c5a1cc5473a8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十四条（节选）　因上述情形调整女职工工作岗位的，应当征得女职工本人同意。
条件义务
-/
def check_a0e9d924ed5c_24 : Clause := .duty "因上述情形调整女职工工作岗位的" "" "征得女职工本人同意"
theorem rule_a0e9d924ed5c_24 (f : Key → Fact) :
    evaluate check_a0e9d924ed5c_24 f = .opposed ↔ Opposed check_a0e9d924ed5c_24 f :=
  opposed_iff _ _
example : probes check_a0e9d924ed5c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第七条（节选）　市、旗县区人民政府市政设施主管部门应当及时处理投诉和举报，并将处理结果反馈投诉人、举报人。
并列义务
-/
def check_2adbdcce9b70_7 : Clause := .both "市、旗县区人民政府市政设施主管部门" "及时处理投诉和举报" "将处理结果反馈投诉人、举报人"
theorem rule_2adbdcce9b70_7 (f : Key → Fact) :
    evaluate check_2adbdcce9b70_7 f = .opposed ↔ Opposed check_2adbdcce9b70_7 f :=
  opposed_iff _ _
example : probes check_2adbdcce9b70_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十二条（节选）　凡是利用城市道路空间设置相关设施的，应当纳入统一管理。
条件义务
-/
def check_2adbdcce9b70_32 : Clause := .duty "凡是利用城市道路空间设置相关设施的" "" "纳入统一管理"
theorem rule_2adbdcce9b70_32 (f : Key → Fact) :
    evaluate check_2adbdcce9b70_32 f = .opposed ↔ Opposed check_2adbdcce9b70_32 f :=
  opposed_iff _ _
example : probes check_2adbdcce9b70_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第十六条（节选）　确实无法资源化利用的，应当由建筑垃圾运输单位交由建筑垃圾消纳场进行无害化处理。
条件义务
-/
def check_93474a5f59a9_16 : Clause := .duty "确实无法资源化利用的" "" "由建筑垃圾运输单位交由建筑垃圾消纳场进行无害化处理"
theorem rule_93474a5f59a9_16 (f : Key → Fact) :
    evaluate check_93474a5f59a9_16 f = .opposed ↔ Opposed check_93474a5f59a9_16 f :=
  opposed_iff _ _
example : probes check_93474a5f59a9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第二十三条（节选）　建筑垃圾消纳场达到设计容量无法继续消纳的，运营单位应当在停止消纳三十日前书面报告所在地旗县区人民政府市容环境卫生主管部门。
条件义务
-/
def check_93474a5f59a9_23 : Clause := .duty "建筑垃圾消纳场达到设计容量无法继续消纳的" "运营单位" "在停止消纳三十日前书面报告所在地旗县区人民政府市容环境卫生主管部门"
theorem rule_93474a5f59a9_23 (f : Key → Fact) :
    evaluate check_93474a5f59a9_23 f = .opposed ↔ Opposed check_93474a5f59a9_23 f :=
  opposed_iff _ _
example : probes check_93474a5f59a9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十一条（节选）　委托物业服务人履行雷电防护装置日常检查、维护责任的，应当在物业服务合同中约定相关权利和义务。
条件义务
-/
def check_fbcaefad7311_21 : Clause := .duty "委托物业服务人履行雷电防护装置日常检查、维护责任的" "" "在物业服务合同中约定相关权利和义务"
theorem rule_fbcaefad7311_21 (f : Key → Fact) :
    evaluate check_fbcaefad7311_21 f = .opposed ↔ Opposed check_fbcaefad7311_21 f :=
  opposed_iff _ _
example : probes check_fbcaefad7311_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十四条（节选）　在实施人工影响天气作业过程中造成人员伤亡、财产损失的，市、旗县区人民政府应当组织有关部门、苏木乡镇人民政府、街道办事处依法做好事故调查处理工作。
条件义务
-/
def check_fbcaefad7311_24 : Clause := .duty "在实施人工影响天气作业过程中造成人员伤亡、财产损失的" "市、旗县区人民政府" "组织有关部门、苏木乡镇人民政府、街道办事处依法做好事故调查处理工作"
theorem rule_fbcaefad7311_24 (f : Key → Fact) :
    evaluate check_fbcaefad7311_24 f = .opposed ↔ Opposed check_fbcaefad7311_24 f :=
  opposed_iff _ _
example : probes check_fbcaefad7311_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二十三条（节选）　单位和个人在生产建设中造成水土流失的，应当按照水土保持方案和国家规定的水土流失防治相关标准进行治理。
条件义务
-/
def check_c36a0377ffda_23 : Clause := .duty "单位和个人在生产建设中造成水土流失的" "" "按照水土保持方案和国家规定的水土流失防治相关标准进行治理"
theorem rule_c36a0377ffda_23 (f : Key → Fact) :
    evaluate check_c36a0377ffda_23 f = .opposed ↔ Opposed check_c36a0377ffda_23 f :=
  opposed_iff _ _
example : probes check_c36a0377ffda_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第十七条（节选）　因自然灾害等原因使水源不能满足本地区正常用水的，旗县区人民政府水行政主管部门应当及时核减用水计划。
条件义务
-/
def check_58721e56d333_17 : Clause := .duty "因自然灾害等原因使水源不能满足本地区正常用水的" "旗县区人民政府水行政主管部门" "及时核减用水计划"
theorem rule_58721e56d333_17 (f : Key → Fact) :
    evaluate check_58721e56d333_17 f = .opposed ↔ Opposed check_58721e56d333_17 f :=
  opposed_iff _ _
example : probes check_58721e56d333_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第九条（节选）　河道整治工程项目符合国家、自治区规定的建设工程项目招标范围和规定标准的，应当依法进行招标。
条件义务
-/
def check_882f73f9d970_9 : Clause := .duty "河道整治工程项目符合国家、自治区规定的建设工程项目招标范围和规定标准的" "" "依法进行招标"
theorem rule_882f73f9d970_9 (f : Key → Fact) :
    evaluate check_882f73f9d970_9 f = .opposed ↔ Opposed check_882f73f9d970_9 f :=
  opposed_iff _ _
example : probes check_882f73f9d970_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三十条（节选）　汛期影响防洪安全的，应当服从紧急处理决定。
条件义务
-/
def check_882f73f9d970_30 : Clause := .duty "汛期影响防洪安全的" "" "服从紧急处理决定"
theorem rule_882f73f9d970_30 (f : Key → Fact) :
    evaluate check_882f73f9d970_30 f = .opposed ↔ Opposed check_882f73f9d970_30 f :=
  opposed_iff _ _
example : probes check_882f73f9d970_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第二十六条（节选）　在湿地保护范围内从事割草、割芦苇、放牧、捕鱼、采药等活动的，应当在旗县区人民政府公布的时限和范围内进行。
条件义务
-/
def check_3a11f916d54c_26 : Clause := .duty "在湿地保护范围内从事割草、割芦苇、放牧、捕鱼、采药等活动的" "" "在旗县区人民政府公布的时限和范围内进行"
theorem rule_3a11f916d54c_26 (f : Key → Fact) :
    evaluate check_3a11f916d54c_26 f = .opposed ↔ Opposed check_3a11f916d54c_26 f :=
  opposed_iff _ _
example : probes check_3a11f916d54c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十八条（节选）　瓶装燃气经营企业的燃气气瓶残液量超过规定的，应当先抽出残液后再充装燃气。
条件义务
-/
def check_7ab5320e6888_18 : Clause := .duty "瓶装燃气经营企业的燃气气瓶残液量超过规定的" "" "先抽出残液后再充装燃气"
theorem rule_7ab5320e6888_18 (f : Key → Fact) :
    evaluate check_7ab5320e6888_18 f = .opposed ↔ Opposed check_7ab5320e6888_18 f :=
  opposed_iff _ _
example : probes check_7ab5320e6888_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十三条（节选）　燃气供气站点、室内公共场所、地下建筑物内使用燃气的，应当安装使用燃气泄漏安全保护装置。
条件义务
-/
def check_7ab5320e6888_33 : Clause := .duty "燃气供气站点、室内公共场所、地下建筑物内使用燃气的" "" "安装使用燃气泄漏安全保护装置"
theorem rule_7ab5320e6888_33 (f : Key → Fact) :
    evaluate check_7ab5320e6888_33 f = .opposed ↔ Opposed check_7ab5320e6888_33 f :=
  opposed_iff _ _
example : probes check_7ab5320e6888_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二十七条（节选）　项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的，物业服务人应当及时更换并予以公示。
条件义务
-/
def check_e2279b50fbf3_27 : Clause := .duty "项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的" "物业服务人" "及时更换并予以公示"
theorem rule_e2279b50fbf3_27 (f : Key → Fact) :
    evaluate check_e2279b50fbf3_27 f = .opposed ↔ Opposed check_e2279b50fbf3_27 f :=
  opposed_iff _ _
example : probes check_e2279b50fbf3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十条（节选）　因保护和管理工作确需修改的，应当按照批准权限和程序办理。
条件义务
-/
def check_36e36358ffd1_10 : Clause := .duty "因保护和管理工作确需修改的" "" "按照批准权限和程序办理"
theorem rule_36e36358ffd1_10 (f : Key → Fact) :
    evaluate check_36e36358ffd1_10 f = .opposed ↔ Opposed check_36e36358ffd1_10 f :=
  opposed_iff _ _
example : probes check_36e36358ffd1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十八条（节选）　使用其他农药可能对人体产生危害的，应当设立有害标识予以警示。
条件义务
-/
def check_36e36358ffd1_28 : Clause := .duty "使用其他农药可能对人体产生危害的" "" "设立有害标识予以警示"
theorem rule_36e36358ffd1_28 (f : Key → Fact) :
    evaluate check_36e36358ffd1_28 f = .opposed ↔ Opposed check_36e36358ffd1_28 f :=
  opposed_iff _ _
example : probes check_36e36358ffd1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第十七条（节选）　因过量开采地下饮用水导致地面沉降、水质恶化不宜继续开采的，市人民政府水行政主管部门应当会同自然资源主管部门向市人民政府报告。
条件义务
-/
def check_bf934df222ff_17 : Clause := .duty "因过量开采地下饮用水导致地面沉降、水质恶化不宜继续开采的" "市人民政府水行政主管部门" "会同自然资源主管部门向市人民政府报告"
theorem rule_bf934df222ff_17 (f : Key → Fact) :
    evaluate check_bf934df222ff_17 f = .opposed ↔ Opposed check_bf934df222ff_17 f :=
  opposed_iff _ _
example : probes check_bf934df222ff_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
