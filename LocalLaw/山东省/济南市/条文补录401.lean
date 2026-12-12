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

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第十条（节选）　在实施人工影响天气作业过程中造成人员伤亡、财产损失的，市、区县人民政府应当组织相关部门、镇人民政府、街道办事处按照有关规定做好事故处理工作。
条件义务
-/
def check_db1af6d6b201_10 : Clause := .duty "在实施人工影响天气作业过程中造成人员伤亡、财产损失的" "市、区县人民政府" "组织相关部门、镇人民政府、街道办事处按照有关规定做好事故处理工作"
theorem rule_db1af6d6b201_10 (f : Key → Fact) :
    evaluate check_db1af6d6b201_10 f = .opposed ↔ Opposed check_db1af6d6b201_10 f :=
  opposed_iff _ _
example : probes check_db1af6d6b201_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十二条（节选）　对涉及重大利益关系调整或者存在重大意见分歧的，应当召开听证会听取各方面意见。
条件义务
-/
def check_a7862a613140_12 : Clause := .duty "对涉及重大利益关系调整或者存在重大意见分歧的" "" "召开听证会听取各方面意见"
theorem rule_a7862a613140_12 (f : Key → Fact) :
    evaluate check_a7862a613140_12 f = .opposed ↔ Opposed check_a7862a613140_12 f :=
  opposed_iff _ _
example : probes check_a7862a613140_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第十六条（节选）　职工代表大会通过的决议、决定需要修改或者撤销的，应当提交职工代表大会按照法定程序重新审议、表决。
条件义务
-/
def check_441b8cf717e2_16 : Clause := .duty "职工代表大会通过的决议、决定需要修改或者撤销的" "" "提交职工代表大会按照法定程序重新审议、表决"
theorem rule_441b8cf717e2_16 (f : Key → Fact) :
    evaluate check_441b8cf717e2_16 f = .opposed ↔ Opposed check_441b8cf717e2_16 f :=
  opposed_iff _ _
example : probes check_441b8cf717e2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十七条（节选）　因不履行合同约定造成市场主体合法利益受损的，应当给予合理赔偿。
条件义务
-/
def check_3f81740941e3_37 : Clause := .duty "因不履行合同约定造成市场主体合法利益受损的" "" "给予合理赔偿"
theorem rule_3f81740941e3_37 (f : Key → Fact) :
    evaluate check_3f81740941e3_37 f = .opposed ↔ Opposed check_3f81740941e3_37 f :=
  opposed_iff _ _
example : probes check_3f81740941e3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十九条（节选）　规范性文件未经合法性审查或者审查不合法的，不得提交审议。
条件禁止
-/
def check_3f81740941e3_39 : Clause := .ban "规范性文件未经合法性审查或者审查不合法的" "" "提交审议"
theorem rule_3f81740941e3_39 (f : Key → Fact) :
    evaluate check_3f81740941e3_39 f = .opposed ↔ Opposed check_3f81740941e3_39 f :=
  opposed_iff _ _
example : probes check_3f81740941e3_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十四条（节选）　确需实施行政强制的，应当尽可能减少对市场主体正常生产经营活动的影响。
条件义务
-/
def check_3f81740941e3_44 : Clause := .duty "确需实施行政强制的" "" "尽可能减少对市场主体正常生产经营活动的影响"
theorem rule_3f81740941e3_44 (f : Key → Fact) :
    evaluate check_3f81740941e3_44 f = .opposed ↔ Opposed check_3f81740941e3_44 f :=
  opposed_iff _ _
example : probes check_3f81740941e3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十八条（节选）　依法改变建筑物使用性质的，应当按照改变后使用性质的规划设计标准和配建停车位指标配建、增建停车位。
条件义务
-/
def check_097c51d32d21_18 : Clause := .duty "依法改变建筑物使用性质的" "" "按照改变后使用性质的规划设计标准和配建停车位指标配建、增建停车位"
theorem rule_097c51d32d21_18 (f : Key → Fact) :
    evaluate check_097c51d32d21_18 f = .opposed ↔ Opposed check_097c51d32d21_18 f :=
  opposed_iff _ _
example : probes check_097c51d32d21_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十一条（节选）　未配套设置的，其管理单位应当补设。
条件义务
-/
def check_097c51d32d21_31 : Clause := .duty "未配套设置的" "其管理单位" "补设"
theorem rule_097c51d32d21_31 (f : Key → Fact) :
    evaluate check_097c51d32d21_31 f = .opposed ↔ Opposed check_097c51d32d21_31 f :=
  opposed_iff _ _
example : probes check_097c51d32d21_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第七条（节选）　以机关、社会团体、企事业单位名义申请组织或者参加集会、游行、示威的，必须提交加盖公章的单位证明信及单位负责人签名批准的证明文件。
条件义务
-/
def check_e679374f2202_7 : Clause := .duty "以机关、社会团体、企事业单位名义申请组织或者参加集会、游行、示威的" "" "提交加盖公章的单位证明信及单位负责人签名批准的证明文件"
theorem rule_e679374f2202_7 (f : Key → Fact) :
    evaluate check_e679374f2202_7 f = .opposed ↔ Opposed check_e679374f2202_7 f :=
  opposed_iff _ _
example : probes check_e679374f2202_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第八条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_e679374f2202_8 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_e679374f2202_8 (f : Key → Fact) :
    evaluate check_e679374f2202_8 f = .opposed ↔ Opposed check_e679374f2202_8 f :=
  opposed_iff _ _
example : probes check_e679374f2202_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_52e8080f99df_18 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_52e8080f99df_18 (f : Key → Fact) :
    evaluate check_52e8080f99df_18 f = .opposed ↔ Opposed check_52e8080f99df_18 f :=
  opposed_iff _ _
example : probes check_52e8080f99df_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十七条（节选）　确需行驶的，应当经县（市、区）农村公路主管部门批准并采取有效防护措施。
条件义务
-/
def check_52e8080f99df_27 : Clause := .duty "确需行驶的" "" "经县（市、区）农村公路主管部门批准并采取有效防护措施"
theorem rule_52e8080f99df_27 (f : Key → Fact) :
    evaluate check_52e8080f99df_27 f = .opposed ↔ Opposed check_52e8080f99df_27 f :=
  opposed_iff _ _
example : probes check_52e8080f99df_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十八条（节选）　临时占用、挖掘农村公路或者从事其他涉路项目作业的，应当经县（市、区）农村公路主管部门批准后方可施工。
条件义务
-/
def check_52e8080f99df_28 : Clause := .duty "临时占用、挖掘农村公路或者从事其他涉路项目作业的" "" "经县（市、区）农村公路主管部门批准后方可施工"
theorem rule_52e8080f99df_28 (f : Key → Fact) :
    evaluate check_52e8080f99df_28 f = .opposed ↔ Opposed check_52e8080f99df_28 f :=
  opposed_iff _ _
example : probes check_52e8080f99df_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十二条（节选）　经营者以发行预付卡方式提供商品或者服务的，应当与消费者订立书面合同。
条件义务
-/
def check_d69e5555fb81_12 : Clause := .duty "经营者以发行预付卡方式提供商品或者服务的" "" "与消费者订立书面合同"
theorem rule_d69e5555fb81_12 (f : Key → Fact) :
    evaluate check_d69e5555fb81_12 f = .opposed ↔ Opposed check_d69e5555fb81_12 f :=
  opposed_iff _ _
