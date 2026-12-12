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

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十二条（节选）　自贸试验区片区的创新措施涉及省人民政府及其部门权限的，省人民政府及其有关部门应当支持先行先试。
条件义务
-/
def check_15853e7aa7af_12 : Clause := .duty "自贸试验区片区的创新措施涉及省人民政府及其部门权限的" "省人民政府及其有关部门" "支持先行先试"
theorem rule_15853e7aa7af_12 (f : Key → Fact) :
    evaluate check_15853e7aa7af_12 f = .opposed ↔ Opposed check_15853e7aa7af_12 f :=
  opposed_iff _ _
example : probes check_15853e7aa7af_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十三条（节选）　需要暂时调整或者停止适用本省或者片区所在市制定的规章的，省、片区所在市人民政府应当及时作出相关规定。
条件义务
-/
def check_15853e7aa7af_13 : Clause := .duty "需要暂时调整或者停止适用本省或者片区所在市制定的规章的" "省、片区所在市人民政府" "及时作出相关规定"
theorem rule_15853e7aa7af_13 (f : Key → Fact) :
    evaluate check_15853e7aa7af_13 f = .opposed ↔ Opposed check_15853e7aa7af_13 f :=
  opposed_iff _ _
example : probes check_15853e7aa7af_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十七条（节选）　省人民政府、自贸试验区片区所在市人民政府应当定期对自贸试验区改革创新经验进行总结评估，并及时推广。
并列义务
-/
def check_15853e7aa7af_17 : Clause := .both "省人民政府、自贸试验区片区所在市人民政府" "定期对自贸试验区改革创新经验进行总结评估" "及时推广"
theorem rule_15853e7aa7af_17 (f : Key → Fact) :
    evaluate check_15853e7aa7af_17 f = .opposed ↔ Opposed check_15853e7aa7af_17 f :=
  opposed_iff _ _
example : probes check_15853e7aa7af_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十七条（节选）　街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构应当加强与人大街道工委的联系，并建立工作通报制度。
并列义务
-/
def check_7fc7232fd51f_17 : Clause := .both "街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构" "加强与人大街道工委的联系" "建立工作通报制度"
theorem rule_7fc7232fd51f_17 (f : Key → Fact) :
    evaluate check_7fc7232fd51f_17 f = .opposed ↔ Opposed check_7fc7232fd51f_17 f :=
  opposed_iff _ _
example : probes check_7fc7232fd51f_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十条（节选）　拥有专利资产的单位有合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等情形的，应当按照国家规定进行专利资产评估。
条件义务
-/
def check_507b1c70ffe5_20 : Clause := .duty "拥有专利资产的单位有合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等情形的" "" "按照国家规定进行专利资产评估"
theorem rule_507b1c70ffe5_20 (f : Key → Fact) :
    evaluate check_507b1c70ffe5_20 f = .opposed ↔ Opposed check_507b1c70ffe5_20 f :=
  opposed_iff _ _
example : probes check_507b1c70ffe5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十六条（节选）　流域内发生严重干旱、河流重要控制断面流量小于最小下泄流量、水库运行故障、重大水污染事故等情况的，水行政主管部门和流域管理机构应当实施应急调度。
条件义务
-/
def check_7ddfa9096da2_16 : Clause := .duty "流域内发生严重干旱、河流重要控制断面流量小于最小下泄流量、水库运行故障、重大水污染事故等情况的" "水行政主管部门和流域管理机构" "实施应急调度"
theorem rule_7ddfa9096da2_16 (f : Key → Fact) :
    evaluate check_7ddfa9096da2_16 f = .opposed ↔ Opposed check_7ddfa9096da2_16 f :=
  opposed_iff _ _
example : probes check_7ddfa9096da2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十四条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_b244498400a5_44 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_b244498400a5_44 (f : Key → Fact) :
    evaluate check_b244498400a5_44 f = .opposed ↔ Opposed check_b244498400a5_44 f :=
  opposed_iff _ _
example : probes check_b244498400a5_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十六条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，应当按照规定履行书面请假手续。
条件义务
-/
def check_716516e12e56_16 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席会议的" "" "按照规定履行书面请假手续"
theorem rule_716516e12e56_16 (f : Key → Fact) :
    evaluate check_716516e12e56_16 f = .opposed ↔ Opposed check_716516e12e56_16 f :=
  opposed_iff _ _
example : probes check_716516e12e56_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十四条（节选）　省人民代表大会常务委员会决定接受辞职的，应当报省人民代表大会下次会议备案。
条件义务
-/
def check_716516e12e56_44 : Clause := .duty "省人民代表大会常务委员会决定接受辞职的" "" "报省人民代表大会下次会议备案"
theorem rule_716516e12e56_44 (f : Key → Fact) :
    evaluate check_716516e12e56_44 f = .opposed ↔ Opposed check_716516e12e56_44 f :=
  opposed_iff _ _
example : probes check_716516e12e56_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十四条（节选）　提供资料的单位和个人要求调查委员会对资料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_716516e12e56_54 : Clause := .duty "提供资料的单位和个人要求调查委员会对资料来源保密的" "调查委员会" "予以保密"
theorem rule_716516e12e56_54 (f : Key → Fact) :
    evaluate check_716516e12e56_54 f = .opposed ↔ Opposed check_716516e12e56_54 f :=
  opposed_iff _ _
example : probes check_716516e12e56_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十一条（节选）　行政机关依法对企业生产经营的产品进行检查、检验、检疫、检测需要抽取样品的，不得超过技术标准、标准规范要求的数量。
条件禁止
-/
def check_ee848b5b04cf_21 : Clause := .ban "行政机关依法对企业生产经营的产品进行检查、检验、检疫、检测需要抽取样品的" "" "超过技术标准、标准规范要求的数量"
theorem rule_ee848b5b04cf_21 (f : Key → Fact) :
    evaluate check_ee848b5b04cf_21 f = .opposed ↔ Opposed check_ee848b5b04cf_21 f :=
  opposed_iff _ _
example : probes check_ee848b5b04cf_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十二条（节选）　企业根据法律、法规规定向行政机关申请办理行政许可的，行政机关应当依照法律、法规规定的条件、程序、期限实施行政许可。
条件义务
-/
def check_ee848b5b04cf_22 : Clause := .duty "企业根据法律、法规规定向行政机关申请办理行政许可的" "行政机关" "依照法律、法规规定的条件、程序、期限实施行政许可"
theorem rule_ee848b5b04cf_22 (f : Key → Fact) :
    evaluate check_ee848b5b04cf_22 f = .opposed ↔ Opposed check_ee848b5b04cf_22 f :=
  opposed_iff _ _
example : probes check_ee848b5b04cf_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十二条（节选）　行政机关在执法中形成的有关企业及企业经营者的记录有错误的，应当及时纠正。
条件义务
-/
def check_ee848b5b04cf_32 : Clause := .duty "行政机关在执法中形成的有关企业及企业经营者的记录有错误的" "" "及时纠正"
theorem rule_ee848b5b04cf_32 (f : Key → Fact) :
    evaluate check_ee848b5b04cf_32 f = .opposed ↔ Opposed check_ee848b5b04cf_32 f :=
  opposed_iff _ _
example : probes check_ee848b5b04cf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十八条（节选）　职工认为需要与企业进行集体协商的，应当向企业工会提出。
条件义务
-/
def check_bc12a371715c_18 : Clause := .duty "职工认为需要与企业进行集体协商的" "" "向企业工会提出"
theorem rule_bc12a371715c_18 (f : Key → Fact) :
    evaluate check_bc12a371715c_18 f = .opposed ↔ Opposed check_bc12a371715c_18 f :=
  opposed_iff _ _
example : probes check_bc12a371715c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第二十一条（节选）　一方要求采用会议协商形式的，应当采用会议协商形式。
条件义务
-/
def check_bc12a371715c_21 : Clause := .duty "一方要求采用会议协商形式的" "" "采用会议协商形式"
theorem rule_bc12a371715c_21 (f : Key → Fact) :
    evaluate check_bc12a371715c_21 f = .opposed ↔ Opposed check_bc12a371715c_21 f :=
  opposed_iff _ _
example : probes check_bc12a371715c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十二条（节选）　争议经调解达成协议的，职工和企业应当履行。
条件义务
-/
def check_bc12a371715c_32 : Clause := .duty "争议经调解达成协议的" "职工和企业" "履行"
theorem rule_bc12a371715c_32 (f : Key → Fact) :
    evaluate check_bc12a371715c_32 f = .opposed ↔ Opposed check_bc12a371715c_32 f :=
  opposed_iff _ _
example : probes check_bc12a371715c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十五条（节选）　经企业所在地地方总工会、企业方面代表组织协调仍未能解决争议的，当地人力资源社会保障行政部门应当派出人员或者从集体协商专家名册中指定人员进行协调。
条件义务
-/
def check_bc12a371715c_35 : Clause := .duty "经企业所在地地方总工会、企业方面代表组织协调仍未能解决争议的" "当地人力资源社会保障行政部门" "派出人员或者从集体协商专家名册中指定人员进行协调"
theorem rule_bc12a371715c_35 (f : Key → Fact) :
    evaluate check_bc12a371715c_35 f = .opposed ↔ Opposed check_bc12a371715c_35 f :=
  opposed_iff _ _
