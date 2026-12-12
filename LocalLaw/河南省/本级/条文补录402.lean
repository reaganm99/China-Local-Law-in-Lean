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

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第三十条（节选）　配备的管理人员应当与中标通知书、直接发包确认书载明的人员一致，并确保派驻的主要管理人员按照国家有关规定和合同约定到岗履职。
并列义务
-/
def check_7e283fb819b8_30 : Clause := .both "配备的管理人员" "与中标通知书、直接发包确认书载明的人员一致" "确保派驻的主要管理人员按照国家有关规定和合同约定到岗履职"
theorem rule_7e283fb819b8_30 (f : Key → Fact) :
    evaluate check_7e283fb819b8_30 f = .opposed ↔ Opposed check_7e283fb819b8_30 f :=
  opposed_iff _ _
example : probes check_7e283fb819b8_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十三条（节选）　未经审核或者经审核达不到合格标准的，不得交付使用。
条件禁止
-/
def check_904001405ac8_13 : Clause := .ban "未经审核或者经审核达不到合格标准的" "" "交付使用"
theorem rule_904001405ac8_13 (f : Key → Fact) :
    evaluate check_904001405ac8_13 f = .opposed ↔ Opposed check_904001405ac8_13 f :=
  opposed_iff _ _
example : probes check_904001405ac8_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十五条（节选）　对兵员身体条件有特别要求的，应当进行全面复查。
条件义务
-/
def check_84b20201eed3_25 : Clause := .duty "对兵员身体条件有特别要求的" "" "进行全面复查"
theorem rule_84b20201eed3_25 (f : Key → Fact) :
    evaluate check_84b20201eed3_25 f = .opposed ↔ Opposed check_84b20201eed3_25 f :=
  opposed_iff _ _
example : probes check_84b20201eed3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十五条（节选）　志愿服务组织应当对有关信息进行核实，并及时予以答复。
并列义务
-/
def check_e57ef731a3a7_25 : Clause := .both "志愿服务组织" "对有关信息进行核实" "及时予以答复"
theorem rule_e57ef731a3a7_25 (f : Key → Fact) :
    evaluate check_e57ef731a3a7_25 f = .opposed ↔ Opposed check_e57ef731a3a7_25 f :=
  opposed_iff _ _
example : probes check_e57ef731a3a7_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十七条（节选）　扶贫项目符合政府采购和招标要求的，应当依法实行政府采购和招标。
条件义务
-/
def check_67d22869f36d_47 : Clause := .duty "扶贫项目符合政府采购和招标要求的" "" "依法实行政府采购和招标"
theorem rule_67d22869f36d_47 (f : Key → Fact) :
    evaluate check_67d22869f36d_47 f = .opposed ↔ Opposed check_67d22869f36d_47 f :=
  opposed_iff _ _
example : probes check_67d22869f36d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十一条（节选）　有关单位应当及时调查核实举报事项，并依法予以处理。
并列义务
-/
def check_67d22869f36d_61 : Clause := .both "有关单位" "及时调查核实举报事项" "依法予以处理"
theorem rule_67d22869f36d_61 (f : Key → Fact) :
    evaluate check_67d22869f36d_61 f = .opposed ↔ Opposed check_67d22869f36d_61 f :=
  opposed_iff _ _
example : probes check_67d22869f36d_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第九条（节选）　政府投资建设项目和年度投资计划调整的，发展改革部门、政府投资建设项目主管部门应当及时将调整情况告知同级审计机关。
条件义务
-/
def check_53c7c4463d2e_9 : Clause := .duty "政府投资建设项目和年度投资计划调整的" "发展改革部门、政府投资建设项目主管部门" "及时将调整情况告知同级审计机关"
theorem rule_53c7c4463d2e_9 (f : Key → Fact) :
    evaluate check_53c7c4463d2e_9 f = .opposed ↔ Opposed check_53c7c4463d2e_9 f :=
  opposed_iff _ _
example : probes check_53c7c4463d2e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十条（节选）　政府投资建设项目年度审计计划及其根据实际情况作出调整的，应当报本级人大常委会备案。
条件义务
-/
def check_53c7c4463d2e_10 : Clause := .duty "政府投资建设项目年度审计计划及其根据实际情况作出调整的" "" "报本级人大常委会备案"
theorem rule_53c7c4463d2e_10 (f : Key → Fact) :
    evaluate check_53c7c4463d2e_10 f = .opposed ↔ Opposed check_53c7c4463d2e_10 f :=
  opposed_iff _ _
example : probes check_53c7c4463d2e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十九条（节选）　社会中介机构在审计过程中发现被审计单位有违法问题的，应当及时、如实向审计机关和有关部门报告。
条件义务
-/
def check_53c7c4463d2e_29 : Clause := .duty "社会中介机构在审计过程中发现被审计单位有违法问题的" "" "及时、如实向审计机关和有关部门报告"
theorem rule_53c7c4463d2e_29 (f : Key → Fact) :
    evaluate check_53c7c4463d2e_29 f = .opposed ↔ Opposed check_53c7c4463d2e_29 f :=
  opposed_iff _ _
example : probes check_53c7c4463d2e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第三十七条（节选）　县级以上人民政府应当督促检查审计中发现问题的整改工作，并向本级人大常委会报告政府投资建设项目审计和发现问题的整改情况。
并列义务
-/
def check_53c7c4463d2e_37 : Clause := .both "县级以上人民政府" "督促检查审计中发现问题的整改工作" "向本级人大常委会报告政府投资建设项目审计和发现问题的整改情况"
theorem rule_53c7c4463d2e_37 (f : Key → Fact) :
    evaluate check_53c7c4463d2e_37 f = .opposed ↔ Opposed check_53c7c4463d2e_37 f :=
  opposed_iff _ _
example : probes check_53c7c4463d2e_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十条（节选）　未经等级认定的，不得使用等级标志和称谓。
条件禁止
-/
def check_3a12a0ee0679_70 : Clause := .ban "未经等级认定的" "" "使用等级标志和称谓"
theorem rule_3a12a0ee0679_70 (f : Key → Fact) :
    evaluate check_3a12a0ee0679_70 f = .opposed ↔ Opposed check_3a12a0ee0679_70 f :=
  opposed_iff _ _
example : probes check_3a12a0ee0679_70 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十五条（节选）　经营索道、缆车、攀岩、蹦极、漂流、游船（艇）、过山车和低空旅游等高风险旅游项目的，应当按照国家规定办理审批手续。
条件义务
-/
def check_3a12a0ee0679_75 : Clause := .duty "经营索道、缆车、攀岩、蹦极、漂流、游船（艇）、过山车和低空旅游等高风险旅游项目的" "" "按照国家规定办理审批手续"
theorem rule_3a12a0ee0679_75 (f : Key → Fact) :
    evaluate check_3a12a0ee0679_75 f = .opposed ↔ Opposed check_3a12a0ee0679_75 f :=
  opposed_iff _ _
example : probes check_3a12a0ee0679_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第九十条（节选）　旅游区域内发生自然灾害、疾病流行或者其他有可能危及旅游者人身财产安全的，县级以上人民政府应当及时准确发布旅游安全警示信息。
条件义务
-/
def check_3a12a0ee0679_90 : Clause := .duty "旅游区域内发生自然灾害、疾病流行或者其他有可能危及旅游者人身财产安全的" "县级以上人民政府" "及时准确发布旅游安全警示信息"
theorem rule_3a12a0ee0679_90 (f : Key → Fact) :
    evaluate check_3a12a0ee0679_90 f = .opposed ↔ Opposed check_3a12a0ee0679_90 f :=
  opposed_iff _ _
