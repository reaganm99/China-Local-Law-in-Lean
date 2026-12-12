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

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十五条（节选）　人民法院经审查后认为符合规定的，应当予以支持。
条件义务
-/
def check_30f6a0731878_35 : Clause := .duty "人民法院经审查后认为符合规定的" "" "予以支持"
theorem rule_30f6a0731878_35 (f : Key → Fact) :
    evaluate check_30f6a0731878_35 f = .opposed ↔ Opposed check_30f6a0731878_35 f :=
  opposed_iff _ _
example : probes check_30f6a0731878_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十一条（节选）　申请登记的材料在香港、澳门、台湾地区或者中华人民共和国领域外形成的，申请人应当按照规定办理公证、认证或者法律规定的证明手续。
条件义务
-/
def check_7def60b050f4_11 : Clause := .duty "申请登记的材料在香港、澳门、台湾地区或者中华人民共和国领域外形成的" "申请人" "按照规定办理公证、认证或者法律规定的证明手续"
theorem rule_7def60b050f4_11 (f : Key → Fact) :
    evaluate check_7def60b050f4_11 f = .opposed ↔ Opposed check_7def60b050f4_11 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十七条（节选）　地下建筑物、构筑物属于人民防空工程的，应当在不动产登记簿中予以注明。
条件义务
-/
def check_7def60b050f4_17 : Clause := .duty "地下建筑物、构筑物属于人民防空工程的" "" "在不动产登记簿中予以注明"
theorem rule_7def60b050f4_17 (f : Key → Fact) :
    evaluate check_7def60b050f4_17 f = .opposed ↔ Opposed check_7def60b050f4_17 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十一条（节选）　不动产登记机构应当网上办理，并在完成登记后向申请人核发不动产权属证书。
并列义务
-/
def check_7def60b050f4_21 : Clause := .both "不动产登记机构" "网上办理" "在完成登记后向申请人核发不动产权属证书"
theorem rule_7def60b050f4_21 (f : Key → Fact) :
    evaluate check_7def60b050f4_21 f = .opposed ↔ Opposed check_7def60b050f4_21 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十二条（节选）　因不动产分割申请办理变更登记的，不动产登记机构应当按照国家、省、市的有关规定办理。
条件义务
-/
def check_7def60b050f4_22 : Clause := .duty "因不动产分割申请办理变更登记的" "不动产登记机构" "按照国家、省、市的有关规定办理"
theorem rule_7def60b050f4_22 (f : Key → Fact) :
    evaluate check_7def60b050f4_22 f = .opposed ↔ Opposed check_7def60b050f4_22 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十七条（节选）　以遗嘱方式设立居住权的，当事人应当持生效遗嘱、遗嘱人死亡证明等材料申请办理居住权首次登记。
条件义务
-/
def check_7def60b050f4_27 : Clause := .duty "以遗嘱方式设立居住权的" "当事人" "持生效遗嘱、遗嘱人死亡证明等材料申请办理居住权首次登记"
theorem rule_7def60b050f4_27 (f : Key → Fact) :
    evaluate check_7def60b050f4_27 f = .opposed ↔ Opposed check_7def60b050f4_27 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十九条（节选）　当事人申请办理不动产抵押权首次登记或者抵押预告登记的，不动产登记机构应当根据申请在不动产登记簿记载当事人关于转让抵押不动产的约定情况。
条件义务
-/
def check_7def60b050f4_29 : Clause := .duty "当事人申请办理不动产抵押权首次登记或者抵押预告登记的" "不动产登记机构" "根据申请在不动产登记簿记载当事人关于转让抵押不动产的约定情况"
theorem rule_7def60b050f4_29 (f : Key → Fact) :
    evaluate check_7def60b050f4_29 f = .opposed ↔ Opposed check_7def60b050f4_29 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十二条（节选）　不动产登记机构认为登记事项存在异议的，应当依法向有关机关提出审查建议。
条件义务
-/
def check_7def60b050f4_32 : Clause := .duty "不动产登记机构认为登记事项存在异议的" "" "依法向有关机关提出审查建议"
theorem rule_7def60b050f4_32 (f : Key → Fact) :
    evaluate check_7def60b050f4_32 f = .opposed ↔ Opposed check_7def60b050f4_32 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十九条（节选）　有关部门应当根据有关规定及时处理，并将处理情况反馈给投诉举报者。
并列义务
-/
def check_7def60b050f4_39 : Clause := .both "有关部门" "根据有关规定及时处理" "将处理情况反馈给投诉举报者"
theorem rule_7def60b050f4_39 (f : Key → Fact) :
    evaluate check_7def60b050f4_39 f = .opposed ↔ Opposed check_7def60b050f4_39 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四十条（节选）　因登记错误造成他人损害的，不动产登记机构应当承担赔偿责任。
条件义务
-/
def check_7def60b050f4_40 : Clause := .duty "因登记错误造成他人损害的" "不动产登记机构" "承担赔偿责任"
theorem rule_7def60b050f4_40 (f : Key → Fact) :
    evaluate check_7def60b050f4_40 f = .opposed ↔ Opposed check_7def60b050f4_40 f :=
  opposed_iff _ _
example : probes check_7def60b050f4_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第四条（节选）　志愿服务组织应当指导、协调、监督为中小学生提供心理健康服务的志愿者，并建立服务质量反馈机制。
并列义务
-/
def check_bdab1d75184a_4 : Clause := .both "志愿服务组织" "指导、协调、监督为中小学生提供心理健康服务的志愿者" "建立服务质量反馈机制"
theorem rule_bdab1d75184a_4 (f : Key → Fact) :
    evaluate check_bdab1d75184a_4 f = .opposed ↔ Opposed check_bdab1d75184a_4 f :=
  opposed_iff _ _
example : probes check_bdab1d75184a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十四条（节选）　跨区域项目需要占用临空经济区用地或者其地下空间的，有关部门应当在项目选址前征求管委会、属地区人民政府的意见。
条件义务
-/
def check_4c678874e1e1_14 : Clause := .duty "跨区域项目需要占用临空经济区用地或者其地下空间的" "有关部门" "在项目选址前征求管委会、属地区人民政府的意见"
theorem rule_4c678874e1e1_14 (f : Key → Fact) :
    evaluate check_4c678874e1e1_14 f = .opposed ↔ Opposed check_4c678874e1e1_14 f :=
  opposed_iff _ _
example : probes check_4c678874e1e1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十五条（节选）　用人单位委托人才中介机构代理招聘的，应当签订委托合同书。
条件义务
-/
def check_ae28ce52073e_15 : Clause := .duty "用人单位委托人才中介机构代理招聘的" "" "签订委托合同书"
theorem rule_ae28ce52073e_15 (f : Key → Fact) :
    evaluate check_ae28ce52073e_15 f = .opposed ↔ Opposed check_ae28ce52073e_15 f :=
  opposed_iff _ _
example : probes check_ae28ce52073e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第十二条（节选）　市、区人民政府应当有计划地进行疏散地域、基地建设，并做好疏散人口的安置和物资储备、供应的准备工作。
并列义务
-/
def check_12a0c7c9fe66_12 : Clause := .both "市、区人民政府" "有计划地进行疏散地域、基地建设" "做好疏散人口的安置和物资储备、供应的准备工作"
theorem rule_12a0c7c9fe66_12 (f : Key → Fact) :
    evaluate check_12a0c7c9fe66_12 f = .opposed ↔ Opposed check_12a0c7c9fe66_12 f :=
  opposed_iff _ _
example : probes check_12a0c7c9fe66_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第十九条（节选）　市、区人民防空主管部门应当对群众防空组织、人民防空自救互救群众组织和人民防空志愿者组织的组建以及开展培训、演练等活动给予指导和支持，并组织开展各种集中训练和综合演练。
并列义务
-/
def check_12a0c7c9fe66_19 : Clause := .both "市、区人民防空主管部门" "对群众防空组织、人民防空自救互救群众组织和人民防空志愿者组织的组建以及开展培训、演练等活动给予指导和支持" "组织开展各种集中训练和综合演练"
theorem rule_12a0c7c9fe66_19 (f : Key → Fact) :
    evaluate check_12a0c7c9fe66_19 f = .opposed ↔ Opposed check_12a0c7c9fe66_19 f :=
  opposed_iff _ _
example : probes check_12a0c7c9fe66_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十三条（节选）　申请材料齐全、符合法定形式的，相关部门应当当场办结。
条件义务
-/
def check_0b518ae15e59_13 : Clause := .duty "申请材料齐全、符合法定形式的" "相关部门" "当场办结"
theorem rule_0b518ae15e59_13 (f : Key → Fact) :
    evaluate check_0b518ae15e59_13 f = .opposed ↔ Opposed check_0b518ae15e59_13 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十四条（节选）　申请人提供虚假材料申请登记或者备案的，应当依法承担相应法律责任。
条件义务
-/
def check_0b518ae15e59_14 : Clause := .duty "申请人提供虚假材料申请登记或者备案的" "" "依法承担相应法律责任"
theorem rule_0b518ae15e59_14 (f : Key → Fact) :
    evaluate check_0b518ae15e59_14 f = .opposed ↔ Opposed check_0b518ae15e59_14 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十五条（节选）　适用简易注销登记程序的，企业应当通过国家企业信用信息公示系统进行公告。
条件义务
-/
def check_0b518ae15e59_15 : Clause := .duty "适用简易注销登记程序的" "企业" "通过国家企业信用信息公示系统进行公告"
theorem rule_0b518ae15e59_15 (f : Key → Fact) :
    evaluate check_0b518ae15e59_15 f = .opposed ↔ Opposed check_0b518ae15e59_15 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十五条（节选）　园区管理运营单位通过推荐函等方式为园区企业办事提供证明、保证等服务的，相关部门应当予以支持。