example : probes check_d69e5555fb81_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十五条（节选）　因预先保护对有关单位或者个人的合法权益造成损害的，市、县（区）人民政府应当给予补偿。
条件义务
-/
def check_bf198918c95b_15 : Clause := .duty "因预先保护对有关单位或者个人的合法权益造成损害的" "市、县（区）人民政府" "给予补偿"
theorem rule_bf198918c95b_15 (f : Key → Fact) :
    evaluate check_bf198918c95b_15 f = .opposed ↔ Opposed check_bf198918c95b_15 f :=
  opposed_iff _ _
example : probes check_bf198918c95b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十五条（节选）　因对历史文化名城、名镇、名村和历史文化街区、传统风貌区以及历史建筑实施保护影响原住居民正常生产生活的，市、县（区）人民政府应当予以相应补偿。
条件义务
-/
def check_bf198918c95b_45 : Clause := .duty "因对历史文化名城、名镇、名村和历史文化街区、传统风貌区以及历史建筑实施保护影响原住居民正常生产生活的" "市、县（区）人民政府" "予以相应补偿"
theorem rule_bf198918c95b_45 (f : Key → Fact) :
    evaluate check_bf198918c95b_45 f = .opposed ↔ Opposed check_bf198918c95b_45 f :=
  opposed_iff _ _
example : probes check_bf198918c95b_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十一条（节选）　有二个以上申请人申请地名有偿冠名的，必须采取拍卖、招标的方式进行。
条件义务
-/
def check_d29f06259dff_21 : Clause := .duty "有二个以上申请人申请地名有偿冠名的" "" "采取拍卖、招标的方式进行"
theorem rule_d29f06259dff_21 (f : Key → Fact) :
    evaluate check_d29f06259dff_21 f = .opposed ↔ Opposed check_d29f06259dff_21 f :=
  opposed_iff _ _
example : probes check_d29f06259dff_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c6e29f0666d5_28 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c6e29f0666d5_28 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_28 f = .opposed ↔ Opposed check_c6e29f0666d5_28 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十六条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_c6e29f0666d5_36 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_c6e29f0666d5_36 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_36 f = .opposed ↔ Opposed check_c6e29f0666d5_36 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_c6e29f0666d5_65 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_c6e29f0666d5_65 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_65 f = .opposed ↔ Opposed check_c6e29f0666d5_65 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十七条（节选）　毗邻机场、气象台（站）、地震台（站）、电台、电视台和通信设施新建、扩建、改建建设工程的，应当在净空、视距、传输、抗干扰、隐蔽伪装等方面符合其专业控制要求。
条件义务
-/
def check_e171b07aa5df_57 : Clause := .duty "毗邻机场、气象台（站）、地震台（站）、电台、电视台和通信设施新建、扩建、改建建设工程的" "" "在净空、视距、传输、抗干扰、隐蔽伪装等方面符合其专业控制要求"
theorem rule_e171b07aa5df_57 (f : Key → Fact) :
    evaluate check_e171b07aa5df_57 f = .opposed ↔ Opposed check_e171b07aa5df_57 f :=
  opposed_iff _ _
example : probes check_e171b07aa5df_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_e171b07aa5df_60 : Clause := .duty "因修改给利害关系人合法权益造成损失的" "" "依法给予补偿"
theorem rule_e171b07aa5df_60 (f : Key → Fact) :
    evaluate check_e171b07aa5df_60 f = .opposed ↔ Opposed check_e171b07aa5df_60 f :=
  opposed_iff _ _
example : probes check_e171b07aa5df_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十三条（节选）　施工图设计不符合建设工程规划许可证及附件要求的，有关部门不得通过施工图联合审查。
条件禁止
-/
def check_e171b07aa5df_63 : Clause := .ban "施工图设计不符合建设工程规划许可证及附件要求的" "有关部门" "通过施工图联合审查"
theorem rule_e171b07aa5df_63 (f : Key → Fact) :
    evaluate check_e171b07aa5df_63 f = .opposed ↔ Opposed check_e171b07aa5df_63 f :=
  opposed_iff _ _
example : probes check_e171b07aa5df_63 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十二条（节选）　已经造成危害的，应当限期治理或搬迁。
条件义务
-/
def check_321077a1d650_12 : Clause := .duty "已经造成危害的" "" "限期治理或搬迁"
theorem rule_321077a1d650_12 (f : Key → Fact) :
    evaluate check_321077a1d650_12 f = .opposed ↔ Opposed check_321077a1d650_12 f :=
  opposed_iff _ _
example : probes check_321077a1d650_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第七条（节选）　因建筑物高度或者地理位置对水压、水量要求超过直接供水条件的，应当配套建设二次供水设施。
条件义务
-/
def check_9af1d8333214_7 : Clause := .duty "因建筑物高度或者地理位置对水压、水量要求超过直接供水条件的" "" "配套建设二次供水设施"
theorem rule_9af1d8333214_7 (f : Key → Fact) :
    evaluate check_9af1d8333214_7 f = .opposed ↔ Opposed check_9af1d8333214_7 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十五条（节选）　因抢修造成产权人损失的，供水企业应当予以补偿。
条件义务
-/
def check_9af1d8333214_15 : Clause := .duty "因抢修造成产权人损失的" "供水企业" "予以补偿"
theorem rule_9af1d8333214_15 (f : Key → Fact) :
    evaluate check_9af1d8333214_15 f = .opposed ↔ Opposed check_9af1d8333214_15 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十六条（节选）　施工可能影响供水设施安全的，施工单位应当与供水企业签订供水设施保护协议。
条件义务
-/
def check_9af1d8333214_16 : Clause := .duty "施工可能影响供水设施安全的" "施工单位" "与供水企业签订供水设施保护协议"
theorem rule_9af1d8333214_16 (f : Key → Fact) :
    evaluate check_9af1d8333214_16 f = .opposed ↔ Opposed check_9af1d8333214_16 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十三条（节选）　停止供水影响较大的或者连续停止供水超过二十四小时的，应当经供水主管部门批准。
条件义务
-/
def check_9af1d8333214_33 : Clause := .duty "停止供水影响较大的或者连续停止供水超过二十四小时的" "" "经供水主管部门批准"
theorem rule_9af1d8333214_33 (f : Key → Fact) :
    evaluate check_9af1d8333214_33 f = .opposed ↔ Opposed check_9af1d8333214_33 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十四条（节选）　需要调整城市居民生活用水价格的，物价部门应当组织听证。
条件义务
-/
def check_9af1d8333214_34 : Clause := .duty "需要调整城市居民生活用水价格的" "物价部门" "组织听证"
theorem rule_9af1d8333214_34 (f : Key → Fact) :
    evaluate check_9af1d8333214_34 f = .opposed ↔ Opposed check_9af1d8333214_34 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十二条（节选）　城市公共交通设施用地符合划拨用地目录的，应当以划拨方式供地。
条件义务
-/
def check_480ef3e46de0_12 : Clause := .duty "城市公共交通设施用地符合划拨用地目录的" "" "以划拨方式供地"
theorem rule_480ef3e46de0_12 (f : Key → Fact) :
    evaluate check_480ef3e46de0_12 f = .opposed ↔ Opposed check_480ef3e46de0_12 f :=
  opposed_iff _ _
