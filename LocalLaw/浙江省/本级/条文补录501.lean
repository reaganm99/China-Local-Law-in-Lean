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

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十二条（节选）　省、片区所在地设区的市人民政府及其有关部门在制定土地利用计划时，应当优先保障自贸试验区建设合理用地需求。
阶段义务
-/
def check_908c937e56f6_62 : Clause := .duty "省、片区所在地设区的市人民政府及其有关部门在制定土地利用计划时" "" "优先保障自贸试验区建设合理用地需求"
theorem rule_908c937e56f6_62 (f : Key → Fact) :
    evaluate check_908c937e56f6_62 f = .opposed ↔ Opposed check_908c937e56f6_62 f :=
  opposed_iff _ _
example : probes check_908c937e56f6_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十一条（节选）　乡镇人民代表大会举行会议时，应当邀请本行政区域内上级人民代表大会代表列席。
阶段义务
-/
def check_9b4fa6d2f573_21 : Clause := .duty "乡镇人民代表大会举行会议时" "" "邀请本行政区域内上级人民代表大会代表列席"
theorem rule_9b4fa6d2f573_21 (f : Key → Fact) :
    evaluate check_9b4fa6d2f573_21 f = .opposed ↔ Opposed check_9b4fa6d2f573_21 f :=
  opposed_iff _ _
example : probes check_9b4fa6d2f573_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第二十四条（节选）　主办单位答复代表时，应当向代表说明协办单位的办理意见。
阶段义务
-/
def check_79caa0aa885c_24 : Clause := .duty "主办单位答复代表时" "" "向代表说明协办单位的办理意见"
theorem rule_79caa0aa885c_24 (f : Key → Fact) :
    evaluate check_79caa0aa885c_24 f = .opposed ↔ Opposed check_79caa0aa885c_24 f :=
  opposed_iff _ _
example : probes check_79caa0aa885c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十九条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院在向省人民代表大会常务委员会报告代表建议、批评和意见办理情况时，应当报告代表建议、批评和意见的重点办理工作情况。
阶段义务
-/
def check_79caa0aa885c_39 : Clause := .duty "省人民政府、省监察委员会、省高级人民法院、省人民检察院在向省人民代表大会常务委员会报告代表建议、批评和意见办理情况时" "" "报告代表建议、批评和意见的重点办理工作情况"
theorem rule_79caa0aa885c_39 (f : Key → Fact) :
    evaluate check_79caa0aa885c_39 f = .opposed ↔ Opposed check_79caa0aa885c_39 f :=
  opposed_iff _ _
example : probes check_79caa0aa885c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十一条（节选）　省人大常委会主任会议讨论人事任免案时，提请机关或者有关部门应当派员到会说明。
阶段义务
-/
def check_17a953c60732_11 : Clause := .duty "省人大常委会主任会议讨论人事任免案时" "提请机关或者有关部门" "派员到会说明"
theorem rule_17a953c60732_11 (f : Key → Fact) :
    evaluate check_17a953c60732_11 f = .opposed ↔ Opposed check_17a953c60732_11 f :=
  opposed_iff _ _
example : probes check_17a953c60732_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十七条（节选）　专门委员会审议质询案后，应当向常务委员会或者主任会议提出报告。
阶段义务
-/
def check_47248d851c8c_37 : Clause := .duty "专门委员会审议质询案后" "" "向常务委员会或者主任会议提出报告"
theorem rule_47248d851c8c_37 (f : Key → Fact) :
    evaluate check_47248d851c8c_37 f = .opposed ↔ Opposed check_47248d851c8c_37 f :=
  opposed_iff _ _
example : probes check_47248d851c8c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十四条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_c378060d1ceb_34 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_c378060d1ceb_34 (f : Key → Fact) :
    evaluate check_c378060d1ceb_34 f = .opposed ↔ Opposed check_c378060d1ceb_34 f :=
  opposed_iff _ _
example : probes check_c378060d1ceb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十四条（节选）　评选企业和企业经营者涉及社会责任、生产经营管理等荣誉称号时，应当将企业是否实行民主管理作为依据。
阶段义务
-/
def check_4bce3ffa604a_34 : Clause := .duty "评选企业和企业经营者涉及社会责任、生产经营管理等荣誉称号时" "" "将企业是否实行民主管理作为依据"
theorem rule_4bce3ffa604a_34 (f : Key → Fact) :
    evaluate check_4bce3ffa604a_34 f = .opposed ↔ Opposed check_4bce3ffa604a_34 f :=
  opposed_iff _ _
example : probes check_4bce3ffa604a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第二十七条（节选）　县级以上人民政府有关部门编制部门预算时，应当制定本部门面向中小微企业预留采购份额的具体方案。
阶段义务
-/
def check_11feac31dc92_27 : Clause := .duty "县级以上人民政府有关部门编制部门预算时" "" "制定本部门面向中小微企业预留采购份额的具体方案"
theorem rule_11feac31dc92_27 (f : Key → Fact) :
    evaluate check_11feac31dc92_27 f = .opposed ↔ Opposed check_11feac31dc92_27 f :=
  opposed_iff _ _
example : probes check_11feac31dc92_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四十八条（节选）　设区的市、县（市、区）人民政府开展公租房、保障性租赁住房、共有产权住房等保障性住房建设选址时，应当将中小微企业布局纳入综合考虑因素。
阶段义务
-/
def check_11feac31dc92_48 : Clause := .duty "设区的市、县（市、区）人民政府开展公租房、保障性租赁住房、共有产权住房等保障性住房建设选址时" "" "将中小微企业布局纳入综合考虑因素"
theorem rule_11feac31dc92_48 (f : Key → Fact) :
    evaluate check_11feac31dc92_48 f = .opposed ↔ Opposed check_11feac31dc92_48 f :=
  opposed_iff _ _
example : probes check_11feac31dc92_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三十条（节选）　全民健身设施投入使用前，应当明确管理单位及其职责。
阶段义务
-/
def check_b7d210d21da6_30 : Clause := .duty "全民健身设施投入使用前" "" "明确管理单位及其职责"
theorem rule_b7d210d21da6_30 (f : Key → Fact) :
    evaluate check_b7d210d21da6_30 f = .opposed ↔ Opposed check_b7d210d21da6_30 f :=
  opposed_iff _ _
example : probes check_b7d210d21da6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十四条（节选）　未经本人书面同意，不得归集自然人收入、存款、有价证券、商业保险、不动产以及纳税数额的信息。
批准或同意等前提
-/
def check_9254a041d75b_14 : Clause := .ban "未经本人书面同意" "" "归集自然人收入、存款、有价证券、商业保险、不动产以及纳税数额的信息"
theorem rule_9254a041d75b_14 (f : Key → Fact) :
    evaluate check_9254a041d75b_14 f = .opposed ↔ Opposed check_9254a041d75b_14 f :=
  opposed_iff _ _
example : probes check_9254a041d75b_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第二十八条（节选）　乡（镇）人民政府在签订协议前，应当征求有关村民委员会的意见。
阶段义务
-/
def check_d18ec3078464_28 : Clause := .duty "乡（镇）人民政府在签订协议前" "" "征求有关村民委员会的意见"
theorem rule_d18ec3078464_28 (f : Key → Fact) :
    evaluate check_d18ec3078464_28 f = .opposed ↔ Opposed check_d18ec3078464_28 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十七条（节选）　原有车道的经营期限届满后，省人民政府应当降低通行费标准。
阶段义务
-/
def check_d18ec3078464_47 : Clause := .duty "原有车道的经营期限届满后" "省人民政府" "降低通行费标准"
theorem rule_d18ec3078464_47 (f : Key → Fact) :
    evaluate check_d18ec3078464_47 f = .opposed ↔ Opposed check_d18ec3078464_47 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第九条（节选）　合作社申请登记时，应当按照《中华人民共和国农民专业合作社法》等法律、行政法规的规定提交文件和材料。
阶段义务
-/
def check_8f538e7242cf_9 : Clause := .duty "合作社申请登记时" "" "按照《中华人民共和国农民专业合作社法》等法律、行政法规的规定提交文件和材料"
theorem rule_8f538e7242cf_9 (f : Key → Fact) :
    evaluate check_8f538e7242cf_9 f = .opposed ↔ Opposed check_8f538e7242cf_9 f :=
  opposed_iff _ _