条件义务
-/
def check_0b518ae15e59_25 : Clause := .duty "园区管理运营单位通过推荐函等方式为园区企业办事提供证明、保证等服务的" "相关部门" "予以支持"
theorem rule_0b518ae15e59_25 (f : Key → Fact) :
    evaluate check_0b518ae15e59_25 f = .opposed ↔ Opposed check_0b518ae15e59_25 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十二条（节选）　市政务服务管理部门应当制定政务服务事项统一管理办法，并向社会公布。
并列义务
-/
def check_0b518ae15e59_32 : Clause := .both "市政务服务管理部门" "制定政务服务事项统一管理办法" "向社会公布"
theorem rule_0b518ae15e59_32 (f : Key → Fact) :
    evaluate check_0b518ae15e59_32 f = .opposed ↔ Opposed check_0b518ae15e59_32 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十七条（节选）　相关部门已经建立电子印章系统的，应当实现互认互通。
条件义务
-/
def check_0b518ae15e59_37 : Clause := .duty "相关部门已经建立电子印章系统的" "" "实现互认互通"
theorem rule_0b518ae15e59_37 (f : Key → Fact) :
    evaluate check_0b518ae15e59_37 f = .opposed ↔ Opposed check_0b518ae15e59_37 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十九条（节选）　承诺人未履行承诺的，相关部门应当依法追究责任。
条件义务
-/
def check_0b518ae15e59_39 : Clause := .duty "承诺人未履行承诺的" "相关部门" "依法追究责任"
theorem rule_0b518ae15e59_39 (f : Key → Fact) :
    evaluate check_0b518ae15e59_39 f = .opposed ↔ Opposed check_0b518ae15e59_39 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十六条（节选）　内部人员举报严重违法违规行为和重大风险隐患经查证属实的，相关部门应当严格保护并依法予以奖励。
条件义务
-/
def check_0b518ae15e59_76 : Clause := .duty "内部人员举报严重违法违规行为和重大风险隐患经查证属实的" "相关部门" "严格保护并依法予以奖励"
theorem rule_0b518ae15e59_76 (f : Key → Fact) :
    evaluate check_0b518ae15e59_76 f = .opposed ↔ Opposed check_0b518ae15e59_76 f :=
  opposed_iff _ _
example : probes check_0b518ae15e59_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第十四条（节选）　涉及加建、改建、扩建的，保护责任人应当依法申请办理建设工程规划许可证或者乡村建设规划许可证。
条件义务
-/
def check_c6754fa86e76_14 : Clause := .duty "涉及加建、改建、扩建的" "保护责任人" "依法申请办理建设工程规划许可证或者乡村建设规划许可证"
theorem rule_c6754fa86e76_14 (f : Key → Fact) :
    evaluate check_c6754fa86e76_14 f = .opposed ↔ Opposed check_c6754fa86e76_14 f :=
  opposed_iff _ _
example : probes check_c6754fa86e76_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第十条（节选）　新建、改建、扩建的建筑物对水压要求超过城市供水水压标准的，建设单位应当按照相关技术标准和规范配套建设二次供水设施。
条件义务
-/
def check_4e2181b9fd90_10 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市供水水压标准的" "建设单位" "按照相关技术标准和规范配套建设二次供水设施"
theorem rule_4e2181b9fd90_10 (f : Key → Fact) :
    evaluate check_4e2181b9fd90_10 f = .opposed ↔ Opposed check_4e2181b9fd90_10 f :=
  opposed_iff _ _
example : probes check_4e2181b9fd90_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十一条（节选）　用户故意或者过失致使注册水表损坏的，应当依法赔偿。
条件义务
-/
def check_4e2181b9fd90_31 : Clause := .duty "用户故意或者过失致使注册水表损坏的" "" "依法赔偿"
theorem rule_4e2181b9fd90_31 (f : Key → Fact) :
    evaluate check_4e2181b9fd90_31 f = .opposed ↔ Opposed check_4e2181b9fd90_31 f :=
  opposed_iff _ _
example : probes check_4e2181b9fd90_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第六十一条（节选）　单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的，应当及时向供水、卫生健康、生态环境行政管理部门或者供水单位报告。
条件义务
-/
def check_4e2181b9fd90_61 : Clause := .duty "单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的" "" "及时向供水、卫生健康、生态环境行政管理部门或者供水单位报告"
theorem rule_4e2181b9fd90_61 (f : Key → Fact) :
    evaluate check_4e2181b9fd90_61 f = .opposed ↔ Opposed check_4e2181b9fd90_61 f :=
  opposed_iff _ _
example : probes check_4e2181b9fd90_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十三条（节选）　供电设施建设跨越、穿越或者占用市政道路、铁路、城市轨道交通、公路、河涌以及水利工程等设施的，建设单位应当按照国家、省、市有关规定办理审批手续。
条件义务
-/
def check_29dd1a75d8ad_13 : Clause := .duty "供电设施建设跨越、穿越或者占用市政道路、铁路、城市轨道交通、公路、河涌以及水利工程等设施的" "建设单位" "按照国家、省、市有关规定办理审批手续"
theorem rule_29dd1a75d8ad_13 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_13 f = .opposed ↔ Opposed check_29dd1a75d8ad_13 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十四条（节选）　新建、改建、扩建架空电力线路按照国家电力设计规程需要对通道中的树木进行修剪、迁移、砍伐的，应当按照有关规定报林业园林、交通运输、水务等部门批准。
条件义务
-/
def check_29dd1a75d8ad_14 : Clause := .duty "新建、改建、扩建架空电力线路按照国家电力设计规程需要对通道中的树木进行修剪、迁移、砍伐的" "" "按照有关规定报林业园林、交通运输、水务等部门批准"
theorem rule_29dd1a75d8ad_14 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_14 f = .opposed ↔ Opposed check_29dd1a75d8ad_14 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十六条（节选）　新建、改建、扩建的城市道路按照规划要求同步建设电缆管沟的，建设单位应当就项目建议书和初步设计图、施工图等相关设计资料中的电缆管沟建设方案征求供电企业的意见。
条件义务
-/
def check_29dd1a75d8ad_16 : Clause := .duty "新建、改建、扩建的城市道路按照规划要求同步建设电缆管沟的" "建设单位" "就项目建议书和初步设计图、施工图等相关设计资料中的电缆管沟建设方案征求供电企业的意见"
theorem rule_29dd1a75d8ad_16 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_16 f = .opposed ↔ Opposed check_29dd1a75d8ad_16 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十七条（节选）　用户申请增容、变更用电的，供电企业应当按照国家有关规定予以办理。
条件义务
-/
def check_29dd1a75d8ad_27 : Clause := .duty "用户申请增容、变更用电的" "供电企业" "按照国家有关规定予以办理"
theorem rule_29dd1a75d8ad_27 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_27 f = .opposed ↔ Opposed check_29dd1a75d8ad_27 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十二条（节选）　电力行政主管部门应当依法组织编制本行政区域内的有序用电方案和事故限电序位表，并及时向社会和相关用户公布。
并列义务
-/
def check_29dd1a75d8ad_32 : Clause := .both "电力行政主管部门" "依法组织编制本行政区域内的有序用电方案和事故限电序位表" "及时向社会和相关用户公布"
theorem rule_29dd1a75d8ad_32 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_32 f = .opposed ↔ Opposed check_29dd1a75d8ad_32 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十三条（节选）　商品交易市场、商业综合体、商业办公用房、产业园区等既有用户在其用电区域内向终端用电人供电的，应当及时向终端用电人公示电费收缴明细。
条件义务
-/
def check_29dd1a75d8ad_33 : Clause := .duty "商品交易市场、商业综合体、商业办公用房、产业园区等既有用户在其用电区域内向终端用电人供电的" "" "及时向终端用电人公示电费收缴明细"
theorem rule_29dd1a75d8ad_33 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_33 f = .opposed ↔ Opposed check_29dd1a75d8ad_33 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十四条（节选）　涉及物业配套的电动汽车充换电设施、专用变压器等电力设施的，双方当事人应当对上述设施的权属变更一并进行约定。
条件义务
-/
def check_29dd1a75d8ad_34 : Clause := .duty "涉及物业配套的电动汽车充换电设施、专用变压器等电力设施的" "双方当事人" "对上述设施的权属变更一并进行约定"
theorem rule_29dd1a75d8ad_34 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_34 f = .opposed ↔ Opposed check_29dd1a75d8ad_34 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十六条（节选）　供电企业依法采取中断供电措施的，应当至少提前二十四小时通知用户。
条件义务
-/
def check_29dd1a75d8ad_36 : Clause := .duty "供电企业依法采取中断供电措施的" "" "至少提前二十四小时通知用户"
theorem rule_29dd1a75d8ad_36 (f : Key → Fact) :
    evaluate check_29dd1a75d8ad_36 f = .opposed ↔ Opposed check_29dd1a75d8ad_36 f :=
  opposed_iff _ _
example : probes check_29dd1a75d8ad_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第九条（节选）　经评估认为不具备相应条件的，不得进行委托。
条件禁止
-/
def check_d6ee9170b8fc_9 : Clause := .ban "经评估认为不具备相应条件的" "" "进行委托"
theorem rule_d6ee9170b8fc_9 (f : Key → Fact) :
    evaluate check_d6ee9170b8fc_9 f = .opposed ↔ Opposed check_d6ee9170b8fc_9 f :=
  opposed_iff _ _
example : probes check_d6ee9170b8fc_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二十一条（节选）　重大行政决策需要进行多方案比较研究的，重大行政决策起草部门应当拟订两个以上可供选择的决策方案。
条件义务
-/
def check_d6ee9170b8fc_21 : Clause := .duty "重大行政决策需要进行多方案比较研究的" "重大行政决策起草部门" "拟订两个以上可供选择的决策方案"
theorem rule_d6ee9170b8fc_21 (f : Key → Fact) :
    evaluate check_d6ee9170b8fc_21 f = .opposed ↔ Opposed check_d6ee9170b8fc_21 f :=
  opposed_iff _ _
