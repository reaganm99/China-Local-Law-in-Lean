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

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第三十四条（节选）　当事人提出的事实属实、理由成立的，专利行政主管部门应当予以采纳。
条件义务
-/
def check_8ba98cc32898_34 : Clause := .duty "当事人提出的事实属实、理由成立的" "专利行政主管部门" "予以采纳"
theorem rule_8ba98cc32898_34 (f : Key → Fact) :
    evaluate check_8ba98cc32898_34 f = .opposed ↔ Opposed check_8ba98cc32898_34 f :=
  opposed_iff _ _
example : probes check_8ba98cc32898_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十二条（节选）　乡镇人民政府和街道办事处与县级人民政府有关部门或者其他乡镇人民政府和街道办事处发生案件管辖争议的，应当协商解决。
条件义务
-/
def check_d04c90d55be5_32 : Clause := .duty "乡镇人民政府和街道办事处与县级人民政府有关部门或者其他乡镇人民政府和街道办事处发生案件管辖争议的" "" "协商解决"
theorem rule_d04c90d55be5_32 (f : Key → Fact) :
    evaluate check_d04c90d55be5_32 f = .opposed ↔ Opposed check_d04c90d55be5_32 f :=
  opposed_iff _ _
example : probes check_d04c90d55be5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十六条（节选）　发现涉嫌违纪、职务违法或者职务犯罪问题线索的，应当由县级人民政府司法行政部门向同级纪检监察机关移送。
条件义务
-/
def check_d04c90d55be5_46 : Clause := .duty "发现涉嫌违纪、职务违法或者职务犯罪问题线索的" "" "由县级人民政府司法行政部门向同级纪检监察机关移送"
theorem rule_d04c90d55be5_46 (f : Key → Fact) :
    evaluate check_d04c90d55be5_46 f = .opposed ↔ Opposed check_d04c90d55be5_46 f :=
  opposed_iff _ _
example : probes check_d04c90d55be5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十二条（节选）　用人单位通过人力资源市场招用人员的，人力资源服务机构应当核实求职者所提供的个人身份的基本信息。
条件义务
-/
def check_e3d8dc5376ba_32 : Clause := .duty "用人单位通过人力资源市场招用人员的" "人力资源服务机构" "核实求职者所提供的个人身份的基本信息"
theorem rule_e3d8dc5376ba_32 (f : Key → Fact) :
    evaluate check_e3d8dc5376ba_32 f = .opposed ↔ Opposed check_e3d8dc5376ba_32 f :=
  opposed_iff _ _
example : probes check_e3d8dc5376ba_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十一条（节选）　销售的人参及其产品标注理化指标、卫生指标等产品质量特性状况的，应当具有人参检验检测机构出具的检验检测证明。
条件义务
-/
def check_2e4d9cf7473b_31 : Clause := .duty "销售的人参及其产品标注理化指标、卫生指标等产品质量特性状况的" "" "具有人参检验检测机构出具的检验检测证明"
theorem rule_2e4d9cf7473b_31 (f : Key → Fact) :
    evaluate check_2e4d9cf7473b_31 f = .opposed ↔ Opposed check_2e4d9cf7473b_31 f :=
  opposed_iff _ _
example : probes check_2e4d9cf7473b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十一条（节选）　代表要求当面反映情况的，应当及时安排。
条件义务
-/
def check_94d34cf9a1e6_21 : Clause := .duty "代表要求当面反映情况的" "" "及时安排"
theorem rule_94d34cf9a1e6_21 (f : Key → Fact) :
    evaluate check_94d34cf9a1e6_21 f = .opposed ↔ Opposed check_94d34cf9a1e6_21 f :=
  opposed_iff _ _
example : probes check_94d34cf9a1e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十九条（节选）　列席会议的人员因病或者其他原因不能列席会议的，应当向会议秘书处书面请假。
条件义务
-/
def check_d63fdf5fb53d_19 : Clause := .duty "列席会议的人员因病或者其他原因不能列席会议的" "" "向会议秘书处书面请假"
theorem rule_d63fdf5fb53d_19 (f : Key → Fact) :
    evaluate check_d63fdf5fb53d_19 f = .opposed ↔ Opposed check_d63fdf5fb53d_19 f :=
  opposed_iff _ _
example : probes check_d63fdf5fb53d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十一条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_d63fdf5fb53d_61 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_d63fdf5fb53d_61 (f : Key → Fact) :
    evaluate check_d63fdf5fb53d_61 f = .opposed ↔ Opposed check_d63fdf5fb53d_61 f :=
  opposed_iff _ _
example : probes check_d63fdf5fb53d_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第八条（节选）　企业中女职工、劳务派遣工、残疾职工、少数民族职工、农民工凡是占到职工总数百分之八以上的，应当有协商代表。
条件义务
-/
def check_044effc70ce4_8 : Clause := .duty "企业中女职工、劳务派遣工、残疾职工、少数民族职工、农民工凡是占到职工总数百分之八以上的" "" "有协商代表"
theorem rule_044effc70ce4_8 (f : Key → Fact) :
    evaluate check_044effc70ce4_8 f = .opposed ↔ Opposed check_044effc70ce4_8 f :=
  opposed_iff _ _
example : probes check_044effc70ce4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十一条（节选）　企业方或者职工方未履行工资集体合同规定义务的，应当依法承担相应的违约责任。
条件义务
-/
def check_044effc70ce4_41 : Clause := .duty "企业方或者职工方未履行工资集体合同规定义务的" "" "依法承担相应的违约责任"
theorem rule_044effc70ce4_41 (f : Key → Fact) :
    evaluate check_044effc70ce4_41 f = .opposed ↔ Opposed check_044effc70ce4_41 f :=
  opposed_iff _ _
example : probes check_044effc70ce4_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十八条（节选）　因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成经营主体普遍性生产经营困难的，县级以上人民政府及其有关部门应当及时依法采取救助、补偿、减免等纾困帮扶政策措施。
条件义务
-/
def check_f3f86511181f_18 : Clause := .duty "因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成经营主体普遍性生产经营困难的" "县级以上人民政府及其有关部门" "及时依法采取救助、补偿、减免等纾困帮扶政策措施"
theorem rule_f3f86511181f_18 (f : Key → Fact) :
    evaluate check_f3f86511181f_18 f = .opposed ↔ Opposed check_f3f86511181f_18 f :=
  opposed_iff _ _
example : probes check_f3f86511181f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第四十条（节选）　实行行政审批告知承诺的，有关部门应当一次性告知申请人审批条件和需要提交的材料。
条件义务
-/
def check_f3f86511181f_40 : Clause := .duty "实行行政审批告知承诺的" "有关部门" "一次性告知申请人审批条件和需要提交的材料"
theorem rule_f3f86511181f_40 (f : Key → Fact) :
    evaluate check_f3f86511181f_40 f = .opposed ↔ Opposed check_f3f86511181f_40 f :=
  opposed_iff _ _
example : probes check_f3f86511181f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十四条（节选）　同一部门对企业实施多项监督检查能够合并进行的，应当合并进行。
条件义务
-/
def check_29f2b5dcb97a_54 : Clause := .duty "同一部门对企业实施多项监督检查能够合并进行的" "" "合并进行"
theorem rule_29f2b5dcb97a_54 (f : Key → Fact) :
    evaluate check_29f2b5dcb97a_54 f = .opposed ↔ Opposed check_29f2b5dcb97a_54 f :=
  opposed_iff _ _
example : probes check_29f2b5dcb97a_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第六条（节选）　经确认的科技企业变更经营范围、设立条件、合并、分立、迁移或者停业的，应当及时把变更情况报原办理确认手续的科技行政部门备案或者取消。
条件义务
-/
def check_8abb7fa66e9d_6 : Clause := .duty "经确认的科技企业变更经营范围、设立条件、合并、分立、迁移或者停业的" "" "及时把变更情况报原办理确认手续的科技行政部门备案或者取消"
theorem rule_8abb7fa66e9d_6 (f : Key → Fact) :
    evaluate check_8abb7fa66e9d_6 f = .opposed ↔ Opposed check_8abb7fa66e9d_6 f :=
  opposed_iff _ _
example : probes check_8abb7fa66e9d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第十二条（节选）　有效期届满需要延续的，生产企业应当在有效期届满三十日前提出申请。
条件义务
-/
def check_ab354f853351_12 : Clause := .duty "有效期届满需要延续的" "生产企业" "在有效期届满三十日前提出申请"
theorem rule_ab354f853351_12 (f : Key → Fact) :
    evaluate check_ab354f853351_12 f = .opposed ↔ Opposed check_ab354f853351_12 f :=
  opposed_iff _ _
example : probes check_ab354f853351_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十四条（节选）　高危体育项目经营场所停业、复业的，应当向原审批部门办理停业、复业登记。
条件义务
-/
def check_1924b68527be_44 : Clause := .duty "高危体育项目经营场所停业、复业的" "" "向原审批部门办理停业、复业登记"
theorem rule_1924b68527be_44 (f : Key → Fact) :
    evaluate check_1924b68527be_44 f = .opposed ↔ Opposed check_1924b68527be_44 f :=
  opposed_iff _ _