example : probes check_8f538e7242cf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十七条（节选）　用于屠宰的动物经产地检疫合格后，应当运送至检疫证明标示的动物屠宰加工场所。
阶段义务
-/
def check_9948e00ffb02_17 : Clause := .duty "用于屠宰的动物经产地检疫合格后" "" "运送至检疫证明标示的动物屠宰加工场所"
theorem rule_9948e00ffb02_17 (f : Key → Fact) :
    evaluate check_9948e00ffb02_17 f = .opposed ↔ Opposed check_9948e00ffb02_17 f :=
  opposed_iff _ _
example : probes check_9948e00ffb02_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十六条（节选）　人力资源社会保障主管部门实行书面审查时，应当事先公告通知。
阶段义务
-/
def check_6dd90267e2bc_16 : Clause := .duty "人力资源社会保障主管部门实行书面审查时" "" "事先公告通知"
theorem rule_6dd90267e2bc_16 (f : Key → Fact) :
    evaluate check_6dd90267e2bc_16 f = .opposed ↔ Opposed check_6dd90267e2bc_16 f :=
  opposed_iff _ _
example : probes check_6dd90267e2bc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第三十七条（节选）　定点医药机构医保医师、药师职称评定时，相关部门应当查询其是否存在违反医疗保障规定的医药服务行为记录。
阶段义务
-/
def check_52971fd3a364_37 : Clause := .duty "定点医药机构医保医师、药师职称评定时" "相关部门" "查询其是否存在违反医疗保障规定的医药服务行为记录"
theorem rule_52971fd3a364_37 (f : Key → Fact) :
    evaluate check_52971fd3a364_37 f = .opposed ↔ Opposed check_52971fd3a364_37 f :=
  opposed_iff _ _
example : probes check_52971fd3a364_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十二条（节选）　公民在获准出国定居前，所在单位不得因其申请出国定居而给予其停职、停薪、免职、辞退处理或者解除劳动（聘用）合同。
阶段禁止
-/
def check_eeb3a9097f59_22 : Clause := .ban "公民在获准出国定居前" "所在单位" "因其申请出国定居而给予其停职、停薪、免职、辞退处理或者解除劳动（聘用）合同"
theorem rule_eeb3a9097f59_22 (f : Key → Fact) :
    evaluate check_eeb3a9097f59_22 f = .opposed ↔ Opposed check_eeb3a9097f59_22 f :=
  opposed_iff _ _
example : probes check_eeb3a9097f59_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十条（节选）　保护规划报送审批前，应当先经组织编制机关的本级人民代表大会常务委员会审议。
阶段义务
-/
def check_40b7dda35bc5_20 : Clause := .duty "保护规划报送审批前" "" "先经组织编制机关的本级人民代表大会常务委员会审议"
theorem rule_40b7dda35bc5_20 (f : Key → Fact) :
    evaluate check_40b7dda35bc5_20 f = .opposed ↔ Opposed check_40b7dda35bc5_20 f :=
  opposed_iff _ _
example : probes check_40b7dda35bc5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十三条（节选）　历史文化名城、街区、名镇、名村经批准公布后，省城乡建设主管部门应当会同省文物主管部门对保护状况和保护规划编制及实施情况进行定期检查和跟踪监测。
阶段义务
-/
def check_40b7dda35bc5_43 : Clause := .duty "历史文化名城、街区、名镇、名村经批准公布后" "省城乡建设主管部门" "会同省文物主管部门对保护状况和保护规划编制及实施情况进行定期检查和跟踪监测"
theorem rule_40b7dda35bc5_43 (f : Key → Fact) :
    evaluate check_40b7dda35bc5_43 f = .opposed ↔ Opposed check_40b7dda35bc5_43 f :=
  opposed_iff _ _
example : probes check_40b7dda35bc5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十九条（节选）　县级以上人民政府将发展规划草案提请本级人民代表大会审查和批准前，应当将发展规划草案报同级党的委员会审议。
阶段义务
-/
def check_df5b44209454_19 : Clause := .duty "县级以上人民政府将发展规划草案提请本级人民代表大会审查和批准前" "" "将发展规划草案报同级党的委员会审议"
theorem rule_df5b44209454_19 (f : Key → Fact) :
    evaluate check_df5b44209454_19 f = .opposed ↔ Opposed check_df5b44209454_19 f :=
  opposed_iff _ _
example : probes check_df5b44209454_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十二条（节选）　发展规划草案在提请本级人民代表大会审查和批准前，发展改革主管部门应当按照规定要求将发展规划草案报上一级发展改革主管部门衔接审查。
阶段义务
-/
def check_df5b44209454_22 : Clause := .duty "发展规划草案在提请本级人民代表大会审查和批准前" "发展改革主管部门" "按照规定要求将发展规划草案报上一级发展改革主管部门衔接审查"
theorem rule_df5b44209454_22 (f : Key → Fact) :
    evaluate check_df5b44209454_22 f = .opposed ↔ Opposed check_df5b44209454_22 f :=
  opposed_iff _ _
example : probes check_df5b44209454_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十条（节选）　可再生能源综合管理部门和自然资源主管部门在履行项目审批、选址审批、用地或者用海审核等职责时，不得将可再生能源开发利用规划确定的可再生能源项目建设场址用于其他项目建设。
阶段禁止
-/
def check_b1a3141355f3_10 : Clause := .ban "可再生能源综合管理部门和自然资源主管部门在履行项目审批、选址审批、用地或者用海审核等职责时" "" "将可再生能源开发利用规划确定的可再生能源项目建设场址用于其他项目建设"
theorem rule_b1a3141355f3_10 (f : Key → Fact) :
    evaluate check_b1a3141355f3_10 f = .opposed ↔ Opposed check_b1a3141355f3_10 f :=
  opposed_iff _ _
example : probes check_b1a3141355f3_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三十九条（节选）　司法鉴定机构和司法鉴定人完成司法鉴定后，应当按司法鉴定文书规范要求向委托人出具司法鉴定文书。
阶段义务
-/
def check_e4ea9ff0f7c0_39 : Clause := .duty "司法鉴定机构和司法鉴定人完成司法鉴定后" "" "按司法鉴定文书规范要求向委托人出具司法鉴定文书"
theorem rule_e4ea9ff0f7c0_39 (f : Key → Fact) :
    evaluate check_e4ea9ff0f7c0_39 f = .opposed ↔ Opposed check_e4ea9ff0f7c0_39 f :=
  opposed_iff _ _
example : probes check_e4ea9ff0f7c0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十六条（节选）　常务委员会召开会议时，应当保证常务委员会组成人员必要的审议时间。
阶段义务
-/
def check_7dd7269b174e_46 : Clause := .duty "常务委员会召开会议时" "" "保证常务委员会组成人员必要的审议时间"
theorem rule_7dd7269b174e_46 (f : Key → Fact) :
    evaluate check_7dd7269b174e_46 f = .opposed ↔ Opposed check_7dd7269b174e_46 f :=
  opposed_iff _ _
example : probes check_7dd7269b174e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第三条（节选）　市场监督管理部门和其他有关行政主管部门履行服务和监督职责时，应当尊重和保护当事人依法享有的权利。
阶段义务
-/
def check_268cbc456468_3 : Clause := .duty "市场监督管理部门和其他有关行政主管部门履行服务和监督职责时" "" "尊重和保护当事人依法享有的权利"
theorem rule_268cbc456468_3 (f : Key → Fact) :
    evaluate check_268cbc456468_3 f = .opposed ↔ Opposed check_268cbc456468_3 f :=
  opposed_iff _ _
example : probes check_268cbc456468_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十四条（节选）　工业固体废物产生单位、开发区（园区）进行建设项目或者规划的生态环境影响评价时，应当分别将工业固体废物源头减量、开发区（园区）循环化改造作为生态环境保护措施纳入生态环境影响评价文件。
阶段义务
-/
def check_309bb9be6370_24 : Clause := .duty "工业固体废物产生单位、开发区（园区）进行建设项目或者规划的生态环境影响评价时" "" "分别将工业固体废物源头减量、开发区（园区）循环化改造作为生态环境保护措施纳入生态环境影响评价文件"
theorem rule_309bb9be6370_24 (f : Key → Fact) :
    evaluate check_309bb9be6370_24 f = .opposed ↔ Opposed check_309bb9be6370_24 f :=
  opposed_iff _ _