example : probes check_d6ee9170b8fc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二十六条（节选）　作出重大行政决策所依据的客观情况发生重大变化的，应当重新进行风险评估。
条件义务
-/
def check_d6ee9170b8fc_26 : Clause := .duty "作出重大行政决策所依据的客观情况发生重大变化的" "" "重新进行风险评估"
theorem rule_d6ee9170b8fc_26 (f : Key → Fact) :
    evaluate check_d6ee9170b8fc_26 f = .opposed ↔ Opposed check_d6ee9170b8fc_26 f :=
  opposed_iff _ _
example : probes check_d6ee9170b8fc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十六条（节选）　被请求机关不能提供行政协助的，应当以书面形式及时告知请求机关并说明理由。
条件义务
-/
def check_d6ee9170b8fc_46 : Clause := .duty "被请求机关不能提供行政协助的" "" "以书面形式及时告知请求机关并说明理由"
theorem rule_d6ee9170b8fc_46 (f : Key → Fact) :
    evaluate check_d6ee9170b8fc_46 f = .opposed ↔ Opposed check_d6ee9170b8fc_46 f :=
  opposed_iff _ _
example : probes check_d6ee9170b8fc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十八条（节选）　市、区信息化主管部门应当将年度信息工程建设计划向社会公布，并监督实施。
并列义务
-/
def check_ee33a9bef93f_18 : Clause := .both "市、区信息化主管部门" "将年度信息工程建设计划向社会公布" "监督实施"
theorem rule_ee33a9bef93f_18 (f : Key → Fact) :
    evaluate check_ee33a9bef93f_18 f = .opposed ↔ Opposed check_ee33a9bef93f_18 f :=
  opposed_iff _ _
example : probes check_ee33a9bef93f_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十一条（节选）　从事信息工程建设的单位依照国家规定需要经过资质认证的，应当依法取得资质认证。
条件义务
-/
def check_ee33a9bef93f_21 : Clause := .duty "从事信息工程建设的单位依照国家规定需要经过资质认证的" "" "依法取得资质认证"
theorem rule_ee33a9bef93f_21 (f : Key → Fact) :
    evaluate check_ee33a9bef93f_21 f = .opposed ↔ Opposed check_ee33a9bef93f_21 f :=
  opposed_iff _ _
example : probes check_ee33a9bef93f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第九条（节选）　市人民政府应当制定鼓励社会力量投资建设公共停车场的具体办法，并向社会公布。
并列义务
-/
def check_bf1f06d0e7b9_9 : Clause := .both "市人民政府" "制定鼓励社会力量投资建设公共停车场的具体办法" "向社会公布"
theorem rule_bf1f06d0e7b9_9 (f : Key → Fact) :
    evaluate check_bf1f06d0e7b9_9 f = .opposed ↔ Opposed check_bf1f06d0e7b9_9 f :=
  opposed_iff _ _
example : probes check_bf1f06d0e7b9_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第十二条（节选）　景区、医院、学校、居住区等场所周边停车资源紧张的，区人民政府应当组织协调有关单位利用待建土地、存量建设用地、道路冗余空间、建筑退让道路红线空间等场所设置临时停车场。
条件义务
-/
def check_bf1f06d0e7b9_12 : Clause := .duty "景区、医院、学校、居住区等场所周边停车资源紧张的" "区人民政府" "组织协调有关单位利用待建土地、存量建设用地、道路冗余空间、建筑退让道路红线空间等场所设置临时停车场"
theorem rule_bf1f06d0e7b9_12 (f : Key → Fact) :
    evaluate check_bf1f06d0e7b9_12 f = .opposed ↔ Opposed check_bf1f06d0e7b9_12 f :=
  opposed_iff _ _
example : probes check_bf1f06d0e7b9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第十九条（节选）　制定或者提高住宅停车场机动车停放服务收费标准的，停车场经营者应当按照住宅停车场议价规则的规定与业主委员会或者业主大会协商确定。
条件义务
-/
def check_bf1f06d0e7b9_19 : Clause := .duty "制定或者提高住宅停车场机动车停放服务收费标准的" "停车场经营者" "按照住宅停车场议价规则的规定与业主委员会或者业主大会协商确定"
theorem rule_bf1f06d0e7b9_19 (f : Key → Fact) :
    evaluate check_bf1f06d0e7b9_19 f = .opposed ↔ Opposed check_bf1f06d0e7b9_19 f :=
  opposed_iff _ _
example : probes check_bf1f06d0e7b9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三条（节选）　市、区人民政府应当将全民健身工作所需经费纳入本级财政预算，并随着国民经济发展和财政收入增长而逐步增加。
并列义务
-/
def check_f8e710213dd4_3 : Clause := .both "市、区人民政府" "将全民健身工作所需经费纳入本级财政预算" "随着国民经济发展和财政收入增长而逐步增加"
theorem rule_f8e710213dd4_3 (f : Key → Fact) :
    evaluate check_f8e710213dd4_3 f = .opposed ↔ Opposed check_f8e710213dd4_3 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十二条（节选）　已建的城市居民住宅区公共体育设施不足的，各级人民政府应当组织有关单位逐步补建。
条件义务
-/
def check_f8e710213dd4_22 : Clause := .duty "已建的城市居民住宅区公共体育设施不足的" "各级人民政府" "组织有关单位逐步补建"
theorem rule_f8e710213dd4_22 (f : Key → Fact) :
    evaluate check_f8e710213dd4_22 f = .opposed ↔ Opposed check_f8e710213dd4_22 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十一条（节选）　公办学校向公众开放体育设施实行有偿服务的，应当按照价格行政管理部门核定的收费项目和标准收取费用。
条件义务
-/
def check_f8e710213dd4_31 : Clause := .duty "公办学校向公众开放体育设施实行有偿服务的" "" "按照价格行政管理部门核定的收费项目和标准收取费用"
theorem rule_f8e710213dd4_31 (f : Key → Fact) :
    evaluate check_f8e710213dd4_31 f = .opposed ↔ Opposed check_f8e710213dd4_31 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十八条（节选）　相关行政管理部门不依法处理的，体育主管部门应当建议监察机关按照有关规定进行调查处理。
条件义务
-/
def check_f8e710213dd4_48 : Clause := .duty "相关行政管理部门不依法处理的" "体育主管部门" "建议监察机关按照有关规定进行调查处理"
theorem rule_f8e710213dd4_48 (f : Key → Fact) :
    evaluate check_f8e710213dd4_48 f = .opposed ↔ Opposed check_f8e710213dd4_48 f :=
  opposed_iff _ _
example : probes check_f8e710213dd4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文节选
第四条（节选）　巡查发现或者收到公众反映的安全隐患的，应当及时处理。
条件义务
-/
def check_30aecd2efb42_4 : Clause := .duty "巡查发现或者收到公众反映的安全隐患的" "" "及时处理"
theorem rule_30aecd2efb42_4 (f : Key → Fact) :
    evaluate check_30aecd2efb42_4 f = .opposed ↔ Opposed check_30aecd2efb42_4 f :=
  opposed_iff _ _
example : probes check_30aecd2efb42_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十一条（节选）　经公共图书馆同意举办相关活动的，不得影响用户对公共图书馆的正常使用。
条件禁止
-/
def check_c0555304d246_41 : Clause := .ban "经公共图书馆同意举办相关活动的" "" "影响用户对公共图书馆的正常使用"
theorem rule_c0555304d246_41 (f : Key → Fact) :
    evaluate check_c0555304d246_41 f = .opposed ↔ Opposed check_c0555304d246_41 f :=
  opposed_iff _ _
example : probes check_c0555304d246_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五十七条（节选）　丢失所借文献信息资源的，应当依法赔偿。
条件义务
-/
def check_c0555304d246_57 : Clause := .duty "丢失所借文献信息资源的" "" "依法赔偿"
theorem rule_c0555304d246_57 (f : Key → Fact) :
    evaluate check_c0555304d246_57 f = .opposed ↔ Opposed check_c0555304d246_57 f :=
  opposed_iff _ _
example : probes check_c0555304d246_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第三十二条（节选）　采用装有空调设施车辆运营的，公共汽车电车线路经营者应当在车厢内显著位置显示车内温度信息。
条件义务
-/
def check_ac70a1a9a5c4_32 : Clause := .duty "采用装有空调设施车辆运营的" "公共汽车电车线路经营者" "在车厢内显著位置显示车内温度信息"
theorem rule_ac70a1a9a5c4_32 (f : Key → Fact) :
    evaluate check_ac70a1a9a5c4_32 f = .opposed ↔ Opposed check_ac70a1a9a5c4_32 f :=
  opposed_iff _ _
example : probes check_ac70a1a9a5c4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四十六条（节选）　在公共汽车电车车站、车身上设置广告的，不得覆盖站牌、车辆标志、车窗等设施和影响安全驾驶。
条件禁止
-/
def check_ac70a1a9a5c4_46 : Clause := .ban "在公共汽车电车车站、车身上设置广告的" "" "覆盖站牌、车辆标志、车窗等设施和影响安全驾驶"
theorem rule_ac70a1a9a5c4_46 (f : Key → Fact) :
    evaluate check_ac70a1a9a5c4_46 f = .opposed ↔ Opposed check_ac70a1a9a5c4_46 f :=
  opposed_iff _ _
example : probes check_ac70a1a9a5c4_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十七条（节选）　公园周边商业设施较为完善的，应当严格限制公园内餐厅、茶座、咖啡厅等设施的数量和规模。
条件义务
-/
def check_7f49e8eb3eca_17 : Clause := .duty "公园周边商业设施较为完善的" "" "严格限制公园内餐厅、茶座、咖啡厅等设施的数量和规模"
theorem rule_7f49e8eb3eca_17 (f : Key → Fact) :
    evaluate check_7f49e8eb3eca_17 f = .opposed ↔ Opposed check_7f49e8eb3eca_17 f :=
  opposed_iff _ _