example : probes check_1924b68527be_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十六条（节选）　当事人要求公证机构对公示内容予以说明、解释的，公证机构应当予以说明、解释。
条件义务
-/
def check_250f28f7f8c9_16 : Clause := .duty "当事人要求公证机构对公示内容予以说明、解释的" "公证机构" "予以说明、解释"
theorem rule_250f28f7f8c9_16 (f : Key → Fact) :
    evaluate check_250f28f7f8c9_16 f = .opposed ↔ Opposed check_250f28f7f8c9_16 f :=
  opposed_iff _ _
example : probes check_250f28f7f8c9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第三十六条（节选）　公证机构撤销公证书的，应当报公证协会备案。
条件义务
-/
def check_250f28f7f8c9_36 : Clause := .duty "公证机构撤销公证书的" "" "报公证协会备案"
theorem rule_250f28f7f8c9_36 (f : Key → Fact) :
    evaluate check_250f28f7f8c9_36 f = .opposed ↔ Opposed check_250f28f7f8c9_36 f :=
  opposed_iff _ _
example : probes check_250f28f7f8c9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十条（节选）　县级以上人民政府交通运输主管部门应当按照国家标准设置交通标志、标线，并保证交通标志、标线完好、清晰。
并列义务
-/
def check_7a7bb120f123_20 : Clause := .both "县级以上人民政府交通运输主管部门" "按照国家标准设置交通标志、标线" "保证交通标志、标线完好、清晰"
theorem rule_7a7bb120f123_20 (f : Key → Fact) :
    evaluate check_7a7bb120f123_20 f = .opposed ↔ Opposed check_7a7bb120f123_20 f :=
  opposed_iff _ _
example : probes check_7a7bb120f123_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十九条（节选）　使用财政资金养护的，应当由交通运输主管部门会同财政部门审查。
条件义务
-/
def check_7a7bb120f123_29 : Clause := .duty "使用财政资金养护的" "" "由交通运输主管部门会同财政部门审查"
theorem rule_7a7bb120f123_29 (f : Key → Fact) :
    evaluate check_7a7bb120f123_29 f = .opposed ↔ Opposed check_7a7bb120f123_29 f :=
  opposed_iff _ _
example : probes check_7a7bb120f123_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十一条（节选）　公路管理机构、公路经营企业应当按照省人民政府交通运输主管部门的规定巡查公路，并作巡查记录。
并列义务
-/
def check_7a7bb120f123_41 : Clause := .both "公路管理机构、公路经营企业" "按照省人民政府交通运输主管部门的规定巡查公路" "作巡查记录"
theorem rule_7a7bb120f123_41 (f : Key → Fact) :
    evaluate check_7a7bb120f123_41 f = .opposed ↔ Opposed check_7a7bb120f123_41 f :=
  opposed_iff _ _
example : probes check_7a7bb120f123_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十六条（节选）　已建成的居住（小）区无养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地县级人民政府应当通过新建、改建、购置、置换、租赁等方式逐步配置。
条件义务
-/
def check_7b8e5a0b6768_16 : Clause := .duty "已建成的居住（小）区无养老服务设施或者养老服务设施未达到规划要求和建设标准的" "所在地县级人民政府" "通过新建、改建、购置、置换、租赁等方式逐步配置"
theorem rule_7b8e5a0b6768_16 (f : Key → Fact) :
    evaluate check_7b8e5a0b6768_16 f = .opposed ↔ Opposed check_7b8e5a0b6768_16 f :=
  opposed_iff _ _
example : probes check_7b8e5a0b6768_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十三条（节选）　设置的医疗卫生机构符合条件的，应当按照有关规定纳入基本医疗保险定点管理范围。
条件义务
-/
def check_7b8e5a0b6768_43 : Clause := .duty "设置的医疗卫生机构符合条件的" "" "按照有关规定纳入基本医疗保险定点管理范围"
theorem rule_7b8e5a0b6768_43 (f : Key → Fact) :
    evaluate check_7b8e5a0b6768_43 f = .opposed ↔ Opposed check_7b8e5a0b6768_43 f :=
  opposed_iff _ _
example : probes check_7b8e5a0b6768_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第七条（节选）　没有国家、行业、地方标准的，应当制定企业标准作为组织生产的依据。
条件义务
-/
def check_5659c0141131_7 : Clause := .duty "没有国家、行业、地方标准的" "" "制定企业标准作为组织生产的依据"
theorem rule_5659c0141131_7 (f : Key → Fact) :
    evaluate check_5659c0141131_7 f = .opposed ↔ Opposed check_5659c0141131_7 f :=
  opposed_iff _ _
example : probes check_5659c0141131_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十三条（节选）　因维修质量不合格造成人身伤害或者财产损失的，农业机械维修单位和个人应当依法承担责任。
条件义务
-/
def check_5659c0141131_13 : Clause := .duty "因维修质量不合格造成人身伤害或者财产损失的" "农业机械维修单位和个人" "依法承担责任"
theorem rule_5659c0141131_13 (f : Key → Fact) :
    evaluate check_5659c0141131_13 f = .opposed ↔ Opposed check_5659c0141131_13 f :=
  opposed_iff _ _
example : probes check_5659c0141131_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十四条（节选）　无国家或者行业维修标准的，应当执行地方维修标准或者企业标准。
条件义务
-/
def check_5659c0141131_14 : Clause := .duty "无国家或者行业维修标准的" "" "执行地方维修标准或者企业标准"
theorem rule_5659c0141131_14 (f : Key → Fact) :
    evaluate check_5659c0141131_14 f = .opposed ↔ Opposed check_5659c0141131_14 f :=
  opposed_iff _ _
example : probes check_5659c0141131_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十条（节选）　公安机关交通管理部门对拖拉机驾驶人作出暂扣、吊销驾驶证处罚或者记分处理的，应当定期将处罚决定书和记分情况通报农业机械安全监理机构。
条件义务
-/
def check_5659c0141131_40 : Clause := .duty "公安机关交通管理部门对拖拉机驾驶人作出暂扣、吊销驾驶证处罚或者记分处理的" "" "定期将处罚决定书和记分情况通报农业机械安全监理机构"
theorem rule_5659c0141131_40 (f : Key → Fact) :
    evaluate check_5659c0141131_40 f = .opposed ↔ Opposed check_5659c0141131_40 f :=
  opposed_iff _ _
example : probes check_5659c0141131_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十三条（节选）　获取种质资源的，应当及时向种质资源管理单位反馈种质资源的利用情况。
条件义务
-/
def check_77ac511e913e_13 : Clause := .duty "获取种质资源的" "" "及时向种质资源管理单位反馈种质资源的利用情况"
theorem rule_77ac511e913e_13 (f : Key → Fact) :
    evaluate check_77ac511e913e_13 f = .opposed ↔ Opposed check_77ac511e913e_13 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十八条（节选）　种子生产经营许可证期满后拟继续从事种子生产经营的，企业应当在期满六个月前重新提出申请。
条件义务
-/
def check_77ac511e913e_28 : Clause := .duty "种子生产经营许可证期满后拟继续从事种子生产经营的" "企业" "在期满六个月前重新提出申请"
theorem rule_77ac511e913e_28 (f : Key → Fact) :
    evaluate check_77ac511e913e_28 f = .opposed ↔ Opposed check_77ac511e913e_28 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十六条（节选）　农民专业合作社以营利为目的从事种子生产经营活动的，应当依法取得种子生产经营许可证或者办理备案。
条件义务
-/
def check_77ac511e913e_36 : Clause := .duty "农民专业合作社以营利为目的从事种子生产经营活动的" "" "依法取得种子生产经营许可证或者办理备案"
theorem rule_77ac511e913e_36 (f : Key → Fact) :
    evaluate check_77ac511e913e_36 f = .opposed ↔ Opposed check_77ac511e913e_36 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第四十二条（节选）　承担种子质量检验的机构应当具备相应的检测条件、能力，并经省级以上人民政府有关主管部门考核合格。
并列义务
-/
def check_77ac511e913e_42 : Clause := .both "承担种子质量检验的机构" "具备相应的检测条件、能力" "经省级以上人民政府有关主管部门考核合格"
theorem rule_77ac511e913e_42 (f : Key → Fact) :
    evaluate check_77ac511e913e_42 f = .opposed ↔ Opposed check_77ac511e913e_42 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入运营。
条件禁止
-/
def check_14a4fb4679e8_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入运营"
theorem rule_14a4fb4679e8_11 (f : Key → Fact) :
    evaluate check_14a4fb4679e8_11 f = .opposed ↔ Opposed check_14a4fb4679e8_11 f :=
  opposed_iff _ _
example : probes check_14a4fb4679e8_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第十二条（节选）　因资产转移、报废、重建、拆除、搬迁、闲置等原因导致已建农村供水工程用途和产权发生变化的，应当依法及时办理相关手续。
条件义务
-/
def check_14a4fb4679e8_12 : Clause := .duty "因资产转移、报废、重建、拆除、搬迁、闲置等原因导致已建农村供水工程用途和产权发生变化的" "" "依法及时办理相关手续"
theorem rule_14a4fb4679e8_12 (f : Key → Fact) :
    evaluate check_14a4fb4679e8_12 f = .opposed ↔ Opposed check_14a4fb4679e8_12 f :=
  opposed_iff _ _