example : probes check_3a12a0ee0679_90 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十条（节选）　救援过程中发现未成年人存在监护缺失情形的，应当及时向未成年人发现地的公安机关和民政部门通报。
条件义务
-/
def check_fdb00678f43a_60 : Clause := .duty "救援过程中发现未成年人存在监护缺失情形的" "" "及时向未成年人发现地的公安机关和民政部门通报"
theorem rule_fdb00678f43a_60 (f : Key → Fact) :
    evaluate check_fdb00678f43a_60 f = .opposed ↔ Opposed check_fdb00678f43a_60 f :=
  opposed_iff _ _
example : probes check_fdb00678f43a_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十一条（节选）　被委托人应当依法履行监护职责，并将未成年人的有关情况及时告知委托人和所在学校、幼儿园。
并列义务
-/
def check_fdb00678f43a_61 : Clause := .both "被委托人" "依法履行监护职责" "将未成年人的有关情况及时告知委托人和所在学校、幼儿园"
theorem rule_fdb00678f43a_61 (f : Key → Fact) :
    evaluate check_fdb00678f43a_61 f = .opposed ↔ Opposed check_fdb00678f43a_61 f :=
  opposed_iff _ _
example : probes check_fdb00678f43a_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十七条（节选）　森林经营单位在所经营的林地内修筑为林业生产服务的道路或者其他设施的，应当报县级以上人民政府林业主管部门批准。
条件义务
-/
def check_d27e3fa95473_17 : Clause := .duty "森林经营单位在所经营的林地内修筑为林业生产服务的道路或者其他设施的" "" "报县级以上人民政府林业主管部门批准"
theorem rule_d27e3fa95473_17 (f : Key → Fact) :
    evaluate check_d27e3fa95473_17 f = .opposed ↔ Opposed check_d27e3fa95473_17 f :=
  opposed_iff _ _
example : probes check_d27e3fa95473_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十条（节选）　已经开垦种植的，应当退耕还林。
条件义务
-/
def check_d27e3fa95473_20 : Clause := .duty "已经开垦种植的" "" "退耕还林"
theorem rule_d27e3fa95473_20 (f : Key → Fact) :
    evaluate check_d27e3fa95473_20 f = .opposed ↔ Opposed check_d27e3fa95473_20 f :=
  opposed_iff _ _
example : probes check_d27e3fa95473_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十六条（节选）　企业公开的功能指标和性能指标项目少于或者低于推荐性标准的，应当在自我声明公开时进行明示。
条件义务
-/
def check_e1751eec006a_26 : Clause := .duty "企业公开的功能指标和性能指标项目少于或者低于推荐性标准的" "" "在自我声明公开时进行明示"
theorem rule_e1751eec006a_26 (f : Key → Fact) :
    evaluate check_e1751eec006a_26 f = .opposed ↔ Opposed check_e1751eec006a_26 f :=
  opposed_iff _ _
example : probes check_e1751eec006a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十七条（节选）　企业通过电子商务平台销售商品或者提供服务的，应当在商品或者服务信息页面明示执行的标准编号。
条件义务
-/
def check_e1751eec006a_27 : Clause := .duty "企业通过电子商务平台销售商品或者提供服务的" "" "在商品或者服务信息页面明示执行的标准编号"
theorem rule_e1751eec006a_27 (f : Key → Fact) :
    evaluate check_e1751eec006a_27 f = .opposed ↔ Opposed check_e1751eec006a_27 f :=
  opposed_iff _ _
example : probes check_e1751eec006a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十五条（节选）　机关、团体、企业事业单位和其他组织应当收集保管本单位编印、出版的志书、年鉴、大事记等资料，并送同级地方国家档案馆保存。
并列义务
-/
def check_072672fd3846_25 : Clause := .both "机关、团体、企业事业单位和其他组织" "收集保管本单位编印、出版的志书、年鉴、大事记等资料" "送同级地方国家档案馆保存"
theorem rule_072672fd3846_25 (f : Key → Fact) :
    evaluate check_072672fd3846_25 f = .opposed ↔ Opposed check_072672fd3846_25 f :=
  opposed_iff _ _
example : probes check_072672fd3846_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十三条（节选）　有森林防灭火任务的县（市、区）人民政府应当建立森林火灾专业扑救队伍，并给予经费保障。
并列义务
-/
def check_af5eaa2da33e_13 : Clause := .both "有森林防灭火任务的县（市、区）人民政府" "建立森林火灾专业扑救队伍" "给予经费保障"
theorem rule_af5eaa2da33e_13 (f : Key → Fact) :
    evaluate check_af5eaa2da33e_13 f = .opposed ↔ Opposed check_af5eaa2da33e_13 f :=
  opposed_iff _ _
example : probes check_af5eaa2da33e_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十二条（节选）　气象部门应当利用卫星遥感技术等手段监测森林火情，并及时向本级森林防灭火指挥机构提供森林火灾预警信息。
并列义务
-/
def check_af5eaa2da33e_22 : Clause := .both "气象部门" "利用卫星遥感技术等手段监测森林火情" "及时向本级森林防灭火指挥机构提供森林火灾预警信息"
theorem rule_af5eaa2da33e_22 (f : Key → Fact) :
    evaluate check_af5eaa2da33e_22 f = .opposed ↔ Opposed check_af5eaa2da33e_22 f :=
  opposed_iff _ _
example : probes check_af5eaa2da33e_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十四条（节选）　省人民政府应当分期分批划定实行火葬的县，并予以公告。
并列义务
-/
def check_64bafba1d763_14 : Clause := .both "省人民政府" "分期分批划定实行火葬的县" "予以公告"
theorem rule_64bafba1d763_14 (f : Key → Fact) :
    evaluate check_64bafba1d763_14 f = .opposed ↔ Opposed check_64bafba1d763_14 f :=
  opposed_iff _ _
example : probes check_64bafba1d763_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第九条（节选）　对不能确诊的，应当转到设区的市级以上卫生行政部门指定的医疗保健机构确诊。
条件义务
-/
def check_e2026acef7d8_9 : Clause := .duty "对不能确诊的" "" "转到设区的市级以上卫生行政部门指定的医疗保健机构确诊"
theorem rule_e2026acef7d8_9 (f : Key → Fact) :
    evaluate check_e2026acef7d8_9 f = .opposed ↔ Opposed check_e2026acef7d8_9 f :=
  opposed_iff _ _
example : probes check_e2026acef7d8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十八条（节选）　没有条件住院分娩的，应当由经过培训、具备相应接生能力的家庭接生人员接生。
条件义务
-/
def check_e2026acef7d8_18 : Clause := .duty "没有条件住院分娩的" "" "由经过培训、具备相应接生能力的家庭接生人员接生"
theorem rule_e2026acef7d8_18 (f : Key → Fact) :
    evaluate check_e2026acef7d8_18 f = .opposed ↔ Opposed check_e2026acef7d8_18 f :=
  opposed_iff _ _
example : probes check_e2026acef7d8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十七条（节选）　经批准在机场限制建设区域内建设噪声敏感建筑物的，建设单位应当采取符合国家相关要求的措施。
条件义务
-/
def check_4f52c375c26f_17 : Clause := .duty "经批准在机场限制建设区域内建设噪声敏感建筑物的" "建设单位" "采取符合国家相关要求的措施"
theorem rule_4f52c375c26f_17 (f : Key → Fact) :
    evaluate check_4f52c375c26f_17 f = .opposed ↔ Opposed check_4f52c375c26f_17 f :=
  opposed_iff _ _
example : probes check_4f52c375c26f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十条（节选）　广播电视台（站）改变公众气象预报节目播发时间安排的，应当事先征得当地气象主管机构所属的气象台站同意。
条件义务
-/
def check_f6cfb5b52b2d_10 : Clause := .duty "广播电视台（站）改变公众气象预报节目播发时间安排的" "" "事先征得当地气象主管机构所属的气象台站同意"
theorem rule_f6cfb5b52b2d_10 (f : Key → Fact) :
    evaluate check_f6cfb5b52b2d_10 f = .opposed ↔ Opposed check_f6cfb5b52b2d_10 f :=
  opposed_iff _ _