example : probes check_7f49e8eb3eca_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十一条（节选）　因城市重大基础设施建设、国家重点工程建设、城市重大防灾救灾项目确需改变公园用地使用性质的，建设单位应当向市城乡规划行政管理部门提出调整规划的申请。
条件义务
-/
def check_7f49e8eb3eca_21 : Clause := .duty "因城市重大基础设施建设、国家重点工程建设、城市重大防灾救灾项目确需改变公园用地使用性质的" "建设单位" "向市城乡规划行政管理部门提出调整规划的申请"
theorem rule_7f49e8eb3eca_21 (f : Key → Fact) :
    evaluate check_7f49e8eb3eca_21 f = .opposed ↔ Opposed check_7f49e8eb3eca_21 f :=
  opposed_iff _ _
example : probes check_7f49e8eb3eca_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第十条（节选）　公安机关发现犬只未依法进行狂犬病等疫病的免疫的，应当告知动物卫生监督机构。
条件义务
-/
def check_c559b71113f0_10 : Clause := .duty "公安机关发现犬只未依法进行狂犬病等疫病的免疫的" "" "告知动物卫生监督机构"
theorem rule_c559b71113f0_10 (f : Key → Fact) :
    evaluate check_c559b71113f0_10 f = .opposed ↔ Opposed check_c559b71113f0_10 f :=
  opposed_iff _ _
example : probes check_c559b71113f0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第十七条（节选）　个人第一次申请办理养犬登记续期手续的，应当携带犬只到居所所在地的公安派出所办理。
条件义务
-/
def check_c559b71113f0_17 : Clause := .duty "个人第一次申请办理养犬登记续期手续的" "" "携带犬只到居所所在地的公安派出所办理"
theorem rule_c559b71113f0_17 (f : Key → Fact) :
    evaluate check_c559b71113f0_17 f = .opposed ↔ Opposed check_c559b71113f0_17 f :=
  opposed_iff _ _
example : probes check_c559b71113f0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十五条（节选）　公安机关发现流浪犬只的，应当将犬只送到犬只留验场所。
条件义务
-/
def check_c559b71113f0_35 : Clause := .duty "公安机关发现流浪犬只的" "" "将犬只送到犬只留验场所"
theorem rule_c559b71113f0_35 (f : Key → Fact) :
    evaluate check_c559b71113f0_35 f = .opposed ↔ Opposed check_c559b71113f0_35 f :=
  opposed_iff _ _
example : probes check_c559b71113f0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十九条（节选）　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当及时通知当地畜牧兽医行政管理部门、动物卫生监督机构。
条件义务
-/
def check_c559b71113f0_39 : Clause := .duty "任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的" "" "及时通知当地畜牧兽医行政管理部门、动物卫生监督机构"
theorem rule_c559b71113f0_39 (f : Key → Fact) :
    evaluate check_c559b71113f0_39 f = .opposed ↔ Opposed check_c559b71113f0_39 f :=
  opposed_iff _ _
example : probes check_c559b71113f0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十条（节选）　养老服务设施专项规划涉及空间布局和用地需求的，市、区人民政府应当纳入国土空间规划和控制性详细规划。
条件义务
-/
def check_9082bdd79955_10 : Clause := .duty "养老服务设施专项规划涉及空间布局和用地需求的" "市、区人民政府" "纳入国土空间规划和控制性详细规划"
theorem rule_9082bdd79955_10 (f : Key → Fact) :
    evaluate check_9082bdd79955_10 f = .opposed ↔ Opposed check_9082bdd79955_10 f :=
  opposed_iff _ _
example : probes check_9082bdd79955_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十九条（节选）　养老服务组织应当予以配合，并如实提供有关材料。
并列义务
-/
def check_9082bdd79955_69 : Clause := .both "养老服务组织" "予以配合" "如实提供有关材料"
theorem rule_9082bdd79955_69 (f : Key → Fact) :
    evaluate check_9082bdd79955_69 f = .opposed ↔ Opposed check_9082bdd79955_69 f :=
  opposed_iff _ _
example : probes check_9082bdd79955_69 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第五条（节选）　三方协商会议的内容涉及其他行政管理部门的，劳动行政主管部门应当在会前征求相关行政管理部门的意见。
条件义务
-/
def check_a711f98c7327_5 : Clause := .duty "三方协商会议的内容涉及其他行政管理部门的" "劳动行政主管部门" "在会前征求相关行政管理部门的意见"
theorem rule_a711f98c7327_5 (f : Key → Fact) :
    evaluate check_a711f98c7327_5 f = .opposed ↔ Opposed check_a711f98c7327_5 f :=
  opposed_iff _ _
example : probes check_a711f98c7327_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十三条（节选）　劳动行政主管部门应当将三方协商会议制作的会议文书报送同级人民政府，并通报给相关行政管理部门。
并列义务
-/
def check_a711f98c7327_13 : Clause := .both "劳动行政主管部门" "将三方协商会议制作的会议文书报送同级人民政府" "通报给相关行政管理部门"
theorem rule_a711f98c7327_13 (f : Key → Fact) :
    evaluate check_a711f98c7327_13 f = .opposed ↔ Opposed check_a711f98c7327_13 f :=
  opposed_iff _ _
example : probes check_a711f98c7327_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十六条（节选）　设立、变更、终止博物馆的，应当依法办理登记和备案。
条件义务
-/
def check_a7d4bffbd845_16 : Clause := .duty "设立、变更、终止博物馆的" "" "依法办理登记和备案"
theorem rule_a7d4bffbd845_16 (f : Key → Fact) :
    evaluate check_a7d4bffbd845_16 f = .opposed ↔ Opposed check_a7d4bffbd845_16 f :=
  opposed_iff _ _
example : probes check_a7d4bffbd845_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十二条（节选）　单位或者个人对保护责任人的确定提出异议的，区人民政府应当根据举证情况决定是否予以调整。
条件义务
-/
def check_f9130055c8cc_22 : Clause := .duty "单位或者个人对保护责任人的确定提出异议的" "区人民政府" "根据举证情况决定是否予以调整"
theorem rule_f9130055c8cc_22 (f : Key → Fact) :
    evaluate check_f9130055c8cc_22 f = .opposed ↔ Opposed check_f9130055c8cc_22 f :=
  opposed_iff _ _
example : probes check_f9130055c8cc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十五条（节选）　未完成调查评估的，不得开展征收、收储工作。
条件禁止
-/
def check_f9130055c8cc_25 : Clause := .ban "未完成调查评估的" "" "开展征收、收储工作"
theorem rule_f9130055c8cc_25 (f : Key → Fact) :
    evaluate check_f9130055c8cc_25 f = .opposed ↔ Opposed check_f9130055c8cc_25 f :=
  opposed_iff _ _
example : probes check_f9130055c8cc_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十六条（节选）　因建设施工导致历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围内的建筑物、构筑物有损毁危险的，建设行政管理部门应当责令施工单位立即停止施工。
条件义务
-/
def check_f9130055c8cc_36 : Clause := .duty "因建设施工导致历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围内的建筑物、构筑物有损毁危险的" "建设行政管理部门" "责令施工单位立即停止施工"
theorem rule_f9130055c8cc_36 (f : Key → Fact) :
    evaluate check_f9130055c8cc_36 f = .opposed ↔ Opposed check_f9130055c8cc_36 f :=
  opposed_iff _ _
example : probes check_f9130055c8cc_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十七条（节选）　市、区住房城乡建设部门应当建立历史建筑结构安全年度核查制度，并在听取历史建筑保护责任人意见后制定历史建筑的年度修缮计划。
并列义务
-/
def check_f9130055c8cc_37 : Clause := .both "市、区住房城乡建设部门" "建立历史建筑结构安全年度核查制度" "在听取历史建筑保护责任人意见后制定历史建筑的年度修缮计划"
theorem rule_f9130055c8cc_37 (f : Key → Fact) :
    evaluate check_f9130055c8cc_37 f = .opposed ↔ Opposed check_f9130055c8cc_37 f :=
  opposed_iff _ _
example : probes check_f9130055c8cc_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十九条（节选）　详细规划修改方案涉及改变总体规划强制性内容的，应当先按程序修改总体规划。
条件义务
-/
def check_394abda6a156_19 : Clause := .duty "详细规划修改方案涉及改变总体规划强制性内容的" "" "先按程序修改总体规划"
theorem rule_394abda6a156_19 (f : Key → Fact) :
    evaluate check_394abda6a156_19 f = .opposed ↔ Opposed check_394abda6a156_19 f :=
  opposed_iff _ _
example : probes check_394abda6a156_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十九条（节选）　建设项目按照国家规定需要办理建设项目选址、用地预审的，建设单位应当向市规划和自然资源行政主管部门申请办理建设项目用地预审与选址意见书。
条件义务
-/
def check_394abda6a156_39 : Clause := .duty "建设项目按照国家规定需要办理建设项目选址、用地预审的" "建设单位" "向市规划和自然资源行政主管部门申请办理建设项目用地预审与选址意见书"
theorem rule_394abda6a156_39 (f : Key → Fact) :
    evaluate check_394abda6a156_39 f = .opposed ↔ Opposed check_394abda6a156_39 f :=
  opposed_iff _ _
example : probes check_394abda6a156_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十五条（节选）　因建设基础设施、公共服务设施、公共安全设施或者防灾减灾应急需要搭建辅助性建筑物、构筑物以及依据政府有关规定允许建设临时建设工程的，建设单位应当向市规划和自然资源行政主管部门申请办理临时建设工程规划许可证。
条件义务
-/
def check_394abda6a156_55 : Clause := .duty "因建设基础设施、公共服务设施、公共安全设施或者防灾减灾应急需要搭建辅助性建筑物、构筑物以及依据政府有关规定允许建设临时建设工程的" "建设单位" "向市规划和自然资源行政主管部门申请办理临时建设工程规划许可证"
theorem rule_394abda6a156_55 (f : Key → Fact) :
    evaluate check_394abda6a156_55 f = .opposed ↔ Opposed check_394abda6a156_55 f :=
  opposed_iff _ _