example : probes check_14a4fb4679e8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第七条（节选）　确需变更的，应当按照原程序批准和备案。
条件义务
-/
def check_2bc483dbde76_7 : Clause := .duty "确需变更的" "" "按照原程序批准和备案"
theorem rule_2bc483dbde76_7 (f : Key → Fact) :
    evaluate check_2bc483dbde76_7 f = .opposed ↔ Opposed check_2bc483dbde76_7 f :=
  opposed_iff _ _
example : probes check_2bc483dbde76_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十八条（节选）　确需中断交通的，应当遵守相关法律、法规规定。
条件义务
-/
def check_2bc483dbde76_18 : Clause := .duty "确需中断交通的" "" "遵守相关法律、法规规定"
theorem rule_2bc483dbde76_18 (f : Key → Fact) :
    evaluate check_2bc483dbde76_18 f = .opposed ↔ Opposed check_2bc483dbde76_18 f :=
  opposed_iff _ _
example : probes check_2bc483dbde76_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十九条（节选）　县级公路管理机构、乡（镇）人民政府应当按照规定的频次进行农村公路养护巡查，并制作巡查记录。
并列义务
-/
def check_2bc483dbde76_19 : Clause := .both "县级公路管理机构、乡（镇）人民政府" "按照规定的频次进行农村公路养护巡查" "制作巡查记录"
theorem rule_2bc483dbde76_19 (f : Key → Fact) :
    evaluate check_2bc483dbde76_19 f = .opposed ↔ Opposed check_2bc483dbde76_19 f :=
  opposed_iff _ _
example : probes check_2bc483dbde76_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十一条（节选）　需要更新采伐农村公路护路林的，应当依照有关法律法规规定办理。
条件义务
-/
def check_2bc483dbde76_21 : Clause := .duty "需要更新采伐农村公路护路林的" "" "依照有关法律法规规定办理"
theorem rule_2bc483dbde76_21 (f : Key → Fact) :
    evaluate check_2bc483dbde76_21 f = .opposed ↔ Opposed check_2bc483dbde76_21 f :=
  opposed_iff _ _
example : probes check_2bc483dbde76_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十三条（节选）　采取转包、出租、互换或者其他方式流转的，当事人应当在15日内报发包方备案。
条件义务
-/
def check_a225ee1f527c_13 : Clause := .duty "采取转包、出租、互换或者其他方式流转的" "当事人" "在15日内报发包方备案"
theorem rule_a225ee1f527c_13 (f : Key → Fact) :
    evaluate check_a225ee1f527c_13 f = .opposed ↔ Opposed check_a225ee1f527c_13 f :=
  opposed_iff _ _
example : probes check_a225ee1f527c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十条（节选）　通过招标、拍卖、公开协商等方式承包农村土地的，应当签订承包合同。
条件义务
-/
def check_a225ee1f527c_20 : Clause := .duty "通过招标、拍卖、公开协商等方式承包农村土地的" "" "签订承包合同"
theorem rule_a225ee1f527c_20 (f : Key → Fact) :
    evaluate check_a225ee1f527c_20 f = .opposed ↔ Opposed check_a225ee1f527c_20 f :=
  opposed_iff _ _
example : probes check_a225ee1f527c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十九条（节选）　任何组织和个人侵害承包方土地承包经营权的，应当承担民事责任。
条件义务
-/
def check_a225ee1f527c_39 : Clause := .duty "任何组织和个人侵害承包方土地承包经营权的" "" "承担民事责任"
theorem rule_a225ee1f527c_39 (f : Key → Fact) :
    evaluate check_a225ee1f527c_39 f = .opposed ↔ Opposed check_a225ee1f527c_39 f :=
  opposed_iff _ _
example : probes check_a225ee1f527c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十四条（节选）　被审计单位和个人应当配合审计工作，并提供必要的工作条件。
并列义务
-/
def check_533c0384460f_24 : Clause := .both "被审计单位和个人" "配合审计工作" "提供必要的工作条件"
theorem rule_533c0384460f_24 (f : Key → Fact) :
    evaluate check_533c0384460f_24 f = .opposed ↔ Opposed check_533c0384460f_24 f :=
  opposed_iff _ _
example : probes check_533c0384460f_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二十九条（节选）　企业和个人采用捐资、捐物等方式开展农村扶贫活动的，相关部门应当依法落实税收优惠政策。
条件义务
-/
def check_60469e0e59da_29 : Clause := .duty "企业和个人采用捐资、捐物等方式开展农村扶贫活动的" "相关部门" "依法落实税收优惠政策"
theorem rule_60469e0e59da_29 (f : Key → Fact) :
    evaluate check_60469e0e59da_29 f = .opposed ↔ Opposed check_60469e0e59da_29 f :=
  opposed_iff _ _
example : probes check_60469e0e59da_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十七条（节选）　造成经济损失的，应当给予赔偿。
条件义务
-/
def check_0499cfb75e65_37 : Clause := .duty "造成经济损失的" "" "给予赔偿"
theorem rule_0499cfb75e65_37 (f : Key → Fact) :
    evaluate check_0499cfb75e65_37 f = .opposed ↔ Opposed check_0499cfb75e65_37 f :=
  opposed_iff _ _
example : probes check_0499cfb75e65_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十八条（节选）　集体资产实行承包经营或者租赁经营的，应当依法签订承包合同或者租赁合同。
条件义务
-/
def check_4837add5bd72_18 : Clause := .duty "集体资产实行承包经营或者租赁经营的" "" "依法签订承包合同或者租赁合同"
theorem rule_4837add5bd72_18 (f : Key → Fact) :
    evaluate check_4837add5bd72_18 f = .opposed ↔ Opposed check_4837add5bd72_18 f :=
  opposed_iff _ _
example : probes check_4837add5bd72_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十九条（节选）　集体资产实行承包经营或者租赁经营的，应当合理确定折旧费和承包金或租金。
条件义务
-/
def check_4837add5bd72_19 : Clause := .duty "集体资产实行承包经营或者租赁经营的" "" "合理确定折旧费和承包金或租金"
theorem rule_4837add5bd72_19 (f : Key → Fact) :
    evaluate check_4837add5bd72_19 f = .opposed ↔ Opposed check_4837add5bd72_19 f :=
  opposed_iff _ _
example : probes check_4837add5bd72_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十条（节选）　集体资产产权变动、入股、联营、合资经营和非平均承包的，应当对利用的集体资产进行价值评估。
条件义务
-/
def check_4837add5bd72_20 : Clause := .duty "集体资产产权变动、入股、联营、合资经营和非平均承包的" "" "对利用的集体资产进行价值评估"
theorem rule_4837add5bd72_20 (f : Key → Fact) :
    evaluate check_4837add5bd72_20 f = .opposed ↔ Opposed check_4837add5bd72_20 f :=
  opposed_iff _ _
example : probes check_4837add5bd72_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十五条（节选）　用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的，应当自用工之日起第二个月向劳动者每月支付二倍的工资。
条件义务
-/
def check_3d8c3a79e706_45 : Clause := .duty "用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的" "" "自用工之日起第二个月向劳动者每月支付二倍的工资"
theorem rule_3d8c3a79e706_45 (f : Key → Fact) :
    evaluate check_3d8c3a79e706_45 f = .opposed ↔ Opposed check_3d8c3a79e706_45 f :=
  opposed_iff _ _
example : probes check_3d8c3a79e706_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十七条（节选）　博物馆未实行免费开放的，应当向未成年人、成年学生、教师、老年人、残疾人和军人等实行免费或者其他优惠。
条件义务
-/
def check_c585ace03d55_37 : Clause := .duty "博物馆未实行免费开放的" "" "向未成年人、成年学生、教师、老年人、残疾人和军人等实行免费或者其他优惠"
theorem rule_c585ace03d55_37 (f : Key → Fact) :
    evaluate check_c585ace03d55_37 f = .opposed ↔ Opposed check_c585ace03d55_37 f :=
  opposed_iff _ _
example : probes check_c585ace03d55_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十九条（节选）　转移危险废物的，应当按照国家有关规定如实填写、运行危险废物电子或者纸质转移联单。
条件义务
-/
def check_d09ea93f6dae_19 : Clause := .duty "转移危险废物的" "" "按照国家有关规定如实填写、运行危险废物电子或者纸质转移联单"
theorem rule_d09ea93f6dae_19 (f : Key → Fact) :
    evaluate check_d09ea93f6dae_19 f = .opposed ↔ Opposed check_d09ea93f6dae_19 f :=
  opposed_iff _ _
example : probes check_d09ea93f6dae_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十三条（节选）　危险废物经营单位在许可证有效期内不再从事经营活动的，应当依法办理注销手续。
条件义务
-/
def check_d09ea93f6dae_23 : Clause := .duty "危险废物经营单位在许可证有效期内不再从事经营活动的" "" "依法办理注销手续"
theorem rule_d09ea93f6dae_23 (f : Key → Fact) :
    evaluate check_d09ea93f6dae_23 f = .opposed ↔ Opposed check_d09ea93f6dae_23 f :=
  opposed_iff _ _