example : probes check_f6cfb5b52b2d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第二十四条（节选）　确需改变用途和扩大供水量的，应当经有管辖权的县级以上人民政府水行政主管部门同意。
条件义务
-/
def check_f39e607db339_24 : Clause := .duty "确需改变用途和扩大供水量的" "" "经有管辖权的县级以上人民政府水行政主管部门同意"
theorem rule_f39e607db339_24 (f : Key → Fact) :
    evaluate check_f39e607db339_24 f = .opposed ↔ Opposed check_f39e607db339_24 f :=
  opposed_iff _ _
example : probes check_f39e607db339_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十一条（节选）　因专门业务需要设立专用水文测站的，应当经省人民政府水行政主管部门批准。
条件义务
-/
def check_458597ad7836_11 : Clause := .duty "因专门业务需要设立专用水文测站的" "" "经省人民政府水行政主管部门批准"
theorem rule_458597ad7836_11 (f : Key → Fact) :
    evaluate check_458597ad7836_11 f = .opposed ↔ Opposed check_458597ad7836_11 f :=
  opposed_iff _ _
example : probes check_458597ad7836_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三十二条（节选）　向城镇污水集中处理设施超标排放水污染物造成污水集中处理设施不能正常运转或者造成损失的，排放污染物的企业事业单位和其他生产经营者应当依法承担赔偿责任。
条件义务
-/
def check_59572cad7cb7_32 : Clause := .duty "向城镇污水集中处理设施超标排放水污染物造成污水集中处理设施不能正常运转或者造成损失的" "排放污染物的企业事业单位和其他生产经营者" "依法承担赔偿责任"
theorem rule_59572cad7cb7_32 (f : Key → Fact) :
    evaluate check_59572cad7cb7_32 f = .opposed ↔ Opposed check_59572cad7cb7_32 f :=
  opposed_iff _ _
example : probes check_59572cad7cb7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十二条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_59572cad7cb7_42 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_59572cad7cb7_42 (f : Key → Fact) :
    evaluate check_59572cad7cb7_42 f = .opposed ↔ Opposed check_59572cad7cb7_42 f :=
  opposed_iff _ _
example : probes check_59572cad7cb7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十条（节选）　相关部门应当依法查处，并向抄告部门反馈处理结果。
并列义务
-/
def check_980af972a570_20 : Clause := .both "相关部门" "依法查处" "向抄告部门反馈处理结果"
theorem rule_980af972a570_20 (f : Key → Fact) :
    evaluate check_980af972a570_20 f = .opposed ↔ Opposed check_980af972a570_20 f :=
  opposed_iff _ _
example : probes check_980af972a570_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十三条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、法规的规定。
并列义务
-/
def check_8d56befcd458_13 : Clause := .both "卫星导航定位基准站的建设和运行维护单位" "建立数据安全保障制度" "遵守保密法律、法规的规定"
theorem rule_8d56befcd458_13 (f : Key → Fact) :
    evaluate check_8d56befcd458_13 f = .opposed ↔ Opposed check_8d56befcd458_13 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十四条（节选）　永久性测量标志的建设单位应当对永久性测量标志设立明显标记，并将所建永久性测量标志信息抄送当地县级人民政府测绘地理信息主管部门。
并列义务
-/
def check_8d56befcd458_14 : Clause := .both "永久性测量标志的建设单位" "对永久性测量标志设立明显标记" "将所建永久性测量标志信息抄送当地县级人民政府测绘地理信息主管部门"
theorem rule_8d56befcd458_14 (f : Key → Fact) :
    evaluate check_8d56befcd458_14 f = .opposed ↔ Opposed check_8d56befcd458_14 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十五条（节选）　建立地理信息系统或者使用地理信息数据建设其他专业信息系统的，应当采用符合国家标准的基础地理信息数据。
条件义务
-/
def check_8d56befcd458_25 : Clause := .duty "建立地理信息系统或者使用地理信息数据建设其他专业信息系统的" "" "采用符合国家标准的基础地理信息数据"
theorem rule_8d56befcd458_25 (f : Key → Fact) :
    evaluate check_8d56befcd458_25 f = .opposed ↔ Opposed check_8d56befcd458_25 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十八条（节选）　不动产登记主管部门核发不动产权属证书的附图涉及测绘的，应当由具有相应测绘资质的单位测制。
条件义务
-/
def check_8d56befcd458_28 : Clause := .duty "不动产登记主管部门核发不动产权属证书的附图涉及测绘的" "" "由具有相应测绘资质的单位测制"
theorem rule_8d56befcd458_28 (f : Key → Fact) :
    evaluate check_8d56befcd458_28 f = .opposed ↔ Opposed check_8d56befcd458_28 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十四条（节选）　基础测绘成果和财政投入完成的其他测绘成果用于政府决策、国防建设和公共服务的，应当无偿提供。
条件义务
-/
def check_8d56befcd458_34 : Clause := .duty "基础测绘成果和财政投入完成的其他测绘成果用于政府决策、国防建设和公共服务的" "" "无偿提供"
theorem rule_8d56befcd458_34 (f : Key → Fact) :
    evaluate check_8d56befcd458_34 f = .opposed ↔ Opposed check_8d56befcd458_34 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十七条（节选）　省人民政府测绘地理信息主管部门收到建议材料的，应当提出办理意见并转报国务院测绘地理信息主管部门。
条件义务
-/
def check_8d56befcd458_37 : Clause := .duty "省人民政府测绘地理信息主管部门收到建议材料的" "" "提出办理意见并转报国务院测绘地理信息主管部门"
theorem rule_8d56befcd458_37 (f : Key → Fact) :
    evaluate check_8d56befcd458_37 f = .opposed ↔ Opposed check_8d56befcd458_37 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第四十九条（节选）　测绘项目所在地的测绘地理信息主管部门应当对测绘项目进行备案，并为测绘单位提供便利服务。
并列义务
-/
def check_8d56befcd458_49 : Clause := .both "测绘项目所在地的测绘地理信息主管部门" "对测绘项目进行备案" "为测绘单位提供便利服务"
theorem rule_8d56befcd458_49 (f : Key → Fact) :
    evaluate check_8d56befcd458_49 f = .opposed ↔ Opposed check_8d56befcd458_49 f :=
  opposed_iff _ _
example : probes check_8d56befcd458_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十二条（节选）　对格式条款有两种以上解释的，应当作出不利于提供格式条款一方的解释。
条件义务
-/
def check_c45a9b0f604d_12 : Clause := .duty "对格式条款有两种以上解释的" "" "作出不利于提供格式条款一方的解释"
theorem rule_c45a9b0f604d_12 (f : Key → Fact) :
    evaluate check_c45a9b0f604d_12 f = .opposed ↔ Opposed check_c45a9b0f604d_12 f :=
  opposed_iff _ _
example : probes check_c45a9b0f604d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十条（节选）　不具备国家规定资质或者资格的，不得从事医疗美容服务。
条件禁止
-/
def check_c45a9b0f604d_30 : Clause := .ban "不具备国家规定资质或者资格的" "" "从事医疗美容服务"
theorem rule_c45a9b0f604d_30 (f : Key → Fact) :
    evaluate check_c45a9b0f604d_30 f = .opposed ↔ Opposed check_c45a9b0f604d_30 f :=
  opposed_iff _ _