example : probes check_394abda6a156_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十四条（节选）　提出废止地方性法规制定计划建议项目的，应当提交建议废止地方性法规的名称和理由。
条件义务
-/
def check_c864b564e634_14 : Clause := .duty "提出废止地方性法规制定计划建议项目的" "" "提交建议废止地方性法规的名称和理由"
theorem rule_c864b564e634_14 (f : Key → Fact) :
    evaluate check_c864b564e634_14 f = .opposed ↔ Opposed check_c864b564e634_14 f :=
  opposed_iff _ _
example : probes check_c864b564e634_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十七条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_c864b564e634_37 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_c864b564e634_37 (f : Key → Fact) :
    evaluate check_c864b564e634_37 f = .opposed ↔ Opposed check_c864b564e634_37 f :=
  opposed_iff _ _
example : probes check_c864b564e634_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十八条（节选）　地方性法规草案由市人民政府起草的，市人民代表大会有关的专门委员会、常务委员会有关工作委员会应当提前参与起草工作。
条件义务
-/
def check_c864b564e634_58 : Clause := .duty "地方性法规草案由市人民政府起草的" "市人民代表大会有关的专门委员会、常务委员会有关工作委员会" "提前参与起草工作"
theorem rule_c864b564e634_58 (f : Key → Fact) :
    evaluate check_c864b564e634_58 f = .opposed ↔ Opposed check_c864b564e634_58 f :=
  opposed_iff _ _
example : probes check_c864b564e634_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十五条（节选）　按规定确需新建或者改建配套公共服务设施和基础设施的，建设单位应当确保与安置房同步规划、同步设计、同步报批、同步建设、同步交付使用。
条件义务
-/
def check_b0f3d1000090_15 : Clause := .duty "按规定确需新建或者改建配套公共服务设施和基础设施的" "建设单位" "确保与安置房同步规划、同步设计、同步报批、同步建设、同步交付使用"
theorem rule_b0f3d1000090_15 (f : Key → Fact) :
    evaluate check_b0f3d1000090_15 f = .opposed ↔ Opposed check_b0f3d1000090_15 f :=
  opposed_iff _ _
example : probes check_b0f3d1000090_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十二条（节选）　过半数被征地的农村集体经济组织成员对征地补偿安置方案有异议或者区人民政府认为确有必要的，应当组织召开听证会。
条件义务
-/
def check_b0f3d1000090_22 : Clause := .duty "过半数被征地的农村集体经济组织成员对征地补偿安置方案有异议或者区人民政府认为确有必要的" "" "组织召开听证会"
theorem rule_b0f3d1000090_22 (f : Key → Fact) :
    evaluate check_b0f3d1000090_22 f = .opposed ↔ Opposed check_b0f3d1000090_22 f :=
  opposed_iff _ _
example : probes check_b0f3d1000090_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十五条（节选）　城中村改造项目涉及土地征收的，区人民政府应当依照土地管理相关法律、法规的规定开展土地征收前期工作。
条件义务
-/
def check_b0f3d1000090_25 : Clause := .duty "城中村改造项目涉及土地征收的" "区人民政府" "依照土地管理相关法律、法规的规定开展土地征收前期工作"
theorem rule_b0f3d1000090_25 (f : Key → Fact) :
    evaluate check_b0f3d1000090_25 f = .opposed ↔ Opposed check_b0f3d1000090_25 f :=
  opposed_iff _ _
example : probes check_b0f3d1000090_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第二十三条（节选）　当事人提出的事实、理由和证据成立的，城市管理综合执法机关应当采纳。
条件义务
-/
def check_cc21165aaf13_23 : Clause := .duty "当事人提出的事实、理由和证据成立的" "城市管理综合执法机关" "采纳"
theorem rule_cc21165aaf13_23 (f : Key → Fact) :
    evaluate check_cc21165aaf13_23 f = .opposed ↔ Opposed check_cc21165aaf13_23 f :=
  opposed_iff _ _
example : probes check_cc21165aaf13_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四十四条（节选）　城市管理综合执法机关及其执法人员违法行使职权对公民、法人或者其他组织的合法权益造成损害的，应当依法承担赔偿责任。
条件义务
-/
def check_cc21165aaf13_44 : Clause := .duty "城市管理综合执法机关及其执法人员违法行使职权对公民、法人或者其他组织的合法权益造成损害的" "" "依法承担赔偿责任"
theorem rule_cc21165aaf13_44 (f : Key → Fact) :
    evaluate check_cc21165aaf13_44 f = .opposed ↔ Opposed check_cc21165aaf13_44 f :=
  opposed_iff _ _
example : probes check_cc21165aaf13_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十七条（节选）　暂时无法恢复运营的，城市轨道交通经营单位应当组织乘客疏散和换乘。
条件义务
-/
def check_bd6d64d17615_27 : Clause := .duty "暂时无法恢复运营的" "城市轨道交通经营单位" "组织乘客疏散和换乘"
theorem rule_bd6d64d17615_27 (f : Key → Fact) :
    evaluate check_bd6d64d17615_27 f = .opposed ↔ Opposed check_bd6d64d17615_27 f :=
  opposed_iff _ _
example : probes check_bd6d64d17615_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第十四条（节选）　委托代理人申请房地产登记的，应当向自然资源行政主管部门提交授权委托书、被代理人和代理人的身份证明。
条件义务
-/
def check_05334fdfe300_14 : Clause := .duty "委托代理人申请房地产登记的" "" "向自然资源行政主管部门提交授权委托书、被代理人和代理人的身份证明"
theorem rule_05334fdfe300_14 (f : Key → Fact) :
    evaluate check_05334fdfe300_14 f = .opposed ↔ Opposed check_05334fdfe300_14 f :=
  opposed_iff _ _
example : probes check_05334fdfe300_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第十五条（节选）　当事人提交的申请登记材料齐备并符合法定形式的，自然资源行政主管部门应当当场作出受理决定。
条件义务
-/
def check_05334fdfe300_15 : Clause := .duty "当事人提交的申请登记材料齐备并符合法定形式的" "自然资源行政主管部门" "当场作出受理决定"
theorem rule_05334fdfe300_15 (f : Key → Fact) :
    evaluate check_05334fdfe300_15 f = .opposed ↔ Opposed check_05334fdfe300_15 f :=
  opposed_iff _ _
example : probes check_05334fdfe300_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十二条（节选）　离婚妇女持身份证、证明离婚的有效证件等资料申请办理户口分迁、财产变更登记等手续的，公安部门和其他登记机构应当依法办理。
条件义务
-/
def check_9b8b8c0ce158_22 : Clause := .duty "离婚妇女持身份证、证明离婚的有效证件等资料申请办理户口分迁、财产变更登记等手续的" "公安部门和其他登记机构" "依法办理"
theorem rule_9b8b8c0ce158_22 (f : Key → Fact) :
    evaluate check_9b8b8c0ce158_22 f = .opposed ↔ Opposed check_9b8b8c0ce158_22 f :=
  opposed_iff _ _
example : probes check_9b8b8c0ce158_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十四条（节选）　夫妻申请联名登记的，登记机构应当依法予以登记。
条件义务
-/
def check_9b8b8c0ce158_24 : Clause := .duty "夫妻申请联名登记的" "登记机构" "依法予以登记"
theorem rule_9b8b8c0ce158_24 (f : Key → Fact) :
    evaluate check_9b8b8c0ce158_24 f = .opposed ↔ Opposed check_9b8b8c0ce158_24 f :=
  opposed_iff _ _
example : probes check_9b8b8c0ce158_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十五条（节选）　农村集体经济组织在改制为公司的过程中有侵害妇女合法权益行为的，区农业行政管理部门应当责令其限期改正。
条件义务
-/
def check_9b8b8c0ce158_35 : Clause := .duty "农村集体经济组织在改制为公司的过程中有侵害妇女合法权益行为的" "区农业行政管理部门" "责令其限期改正"
theorem rule_9b8b8c0ce158_35 (f : Key → Fact) :
    evaluate check_9b8b8c0ce158_35 f = .opposed ↔ Opposed check_9b8b8c0ce158_35 f :=
  opposed_iff _ _
example : probes check_9b8b8c0ce158_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第二十一条（节选）　学校应当按照国家、省、市的有关规定合理确定校门开放、关闭时间，并向学校主管部门备案。
并列义务
-/
def check_ae4730b3c2da_21 : Clause := .both "学校" "按照国家、省、市的有关规定合理确定校门开放、关闭时间" "向学校主管部门备案"
theorem rule_ae4730b3c2da_21 (f : Key → Fact) :
    evaluate check_ae4730b3c2da_21 f = .opposed ↔ Opposed check_ae4730b3c2da_21 f :=
  opposed_iff _ _
example : probes check_ae4730b3c2da_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第二十八条（节选）　校园内有教职工宿舍的，学校应当制定教职工宿舍安全管理制度。
条件义务
-/
def check_ae4730b3c2da_28 : Clause := .duty "校园内有教职工宿舍的" "学校" "制定教职工宿舍安全管理制度"
theorem rule_ae4730b3c2da_28 (f : Key → Fact) :
    evaluate check_ae4730b3c2da_28 f = .opposed ↔ Opposed check_ae4730b3c2da_28 f :=
  opposed_iff _ _
example : probes check_ae4730b3c2da_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十四条（节选）　学生需要心理疏导的，学校应当提供心理咨询或者辅导。
条件义务
-/
def check_ae4730b3c2da_34 : Clause := .duty "学生需要心理疏导的" "学校" "提供心理咨询或者辅导"
theorem rule_ae4730b3c2da_34 (f : Key → Fact) :
    evaluate check_ae4730b3c2da_34 f = .opposed ↔ Opposed check_ae4730b3c2da_34 f :=
  opposed_iff _ _