example : probes check_480ef3e46de0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十六条（节选）　已建成的建（构）筑物需要增设景观照明设施的，应当依据城市景观照明规划进行设计和施工。
条件义务
-/
def check_62465ef20e47_36 : Clause := .duty "已建成的建（构）筑物需要增设景观照明设施的" "" "依据城市景观照明规划进行设计和施工"
theorem rule_62465ef20e47_36 (f : Key → Fact) :
    evaluate check_62465ef20e47_36 f = .opposed ↔ Opposed check_62465ef20e47_36 f :=
  opposed_iff _ _
example : probes check_62465ef20e47_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十八条（节选）　景观照明设施出现图案或者灯具残缺损坏的，应当及时修复。
条件义务
-/
def check_62465ef20e47_38 : Clause := .duty "景观照明设施出现图案或者灯具残缺损坏的" "" "及时修复"
theorem rule_62465ef20e47_38 (f : Key → Fact) :
    evaluate check_62465ef20e47_38 f = .opposed ↔ Opposed check_62465ef20e47_38 f :=
  opposed_iff _ _
example : probes check_62465ef20e47_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十六条（节选）　实施城市更新项目确需修改控制性详细规划规定的强制性内容的，应当依法调整控制性详细规划。
条件义务
-/
def check_ee104240cedd_16 : Clause := .duty "实施城市更新项目确需修改控制性详细规划规定的强制性内容的" "" "依法调整控制性详细规划"
theorem rule_ee104240cedd_16 (f : Key → Fact) :
    evaluate check_ee104240cedd_16 f = .opposed ↔ Opposed check_ee104240cedd_16 f :=
  opposed_iff _ _
example : probes check_ee104240cedd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十条（节选）　实施危险住房改造更新的，应当按照有关规定以加固、改建、重建、拆除等方式进行更新。
条件义务
-/
def check_ee104240cedd_20 : Clause := .duty "实施危险住房改造更新的" "" "按照有关规定以加固、改建、重建、拆除等方式进行更新"
theorem rule_ee104240cedd_20 (f : Key → Fact) :
    evaluate check_ee104240cedd_20 f = .opposed ↔ Opposed check_ee104240cedd_20 f :=
  opposed_iff _ _
example : probes check_ee104240cedd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十一条（节选）　施工活动对城市轨道交通结构、设施及运营安全有较大风险的，应当由具备相应资质的专业机构进行安全评估和专项监测。
条件义务
-/
def check_43b306a64e48_31 : Clause := .duty "施工活动对城市轨道交通结构、设施及运营安全有较大风险的" "" "由具备相应资质的专业机构进行安全评估和专项监测"
theorem rule_43b306a64e48_31 (f : Key → Fact) :
    evaluate check_43b306a64e48_31 f = .opposed ↔ Opposed check_43b306a64e48_31 f :=
  opposed_iff _ _
example : probes check_43b306a64e48_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第四十二条（节选）　乘客超站乘车的，应当补交超过部分的票款。
条件义务
-/
def check_43b306a64e48_42 : Clause := .duty "乘客超站乘车的" "" "补交超过部分的票款"
theorem rule_43b306a64e48_42 (f : Key → Fact) :
    evaluate check_43b306a64e48_42 f = .opposed ↔ Opposed check_43b306a64e48_42 f :=
  opposed_iff _ _
example : probes check_43b306a64e48_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十五条（节选）　有关部门应当进行标准化审查，并加强质量监督检查。
并列义务
-/
def check_85792f03d51e_15 : Clause := .both "有关部门" "进行标准化审查" "加强质量监督检查"
theorem rule_85792f03d51e_15 (f : Key → Fact) :
    evaluate check_85792f03d51e_15 f = .opposed ↔ Opposed check_85792f03d51e_15 f :=
  opposed_iff _ _
example : probes check_85792f03d51e_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十三条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_c779bbecc27a_33 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_c779bbecc27a_33 (f : Key → Fact) :
    evaluate check_c779bbecc27a_33 f = .opposed ↔ Opposed check_c779bbecc27a_33 f :=
  opposed_iff _ _
example : probes check_c779bbecc27a_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十二条（节选）　乡（镇）人民政府或者有关街道办事处发现村民自治章程、村规民约中有侵害妇女合法权益内容的，应当督促其改正。
条件义务
-/
def check_579dbfe4c4c3_22 : Clause := .duty "乡（镇）人民政府或者有关街道办事处发现村民自治章程、村规民约中有侵害妇女合法权益内容的" "" "督促其改正"
theorem rule_579dbfe4c4c3_22 (f : Key → Fact) :
    evaluate check_579dbfe4c4c3_22 f = .opposed ↔ Opposed check_579dbfe4c4c3_22 f :=
  opposed_iff _ _
example : probes check_579dbfe4c4c3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十四条（节选）　未取得或者已经丧失宗教教职人员资格的，不得以宗教教职人员身份从事活动。
条件禁止
-/
def check_4ffb1ac4cf33_14 : Clause := .ban "未取得或者已经丧失宗教教职人员资格的" "" "以宗教教职人员身份从事活动"
theorem rule_4ffb1ac4cf33_14 (f : Key → Fact) :
    evaluate check_4ffb1ac4cf33_14 f = .opposed ↔ Opposed check_4ffb1ac4cf33_14 f :=
  opposed_iff _ _
example : probes check_4ffb1ac4cf33_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第三十条（节选）　对于举报属实的，市、县、区人民政府应当给予奖励。
条件义务
-/
def check_f1add642c296_30 : Clause := .duty "对于举报属实的" "市、县、区人民政府" "给予奖励"
theorem rule_f1add642c296_30 (f : Key → Fact) :
    evaluate check_f1add642c296_30 f = .opposed ↔ Opposed check_f1add642c296_30 f :=
  opposed_iff _ _