example : probes check_309bb9be6370_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第九条（节选）　承租人按照房改政策购房后，设区的市、县（市、区）人民政府应当对其按照被征收人予以补偿。
阶段义务
-/
def check_384a6841e707_9 : Clause := .duty "承租人按照房改政策购房后" "设区的市、县（市、区）人民政府" "对其按照被征收人予以补偿"
theorem rule_384a6841e707_9 (f : Key → Fact) :
    evaluate check_384a6841e707_9 f = .opposed ↔ Opposed check_384a6841e707_9 f :=
  opposed_iff _ _
example : probes check_384a6841e707_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十三条（节选）　过渡期限届满前，房屋征收部门应当交付用于产权调换房屋。
阶段义务
-/
def check_384a6841e707_23 : Clause := .duty "过渡期限届满前" "房屋征收部门" "交付用于产权调换房屋"
theorem rule_384a6841e707_23 (f : Key → Fact) :
    evaluate check_384a6841e707_23 f = .opposed ↔ Opposed check_384a6841e707_23 f :=
  opposed_iff _ _
example : probes check_384a6841e707_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第八条（节选）　土地整治规划编制前，县级以上人民政府国土资源主管部门应当会同同级有关部门开展土地整治潜力调查。
阶段义务
-/
def check_0c33a0f57465_8 : Clause := .duty "土地整治规划编制前" "县级以上人民政府国土资源主管部门" "会同同级有关部门开展土地整治潜力调查"
theorem rule_0c33a0f57465_8 (f : Key → Fact) :
    evaluate check_0c33a0f57465_8 f = .opposed ↔ Opposed check_0c33a0f57465_8 f :=
  opposed_iff _ _
example : probes check_0c33a0f57465_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十九条（节选）　项目组织实施单位在土地整治项目实施过程中，不得变更土地整治项目的规划设计。
阶段禁止
-/
def check_0c33a0f57465_19 : Clause := .ban "项目组织实施单位在土地整治项目实施过程中" "" "变更土地整治项目的规划设计"
theorem rule_0c33a0f57465_19 (f : Key → Fact) :
    evaluate check_0c33a0f57465_19 f = .opposed ↔ Opposed check_0c33a0f57465_19 f :=
  opposed_iff _ _
example : probes check_0c33a0f57465_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十六条（节选）　报请批准时，应当提交报请批准地方性法规的书面报告、地方性法规文本及其说明。
阶段义务
-/
def check_c36d7bfedabb_66 : Clause := .duty "报请批准时" "" "提交报请批准地方性法规的书面报告、地方性法规文本及其说明"
theorem rule_c36d7bfedabb_66 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_66 f = .opposed ↔ Opposed check_c36d7bfedabb_66 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第二十九条（节选）　地质灾害险情未消除前，被转移人员不得擅自返回。
阶段禁止
-/
def check_ae19cd47572f_29 : Clause := .ban "地质灾害险情未消除前" "被转移人员" "擅自返回"
theorem rule_ae19cd47572f_29 (f : Key → Fact) :
    evaluate check_ae19cd47572f_29 f = .opposed ↔ Opposed check_ae19cd47572f_29 f :=
  opposed_iff _ _
example : probes check_ae19cd47572f_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十一条（节选）　举办大型户外活动时，举办单位应当设置足够的临时公共厕所。
阶段义务
-/
def check_6d2c6d399ac6_41 : Clause := .duty "举办大型户外活动时" "举办单位" "设置足够的临时公共厕所"
theorem rule_6d2c6d399ac6_41 (f : Key → Fact) :
    evaluate check_6d2c6d399ac6_41 f = .opposed ↔ Opposed check_6d2c6d399ac6_41 f :=
  opposed_iff _ _
example : probes check_6d2c6d399ac6_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十四条（节选）　城市、县人民政府自然资源主管部门依法提出或者明确规划条件时，应当根据详细规划将城市景观风貌控制和引导要求列入规划条件。
阶段义务
-/
def check_13650b78b3d6_14 : Clause := .duty "城市、县人民政府自然资源主管部门依法提出或者明确规划条件时" "" "根据详细规划将城市景观风貌控制和引导要求列入规划条件"
theorem rule_13650b78b3d6_14 (f : Key → Fact) :
    evaluate check_13650b78b3d6_14 f = .opposed ↔ Opposed check_13650b78b3d6_14 f :=
  opposed_iff _ _
example : probes check_13650b78b3d6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十九条（节选）　自然资源主管部门核发选址意见书或者提出规划条件时，应当书面告知公共环境艺术品配置投资要求。
阶段义务
-/
def check_13650b78b3d6_19 : Clause := .duty "自然资源主管部门核发选址意见书或者提出规划条件时" "" "书面告知公共环境艺术品配置投资要求"
theorem rule_13650b78b3d6_19 (f : Key → Fact) :
    evaluate check_13650b78b3d6_19 f = .opposed ↔ Opposed check_13650b78b3d6_19 f :=
  opposed_iff _ _
example : probes check_13650b78b3d6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十二条（节选）　发展改革部门依法审批建设项目投资概算时，应当审核公共环境艺术品的配置投资比例。
阶段义务
-/
def check_13650b78b3d6_22 : Clause := .duty "发展改革部门依法审批建设项目投资概算时" "" "审核公共环境艺术品的配置投资比例"
theorem rule_13650b78b3d6_22 (f : Key → Fact) :
    evaluate check_13650b78b3d6_22 f = .opposed ↔ Opposed check_13650b78b3d6_22 f :=
  opposed_iff _ _
example : probes check_13650b78b3d6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十三条（节选）　居民住宅区配套幼儿园经验收合格后，建设单位应当将其移交县（市、区）人民政府。
阶段义务
-/
def check_0c1cdcfae74b_13 : Clause := .duty "居民住宅区配套幼儿园经验收合格后" "建设单位" "将其移交县（市、区）人民政府"
theorem rule_0c1cdcfae74b_13 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_13 f = .opposed ↔ Opposed check_0c1cdcfae74b_13 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十二条（节选）　学龄前儿童入园前，应当按照规定进行健康检查。
阶段义务
-/
def check_0c1cdcfae74b_32 : Clause := .duty "学龄前儿童入园前" "" "按照规定进行健康检查"
theorem rule_0c1cdcfae74b_32 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_32 f = .opposed ↔ Opposed check_0c1cdcfae74b_32 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五十二条（节选）　教育行政部门、其他有关部门接到投诉、举报后，应当及时调查处理。
阶段义务
-/
def check_0c1cdcfae74b_52 : Clause := .duty "教育行政部门、其他有关部门接到投诉、举报后" "" "及时调查处理"
theorem rule_0c1cdcfae74b_52 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_52 f = .opposed ↔ Opposed check_0c1cdcfae74b_52 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第五十二条（节选）　事故发生地人民政府和负有安全生产监督管理职责的部门接到事故报告后，应当立即组织救援。
阶段义务
-/
def check_b5167ffa0dff_52 : Clause := .duty "事故发生地人民政府和负有安全生产监督管理职责的部门接到事故报告后" "" "立即组织救援"
theorem rule_b5167ffa0dff_52 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_52 f = .opposed ↔ Opposed check_b5167ffa0dff_52 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十六条（节选）　未经原审批部门同意，任何单位和个人不得擅自改变人民防空工程的设计。
批准或同意等前提
-/
def check_c32c259efb03_16 : Clause := .ban "未经原审批部门同意" "任何单位和个人" "擅自改变人民防空工程的设计"
theorem rule_c32c259efb03_16 (f : Key → Fact) :
    evaluate check_c32c259efb03_16 f = .opposed ↔ Opposed check_c32c259efb03_16 f :=
  opposed_iff _ _
example : probes check_c32c259efb03_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十四条（节选）　电信业务经营者、银行业金融机构、非银行支付机构、互联网服务提供者等数据持有者在接到公安机关协查通知后，应当通过统一的信息化系统及时提供符合要求的电子数据。
阶段义务
-/
def check_45d0e196758b_34 : Clause := .duty "电信业务经营者、银行业金融机构、非银行支付机构、互联网服务提供者等数据持有者在接到公安机关协查通知后" "" "通过统一的信息化系统及时提供符合要求的电子数据"
theorem rule_45d0e196758b_34 (f : Key → Fact) :
    evaluate check_45d0e196758b_34 f = .opposed ↔ Opposed check_45d0e196758b_34 f :=
  opposed_iff _ _