example : probes check_ae4730b3c2da_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十六条（节选）　中等职业学校、技工学校安排学生实习的，应当建立健全实习管理制度和安全评估机制。
条件义务
-/
def check_ae4730b3c2da_36 : Clause := .duty "中等职业学校、技工学校安排学生实习的" "" "建立健全实习管理制度和安全评估机制"
theorem rule_ae4730b3c2da_36 (f : Key → Fact) :
    evaluate check_ae4730b3c2da_36 f = .opposed ↔ Opposed check_ae4730b3c2da_36 f :=
  opposed_iff _ _
example : probes check_ae4730b3c2da_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第四十二条（节选）　发现安全隐患的，应当及时修缮处理。
条件义务
-/
def check_ae4730b3c2da_42 : Clause := .duty "发现安全隐患的" "" "及时修缮处理"
theorem rule_ae4730b3c2da_42 (f : Key → Fact) :
    evaluate check_ae4730b3c2da_42 f = .opposed ↔ Opposed check_ae4730b3c2da_42 f :=
  opposed_iff _ _
example : probes check_ae4730b3c2da_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十四条（节选）　生产经营单位应当将保证安全生产所需的资金投入纳入年度财务计划，并在财务会计报告中反映、记载安全生产资金的投入、使用情况。
并列义务
-/
def check_bf01e52da037_14 : Clause := .both "生产经营单位" "将保证安全生产所需的资金投入纳入年度财务计划" "在财务会计报告中反映、记载安全生产资金的投入、使用情况"
theorem rule_bf01e52da037_14 (f : Key → Fact) :
    evaluate check_bf01e52da037_14 f = .opposed ↔ Opposed check_bf01e52da037_14 f :=
  opposed_iff _ _
example : probes check_bf01e52da037_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十七条（节选）　未建立安全生产委员会的，应当配备专职或者兼职的安全生产管理人员。
条件义务
-/
def check_bf01e52da037_17 : Clause := .duty "未建立安全生产委员会的" "" "配备专职或者兼职的安全生产管理人员"
theorem rule_bf01e52da037_17 (f : Key → Fact) :
    evaluate check_bf01e52da037_17 f = .opposed ↔ Opposed check_bf01e52da037_17 f :=
  opposed_iff _ _
example : probes check_bf01e52da037_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十一条（节选）　生产经营单位经批准举办大型的经贸、营利性文化体育活动的，应当制定符合安全生产要求的活动方案和突发事件应急预案。
条件义务
-/
def check_bf01e52da037_41 : Clause := .duty "生产经营单位经批准举办大型的经贸、营利性文化体育活动的" "" "制定符合安全生产要求的活动方案和突发事件应急预案"
theorem rule_bf01e52da037_41 (f : Key → Fact) :
    evaluate check_bf01e52da037_41 f = .opposed ↔ Opposed check_bf01e52da037_41 f :=
  opposed_iff _ _
example : probes check_bf01e52da037_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第十五条（节选）　未取得或者已经丧失宗教教职人员资格的，不得以宗教教职人员身份从事活动。
条件禁止
-/
def check_e73e734fcea9_15 : Clause := .ban "未取得或者已经丧失宗教教职人员资格的" "" "以宗教教职人员身份从事活动"
theorem rule_e73e734fcea9_15 (f : Key → Fact) :
    evaluate check_e73e734fcea9_15 f = .opposed ↔ Opposed check_e73e734fcea9_15 f :=
  opposed_iff _ _
example : probes check_e73e734fcea9_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十八条（节选）　放生活动属于大型宗教活动或者超出宗教活动场所容纳规模的宗教活动的，应当按照国家和省的有关规定办理。
条件义务
-/
def check_e73e734fcea9_28 : Clause := .duty "放生活动属于大型宗教活动或者超出宗教活动场所容纳规模的宗教活动的" "" "按照国家和省的有关规定办理"
theorem rule_e73e734fcea9_28 (f : Key → Fact) :
    evaluate check_e73e734fcea9_28 f = .opposed ↔ Opposed check_e73e734fcea9_28 f :=
  opposed_iff _ _
example : probes check_e73e734fcea9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十七条（节选）　用人单位符合法定情形裁减人员的，应当提前向工会或者全体职工说明理由。
条件义务
-/
def check_74b8b6e1b7e0_17 : Clause := .duty "用人单位符合法定情形裁减人员的" "" "提前向工会或者全体职工说明理由"
theorem rule_74b8b6e1b7e0_17 (f : Key → Fact) :
    evaluate check_74b8b6e1b7e0_17 f = .opposed ↔ Opposed check_74b8b6e1b7e0_17 f :=
  opposed_iff _ _
example : probes check_74b8b6e1b7e0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十四条（节选）　建立工会组织的用人单位逾期未拨缴或者少拨缴工会经费的，应当及时补缴。
条件义务
-/
def check_74b8b6e1b7e0_24 : Clause := .duty "建立工会组织的用人单位逾期未拨缴或者少拨缴工会经费的" "" "及时补缴"
theorem rule_74b8b6e1b7e0_24 (f : Key → Fact) :
    evaluate check_74b8b6e1b7e0_24 f = .opposed ↔ Opposed check_74b8b6e1b7e0_24 f :=
  opposed_iff _ _
example : probes check_74b8b6e1b7e0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十六条（节选）　用人单位单方面解除工会主席、副主席劳动合同的，应当事先征求用人单位工会的上一级工会的意见。
条件义务
-/
def check_74b8b6e1b7e0_26 : Clause := .duty "用人单位单方面解除工会主席、副主席劳动合同的" "" "事先征求用人单位工会的上一级工会的意见"
theorem rule_74b8b6e1b7e0_26 (f : Key → Fact) :
    evaluate check_74b8b6e1b7e0_26 f = .opposed ↔ Opposed check_74b8b6e1b7e0_26 f :=
  opposed_iff _ _
example : probes check_74b8b6e1b7e0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十四条（节选）　在场地内堆存渣土的，应当采用密闭式防尘网遮盖。
条件义务
-/
def check_96bfb17d468d_34 : Clause := .duty "在场地内堆存渣土的" "" "采用密闭式防尘网遮盖"
theorem rule_96bfb17d468d_34 (f : Key → Fact) :
    evaluate check_96bfb17d468d_34 f = .opposed ↔ Opposed check_96bfb17d468d_34 f :=
  opposed_iff _ _
example : probes check_96bfb17d468d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第十一条（节选）　重大行政决策和重大建设工程可能对社会稳定、公共安全等造成影响的，应当开展社会安全稳定风险评估。
条件义务
-/
def check_139a36455d9b_11 : Clause := .duty "重大行政决策和重大建设工程可能对社会稳定、公共安全等造成影响的" "" "开展社会安全稳定风险评估"
theorem rule_139a36455d9b_11 (f : Key → Fact) :
    evaluate check_139a36455d9b_11 f = .opposed ↔ Opposed check_139a36455d9b_11 f :=
  opposed_iff _ _
example : probes check_139a36455d9b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十六条（节选）　因参与平安建设活动使本人或者家庭成员受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、损毁财物的，公安机关应当依法采取相关保护措施。
条件义务
-/
def check_139a36455d9b_46 : Clause := .duty "因参与平安建设活动使本人或者家庭成员受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、损毁财物的" "公安机关" "依法采取相关保护措施"
theorem rule_139a36455d9b_46 (f : Key → Fact) :
    evaluate check_139a36455d9b_46 f = .opposed ↔ Opposed check_139a36455d9b_46 f :=
  opposed_iff _ _
example : probes check_139a36455d9b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十七条（节选）　幼儿园增设园区或者办园点的、小学附设幼儿园或者办园点的，应当依照新设立幼儿园的规定办理手续。
条件义务
-/
def check_9d783a2744d0_17 : Clause := .duty "幼儿园增设园区或者办园点的、小学附设幼儿园或者办园点的" "" "依照新设立幼儿园的规定办理手续"
theorem rule_9d783a2744d0_17 (f : Key → Fact) :
    evaluate check_9d783a2744d0_17 f = .opposed ↔ Opposed check_9d783a2744d0_17 f :=
  opposed_iff _ _
example : probes check_9d783a2744d0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十条（节选）　幼儿园发现幼儿遭受或者疑似遭受家庭暴力、性侵害的，应当及时向公安机关报案。
条件义务
-/
def check_9d783a2744d0_40 : Clause := .duty "幼儿园发现幼儿遭受或者疑似遭受家庭暴力、性侵害的" "" "及时向公安机关报案"
theorem rule_9d783a2744d0_40 (f : Key → Fact) :
    evaluate check_9d783a2744d0_40 f = .opposed ↔ Opposed check_9d783a2744d0_40 f :=
  opposed_iff _ _
example : probes check_9d783a2744d0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十一条（节选）　幼儿园为幼儿提供车辆接送的，应当遵守国家、省、市有关校车安全管理的规定。
条件义务
-/
def check_9d783a2744d0_41 : Clause := .duty "幼儿园为幼儿提供车辆接送的" "" "遵守国家、省、市有关校车安全管理的规定"
theorem rule_9d783a2744d0_41 (f : Key → Fact) :
    evaluate check_9d783a2744d0_41 f = .opposed ↔ Opposed check_9d783a2744d0_41 f :=
  opposed_iff _ _
example : probes check_9d783a2744d0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十九条（节选）　公安机关应当加强对幼儿园治安保卫的指导和监督检查，并将幼儿园周边地区作为重点治安巡逻区域。
并列义务
-/
def check_9d783a2744d0_49 : Clause := .both "公安机关" "加强对幼儿园治安保卫的指导和监督检查" "将幼儿园周边地区作为重点治安巡逻区域"
theorem rule_9d783a2744d0_49 (f : Key → Fact) :
    evaluate check_9d783a2744d0_49 f = .opposed ↔ Opposed check_9d783a2744d0_49 f :=
  opposed_iff _ _