example : probes check_f1add642c296_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十四条（节选）　新建、改建、扩建市政设施的，应当依法办理工程质量和安全监督手续。
条件义务
-/
def check_1d68ba7b3e30_14 : Clause := .duty "新建、改建、扩建市政设施的" "" "依法办理工程质量和安全监督手续"
theorem rule_1d68ba7b3e30_14 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_14 f = .opposed ↔ Opposed check_1d68ba7b3e30_14 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十二条（节选）　因道路交通事故等原因损坏市政设施或者影响市政设施正常运行的，公安机关交通管理等部门应当及时告知市政设施主管部门。
条件义务
-/
def check_1d68ba7b3e30_22 : Clause := .duty "因道路交通事故等原因损坏市政设施或者影响市政设施正常运行的" "公安机关交通管理等部门" "及时告知市政设施主管部门"
theorem rule_1d68ba7b3e30_22 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_22 f = .opposed ↔ Opposed check_1d68ba7b3e30_22 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十八条（节选）　因工程建设确需临时占用、挖掘城市道路的，应当向市政设施主管部门申请取得临时占用道路许可证、挖掘道路许可证。
条件义务
-/
def check_1d68ba7b3e30_28 : Clause := .duty "因工程建设确需临时占用、挖掘城市道路的" "" "向市政设施主管部门申请取得临时占用道路许可证、挖掘道路许可证"
theorem rule_1d68ba7b3e30_28 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_28 f = .opposed ↔ Opposed check_1d68ba7b3e30_28 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十三条（节选）　相关管线单位提出管线建设要求的，应当同步实施。
条件义务
-/
def check_1d68ba7b3e30_33 : Clause := .duty "相关管线单位提出管线建设要求的" "" "同步实施"
theorem rule_1d68ba7b3e30_33 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_33 f = .opposed ↔ Opposed check_1d68ba7b3e30_33 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十九条（节选）　利用城市道路地下空间设置设施的，应当符合城市道路地下空间利用专项规划的要求。
条件义务
-/
def check_1d68ba7b3e30_49 : Clause := .duty "利用城市道路地下空间设置设施的" "" "符合城市道路地下空间利用专项规划的要求"
theorem rule_1d68ba7b3e30_49 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_49 f = .opposed ↔ Opposed check_1d68ba7b3e30_49 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十条（节选）　根据城市道路地下空间利用专项规划配套建设城市地下管线综合管廊的，应当与城市道路同时设计、同时施工、同时投入使用。
条件义务
-/
def check_1d68ba7b3e30_50 : Clause := .duty "根据城市道路地下空间利用专项规划配套建设城市地下管线综合管廊的" "" "与城市道路同时设计、同时施工、同时投入使用"
theorem rule_1d68ba7b3e30_50 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_50 f = .opposed ↔ Opposed check_1d68ba7b3e30_50 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十二条（节选）　已建成地下管线综合管廊的，地下管线单位应当按照设计要求使用综合管廊。
条件义务
-/
def check_1d68ba7b3e30_52 : Clause := .duty "已建成地下管线综合管廊的" "地下管线单位" "按照设计要求使用综合管廊"
theorem rule_1d68ba7b3e30_52 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_52 f = .opposed ↔ Opposed check_1d68ba7b3e30_52 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十四条（节选）　市、县（市）人民政府应当组织相关部门和单位建立地下管线综合信息管理系统，并依法向社会提供查询服务。
并列义务
-/
def check_1d68ba7b3e30_54 : Clause := .both "市、县（市）人民政府" "组织相关部门和单位建立地下管线综合信息管理系统" "依法向社会提供查询服务"
theorem rule_1d68ba7b3e30_54 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_54 f = .opposed ↔ Opposed check_1d68ba7b3e30_54 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十五条（节选）　按照规划要求配套建设城市功能照明设施的，应当与主体工程同步设计、同步施工、同步投入使用。
条件义务
-/
def check_1d68ba7b3e30_65 : Clause := .duty "按照规划要求配套建设城市功能照明设施的" "" "与主体工程同步设计、同步施工、同步投入使用"
theorem rule_1d68ba7b3e30_65 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_65 f = .opposed ↔ Opposed check_1d68ba7b3e30_65 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十六条（节选）　志愿服务经费的使用有约定的，应当按照约定使用。
条件义务
-/
def check_11dc18d790f9_26 : Clause := .duty "志愿服务经费的使用有约定的" "" "按照约定使用"
theorem rule_11dc18d790f9_26 (f : Key → Fact) :
    evaluate check_11dc18d790f9_26 f = .opposed ↔ Opposed check_11dc18d790f9_26 f :=
  opposed_iff _ _
example : probes check_11dc18d790f9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十七条（节选）　利用公共汽（电）车车体设置户外广告的，不得影响行车安全、车辆运营、乘客乘坐和车辆识别。
条件禁止
-/
def check_3dd15d4afca7_17 : Clause := .ban "利用公共汽（电）车车体设置户外广告的" "" "影响行车安全、车辆运营、乘客乘坐和车辆识别"
theorem rule_3dd15d4afca7_17 (f : Key → Fact) :
    evaluate check_3dd15d4afca7_17 f = .opposed ↔ Opposed check_3dd15d4afca7_17 f :=
  opposed_iff _ _
example : probes check_3dd15d4afca7_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十九条（节选）　商业广告版面临时空置的，应当予以装饰或者发布公益广告。
条件义务
-/
def check_3dd15d4afca7_39 : Clause := .duty "商业广告版面临时空置的" "" "予以装饰或者发布公益广告"
theorem rule_3dd15d4afca7_39 (f : Key → Fact) :
    evaluate check_3dd15d4afca7_39 f = .opposed ↔ Opposed check_3dd15d4afca7_39 f :=
  opposed_iff _ _
example : probes check_3dd15d4afca7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十二条（节选）　无法提供原件的，应当提交经有关机关确认与原件一致的复印件。
条件义务
-/
def check_94a182d77e32_12 : Clause := .duty "无法提供原件的" "" "提交经有关机关确认与原件一致的复印件"
theorem rule_94a182d77e32_12 (f : Key → Fact) :
    evaluate check_94a182d77e32_12 f = .opposed ↔ Opposed check_94a182d77e32_12 f :=
  opposed_iff _ _
example : probes check_94a182d77e32_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第三十七条（节选）　因公安机关无档案记载无法出具证明的，房屋登记机构应当进行现场核实。
条件义务
-/
def check_94a182d77e32_37 : Clause := .duty "因公安机关无档案记载无法出具证明的" "房屋登记机构" "进行现场核实"
theorem rule_94a182d77e32_37 (f : Key → Fact) :
    evaluate check_94a182d77e32_37 f = .opposed ↔ Opposed check_94a182d77e32_37 f :=
  opposed_iff _ _
example : probes check_94a182d77e32_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四十五条（节选）　以国有土地上的房屋、在建房屋、预购商品房和以集体土地上的乡（镇）、村企业的厂房等建筑物设定抵押权的，当事人应当申请抵押权登记。
条件义务
-/
def check_94a182d77e32_45 : Clause := .duty "以国有土地上的房屋、在建房屋、预购商品房和以集体土地上的乡（镇）、村企业的厂房等建筑物设定抵押权的" "当事人" "申请抵押权登记"
theorem rule_94a182d77e32_45 (f : Key → Fact) :
    evaluate check_94a182d77e32_45 f = .opposed ↔ Opposed check_94a182d77e32_45 f :=
  opposed_iff _ _
example : probes check_94a182d77e32_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第六十五条（节选）　当事人协议确定或者人民法院、仲裁机构生效的法律文书确定债权数额的，房屋登记机构应当依照当事人一方的申请将债权数额确定的事实记载于房屋登记簿。
条件义务
-/
def check_94a182d77e32_65 : Clause := .duty "当事人协议确定或者人民法院、仲裁机构生效的法律文书确定债权数额的" "房屋登记机构" "依照当事人一方的申请将债权数额确定的事实记载于房屋登记簿"
theorem rule_94a182d77e32_65 (f : Key → Fact) :
    evaluate check_94a182d77e32_65 f = .opposed ↔ Opposed check_94a182d77e32_65 f :=
  opposed_iff _ _
example : probes check_94a182d77e32_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十条（节选）　专职督学和兼职督学在教育督导中与被督导对象有利害关系的，应当回避。
条件义务
-/
def check_193bb6ef1ee3_10 : Clause := .duty "专职督学和兼职督学在教育督导中与被督导对象有利害关系的" "" "回避"
theorem rule_193bb6ef1ee3_10 (f : Key → Fact) :
    evaluate check_193bb6ef1ee3_10 f = .opposed ↔ Opposed check_193bb6ef1ee3_10 f :=
  opposed_iff _ _
example : probes check_193bb6ef1ee3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十七条（节选）　确因免疫、登记、诊疗需要携带外出的，应当为犬只佩戴嘴套并束犬链（绳）或者装入犬笼。
条件义务
-/
def check_d8558067ceb3_27 : Clause := .duty "确因免疫、登记、诊疗需要携带外出的" "" "为犬只佩戴嘴套并束犬链（绳）或者装入犬笼"
theorem rule_d8558067ceb3_27 (f : Key → Fact) :
    evaluate check_d8558067ceb3_27 f = .opposed ↔ Opposed check_d8558067ceb3_27 f :=
  opposed_iff _ _