example : probes check_45d0e196758b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第七条（节选）　县级以上人民政府民政部门在办理慈善组织登记和认定时，不得在慈善法等法律、行政法规的规定之外增设条件。
阶段禁止
-/
def check_1d33ab4920b9_7 : Clause := .ban "县级以上人民政府民政部门在办理慈善组织登记和认定时" "" "在慈善法等法律、行政法规的规定之外增设条件"
theorem rule_1d33ab4920b9_7 (f : Key → Fact) :
    evaluate check_1d33ab4920b9_7 f = .opposed ↔ Opposed check_1d33ab4920b9_7 f :=
  opposed_iff _ _
example : probes check_1d33ab4920b9_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第三十五条（节选）　民政部门、其他有关部门或者慈善行业组织接到投诉、举报后，应当及时调查处理并将处理结果告知投诉、举报人。
阶段义务
-/
def check_1d33ab4920b9_35 : Clause := .duty "民政部门、其他有关部门或者慈善行业组织接到投诉、举报后" "" "及时调查处理并将处理结果告知投诉、举报人"
theorem rule_1d33ab4920b9_35 (f : Key → Fact) :
    evaluate check_1d33ab4920b9_35 f = .opposed ↔ Opposed check_1d33ab4920b9_35 f :=
  opposed_iff _ _
example : probes check_1d33ab4920b9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十一条（节选）　新一届村民委员会产生后，应当及时推选产生新一届村务监督委员会。
阶段义务
-/
def check_d911870738d1_31 : Clause := .duty "新一届村民委员会产生后" "" "及时推选产生新一届村务监督委员会"
theorem rule_d911870738d1_31 (f : Key → Fact) :
    evaluate check_d911870738d1_31 f = .opposed ↔ Opposed check_d911870738d1_31 f :=
  opposed_iff _ _
example : probes check_d911870738d1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第八条（节选）　矿山建设单位或者设计单位在向矿山企业主管部门报送待审的初步设计文件时，必须同时将安全设施设计说明书报送同级安全生产监督管理部门。
阶段义务
-/
def check_faaa796157c7_8 : Clause := .duty "矿山建设单位或者设计单位在向矿山企业主管部门报送待审的初步设计文件时" "" "同时将安全设施设计说明书报送同级安全生产监督管理部门"
theorem rule_faaa796157c7_8 (f : Key → Fact) :
    evaluate check_faaa796157c7_8 f = .opposed ↔ Opposed check_faaa796157c7_8 f :=
  opposed_iff _ _
example : probes check_faaa796157c7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十二条（节选）　房产、户籍等主管部门在办理老年人自有房屋的过户等手续时，应当核查老年人签名同意的材料。
阶段义务
-/
def check_a606f180ae58_12 : Clause := .duty "房产、户籍等主管部门在办理老年人自有房屋的过户等手续时" "" "核查老年人签名同意的材料"
theorem rule_a606f180ae58_12 (f : Key → Fact) :
    evaluate check_a606f180ae58_12 f = .opposed ↔ Opposed check_a606f180ae58_12 f :=
  opposed_iff _ _
example : probes check_a606f180ae58_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十二条（节选）　未经道路管理部门许可，任何单位和个人不得在道路两侧设置平面交叉口、通道、出入口。
批准或同意等前提
-/
def check_8466f6c8c5a3_32 : Clause := .ban "未经道路管理部门许可" "任何单位和个人" "在道路两侧设置平面交叉口、通道、出入口"
theorem rule_8466f6c8c5a3_32 (f : Key → Fact) :
    evaluate check_8466f6c8c5a3_32 f = .opposed ↔ Opposed check_8466f6c8c5a3_32 f :=
  opposed_iff _ _
example : probes check_8466f6c8c5a3_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十二条（节选）　车辆通过没有交通信号控制的交叉路口时，应当让行人和右方道路的来车先行。
阶段义务
-/
def check_8466f6c8c5a3_42 : Clause := .duty "车辆通过没有交通信号控制的交叉路口时" "" "让行人和右方道路的来车先行"
theorem rule_8466f6c8c5a3_42 (f : Key → Fact) :
    evaluate check_8466f6c8c5a3_42 f = .opposed ↔ Opposed check_8466f6c8c5a3_42 f :=
  opposed_iff _ _
example : probes check_8466f6c8c5a3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十七条（节选）　接受处理后，公安机关交通管理部门应当立即返还机动车或者机动车驾驶证。
阶段义务
-/
def check_8466f6c8c5a3_87 : Clause := .duty "接受处理后" "公安机关交通管理部门" "立即返还机动车或者机动车驾驶证"
theorem rule_8466f6c8c5a3_87 (f : Key → Fact) :
    evaluate check_8466f6c8c5a3_87 f = .opposed ↔ Opposed check_8466f6c8c5a3_87 f :=
  opposed_iff _ _
example : probes check_8466f6c8c5a3_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二十七条（节选）　审计组对审计事项实施审计后，应当向审计机关提出审计组的审计报告。
阶段义务
-/
def check_0c47ceb99515_27 : Clause := .duty "审计组对审计事项实施审计后" "" "向审计机关提出审计组的审计报告"
theorem rule_0c47ceb99515_27 (f : Key → Fact) :
    evaluate check_0c47ceb99515_27 f = .opposed ↔ Opposed check_0c47ceb99515_27 f :=
  opposed_iff _ _
example : probes check_0c47ceb99515_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十条（节选）　国家机关、企业事业单位、社会团体在录用、聘用工作人员时，不得以生活习俗等方面理由拒绝录用、聘用少数民族公民。
阶段禁止
-/
def check_adda88e9c657_10 : Clause := .ban "国家机关、企业事业单位、社会团体在录用、聘用工作人员时" "" "以生活习俗等方面理由拒绝录用、聘用少数民族公民"
theorem rule_adda88e9c657_10 (f : Key → Fact) :
    evaluate check_adda88e9c657_10 f = .opposed ↔ Opposed check_adda88e9c657_10 f :=
  opposed_iff _ _
example : probes check_adda88e9c657_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十七条（节选）　市、县社会保险行政部门受理工伤认定申请后，应当根据审核需要对劳动人事关系、事故伤害情况进行调查核实。
阶段义务
-/
def check_01e6c2befb13_17 : Clause := .duty "市、县社会保险行政部门受理工伤认定申请后" "" "根据审核需要对劳动人事关系、事故伤害情况进行调查核实"
theorem rule_01e6c2befb13_17 (f : Key → Fact) :
    evaluate check_01e6c2befb13_17 f = .opposed ↔ Opposed check_01e6c2befb13_17 f :=
  opposed_iff _ _
example : probes check_01e6c2befb13_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十七条（节选）　政务咨询投诉举报平台收到投诉、举报后，应当按照规定转交市场监督管理部门或者其他有关部门依据职责办理。
阶段义务
-/
def check_f88a3c505d39_27 : Clause := .duty "政务咨询投诉举报平台收到投诉、举报后" "" "按照规定转交市场监督管理部门或者其他有关部门依据职责办理"
theorem rule_f88a3c505d39_27 (f : Key → Fact) :
    evaluate check_f88a3c505d39_27 f = .opposed ↔ Opposed check_f88a3c505d39_27 f :=
  opposed_iff _ _
example : probes check_f88a3c505d39_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十五条（节选）　建设工程施工承包商在提交工程竣工验收报告时，应当开具工程保修书。
阶段义务
-/
def check_f1f575bc8621_25 : Clause := .duty "建设工程施工承包商在提交工程竣工验收报告时" "" "开具工程保修书"
theorem rule_f1f575bc8621_25 (f : Key → Fact) :
    evaluate check_f1f575bc8621_25 f = .opposed ↔ Opposed check_f1f575bc8621_25 f :=
  opposed_iff _ _
example : probes check_f1f575bc8621_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十五条（节选）　监理单位承接监理业务后，应当组建建设工程项目监理部。
阶段义务
-/
def check_7de2d199d388_15 : Clause := .duty "监理单位承接监理业务后" "" "组建建设工程项目监理部"
theorem rule_7de2d199d388_15 (f : Key → Fact) :
    evaluate check_7de2d199d388_15 f = .opposed ↔ Opposed check_7de2d199d388_15 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十五条（节选）　有关部门或者单位在录用公务员、招生、办理出国出境手续时，应当查验适龄公民的兵役证。