example : probes check_bc12a371715c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十五条（节选）　新建住宅项目的，房地产开发企业应当在销售现场公示住宅小区建设范围内的供电设施、受电设施建设规划。
条件义务
-/
def check_ee428110763c_15 : Clause := .duty "新建住宅项目的" "房地产开发企业" "在销售现场公示住宅小区建设范围内的供电设施、受电设施建设规划"
theorem rule_ee428110763c_15 (f : Key → Fact) :
    evaluate check_ee428110763c_15 f = .opposed ↔ Opposed check_ee428110763c_15 f :=
  opposed_iff _ _
example : probes check_ee428110763c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十七条（节选）　受电设施产权人与供电企业协商一致将其设施移交供电企业的，供电企业应当对移交的受电设施统一维护管理。
条件义务
-/
def check_ee428110763c_17 : Clause := .duty "受电设施产权人与供电企业协商一致将其设施移交供电企业的" "供电企业" "对移交的受电设施统一维护管理"
theorem rule_ee428110763c_17 (f : Key → Fact) :
    evaluate check_ee428110763c_17 f = .opposed ↔ Opposed check_ee428110763c_17 f :=
  opposed_iff _ _
example : probes check_ee428110763c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第二十四条（节选）　供电企业与用户签订供用电合同采用格式条款的，不得违反法律、行政法规的强制性规定。
条件禁止
-/
def check_ee428110763c_24 : Clause := .ban "供电企业与用户签订供用电合同采用格式条款的" "" "违反法律、行政法规的强制性规定"
theorem rule_ee428110763c_24 (f : Key → Fact) :
    evaluate check_ee428110763c_24 f = .opposed ↔ Opposed check_ee428110763c_24 f :=
  opposed_iff _ _
example : probes check_ee428110763c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十三条（节选）　用电计量装置的误差超出国家规定的技术规范允许范围的，供电企业应当按照有关规定向用户退还电费或者要求用户补交电费。
条件义务
-/
def check_ee428110763c_33 : Clause := .duty "用电计量装置的误差超出国家规定的技术规范允许范围的" "供电企业" "按照有关规定向用户退还电费或者要求用户补交电费"
theorem rule_ee428110763c_33 (f : Key → Fact) :
    evaluate check_ee428110763c_33 f = .opposed ↔ Opposed check_ee428110763c_33 f :=
  opposed_iff _ _
example : probes check_ee428110763c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十五条（节选）　行政许可事项依法需要第三方机构进行技术审查的，第三方机构应当明确具体的审查时限并书面告知中小企业。
条件义务
-/
def check_319a5831a2b3_15 : Clause := .duty "行政许可事项依法需要第三方机构进行技术审查的" "第三方机构" "明确具体的审查时限并书面告知中小企业"
theorem rule_319a5831a2b3_15 (f : Key → Fact) :
    evaluate check_319a5831a2b3_15 f = .opposed ↔ Opposed check_319a5831a2b3_15 f :=
  opposed_iff _ _
example : probes check_319a5831a2b3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三十四条（节选）　已建公办学校的体育设施未与教学、生活区域隔离的，县级以上人民政府教育、体育主管部门应当指导学校结合实际进行隔离改造或者采取必要措施推动向社会开放。
条件义务
-/
def check_38b348623363_34 : Clause := .duty "已建公办学校的体育设施未与教学、生活区域隔离的" "县级以上人民政府教育、体育主管部门" "指导学校结合实际进行隔离改造或者采取必要措施推动向社会开放"
theorem rule_38b348623363_34 (f : Key → Fact) :
    evaluate check_38b348623363_34 f = .opposed ↔ Opposed check_38b348623363_34 f :=
  opposed_iff _ _
example : probes check_38b348623363_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第十一条（节选）　原址重建或者确需建设与拆除同时进行的，建设单位应当安排过渡的公共文化设施。
条件义务
-/
def check_984b277318d8_11 : Clause := .duty "原址重建或者确需建设与拆除同时进行的" "建设单位" "安排过渡的公共文化设施"
theorem rule_984b277318d8_11 (f : Key → Fact) :
    evaluate check_984b277318d8_11 f = .opposed ↔ Opposed check_984b277318d8_11 f :=
  opposed_iff _ _
example : probes check_984b277318d8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三十二条（节选）　县级以上人民政府文化主管部门应当推动建立文化志愿者组织，并对文化志愿服务活动给予必要的指导和支持。
并列义务
-/
def check_984b277318d8_32 : Clause := .both "县级以上人民政府文化主管部门" "推动建立文化志愿者组织" "对文化志愿服务活动给予必要的指导和支持"
theorem rule_984b277318d8_32 (f : Key → Fact) :
    evaluate check_984b277318d8_32 f = .opposed ↔ Opposed check_984b277318d8_32 f :=
  opposed_iff _ _
example : probes check_984b277318d8_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第六条（节选）　规划建设铁路、管线等各类设施涉及跨越、穿越或者与规划公路并行的，应当征得地级以上市人民政府交通主管部门同意。
条件义务
-/
def check_98c9515980b5_6 : Clause := .duty "规划建设铁路、管线等各类设施涉及跨越、穿越或者与规划公路并行的" "" "征得地级以上市人民政府交通主管部门同意"
theorem rule_98c9515980b5_6 (f : Key → Fact) :
    evaluate check_98c9515980b5_6 f = .opposed ↔ Opposed check_98c9515980b5_6 f :=
  opposed_iff _ _
example : probes check_98c9515980b5_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十一条（节选）　交通事故造成损坏路产或者污染公路的，公安部门应当及时通知公路管理机构处理。
条件义务
-/
def check_98c9515980b5_21 : Clause := .duty "交通事故造成损坏路产或者污染公路的" "公安部门" "及时通知公路管理机构处理"
theorem rule_98c9515980b5_21 (f : Key → Fact) :
    evaluate check_98c9515980b5_21 f = .opposed ↔ Opposed check_98c9515980b5_21 f :=
  opposed_iff _ _
example : probes check_98c9515980b5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十五条（节选）　穿城（镇）公路需转为城市道路的，应当按照公路管理权限审批并办理有关手续。
条件义务
-/
def check_98c9515980b5_25 : Clause := .duty "穿城（镇）公路需转为城市道路的" "" "按照公路管理权限审批并办理有关手续"
theorem rule_98c9515980b5_25 (f : Key → Fact) :
    evaluate check_98c9515980b5_25 f = .opposed ↔ Opposed check_98c9515980b5_25 f :=
  opposed_iff _ _
example : probes check_98c9515980b5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十七条（节选）　政府还贷公路在批准的收费期限届满前已经还清贷款、还清有偿集资款的，必须终止收费。
条件义务
-/
def check_98c9515980b5_37 : Clause := .duty "政府还贷公路在批准的收费期限届满前已经还清贷款、还清有偿集资款的" "" "终止收费"
theorem rule_98c9515980b5_37 (f : Key → Fact) :
    evaluate check_98c9515980b5_37 f = .opposed ↔ Opposed check_98c9515980b5_37 f :=
  opposed_iff _ _
example : probes check_98c9515980b5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第三十七条（节选）　养老机构暂停或者终止养老服务的，应当于暂停或者终止服务六十日前向所在地民政部门提交入住老年人的安置方案。
条件义务
-/
def check_5097f06455cc_37 : Clause := .duty "养老机构暂停或者终止养老服务的" "" "于暂停或者终止服务六十日前向所在地民政部门提交入住老年人的安置方案"
theorem rule_5097f06455cc_37 (f : Key → Fact) :
    evaluate check_5097f06455cc_37 f = .opposed ↔ Opposed check_5097f06455cc_37 f :=
  opposed_iff _ _
example : probes check_5097f06455cc_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十四条（节选）　公安机关交通管理部门对拖拉机驾驶员作出暂扣、吊销驾驶证处罚或者记分处理的，应当定期将处罚和记分情况通报有关负责农业机械安全监督管理的机构。
条件义务
-/
def check_4180d4cc159d_24 : Clause := .duty "公安机关交通管理部门对拖拉机驾驶员作出暂扣、吊销驾驶证处罚或者记分处理的" "" "定期将处罚和记分情况通报有关负责农业机械安全监督管理的机构"
theorem rule_4180d4cc159d_24 (f : Key → Fact) :
    evaluate check_4180d4cc159d_24 f = .opposed ↔ Opposed check_4180d4cc159d_24 f :=
  opposed_iff _ _
example : probes check_4180d4cc159d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第八条（节选）　县级人民政府应当根据农村供水规划制定年度计划，并组织实施。
并列义务
-/
def check_941dbcbe1aaf_8 : Clause := .both "县级人民政府" "根据农村供水规划制定年度计划" "组织实施"
theorem rule_941dbcbe1aaf_8 (f : Key → Fact) :
    evaluate check_941dbcbe1aaf_8 f = .opposed ↔ Opposed check_941dbcbe1aaf_8 f :=
  opposed_iff _ _
example : probes check_941dbcbe1aaf_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第十条（节选）　已建农村供水工程不符合国家有关供水工程技术规范的，县级人民政府应当采取措施予以完善。
条件义务
-/
def check_941dbcbe1aaf_10 : Clause := .duty "已建农村供水工程不符合国家有关供水工程技术规范的" "县级人民政府" "采取措施予以完善"
theorem rule_941dbcbe1aaf_10 (f : Key → Fact) :
    evaluate check_941dbcbe1aaf_10 f = .opposed ↔ Opposed check_941dbcbe1aaf_10 f :=
  opposed_iff _ _