example : probes check_d09ea93f6dae_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十五条（节选）　危险废物经营单位终止经营活动的，应当将经营情况记录交所在地生态环境主管部门存档管理。
条件义务
-/
def check_d09ea93f6dae_25 : Clause := .duty "危险废物经营单位终止经营活动的" "" "将经营情况记录交所在地生态环境主管部门存档管理"
theorem rule_d09ea93f6dae_25 (f : Key → Fact) :
    evaluate check_d09ea93f6dae_25 f = .opposed ↔ Opposed check_d09ea93f6dae_25 f :=
  opposed_iff _ _
example : probes check_d09ea93f6dae_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十六条（节选）　对危险废物采用填埋方式处置的，应当设置对填埋场地下水监测取样的通道或者测孔。
条件义务
-/
def check_d09ea93f6dae_26 : Clause := .duty "对危险废物采用填埋方式处置的" "" "设置对填埋场地下水监测取样的通道或者测孔"
theorem rule_d09ea93f6dae_26 (f : Key → Fact) :
    evaluate check_d09ea93f6dae_26 f = .opposed ↔ Opposed check_d09ea93f6dae_26 f :=
  opposed_iff _ _
example : probes check_d09ea93f6dae_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十六条（节选）　所在地人民政府作为保护责任人的，应当明确专门人员负责保护工作。
条件义务
-/
def check_cb72b751a051_26 : Clause := .duty "所在地人民政府作为保护责任人的" "" "明确专门人员负责保护工作"
theorem rule_cb72b751a051_26 (f : Key → Fact) :
    evaluate check_cb72b751a051_26 f = .opposed ↔ Opposed check_cb72b751a051_26 f :=
  opposed_iff _ _
example : probes check_cb72b751a051_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十八条（节选）　历史建筑保护责任人发现有关隐患或者破坏行为的，应当及时报告城市、县人民政府保护主管部门。
条件义务
-/
def check_cb72b751a051_28 : Clause := .duty "历史建筑保护责任人发现有关隐患或者破坏行为的" "" "及时报告城市、县人民政府保护主管部门"
theorem rule_cb72b751a051_28 (f : Key → Fact) :
    evaluate check_cb72b751a051_28 f = .opposed ↔ Opposed check_cb72b751a051_28 f :=
  opposed_iff _ _
example : probes check_cb72b751a051_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十四条（节选）　确因工程技术原因无法避开的，所在地保护主管部门会同文物主管部门应当进行科学论证。
条件义务
-/
def check_cb72b751a051_34 : Clause := .duty "确因工程技术原因无法避开的" "所在地保护主管部门会同文物主管部门" "进行科学论证"
theorem rule_cb72b751a051_34 (f : Key → Fact) :
    evaluate check_cb72b751a051_34 f = .opposed ↔ Opposed check_cb72b751a051_34 f :=
  opposed_iff _ _
example : probes check_cb72b751a051_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_b609e7393bec_10 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_b609e7393bec_10 (f : Key → Fact) :
    evaluate check_b609e7393bec_10 f = .opposed ↔ Opposed check_b609e7393bec_10 f :=
  opposed_iff _ _
example : probes check_b609e7393bec_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十一条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_b609e7393bec_51 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_b609e7393bec_51 (f : Key → Fact) :
    evaluate check_b609e7393bec_51 f = .opposed ↔ Opposed check_b609e7393bec_51 f :=
  opposed_iff _ _
example : probes check_b609e7393bec_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第四条（节选）　未成年人、老年人、残疾人、重病患者以及孕期、哺乳期、中止妊娠六个月内的妇女遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_11c9488d5318_4 : Clause := .duty "未成年人、老年人、残疾人、重病患者以及孕期、哺乳期、中止妊娠六个月内的妇女遭受家庭暴力的" "" "给予特殊保护"
theorem rule_11c9488d5318_4 (f : Key → Fact) :
    evaluate check_11c9488d5318_4 f = .opposed ↔ Opposed check_11c9488d5318_4 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十八条（节选）　学校、幼儿园、医疗机构、居（村）民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案。
条件义务
-/
def check_11c9488d5318_18 : Clause := .duty "学校、幼儿园、医疗机构、居（村）民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的" "" "及时向公安机关报案"
theorem rule_11c9488d5318_18 (f : Key → Fact) :
    evaluate check_11c9488d5318_18 f = .opposed ↔ Opposed check_11c9488d5318_18 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十一条（节选）　同一加害人六个月内再次实施家庭暴力的，公安机关应当将告诫书抄送加害人单位。
条件义务
-/
def check_11c9488d5318_21 : Clause := .duty "同一加害人六个月内再次实施家庭暴力的" "公安机关" "将告诫书抄送加害人单位"
theorem rule_11c9488d5318_21 (f : Key → Fact) :
    evaluate check_11c9488d5318_21 f = .opposed ↔ Opposed check_11c9488d5318_21 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三十条（节选）　公安机关以及居（村）民委员会等有关组织应当监督被申请人遵守人身安全保护令，并将执行情况向作出人身安全保护令的人民法院反馈。
并列义务
-/
def check_11c9488d5318_30 : Clause := .both "公安机关以及居（村）民委员会等有关组织" "监督被申请人遵守人身安全保护令" "将执行情况向作出人身安全保护令的人民法院反馈"
theorem rule_11c9488d5318_30 (f : Key → Fact) :
    evaluate check_11c9488d5318_30 f = .opposed ↔ Opposed check_11c9488d5318_30 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三十二条（节选）　加害人违反人身安全保护令的，有关单位应当依法将加害人相关信息记入个人信用档案。
条件义务
-/
def check_11c9488d5318_32 : Clause := .duty "加害人违反人身安全保护令的" "有关单位" "依法将加害人相关信息记入个人信用档案"
theorem rule_11c9488d5318_32 (f : Key → Fact) :
    evaluate check_11c9488d5318_32 f = .opposed ↔ Opposed check_11c9488d5318_32 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第七条（节选）　举报的窃电行为被查证属实的，电力行政管理部门或者供电企业应当对举报者给予物质奖励。
条件义务
-/
def check_43d2f3050348_7 : Clause := .duty "举报的窃电行为被查证属实的" "电力行政管理部门或者供电企业" "对举报者给予物质奖励"
theorem rule_43d2f3050348_7 (f : Key → Fact) :
    evaluate check_43d2f3050348_7 f = .opposed ↔ Opposed check_43d2f3050348_7 f :=
  opposed_iff _ _
example : probes check_43d2f3050348_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_cb0b626188a9_40 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_cb0b626188a9_40 (f : Key → Fact) :
    evaluate check_cb0b626188a9_40 f = .opposed ↔ Opposed check_cb0b626188a9_40 f :=
  opposed_iff _ _
example : probes check_cb0b626188a9_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三十七条（节选）　征地补偿费用未按照规定足额支付到位的，不得强行占用被征收土地。
条件禁止
-/
def check_818527fe48c0_37 : Clause := .ban "征地补偿费用未按照规定足额支付到位的" "" "强行占用被征收土地"
theorem rule_818527fe48c0_37 (f : Key → Fact) :
    evaluate check_818527fe48c0_37 f = .opposed ↔ Opposed check_818527fe48c0_37 f :=
  opposed_iff _ _
example : probes check_818527fe48c0_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十一条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗土地有两个以上意向用地者的，应当依法采用招标、拍卖或者挂牌的方式出让。
条件义务
-/
def check_818527fe48c0_41 : Clause := .duty "工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗土地有两个以上意向用地者的" "" "依法采用招标、拍卖或者挂牌的方式出让"
theorem rule_818527fe48c0_41 (f : Key → Fact) :
    evaluate check_818527fe48c0_41 f = .opposed ↔ Opposed check_818527fe48c0_41 f :=
  opposed_iff _ _
example : probes check_818527fe48c0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十七条（节选）　涉及农用地转为建设用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_818527fe48c0_47 : Clause := .duty "涉及农用地转为建设用地的" "" "依法办理农用地转用审批手续"
theorem rule_818527fe48c0_47 (f : Key → Fact) :
    evaluate check_818527fe48c0_47 f = .opposed ↔ Opposed check_818527fe48c0_47 f :=
  opposed_iff _ _
example : probes check_818527fe48c0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十条（节选）　涉及占用农用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_818527fe48c0_50 : Clause := .duty "涉及占用农用地的" "" "依法办理农用地转用审批手续"
theorem rule_818527fe48c0_50 (f : Key → Fact) :
    evaluate check_818527fe48c0_50 f = .opposed ↔ Opposed check_818527fe48c0_50 f :=
  opposed_iff _ _
example : probes check_818527fe48c0_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十五条（节选）　被督察的人民政府应当认真组织整改，并及时报告整改情况。
并列义务
-/
def check_818527fe48c0_55 : Clause := .both "被督察的人民政府" "认真组织整改" "及时报告整改情况"
theorem rule_818527fe48c0_55 (f : Key → Fact) :
    evaluate check_818527fe48c0_55 f = .opposed ↔ Opposed check_818527fe48c0_55 f :=
  opposed_iff _ _