example : probes check_d8558067ceb3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十九条（节选）　养犬人发现饲养犬只染疫或者疑似染疫的，应当依法向农业农村部门或者动物疫病预防控制机构报告。
条件义务
-/
def check_d8558067ceb3_29 : Clause := .duty "养犬人发现饲养犬只染疫或者疑似染疫的" "" "依法向农业农村部门或者动物疫病预防控制机构报告"
theorem rule_d8558067ceb3_29 (f : Key → Fact) :
    evaluate check_d8558067ceb3_29 f = .opposed ↔ Opposed check_d8558067ceb3_29 f :=
  opposed_iff _ _
example : probes check_d8558067ceb3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十一条（节选）　未取得犬只检疫证明的，不得销售、运输犬只或者参加有关活动。
条件禁止
-/
def check_d8558067ceb3_31 : Clause := .ban "未取得犬只检疫证明的" "" "销售、运输犬只或者参加有关活动"
theorem rule_d8558067ceb3_31 (f : Key → Fact) :
    evaluate check_d8558067ceb3_31 f = .opposed ↔ Opposed check_d8558067ceb3_31 f :=
  opposed_iff _ _
example : probes check_d8558067ceb3_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十二条（节选）　不可移动文物被辟为参观游览场所的，文物行政管理部门应当会同园林、林业、宗教、旅游等部门制定相应的文物保护方案。
条件义务
-/
def check_6c4074b13540_12 : Clause := .duty "不可移动文物被辟为参观游览场所的" "文物行政管理部门" "会同园林、林业、宗教、旅游等部门制定相应的文物保护方案"
theorem rule_6c4074b13540_12 (f : Key → Fact) :
    evaluate check_6c4074b13540_12 f = .opposed ↔ Opposed check_6c4074b13540_12 f :=
  opposed_iff _ _
example : probes check_6c4074b13540_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十四条（节选）　非国有不可移动文物依法转让、抵押或者改变用途的，应当根据其级别报相应的文物行政管理部门备案。
条件义务
-/
def check_6c4074b13540_14 : Clause := .duty "非国有不可移动文物依法转让、抵押或者改变用途的" "" "根据其级别报相应的文物行政管理部门备案"
theorem rule_6c4074b13540_14 (f : Key → Fact) :
    evaluate check_6c4074b13540_14 f = .opposed ↔ Opposed check_6c4074b13540_14 f :=
  opposed_iff _ _
example : probes check_6c4074b13540_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十六条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件义务
-/
def check_6c4074b13540_16 : Clause := .duty "因特殊情况不能避开的" "" "尽可能实施原址保护"
theorem rule_6c4074b13540_16 (f : Key → Fact) :
    evaluate check_6c4074b13540_16 f = .opposed ↔ Opposed check_6c4074b13540_16 f :=
  opposed_iff _ _
example : probes check_6c4074b13540_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十七条（节选）　市文物行政主管部门应当出具验收报告，并报市人民政府备案。
并列义务
-/
def check_6c4074b13540_17 : Clause := .both "市文物行政主管部门" "出具验收报告" "报市人民政府备案"
theorem rule_6c4074b13540_17 (f : Key → Fact) :
    evaluate check_6c4074b13540_17 f = .opposed ↔ Opposed check_6c4074b13540_17 f :=
  opposed_iff _ _
example : probes check_6c4074b13540_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十六条（节选）　移交文物与小件登记表记录不符的，考古发掘单位应当给予书面说明。
条件义务
-/
def check_6c4074b13540_26 : Clause := .duty "移交文物与小件登记表记录不符的" "考古发掘单位" "给予书面说明"
theorem rule_6c4074b13540_26 (f : Key → Fact) :
    evaluate check_6c4074b13540_26 f = .opposed ↔ Opposed check_6c4074b13540_26 f :=
  opposed_iff _ _
example : probes check_6c4074b13540_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十三条（节选）　在城市更新中勘查发现文物和泉水资源的，应当依法进行保护和合理开发利用。
条件义务
-/
def check_ea6bed7598ef_23 : Clause := .duty "在城市更新中勘查发现文物和泉水资源的" "" "依法进行保护和合理开发利用"
theorem rule_ea6bed7598ef_23 (f : Key → Fact) :
    evaluate check_ea6bed7598ef_23 f = .opposed ↔ Opposed check_ea6bed7598ef_23 f :=
  opposed_iff _ _
example : probes check_ea6bed7598ef_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十四条（节选）　电梯制造单位委托或者同意其他单位进行电梯安装的，应当对其安装活动进行安全指导和监控。
条件义务
-/
def check_42993a6cb260_14 : Clause := .duty "电梯制造单位委托或者同意其他单位进行电梯安装的" "" "对其安装活动进行安全指导和监控"
theorem rule_42993a6cb260_14 (f : Key → Fact) :
    evaluate check_42993a6cb260_14 f = .opposed ↔ Opposed check_42993a6cb260_14 f :=
  opposed_iff _ _
example : probes check_42993a6cb260_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十五条（节选）　城市建成区内公交、环卫、邮政、出租、通勤、轻型物流配送等车辆新增或者更换的，应当优先使用新能源动力。
条件义务
-/
def check_e93ddb2ef599_15 : Clause := .duty "城市建成区内公交、环卫、邮政、出租、通勤、轻型物流配送等车辆新增或者更换的" "" "优先使用新能源动力"
theorem rule_e93ddb2ef599_15 (f : Key → Fact) :
    evaluate check_e93ddb2ef599_15 f = .opposed ↔ Opposed check_e93ddb2ef599_15 f :=
  opposed_iff _ _
example : probes check_e93ddb2ef599_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十二条（节选）　经检验不合格的，应当进行维修后到原检验机构进行复检。
条件义务
-/
def check_e93ddb2ef599_22 : Clause := .duty "经检验不合格的" "" "进行维修后到原检验机构进行复检"
theorem rule_e93ddb2ef599_22 (f : Key → Fact) :
    evaluate check_e93ddb2ef599_22 f = .opposed ↔ Opposed check_e93ddb2ef599_22 f :=
  opposed_iff _ _
example : probes check_e93ddb2ef599_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十三条（节选）　机动车排放检验机构与市生态环境主管部门、维修单位与交通运输主管部门应当进行联网，并实时上传检验、维修信息。
并列义务
-/
def check_e93ddb2ef599_23 : Clause := .both "机动车排放检验机构与市生态环境主管部门、维修单位与交通运输主管部门" "进行联网" "实时上传检验、维修信息"
theorem rule_e93ddb2ef599_23 (f : Key → Fact) :
    evaluate check_e93ddb2ef599_23 f = .opposed ↔ Opposed check_e93ddb2ef599_23 f :=
  opposed_iff _ _
example : probes check_e93ddb2ef599_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十八条（节选）　采伐经济林的，必须同时提交市、县（市、区）林业主管部门技术鉴定材料。
条件义务
-/
def check_600cb1eb0c98_28 : Clause := .duty "采伐经济林的" "" "同时提交市、县（市、区）林业主管部门技术鉴定材料"
theorem rule_600cb1eb0c98_28 (f : Key → Fact) :
    evaluate check_600cb1eb0c98_28 f = .opposed ↔ Opposed check_600cb1eb0c98_28 f :=
  opposed_iff _ _