example : probes check_941dbcbe1aaf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二十九条（节选）　地级以上市、县级人民政府水行政主管部门应当会同生态环境、城市供水、交通运输、农业农村、卫生健康等主管部门按照有关规定制定农村供水应急预案，并定期组织应急演练。
并列义务
-/
def check_941dbcbe1aaf_29 : Clause := .both "地级以上市、县级人民政府水行政主管部门" "会同生态环境、城市供水、交通运输、农业农村、卫生健康等主管部门按照有关规定制定农村供水应急预案" "定期组织应急演练"
theorem rule_941dbcbe1aaf_29 (f : Key → Fact) :
    evaluate check_941dbcbe1aaf_29 f = .opposed ↔ Opposed check_941dbcbe1aaf_29 f :=
  opposed_iff _ _
example : probes check_941dbcbe1aaf_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十四条（节选）　农村公路建设项目涉及使用农用地的，应当依法办理用地手续。
条件义务
-/
def check_03304b9e1c24_14 : Clause := .duty "农村公路建设项目涉及使用农用地的" "" "依法办理用地手续"
theorem rule_03304b9e1c24_14 (f : Key → Fact) :
    evaluate check_03304b9e1c24_14 f = .opposed ↔ Opposed check_03304b9e1c24_14 f :=
  opposed_iff _ _
example : probes check_03304b9e1c24_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十九条（节选）　农村公路建设项目建设规模、技术标准、路线走向等重要设计变更的，应当报原审批部门批准。
条件义务
-/
def check_03304b9e1c24_19 : Clause := .duty "农村公路建设项目建设规模、技术标准、路线走向等重要设计变更的" "" "报原审批部门批准"
theorem rule_03304b9e1c24_19 (f : Key → Fact) :
    evaluate check_03304b9e1c24_19 f = .opposed ↔ Opposed check_03304b9e1c24_19 f :=
  opposed_iff _ _
example : probes check_03304b9e1c24_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十九条（节选）　省、地级以上市人民政府应当安排财政资金用于农村公路建设、养护的补助，并逐步增加对经济欠发达地区、偏远山区、少数民族地区、革命老区及原中央苏区农村公路建设、养护的支持力度。
并列义务
-/
def check_03304b9e1c24_49 : Clause := .both "省、地级以上市人民政府" "安排财政资金用于农村公路建设、养护的补助" "逐步增加对经济欠发达地区、偏远山区、少数民族地区、革命老区及原中央苏区农村公路建设、养护的支持力度"
theorem rule_03304b9e1c24_49 (f : Key → Fact) :
    evaluate check_03304b9e1c24_49 f = .opposed ↔ Opposed check_03304b9e1c24_49 f :=
  opposed_iff _ _
example : probes check_03304b9e1c24_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十五条（节选）　理事机构成员、财务人员和与理事机构成员、财务人员有夫妻关系、直系血亲关系、三代以内旁系血亲关系以及姻亲关系的，不得担任监事机构成员。
条件禁止
-/
def check_4726bd58a5b3_15 : Clause := .ban "理事机构成员、财务人员和与理事机构成员、财务人员有夫妻关系、直系血亲关系、三代以内旁系血亲关系以及姻亲关系的" "" "担任监事机构成员"
theorem rule_4726bd58a5b3_15 (f : Key → Fact) :
    evaluate check_4726bd58a5b3_15 f = .opposed ↔ Opposed check_4726bd58a5b3_15 f :=
  opposed_iff _ _
example : probes check_4726bd58a5b3_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十三条（节选）　县级人民政府有关部门、乡镇人民政府、街道办事处对农村集体经济组织章程、成员大会或者成员代表会议作出的决议决定违反法律、法规、规章的，应当依法处理。
条件义务
-/
def check_4726bd58a5b3_33 : Clause := .duty "县级人民政府有关部门、乡镇人民政府、街道办事处对农村集体经济组织章程、成员大会或者成员代表会议作出的决议决定违反法律、法规、规章的" "" "依法处理"
theorem rule_4726bd58a5b3_33 (f : Key → Fact) :
    evaluate check_4726bd58a5b3_33 f = .opposed ↔ Opposed check_4726bd58a5b3_33 f :=
  opposed_iff _ _
example : probes check_4726bd58a5b3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十四条（节选）　动物诊疗机构应当依法取得动物诊疗许可证，并向发证机关报告上一年度动物诊疗活动情况。
并列义务
-/
def check_6697d04bee62_14 : Clause := .both "动物诊疗机构" "依法取得动物诊疗许可证" "向发证机关报告上一年度动物诊疗活动情况"
theorem rule_6697d04bee62_14 (f : Key → Fact) :
    evaluate check_6697d04bee62_14 f = .opposed ↔ Opposed check_6697d04bee62_14 f :=
  opposed_iff _ _
example : probes check_6697d04bee62_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十六条（节选）　扑杀、销毁的，县级以上人民政府应当依法给予补偿。
条件义务
-/
def check_6697d04bee62_16 : Clause := .duty "扑杀、销毁的" "县级以上人民政府" "依法给予补偿"
theorem rule_6697d04bee62_16 (f : Key → Fact) :
    evaluate check_6697d04bee62_16 f = .opposed ↔ Opposed check_6697d04bee62_16 f :=
  opposed_iff _ _
example : probes check_6697d04bee62_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十五条（节选）　单位或者个人阻挠劳动保障监察的，公安机关应当按照治安管理处罚有关规定处理。
条件义务
-/
def check_65bb8addd3c0_25 : Clause := .duty "单位或者个人阻挠劳动保障监察的" "公安机关" "按照治安管理处罚有关规定处理"
theorem rule_65bb8addd3c0_25 (f : Key → Fact) :
    evaluate check_65bb8addd3c0_25 f = .opposed ↔ Opposed check_65bb8addd3c0_25 f :=
  opposed_iff _ _
example : probes check_65bb8addd3c0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第八条（节选）　举报经调查属实的，应当依法予以奖励。
条件义务
-/
def check_da649505dfcc_8 : Clause := .duty "举报经调查属实的" "" "依法予以奖励"
theorem rule_da649505dfcc_8 (f : Key → Fact) :
    evaluate check_da649505dfcc_8 f = .opposed ↔ Opposed check_da649505dfcc_8 f :=
  opposed_iff _ _
example : probes check_da649505dfcc_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十三条（节选）　进口化妆品标签使用外文标注的，应当按照国家规定加贴中文标签。
条件义务
-/
def check_da649505dfcc_23 : Clause := .duty "进口化妆品标签使用外文标注的" "" "按照国家规定加贴中文标签"
theorem rule_da649505dfcc_23 (f : Key → Fact) :
    evaluate check_da649505dfcc_23 f = .opposed ↔ Opposed check_da649505dfcc_23 f :=
  opposed_iff _ _
example : probes check_da649505dfcc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第三十九条（节选）　化妆品生产企业生产许可证被注销、吊销、撤销的，许可机关应当向社会公告。
条件义务
-/
def check_da649505dfcc_39 : Clause := .duty "化妆品生产企业生产许可证被注销、吊销、撤销的" "许可机关" "向社会公告"
theorem rule_da649505dfcc_39 (f : Key → Fact) :
    evaluate check_da649505dfcc_39 f = .opposed ↔ Opposed check_da649505dfcc_39 f :=
  opposed_iff _ _
example : probes check_da649505dfcc_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十五条（节选）　华侨私有房屋符合法律、行政法规有关规定的，不动产登记机构应当依法登记发证。
条件义务
-/
def check_09e86461a432_15 : Clause := .duty "华侨私有房屋符合法律、行政法规有关规定的" "不动产登记机构" "依法登记发证"
theorem rule_09e86461a432_15 (f : Key → Fact) :
    evaluate check_09e86461a432_15 f = .opposed ↔ Opposed check_09e86461a432_15 f :=
  opposed_iff _ _
example : probes check_09e86461a432_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十六条（节选）　华侨在城镇国有土地上的私有房屋、华侨投资企业和华侨投资开发用地因公共利益需要被征收的，应当依法给予补偿。
条件义务
-/
def check_09e86461a432_26 : Clause := .duty "华侨在城镇国有土地上的私有房屋、华侨投资企业和华侨投资开发用地因公共利益需要被征收的" "" "依法给予补偿"
theorem rule_09e86461a432_26 (f : Key → Fact) :
    evaluate check_09e86461a432_26 f = .opposed ↔ Opposed check_09e86461a432_26 f :=
  opposed_iff _ _
example : probes check_09e86461a432_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第十六条（节选）　组织编制机关应当自历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑批准公布之日起一年内编制完成保护规划，并及时公布。
并列义务
-/
def check_4d2c208bd80d_16 : Clause := .both "组织编制机关" "自历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑批准公布之日起一年内编制完成保护规划" "及时公布"
theorem rule_4d2c208bd80d_16 (f : Key → Fact) :
    evaluate check_4d2c208bd80d_16 f = .opposed ↔ Opposed check_4d2c208bd80d_16 f :=
  opposed_iff _ _
example : probes check_4d2c208bd80d_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十二条（节选）　所在地人民政府作为保护责任人的，应当明确专门人员负责保护工作。
条件义务
-/
def check_4d2c208bd80d_22 : Clause := .duty "所在地人民政府作为保护责任人的" "" "明确专门人员负责保护工作"
theorem rule_4d2c208bd80d_22 (f : Key → Fact) :
    evaluate check_4d2c208bd80d_22 f = .opposed ↔ Opposed check_4d2c208bd80d_22 f :=
  opposed_iff _ _