example : probes check_c45a9b0f604d_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十一条（节选）　租赁他人柜台或者场地从事经营活动的，应当在醒目位置标明其真实名称和标记。
条件义务
-/
def check_c45a9b0f604d_31 : Clause := .duty "租赁他人柜台或者场地从事经营活动的" "" "在醒目位置标明其真实名称和标记"
theorem rule_c45a9b0f604d_31 (f : Key → Fact) :
    evaluate check_c45a9b0f604d_31 f = .opposed ↔ Opposed check_c45a9b0f604d_31 f :=
  opposed_iff _ _
example : probes check_c45a9b0f604d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十八条（节选）　因单位被撤销或者分立、合并以及其他法定情形确需撤销或者重新组建的，应当报当地公安机关消防机构备案。
条件义务
-/
def check_c61207ddad50_48 : Clause := .duty "因单位被撤销或者分立、合并以及其他法定情形确需撤销或者重新组建的" "" "报当地公安机关消防机构备案"
theorem rule_c61207ddad50_48 (f : Key → Fact) :
    evaluate check_c61207ddad50_48 f = .opposed ↔ Opposed check_c61207ddad50_48 f :=
  opposed_iff _ _
example : probes check_c61207ddad50_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十一条（节选）　需要对涉案财物先行作出真伪鉴定或者出具技术、质量检测报告的，提出机关应当委托有关鉴定机构或者检测机构进行真伪鉴定或者技术、质量检测。
条件义务
-/
def check_7a7a9e3bc31f_21 : Clause := .duty "需要对涉案财物先行作出真伪鉴定或者出具技术、质量检测报告的" "提出机关" "委托有关鉴定机构或者检测机构进行真伪鉴定或者技术、质量检测"
theorem rule_7a7a9e3bc31f_21 (f : Key → Fact) :
    evaluate check_7a7a9e3bc31f_21 f = .opposed ↔ Opposed check_7a7a9e3bc31f_21 f :=
  opposed_iff _ _
example : probes check_7a7a9e3bc31f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十九条（节选）　在湿地上修建的建筑物、构筑物以及围坝、通道等设施不再利用的，原所有或利用单位、个人应当及时清理并恢复原貌。
条件义务
-/
def check_759913f3cad4_29 : Clause := .duty "在湿地上修建的建筑物、构筑物以及围坝、通道等设施不再利用的" "原所有或利用单位、个人" "及时清理并恢复原貌"
theorem rule_759913f3cad4_29 (f : Key → Fact) :
    evaluate check_759913f3cad4_29 f = .opposed ↔ Opposed check_759913f3cad4_29 f :=
  opposed_iff _ _
example : probes check_759913f3cad4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十三条（节选）　未取得安全生产许可证的，不得从事煤炭生产。
条件禁止
-/
def check_8ea8d7d183af_13 : Clause := .ban "未取得安全生产许可证的" "" "从事煤炭生产"
theorem rule_8ea8d7d183af_13 (f : Key → Fact) :
    evaluate check_8ea8d7d183af_13 f = .opposed ↔ Opposed check_8ea8d7d183af_13 f :=
  opposed_iff _ _
example : probes check_8ea8d7d183af_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第十八条（节选）　燃气经营企业从事气瓶充装活动的，应当依法取得气瓶充装许可证。
条件义务
-/
def check_1132a22bf4fd_18 : Clause := .duty "燃气经营企业从事气瓶充装活动的" "" "依法取得气瓶充装许可证"
theorem rule_1132a22bf4fd_18 (f : Key → Fact) :
    evaluate check_1132a22bf4fd_18 f = .opposed ↔ Opposed check_1132a22bf4fd_18 f :=
  opposed_iff _ _
example : probes check_1132a22bf4fd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十一条（节选）　燃气用户需要过户、变更名称、地址、燃气用途或者扩大用气范围以及停止使用燃气的，应当向燃气经营企业办理变更或者停用手续。
条件义务
-/
def check_1132a22bf4fd_31 : Clause := .duty "燃气用户需要过户、变更名称、地址、燃气用途或者扩大用气范围以及停止使用燃气的" "" "向燃气经营企业办理变更或者停用手续"
theorem rule_1132a22bf4fd_31 (f : Key → Fact) :
    evaluate check_1132a22bf4fd_31 f = .opposed ↔ Opposed check_1132a22bf4fd_31 f :=
  opposed_iff _ _
example : probes check_1132a22bf4fd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十八条（节选）　县级以上人民政府市场监管部门应当依法开展对燃气燃烧器具、软管、减压阀、燃气泄漏安全保护装置、燃气气质等产品质量的监督检查，并向社会公布不合格产品名单。
并列义务
-/
def check_1132a22bf4fd_38 : Clause := .both "县级以上人民政府市场监管部门" "依法开展对燃气燃烧器具、软管、减压阀、燃气泄漏安全保护装置、燃气气质等产品质量的监督检查" "向社会公布不合格产品名单"
theorem rule_1132a22bf4fd_38 (f : Key → Fact) :
    evaluate check_1132a22bf4fd_38 f = .opposed ↔ Opposed check_1132a22bf4fd_38 f :=
  opposed_iff _ _
example : probes check_1132a22bf4fd_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十五条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。
条件义务
-/
def check_1132a22bf4fd_45 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营企业共同制定燃气设施保护方案"
theorem rule_1132a22bf4fd_45 (f : Key → Fact) :
    evaluate check_1132a22bf4fd_45 f = .opposed ↔ Opposed check_1132a22bf4fd_45 f :=
  opposed_iff _ _
example : probes check_1132a22bf4fd_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十一条（节选）　物业管理用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的，应当划为一个物业管理区域。
条件义务
-/
def check_f97e84ca3def_11 : Clause := .duty "物业管理用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的" "" "划为一个物业管理区域"
theorem rule_f97e84ca3def_11 (f : Key → Fact) :
    evaluate check_f97e84ca3def_11 f = .opposed ↔ Opposed check_f97e84ca3def_11 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十二条（节选）　物业管理区域划定后确需调整的，应当征得专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意。
条件义务
-/
def check_f97e84ca3def_12 : Clause := .duty "物业管理区域划定后确需调整的" "" "征得专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意"
theorem rule_f97e84ca3def_12 (f : Key → Fact) :
    evaluate check_f97e84ca3def_12 f = .opposed ↔ Opposed check_f97e84ca3def_12 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十三条（节选）　业主对公示内容有异议的，物业服务企业应当答复。
条件义务
-/
def check_f97e84ca3def_43 : Clause := .duty "业主对公示内容有异议的" "物业服务企业" "答复"
theorem rule_f97e84ca3def_43 (f : Key → Fact) :
    evaluate check_f97e84ca3def_43 f = .opposed ↔ Opposed check_f97e84ca3def_43 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十七条（节选）　建设单位应当将前期物业服务企业名称、物业服务内容、物业服务收费标准和物业服务合同期限等内容纳入商品房销售信息，并进行公示。
并列义务
-/
def check_f97e84ca3def_47 : Clause := .both "建设单位" "将前期物业服务企业名称、物业服务内容、物业服务收费标准和物业服务合同期限等内容纳入商品房销售信息" "进行公示"
theorem rule_f97e84ca3def_47 (f : Key → Fact) :
    evaluate check_f97e84ca3def_47 f = .opposed ↔ Opposed check_f97e84ca3def_47 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第六十一条（节选）　携犬出户的，应当束犬链牵引。
条件义务
-/
def check_f97e84ca3def_61 : Clause := .duty "携犬出户的" "" "束犬链牵引"
theorem rule_f97e84ca3def_61 (f : Key → Fact) :
    evaluate check_f97e84ca3def_61 f = .opposed ↔ Opposed check_f97e84ca3def_61 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十二条（节选）　专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照相关规定以及业主大会的决定续筹专项维修资金。