阶段义务
-/
def check_639556777e20_15 : Clause := .duty "有关部门或者单位在录用公务员、招生、办理出国出境手续时" "" "查验适龄公民的兵役证"
theorem rule_639556777e20_15 (f : Key → Fact) :
    evaluate check_639556777e20_15 f = .opposed ↔ Opposed check_639556777e20_15 f :=
  opposed_iff _ _
example : probes check_639556777e20_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十三条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者提供相应的人身意外伤害保险。
阶段义务
-/
def check_9333a2f21fd9_23 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者提供相应的人身意外伤害保险"
theorem rule_9333a2f21fd9_23 (f : Key → Fact) :
    evaluate check_9333a2f21fd9_23 f = .opposed ↔ Opposed check_9333a2f21fd9_23 f :=
  opposed_iff _ _
example : probes check_9333a2f21fd9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十九条（节选）　快件收派人员上门服务时，应当按照快递服务标准要求穿着标记快递服务品牌标识的统一工装并佩戴工号牌。
阶段义务
-/
def check_8621638f3179_29 : Clause := .duty "快件收派人员上门服务时" "" "按照快递服务标准要求穿着标记快递服务品牌标识的统一工装并佩戴工号牌"
theorem rule_8621638f3179_29 (f : Key → Fact) :
    evaluate check_8621638f3179_29 f = .opposed ↔ Opposed check_8621638f3179_29 f :=
  opposed_iff _ _
example : probes check_8621638f3179_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第八条（节选）　房屋转让或者出租时，房屋转让人、出租人应当将房屋建筑主体和承重结构的拆除、变动情况告知受让人或者承租人。
阶段义务
-/
def check_3386188d33d6_8 : Clause := .duty "房屋转让或者出租时" "房屋转让人、出租人" "将房屋建筑主体和承重结构的拆除、变动情况告知受让人或者承租人"
theorem rule_3386188d33d6_8 (f : Key → Fact) :
    evaluate check_3386188d33d6_8 f = .opposed ↔ Opposed check_3386188d33d6_8 f :=
  opposed_iff _ _
example : probes check_3386188d33d6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第三十四条（节选）　房地产经纪机构提供经纪服务时，应当向受让人或者抵押权人提示危险房屋安全风险。
阶段义务
-/
def check_3386188d33d6_34 : Clause := .duty "房地产经纪机构提供经纪服务时" "" "向受让人或者抵押权人提示危险房屋安全风险"
theorem rule_3386188d33d6_34 (f : Key → Fact) :
    evaluate check_3386188d33d6_34 f = .opposed ↔ Opposed check_3386188d33d6_34 f :=
  opposed_iff _ _
example : probes check_3386188d33d6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十九条（节选）　未经依法批准，不得迁移、拆除。
批准或同意等前提
-/
def check_50e39c7537f2_19 : Clause := .ban "未经依法批准" "" "迁移、拆除"
theorem rule_50e39c7537f2_19 (f : Key → Fact) :
    evaluate check_50e39c7537f2_19 f = .opposed ↔ Opposed check_50e39c7537f2_19 f :=
  opposed_iff _ _
example : probes check_50e39c7537f2_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第三十三条（节选）　考古发掘工作结束后，省文物行政部门应当及时将处理意见书面通知建设单位。
阶段义务
-/
def check_50e39c7537f2_33 : Clause := .duty "考古发掘工作结束后" "省文物行政部门" "及时将处理意见书面通知建设单位"
theorem rule_50e39c7537f2_33 (f : Key → Fact) :
    evaluate check_50e39c7537f2_33 f = .opposed ↔ Opposed check_50e39c7537f2_33 f :=
  opposed_iff _ _
example : probes check_50e39c7537f2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十五条（节选）　旅游者接受相关组织或者机构的救助后，应当支付应由个人承担的费用。
阶段义务
-/
def check_41aaf2065c3f_45 : Clause := .duty "旅游者接受相关组织或者机构的救助后" "" "支付应由个人承担的费用"
theorem rule_41aaf2065c3f_45 (f : Key → Fact) :
    evaluate check_41aaf2065c3f_45 f = .opposed ↔ Opposed check_41aaf2065c3f_45 f :=
  opposed_iff _ _
example : probes check_41aaf2065c3f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十二条（节选）　未成年人的父母离婚时，应当妥善处理未成年子女的抚养、教育、探望、财产等事宜。
阶段义务
-/
def check_ccccba7c81f0_12 : Clause := .duty "未成年人的父母离婚时" "" "妥善处理未成年子女的抚养、教育、探望、财产等事宜"
theorem rule_ccccba7c81f0_12 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_12 f = .opposed ↔ Opposed check_ccccba7c81f0_12 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十八条（节选）　公安机关接到报告后，应当按照规定及时处置。
阶段义务
-/
def check_ccccba7c81f0_18 : Clause := .duty "公安机关接到报告后" "" "按照规定及时处置"
theorem rule_ccccba7c81f0_18 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_18 f = .opposed ↔ Opposed check_ccccba7c81f0_18 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第二十四条（节选）　学校、幼儿园发生突发事件时，应当优先保护未成年人的安全。
阶段义务
-/
def check_ccccba7c81f0_24 : Clause := .duty "学校、幼儿园发生突发事件时" "" "优先保护未成年人的安全"
theorem rule_ccccba7c81f0_24 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_24 f = .opposed ↔ Opposed check_ccccba7c81f0_24 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十七条（节选）　未经未成年人的父母或者其他监护人同意，医疗卫生机构不得向未成年人提供医疗美容服务。
批准或同意等前提
-/
def check_ccccba7c81f0_37 : Clause := .ban "未经未成年人的父母或者其他监护人同意" "医疗卫生机构" "向未成年人提供医疗美容服务"
theorem rule_ccccba7c81f0_37 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_37 f = .opposed ↔ Opposed check_ccccba7c81f0_37 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十九条（节选）　公安机关、人民检察院、人民法院等部门在首次接触被限制人身自由的人员时，应当主动询问其是否有未成年人需要照顾。
阶段义务
-/
def check_ccccba7c81f0_59 : Clause := .duty "公安机关、人民检察院、人民法院等部门在首次接触被限制人身自由的人员时" "" "主动询问其是否有未成年人需要照顾"
theorem rule_ccccba7c81f0_59 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_59 f = .opposed ↔ Opposed check_ccccba7c81f0_59 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十条（节选）　社员大会选举、罢免社管会、社监会成员和对重大事项作出决定时，应当采用无记名投票。
阶段义务
-/
def check_edb23f184acc_30 : Clause := .duty "社员大会选举、罢免社管会、社监会成员和对重大事项作出决定时" "" "采用无记名投票"
theorem rule_edb23f184acc_30 (f : Key → Fact) :
    evaluate check_edb23f184acc_30 f = .opposed ↔ Opposed check_edb23f184acc_30 f :=
  opposed_iff _ _
example : probes check_edb23f184acc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第八条（节选）　省人民政府及其林业行政主管部门安排松材线虫病防治经费时，应当向松材线虫病防治任务重、经济欠发达的地区倾斜。
阶段义务
-/
def check_8c7969bfd8c5_8 : Clause := .duty "省人民政府及其林业行政主管部门安排松材线虫病防治经费时" "" "向松材线虫病防治任务重、经济欠发达的地区倾斜"
theorem rule_8c7969bfd8c5_8 (f : Key → Fact) :
    evaluate check_8c7969bfd8c5_8 f = .opposed ↔ Opposed check_8c7969bfd8c5_8 f :=
  opposed_iff _ _
example : probes check_8c7969bfd8c5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十六条（节选）　电力、广播电影电视、通信等单位采购含有松木材料的物品时，应当将检疫要求列入采购合同条款。
阶段义务
-/
def check_8c7969bfd8c5_16 : Clause := .duty "电力、广播电影电视、通信等单位采购含有松木材料的物品时" "" "将检疫要求列入采购合同条款"
theorem rule_8c7969bfd8c5_16 (f : Key → Fact) :
    evaluate check_8c7969bfd8c5_16 f = .opposed ↔ Opposed check_8c7969bfd8c5_16 f :=
  opposed_iff _ _
example : probes check_8c7969bfd8c5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第十九条（节选）　国家档案馆、部门档案馆通过购买方式收集档案时，应当对拟购买的档案的真伪、价值进行鉴定和评估。
阶段义务
-/
def check_d499ecdbddb1_19 : Clause := .duty "国家档案馆、部门档案馆通过购买方式收集档案时" "" "对拟购买的档案的真伪、价值进行鉴定和评估"
theorem rule_d499ecdbddb1_19 (f : Key → Fact) :
    evaluate check_d499ecdbddb1_19 f = .opposed ↔ Opposed check_d499ecdbddb1_19 f :=
  opposed_iff _ _