example : probes check_4d2c208bd80d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十三条（节选）　历史建筑保护责任人发现有关隐患或者破坏行为的，应当及时报告城市、县保护主管部门。
条件义务
-/
def check_4d2c208bd80d_23 : Clause := .duty "历史建筑保护责任人发现有关隐患或者破坏行为的" "" "及时报告城市、县保护主管部门"
theorem rule_4d2c208bd80d_23 (f : Key → Fact) :
    evaluate check_4d2c208bd80d_23 f = .opposed ↔ Opposed check_4d2c208bd80d_23 f :=
  opposed_iff _ _
example : probes check_4d2c208bd80d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十七条（节选）　未完成历史文化资源调查评估的，不得征收、拆除区域内建筑物、构筑物或者改变历史环境要素。
条件禁止
-/
def check_4d2c208bd80d_27 : Clause := .ban "未完成历史文化资源调查评估的" "" "征收、拆除区域内建筑物、构筑物或者改变历史环境要素"
theorem rule_4d2c208bd80d_27 (f : Key → Fact) :
    evaluate check_4d2c208bd80d_27 f = .opposed ↔ Opposed check_4d2c208bd80d_27 f :=
  opposed_iff _ _
example : probes check_4d2c208bd80d_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十一条（节选）　发现销售无合法来源证明进口货物、物品的，应当及时制止并向市场监督管理、烟草专卖等有关主管部门报告。
条件义务
-/
def check_88046a98248f_11 : Clause := .duty "发现销售无合法来源证明进口货物、物品的" "" "及时制止并向市场监督管理、烟草专卖等有关主管部门报告"
theorem rule_88046a98248f_11 (f : Key → Fact) :
    evaluate check_88046a98248f_11 f = .opposed ↔ Opposed check_88046a98248f_11 f :=
  opposed_iff _ _
example : probes check_88046a98248f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十九条（节选）　有关执法部门依法履行职责遇到阻碍或者暴力抗拒的，公安机关或者海警机构应当依法处理。
条件义务
-/
def check_88046a98248f_19 : Clause := .duty "有关执法部门依法履行职责遇到阻碍或者暴力抗拒的" "公安机关或者海警机构" "依法处理"
theorem rule_88046a98248f_19 (f : Key → Fact) :
    evaluate check_88046a98248f_19 f = .opposed ↔ Opposed check_88046a98248f_19 f :=
  opposed_iff _ _
example : probes check_88046a98248f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第十九条（节选）　有效期届满需要延续的，应当在有效期届满三十日前提出延续申请。
条件义务
-/
def check_30a0141263f9_19 : Clause := .duty "有效期届满需要延续的" "" "在有效期届满三十日前提出延续申请"
theorem rule_30a0141263f9_19 (f : Key → Fact) :
    evaluate check_30a0141263f9_19 f = .opposed ↔ Opposed check_30a0141263f9_19 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十四条（节选）　委托人不同意的，应当终止鉴定。
条件义务
-/
def check_30a0141263f9_34 : Clause := .duty "委托人不同意的" "" "终止鉴定"
theorem rule_30a0141263f9_34 (f : Key → Fact) :
    evaluate check_30a0141263f9_34 f = .opposed ↔ Opposed check_30a0141263f9_34 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十八条（节选）　委托人与司法鉴定机构约定鉴定时限的，司法鉴定机构应当在约定的时限内完成鉴定。
条件义务
-/
def check_30a0141263f9_38 : Clause := .duty "委托人与司法鉴定机构约定鉴定时限的" "司法鉴定机构" "在约定的时限内完成鉴定"
theorem rule_30a0141263f9_38 (f : Key → Fact) :
    evaluate check_30a0141263f9_38 f = .opposed ↔ Opposed check_30a0141263f9_38 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十四条（节选）　骗取鉴定意见书行为涉嫌犯罪的，应当及时报告公安机关。
条件义务
-/
def check_30a0141263f9_44 : Clause := .duty "骗取鉴定意见书行为涉嫌犯罪的" "" "及时报告公安机关"
theorem rule_30a0141263f9_44 (f : Key → Fact) :
    evaluate check_30a0141263f9_44 f = .opposed ↔ Opposed check_30a0141263f9_44 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十六条（节选）　司法鉴定人确有正当理由不能出庭作证的，应当经人民法院同意。
条件义务
-/
def check_30a0141263f9_46 : Clause := .duty "司法鉴定人确有正当理由不能出庭作证的" "" "经人民法院同意"
theorem rule_30a0141263f9_46 (f : Key → Fact) :
    evaluate check_30a0141263f9_46 f = .opposed ↔ Opposed check_30a0141263f9_46 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十八条（节选）　司法行政部门应当依法受理，并按照规定的时限和要求进行调查处理并答复投诉人。
并列义务
-/
def check_30a0141263f9_58 : Clause := .both "司法行政部门" "依法受理" "按照规定的时限和要求进行调查处理并答复投诉人"
theorem rule_30a0141263f9_58 (f : Key → Fact) :
    evaluate check_30a0141263f9_58 f = .opposed ↔ Opposed check_30a0141263f9_58 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第五条（节选）　代表对所提建议、批评和意见要求保密或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的，交办单位及承办单位应当予以保密。
条件义务
-/
def check_80a74871a5b7_5 : Clause := .duty "代表对所提建议、批评和意见要求保密或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的" "交办单位及承办单位" "予以保密"
theorem rule_80a74871a5b7_5 (f : Key → Fact) :
    evaluate check_80a74871a5b7_5 f = .opposed ↔ Opposed check_80a74871a5b7_5 f :=
  opposed_iff _ _
example : probes check_80a74871a5b7_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十六条（节选）　承办单位答复代表所提问题已经列入近期工作计划或者工作规划的，应当建立答复承诺解决事项台账。
条件义务
-/
def check_80a74871a5b7_26 : Clause := .duty "承办单位答复代表所提问题已经列入近期工作计划或者工作规划的" "" "建立答复承诺解决事项台账"
theorem rule_80a74871a5b7_26 (f : Key → Fact) :
    evaluate check_80a74871a5b7_26 f = .opposed ↔ Opposed check_80a74871a5b7_26 f :=
  opposed_iff _ _
example : probes check_80a74871a5b7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十八条（节选）　代表对办理答复不满意的，应当提出具体的意见或者要求。
条件义务
-/
def check_80a74871a5b7_28 : Clause := .duty "代表对办理答复不满意的" "" "提出具体的意见或者要求"
theorem rule_80a74871a5b7_28 (f : Key → Fact) :
    evaluate check_80a74871a5b7_28 f = .opposed ↔ Opposed check_80a74871a5b7_28 f :=
  opposed_iff _ _
example : probes check_80a74871a5b7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第二十一条（节选）　未经人民代表大会常务委员会依法任免的，不得先行到职、离职和对外公布。
条件禁止
-/
def check_a81b6e60a31f_21 : Clause := .ban "未经人民代表大会常务委员会依法任免的" "" "先行到职、离职和对外公布"
theorem rule_a81b6e60a31f_21 (f : Key → Fact) :
    evaluate check_a81b6e60a31f_21 f = .opposed ↔ Opposed check_a81b6e60a31f_21 f :=
  opposed_iff _ _
example : probes check_a81b6e60a31f_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十七条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_de57a38d7235_27 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_de57a38d7235_27 (f : Key → Fact) :
    evaluate check_de57a38d7235_27 f = .opposed ↔ Opposed check_de57a38d7235_27 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十八条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_de57a38d7235_58 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_de57a38d7235_58 (f : Key → Fact) :
    evaluate check_de57a38d7235_58 f = .opposed ↔ Opposed check_de57a38d7235_58 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第八条（节选）　主管部门能证明其不合理的，应当责令预售人进行修改。
条件义务
-/
def check_104061040fa4_8 : Clause := .duty "主管部门能证明其不合理的" "" "责令预售人进行修改"
theorem rule_104061040fa4_8 (f : Key → Fact) :
    evaluate check_104061040fa4_8 f = .opposed ↔ Opposed check_104061040fa4_8 f :=
  opposed_iff _ _
example : probes check_104061040fa4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十条（节选）　预售人有多个商品房预售项目的，应当分别设立商品房预售款专用账户。
条件义务
-/
def check_104061040fa4_30 : Clause := .duty "预售人有多个商品房预售项目的" "" "分别设立商品房预售款专用账户"
theorem rule_104061040fa4_30 (f : Key → Fact) :
    evaluate check_104061040fa4_30 f = .opposed ↔ Opposed check_104061040fa4_30 f :=
  opposed_iff _ _
example : probes check_104061040fa4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十九条（节选）　广告经营者、发布者明知或者应知广告虚假仍设计、制作、发布的，应当依法承担连带责任。
条件义务
-/
def check_104061040fa4_39 : Clause := .duty "广告经营者、发布者明知或者应知广告虚假仍设计、制作、发布的" "" "依法承担连带责任"
theorem rule_104061040fa4_39 (f : Key → Fact) :
    evaluate check_104061040fa4_39 f = .opposed ↔ Opposed check_104061040fa4_39 f :=
  opposed_iff _ _
example : probes check_104061040fa4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十九条（节选）　转移固体废物出本省行政区域贮存、处置的，应当向省人民政府生态环境主管部门提出申请。
条件义务
-/
def check_1a1749b365d1_29 : Clause := .duty "转移固体废物出本省行政区域贮存、处置的" "" "向省人民政府生态环境主管部门提出申请"
theorem rule_1a1749b365d1_29 (f : Key → Fact) :
    evaluate check_1a1749b365d1_29 f = .opposed ↔ Opposed check_1a1749b365d1_29 f :=
  opposed_iff _ _