条件义务
-/
def check_f97e84ca3def_72 : Clause := .duty "专项维修资金余额不足首期筹集金额百分之三十的" "业主" "按照相关规定以及业主大会的决定续筹专项维修资金"
theorem rule_f97e84ca3def_72 (f : Key → Fact) :
    evaluate check_f97e84ca3def_72 f = .opposed ↔ Opposed check_f97e84ca3def_72 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十九条（节选）　行政执法单位需要进入物业管理区域开展执法工作的，业主、业主委员会、物业服务企业应当提供便利。
条件义务
-/
def check_f97e84ca3def_79 : Clause := .duty "行政执法单位需要进入物业管理区域开展执法工作的" "业主、业主委员会、物业服务企业" "提供便利"
theorem rule_f97e84ca3def_79 (f : Key → Fact) :
    evaluate check_f97e84ca3def_79 f = .opposed ↔ Opposed check_f97e84ca3def_79 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第十五条（节选）　在民用建筑物上设置小型天线、移动通信基站或者附挂电信线路等电信基础设施的，电信业务经营者应当与产权人协商并支付使用费。
条件义务
-/
def check_c2668f00ea28_15 : Clause := .duty "在民用建筑物上设置小型天线、移动通信基站或者附挂电信线路等电信基础设施的" "电信业务经营者" "与产权人协商并支付使用费"
theorem rule_c2668f00ea28_15 (f : Key → Fact) :
    evaluate check_c2668f00ea28_15 f = .opposed ↔ Opposed check_c2668f00ea28_15 f :=
  opposed_iff _ _
example : probes check_c2668f00ea28_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第十八条（节选）　在自然保护区、风景名胜区、森林公园、文物保护区和历史文化名城、名镇、名村、名街等区域新建、改建、扩建电信基础设施的，应当采用景观化或者隐蔽化建设方式。
条件义务
-/
def check_c2668f00ea28_18 : Clause := .duty "在自然保护区、风景名胜区、森林公园、文物保护区和历史文化名城、名镇、名村、名街等区域新建、改建、扩建电信基础设施的" "" "采用景观化或者隐蔽化建设方式"
theorem rule_c2668f00ea28_18 (f : Key → Fact) :
    evaluate check_c2668f00ea28_18 f = .opposed ↔ Opposed check_c2668f00ea28_18 f :=
  opposed_iff _ _
example : probes check_c2668f00ea28_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十六条（节选）　电信用户办理入网或者接入手续、使用互联网协议地址、注册互联网域名的，应当提供有效的身份证件、注册登记证照或者其他证明文件。
条件义务
-/
def check_c2668f00ea28_36 : Clause := .duty "电信用户办理入网或者接入手续、使用互联网协议地址、注册互联网域名的" "" "提供有效的身份证件、注册登记证照或者其他证明文件"
theorem rule_c2668f00ea28_36 (f : Key → Fact) :
    evaluate check_c2668f00ea28_36 f = .opposed ↔ Opposed check_c2668f00ea28_36 f :=
  opposed_iff _ _
example : probes check_c2668f00ea28_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十一条（节选）　畜禽产品生产经营者发现其生产或者经营的畜禽产品不符合质量安全标准或者有证据证明可能危害人体健康的，应当按照法律、法规的规定采取处置措施。
条件义务
-/
def check_f4d2cdaac189_51 : Clause := .duty "畜禽产品生产经营者发现其生产或者经营的畜禽产品不符合质量安全标准或者有证据证明可能危害人体健康的" "" "按照法律、法规的规定采取处置措施"
theorem rule_f4d2cdaac189_51 (f : Key → Fact) :
    evaluate check_f4d2cdaac189_51 f = .opposed ↔ Opposed check_f4d2cdaac189_51 f :=
  opposed_iff _ _
example : probes check_f4d2cdaac189_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十二条（节选）　盐业批发机构应当按照国家计划购进盐产品，并在规定的供应区域内按照盐种用途经营盐的批发业务。
并列义务
-/
def check_8dffd0848354_22 : Clause := .both "盐业批发机构" "按照国家计划购进盐产品" "在规定的供应区域内按照盐种用途经营盐的批发业务"
theorem rule_8dffd0848354_22 (f : Key → Fact) :
    evaluate check_8dffd0848354_22 f = .opposed ↔ Opposed check_8dffd0848354_22 f :=
  opposed_iff _ _
example : probes check_8dffd0848354_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门应当制定和执行多元预防化解矛盾纠纷工作责任制度和奖惩办法，并纳入年度工作考核范围。
并列义务
-/
def check_2b4ffb3c0643_44 : Clause := .both "县级以上人民政府及其有关部门" "制定和执行多元预防化解矛盾纠纷工作责任制度和奖惩办法" "纳入年度工作考核范围"
theorem rule_2b4ffb3c0643_44 (f : Key → Fact) :
    evaluate check_2b4ffb3c0643_44 f = .opposed ↔ Opposed check_2b4ffb3c0643_44 f :=
  opposed_iff _ _
example : probes check_2b4ffb3c0643_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十三条（节选）　公共信用信息提供单位应当按照公共信用信息目录及时、准确的归集本行业、本领域、本行政区域公共信用信息，并向同级信用信息共享平台报送。
并列义务
-/
def check_d26d6050f7b1_13 : Clause := .both "公共信用信息提供单位" "按照公共信用信息目录及时、准确的归集本行业、本领域、本行政区域公共信用信息" "向同级信用信息共享平台报送"
theorem rule_d26d6050f7b1_13 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_13 f = .opposed ↔ Opposed check_d26d6050f7b1_13 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十四条（节选）　市场信用信息提供单位应当按照标准规范梳理、编制市场信用信息目录，并报省社会信用工作主管部门备案。
并列义务
-/
def check_d26d6050f7b1_14 : Clause := .both "市场信用信息提供单位" "按照标准规范梳理、编制市场信用信息目录" "报省社会信用工作主管部门备案"
theorem rule_d26d6050f7b1_14 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_14 f = .opposed ↔ Opposed check_d26d6050f7b1_14 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十八条（节选）　拟列入守信联合激励对象名单的，应当予以公示。
条件义务
-/
def check_d26d6050f7b1_28 : Clause := .duty "拟列入守信联合激励对象名单的" "" "予以公示"
theorem rule_d26d6050f7b1_28 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_28 f = .opposed ↔ Opposed check_d26d6050f7b1_28 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十一条（节选）　国家机关依法对信用主体实施信用惩戒措施的，应当与信用主体违法、违约行为的事实、性质、情节和社会危害程度相适应。
条件义务
-/
def check_d26d6050f7b1_31 : Clause := .duty "国家机关依法对信用主体实施信用惩戒措施的" "" "与信用主体违法、违约行为的事实、性质、情节和社会危害程度相适应"
theorem rule_d26d6050f7b1_31 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_31 f = .opposed ↔ Opposed check_d26d6050f7b1_31 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十五条（节选）　列入失信联合惩戒对象的信用主体是法人、非法人组织的，应当标明对严重失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的信息。
条件义务
-/
def check_d26d6050f7b1_35 : Clause := .duty "列入失信联合惩戒对象的信用主体是法人、非法人组织的" "" "标明对严重失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的信息"
theorem rule_d26d6050f7b1_35 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_35 f = .opposed ↔ Opposed check_d26d6050f7b1_35 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十三条（节选）　符合信用修复规定的，信用信息共享平台或者公共信用信息提供单位应当一个工作日内修复。
条件义务
-/
def check_d26d6050f7b1_43 : Clause := .duty "符合信用修复规定的" "信用信息共享平台或者公共信用信息提供单位" "一个工作日内修复"
theorem rule_d26d6050f7b1_43 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_43 f = .opposed ↔ Opposed check_d26d6050f7b1_43 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十八条（节选）　涉及征信业务的，应当遵守征信管理相关法律法规的规定。
条件义务
-/
def check_d26d6050f7b1_48 : Clause := .duty "涉及征信业务的" "" "遵守征信管理相关法律法规的规定"
theorem rule_d26d6050f7b1_48 (f : Key → Fact) :
    evaluate check_d26d6050f7b1_48 f = .opposed ↔ Opposed check_d26d6050f7b1_48 f :=
  opposed_iff _ _