example : probes check_9d783a2744d0_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第八条（节选）　从事建筑废弃物运输、消纳、综合利用的，应当分别向区城市管理综合执法部门申请办理运输、消纳、综合利用的建筑废弃物处置证。
条件义务
-/
def check_a50098e4f01b_8 : Clause := .duty "从事建筑废弃物运输、消纳、综合利用的" "" "分别向区城市管理综合执法部门申请办理运输、消纳、综合利用的建筑废弃物处置证"
theorem rule_a50098e4f01b_8 (f : Key → Fact) :
    evaluate check_a50098e4f01b_8 f = .opposed ↔ Opposed check_a50098e4f01b_8 f :=
  opposed_iff _ _
example : probes check_a50098e4f01b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十一条（节选）　在道路上运输建筑废弃物沿途泄漏、遗撒的，责任人应当立即清除。
条件义务
-/
def check_a50098e4f01b_21 : Clause := .duty "在道路上运输建筑废弃物沿途泄漏、遗撒的" "责任人" "立即清除"
theorem rule_a50098e4f01b_21 (f : Key → Fact) :
    evaluate check_a50098e4f01b_21 f = .opposed ↔ Opposed check_a50098e4f01b_21 f :=
  opposed_iff _ _
example : probes check_a50098e4f01b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三十九条（节选）　发现违法行为的，相关行政管理部门应当根据违法情节采取相应的措施进行查处。
条件义务
-/
def check_a50098e4f01b_39 : Clause := .duty "发现违法行为的" "相关行政管理部门" "根据违法情节采取相应的措施进行查处"
theorem rule_a50098e4f01b_39 (f : Key → Fact) :
    evaluate check_a50098e4f01b_39 f = .opposed ↔ Opposed check_a50098e4f01b_39 f :=
  opposed_iff _ _
example : probes check_a50098e4f01b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十条（节选）　建设单位应当按照规划许可的设置要求和建设时序进行建设，并按照规定予以移交。
并列义务
-/
def check_66dcc5a3f5d9_10 : Clause := .both "建设单位" "按照规划许可的设置要求和建设时序进行建设" "按照规定予以移交"
theorem rule_66dcc5a3f5d9_10 (f : Key → Fact) :
    evaluate check_66dcc5a3f5d9_10 f = .opposed ↔ Opposed check_66dcc5a3f5d9_10 f :=
  opposed_iff _ _
example : probes check_66dcc5a3f5d9_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第二十条（节选）　快递企业应当在快递服务合同上以醒目方式列出相关保价规则、保险服务项目和赔偿标准，并按照寄件人的要求予以说明。
并列义务
-/
def check_66dcc5a3f5d9_20 : Clause := .both "快递企业" "在快递服务合同上以醒目方式列出相关保价规则、保险服务项目和赔偿标准" "按照寄件人的要求予以说明"
theorem rule_66dcc5a3f5d9_20 (f : Key → Fact) :
    evaluate check_66dcc5a3f5d9_20 f = .opposed ↔ Opposed check_66dcc5a3f5d9_20 f :=
  opposed_iff _ _
example : probes check_66dcc5a3f5d9_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十七条（节选）　快递企业在快递业务量高峰时段临时聘用人员的，应当按照国家、省、市的相关规定参加工伤保险。
条件义务
-/
def check_66dcc5a3f5d9_37 : Clause := .duty "快递企业在快递业务量高峰时段临时聘用人员的" "" "按照国家、省、市的相关规定参加工伤保险"
theorem rule_66dcc5a3f5d9_37 (f : Key → Fact) :
    evaluate check_66dcc5a3f5d9_37 f = .opposed ↔ Opposed check_66dcc5a3f5d9_37 f :=
  opposed_iff _ _
example : probes check_66dcc5a3f5d9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十五条（节选）　民政部门应当会同有关部门为公开募捐网络平台的开发、运营提供指导和帮助，并依法对平台发布公开募捐信息、开展公开募捐等行为进行监管。
并列义务
-/
def check_c057acaf272e_15 : Clause := .both "民政部门" "会同有关部门为公开募捐网络平台的开发、运营提供指导和帮助" "依法对平台发布公开募捐信息、开展公开募捐等行为进行监管"
theorem rule_c057acaf272e_15 (f : Key → Fact) :
    evaluate check_c057acaf272e_15 f = .opposed ↔ Opposed check_c057acaf272e_15 f :=
  opposed_iff _ _
example : probes check_c057acaf272e_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十二条（节选）　在注册有效期内变更执业机构的，应当在应聘时办理变更手续。
条件义务
-/
def check_b8ecd6139c28_12 : Clause := .duty "在注册有效期内变更执业机构的" "" "在应聘时办理变更手续"
theorem rule_b8ecd6139c28_12 (f : Key → Fact) :
    evaluate check_b8ecd6139c28_12 f = .opposed ↔ Opposed check_b8ecd6139c28_12 f :=
  opposed_iff _ _
example : probes check_b8ecd6139c28_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十一条（节选）　建设单位新建大跨度、大型公共建筑和超高层建筑的，应当设置建筑结构性能监测系统。
条件义务
-/
def check_f9097eda5949_11 : Clause := .duty "建设单位新建大跨度、大型公共建筑和超高层建筑的" "" "设置建筑结构性能监测系统"
theorem rule_f9097eda5949_11 (f : Key → Fact) :
    evaluate check_f9097eda5949_11 f = .opposed ↔ Opposed check_f9097eda5949_11 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十九条（节选）　房屋建筑工程委托监理的，应当将白蚁预防工程一并委托监理单位监理。
条件义务
-/
def check_f9097eda5949_19 : Clause := .duty "房屋建筑工程委托监理的" "" "将白蚁预防工程一并委托监理单位监理"
theorem rule_f9097eda5949_19 (f : Key → Fact) :
    evaluate check_f9097eda5949_19 f = .opposed ↔ Opposed check_f9097eda5949_19 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二十条（节选）　砖木结构房屋蚁害导致出现安全问题的，房屋使用安全责任人应当及时进行维修、加固。
条件义务
-/
def check_f9097eda5949_20 : Clause := .duty "砖木结构房屋蚁害导致出现安全问题的" "房屋使用安全责任人" "及时进行维修、加固"
theorem rule_f9097eda5949_20 (f : Key → Fact) :
    evaluate check_f9097eda5949_20 f = .opposed ↔ Opposed check_f9097eda5949_20 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二十三条（节选）　未按照规定开展房屋安全性鉴定或者经鉴定不符合安全使用要求的，不得从事前述活动或者出租给他人居住。
条件禁止
-/
def check_f9097eda5949_23 : Clause := .ban "未按照规定开展房屋安全性鉴定或者经鉴定不符合安全使用要求的" "" "从事前述活动或者出租给他人居住"
theorem rule_f9097eda5949_23 (f : Key → Fact) :
    evaluate check_f9097eda5949_23 f = .opposed ↔ Opposed check_f9097eda5949_23 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十二条（节选）　经鉴定属于危险房屋的，不得出租或者作为生产经营、公益事业场所。
条件禁止
-/
def check_f9097eda5949_32 : Clause := .ban "经鉴定属于危险房屋的" "" "出租或者作为生产经营、公益事业场所"
theorem rule_f9097eda5949_32 (f : Key → Fact) :
    evaluate check_f9097eda5949_32 f = .opposed ↔ Opposed check_f9097eda5949_32 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十三条（节选）　对危险房屋进行维修、加固的，应当委托具有相应资质的单位进行设计和施工。
条件义务
-/
def check_f9097eda5949_33 : Clause := .duty "对危险房屋进行维修、加固的" "" "委托具有相应资质的单位进行设计和施工"
theorem rule_f9097eda5949_33 (f : Key → Fact) :
    evaluate check_f9097eda5949_33 f = .opposed ↔ Opposed check_f9097eda5949_33 f :=
  opposed_iff _ _
example : probes check_f9097eda5949_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第十六条（节选）　物业服务企业发现物业管理服务区域内的租赁房屋未进行房屋租赁登记备案的，应当提醒房屋租赁当事人依法办理。
条件义务
-/
def check_10f9a8bd0f4f_16 : Clause := .duty "物业服务企业发现物业管理服务区域内的租赁房屋未进行房屋租赁登记备案的" "" "提醒房屋租赁当事人依法办理"
theorem rule_10f9a8bd0f4f_16 (f : Key → Fact) :
    evaluate check_10f9a8bd0f4f_16 f = .opposed ↔ Opposed check_10f9a8bd0f4f_16 f :=
  opposed_iff _ _
example : probes check_10f9a8bd0f4f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十九条（节选）　水务行政主管部门应当在易涝点等重点部位设置积水深度监测和预警信息显示设施，并将监测和预警信息与应急管理、交通运输、公安等相关部门共享。
并列义务
-/
def check_a15888d3b283_19 : Clause := .both "水务行政主管部门" "在易涝点等重点部位设置积水深度监测和预警信息显示设施" "将监测和预警信息与应急管理、交通运输、公安等相关部门共享"
theorem rule_a15888d3b283_19 (f : Key → Fact) :
    evaluate check_a15888d3b283_19 f = .opposed ↔ Opposed check_a15888d3b283_19 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二十条（节选）　新建、改建、扩建的建设项目需要配套建设排水设施的，应当与主体工程同步设计、同步施工、同步验收、同步投入使用。
条件义务
-/
def check_a15888d3b283_20 : Clause := .duty "新建、改建、扩建的建设项目需要配套建设排水设施的" "" "与主体工程同步设计、同步施工、同步验收、同步投入使用"
theorem rule_a15888d3b283_20 (f : Key → Fact) :
    evaluate check_a15888d3b283_20 f = .opposed ↔ Opposed check_a15888d3b283_20 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十条（节选）　未重建、改建或者采取临时措施的，不得拆除、改动公共排水与污水处理设施。