example : probes check_1a1749b365d1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第四十条（节选）　实际转移危险废物的种类、重量或者数量、时间等信息与转移联单记载不符的，危险废物运输单位、接受单位不得运输或者接受。
条件禁止
-/
def check_1a1749b365d1_40 : Clause := .ban "实际转移危险废物的种类、重量或者数量、时间等信息与转移联单记载不符的" "危险废物运输单位、接受单位" "运输或者接受"
theorem rule_1a1749b365d1_40 (f : Key → Fact) :
    evaluate check_1a1749b365d1_40 f = .opposed ↔ Opposed check_1a1749b365d1_40 f :=
  opposed_iff _ _
example : probes check_1a1749b365d1_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十九条（节选）　开发农民集体所有荒山、荒地、荒滩的，应当符合农村土地承包管理有关规定。
条件义务
-/
def check_1495b88b4382_19 : Clause := .duty "开发农民集体所有荒山、荒地、荒滩的" "" "符合农村土地承包管理有关规定"
theorem rule_1495b88b4382_19 (f : Key → Fact) :
    evaluate check_1495b88b4382_19 f = .opposed ↔ Opposed check_1495b88b4382_19 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十一条（节选）　因挖损、塌陷、压占等造成土地破坏的，用地单位和个人应当按照国家和省有关规定负责复垦。
条件义务
-/
def check_1495b88b4382_21 : Clause := .duty "因挖损、塌陷、压占等造成土地破坏的" "用地单位和个人" "按照国家和省有关规定负责复垦"
theorem rule_1495b88b4382_21 (f : Key → Fact) :
    evaluate check_1495b88b4382_21 f = .opposed ↔ Opposed check_1495b88b4382_21 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十四条（节选）　农用地转用、征收土地依法由省人民政府批准或者审核上报的，应当先经地级以上市人民政府审核。
条件义务
-/
def check_1495b88b4382_24 : Clause := .duty "农用地转用、征收土地依法由省人民政府批准或者审核上报的" "" "先经地级以上市人民政府审核"
theorem rule_1495b88b4382_24 (f : Key → Fact) :
    evaluate check_1495b88b4382_24 f = .opposed ↔ Opposed check_1495b88b4382_24 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十六条（节选）　涉及成片开发建设需要征收土地的，应当编制土地征收成片开发方案。
条件义务
-/
def check_1495b88b4382_26 : Clause := .duty "涉及成片开发建设需要征收土地的" "" "编制土地征收成片开发方案"
theorem rule_1495b88b4382_26 (f : Key → Fact) :
    evaluate check_1495b88b4382_26 f = .opposed ↔ Opposed check_1495b88b4382_26 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十三条（节选）　有关费用未足额预存到专门账户的，不得批准征收土地。
条件禁止
-/
def check_1495b88b4382_33 : Clause := .ban "有关费用未足额预存到专门账户的" "" "批准征收土地"
theorem rule_1495b88b4382_33 (f : Key → Fact) :
    evaluate check_1495b88b4382_33 f = .opposed ↔ Opposed check_1495b88b4382_33 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十条（节选）　采取先租赁后出让方式供应的，应当符合国家规定的条件。
条件义务
-/
def check_1495b88b4382_40 : Clause := .duty "采取先租赁后出让方式供应的" "" "符合国家规定的条件"
theorem rule_1495b88b4382_40 (f : Key → Fact) :
    evaluate check_1495b88b4382_40 f = .opposed ↔ Opposed check_1495b88b4382_40 f :=
  opposed_iff _ _
example : probes check_1495b88b4382_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十七条（节选）　建设单位申办建设用地手续和商品房预售证、房地产证及门牌涉及地名命名、更名的，应当向国土、规划、房管、公安部门提交标准地名批准文件。
条件义务
-/
def check_de589094c9ee_27 : Clause := .duty "建设单位申办建设用地手续和商品房预售证、房地产证及门牌涉及地名命名、更名的" "" "向国土、规划、房管、公安部门提交标准地名批准文件"
theorem rule_de589094c9ee_27 (f : Key → Fact) :
    evaluate check_de589094c9ee_27 f = .opposed ↔ Opposed check_de589094c9ee_27 f :=
  opposed_iff _ _
example : probes check_de589094c9ee_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a9ef6a47ad76_42 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a9ef6a47ad76_42 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_42 f = .opposed ↔ Opposed check_a9ef6a47ad76_42 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a9ef6a47ad76_50 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a9ef6a47ad76_50 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_50 f = .opposed ↔ Opposed check_a9ef6a47ad76_50 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_a9ef6a47ad76_68 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_a9ef6a47ad76_68 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_68 f = .opposed ↔ Opposed check_a9ef6a47ad76_68 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十五条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_a9ef6a47ad76_115 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_a9ef6a47ad76_115 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_115 f = .opposed ↔ Opposed check_a9ef6a47ad76_115 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_115 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十条（节选）　地级以上市、县级人民政府应当根据城乡生活垃圾管理资金需求落实生活垃圾管理经费，并纳入本级政府财政预算。
并列义务
-/
def check_f58a6e422c0b_40 : Clause := .both "地级以上市、县级人民政府" "根据城乡生活垃圾管理资金需求落实生活垃圾管理经费" "纳入本级政府财政预算"
theorem rule_f58a6e422c0b_40 (f : Key → Fact) :
    evaluate check_f58a6e422c0b_40 f = .opposed ↔ Opposed check_f58a6e422c0b_40 f :=
  opposed_iff _ _
example : probes check_f58a6e422c0b_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十六条（节选）　需要编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_af315c3996bd_36 : Clause := .duty "需要编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_af315c3996bd_36 (f : Key → Fact) :
    evaluate check_af315c3996bd_36 f = .opposed ↔ Opposed check_af315c3996bd_36 f :=
  opposed_iff _ _
example : probes check_af315c3996bd_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四十条（节选）　在城市、镇规划区范围内进行建筑物、构筑物、道路、桥梁和管线等工程建设的，建设单位或者个人应当向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_af315c3996bd_40 : Clause := .duty "在城市、镇规划区范围内进行建筑物、构筑物、道路、桥梁和管线等工程建设的" "建设单位或者个人" "向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府申请办理建设工程规划许可证"
theorem rule_af315c3996bd_40 (f : Key → Fact) :
    evaluate check_af315c3996bd_40 f = .opposed ↔ Opposed check_af315c3996bd_40 f :=
  opposed_iff _ _
example : probes check_af315c3996bd_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四十三条（节选）　涉及需变更建设用地规划许可的，应当先申请变更建设用地规划许可。
条件义务
-/
def check_af315c3996bd_43 : Clause := .duty "涉及需变更建设用地规划许可的" "" "先申请变更建设用地规划许可"
theorem rule_af315c3996bd_43 (f : Key → Fact) :
    evaluate check_af315c3996bd_43 f = .opposed ↔ Opposed check_af315c3996bd_43 f :=
  opposed_iff _ _
example : probes check_af315c3996bd_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第七十四条（节选）　因撤销行政许可或者批准决定给当事人合法权益造成损失的，违法作出行政许可或者批准决定的机关应当依法给予赔偿。
条件义务
-/
def check_af315c3996bd_74 : Clause := .duty "因撤销行政许可或者批准决定给当事人合法权益造成损失的" "违法作出行政许可或者批准决定的机关" "依法给予赔偿"
theorem rule_af315c3996bd_74 (f : Key → Fact) :
    evaluate check_af315c3996bd_74 f = .opposed ↔ Opposed check_af315c3996bd_74 f :=
  opposed_iff _ _
example : probes check_af315c3996bd_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十二条（节选）　城市绿化建设使用名录外树种的，所在地城市绿化主管部门应当组织专家论证。
条件义务
-/
def check_1048d414593e_12 : Clause := .duty "城市绿化建设使用名录外树种的" "所在地城市绿化主管部门" "组织专家论证"
theorem rule_1048d414593e_12 (f : Key → Fact) :
    evaluate check_1048d414593e_12 f = .opposed ↔ Opposed check_1048d414593e_12 f :=
  opposed_iff _ _
example : probes check_1048d414593e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十一条（节选）　签订、变更、终止租赁合同的，当事人应当向县以上住房城乡建设主管部门或者其派出机构进行登记。
条件义务
-/
def check_82befb60cb79_11 : Clause := .duty "签订、变更、终止租赁合同的" "当事人" "向县以上住房城乡建设主管部门或者其派出机构进行登记"
theorem rule_82befb60cb79_11 (f : Key → Fact) :
    evaluate check_82befb60cb79_11 f = .opposed ↔ Opposed check_82befb60cb79_11 f :=
  opposed_iff _ _
example : probes check_82befb60cb79_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十九条（节选）　承租人未经出租人同意而逾期不迁出造成出租人损失的，应当承担赔偿责任。
条件义务
-/
def check_82befb60cb79_19 : Clause := .duty "承租人未经出租人同意而逾期不迁出造成出租人损失的" "" "承担赔偿责任"
theorem rule_82befb60cb79_19 (f : Key → Fact) :
    evaluate check_82befb60cb79_19 f = .opposed ↔ Opposed check_82befb60cb79_19 f :=
  opposed_iff _ _
example : probes check_82befb60cb79_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第四条（节选）　外商投资企业、来料加工企业需要使用直通港澳自货自运厂车的，应当办理行政许可。
条件义务
-/
def check_2be31e462720_4 : Clause := .duty "外商投资企业、来料加工企业需要使用直通港澳自货自运厂车的" "" "办理行政许可"
theorem rule_2be31e462720_4 (f : Key → Fact) :
    evaluate check_2be31e462720_4 f = .opposed ↔ Opposed check_2be31e462720_4 f :=
  opposed_iff _ _