example : probes check_d26d6050f7b1_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四十四条（节选）　有关部门发现涉黑涉恶案件线索的，应当依法及时移送公安机关、监察委员会等主管部门。
条件义务
-/
def check_414b8e932f98_44 : Clause := .duty "有关部门发现涉黑涉恶案件线索的" "" "依法及时移送公安机关、监察委员会等主管部门"
theorem rule_414b8e932f98_44 (f : Key → Fact) :
    evaluate check_414b8e932f98_44 f = .opposed ↔ Opposed check_414b8e932f98_44 f :=
  opposed_iff _ _
example : probes check_414b8e932f98_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十一条（节选）　未成年人有赌博违法行为的，应当责令其监护人或者有关单位加强管理和教育。
条件义务
-/
def check_0c0869e07a9b_11 : Clause := .duty "未成年人有赌博违法行为的" "" "责令其监护人或者有关单位加强管理和教育"
theorem rule_0c0869e07a9b_11 (f : Key → Fact) :
    evaluate check_0c0869e07a9b_11 f = .opposed ↔ Opposed check_0c0869e07a9b_11 f :=
  opposed_iff _ _
example : probes check_0c0869e07a9b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十二条（节选）　房屋出租人发现出租房屋内或者物业服务企业发现管理区域的房屋内有涉毒行为的，应当立即向公安机关报告。
条件义务
-/
def check_cfdbd5f9f651_22 : Clause := .duty "房屋出租人发现出租房屋内或者物业服务企业发现管理区域的房屋内有涉毒行为的" "" "立即向公安机关报告"
theorem rule_cfdbd5f9f651_22 (f : Key → Fact) :
    evaluate check_cfdbd5f9f651_22 f = .opposed ↔ Opposed check_cfdbd5f9f651_22 f :=
  opposed_iff _ _
example : probes check_cfdbd5f9f651_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十一条（节选）　因执行粮食应急处置措施给他人造成损失的，县级以上人民政府应当按照规定予以补偿。
条件义务
-/
def check_0ff8642d12ef_51 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "县级以上人民政府" "按照规定予以补偿"
theorem rule_0ff8642d12ef_51 (f : Key → Fact) :
    evaluate check_0ff8642d12ef_51 f = .opposed ↔ Opposed check_0ff8642d12ef_51 f :=
  opposed_iff _ _
example : probes check_0ff8642d12ef_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十五条（节选）　对不符合绿色建筑等级和标准要求的，施工图设计文件审查机构不得出具审查合格书。
条件禁止
-/
def check_9e22f5844bb1_15 : Clause := .ban "对不符合绿色建筑等级和标准要求的" "施工图设计文件审查机构" "出具审查合格书"
theorem rule_9e22f5844bb1_15 (f : Key → Fact) :
    evaluate check_9e22f5844bb1_15 f = .opposed ↔ Opposed check_9e22f5844bb1_15 f :=
  opposed_iff _ _
example : probes check_9e22f5844bb1_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十八条（节选）　对不符合施工图设计文件和绿色建筑标准的，不得出具竣工验收合格报告。
条件禁止
-/
def check_9e22f5844bb1_18 : Clause := .ban "对不符合施工图设计文件和绿色建筑标准的" "" "出具竣工验收合格报告"
theorem rule_9e22f5844bb1_18 (f : Key → Fact) :
    evaluate check_9e22f5844bb1_18 f = .opposed ↔ Opposed check_9e22f5844bb1_18 f :=
  opposed_iff _ _
example : probes check_9e22f5844bb1_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十一条（节选）　既有大型公共建筑和国家机关办公建筑、国有资金参与投资建设的其他公共建筑不符合相应绿色建筑标准的，应当纳入绿色改造计划。
条件义务
-/
def check_9e22f5844bb1_21 : Clause := .duty "既有大型公共建筑和国家机关办公建筑、国有资金参与投资建设的其他公共建筑不符合相应绿色建筑标准的" "" "纳入绿色改造计划"
theorem rule_9e22f5844bb1_21 (f : Key → Fact) :
    evaluate check_9e22f5844bb1_21 f = .opposed ↔ Opposed check_9e22f5844bb1_21 f :=
  opposed_iff _ _
example : probes check_9e22f5844bb1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十四条（节选）　成年子女或者其他亲属居住老年人自有住房的，应当经老年人同意。
条件义务
-/
def check_74d5716a033c_14 : Clause := .duty "成年子女或者其他亲属居住老年人自有住房的" "" "经老年人同意"
theorem rule_74d5716a033c_14 (f : Key → Fact) :
    evaluate check_74d5716a033c_14 f = .opposed ↔ Opposed check_74d5716a033c_14 f :=
  opposed_iff _ _
example : probes check_74d5716a033c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第十条（节选）　未经依法审批的，不得面向社会开展职业培训。
条件禁止
-/
def check_04015588d653_10 : Clause := .ban "未经依法审批的" "" "面向社会开展职业培训"
theorem rule_04015588d653_10 (f : Key → Fact) :
    evaluate check_04015588d653_10 f = .opposed ↔ Opposed check_04015588d653_10 f :=
  opposed_iff _ _
example : probes check_04015588d653_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第十六条（节选）　同一用水单位或者个人有两个以上不同供水水源或者两类以上不同用途用水的，应当分别、分类计量。
条件义务
-/
def check_4e4c26197269_16 : Clause := .duty "同一用水单位或者个人有两个以上不同供水水源或者两类以上不同用途用水的" "" "分别、分类计量"
theorem rule_4e4c26197269_16 (f : Key → Fact) :
    evaluate check_4e4c26197269_16 f = .opposed ↔ Opposed check_4e4c26197269_16 f :=
  opposed_iff _ _
example : probes check_4e4c26197269_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十四条（节选）　火力发电、钢铁、纺织、造纸、石化和化工等高耗水企业有条件使用再生水的，应当优先使用再生水。
条件义务
-/
def check_4e4c26197269_34 : Clause := .duty "火力发电、钢铁、纺织、造纸、石化和化工等高耗水企业有条件使用再生水的" "" "优先使用再生水"
theorem rule_4e4c26197269_34 (f : Key → Fact) :
    evaluate check_4e4c26197269_34 f = .opposed ↔ Opposed check_4e4c26197269_34 f :=
  opposed_iff _ _
example : probes check_4e4c26197269_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第十三条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_2c3736ee30c7_13 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_2c3736ee30c7_13 (f : Key → Fact) :
    evaluate check_2c3736ee30c7_13 f = .opposed ↔ Opposed check_2c3736ee30c7_13 f :=
  opposed_iff _ _
example : probes check_2c3736ee30c7_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十条（节选）　行政执法决定附条件或者附期限生效的，应当载明生效的条件或者期限。
条件义务
-/
def check_65b80b004d44_30 : Clause := .duty "行政执法决定附条件或者附期限生效的" "" "载明生效的条件或者期限"
theorem rule_65b80b004d44_30 (f : Key → Fact) :
    evaluate check_65b80b004d44_30 f = .opposed ↔ Opposed check_65b80b004d44_30 f :=
  opposed_iff _ _
example : probes check_65b80b004d44_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十四条（节选）　法律、法规、规章对行政执法事项有明确期限规定的，行政执法机关必须在法定期限内办结。
条件义务
-/
def check_65b80b004d44_34 : Clause := .duty "法律、法规、规章对行政执法事项有明确期限规定的" "行政执法机关" "在法定期限内办结"
theorem rule_65b80b004d44_34 (f : Key → Fact) :
    evaluate check_65b80b004d44_34 f = .opposed ↔ Opposed check_65b80b004d44_34 f :=
  opposed_iff _ _