条件禁止
-/
def check_a15888d3b283_30 : Clause := .ban "未重建、改建或者采取临时措施的" "" "拆除、改动公共排水与污水处理设施"
theorem rule_a15888d3b283_30 (f : Key → Fact) :
    evaluate check_a15888d3b283_30 f = .opposed ↔ Opposed check_a15888d3b283_30 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十三条（节选）　自用排水设施需要接入城镇公共排水设施或者经营类的自用排水设施需要接入农村生活污水收集设施的，建设单位、产权人或者其委托的物业服务人应当向所在地的区水务行政主管部门办理排水接驳手续。
条件义务
-/
def check_a15888d3b283_33 : Clause := .duty "自用排水设施需要接入城镇公共排水设施或者经营类的自用排水设施需要接入农村生活污水收集设施的" "建设单位、产权人或者其委托的物业服务人" "向所在地的区水务行政主管部门办理排水接驳手续"
theorem rule_a15888d3b283_33 (f : Key → Fact) :
    evaluate check_a15888d3b283_33 f = .opposed ↔ Opposed check_a15888d3b283_33 f :=
  opposed_iff _ _
example : probes check_a15888d3b283_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第五条（节选）　政府行政主管部门应当对办事指南合理性进行审核，并对相关落实情况进行监督检查。
并列义务
-/
def check_8965c6c24b5d_5 : Clause := .both "政府行政主管部门" "对办事指南合理性进行审核" "对相关落实情况进行监督检查"
theorem rule_8965c6c24b5d_5 (f : Key → Fact) :
    evaluate check_8965c6c24b5d_5 f = .opposed ↔ Opposed check_8965c6c24b5d_5 f :=
  opposed_iff _ _
example : probes check_8965c6c24b5d_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十一条（节选）　学校和其他教育机构接受、使用资助或捐赠的，应当及时公布接受、使用情况。
条件义务
-/
def check_82e2f0530a7e_21 : Clause := .duty "学校和其他教育机构接受、使用资助或捐赠的" "" "及时公布接受、使用情况"
theorem rule_82e2f0530a7e_21 (f : Key → Fact) :
    evaluate check_82e2f0530a7e_21 f = .opposed ↔ Opposed check_82e2f0530a7e_21 f :=
  opposed_iff _ _
example : probes check_82e2f0530a7e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第五条（节选）　区文物执法机构发现涉及市级以上文物保护单位的违法行为的，应当立即报告市文物执法监督机构。
条件义务
-/
def check_e055e87aa3da_5 : Clause := .duty "区文物执法机构发现涉及市级以上文物保护单位的违法行为的" "" "立即报告市文物执法监督机构"
theorem rule_e055e87aa3da_5 (f : Key → Fact) :
    evaluate check_e055e87aa3da_5 f = .opposed ↔ Opposed check_e055e87aa3da_5 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十一条（节选）　市、区文物行政主管部门应当对志愿者和志愿服务组织开展文物保护活动给予指导和支持，并定期组织培训。
并列义务
-/
def check_e055e87aa3da_11 : Clause := .both "市、区文物行政主管部门" "对志愿者和志愿服务组织开展文物保护活动给予指导和支持" "定期组织培训"
theorem rule_e055e87aa3da_11 (f : Key → Fact) :
    evaluate check_e055e87aa3da_11 f = .opposed ↔ Opposed check_e055e87aa3da_11 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十六条（节选）　利用不可移动文物的，不得破坏文物历史风貌及周边环境。
条件禁止
-/
def check_e055e87aa3da_16 : Clause := .ban "利用不可移动文物的" "" "破坏文物历史风貌及周边环境"
theorem rule_e055e87aa3da_16 (f : Key → Fact) :
    evaluate check_e055e87aa3da_16 f = .opposed ↔ Opposed check_e055e87aa3da_16 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十三条（节选）　因特殊情况不能避开的，应当在施工前告知市文物行政主管部门。
条件义务
-/
def check_e055e87aa3da_33 : Clause := .duty "因特殊情况不能避开的" "" "在施工前告知市文物行政主管部门"
theorem rule_e055e87aa3da_33 (f : Key → Fact) :
    evaluate check_e055e87aa3da_33 f = .opposed ↔ Opposed check_e055e87aa3da_33 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十五条（节选）　实施原址保护给建设单位造成损失的，市或者区人民政府应当给予合理补偿。
条件义务
-/
def check_e055e87aa3da_35 : Clause := .duty "实施原址保护给建设单位造成损失的" "市或者区人民政府" "给予合理补偿"
theorem rule_e055e87aa3da_35 (f : Key → Fact) :
    evaluate check_e055e87aa3da_35 f = .opposed ↔ Opposed check_e055e87aa3da_35 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十一条（节选）　非国有文物收藏单位或者其他单位举办展览需借用国有馆藏二级以下文物的，借出的单位应当报市文物行政主管部门批准。
条件义务
-/
def check_e055e87aa3da_41 : Clause := .duty "非国有文物收藏单位或者其他单位举办展览需借用国有馆藏二级以下文物的" "借出的单位" "报市文物行政主管部门批准"
theorem rule_e055e87aa3da_41 (f : Key → Fact) :
    evaluate check_e055e87aa3da_41 f = .opposed ↔ Opposed check_e055e87aa3da_41 f :=
  opposed_iff _ _
example : probes check_e055e87aa3da_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十六条（节选）　利用互联网络经营旅行社业务的，应当取得《旅行社业务经营许可证》。
条件义务
-/
def check_f7b9a5611aae_36 : Clause := .duty "利用互联网络经营旅行社业务的" "" "取得《旅行社业务经营许可证》"
theorem rule_f7b9a5611aae_36 (f : Key → Fact) :
    evaluate check_f7b9a5611aae_36 f = .opposed ↔ Opposed check_f7b9a5611aae_36 f :=
  opposed_iff _ _
example : probes check_f7b9a5611aae_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十六条（节选）　旅游区（点）因特殊原因缩小游览范围或者减少景点的，应当在售票前明示或者降低门票价格。
条件义务
-/
def check_f7b9a5611aae_56 : Clause := .duty "旅游区（点）因特殊原因缩小游览范围或者减少景点的" "" "在售票前明示或者降低门票价格"
theorem rule_f7b9a5611aae_56 (f : Key → Fact) :
    evaluate check_f7b9a5611aae_56 f = .opposed ↔ Opposed check_f7b9a5611aae_56 f :=
  opposed_iff _ _
example : probes check_f7b9a5611aae_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十一条（节选）　民政行政管理部门的工作人员发现流浪乞讨未成年人的，应当引导、护送其前往救助保护机构接受救助。
条件义务
-/
def check_d166b0c88325_21 : Clause := .duty "民政行政管理部门的工作人员发现流浪乞讨未成年人的" "" "引导、护送其前往救助保护机构接受救助"
theorem rule_d166b0c88325_21 (f : Key → Fact) :
    evaluate check_d166b0c88325_21 f = .opposed ↔ Opposed check_d166b0c88325_21 f :=
  opposed_iff _ _
example : probes check_d166b0c88325_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十条（节选）　学校、幼儿园、托儿所和提供校车服务的企业应当在校车上安装、使用带有卫星定位功能的行驶记录仪，并接入教育行政管理部门的监控平台。
并列义务
-/
def check_d166b0c88325_30 : Clause := .both "学校、幼儿园、托儿所和提供校车服务的企业" "在校车上安装、使用带有卫星定位功能的行驶记录仪" "接入教育行政管理部门的监控平台"
theorem rule_d166b0c88325_30 (f : Key → Fact) :
    evaluate check_d166b0c88325_30 f = .opposed ↔ Opposed check_d166b0c88325_30 f :=
  opposed_iff _ _
example : probes check_d166b0c88325_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十条（节选）　对已经沉迷网络的，应当及时进行教育和心理辅导。
条件义务
-/
def check_d166b0c88325_50 : Clause := .duty "对已经沉迷网络的" "" "及时进行教育和心理辅导"
theorem rule_d166b0c88325_50 (f : Key → Fact) :
    evaluate check_d166b0c88325_50 f = .opposed ↔ Opposed check_d166b0c88325_50 f :=
  opposed_iff _ _
example : probes check_d166b0c88325_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第六条（节选）　市环境保护行政主管部门应当定期向社会公布全市和区域性的机动车排气污染监测情况及有关数据，并提供查询服务。
并列义务
-/
def check_a1515c96c81a_6 : Clause := .both "市环境保护行政主管部门" "定期向社会公布全市和区域性的机动车排气污染监测情况及有关数据" "提供查询服务"
theorem rule_a1515c96c81a_6 (f : Key → Fact) :
    evaluate check_a1515c96c81a_6 f = .opposed ↔ Opposed check_a1515c96c81a_6 f :=
  opposed_iff _ _
example : probes check_a1515c96c81a_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十三条（节选）　在用机动车不符合规定的污染物排放标准且无法修复的，应当依法强制报废并办理注销登记。
条件义务
-/
def check_a1515c96c81a_13 : Clause := .duty "在用机动车不符合规定的污染物排放标准且无法修复的" "" "依法强制报废并办理注销登记"
theorem rule_a1515c96c81a_13 (f : Key → Fact) :
    evaluate check_a1515c96c81a_13 f = .opposed ↔ Opposed check_a1515c96c81a_13 f :=
  opposed_iff _ _
example : probes check_a1515c96c81a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十条（节选）　环境保护行政主管部门和有关行政管理部门应当加强对从事机动车排气污染检测的机构日常检测活动的监管，并对经其检测的机动车进行排气污染抽检。
并列义务
-/
def check_a1515c96c81a_20 : Clause := .both "环境保护行政主管部门和有关行政管理部门" "加强对从事机动车排气污染检测的机构日常检测活动的监管" "对经其检测的机动车进行排气污染抽检"
theorem rule_a1515c96c81a_20 (f : Key → Fact) :
    evaluate check_a1515c96c81a_20 f = .opposed ↔ Opposed check_a1515c96c81a_20 f :=
  opposed_iff _ _
example : probes check_a1515c96c81a_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