example : probes check_2be31e462720_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十条（节选）　社会保险费征收机构应当依法按时足额征收失业保险费，并提供失业保险缴费记录供用人单位和职工免费查询。
并列义务
-/
def check_9a248f14b8e5_10 : Clause := .both "社会保险费征收机构" "依法按时足额征收失业保险费" "提供失业保险缴费记录供用人单位和职工免费查询"
theorem rule_9a248f14b8e5_10 (f : Key → Fact) :
    evaluate check_9a248f14b8e5_10 f = .opposed ↔ Opposed check_9a248f14b8e5_10 f :=
  opposed_iff _ _
example : probes check_9a248f14b8e5_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第三十三条（节选）　失业人员有停止享受失业保险待遇情形的，应当及时告知社会保险经办机构。
条件义务
-/
def check_9a248f14b8e5_33 : Clause := .duty "失业人员有停止享受失业保险待遇情形的" "" "及时告知社会保险经办机构"
theorem rule_9a248f14b8e5_33 (f : Key → Fact) :
    evaluate check_9a248f14b8e5_33 f = .opposed ↔ Opposed check_9a248f14b8e5_33 f :=
  opposed_iff _ _
example : probes check_9a248f14b8e5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十条（节选）　学生监护人或者监护人委托的人在中小学校、幼儿园放学前将学生、幼儿带离学校的，监护人应当告知学校并征得学校同意。
条件义务
-/
def check_1f6be3fb7d81_20 : Clause := .duty "学生监护人或者监护人委托的人在中小学校、幼儿园放学前将学生、幼儿带离学校的" "监护人" "告知学校并征得学校同意"
theorem rule_1f6be3fb7d81_20 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_20 f = .opposed ↔ Opposed check_1f6be3fb7d81_20 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十五条（节选）　学校组织学生校外集体活动的，应当制定安全方案、应急预案。
条件义务
-/
def check_1f6be3fb7d81_25 : Clause := .duty "学校组织学生校外集体活动的" "" "制定安全方案、应急预案"
theorem rule_1f6be3fb7d81_25 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_25 f = .opposed ↔ Opposed check_1f6be3fb7d81_25 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第三十条（节选）　教职工患有精神疾病、传染性疾病或者其他可能影响学生身心健康的疾病的，学校应当安排其离岗治疗。
条件义务
-/
def check_1f6be3fb7d81_30 : Clause := .duty "教职工患有精神疾病、传染性疾病或者其他可能影响学生身心健康的疾病的" "学校" "安排其离岗治疗"
theorem rule_1f6be3fb7d81_30 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_30 f = .opposed ↔ Opposed check_1f6be3fb7d81_30 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十六条（节选）　学校组织学生到生产经营等单位实习的，应当在实习前对实习学生进行安全教育。
条件义务
-/
def check_1f6be3fb7d81_46 : Clause := .duty "学校组织学生到生产经营等单位实习的" "" "在实习前对实习学生进行安全教育"
theorem rule_1f6be3fb7d81_46 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_46 f = .opposed ↔ Opposed check_1f6be3fb7d81_46 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第十九条（节选）　符合寺观教堂设立条件的，不得申请设立和登记为其他固定宗教活动处所。
条件禁止
-/
def check_64a6d65d61f0_19 : Clause := .ban "符合寺观教堂设立条件的" "" "申请设立和登记为其他固定宗教活动处所"
theorem rule_64a6d65d61f0_19 (f : Key → Fact) :
    evaluate check_64a6d65d61f0_19 f = .opposed ↔ Opposed check_64a6d65d61f0_19 f :=
  opposed_iff _ _
example : probes check_64a6d65d61f0_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十条（节选）　现职国家机关工作人员担任人民调解员的，应当以非国家机关工作人员的身份调解纠纷。
条件义务
-/
def check_7bba3c8420ee_20 : Clause := .duty "现职国家机关工作人员担任人民调解员的" "" "以非国家机关工作人员的身份调解纠纷"
theorem rule_7bba3c8420ee_20 (f : Key → Fact) :
    evaluate check_7bba3c8420ee_20 f = .opposed ↔ Opposed check_7bba3c8420ee_20 f :=
  opposed_iff _ _
example : probes check_7bba3c8420ee_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十九条（节选）　当事人选择其他人民调解委员会调解的，应当征得被申请的人民调解委员会同意。
条件义务
-/
def check_7bba3c8420ee_29 : Clause := .duty "当事人选择其他人民调解委员会调解的" "" "征得被申请的人民调解委员会同意"
theorem rule_7bba3c8420ee_29 (f : Key → Fact) :
    evaluate check_7bba3c8420ee_29 f = .opposed ↔ Opposed check_7bba3c8420ee_29 f :=
  opposed_iff _ _
example : probes check_7bba3c8420ee_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十九条（节选）　基层人民法院、公安机关或者其他国家机关移送或者委托人民调解委员会调解纠纷的，应当给予接受移送或者委托的人民调解委员会必要的指导和支持。
条件义务
-/
def check_7bba3c8420ee_49 : Clause := .duty "基层人民法院、公安机关或者其他国家机关移送或者委托人民调解委员会调解纠纷的" "" "给予接受移送或者委托的人民调解委员会必要的指导和支持"
theorem rule_7bba3c8420ee_49 (f : Key → Fact) :
    evaluate check_7bba3c8420ee_49 f = .opposed ↔ Opposed check_7bba3c8420ee_49 f :=
  opposed_iff _ _
example : probes check_7bba3c8420ee_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十二条（节选）　人民防空工程经验收不合格的，必须按国家规定的防护标准和质量标准进行补救。
条件义务
-/
def check_310e80837642_12 : Clause := .duty "人民防空工程经验收不合格的" "" "按国家规定的防护标准和质量标准进行补救"
theorem rule_310e80837642_12 (f : Key → Fact) :
    evaluate check_310e80837642_12 f = .opposed ↔ Opposed check_310e80837642_12 f :=
  opposed_iff _ _
example : probes check_310e80837642_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十八条（节选）　省人民政府采取上述干预措施的，应当报国务院备案。
条件义务
-/
def check_a286ee24b324_28 : Clause := .duty "省人民政府采取上述干预措施的" "" "报国务院备案"
theorem rule_a286ee24b324_28 (f : Key → Fact) :
    evaluate check_a286ee24b324_28 f = .opposed ↔ Opposed check_a286ee24b324_28 f :=
  opposed_iff _ _
example : probes check_a286ee24b324_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十八条（节选）　被约见的有关国家机关应当及时对代表建议、批评和意见进行研究处理，并自约见之日起三个月内将有关处理情况答复代表。
并列义务
-/
def check_50cc24033005_18 : Clause := .both "被约见的有关国家机关" "及时对代表建议、批评和意见进行研究处理" "自约见之日起三个月内将有关处理情况答复代表"
theorem rule_50cc24033005_18 (f : Key → Fact) :
    evaluate check_50cc24033005_18 f = .opposed ↔ Opposed check_50cc24033005_18 f :=
  opposed_iff _ _
example : probes check_50cc24033005_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十八条（节选）　县级以上的地方各级人民代表大会代表因为是现行犯被拘留的，执行机关应当在二十四小时内向代表本级人民代表大会主席团或者常务委员会书面报告。
条件义务
-/
def check_50cc24033005_28 : Clause := .duty "县级以上的地方各级人民代表大会代表因为是现行犯被拘留的" "执行机关" "在二十四小时内向代表本级人民代表大会主席团或者常务委员会书面报告"
theorem rule_50cc24033005_28 (f : Key → Fact) :
    evaluate check_50cc24033005_28 f = .opposed ↔ Opposed check_50cc24033005_28 f :=
  opposed_iff _ _
example : probes check_50cc24033005_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十七条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表或者乡、民族乡、镇的人民代表大会代表在任期内迁出或者调离本行政区域的，应当书面报告本级人民代表大会常务委员会或者本级人民代表大会主席团。
条件义务
-/
def check_50cc24033005_37 : Clause := .duty "县、自治县、不设区的市、市辖区的人民代表大会代表或者乡、民族乡、镇的人民代表大会代表在任期内迁出或者调离本行政区域的" "" "书面报告本级人民代表大会常务委员会或者本级人民代表大会主席团"
theorem rule_50cc24033005_37 (f : Key → Fact) :
    evaluate check_50cc24033005_37 f = .opposed ↔ Opposed check_50cc24033005_37 f :=
  opposed_iff _ _
example : probes check_50cc24033005_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第二十三条（节选）　违反本办法第十条规定的，应当按照《中华人民共和国招标投标法》的相关规定处理。
条件义务
-/
def check_1cd413525f61_23 : Clause := .duty "违反本办法第十条规定的" "" "按照《中华人民共和国招标投标法》的相关规定处理"
theorem rule_1cd413525f61_23 (f : Key → Fact) :
    evaluate check_1cd413525f61_23 f = .opposed ↔ Opposed check_1cd413525f61_23 f :=
  opposed_iff _ _