example : probes check_600cb1eb0c98_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三十条（节选）　生产销售、收购木材及其他林木产品的，应当按照有关规定缴纳育林费。
条件义务
-/
def check_600cb1eb0c98_30 : Clause := .duty "生产销售、收购木材及其他林木产品的" "" "按照有关规定缴纳育林费"
theorem rule_600cb1eb0c98_30 (f : Key → Fact) :
    evaluate check_600cb1eb0c98_30 f = .opposed ↔ Opposed check_600cb1eb0c98_30 f :=
  opposed_iff _ _
example : probes check_600cb1eb0c98_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十一条（节选）　办理保险理赔需要气象灾害证明材料的，气象主管机构应当无偿提供。
条件义务
-/
def check_556720ee47d8_11 : Clause := .duty "办理保险理赔需要气象灾害证明材料的" "气象主管机构" "无偿提供"
theorem rule_556720ee47d8_11 (f : Key → Fact) :
    evaluate check_556720ee47d8_11 f = .opposed ↔ Opposed check_556720ee47d8_11 f :=
  opposed_iff _ _
example : probes check_556720ee47d8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三十二条（节选）　市、区县人民政府应当建立以气象灾害预警为先导的部门联动机制和社会响应机制，并将气象灾害应对处置纳入本级突发事件应急指挥体系。
并列义务
-/
def check_556720ee47d8_32 : Clause := .both "市、区县人民政府" "建立以气象灾害预警为先导的部门联动机制和社会响应机制" "将气象灾害应对处置纳入本级突发事件应急指挥体系"
theorem rule_556720ee47d8_32 (f : Key → Fact) :
    evaluate check_556720ee47d8_32 f = .opposed ↔ Opposed check_556720ee47d8_32 f :=
  opposed_iff _ _
example : probes check_556720ee47d8_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十九条（节选）　水行政主管部门检查发现生产建设活动存在违反水土保持法律、法规规定行为的，应当责令限期改正。
条件义务
-/
def check_3c9b7394c1ce_29 : Clause := .duty "水行政主管部门检查发现生产建设活动存在违反水土保持法律、法规规定行为的" "" "责令限期改正"
theorem rule_3c9b7394c1ce_29 (f : Key → Fact) :
    evaluate check_3c9b7394c1ce_29 f = .opposed ↔ Opposed check_3c9b7394c1ce_29 f :=
  opposed_iff _ _
example : probes check_3c9b7394c1ce_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十九条（节选）　单位或个人在开发建设和生产过程中造成水土流失的，应当负责治理。
条件义务
-/
def check_6dd2040e348e_19 : Clause := .duty "单位或个人在开发建设和生产过程中造成水土流失的" "" "负责治理"
theorem rule_6dd2040e348e_19 (f : Key → Fact) :
    evaluate check_6dd2040e348e_19 f = .opposed ↔ Opposed check_6dd2040e348e_19 f :=
  opposed_iff _ _
example : probes check_6dd2040e348e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十二条（节选）　相关职能部门应当对施工降排水方案执行情况进行监督管理，并将施工降排水情况告知水行政主管部门。
并列义务
-/
def check_c2dd07cbd482_22 : Clause := .both "相关职能部门" "对施工降排水方案执行情况进行监督管理" "将施工降排水情况告知水行政主管部门"
theorem rule_c2dd07cbd482_22 (f : Key → Fact) :
    evaluate check_c2dd07cbd482_22 f = .opposed ↔ Opposed check_c2dd07cbd482_22 f :=
  opposed_iff _ _
example : probes check_c2dd07cbd482_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十二条（节选）　取水水源类型、取水用途、取水量、退水等事项发生变更的，取水单位或者个人应当按照规定办理相关手续。
条件义务
-/
def check_c2dd07cbd482_32 : Clause := .duty "取水水源类型、取水用途、取水量、退水等事项发生变更的" "取水单位或者个人" "按照规定办理相关手续"
theorem rule_c2dd07cbd482_32 (f : Key → Fact) :
    evaluate check_c2dd07cbd482_32 f = .opposed ↔ Opposed check_c2dd07cbd482_32 f :=
  opposed_iff _ _
example : probes check_c2dd07cbd482_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十一条（节选）　确需调整的，应当报原批准机关同意。
条件义务
-/
def check_6699a2a37f4b_11 : Clause := .duty "确需调整的" "" "报原批准机关同意"
theorem rule_6699a2a37f4b_11 (f : Key → Fact) :
    evaluate check_6699a2a37f4b_11 f = .opposed ↔ Opposed check_6699a2a37f4b_11 f :=
  opposed_iff _ _
example : probes check_6699a2a37f4b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十五条（节选）　未经审查同意的，不得开工建设。
条件禁止
-/
def check_6699a2a37f4b_15 : Clause := .ban "未经审查同意的" "" "开工建设"
theorem rule_6699a2a37f4b_15 (f : Key → Fact) :
    evaluate check_6699a2a37f4b_15 f = .opposed ↔ Opposed check_6699a2a37f4b_15 f :=
  opposed_iff _ _
example : probes check_6699a2a37f4b_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十七条（节选）　施工围堰或者临时设置阻水设施的，应当及时清理现场并恢复河道原状。
条件义务
-/
def check_6699a2a37f4b_17 : Clause := .duty "施工围堰或者临时设置阻水设施的" "" "及时清理现场并恢复河道原状"
theorem rule_6699a2a37f4b_17 (f : Key → Fact) :
    evaluate check_6699a2a37f4b_17 f = .opposed ↔ Opposed check_6699a2a37f4b_17 f :=
  opposed_iff _ _
example : probes check_6699a2a37f4b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十条（节选）　相关信息发生变更的，应当及时予以更新。
条件义务
-/
def check_6699a2a37f4b_20 : Clause := .duty "相关信息发生变更的" "" "及时予以更新"
theorem rule_6699a2a37f4b_20 (f : Key → Fact) :
    evaluate check_6699a2a37f4b_20 f = .opposed ↔ Opposed check_6699a2a37f4b_20 f :=
  opposed_iff _ _
example : probes check_6699a2a37f4b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十六条（节选）　未达标的，应当限期达标。
条件义务
-/
def check_6699a2a37f4b_36 : Clause := .duty "未达标的" "" "限期达标"
theorem rule_6699a2a37f4b_36 (f : Key → Fact) :
    evaluate check_6699a2a37f4b_36 f = .opposed ↔ Opposed check_6699a2a37f4b_36 f :=
  opposed_iff _ _
example : probes check_6699a2a37f4b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十七条（节选）　逾期未开通的，应当承担违约责任。
条件义务
-/
def check_828f9557fba9_17 : Clause := .duty "逾期未开通的" "" "承担违约责任"
theorem rule_828f9557fba9_17 (f : Key → Fact) :
    evaluate check_828f9557fba9_17 f = .opposed ↔ Opposed check_828f9557fba9_17 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二十五条（节选）　因用气量对燃气计量装置准确性有异议的，应当按照国家计量规定进行处理。
条件义务
-/
def check_828f9557fba9_25 : Clause := .duty "因用气量对燃气计量装置准确性有异议的" "" "按照国家计量规定进行处理"
theorem rule_828f9557fba9_25 (f : Key → Fact) :
    evaluate check_828f9557fba9_25 f = .opposed ↔ Opposed check_828f9557fba9_25 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二十九条（节选）　管道燃气用户安装、改装、迁移、拆除室内燃气设施的，应当向供气的燃气经营企业提出申请。