example : probes check_65b80b004d44_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十条（节选）　公安机关办理治安案件和刑事案件时发现见义勇为人员的，应当提请评定委员会确认。
条件义务
-/
def check_2ddc3bb664dd_10 : Clause := .duty "公安机关办理治安案件和刑事案件时发现见义勇为人员的" "" "提请评定委员会确认"
theorem rule_2ddc3bb664dd_10 (f : Key → Fact) :
    evaluate check_2ddc3bb664dd_10 f = .opposed ↔ Opposed check_2ddc3bb664dd_10 f :=
  opposed_iff _ _
example : probes check_2ddc3bb664dd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十八条（节选）　见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_2ddc3bb664dd_18 : Clause := .duty "见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的" "法律援助机构" "及时提供援助"
theorem rule_2ddc3bb664dd_18 (f : Key → Fact) :
    evaluate check_2ddc3bb664dd_18 f = .opposed ↔ Opposed check_2ddc3bb664dd_18 f :=
  opposed_iff _ _
example : probes check_2ddc3bb664dd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第二十二条（节选）　辅警加班的，应当按照国家有关规定给予相应报酬或者适当补休。
条件义务
-/
def check_7a31d4aad759_22 : Clause := .duty "辅警加班的" "" "按照国家有关规定给予相应报酬或者适当补休"
theorem rule_7a31d4aad759_22 (f : Key → Fact) :
    evaluate check_7a31d4aad759_22 f = .opposed ↔ Opposed check_7a31d4aad759_22 f :=
  opposed_iff _ _
example : probes check_7a31d4aad759_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第二十四条（节选）　辅警履行职责表现突出、有显著成绩和突出贡献的，县级以上人民政府或者公安机关应当按照有关规定给予表彰奖励。
条件义务
-/
def check_7a31d4aad759_24 : Clause := .duty "辅警履行职责表现突出、有显著成绩和突出贡献的" "县级以上人民政府或者公安机关" "按照有关规定给予表彰奖励"
theorem rule_7a31d4aad759_24 (f : Key → Fact) :
    evaluate check_7a31d4aad759_24 f = .opposed ↔ Opposed check_7a31d4aad759_24 f :=
  opposed_iff _ _
example : probes check_7a31d4aad759_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十一条（节选）　任何单位和个人进口列入《中华人民共和国进口计量器具型式审查目录》计量器具的，应当向国家计量行政主管部门申请办理型式批准。
条件义务
-/
def check_12406aee531a_11 : Clause := .duty "任何单位和个人进口列入《中华人民共和国进口计量器具型式审查目录》计量器具的" "" "向国家计量行政主管部门申请办理型式批准"
theorem rule_12406aee531a_11 (f : Key → Fact) :
    evaluate check_12406aee531a_11 f = .opposed ↔ Opposed check_12406aee531a_11 f :=
  opposed_iff _ _
example : probes check_12406aee531a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十六条（节选）　用人单位安排务工人员延长工作时间或者休息日、休假日工作的，应当按照法律、法规的规定支付劳动报酬。
条件义务
-/
def check_22cf6d0080c0_26 : Clause := .duty "用人单位安排务工人员延长工作时间或者休息日、休假日工作的" "" "按照法律、法规的规定支付劳动报酬"
theorem rule_22cf6d0080c0_26 (f : Key → Fact) :
    evaluate check_22cf6d0080c0_26 f = .opposed ↔ Opposed check_22cf6d0080c0_26 f :=
  opposed_iff _ _
example : probes check_22cf6d0080c0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十七条（节选）　用人单位自用工之日起超过一个月不满一年未与务工人员订立书面劳动合同的，应当向务工人员每月支付二倍的工资。
条件义务
-/
def check_22cf6d0080c0_47 : Clause := .duty "用人单位自用工之日起超过一个月不满一年未与务工人员订立书面劳动合同的" "" "向务工人员每月支付二倍的工资"
theorem rule_22cf6d0080c0_47 (f : Key → Fact) :
    evaluate check_22cf6d0080c0_47 f = .opposed ↔ Opposed check_22cf6d0080c0_47 f :=
  opposed_iff _ _
example : probes check_22cf6d0080c0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十四条（节选）　申请从事网络预约出租车经营的，应当根据经营区域向县级以上人民政府交通运输主管部门提出申请。
条件义务
-/
def check_aaf8dcfed04b_24 : Clause := .duty "申请从事网络预约出租车经营的" "" "根据经营区域向县级以上人民政府交通运输主管部门提出申请"
theorem rule_aaf8dcfed04b_24 (f : Key → Fact) :
    evaluate check_aaf8dcfed04b_24 f = .opposed ↔ Opposed check_aaf8dcfed04b_24 f :=
  opposed_iff _ _
example : probes check_aaf8dcfed04b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十五条（节选）　网络预约出租车经营者应当确保线上发布的提供服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员一致，并将经营者、车辆、驾驶员、订单信息、服务质量以及乘客评价等信息上传至省综合交通运输管理服务平台。
并列义务
-/
def check_aaf8dcfed04b_25 : Clause := .both "网络预约出租车经营者" "确保线上发布的提供服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员一致" "将经营者、车辆、驾驶员、订单信息、服务质量以及乘客评价等信息上传至省综合交通运输管理服务平台"
theorem rule_aaf8dcfed04b_25 (f : Key → Fact) :
    evaluate check_aaf8dcfed04b_25 f = .opposed ↔ Opposed check_aaf8dcfed04b_25 f :=
  opposed_iff _ _
example : probes check_aaf8dcfed04b_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十二条（节选）　未取得道路危险货物运输许可证的，不得从事道路危险货物运输业务。
条件禁止
-/
def check_aaf8dcfed04b_32 : Clause := .ban "未取得道路危险货物运输许可证的" "" "从事道路危险货物运输业务"
theorem rule_aaf8dcfed04b_32 (f : Key → Fact) :
    evaluate check_aaf8dcfed04b_32 f = .opposed ↔ Opposed check_aaf8dcfed04b_32 f :=
  opposed_iff _ _
example : probes check_aaf8dcfed04b_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十七条（节选）　从事道路货物运输站（场）经营、机动车维修经营、机动车驾驶员培训等经营活动的，应当在依法向市场监管部门办理有关登记手续后向所在地县级人民政府交通运输主管部门进行备案。
条件义务
-/
def check_aaf8dcfed04b_37 : Clause := .duty "从事道路货物运输站（场）经营、机动车维修经营、机动车驾驶员培训等经营活动的" "" "在依法向市场监管部门办理有关登记手续后向所在地县级人民政府交通运输主管部门进行备案"
theorem rule_aaf8dcfed04b_37 (f : Key → Fact) :
    evaluate check_aaf8dcfed04b_37 f = .opposed ↔ Opposed check_aaf8dcfed04b_37 f :=
  opposed_iff _ _
example : probes check_aaf8dcfed04b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十九条（节选）　被检查单位和个人应当予以配合，并如实提供相关资料。
并列义务
-/
def check_172c9066cf00_19 : Clause := .both "被检查单位和个人" "予以配合" "如实提供相关资料"
theorem rule_172c9066cf00_19 (f : Key → Fact) :
    evaluate check_172c9066cf00_19 f = .opposed ↔ Opposed check_172c9066cf00_19 f :=
  opposed_iff _ _