example : probes check_1cd413525f61_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第二十六条（节选）　违反本办法第十四条规定的，监督检查部门应当按《反不正当竞争法》第二十三条的规定处理。
条件义务
-/
def check_1cd413525f61_26 : Clause := .duty "违反本办法第十四条规定的" "监督检查部门" "按《反不正当竞争法》第二十三条的规定处理"
theorem rule_1cd413525f61_26 (f : Key → Fact) :
    evaluate check_1cd413525f61_26 f = .opposed ↔ Opposed check_1cd413525f61_26 f :=
  opposed_iff _ _
example : probes check_1cd413525f61_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_ba712d508c39_4 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_ba712d508c39_4 (f : Key → Fact) :
    evaluate check_ba712d508c39_4 f = .opposed ↔ Opposed check_ba712d508c39_4 f :=
  opposed_iff _ _
example : probes check_ba712d508c39_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十九条（节选）　未成年受害人有其他监护人的，应当通知其到场。
条件义务
-/
def check_ba712d508c39_29 : Clause := .duty "未成年受害人有其他监护人的" "" "通知其到场"
theorem rule_ba712d508c39_29 (f : Key → Fact) :
    evaluate check_ba712d508c39_29 f = .opposed ↔ Opposed check_ba712d508c39_29 f :=
  opposed_iff _ _
example : probes check_ba712d508c39_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十条（节选）　家庭暴力受害人请求出具医学诊断证明的，医疗机构应当提供。
条件义务
-/
def check_ba712d508c39_30 : Clause := .duty "家庭暴力受害人请求出具医学诊断证明的" "医疗机构" "提供"
theorem rule_ba712d508c39_30 (f : Key → Fact) :
    evaluate check_ba712d508c39_30 f = .opposed ↔ Opposed check_ba712d508c39_30 f :=
  opposed_iff _ _
example : probes check_ba712d508c39_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十三条（节选）　居民委员会、村民委员会发现被申请人违反人身安全保护令的，应当及时向人民法院报告。
条件义务
-/
def check_ba712d508c39_33 : Clause := .duty "居民委员会、村民委员会发现被申请人违反人身安全保护令的" "" "及时向人民法院报告"
theorem rule_ba712d508c39_33 (f : Key → Fact) :
    evaluate check_ba712d508c39_33 f = .opposed ↔ Opposed check_ba712d508c39_33 f :=
  opposed_iff _ _
example : probes check_ba712d508c39_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十五条（节选）　对符合国家和本省法律援助有关规定的家庭暴力受害人申请司法鉴定的，司法鉴定机构应当依法减免司法鉴定费用。
条件义务
-/
def check_ba712d508c39_45 : Clause := .duty "对符合国家和本省法律援助有关规定的家庭暴力受害人申请司法鉴定的" "司法鉴定机构" "依法减免司法鉴定费用"
theorem rule_ba712d508c39_45 (f : Key → Fact) :
    evaluate check_ba712d508c39_45 f = .opposed ↔ Opposed check_ba712d508c39_45 f :=
  opposed_iff _ _
example : probes check_ba712d508c39_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十二条（节选）　各级妇女联合会及其团体会员向国家机关、群团组织、企业事业单位推荐女领导干部的，有关部门和单位应当重视其推荐意见。
条件义务
-/
def check_085a7ebd5578_12 : Clause := .duty "各级妇女联合会及其团体会员向国家机关、群团组织、企业事业单位推荐女领导干部的" "有关部门和单位" "重视其推荐意见"
theorem rule_085a7ebd5578_12 (f : Key → Fact) :
    evaluate check_085a7ebd5578_12 f = .opposed ↔ Opposed check_085a7ebd5578_12 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十八条（节选）　婚姻登记机构、医疗机构等单位及其工作人员在工作中发现疑似被拐卖、绑架、非法拘禁或者以其他非法手段剥夺、限制人身自由的妇女的，应当及时向公安机关报告。
条件义务
-/
def check_085a7ebd5578_18 : Clause := .duty "婚姻登记机构、医疗机构等单位及其工作人员在工作中发现疑似被拐卖、绑架、非法拘禁或者以其他非法手段剥夺、限制人身自由的妇女的" "" "及时向公安机关报告"
theorem rule_085a7ebd5578_18 (f : Key → Fact) :
    evaluate check_085a7ebd5578_18 f = .opposed ↔ Opposed check_085a7ebd5578_18 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十六条（节选）　用人单位在女职工孕期、产期、哺乳期变更其工作岗位的，应当与女职工协商一致。
条件义务
-/
def check_085a7ebd5578_36 : Clause := .duty "用人单位在女职工孕期、产期、哺乳期变更其工作岗位的" "" "与女职工协商一致"
theorem rule_085a7ebd5578_36 (f : Key → Fact) :
    evaluate check_085a7ebd5578_36 f = .opposed ↔ Opposed check_085a7ebd5578_36 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十五条（节选）　乡镇人民政府、街道办事处或者县级人民政府农业农村主管部门对农村集体经济组织章程或者农村集体经济组织成员大会、成员代表大会所作的决定违反本办法或者其他法律法规规定的，应当责令限期改正。
条件义务
-/
def check_085a7ebd5578_55 : Clause := .duty "乡镇人民政府、街道办事处或者县级人民政府农业农村主管部门对农村集体经济组织章程或者农村集体经济组织成员大会、成员代表大会所作的决定违反本办法或者其他法律法规规定的" "" "责令限期改正"
theorem rule_085a7ebd5578_55 (f : Key → Fact) :
    evaluate check_085a7ebd5578_55 f = .opposed ↔ Opposed check_085a7ebd5578_55 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第十八条（节选）　申领社会保险补贴、岗位补贴的，应当向参保地人力资源和社会保障主管部门提出申请。
条件义务
-/
def check_2445601d2c54_18 : Clause := .duty "申领社会保险补贴、岗位补贴的" "" "向参保地人力资源和社会保障主管部门提出申请"
theorem rule_2445601d2c54_18 (f : Key → Fact) :
    evaluate check_2445601d2c54_18 f = .opposed ↔ Opposed check_2445601d2c54_18 f :=
  opposed_iff _ _
example : probes check_2445601d2c54_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十四条（节选）　用人单位单方面解除职工劳动合同的，应当事先将理由书面通知工会。
条件义务
-/
def check_9aa041a76dfb_24 : Clause := .duty "用人单位单方面解除职工劳动合同的" "" "事先将理由书面通知工会"
theorem rule_9aa041a76dfb_24 (f : Key → Fact) :
    evaluate check_9aa041a76dfb_24 f = .opposed ↔ Opposed check_9aa041a76dfb_24 f :=
  opposed_iff _ _
example : probes check_9aa041a76dfb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十二条（节选）　政府财政部门应当将由财政拨款的机关、事业单位的工会经费列入年度财政预算，并按月及时足额直接划拨本级地方总工会。
并列义务
-/
def check_9aa041a76dfb_32 : Clause := .both "政府财政部门" "将由财政拨款的机关、事业单位的工会经费列入年度财政预算" "按月及时足额直接划拨本级地方总工会"
theorem rule_9aa041a76dfb_32 (f : Key → Fact) :
    evaluate check_9aa041a76dfb_32 f = .opposed ↔ Opposed check_9aa041a76dfb_32 f :=
  opposed_iff _ _
example : probes check_9aa041a76dfb_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十一条（节选）　经审查决定不予调取的，应当书面说明理由。
条件义务
-/
def check_3f7309f9e04f_31 : Clause := .duty "经审查决定不予调取的" "" "书面说明理由"
theorem rule_3f7309f9e04f_31 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_31 f = .opposed ↔ Opposed check_3f7309f9e04f_31 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十二条（节选）　受理案件的人民法院经审查认为该证据对查明案件事实或者采取执行措施有重要影响和帮助的，应当签发协助调查函。
条件义务
-/
def check_3f7309f9e04f_32 : Clause := .duty "受理案件的人民法院经审查认为该证据对查明案件事实或者采取执行措施有重要影响和帮助的" "" "签发协助调查函"
theorem rule_3f7309f9e04f_32 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_32 f = .opposed ↔ Opposed check_3f7309f9e04f_32 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十六条（节选）　人民法院的裁判文书对于律师提出的代理或者辩护意见未予采纳的，应当说明理由。
条件义务
-/
def check_3f7309f9e04f_36 : Clause := .duty "人民法院的裁判文书对于律师提出的代理或者辩护意见未予采纳的" "" "说明理由"
theorem rule_3f7309f9e04f_36 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_36 f = .opposed ↔ Opposed check_3f7309f9e04f_36 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十七条（节选）　律师因正当理由申请变更开庭日期的，应当提供相关证据。
条件义务
-/
def check_3f7309f9e04f_37 : Clause := .duty "律师因正当理由申请变更开庭日期的" "" "提供相关证据"
theorem rule_3f7309f9e04f_37 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_37 f = .opposed ↔ Opposed check_3f7309f9e04f_37 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十二条（节选）　司法行政部门、律师协会调查核实律师权益受侵犯或者律师违纪情况的，有关单位或者个人应当予以配合和协助。
条件义务
-/
def check_3f7309f9e04f_42 : Clause := .duty "司法行政部门、律师协会调查核实律师权益受侵犯或者律师违纪情况的" "有关单位或者个人" "予以配合和协助"
theorem rule_3f7309f9e04f_42 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_42 f = .opposed ↔ Opposed check_3f7309f9e04f_42 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第九条（节选）　上级人民政府应当对下级人民政府发展循环经济的状况定期进行考核，并将其结果作为对下级人民政府及其负责人考核评价的内容。
并列义务
-/
def check_c16cb11b4deb_9 : Clause := .both "上级人民政府" "对下级人民政府发展循环经济的状况定期进行考核" "将其结果作为对下级人民政府及其负责人考核评价的内容"
theorem rule_c16cb11b4deb_9 (f : Key → Fact) :
    evaluate check_c16cb11b4deb_9 f = .opposed ↔ Opposed check_c16cb11b4deb_9 f :=
  opposed_iff _ _