example : probes check_d499ecdbddb1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十六条（节选）　未经委托人同意，检验机构不得将检验业务全部或者部分转委托给其他检验机构。
批准或同意等前提
-/
def check_07db8d648960_26 : Clause := .ban "未经委托人同意" "检验机构" "将检验业务全部或者部分转委托给其他检验机构"
theorem rule_07db8d648960_26 (f : Key → Fact) :
    evaluate check_07db8d648960_26 f = .opposed ↔ Opposed check_07db8d648960_26 f :=
  opposed_iff _ _
example : probes check_07db8d648960_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十九条（节选）　未经委托人同意，检验机构不得擅自公开检验报告或者其数据、结果。
批准或同意等前提
-/
def check_07db8d648960_29 : Clause := .ban "未经委托人同意" "检验机构" "擅自公开检验报告或者其数据、结果"
theorem rule_07db8d648960_29 (f : Key → Fact) :
    evaluate check_07db8d648960_29 f = .opposed ↔ Opposed check_07db8d648960_29 f :=
  opposed_iff _ _
example : probes check_07db8d648960_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十四条（节选）　整改合格前，检验机构不得从事检验服务活动。
阶段禁止
-/
def check_07db8d648960_44 : Clause := .ban "整改合格前" "检验机构" "从事检验服务活动"
theorem rule_07db8d648960_44 (f : Key → Fact) :
    evaluate check_07db8d648960_44 f = .opposed ↔ Opposed check_07db8d648960_44 f :=
  opposed_iff _ _
example : probes check_07db8d648960_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十条（节选）　行政执法机关在民用机场区域进行行政执法时，民用机场运营人、航空运输企业以及其他相关驻场单位应当予以配合。
阶段义务
-/
def check_a1ecc1898a52_20 : Clause := .duty "行政执法机关在民用机场区域进行行政执法时" "民用机场运营人、航空运输企业以及其他相关驻场单位" "予以配合"
theorem rule_a1ecc1898a52_20 (f : Key → Fact) :
    evaluate check_a1ecc1898a52_20 f = .opposed ↔ Opposed check_a1ecc1898a52_20 f :=
  opposed_iff _ _
example : probes check_a1ecc1898a52_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第十五条（节选）　水利工程具备验收条件时，应当及时组织验收。
阶段义务
-/
def check_5235ea733c1f_15 : Clause := .duty "水利工程具备验收条件时" "" "及时组织验收"
theorem rule_5235ea733c1f_15 (f : Key → Fact) :
    evaluate check_5235ea733c1f_15 f = .opposed ↔ Opposed check_5235ea733c1f_15 f :=
  opposed_iff _ _
example : probes check_5235ea733c1f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十二条（节选）　在危险坝、病坝除险加固前，水库管理单位应当对水库采取空库运行或者限制蓄水措施。
阶段义务
-/
def check_5235ea733c1f_22 : Clause := .duty "在危险坝、病坝除险加固前" "水库管理单位" "对水库采取空库运行或者限制蓄水措施"
theorem rule_5235ea733c1f_22 (f : Key → Fact) :
    evaluate check_5235ea733c1f_22 f = .opposed ↔ Opposed check_5235ea733c1f_22 f :=
  opposed_iff _ _
example : probes check_5235ea733c1f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第二十四条（节选）　省水行政主管部门对工程建设方案依法实施审查时，应当对工程建设影响水文监测情况一并提出意见。
阶段义务
-/
def check_611dfddf80fa_24 : Clause := .duty "省水行政主管部门对工程建设方案依法实施审查时" "" "对工程建设影响水文监测情况一并提出意见"
theorem rule_611dfddf80fa_24 (f : Key → Fact) :
    evaluate check_611dfddf80fa_24 f = .opposed ↔ Opposed check_611dfddf80fa_24 f :=
  opposed_iff _ _
example : probes check_611dfddf80fa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第九条（节选）　未经批准，不得改变海洋功能区划确定的海域功能。
批准或同意等前提
-/
def check_9f30a973ea2c_9 : Clause := .ban "未经批准" "" "改变海洋功能区划确定的海域功能"
theorem rule_9f30a973ea2c_9 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_9 f = .opposed ↔ Opposed check_9f30a973ea2c_9 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十九条（节选）　县级以上人民政府海洋主管部门对海域使用申请审查后，应当报有批准权的人民政府审批。
阶段义务
-/
def check_9f30a973ea2c_19 : Clause := .duty "县级以上人民政府海洋主管部门对海域使用申请审查后" "" "报有批准权的人民政府审批"
theorem rule_9f30a973ea2c_19 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_19 f = .opposed ↔ Opposed check_9f30a973ea2c_19 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十八条（节选）　海塘的管理范围和保护范围划定后，县级以上人民政府应当树立界碑并按照海塘闭合区设立里程桩。
阶段义务
-/
def check_6ee22d207577_18 : Clause := .duty "海塘的管理范围和保护范围划定后" "县级以上人民政府" "树立界碑并按照海塘闭合区设立里程桩"
theorem rule_6ee22d207577_18 (f : Key → Fact) :
    evaluate check_6ee22d207577_18 f = .opposed ↔ Opposed check_6ee22d207577_18 f :=
  opposed_iff _ _
example : probes check_6ee22d207577_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十八条（节选）　微型消防站、志愿消防队等消防组织建立后，应当报当地消防救援机构备案。
阶段义务
-/
def check_3c86310b273e_48 : Clause := .duty "微型消防站、志愿消防队等消防组织建立后" "" "报当地消防救援机构备案"
theorem rule_3c86310b273e_48 (f : Key → Fact) :
    evaluate check_3c86310b273e_48 f = .opposed ↔ Opposed check_3c86310b273e_48 f :=
  opposed_iff _ _
example : probes check_3c86310b273e_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第十六条（节选）　发布湿地名录及范围时，应当公布湿地名称、行政区域、地理坐标、湿地类型、主管部门等内容。
阶段义务
-/
def check_bb778b941e24_16 : Clause := .duty "发布湿地名录及范围时" "" "公布湿地名称、行政区域、地理坐标、湿地类型、主管部门等内容"
theorem rule_bb778b941e24_16 (f : Key → Fact) :
    evaluate check_bb778b941e24_16 f = .opposed ↔ Opposed check_bb778b941e24_16 f :=
  opposed_iff _ _
example : probes check_bb778b941e24_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十四条（节选）　爱国卫生义务监督员在进行监督检查时，应当佩戴标志或者出示证件。
阶段义务
-/
def check_798d0aa54709_44 : Clause := .duty "爱国卫生义务监督员在进行监督检查时" "" "佩戴标志或者出示证件"
theorem rule_798d0aa54709_44 (f : Key → Fact) :
    evaluate check_798d0aa54709_44 f = .opposed ↔ Opposed check_798d0aa54709_44 f :=
  opposed_iff _ _
example : probes check_798d0aa54709_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十五条（节选）　前期物业服务合同终止时，物业服务人应当将上述接收的资料移交给业主委员会。
阶段义务
-/
def check_5c9164b4ade8_25 : Clause := .duty "前期物业服务合同终止时" "物业服务人" "将上述接收的资料移交给业主委员会"
theorem rule_5c9164b4ade8_25 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_25 f = .opposed ↔ Opposed check_5c9164b4ade8_25 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十七条（节选）　未经业主大会同意，不得改变其用途。
批准或同意等前提
-/
def check_5c9164b4ade8_27 : Clause := .ban "未经业主大会同意" "" "改变其用途"
theorem rule_5c9164b4ade8_27 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_27 f = .opposed ↔ Opposed check_5c9164b4ade8_27 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十一条（节选）　物业服务人承接物业时，应当与业主委员会办理物业交接验收手续。
阶段义务
-/
def check_5c9164b4ade8_31 : Clause := .duty "物业服务人承接物业时" "" "与业主委员会办理物业交接验收手续"
theorem rule_5c9164b4ade8_31 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_31 f = .opposed ↔ Opposed check_5c9164b4ade8_31 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十六条（节选）　物业主管部门或者有关行政管理部门接到报告、投诉、举报后，应当依法及时处理。
阶段义务
-/
def check_5c9164b4ade8_46 : Clause := .duty "物业主管部门或者有关行政管理部门接到报告、投诉、举报后" "" "依法及时处理"
theorem rule_5c9164b4ade8_46 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_46 f = .opposed ↔ Opposed check_5c9164b4ade8_46 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十条（节选）　气瓶充装单位在气体充装前，应当按照安全技术规范的要求对气瓶进行安全检查。
阶段义务
-/
def check_1b573c856149_10 : Clause := .duty "气瓶充装单位在气体充装前" "" "按照安全技术规范的要求对气瓶进行安全检查"
theorem rule_1b573c856149_10 (f : Key → Fact) :
    evaluate check_1b573c856149_10 f = .opposed ↔ Opposed check_1b573c856149_10 f :=
  opposed_iff _ _