example : probes check_818527fe48c0_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_cd18224d19e5_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_cd18224d19e5_27 (f : Key → Fact) :
    evaluate check_cd18224d19e5_27 f = .opposed ↔ Opposed check_cd18224d19e5_27 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_cd18224d19e5_35 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_cd18224d19e5_35 (f : Key → Fact) :
    evaluate check_cd18224d19e5_35 f = .opposed ↔ Opposed check_cd18224d19e5_35 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十八条（节选）　审查发现同省人民政府的规章相抵触的，常务委员会应当作出处理决定。
条件义务
-/
def check_cd18224d19e5_48 : Clause := .duty "审查发现同省人民政府的规章相抵触的" "常务委员会" "作出处理决定"
theorem rule_cd18224d19e5_48 (f : Key → Fact) :
    evaluate check_cd18224d19e5_48 f = .opposed ↔ Opposed check_cd18224d19e5_48 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十条（节选）　设定直接关系人民群众切身利益事项的，应当通过座谈会、论证会、听证会等多种形式听取意见。
条件义务
-/
def check_cd18224d19e5_70 : Clause := .duty "设定直接关系人民群众切身利益事项的" "" "通过座谈会、论证会、听证会等多种形式听取意见"
theorem rule_cd18224d19e5_70 (f : Key → Fact) :
    evaluate check_cd18224d19e5_70 f = .opposed ↔ Opposed check_cd18224d19e5_70 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十五条（节选）　地方性法规明确规定有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当在法规施行之日起一年内作出规定。
条件义务
-/
def check_cd18224d19e5_75 : Clause := .duty "地方性法规明确规定有关国家机关对专门事项作出配套的具体规定的" "有关国家机关" "在法规施行之日起一年内作出规定"
theorem rule_cd18224d19e5_75 (f : Key → Fact) :
    evaluate check_cd18224d19e5_75 f = .opposed ↔ Opposed check_cd18224d19e5_75 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十七条（节选）　地方性法规实施满两年的，法规实施机关应当将法规实施情况书面报送有关的专门委员会、常务委员会工作机构。
条件义务
-/
def check_cd18224d19e5_77 : Clause := .duty "地方性法规实施满两年的" "法规实施机关" "将法规实施情况书面报送有关的专门委员会、常务委员会工作机构"
theorem rule_cd18224d19e5_77 (f : Key → Fact) :
    evaluate check_cd18224d19e5_77 f = .opposed ↔ Opposed check_cd18224d19e5_77 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3e23d8a78fae_17 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_3e23d8a78fae_17 (f : Key → Fact) :
    evaluate check_3e23d8a78fae_17 f = .opposed ↔ Opposed check_3e23d8a78fae_17 f :=
  opposed_iff _ _
example : probes check_3e23d8a78fae_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十四条（节选）　可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。
条件禁止
-/
def check_2d8205710ad5_24 : Clause := .ban "可行性研究报告未包含地质灾害危险性评估结果的" "" "批准其可行性研究报告"
theorem rule_2d8205710ad5_24 (f : Key → Fact) :
    evaluate check_2d8205710ad5_24 f = .opposed ↔ Opposed check_2d8205710ad5_24 f :=
  opposed_iff _ _
example : probes check_2d8205710ad5_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十三条（节选）　其他部门或者基层群众自治组织接到报告的，应当立即转报当地人民政府。
条件义务
-/
def check_2d8205710ad5_33 : Clause := .duty "其他部门或者基层群众自治组织接到报告的" "" "立即转报当地人民政府"
theorem rule_2d8205710ad5_33 (f : Key → Fact) :
    evaluate check_2d8205710ad5_33 f = .opposed ↔ Opposed check_2d8205710ad5_33 f :=
  opposed_iff _ _
example : probes check_2d8205710ad5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十条（节选）　县级以上人民政府城乡规划主管部门和镇、乡人民政府应当将具有保存和利用价值的文字、图纸、图表、声像等各种载体的规划历史档案与竣工资料定期存档，并保证存档资料的完整、准确。
并列义务
-/
def check_65f2c8c814b3_10 : Clause := .both "县级以上人民政府城乡规划主管部门和镇、乡人民政府" "将具有保存和利用价值的文字、图纸、图表、声像等各种载体的规划历史档案与竣工资料定期存档" "保证存档资料的完整、准确"
theorem rule_65f2c8c814b3_10 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_10 f = .opposed ↔ Opposed check_65f2c8c814b3_10 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十条（节选）　修改控制性详细规划涉及城市总体规划、镇总体规划的强制性内容的，应当先修改总体规划。
条件义务
-/
def check_65f2c8c814b3_60 : Clause := .duty "修改控制性详细规划涉及城市总体规划、镇总体规划的强制性内容的" "" "先修改总体规划"
theorem rule_65f2c8c814b3_60 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_60 f = .opposed ↔ Opposed check_65f2c8c814b3_60 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十一条（节选）　市、县、镇人民政府修改近期建设规划的，应当将修改后的近期建设规划报总体规划审批机关备案。
条件义务
-/
def check_65f2c8c814b3_61 : Clause := .duty "市、县、镇人民政府修改近期建设规划的" "" "将修改后的近期建设规划报总体规划审批机关备案"
theorem rule_65f2c8c814b3_61 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_61 f = .opposed ↔ Opposed check_65f2c8c814b3_61 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十八条（节选）　因撤销行政许可给当事人合法权益造成损失的，违法作出行政许可的机关应当依法给予赔偿。
条件义务
-/
def check_65f2c8c814b3_68 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "违法作出行政许可的机关" "依法给予赔偿"
theorem rule_65f2c8c814b3_68 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_68 f = .opposed ↔ Opposed check_65f2c8c814b3_68 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十三条（节选）　经审查不予批准的，应当书面向申请人说明理由。
条件义务
-/
def check_1e8b5130c80e_13 : Clause := .duty "经审查不予批准的" "" "书面向申请人说明理由"
theorem rule_1e8b5130c80e_13 (f : Key → Fact) :
    evaluate check_1e8b5130c80e_13 f = .opposed ↔ Opposed check_1e8b5130c80e_13 f :=
  opposed_iff _ _
example : probes check_1e8b5130c80e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十二条（节选）　热经营企业提前收取热费的，应当扣除相当于同期银行活期存款利息的钱款。
条件义务
-/
def check_1e8b5130c80e_22 : Clause := .duty "热经营企业提前收取热费的" "" "扣除相当于同期银行活期存款利息的钱款"
theorem rule_1e8b5130c80e_22 (f : Key → Fact) :
    evaluate check_1e8b5130c80e_22 f = .opposed ↔ Opposed check_1e8b5130c80e_22 f :=
  opposed_iff _ _
example : probes check_1e8b5130c80e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十二条（节选）　因工程建设等原因确需移动、拆除、占用的，建设单位应当按照市政公用设施有关规定办理手续并予以补建。
条件义务
-/
def check_4f7b9d5e80c3_12 : Clause := .duty "因工程建设等原因确需移动、拆除、占用的" "建设单位" "按照市政公用设施有关规定办理手续并予以补建"
theorem rule_4f7b9d5e80c3_12 (f : Key → Fact) :
    evaluate check_4f7b9d5e80c3_12 f = .opposed ↔ Opposed check_4f7b9d5e80c3_12 f :=
  opposed_iff _ _
example : probes check_4f7b9d5e80c3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十六条（节选）　利用运营车辆设置广告的，应当符合国家有关法律、法规规定和城市交通运输主管部门制定的服务规范。
条件义务
-/
def check_4f7b9d5e80c3_26 : Clause := .duty "利用运营车辆设置广告的" "" "符合国家有关法律、法规规定和城市交通运输主管部门制定的服务规范"
theorem rule_4f7b9d5e80c3_26 (f : Key → Fact) :
    evaluate check_4f7b9d5e80c3_26 f = .opposed ↔ Opposed check_4f7b9d5e80c3_26 f :=
  opposed_iff _ _
example : probes check_4f7b9d5e80c3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十二条（节选）　利用出租汽车设置广告的，应当符合国家有关法律、法规规定和城市交通运输主管部门制定的服务规范。
条件义务
-/
def check_4f7b9d5e80c3_42 : Clause := .duty "利用出租汽车设置广告的" "" "符合国家有关法律、法规规定和城市交通运输主管部门制定的服务规范"
theorem rule_4f7b9d5e80c3_42 (f : Key → Fact) :
    evaluate check_4f7b9d5e80c3_42 f = .opposed ↔ Opposed check_4f7b9d5e80c3_42 f :=
  opposed_iff _ _
example : probes check_4f7b9d5e80c3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七十三条（节选）　城市公共汽电车客运线路延伸到城市外的，应当按照道路运输有关规定取得许可。
条件义务
-/
def check_4f7b9d5e80c3_73 : Clause := .duty "城市公共汽电车客运线路延伸到城市外的" "" "按照道路运输有关规定取得许可"
theorem rule_4f7b9d5e80c3_73 (f : Key → Fact) :
    evaluate check_4f7b9d5e80c3_73 f = .opposed ↔ Opposed check_4f7b9d5e80c3_73 f :=
  opposed_iff _ _
