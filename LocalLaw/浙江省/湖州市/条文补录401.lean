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

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十九条（节选）　主管部门需要具备专业技术条件的部门和机构提供支持的，有关部门和机构应当予以配合协作。
条件义务
-/
def check_3e788260db51_29 : Clause := .duty "主管部门需要具备专业技术条件的部门和机构提供支持的" "有关部门和机构" "予以配合协作"
theorem rule_3e788260db51_29 (f : Key → Fact) :
    evaluate check_3e788260db51_29 f = .opposed ↔ Opposed check_3e788260db51_29 f :=
  opposed_iff _ _
example : probes check_3e788260db51_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第六条（节选）　审查中发现可能存在不符合宪法规定、宪法原则和宪法精神情形的，应当及时向上一级人民代表大会常务委员会书面报告。
条件义务
-/
def check_b1d85655ba10_6 : Clause := .duty "审查中发现可能存在不符合宪法规定、宪法原则和宪法精神情形的" "" "及时向上一级人民代表大会常务委员会书面报告"
theorem rule_b1d85655ba10_6 (f : Key → Fact) :
    evaluate check_b1d85655ba10_6 f = .opposed ↔ Opposed check_b1d85655ba10_6 f :=
  opposed_iff _ _
example : probes check_b1d85655ba10_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第十四条（节选）　收容的流浪犬能够查明养犬人身份信息的，应当通知养犬人在七日内领回。
条件义务
-/
def check_cc49ff1c59b4_14 : Clause := .duty "收容的流浪犬能够查明养犬人身份信息的" "" "通知养犬人在七日内领回"
theorem rule_cc49ff1c59b4_14 (f : Key → Fact) :
    evaluate check_cc49ff1c59b4_14 f = .opposed ↔ Opposed check_cc49ff1c59b4_14 f :=
  opposed_iff _ _
example : probes check_cc49ff1c59b4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第六条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_1a654801c6bd_6 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_1a654801c6bd_6 (f : Key → Fact) :
    evaluate check_1a654801c6bd_6 f = .opposed ↔ Opposed check_1a654801c6bd_6 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第七条（节选）　市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料。
条件义务
-/
def check_1a654801c6bd_7 : Clause := .duty "市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料"
theorem rule_1a654801c6bd_7 (f : Key → Fact) :
    evaluate check_1a654801c6bd_7 f = .opposed ↔ Opposed check_1a654801c6bd_7 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第十一条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_1a654801c6bd_11 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_1a654801c6bd_11 (f : Key → Fact) :
    evaluate check_1a654801c6bd_11 f = .opposed ↔ Opposed check_1a654801c6bd_11 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第二十六条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1a654801c6bd_26 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1a654801c6bd_26 (f : Key → Fact) :
    evaluate check_1a654801c6bd_26 f = .opposed ↔ Opposed check_1a654801c6bd_26 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十七条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_1a654801c6bd_37 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_1a654801c6bd_37 (f : Key → Fact) :
    evaluate check_1a654801c6bd_37 f = .opposed ↔ Opposed check_1a654801c6bd_37 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第五十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_1a654801c6bd_51 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_1a654801c6bd_51 (f : Key → Fact) :
    evaluate check_1a654801c6bd_51 f = .opposed ↔ Opposed check_1a654801c6bd_51 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第八条（节选）　已建居民住宅区配套建设的体育健身设施未达到规定要求的，区县人民政府应当结合老旧小区改造、新农村建设等工程统筹配置。
条件义务
-/
def check_62ccfc1bdc97_8 : Clause := .duty "已建居民住宅区配套建设的体育健身设施未达到规定要求的" "区县人民政府" "结合老旧小区改造、新农村建设等工程统筹配置"
theorem rule_62ccfc1bdc97_8 (f : Key → Fact) :
    evaluate check_62ccfc1bdc97_8 f = .opposed ↔ Opposed check_62ccfc1bdc97_8 f :=
  opposed_iff _ _
example : probes check_62ccfc1bdc97_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第八条（节选）　从事客运出租汽车经营的，应当取得巡游车经营许可证或者网约车经营许可证。
条件义务
-/
def check_7a0e1e066337_8 : Clause := .duty "从事客运出租汽车经营的" "" "取得巡游车经营许可证或者网约车经营许可证"
theorem rule_7a0e1e066337_8 (f : Key → Fact) :
    evaluate check_7a0e1e066337_8 f = .opposed ↔ Opposed check_7a0e1e066337_8 f :=
  opposed_iff _ _