example : probes check_c16cb11b4deb_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十一条（节选）　新建、扩建和改建项目涉及淘汰名录的设备、技术、工艺、材料和产品的，有关行政主管部门不得办理审批、核准等相关手续。
条件禁止
-/
def check_c16cb11b4deb_21 : Clause := .ban "新建、扩建和改建项目涉及淘汰名录的设备、技术、工艺、材料和产品的" "有关行政主管部门" "办理审批、核准等相关手续"
theorem rule_c16cb11b4deb_21 (f : Key → Fact) :
    evaluate check_c16cb11b4deb_21 f = .opposed ↔ Opposed check_c16cb11b4deb_21 f :=
  opposed_iff _ _
example : probes check_c16cb11b4deb_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十三条（节选）　超过限额标准的，必须削减产量或者进行技术改造。
条件义务
-/
def check_c16cb11b4deb_23 : Clause := .duty "超过限额标准的" "" "削减产量或者进行技术改造"
theorem rule_c16cb11b4deb_23 (f : Key → Fact) :
    evaluate check_c16cb11b4deb_23 f = .opposed ↔ Opposed check_c16cb11b4deb_23 f :=
  opposed_iff _ _
example : probes check_c16cb11b4deb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十四条（节选）　产品因不当处置可能污染环境或者危害人体健康的，企业应当在产品或者包装物的显著位置标明最终使用后的处置方法等信息。
条件义务
-/
def check_c16cb11b4deb_34 : Clause := .duty "产品因不当处置可能污染环境或者危害人体健康的" "企业" "在产品或者包装物的显著位置标明最终使用后的处置方法等信息"
theorem rule_c16cb11b4deb_34 (f : Key → Fact) :
    evaluate check_c16cb11b4deb_34 f = .opposed ↔ Opposed check_c16cb11b4deb_34 f :=
  opposed_iff _ _
example : probes check_c16cb11b4deb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四十四条（节选）　使用财政性资金进行政府采购的，应当优先采购经有关部门认定的节能、节水、节材产品、资源综合利用产品、清洁生产企业标志产品、环境标志产品和再生产品。
条件义务
-/
def check_c16cb11b4deb_44 : Clause := .duty "使用财政性资金进行政府采购的" "" "优先采购经有关部门认定的节能、节水、节材产品、资源综合利用产品、清洁生产企业标志产品、环境标志产品和再生产品"
theorem rule_c16cb11b4deb_44 (f : Key → Fact) :
    evaluate check_c16cb11b4deb_44 f = .opposed ↔ Opposed check_c16cb11b4deb_44 f :=
  opposed_iff _ _
example : probes check_c16cb11b4deb_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十三条（节选）　招标人通过补充招标文件增加、删除、修改否决投标条款的，应当在补充招标文件中集中载明调整后完整的否决投标条款。
条件义务
-/
def check_5a53884468f0_13 : Clause := .duty "招标人通过补充招标文件增加、删除、修改否决投标条款的" "" "在补充招标文件中集中载明调整后完整的否决投标条款"
theorem rule_5a53884468f0_13 (f : Key → Fact) :
    evaluate check_5a53884468f0_13 f = .opposed ↔ Opposed check_5a53884468f0_13 f :=
  opposed_iff _ _
example : probes check_5a53884468f0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十四条（节选）　对资格预审文件、招标文件规定的评标标准、评标方法、资格审查条款、否决投标条款的理解发生争议的，应当按照通常理解予以解释。
条件义务
-/
def check_5a53884468f0_14 : Clause := .duty "对资格预审文件、招标文件规定的评标标准、评标方法、资格审查条款、否决投标条款的理解发生争议的" "" "按照通常理解予以解释"
theorem rule_5a53884468f0_14 (f : Key → Fact) :
    evaluate check_5a53884468f0_14 f = .opposed ↔ Opposed check_5a53884468f0_14 f :=
  opposed_iff _ _
example : probes check_5a53884468f0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十九条（节选）　利用纪念建筑物、古建筑、近代现代代表性建筑物等不可移动文物的，不得从事可能危及文物安全及破坏文物历史风貌的活动。
条件禁止
-/
def check_796684305ebc_19 : Clause := .ban "利用纪念建筑物、古建筑、近代现代代表性建筑物等不可移动文物的" "" "从事可能危及文物安全及破坏文物历史风貌的活动"
theorem rule_796684305ebc_19 (f : Key → Fact) :
    evaluate check_796684305ebc_19 f = .opposed ↔ Opposed check_796684305ebc_19 f :=
  opposed_iff _ _
example : probes check_796684305ebc_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十四条（节选）　国有尚未核定公布为文物保护单位的不可移动文物变更管理体制或者隶属关系的，应当报告县级文物行政主管部门。
条件义务
-/
def check_796684305ebc_24 : Clause := .duty "国有尚未核定公布为文物保护单位的不可移动文物变更管理体制或者隶属关系的" "" "报告县级文物行政主管部门"
theorem rule_796684305ebc_24 (f : Key → Fact) :
    evaluate check_796684305ebc_24 f = .opposed ↔ Opposed check_796684305ebc_24 f :=
  opposed_iff _ _
example : probes check_796684305ebc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十二条（节选）　达不到规定比例的，应当按照上一年度用人单位安排残疾人就业实际差额人数和本单位在职职工年平均工资之积计算缴纳残疾人就业保障金。
条件义务
-/
def check_effc2d126e0f_32 : Clause := .duty "达不到规定比例的" "" "按照上一年度用人单位安排残疾人就业实际差额人数和本单位在职职工年平均工资之积计算缴纳残疾人就业保障金"
theorem rule_effc2d126e0f_32 (f : Key → Fact) :
    evaluate check_effc2d126e0f_32 f = .opposed ↔ Opposed check_effc2d126e0f_32 f :=
  opposed_iff _ _
example : probes check_effc2d126e0f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十三条（节选）　发现用人单位申报不实、少缴纳保障金的，征收机关应当催报并追缴保障金。
条件义务
-/
def check_effc2d126e0f_33 : Clause := .duty "发现用人单位申报不实、少缴纳保障金的" "征收机关" "催报并追缴保障金"
theorem rule_effc2d126e0f_33 (f : Key → Fact) :
    evaluate check_effc2d126e0f_33 f = .opposed ↔ Opposed check_effc2d126e0f_33 f :=
  opposed_iff _ _
example : probes check_effc2d126e0f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十四条（节选）　以劳务派遣形式用工的，应当由派遣单位履行按比例安排残疾人就业或者缴纳残疾人就业保障金的义务。
条件义务
-/
def check_effc2d126e0f_34 : Clause := .duty "以劳务派遣形式用工的" "" "由派遣单位履行按比例安排残疾人就业或者缴纳残疾人就业保障金的义务"
theorem rule_effc2d126e0f_34 (f : Key → Fact) :
    evaluate check_effc2d126e0f_34 f = .opposed ↔ Opposed check_effc2d126e0f_34 f :=
  opposed_iff _ _
example : probes check_effc2d126e0f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十三条（节选）　县级人民政府委托本行政区域民办学校承担义务教育任务的，应当与学校签订委托协议并拨付相应的教育经费。
条件义务
-/
def check_3af66db4b8d8_33 : Clause := .duty "县级人民政府委托本行政区域民办学校承担义务教育任务的" "" "与学校签订委托协议并拨付相应的教育经费"
theorem rule_3af66db4b8d8_33 (f : Key → Fact) :
    evaluate check_3af66db4b8d8_33 f = .opposed ↔ Opposed check_3af66db4b8d8_33 f :=
  opposed_iff _ _
example : probes check_3af66db4b8d8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十七条（节选）　民办学校对贫困学生有减免收费或其他资助的，应当在招生简章中明示。
条件义务
-/
def check_3af66db4b8d8_37 : Clause := .duty "民办学校对贫困学生有减免收费或其他资助的" "" "在招生简章中明示"
theorem rule_3af66db4b8d8_37 (f : Key → Fact) :
    evaluate check_3af66db4b8d8_37 f = .opposed ↔ Opposed check_3af66db4b8d8_37 f :=
  opposed_iff _ _
example : probes check_3af66db4b8d8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十一条（节选）　利用取水工程或者设施直接从江河、湖泊、水库或者地下取用水资源的，应当向审批机关申请领取取水许可证。
条件义务
-/
def check_f60d1610963a_21 : Clause := .duty "利用取水工程或者设施直接从江河、湖泊、水库或者地下取用水资源的" "" "向审批机关申请领取取水许可证"
theorem rule_f60d1610963a_21 (f : Key → Fact) :
    evaluate check_f60d1610963a_21 f = .opposed ↔ Opposed check_f60d1610963a_21 f :=
  opposed_iff _ _
example : probes check_f60d1610963a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十八条（节选）　有标明发车时间、班次的，必须按时发车。
条件义务
-/
def check_4b7ae1f89117_18 : Clause := .duty "有标明发车时间、班次的" "" "按时发车"
theorem rule_4b7ae1f89117_18 (f : Key → Fact) :
    evaluate check_4b7ae1f89117_18 f = .opposed ↔ Opposed check_4b7ae1f89117_18 f :=
  opposed_iff _ _
example : probes check_4b7ae1f89117_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