example : probes check_4f7b9d5e80c3_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十八条（节选）　城市市容和环境卫生主管部门接到破坏城市市容和环境卫生行为举报的，应当及时调查处理。
条件义务
-/
def check_fc175734a1ee_58 : Clause := .duty "城市市容和环境卫生主管部门接到破坏城市市容和环境卫生行为举报的" "" "及时调查处理"
theorem rule_fc175734a1ee_58 (f : Key → Fact) :
    evaluate check_fc175734a1ee_58 f = .opposed ↔ Opposed check_fc175734a1ee_58 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第六十条（节选）　对举报城市市容和环境卫生行政执法人员违法行为的，接到举报的城市市容和环境卫生主管部门以及其他有关部门应当及时调查处理。
条件义务
-/
def check_fc175734a1ee_60 : Clause := .duty "对举报城市市容和环境卫生行政执法人员违法行为的" "接到举报的城市市容和环境卫生主管部门以及其他有关部门" "及时调查处理"
theorem rule_fc175734a1ee_60 (f : Key → Fact) :
    evaluate check_fc175734a1ee_60 f = .opposed ↔ Opposed check_fc175734a1ee_60 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第十七条（节选）　房屋权属证书遗失、损毁或因其他原因灭失的，房屋权利人应当向房产行政主管部门报失并申请补发。
条件义务
-/
def check_3c433f1e91c9_17 : Clause := .duty "房屋权属证书遗失、损毁或因其他原因灭失的" "房屋权利人" "向房产行政主管部门报失并申请补发"
theorem rule_3c433f1e91c9_17 (f : Key → Fact) :
    evaluate check_3c433f1e91c9_17 f = .opposed ↔ Opposed check_3c433f1e91c9_17 f :=
  opposed_iff _ _
example : probes check_3c433f1e91c9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十二条（节选）　生态环境、水行政主管部门发现城镇饮用水水源的水量、水质未达到国家规定标准的，应当及时向有关人民政府报告。
条件义务
-/
def check_38d11e89674b_32 : Clause := .duty "生态环境、水行政主管部门发现城镇饮用水水源的水量、水质未达到国家规定标准的" "" "及时向有关人民政府报告"
theorem rule_38d11e89674b_32 (f : Key → Fact) :
    evaluate check_38d11e89674b_32 f = .opposed ↔ Opposed check_38d11e89674b_32 f :=
  opposed_iff _ _
example : probes check_38d11e89674b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十五条（节选）　一方当事人明确拒绝调解的，不得强制调解。
条件禁止
-/
def check_7e9aa5386f95_25 : Clause := .ban "一方当事人明确拒绝调解的" "" "强制调解"
theorem rule_7e9aa5386f95_25 (f : Key → Fact) :
    evaluate check_7e9aa5386f95_25 f = .opposed ↔ Opposed check_7e9aa5386f95_25 f :=
  opposed_iff _ _
example : probes check_7e9aa5386f95_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十九条（节选）　当事人符合法律援助条件的，法律援助机构应当依法提供法律援助。
条件义务
-/
def check_7e9aa5386f95_49 : Clause := .duty "当事人符合法律援助条件的" "法律援助机构" "依法提供法律援助"
theorem rule_7e9aa5386f95_49 (f : Key → Fact) :
    evaluate check_7e9aa5386f95_49 f = .opposed ↔ Opposed check_7e9aa5386f95_49 f :=
  opposed_iff _ _
example : probes check_7e9aa5386f95_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十二条（节选）　已建成的燃煤供热锅炉不符合有关规定的，应当在城市人民政府规定的期限内改造或者拆除。
条件义务
-/
def check_0ca52f429a69_12 : Clause := .duty "已建成的燃煤供热锅炉不符合有关规定的" "" "在城市人民政府规定的期限内改造或者拆除"
theorem rule_0ca52f429a69_12 (f : Key → Fact) :
    evaluate check_0ca52f429a69_12 f = .opposed ↔ Opposed check_0ca52f429a69_12 f :=
  opposed_iff _ _
example : probes check_0ca52f429a69_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第六条（节选）　县级以上人民政府应当统筹学前教育事业的发展，并把学前教育纳入国民经济和社会发展规划。
并列义务
-/
def check_fa9cb7ce2361_6 : Clause := .both "县级以上人民政府" "统筹学前教育事业的发展" "把学前教育纳入国民经济和社会发展规划"
theorem rule_fa9cb7ce2361_6 (f : Key → Fact) :
    evaluate check_fa9cb7ce2361_6 f = .opposed ↔ Opposed check_fa9cb7ce2361_6 f :=
  opposed_iff _ _
example : probes check_fa9cb7ce2361_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十一条（节选）　已建成的城镇居民区没有配套学前教育机构的，所在地县级人民政府应当根据居民区规划和居住人口数量配套建设学前教育机构。
条件义务
-/
def check_fa9cb7ce2361_11 : Clause := .duty "已建成的城镇居民区没有配套学前教育机构的" "所在地县级人民政府" "根据居民区规划和居住人口数量配套建设学前教育机构"
theorem rule_fa9cb7ce2361_11 (f : Key → Fact) :
    evaluate check_fa9cb7ce2361_11 f = .opposed ↔ Opposed check_fa9cb7ce2361_11 f :=
  opposed_iff _ _
example : probes check_fa9cb7ce2361_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第二十四条（节选）　住房和城乡建设部门、规划部门应当会同教育主管部门在城乡规划中合理确定学前教育机构的布局，并按照国家有关规定监督学前教育机构的配套建设。
并列义务
-/
def check_fa9cb7ce2361_24 : Clause := .both "住房和城乡建设部门、规划部门" "会同教育主管部门在城乡规划中合理确定学前教育机构的布局" "按照国家有关规定监督学前教育机构的配套建设"
theorem rule_fa9cb7ce2361_24 (f : Key → Fact) :
    evaluate check_fa9cb7ce2361_24 f = .opposed ↔ Opposed check_fa9cb7ce2361_24 f :=
  opposed_iff _ _
example : probes check_fa9cb7ce2361_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十一条（节选）　宗教事务、公安、自然资源、住房和城乡建设、生态环境、文化和旅游、卫生健康、应急管理、财政、税务等有关部门到风景名胜区内的宗教活动场所依法执行公务的，风景名胜区管理组织应当给予配合。
条件义务
-/
def check_60fdad97aa85_21 : Clause := .duty "宗教事务、公安、自然资源、住房和城乡建设、生态环境、文化和旅游、卫生健康、应急管理、财政、税务等有关部门到风景名胜区内的宗教活动场所依法执行公务的" "风景名胜区管理组织" "给予配合"
theorem rule_60fdad97aa85_21 (f : Key → Fact) :
    evaluate check_60fdad97aa85_21 f = .opposed ↔ Opposed check_60fdad97aa85_21 f :=
  opposed_iff _ _
example : probes check_60fdad97aa85_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十五条（节选）　按照国家有关规定需要到所在地公安机关办理居住登记手续的，应当依法办理登记手续。
条件义务
-/
def check_60fdad97aa85_25 : Clause := .duty "按照国家有关规定需要到所在地公安机关办理居住登记手续的" "" "依法办理登记手续"
theorem rule_60fdad97aa85_25 (f : Key → Fact) :
    evaluate check_60fdad97aa85_25 f = .opposed ↔ Opposed check_60fdad97aa85_25 f :=
  opposed_iff _ _
example : probes check_60fdad97aa85_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十八条（节选）　宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的，有关部门应当依法查处。
条件义务
-/
def check_60fdad97aa85_38 : Clause := .duty "宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的" "有关部门" "依法查处"
theorem rule_60fdad97aa85_38 (f : Key → Fact) :
    evaluate check_60fdad97aa85_38 f = .opposed ↔ Opposed check_60fdad97aa85_38 f :=
  opposed_iff _ _
example : probes check_60fdad97aa85_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第七条（节选）　有条件集体讨论的，应当经集体讨论取得一致意见后联名提出。
条件义务
-/
def check_1ff4c66268bc_7 : Clause := .duty "有条件集体讨论的" "" "经集体讨论取得一致意见后联名提出"
theorem rule_1ff4c66268bc_7 (f : Key → Fact) :
    evaluate check_1ff4c66268bc_7 f = .opposed ↔ Opposed check_1ff4c66268bc_7 f :=
  opposed_iff _ _
example : probes check_1ff4c66268bc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十二条（节选）　自本办法公布实施之日起５年内未取得有关中等以上专业学历的，不得继续从事农业技术推广工作。
条件禁止
-/
def check_d713a09afa9a_12 : Clause := .ban "自本办法公布实施之日起５年内未取得有关中等以上专业学历的" "" "继续从事农业技术推广工作"
theorem rule_d713a09afa9a_12 (f : Key → Fact) :
    evaluate check_d713a09afa9a_12 f = .opposed ↔ Opposed check_d713a09afa9a_12 f :=
  opposed_iff _ _
example : probes check_d713a09afa9a_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第九条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_78b7ebe0ec96_9 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_78b7ebe0ec96_9 (f : Key → Fact) :
    evaluate check_78b7ebe0ec96_9 f = .opposed ↔ Opposed check_78b7ebe0ec96_9 f :=
  opposed_iff _ _