example : probes check_7a0e1e066337_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第十四条（节选）　自然人申请的，应当取得客运出租汽车驾驶员从业资格证。
条件义务
-/
def check_7a0e1e066337_14 : Clause := .duty "自然人申请的" "" "取得客运出租汽车驾驶员从业资格证"
theorem rule_7a0e1e066337_14 (f : Key → Fact) :
    evaluate check_7a0e1e066337_14 f = .opposed ↔ Opposed check_7a0e1e066337_14 f :=
  opposed_iff _ _
example : probes check_7a0e1e066337_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十四条（节选）　车站、码头、医院、旅游景区等公共场所的建设运营单位应当合理设置客运出租汽车候客区等服务设施，并加强维护管理。
并列义务
-/
def check_7a0e1e066337_24 : Clause := .both "车站、码头、医院、旅游景区等公共场所的建设运营单位" "合理设置客运出租汽车候客区等服务设施" "加强维护管理"
theorem rule_7a0e1e066337_24 (f : Key → Fact) :
    evaluate check_7a0e1e066337_24 f = .opposed ↔ Opposed check_7a0e1e066337_24 f :=
  opposed_iff _ _
example : probes check_7a0e1e066337_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十七条（节选）　经济困难的失能老年人家庭等需要进行无障碍设施改造或者配置基本生活辅助器具的，市、区县人民政府应当按照有关规定给予补助。
条件义务
-/
def check_0f1d40b64078_17 : Clause := .duty "经济困难的失能老年人家庭等需要进行无障碍设施改造或者配置基本生活辅助器具的" "市、区县人民政府" "按照有关规定给予补助"
theorem rule_0f1d40b64078_17 (f : Key → Fact) :
    evaluate check_0f1d40b64078_17 f = .opposed ↔ Opposed check_0f1d40b64078_17 f :=
  opposed_iff _ _
example : probes check_0f1d40b64078_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十二条（节选）　各级人民政府设立的居家养老服务机构委托专业组织、机构运营管理的，应当通过公开招标等方式确定。
条件义务
-/
def check_0f1d40b64078_22 : Clause := .duty "各级人民政府设立的居家养老服务机构委托专业组织、机构运营管理的" "" "通过公开招标等方式确定"
theorem rule_0f1d40b64078_22 (f : Key → Fact) :
    evaluate check_0f1d40b64078_22 f = .opposed ↔ Opposed check_0f1d40b64078_22 f :=
  opposed_iff _ _
example : probes check_0f1d40b64078_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十九条（节选）　民政部门应当会同相关部门建立居家养老服务机构及其从业人员信用管理制度，并采取差异化监管措施。
并列义务
-/
def check_0f1d40b64078_39 : Clause := .both "民政部门" "会同相关部门建立居家养老服务机构及其从业人员信用管理制度" "采取差异化监管措施"
theorem rule_0f1d40b64078_39 (f : Key → Fact) :
    evaluate check_0f1d40b64078_39 f = .opposed ↔ Opposed check_0f1d40b64078_39 f :=
  opposed_iff _ _
example : probes check_0f1d40b64078_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十六条（节选）　企业、科研机构等申请在公共基础设施上搭建智能网联车辆设施设备的，公安、交通运输、住房和城乡建设等部门应当依法予以支持。
条件义务
-/
def check_88b65eb38de8_26 : Clause := .duty "企业、科研机构等申请在公共基础设施上搭建智能网联车辆设施设备的" "公安、交通运输、住房和城乡建设等部门" "依法予以支持"
theorem rule_88b65eb38de8_26 (f : Key → Fact) :
    evaluate check_88b65eb38de8_26 f = .opposed ↔ Opposed check_88b65eb38de8_26 f :=
  opposed_iff _ _
example : probes check_88b65eb38de8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第三十条（节选）　开展智能网联汽车创新应用活动的，应当按照国家规定购买机动车交通事故责任强制保险、承运人责任保险。
条件义务
-/
def check_88b65eb38de8_30 : Clause := .duty "开展智能网联汽车创新应用活动的" "" "按照国家规定购买机动车交通事故责任强制保险、承运人责任保险"
theorem rule_88b65eb38de8_30 (f : Key → Fact) :
    evaluate check_88b65eb38de8_30 f = .opposed ↔ Opposed check_88b65eb38de8_30 f :=
  opposed_iff _ _
example : probes check_88b65eb38de8_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十八条（节选）　合法权益受到侵害的未成年人、残疾人、老年人、妇女因经济困难依法申请法律援助或者具备其他法定情形的，法律援助机构应当提供便捷高效的法律援助服务。
条件义务
-/
def check_595fdbf562f6_28 : Clause := .duty "合法权益受到侵害的未成年人、残疾人、老年人、妇女因经济困难依法申请法律援助或者具备其他法定情形的" "法律援助机构" "提供便捷高效的法律援助服务"
theorem rule_595fdbf562f6_28 (f : Key → Fact) :
    evaluate check_595fdbf562f6_28 f = .opposed ↔ Opposed check_595fdbf562f6_28 f :=
  opposed_iff _ _