example : probes check_1b573c856149_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十四条（节选）　生态环境损害发生后，省、设区的市人民政府或者其指定的部门、机构应当根据国家规定组织开展生态环境损害调查、鉴定评估、责任认定、修复方案编制等工作。
阶段义务
-/
def check_2f965052cd82_24 : Clause := .duty "生态环境损害发生后" "省、设区的市人民政府或者其指定的部门、机构" "根据国家规定组织开展生态环境损害调查、鉴定评估、责任认定、修复方案编制等工作"
theorem rule_2f965052cd82_24 (f : Key → Fact) :
    evaluate check_2f965052cd82_24 f = .opposed ↔ Opposed check_2f965052cd82_24 f :=
  opposed_iff _ _
example : probes check_2f965052cd82_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十三条（节选）　引起中断供电的原因消除后，供电企业应当及时恢复供电。
阶段义务
-/
def check_db3c70e51283_53 : Clause := .duty "引起中断供电的原因消除后" "供电企业" "及时恢复供电"
theorem rule_db3c70e51283_53 (f : Key → Fact) :
    evaluate check_db3c70e51283_53 f = .opposed ↔ Opposed check_db3c70e51283_53 f :=
  opposed_iff _ _
example : probes check_db3c70e51283_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十三条（节选）　电力建设项目取得建设工程规划许可后，县级以上人民政府应当对依法确定的电力线路保护区进行公告。
阶段义务
-/
def check_db3c70e51283_63 : Clause := .duty "电力建设项目取得建设工程规划许可后" "县级以上人民政府" "对依法确定的电力线路保护区进行公告"
theorem rule_db3c70e51283_63 (f : Key → Fact) :
    evaluate check_db3c70e51283_63 f = .opposed ↔ Opposed check_db3c70e51283_63 f :=
  opposed_iff _ _
example : probes check_db3c70e51283_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十八条（节选）　自然资源主管部门受理土地复垦验收申请后，应当会同同级农业农村、生态环境、林业等部门组织土地复垦验收。
阶段义务
-/
def check_2076f8be197a_18 : Clause := .duty "自然资源主管部门受理土地复垦验收申请后" "" "会同同级农业农村、生态环境、林业等部门组织土地复垦验收"
theorem rule_2076f8be197a_18 (f : Key → Fact) :
    evaluate check_2076f8be197a_18 f = .opposed ↔ Opposed check_2076f8be197a_18 f :=
  opposed_iff _ _
example : probes check_2076f8be197a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十一条（节选）　住房救助对象的住房因公共利益需要被征收时，应当按照有关规定优先给予住房保障。
阶段义务
-/
def check_f99aa438d81a_31 : Clause := .duty "住房救助对象的住房因公共利益需要被征收时" "" "按照有关规定优先给予住房保障"
theorem rule_f99aa438d81a_31 (f : Key → Fact) :
    evaluate check_f99aa438d81a_31 f = .opposed ↔ Opposed check_f99aa438d81a_31 f :=
  opposed_iff _ _
example : probes check_f99aa438d81a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第五十三条（节选）　统一受理窗口、社会救助经办机构或者县县（市、区）民政部门接到求助后，应当及时办理或者转交其他社会救助管理部门办理。
阶段义务
-/
def check_f99aa438d81a_53 : Clause := .duty "统一受理窗口、社会救助经办机构或者县县（市、区）民政部门接到求助后" "" "及时办理或者转交其他社会救助管理部门办理"
theorem rule_f99aa438d81a_53 (f : Key → Fact) :
    evaluate check_f99aa438d81a_53 f = .opposed ↔ Opposed check_f99aa438d81a_53 f :=
  opposed_iff _ _
example : probes check_f99aa438d81a_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十条（节选）　原粮销售出库后，应当在六个月内完成补库。
阶段义务
-/
def check_eb63b04da706_20 : Clause := .duty "原粮销售出库后" "" "在六个月内完成补库"
theorem rule_eb63b04da706_20 (f : Key → Fact) :
    evaluate check_eb63b04da706_20 f = .opposed ↔ Opposed check_eb63b04da706_20 f :=
  opposed_iff _ _
example : probes check_eb63b04da706_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十一条（节选）　未经本级人民政府批准，任何单位和个人不得擅自动用地方储备粮。
批准或同意等前提
-/
def check_eb63b04da706_21 : Clause := .ban "未经本级人民政府批准" "任何单位和个人" "擅自动用地方储备粮"
theorem rule_eb63b04da706_21 (f : Key → Fact) :
    evaluate check_eb63b04da706_21 f = .opposed ↔ Opposed check_eb63b04da706_21 f :=
  opposed_iff _ _
example : probes check_eb63b04da706_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第十八条（节选）　各级人民政府及有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游、历史文化名城名镇名村等相关专项规划时，应当体现红色资源保护传承的需要。
阶段义务
-/
def check_a0a93f3d2fce_18 : Clause := .duty "各级人民政府及有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游、历史文化名城名镇名村等相关专项规划时" "" "体现红色资源保护传承的需要"
theorem rule_a0a93f3d2fce_18 (f : Key → Fact) :
    evaluate check_a0a93f3d2fce_18 f = .opposed ↔ Opposed check_a0a93f3d2fce_18 f :=
  opposed_iff _ _
example : probes check_a0a93f3d2fce_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第十二条（节选）　统计检查人员在行使统计检查监督权时，应当出示统计检查证件。
阶段义务
-/
def check_c35b945643f9_12 : Clause := .duty "统计检查人员在行使统计检查监督权时" "" "出示统计检查证件"
theorem rule_c35b945643f9_12 (f : Key → Fact) :
    evaluate check_c35b945643f9_12 f = .opposed ↔ Opposed check_c35b945643f9_12 f :=
  opposed_iff _ _
example : probes check_c35b945643f9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十三条（节选）　港航管理机构在航道巡查中发现桥梁及其他跨（穿）航道建筑物存在影响航道安全畅通隐患时，应当及时通知其权属单位或者管理维护单位。
阶段义务
-/
def check_ca370df2a79b_23 : Clause := .duty "港航管理机构在航道巡查中发现桥梁及其他跨（穿）航道建筑物存在影响航道安全畅通隐患时" "" "及时通知其权属单位或者管理维护单位"
theorem rule_ca370df2a79b_23 (f : Key → Fact) :
    evaluate check_ca370df2a79b_23 f = .opposed ↔ Opposed check_ca370df2a79b_23 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十二条（节选）　街道办事处在编制街道预算草案时，应当征求人大街道工委的意见。
阶段义务
-/
def check_ce53aa3e66e1_12 : Clause := .duty "街道办事处在编制街道预算草案时" "" "征求人大街道工委的意见"
theorem rule_ce53aa3e66e1_12 (f : Key → Fact) :
    evaluate check_ce53aa3e66e1_12 f = .opposed ↔ Opposed check_ce53aa3e66e1_12 f :=
  opposed_iff _ _
example : probes check_ce53aa3e66e1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十五条（节选）　街道办事处召开重要会议时，应当邀请人大街道工委主任或者副主任参加。
阶段义务
-/
def check_ce53aa3e66e1_15 : Clause := .duty "街道办事处召开重要会议时" "" "邀请人大街道工委主任或者副主任参加"
theorem rule_ce53aa3e66e1_15 (f : Key → Fact) :
    evaluate check_ce53aa3e66e1_15 f = .opposed ↔ Opposed check_ce53aa3e66e1_15 f :=
  opposed_iff _ _