example : probes check_78b7ebe0ec96_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十五条（节选）　国民经济和社会发展计划在执行过程中需要作出部分调整的，人民政府应当及时将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_8c311be551e7_25 : Clause := .duty "国民经济和社会发展计划在执行过程中需要作出部分调整的" "人民政府" "及时将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_8c311be551e7_25 (f : Key → Fact) :
    evaluate check_8c311be551e7_25 f = .opposed ↔ Opposed check_8c311be551e7_25 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十六条（节选）　预算在执行过程中需要作出部分调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_8c311be551e7_26 : Clause := .duty "预算在执行过程中需要作出部分调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_8c311be551e7_26 (f : Key → Fact) :
    evaluate check_8c311be551e7_26 f = .opposed ↔ Opposed check_8c311be551e7_26 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十二条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_8c311be551e7_62 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_8c311be551e7_62 (f : Key → Fact) :
    evaluate check_8c311be551e7_62 f = .opposed ↔ Opposed check_8c311be551e7_62 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十三条（节选）　调查委员会成员对调查结论有不同意见的，应当在调查报告中写明。
条件义务
-/
def check_8c311be551e7_63 : Clause := .duty "调查委员会成员对调查结论有不同意见的" "" "在调查报告中写明"
theorem rule_8c311be551e7_63 (f : Key → Fact) :
    evaluate check_8c311be551e7_63 f = .opposed ↔ Opposed check_8c311be551e7_63 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十九条（节选）　财政、工商行政管理、税务、城建、卫生、金融等部门应当给予扶持，并按有关规定给予优惠照顾。
并列义务
-/
def check_7c539404dc9a_29 : Clause := .both "财政、工商行政管理、税务、城建、卫生、金融等部门" "给予扶持" "按有关规定给予优惠照顾"
theorem rule_7c539404dc9a_29 (f : Key → Fact) :
    evaluate check_7c539404dc9a_29 f = .opposed ↔ Opposed check_7c539404dc9a_29 f :=
  opposed_iff _ _
example : probes check_7c539404dc9a_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十二条（节选）　工会意见未被采纳的，应当说明理由。
条件义务
-/
def check_bef7a32f49c4_22 : Clause := .duty "工会意见未被采纳的" "" "说明理由"
theorem rule_bef7a32f49c4_22 (f : Key → Fact) :
    evaluate check_bef7a32f49c4_22 f = .opposed ↔ Opposed check_bef7a32f49c4_22 f :=
  opposed_iff _ _
example : probes check_bef7a32f49c4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二十一条（节选）　村民委员会应当保证所公布事项的真实性，并接受村民的查询。
并列义务
-/
def check_0b03233960e6_21 : Clause := .both "村民委员会" "保证所公布事项的真实性" "接受村民的查询"
theorem rule_0b03233960e6_21 (f : Key → Fact) :
    evaluate check_0b03233960e6_21 f = .opposed ↔ Opposed check_0b03233960e6_21 f :=
  opposed_iff _ _
example : probes check_0b03233960e6_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十五条（节选）　上述单位为临时机构的，应当在临时机构停止运行前向相关主管部门或者综合档案馆移交档案。
条件义务
-/
def check_beb67fa0e75a_15 : Clause := .duty "上述单位为临时机构的" "" "在临时机构停止运行前向相关主管部门或者综合档案馆移交档案"
theorem rule_beb67fa0e75a_15 (f : Key → Fact) :
    evaluate check_beb67fa0e75a_15 f = .opposed ↔ Opposed check_beb67fa0e75a_15 f :=
  opposed_iff _ _
example : probes check_beb67fa0e75a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十四条（节选）　发生档案损毁、信息泄露等情形的，应当及时向同级档案主管部门报告。
条件义务
-/
def check_beb67fa0e75a_24 : Clause := .duty "发生档案损毁、信息泄露等情形的" "" "及时向同级档案主管部门报告"
theorem rule_beb67fa0e75a_24 (f : Key → Fact) :
    evaluate check_beb67fa0e75a_24 f = .opposed ↔ Opposed check_beb67fa0e75a_24 f :=
  opposed_iff _ _
example : probes check_beb67fa0e75a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十九条（节选）　利用河道、水库从事养殖、旅游、餐饮、娱乐等活动的，必须符合水功能区划对水质管理的有关规定。
条件义务
-/
def check_417957edae3a_19 : Clause := .duty "利用河道、水库从事养殖、旅游、餐饮、娱乐等活动的" "" "符合水功能区划对水质管理的有关规定"
theorem rule_417957edae3a_19 (f : Key → Fact) :
    evaluate check_417957edae3a_19 f = .opposed ↔ Opposed check_417957edae3a_19 f :=
  opposed_iff _ _
example : probes check_417957edae3a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十八条（节选）　改变车身颜色、更换发动机、更换车身或者车架的，机动车所有人应当按照规定时限办理变更登记。
条件义务
-/
def check_cf489207f45e_18 : Clause := .duty "改变车身颜色、更换发动机、更换车身或者车架的" "机动车所有人" "按照规定时限办理变更登记"
theorem rule_cf489207f45e_18 (f : Key → Fact) :
    evaluate check_cf489207f45e_18 f = .opposed ↔ Opposed check_cf489207f45e_18 f :=
  opposed_iff _ _
example : probes check_cf489207f45e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十七条（节选）　机动车喷涂、粘贴标识或者车身广告的，不得影响安全驾驶。
条件禁止
-/
def check_cf489207f45e_27 : Clause := .ban "机动车喷涂、粘贴标识或者车身广告的" "" "影响安全驾驶"
theorem rule_cf489207f45e_27 (f : Key → Fact) :
    evaluate check_cf489207f45e_27 f = .opposed ↔ Opposed check_cf489207f45e_27 f :=
  opposed_iff _ _
example : probes check_cf489207f45e_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十五条（节选）　公安机关交通管理部门、交通运输主管部门、住房和城乡建设主管部门收到有关整改意见或者建议的，应当及时作出处理并予以反馈。
条件义务
-/
def check_cf489207f45e_35 : Clause := .duty "公安机关交通管理部门、交通运输主管部门、住房和城乡建设主管部门收到有关整改意见或者建议的" "" "及时作出处理并予以反馈"
theorem rule_cf489207f45e_35 (f : Key → Fact) :
    evaluate check_cf489207f45e_35 f = .opposed ↔ Opposed check_cf489207f45e_35 f :=
  opposed_iff _ _
example : probes check_cf489207f45e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十四条（节选）　因道路施工需要中断交通的，公安机关交通管理部门以及其他有关主管部门应当及时调整交通信号。
条件义务
-/
def check_cf489207f45e_44 : Clause := .duty "因道路施工需要中断交通的" "公安机关交通管理部门以及其他有关主管部门" "及时调整交通信号"
theorem rule_cf489207f45e_44 (f : Key → Fact) :
    evaluate check_cf489207f45e_44 f = .opposed ↔ Opposed check_cf489207f45e_44 f :=
  opposed_iff _ _
example : probes check_cf489207f45e_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十二条（节选）　集会、游行、示威的负责人必须负责维护集会、游行、示威的秩序，并严格防止其他人加入。
并列义务
-/
def check_2a25dc7ad2b1_22 : Clause := .both "集会、游行、示威的负责人" "负责维护集会、游行、示威的秩序" "严格防止其他人加入"
theorem rule_2a25dc7ad2b1_22 (f : Key → Fact) :
    evaluate check_2a25dc7ad2b1_22 f = .opposed ↔ Opposed check_2a25dc7ad2b1_22 f :=
  opposed_iff _ _
example : probes check_2a25dc7ad2b1_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第十八条（节选）　用人单位对见习人员给予补贴的，政府应当给予单位适当补助。
条件义务
-/
def check_e90f7417c287_18 : Clause := .duty "用人单位对见习人员给予补贴的" "政府" "给予单位适当补助"
theorem rule_e90f7417c287_18 (f : Key → Fact) :
    evaluate check_e90f7417c287_18 f = .opposed ↔ Opposed check_e90f7417c287_18 f :=
  opposed_iff _ _
example : probes check_e90f7417c287_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十八条（节选）　对举报和投诉属实的，应当依法处理。
条件义务
-/
def check_e90f7417c287_38 : Clause := .duty "对举报和投诉属实的" "" "依法处理"
theorem rule_e90f7417c287_38 (f : Key → Fact) :
    evaluate check_e90f7417c287_38 f = .opposed ↔ Opposed check_e90f7417c287_38 f :=
  opposed_iff _ _
example : probes check_e90f7417c287_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十二条（节选）　按照国家规定出让、出售广播电视设施的，不得影响广播电视信号顺利、优质地播放和接收。
条件禁止
-/
def check_68763c07e918_12 : Clause := .ban "按照国家规定出让、出售广播电视设施的" "" "影响广播电视信号顺利、优质地播放和接收"
theorem rule_68763c07e918_12 (f : Key → Fact) :
    evaluate check_68763c07e918_12 f = .opposed ↔ Opposed check_68763c07e918_12 f :=
  opposed_iff _ _