example : probes check_595fdbf562f6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十一条（节选）　市、区县文化广电旅游主管部门应当对列入保护名录的民俗、礼仪等进行记录，并妥善保存。
并列义务
-/
def check_c360b4b296aa_11 : Clause := .both "市、区县文化广电旅游主管部门" "对列入保护名录的民俗、礼仪等进行记录" "妥善保存"
theorem rule_c360b4b296aa_11 (f : Key → Fact) :
    evaluate check_c360b4b296aa_11 f = .opposed ↔ Opposed check_c360b4b296aa_11 f :=
  opposed_iff _ _
example : probes check_c360b4b296aa_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第九条（节选）　业主委员会、物业服务人、业主以及有关组织和个人参与基层治理、文明建设等活动表现突出的，市、区县人民政府应当给予表扬奖励。
条件义务
-/
def check_4b20664d0edc_9 : Clause := .duty "业主委员会、物业服务人、业主以及有关组织和个人参与基层治理、文明建设等活动表现突出的" "市、区县人民政府" "给予表扬奖励"
theorem rule_4b20664d0edc_9 (f : Key → Fact) :
    evaluate check_4b20664d0edc_9 f = .opposed ↔ Opposed check_4b20664d0edc_9 f :=
  opposed_iff _ _
example : probes check_4b20664d0edc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二十三条（节选）　业主委员会人数不足二分之一或者有其他原因不能正常履职的，街道办事处、乡镇人民政府应当通知业主委员会终止履行职责并指导改选。
条件义务
-/
def check_4b20664d0edc_23 : Clause := .duty "业主委员会人数不足二分之一或者有其他原因不能正常履职的" "街道办事处、乡镇人民政府" "通知业主委员会终止履行职责并指导改选"
theorem rule_4b20664d0edc_23 (f : Key → Fact) :
    evaluate check_4b20664d0edc_23 f = .opposed ↔ Opposed check_4b20664d0edc_23 f :=
  opposed_iff _ _
example : probes check_4b20664d0edc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二十七条（节选）　承接查验发现问题的，建设单位应当在物业交付前整改并经验收合格。
条件义务
-/
def check_4b20664d0edc_27 : Clause := .duty "承接查验发现问题的" "建设单位" "在物业交付前整改并经验收合格"
theorem rule_4b20664d0edc_27 (f : Key → Fact) :
    evaluate check_4b20664d0edc_27 f = .opposed ↔ Opposed check_4b20664d0edc_27 f :=
  opposed_iff _ _
example : probes check_4b20664d0edc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十五条（节选）　业主委员会按照业主大会决定进行管理的，应当接受居（村）民委员会的监管。
条件义务
-/
def check_4b20664d0edc_45 : Clause := .duty "业主委员会按照业主大会决定进行管理的" "" "接受居（村）民委员会的监管"
theorem rule_4b20664d0edc_45 (f : Key → Fact) :
    evaluate check_4b20664d0edc_45 f = .opposed ↔ Opposed check_4b20664d0edc_45 f :=
  opposed_iff _ _
example : probes check_4b20664d0edc_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十六条（节选）　申请使用符合条件的，应当及时拨付。
条件义务
-/
def check_4b20664d0edc_46 : Clause := .duty "申请使用符合条件的" "" "及时拨付"
theorem rule_4b20664d0edc_46 (f : Key → Fact) :
    evaluate check_4b20664d0edc_46 f = .opposed ↔ Opposed check_4b20664d0edc_46 f :=
  opposed_iff _ _
example : probes check_4b20664d0edc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第十三条（节选）　住宅小区委托物业服务企业管理电梯的，应当在与物业服务企业签订物业服务合同时明确约定电梯安全使用管理方面的权利、义务和责任。
条件义务
-/
def check_f53673ae11d6_13 : Clause := .duty "住宅小区委托物业服务企业管理电梯的" "" "在与物业服务企业签订物业服务合同时明确约定电梯安全使用管理方面的权利、义务和责任"
theorem rule_f53673ae11d6_13 (f : Key → Fact) :
    evaluate check_f53673ae11d6_13 f = .opposed ↔ Opposed check_f53673ae11d6_13 f :=
  opposed_iff _ _