example : probes check_172c9066cf00_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十八条（节选）　不符合抗震设防要求的，不得审批、核准或者备案。
条件禁止
-/
def check_8ce0bf711ffe_28 : Clause := .ban "不符合抗震设防要求的" "" "审批、核准或者备案"
theorem rule_8ce0bf711ffe_28 (f : Key → Fact) :
    evaluate check_8ce0bf711ffe_28 f = .opposed ↔ Opposed check_8ce0bf711ffe_28 f :=
  opposed_iff _ _
example : probes check_8ce0bf711ffe_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第十九条（节选）　在革命文物保护单位建设控制地带内新建、改建、扩建工程的，应当依法履行审批程序。
条件义务
-/
def check_79fafb9e3bc0_19 : Clause := .duty "在革命文物保护单位建设控制地带内新建、改建、扩建工程的" "" "依法履行审批程序"
theorem rule_79fafb9e3bc0_19 (f : Key → Fact) :
    evaluate check_79fafb9e3bc0_19 f = .opposed ↔ Opposed check_79fafb9e3bc0_19 f :=
  opposed_iff _ _
example : probes check_79fafb9e3bc0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十五条（节选）　不可移动革命文物濒危或者发生重大安全险情的，县级以上人民政府应当及时组织开展抢救性保护和修缮。
条件义务
-/
def check_79fafb9e3bc0_25 : Clause := .duty "不可移动革命文物濒危或者发生重大安全险情的" "县级以上人民政府" "及时组织开展抢救性保护和修缮"
theorem rule_79fafb9e3bc0_25 (f : Key → Fact) :
    evaluate check_79fafb9e3bc0_25 f = .opposed ↔ Opposed check_79fafb9e3bc0_25 f :=
  opposed_iff _ _
example : probes check_79fafb9e3bc0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十一条（节选）　小作坊登记内容发生变化的，应当向原登记机关申请办理变更手续。
条件义务
-/
def check_a3d89c95c867_21 : Clause := .duty "小作坊登记内容发生变化的" "" "向原登记机关申请办理变更手续"
theorem rule_a3d89c95c867_21 (f : Key → Fact) :
    evaluate check_a3d89c95c867_21 f = .opposed ↔ Opposed check_a3d89c95c867_21 f :=
  opposed_iff _ _
example : probes check_a3d89c95c867_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十八条（节选）　小经营店登记内容发生变化的，应当向原登记机关申请办理变更手续。
条件义务
-/
def check_a3d89c95c867_28 : Clause := .duty "小经营店登记内容发生变化的" "" "向原登记机关申请办理变更手续"
theorem rule_a3d89c95c867_28 (f : Key → Fact) :
    evaluate check_a3d89c95c867_28 f = .opposed ↔ Opposed check_a3d89c95c867_28 f :=
  opposed_iff _ _
example : probes check_a3d89c95c867_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十五条（节选）　确需在耕地上取土的，建设单位或者施工单位应当依法承担复垦责任。
条件义务
-/
def check_36a9e4726305_15 : Clause := .duty "确需在耕地上取土的" "建设单位或者施工单位" "依法承担复垦责任"
theorem rule_36a9e4726305_15 (f : Key → Fact) :
    evaluate check_36a9e4726305_15 f = .opposed ↔ Opposed check_36a9e4726305_15 f :=
  opposed_iff _ _
example : probes check_36a9e4726305_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十六条（节选）　高速公路通过居民聚居区的，高速公路经营者应当按照国家相关规定设置隔音设施。
条件义务
-/
def check_36a9e4726305_16 : Clause := .duty "高速公路通过居民聚居区的" "高速公路经营者" "按照国家相关规定设置隔音设施"
theorem rule_36a9e4726305_16 (f : Key → Fact) :
    evaluate check_36a9e4726305_16 f = .opposed ↔ Opposed check_36a9e4726305_16 f :=
  opposed_iff _ _
example : probes check_36a9e4726305_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十八条（节选）　控制区内原有的合法建筑物、构筑物需要依法拆除的，高速公路经营者应当依法给予补偿。
条件义务
-/
def check_36a9e4726305_18 : Clause := .duty "控制区内原有的合法建筑物、构筑物需要依法拆除的" "高速公路经营者" "依法给予补偿"
theorem rule_36a9e4726305_18 (f : Key → Fact) :
    evaluate check_36a9e4726305_18 f = .opposed ↔ Opposed check_36a9e4726305_18 f :=
  opposed_iff _ _
example : probes check_36a9e4726305_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十八条（节选）　难以及时修复的，沿线地方人民政府应当组织协助抢修。
条件义务
-/
def check_36a9e4726305_38 : Clause := .duty "难以及时修复的" "沿线地方人民政府" "组织协助抢修"
theorem rule_36a9e4726305_38 (f : Key → Fact) :
    evaluate check_36a9e4726305_38 f = .opposed ↔ Opposed check_36a9e4726305_38 f :=
  opposed_iff _ _
example : probes check_36a9e4726305_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第十八条（节选）　未经黄河河道主管机关审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_af5bc69ebd3e_18 : Clause := .ban "未经黄河河道主管机关审查同意的" "建设单位" "开工建设"
theorem rule_af5bc69ebd3e_18 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_18 f = .opposed ↔ Opposed check_af5bc69ebd3e_18 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十条（节选）　浮桥建设运行期间对防洪工程及河势造成影响的，建设运营单位应当及时修复并予以补偿。
条件义务
-/
def check_af5bc69ebd3e_20 : Clause := .duty "浮桥建设运行期间对防洪工程及河势造成影响的" "建设运营单位" "及时修复并予以补偿"
theorem rule_af5bc69ebd3e_20 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_20 f = .opposed ↔ Opposed check_af5bc69ebd3e_20 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十三条（节选）　已达到建设许可期限或者不符合防洪安全要求的，建设运营单位应当限期处理。
条件义务
-/
def check_af5bc69ebd3e_23 : Clause := .duty "已达到建设许可期限或者不符合防洪安全要求的" "建设运营单位" "限期处理"
theorem rule_af5bc69ebd3e_23 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_23 f = .opposed ↔ Opposed check_af5bc69ebd3e_23 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十五条（节选）　在黄河河道内从事河道整治、航道整治、畸形河势治理和清淤疏浚等活动涉及砂石资源处置的，应当编制砂石综合利用实施方案。
条件义务
-/
def check_af5bc69ebd3e_25 : Clause := .duty "在黄河河道内从事河道整治、航道整治、畸形河势治理和清淤疏浚等活动涉及砂石资源处置的" "" "编制砂石综合利用实施方案"
theorem rule_af5bc69ebd3e_25 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_25 f = .opposed ↔ Opposed check_af5bc69ebd3e_25 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十一条（节选）　生态环境部门应当加强水质日常监测，并对水污染实施监督管理。
并列义务
-/
def check_af5bc69ebd3e_41 : Clause := .both "生态环境部门" "加强水质日常监测" "对水污染实施监督管理"
theorem rule_af5bc69ebd3e_41 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_41 f = .opposed ↔ Opposed check_af5bc69ebd3e_41 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十八条（节选）　汛期影响防洪安全的，应当服从防汛抗旱指挥部的紧急处理决定。
条件义务
-/
def check_af5bc69ebd3e_48 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛抗旱指挥部的紧急处理决定"
theorem rule_af5bc69ebd3e_48 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_48 f = .opposed ↔ Opposed check_af5bc69ebd3e_48 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十三条（节选）　河长相关信息发生变更的，应当及时更新公示牌。
条件义务
-/
def check_af5bc69ebd3e_53 : Clause := .duty "河长相关信息发生变更的" "" "及时更新公示牌"
theorem rule_af5bc69ebd3e_53 (f : Key → Fact) :
    evaluate check_af5bc69ebd3e_53 f = .opposed ↔ Opposed check_af5bc69ebd3e_53 f :=
  opposed_iff _ _
example : probes check_af5bc69ebd3e_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