条件义务
-/
def check_828f9557fba9_29 : Clause := .duty "管道燃气用户安装、改装、迁移、拆除室内燃气设施的" "" "向供气的燃气经营企业提出申请"
theorem rule_828f9557fba9_29 (f : Key → Fact) :
    evaluate check_828f9557fba9_29 f = .opposed ↔ Opposed check_828f9557fba9_29 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十五条（节选）　施工影响燃气设施安全的，建设单位应当与燃气经营企业制定燃气设施保护方案并落实相应保护措施。
条件义务
-/
def check_828f9557fba9_35 : Clause := .duty "施工影响燃气设施安全的" "建设单位" "与燃气经营企业制定燃气设施保护方案并落实相应保护措施"
theorem rule_828f9557fba9_35 (f : Key → Fact) :
    evaluate check_828f9557fba9_35 f = .opposed ↔ Opposed check_828f9557fba9_35 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十九条（节选）　通过电子投票方式表决的，应当采用市住房和城乡建设主管部门无偿提供的物业管理服务信息系统中的电子投票系统进行。
条件义务
-/
def check_6a0924ef5b6d_19 : Clause := .duty "通过电子投票方式表决的" "" "采用市住房和城乡建设主管部门无偿提供的物业管理服务信息系统中的电子投票系统进行"
theorem rule_6a0924ef5b6d_19 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_19 f = .opposed ↔ Opposed check_6a0924ef5b6d_19 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第四十条（节选）　业主委员会逾期未报告、未启动换届选举筹备工作的，街道办事处、镇人民政府应当督促其履行职责。
条件义务
-/
def check_6a0924ef5b6d_40 : Clause := .duty "业主委员会逾期未报告、未启动换届选举筹备工作的" "街道办事处、镇人民政府" "督促其履行职责"
theorem rule_6a0924ef5b6d_40 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_40 f = .opposed ↔ Opposed check_6a0924ef5b6d_40 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第四十六条（节选）　建设单位选聘前期物业服务人的，应当签订书面前期物业服务合同。
条件义务
-/
def check_6a0924ef5b6d_46 : Clause := .duty "建设单位选聘前期物业服务人的" "" "签订书面前期物业服务合同"
theorem rule_6a0924ef5b6d_46 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_46 f = .opposed ↔ Opposed check_6a0924ef5b6d_46 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十五条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_6a0924ef5b6d_55 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_6a0924ef5b6d_55 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_55 f = .opposed ↔ Opposed check_6a0924ef5b6d_55 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十一条（节选）　物业服务人对人员、车辆实行出入管理的，应当为业主、物业使用人免费配置必要的出入证（卡）。
条件义务
-/
def check_6a0924ef5b6d_61 : Clause := .duty "物业服务人对人员、车辆实行出入管理的" "" "为业主、物业使用人免费配置必要的出入证（卡）"
theorem rule_6a0924ef5b6d_61 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_61 f = .opposed ↔ Opposed check_6a0924ef5b6d_61 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十六条（节选）　原物业服务人因违反合同造成业主损失的，应当依法承担相应的赔偿责任。
条件义务
-/
def check_6a0924ef5b6d_66 : Clause := .duty "原物业服务人因违反合同造成业主损失的" "" "依法承担相应的赔偿责任"
theorem rule_6a0924ef5b6d_66 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_66 f = .opposed ↔ Opposed check_6a0924ef5b6d_66 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十八条（节选）　没有物业服务人的，业主、物业使用人应当事先告知物业所在地的居民委员会。
条件义务
-/
def check_6a0924ef5b6d_68 : Clause := .duty "没有物业服务人的" "业主、物业使用人" "事先告知物业所在地的居民委员会"
theorem rule_6a0924ef5b6d_68 (f : Key → Fact) :
    evaluate check_6a0924ef5b6d_68 f = .opposed ↔ Opposed check_6a0924ef5b6d_68 f :=
  opposed_iff _ _
example : probes check_6a0924ef5b6d_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十八条（节选）　新建的和已经建成具备条件的，应当按照标准配置。
条件义务
-/
def check_5792722dfe78_18 : Clause := .duty "新建的和已经建成具备条件的" "" "按照标准配置"
theorem rule_5792722dfe78_18 (f : Key → Fact) :
    evaluate check_5792722dfe78_18 f = .opposed ↔ Opposed check_5792722dfe78_18 f :=
  opposed_iff _ _
example : probes check_5792722dfe78_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十二条（节选）　已有的生活垃圾收集、运输设施不符合生活垃圾分类管理要求的，应当予以改造。
条件义务
-/
def check_5792722dfe78_42 : Clause := .duty "已有的生活垃圾收集、运输设施不符合生活垃圾分类管理要求的" "" "予以改造"
theorem rule_5792722dfe78_42 (f : Key → Fact) :
    evaluate check_5792722dfe78_42 f = .opposed ↔ Opposed check_5792722dfe78_42 f :=
  opposed_iff _ _
example : probes check_5792722dfe78_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十四条（节选）　生活垃圾分类收集、运输、处置单位应当制定相应的生活垃圾管理应急方案，并报所在地区县城市管理部门、生态环境部门备案。
并列义务
-/
def check_5792722dfe78_44 : Clause := .both "生活垃圾分类收集、运输、处置单位" "制定相应的生活垃圾管理应急方案" "报所在地区县城市管理部门、生态环境部门备案"
theorem rule_5792722dfe78_44 (f : Key → Fact) :
    evaluate check_5792722dfe78_44 f = .opposed ↔ Opposed check_5792722dfe78_44 f :=
  opposed_iff _ _
example : probes check_5792722dfe78_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织开展安全用电、有序用电、节约用电的宣传活动，并对为电力事业做出突出贡献的单位和个人给予表彰和奖励。
并列义务
-/
def check_65a54c721f6f_10 : Clause := .both "市、县（市、区）人民政府" "组织开展安全用电、有序用电、节约用电的宣传活动" "对为电力事业做出突出贡献的单位和个人给予表彰和奖励"
theorem rule_65a54c721f6f_10 (f : Key → Fact) :
    evaluate check_65a54c721f6f_10 f = .opposed ↔ Opposed check_65a54c721f6f_10 f :=
  opposed_iff _ _
example : probes check_65a54c721f6f_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十一条（节选）　尚无国家标准的，应当符合行业标准。
条件义务
-/
def check_65a54c721f6f_21 : Clause := .duty "尚无国家标准的" "" "符合行业标准"
theorem rule_65a54c721f6f_21 (f : Key → Fact) :
    evaluate check_65a54c721f6f_21 f = .opposed ↔ Opposed check_65a54c721f6f_21 f :=
  opposed_iff _ _
example : probes check_65a54c721f6f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第六条（节选）　依法需要通过国家强制性产品认证的，应当获得国家强制性产品认证。
条件义务
-/
def check_34e99ad760b3_6 : Clause := .duty "依法需要通过国家强制性产品认证的" "" "获得国家强制性产品认证"
theorem rule_34e99ad760b3_6 (f : Key → Fact) :
    evaluate check_34e99ad760b3_6 f = .opposed ↔ Opposed check_34e99ad760b3_6 f :=
  opposed_iff _ _