example : probes check_68763c07e918_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第二十七条（节选）　损坏广播电视设施无法恢复原状的，当事人应当依法承担赔偿责任。
条件义务
-/
def check_68763c07e918_27 : Clause := .duty "损坏广播电视设施无法恢复原状的" "当事人" "依法承担赔偿责任"
theorem rule_68763c07e918_27 (f : Key → Fact) :
    evaluate check_68763c07e918_27 f = .opposed ↔ Opposed check_68763c07e918_27 f :=
  opposed_iff _ _
example : probes check_68763c07e918_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十条（节选）　确需变更的，应当经建设单位同意。
条件义务
-/
def check_251b2e9bf458_20 : Clause := .duty "确需变更的" "" "经建设单位同意"
theorem rule_251b2e9bf458_20 (f : Key → Fact) :
    evaluate check_251b2e9bf458_20 f = .opposed ↔ Opposed check_251b2e9bf458_20 f :=
  opposed_iff _ _
example : probes check_251b2e9bf458_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十七条（节选）　施工单位拒不整改或者不停止施工的，监理单位应当及时向住房和城乡建设主管部门报告。
条件义务
-/
def check_251b2e9bf458_27 : Clause := .duty "施工单位拒不整改或者不停止施工的" "监理单位" "及时向住房和城乡建设主管部门报告"
theorem rule_251b2e9bf458_27 (f : Key → Fact) :
    evaluate check_251b2e9bf458_27 f = .opposed ↔ Opposed check_251b2e9bf458_27 f :=
  opposed_iff _ _
example : probes check_251b2e9bf458_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十八条（节选）　承接工程总承包、勘察、设计、施工项目的，应当签订书面的建设工程合同。
条件义务
-/
def check_251b2e9bf458_28 : Clause := .duty "承接工程总承包、勘察、设计、施工项目的" "" "签订书面的建设工程合同"
theorem rule_251b2e9bf458_28 (f : Key → Fact) :
    evaluate check_251b2e9bf458_28 f = .opposed ↔ Opposed check_251b2e9bf458_28 f :=
  opposed_iff _ _
example : probes check_251b2e9bf458_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十四条（节选）　确需修改施工图的，应当由原建设工程勘察设计单位修改。
条件义务
-/
def check_35b941641280_24 : Clause := .duty "确需修改施工图的" "" "由原建设工程勘察设计单位修改"
theorem rule_35b941641280_24 (f : Key → Fact) :
    evaluate check_35b941641280_24 f = .opposed ↔ Opposed check_35b941641280_24 f :=
  opposed_iff _ _
example : probes check_35b941641280_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十六条（节选）　属于超限高层建筑工程的，设计单位应当书面告知建设单位向省人民政府住房和城乡建设主管部门申请进行超限高层建筑工程抗震设防审批。
条件义务
-/
def check_35b941641280_26 : Clause := .duty "属于超限高层建筑工程的" "设计单位" "书面告知建设单位向省人民政府住房和城乡建设主管部门申请进行超限高层建筑工程抗震设防审批"
theorem rule_35b941641280_26 (f : Key → Fact) :
    evaluate check_35b941641280_26 f = .opposed ↔ Opposed check_35b941641280_26 f :=
  opposed_iff _ _
example : probes check_35b941641280_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三十条（节选）　受托人应当自变更之日起七日内按照有关规定向原备案的民政部门申请备案，并提交发生变更的相关书面材料。
并列义务
-/
def check_5fa4f7e55716_30 : Clause := .both "受托人" "自变更之日起七日内按照有关规定向原备案的民政部门申请备案" "提交发生变更的相关书面材料"
theorem rule_5fa4f7e55716_30 (f : Key → Fact) :
    evaluate check_5fa4f7e55716_30 f = .opposed ↔ Opposed check_5fa4f7e55716_30 f :=
  opposed_iff _ _
example : probes check_5fa4f7e55716_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十一条（节选）　接到举报、投诉的部门应当依法调查处理，并为举报人、投诉人保密。
并列义务
-/
def check_aa89eb196cb2_11 : Clause := .both "接到举报、投诉的部门" "依法调查处理" "为举报人、投诉人保密"
theorem rule_aa89eb196cb2_11 (f : Key → Fact) :
    evaluate check_aa89eb196cb2_11 f = .opposed ↔ Opposed check_aa89eb196cb2_11 f :=
  opposed_iff _ _
example : probes check_aa89eb196cb2_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十六条（节选）　对作出贡献的，应当予以表彰、奖励和补偿。
条件义务
-/
def check_510bd08061f5_26 : Clause := .duty "对作出贡献的" "" "予以表彰、奖励和补偿"
theorem rule_510bd08061f5_26 (f : Key → Fact) :
    evaluate check_510bd08061f5_26 f = .opposed ↔ Opposed check_510bd08061f5_26 f :=
  opposed_iff _ _
example : probes check_510bd08061f5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第十一条（节选）　确需修改的，应当按原审批程序报批。
条件义务
-/
def check_919056f00d1e_11 : Clause := .duty "确需修改的" "" "按原审批程序报批"
theorem rule_919056f00d1e_11 (f : Key → Fact) :
    evaluate check_919056f00d1e_11 f = .opposed ↔ Opposed check_919056f00d1e_11 f :=
  opposed_iff _ _
example : probes check_919056f00d1e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十四条（节选）　对周边生产、生活可能产生重大影响的，应当举行听证会。
条件义务
-/
def check_919056f00d1e_34 : Clause := .duty "对周边生产、生活可能产生重大影响的" "" "举行听证会"
theorem rule_919056f00d1e_34 (f : Key → Fact) :
    evaluate check_919056f00d1e_34 f = .opposed ↔ Opposed check_919056f00d1e_34 f :=
  opposed_iff _ _
example : probes check_919056f00d1e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十三条（节选）　未取得服务质量标准等级的，不得使用服务质量等级标志和称谓进行广告宣传或者经营活动。
条件禁止
-/
def check_919056f00d1e_43 : Clause := .ban "未取得服务质量标准等级的" "" "使用服务质量等级标志和称谓进行广告宣传或者经营活动"
theorem rule_919056f00d1e_43 (f : Key → Fact) :
    evaluate check_919056f00d1e_43 f = .opposed ↔ Opposed check_919056f00d1e_43 f :=
  opposed_iff _ _
example : probes check_919056f00d1e_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十四条（节选）　旅游经营者通过网络经营旅游业务的，应当为旅游者提供真实、可靠的旅游服务信息。
条件义务
-/
def check_919056f00d1e_44 : Clause := .duty "旅游经营者通过网络经营旅游业务的" "" "为旅游者提供真实、可靠的旅游服务信息"
theorem rule_919056f00d1e_44 (f : Key → Fact) :
    evaluate check_919056f00d1e_44 f = .opposed ↔ Opposed check_919056f00d1e_44 f :=
  opposed_iff _ _
example : probes check_919056f00d1e_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十三条（节选）　因征用频率给使用者造成财产损失的，应当依法给予补偿。
条件义务
-/
def check_f7d5f7ad694b_13 : Clause := .duty "因征用频率给使用者造成财产损失的" "" "依法给予补偿"
theorem rule_f7d5f7ad694b_13 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_13 f = .opposed ↔ Opposed check_f7d5f7ad694b_13 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十九条（节选）　无线电台执照有效期届满后需要继续使用无线电台（站）的，应当在有效期届满三十个工作日前向作出许可决定的无线电管理机构申请更换无线电台执照。
条件义务
-/
def check_f7d5f7ad694b_19 : Clause := .duty "无线电台执照有效期届满后需要继续使用无线电台（站）的" "" "在有效期届满三十个工作日前向作出许可决定的无线电管理机构申请更换无线电台执照"
theorem rule_f7d5f7ad694b_19 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_19 f = .opposed ↔ Opposed check_f7d5f7ad694b_19 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十条（节选）　无线电台（站）变更站址、工作频率、发射功率等核定项目的，应当向原核发无线电台执照的机构申请办理变更手续。
条件义务
-/
def check_f7d5f7ad694b_20 : Clause := .duty "无线电台（站）变更站址、工作频率、发射功率等核定项目的" "" "向原核发无线电台执照的机构申请办理变更手续"
theorem rule_f7d5f7ad694b_20 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_20 f = .opposed ↔ Opposed check_f7d5f7ad694b_20 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十五条（节选）　需要进行实效发射试验的，应当依法申请办理临时设置、使用无线电台（站）手续。
条件义务
-/
def check_f7d5f7ad694b_25 : Clause := .duty "需要进行实效发射试验的" "" "依法申请办理临时设置、使用无线电台（站）手续"
theorem rule_f7d5f7ad694b_25 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_25 f = .opposed ↔ Opposed check_f7d5f7ad694b_25 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十六条（节选）　无线电管理机构应当及时调查处理，并将处理结果告知投诉人。
并列义务
-/
def check_f7d5f7ad694b_36 : Clause := .both "无线电管理机构" "及时调查处理" "将处理结果告知投诉人"
theorem rule_f7d5f7ad694b_36 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_36 f = .opposed ↔ Opposed check_f7d5f7ad694b_36 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