example : probes check_f53673ae11d6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第十五条（节选）　建设单位、施工单位、住宅小区业主等单位和个人使用电梯运载建筑材料、建筑垃圾以及家具、家用电器等物品的，不得损坏电梯或者影响电梯安全运行。
条件禁止
-/
def check_f53673ae11d6_15 : Clause := .ban "建设单位、施工单位、住宅小区业主等单位和个人使用电梯运载建筑材料、建筑垃圾以及家具、家用电器等物品的" "" "损坏电梯或者影响电梯安全运行"
theorem rule_f53673ae11d6_15 (f : Key → Fact) :
    evaluate check_f53673ae11d6_15 f = .opposed ↔ Opposed check_f53673ae11d6_15 f :=
  opposed_iff _ _
example : probes check_f53673ae11d6_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文节选
第九条（节选）　公安部门作出准予许可决定的，应当将许可燃放的时间、地点、种类、规格、数量向社会公告。
条件义务
-/
def check_9a146a120946_9 : Clause := .duty "公安部门作出准予许可决定的" "" "将许可燃放的时间、地点、种类、规格、数量向社会公告"
theorem rule_9a146a120946_9 (f : Key → Fact) :
    evaluate check_9a146a120946_9 f = .opposed ↔ Opposed check_9a146a120946_9 f :=
  opposed_iff _ _
example : probes check_9a146a120946_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十八条（节选）　市场监督管理、交通运输等部门应当按照各自职责加强对船用燃油质量的监督检查，并向社会公布监督检查情况。
并列义务
-/
def check_52f1fd04151d_28 : Clause := .both "市场监督管理、交通运输等部门" "按照各自职责加强对船用燃油质量的监督检查" "向社会公布监督检查情况"
theorem rule_52f1fd04151d_28 (f : Key → Fact) :
    evaluate check_52f1fd04151d_28 f = .opposed ↔ Opposed check_52f1fd04151d_28 f :=
  opposed_iff _ _
example : probes check_52f1fd04151d_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十四条（节选）　新建农民集中居住点的，应当配套建设农村污水处理设施。
条件义务
-/
def check_bc287a6484ac_14 : Clause := .duty "新建农民集中居住点的" "" "配套建设农村污水处理设施"
theorem rule_bc287a6484ac_14 (f : Key → Fact) :
    evaluate check_bc287a6484ac_14 f = .opposed ↔ Opposed check_bc287a6484ac_14 f :=
  opposed_iff _ _
example : probes check_bc287a6484ac_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第五条（节选）　市、区县人民政府应当将青年入乡发展纳入国民经济和社会发展规划纲要，并完善相关政策措施。
并列义务
-/
def check_ffaaabdffade_5 : Clause := .both "市、区县人民政府" "将青年入乡发展纳入国民经济和社会发展规划纲要" "完善相关政策措施"
theorem rule_ffaaabdffade_5 (f : Key → Fact) :
    evaluate check_ffaaabdffade_5 f = .opposed ↔ Opposed check_ffaaabdffade_5 f :=
  opposed_iff _ _
example : probes check_ffaaabdffade_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第十九条（节选）　法律顾问发现村（社区）在管理服务活动中存在法律风险的，应当及时提出法律意见和建议。
条件义务
-/
def check_eaa655a05615_19 : Clause := .duty "法律顾问发现村（社区）在管理服务活动中存在法律风险的" "" "及时提出法律意见和建议"
theorem rule_eaa655a05615_19 (f : Key → Fact) :
    evaluate check_eaa655a05615_19 f = .opposed ↔ Opposed check_eaa655a05615_19 f :=
  opposed_iff _ _
example : probes check_eaa655a05615_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十八条（节选）　当事人不能达成和解或者调解不成的，仲裁机构应当作出裁决。
条件义务
-/
def check_eaa655a05615_28 : Clause := .duty "当事人不能达成和解或者调解不成的" "仲裁机构" "作出裁决"
theorem rule_eaa655a05615_28 (f : Key → Fact) :
    evaluate check_eaa655a05615_28 f = .opposed ↔ Opposed check_eaa655a05615_28 f :=
  opposed_iff _ _
example : probes check_eaa655a05615_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十四条（节选）　担任人民调解员、特邀调解员的，应当符合法定任职条件。
条件义务
-/
def check_eaa655a05615_34 : Clause := .duty "担任人民调解员、特邀调解员的" "" "符合法定任职条件"
theorem rule_eaa655a05615_34 (f : Key → Fact) :
    evaluate check_eaa655a05615_34 f = .opposed ↔ Opposed check_eaa655a05615_34 f :=
  opposed_iff _ _
example : probes check_eaa655a05615_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