example : probes check_ce53aa3e66e1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第十条（节选）　交通运输主管部门依法许可班车客运后，应当对经营者已取得车辆营运证的车辆配发班车客运标志牌。
阶段义务
-/
def check_d5b278273081_10 : Clause := .duty "交通运输主管部门依法许可班车客运后" "" "对经营者已取得车辆营运证的车辆配发班车客运标志牌"
theorem rule_d5b278273081_10 (f : Key → Fact) :
    evaluate check_d5b278273081_10 f = .opposed ↔ Opposed check_d5b278273081_10 f :=
  opposed_iff _ _
example : probes check_d5b278273081_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十七条（节选）　网约出租车平台经营者制定和调整计价规则、收入分配规则时，应当公开征求网约出租车驾驶人员以及工会组织、行业协会的意见。
阶段义务
-/
def check_d5b278273081_27 : Clause := .duty "网约出租车平台经营者制定和调整计价规则、收入分配规则时" "" "公开征求网约出租车驾驶人员以及工会组织、行业协会的意见"
theorem rule_d5b278273081_27 (f : Key → Fact) :
    evaluate check_d5b278273081_27 f = .opposed ↔ Opposed check_d5b278273081_27 f :=
  opposed_iff _ _
example : probes check_d5b278273081_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十九条（节选）　铁路路基保护区划定后，铁路运输企业应当设置警示标志。
阶段义务
-/
def check_e87d283d2616_29 : Clause := .duty "铁路路基保护区划定后" "铁路运输企业" "设置警示标志"
theorem rule_e87d283d2616_29 (f : Key → Fact) :
    evaluate check_e87d283d2616_29 f = .opposed ↔ Opposed check_e87d283d2616_29 f :=
  opposed_iff _ _
example : probes check_e87d283d2616_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十八条（节选）　发生严重危及城乡居民生活生产用水安全的特大干旱灾害时，应当优先保障城乡居民生活用水。
阶段义务
-/
def check_95084866da84_38 : Clause := .duty "发生严重危及城乡居民生活生产用水安全的特大干旱灾害时" "" "优先保障城乡居民生活用水"
theorem rule_95084866da84_38 (f : Key → Fact) :
    evaluate check_95084866da84_38 f = .opposed ↔ Opposed check_95084866da84_38 f :=
  opposed_iff _ _
example : probes check_95084866da84_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十二条（节选）　地震灾害发生后，省地震工作主管部门应当及时会同应急管理、财政、发展改革、住房城乡建设、自然资源、水行政、民政、交通运输、市场监督管理、农业农村等部门开展地震灾害损失调查评估工作。
阶段义务
-/
def check_3c5f1e60fb23_32 : Clause := .duty "地震灾害发生后" "省地震工作主管部门" "及时会同应急管理、财政、发展改革、住房城乡建设、自然资源、水行政、民政、交通运输、市场监督管理、农业农村等部门开展地震灾害损失调查评估工作"
theorem rule_3c5f1e60fb23_32 (f : Key → Fact) :
    evaluate check_3c5f1e60fb23_32 f = .opposed ↔ Opposed check_3c5f1e60fb23_32 f :=
  opposed_iff _ _
example : probes check_3c5f1e60fb23_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第三十八条（节选）　在授予用人单位或者经营者荣誉称号、评定用人单位信用等级、评选劳动关系和谐企业时，应当将用人单位是否建立集体协商集体合同制度作为重要依据。
阶段义务
-/
def check_b368bf21137f_38 : Clause := .duty "在授予用人单位或者经营者荣誉称号、评定用人单位信用等级、评选劳动关系和谐企业时" "" "将用人单位是否建立集体协商集体合同制度作为重要依据"
theorem rule_b368bf21137f_38 (f : Key → Fact) :
    evaluate check_b368bf21137f_38 f = .opposed ↔ Opposed check_b368bf21137f_38 f :=
  opposed_iff _ _
example : probes check_b368bf21137f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十四条（节选）　乡（镇）人民代表大会主席团对本级预算草案初步方案及上一年预算执行情况进行研究时，应当听取本级人民代表大会代表和公众的意见。
阶段义务
-/
def check_010f64d20836_14 : Clause := .duty "乡（镇）人民代表大会主席团对本级预算草案初步方案及上一年预算执行情况进行研究时" "" "听取本级人民代表大会代表和公众的意见"
theorem rule_010f64d20836_14 (f : Key → Fact) :
    evaluate check_010f64d20836_14 f = .opposed ↔ Opposed check_010f64d20836_14 f :=
  opposed_iff _ _
example : probes check_010f64d20836_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十五条（节选）　街道办事处将其编制的预算报送县（市、区）人民政府前，应当征求县（市、区）人民代表大会常务委员会街道工作委员会的意见。
阶段义务
-/
def check_010f64d20836_15 : Clause := .duty "街道办事处将其编制的预算报送县（市、区）人民政府前" "" "征求县（市、区）人民代表大会常务委员会街道工作委员会的意见"
theorem rule_010f64d20836_15 (f : Key → Fact) :
    evaluate check_010f64d20836_15 f = .opposed ↔ Opposed check_010f64d20836_15 f :=
  opposed_iff _ _
example : probes check_010f64d20836_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十七条（节选）　各级人民政府在本级人民代表大会举行会议时，应当采取多种形式向本级人民代表大会代表解读预算草案和上一年预算执行情况报告的内容。
阶段义务
-/
def check_010f64d20836_17 : Clause := .duty "各级人民政府在本级人民代表大会举行会议时" "" "采取多种形式向本级人民代表大会代表解读预算草案和上一年预算执行情况报告的内容"
theorem rule_010f64d20836_17 (f : Key → Fact) :
    evaluate check_010f64d20836_17 f = .opposed ↔ Opposed check_010f64d20836_17 f :=
  opposed_iff _ _
example : probes check_010f64d20836_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第二十条（节选）　公安机关、人民检察院、人民法院调查取证时，医疗机构应当据实出具诊断、治疗证明。
阶段义务
-/
def check_87c4c658a4ee_20 : Clause := .duty "公安机关、人民检察院、人民法院调查取证时" "医疗机构" "据实出具诊断、治疗证明"
theorem rule_87c4c658a4ee_20 (f : Key → Fact) :
    evaluate check_87c4c658a4ee_20 f = .opposed ↔ Opposed check_87c4c658a4ee_20 f :=
  opposed_iff _ _
example : probes check_87c4c658a4ee_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十八条（节选）　城市、县人民政府城乡规划主管部门核发风景名胜区内重大建设项目的建设工程规划许可证或者乡村建设规划许可证前，应当将建设工程设计方案报省人民政府建设主管部门征求意见。
阶段义务
-/
def check_5e3d94522811_28 : Clause := .duty "城市、县人民政府城乡规划主管部门核发风景名胜区内重大建设项目的建设工程规划许可证或者乡村建设规划许可证前" "" "将建设工程设计方案报省人民政府建设主管部门征求意见"
theorem rule_5e3d94522811_28 (f : Key → Fact) :
    evaluate check_5e3d94522811_28 f = .opposed ↔ Opposed check_5e3d94522811_28 f :=
  opposed_iff _ _
example : probes check_5e3d94522811_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第二十五条（节选）　编制县、乡镇级国土空间总体规划时，应当按照规定要求安排用于保障乡村产业发展的建设用地指标。
阶段义务
-/
def check_968e59c30dc9_25 : Clause := .duty "编制县、乡镇级国土空间总体规划时" "" "按照规定要求安排用于保障乡村产业发展的建设用地指标"
theorem rule_968e59c30dc9_25 (f : Key → Fact) :
    evaluate check_968e59c30dc9_25 f = .opposed ↔ Opposed check_968e59c30dc9_25 f :=
  opposed_iff _ _
example : probes check_968e59c30dc9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第十七条（节选）　本省有关国家机关和仲裁机构办理与民间借贷相关的案件时，应当依法将民间借贷备案材料视为证明力较高的证据和判断民间借贷合法性的重要依据。
阶段义务
-/
def check_4dca232a2ed6_17 : Clause := .duty "本省有关国家机关和仲裁机构办理与民间借贷相关的案件时" "" "依法将民间借贷备案材料视为证明力较高的证据和判断民间借贷合法性的重要依据"
theorem rule_4dca232a2ed6_17 (f : Key → Fact) :
    evaluate check_4dca232a2ed6_17 f = .opposed ↔ Opposed check_4dca232a2ed6_17 f :=
  opposed_iff _ _
example : probes check_4dca232a2ed6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