example : probes check_34e99ad760b3_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第十五条（节选）　互联网电动自行车租赁经营企业应当确保投放的电动自行车及其蓄电池、充电器符合有关国家标准、行业标准和获得强制性产品认证，并及时清理违规停放充电的电动自行车。
并列义务
-/
def check_34e99ad760b3_15 : Clause := .both "互联网电动自行车租赁经营企业" "确保投放的电动自行车及其蓄电池、充电器符合有关国家标准、行业标准和获得强制性产品认证" "及时清理违规停放充电的电动自行车"
theorem rule_34e99ad760b3_15 (f : Key → Fact) :
    evaluate check_34e99ad760b3_15 f = .opposed ↔ Opposed check_34e99ad760b3_15 f :=
  opposed_iff _ _
example : probes check_34e99ad760b3_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第五条（节选）　各级人民政府应当把社会治安综合治理纳入社会发展的总体规划，并负责组织实施。
并列义务
-/
def check_fae13ab59e26_5 : Clause := .both "各级人民政府" "把社会治安综合治理纳入社会发展的总体规划" "负责组织实施"
theorem rule_fae13ab59e26_5 (f : Key → Fact) :
    evaluate check_fae13ab59e26_5 f = .opposed ↔ Opposed check_fae13ab59e26_5 f :=
  opposed_iff _ _
example : probes check_fae13ab59e26_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第九条（节选）　有关单位应当认真研究办理，并且答复建议机关。
并列义务
-/
def check_fae13ab59e26_9 : Clause := .both "有关单位" "认真研究办理" "答复建议机关"
theorem rule_fae13ab59e26_9 (f : Key → Fact) :
    evaluate check_fae13ab59e26_9 f = .opposed ↔ Opposed check_fae13ab59e26_9 f :=
  opposed_iff _ _
example : probes check_fae13ab59e26_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十三条（节选）　因建设、生产、经营等需要增加用水计划的，应当向城乡水务主管部门提出书面申请。
条件义务
-/
def check_284707f7a9b2_13 : Clause := .duty "因建设、生产、经营等需要增加用水计划的" "" "向城乡水务主管部门提出书面申请"
theorem rule_284707f7a9b2_13 (f : Key → Fact) :
    evaluate check_284707f7a9b2_13 f = .opposed ↔ Opposed check_284707f7a9b2_13 f :=
  opposed_iff _ _
example : probes check_284707f7a9b2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十四条（节选）　临时占用道路、停车场从事大型文化、体育、商贸等活动影响道路交通的，应当报公安机关交通管理部门审批。
条件义务
-/
def check_4e3e1f2a03cc_24 : Clause := .duty "临时占用道路、停车场从事大型文化、体育、商贸等活动影响道路交通的" "" "报公安机关交通管理部门审批"
theorem rule_4e3e1f2a03cc_24 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_24 f = .opposed ↔ Opposed check_4e3e1f2a03cc_24 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十四条（节选）　机动车在道路上发生仅造成车辆轻微财产损失交通事故的，当事人应当在撤离现场后按照相关规定处理。
条件义务
-/
def check_4e3e1f2a03cc_44 : Clause := .duty "机动车在道路上发生仅造成车辆轻微财产损失交通事故的" "当事人" "在撤离现场后按照相关规定处理"
theorem rule_4e3e1f2a03cc_44 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_44 f = .opposed ↔ Opposed check_4e3e1f2a03cc_44 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十二条（节选）　以承包、租赁或者委托等方式经营管理机动车辆的，应当约定各方的道路交通安全责任。
条件义务
-/
def check_4e3e1f2a03cc_52 : Clause := .duty "以承包、租赁或者委托等方式经营管理机动车辆的" "" "约定各方的道路交通安全责任"
theorem rule_4e3e1f2a03cc_52 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_52 f = .opposed ↔ Opposed check_4e3e1f2a03cc_52 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十五条（节选）　设计单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计的质量以及出具的施工图设计文件的准确性负责。
并列义务
-/
def check_6130f85cc416_25 : Clause := .both "设计单位" "按照抗震设防要求和工程建设强制性标准进行抗震设计" "对抗震设计的质量以及出具的施工图设计文件的准确性负责"
theorem rule_6130f85cc416_25 (f : Key → Fact) :
    evaluate check_6130f85cc416_25 f = .opposed ↔ Opposed check_6130f85cc416_25 f :=
  opposed_iff _ _
example : probes check_6130f85cc416_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十七条（节选）　建设工程不符合抗震设防要求的，建设单位应当组织整改。
条件义务
-/
def check_6130f85cc416_27 : Clause := .duty "建设工程不符合抗震设防要求的" "建设单位" "组织整改"
theorem rule_6130f85cc416_27 (f : Key → Fact) :
    evaluate check_6130f85cc416_27 f = .opposed ↔ Opposed check_6130f85cc416_27 f :=
  opposed_iff _ _
example : probes check_6130f85cc416_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十二条（节选）　城乡建设、市政公用、水利、经济和信息化等有关部门应当对铲车、挖掘机、吊车等各类大型机械设备及特种救援设备每年定期进行调查登记，并及时纳入全市地震应急救援拟征用装备数据库。
并列义务
-/
def check_6130f85cc416_42 : Clause := .both "城乡建设、市政公用、水利、经济和信息化等有关部门" "对铲车、挖掘机、吊车等各类大型机械设备及特种救援设备每年定期进行调查登记" "及时纳入全市地震应急救援拟征用装备数据库"
theorem rule_6130f85cc416_42 (f : Key → Fact) :
    evaluate check_6130f85cc416_42 f = .opposed ↔ Opposed check_6130f85cc416_42 f :=
  opposed_iff _ _
example : probes check_6130f85cc416_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
条件禁止
-/
def check_52433873a7c3_10 : Clause := .ban "未经论证或者经论证不符合水资源强制性约束控制指标的" "规划审批机关" "批准该规划"
theorem rule_52433873a7c3_10 (f : Key → Fact) :
    evaluate check_52433873a7c3_10 f = .opposed ↔ Opposed check_52433873a7c3_10 f :=
  opposed_iff _ _
example : probes check_52433873a7c3_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十六条（节选）　再生水经营单位应当保证再生水的水质、水压符合国家标准，并与用户签订再生水供用协议。
并列义务
-/
def check_52433873a7c3_16 : Clause := .both "再生水经营单位" "保证再生水的水质、水压符合国家标准" "与用户签订再生水供用协议"
theorem rule_52433873a7c3_16 (f : Key → Fact) :
    evaluate check_52433873a7c3_16 f = .opposed ↔ Opposed check_52433873a7c3_16 f :=
  opposed_iff _ _
example : probes check_52433873a7c3_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十一条（节选）　申请认定高新技术企业的，应当向高新区管委会提出申请。
条件义务
-/
def check_83f3af86cb9d_11 : Clause := .duty "申请认定高新技术企业的" "" "向高新区管委会提出申请"
theorem rule_83f3af86cb9d_11 (f : Key → Fact) :
    evaluate check_83f3af86cb9d_11 f = .opposed ↔ Opposed check_83f3af86cb9d_11 f :=
  opposed_iff _ _
example : probes check_83f3af86cb9d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十六条（节选）　高新区管委会对申请项目评审、立项的，应当优先扶持拥有自主知识产权的申请人。
条件义务
-/
def check_83f3af86cb9d_36 : Clause := .duty "高新区管委会对申请项目评审、立项的" "" "优先扶持拥有自主知识产权的申请人"
theorem rule_83f3af86cb9d_36 (f : Key → Fact) :
    evaluate check_83f3af86cb9d_36 f = .opposed ↔ Opposed check_83f3af86cb9d_36 f :=
  opposed_iff _ _
example : probes check_83f3af86cb9d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
