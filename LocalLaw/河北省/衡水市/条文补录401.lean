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

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第三十条（节选）　单位和个人发现走失犬、无主犬的，应当及时向公安机关报告。
条件义务
-/
def check_12861f829f4b_30 : Clause := .duty "单位和个人发现走失犬、无主犬的" "" "及时向公安机关报告"
theorem rule_12861f829f4b_30 (f : Key → Fact) :
    evaluate check_12861f829f4b_30 f = .opposed ↔ Opposed check_12861f829f4b_30 f :=
  opposed_iff _ _
example : probes check_12861f829f4b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十二条（节选）　市、县级人民政府应当按照国家和本省要求稳步推进长期护理保险制度，并在组织实施、经费保障、人员配置等方面给予支持。
并列义务
-/
def check_43f60a68e5f4_42 : Clause := .both "市、县级人民政府" "按照国家和本省要求稳步推进长期护理保险制度" "在组织实施、经费保障、人员配置等方面给予支持"
theorem rule_43f60a68e5f4_42 (f : Key → Fact) :
    evaluate check_43f60a68e5f4_42 f = .opposed ↔ Opposed check_43f60a68e5f4_42 f :=
  opposed_iff _ _
example : probes check_43f60a68e5f4_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十七条（节选）　已有地下水取水工程未安装计量设施的，应当按照水行政主管部门规定的期限安装。
条件义务
-/
def check_c03a27a1bde6_17 : Clause := .duty "已有地下水取水工程未安装计量设施的" "" "按照水行政主管部门规定的期限安装"
theorem rule_c03a27a1bde6_17 (f : Key → Fact) :
    evaluate check_c03a27a1bde6_17 f = .opposed ↔ Opposed check_c03a27a1bde6_17 f :=
  opposed_iff _ _
example : probes check_c03a27a1bde6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十一条（节选）　卫生健康行政主管部门应当加强对本行政区域内供水单位供水和用户水龙头出水水质的卫生监督监测，并定期向社会公布监测信息。
并列义务
-/
def check_08883c70dd4b_11 : Clause := .both "卫生健康行政主管部门" "加强对本行政区域内供水单位供水和用户水龙头出水水质的卫生监督监测" "定期向社会公布监测信息"
theorem rule_08883c70dd4b_11 (f : Key → Fact) :
    evaluate check_08883c70dd4b_11 f = .opposed ↔ Opposed check_08883c70dd4b_11 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十一条（节选）　施工可能影响供水设施安全的，建设单位应当与供水单位签订供水设施保护协议。
条件义务
-/
def check_08883c70dd4b_21 : Clause := .duty "施工可能影响供水设施安全的" "建设单位" "与供水单位签订供水设施保护协议"
theorem rule_08883c70dd4b_21 (f : Key → Fact) :
    evaluate check_08883c70dd4b_21 f = .opposed ↔ Opposed check_08883c70dd4b_21 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十七条（节选）　新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_08883c70dd4b_27 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_08883c70dd4b_27 (f : Key → Fact) :
    evaluate check_08883c70dd4b_27 f = .opposed ↔ Opposed check_08883c70dd4b_27 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十九条（节选）　二次供水设施委托维护管理的，应当签订二次供水服务协议。
条件义务
-/
def check_08883c70dd4b_29 : Clause := .duty "二次供水设施委托维护管理的" "" "签订二次供水服务协议"
theorem rule_08883c70dd4b_29 (f : Key → Fact) :
    evaluate check_08883c70dd4b_29 f = .opposed ↔ Opposed check_08883c70dd4b_29 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十一条（节选）　用户故意或者过失致使结算水表损坏的，应当依法予以赔偿。
条件义务
-/
def check_08883c70dd4b_41 : Clause := .duty "用户故意或者过失致使结算水表损坏的" "" "依法予以赔偿"
theorem rule_08883c70dd4b_41 (f : Key → Fact) :
    evaluate check_08883c70dd4b_41 f = .opposed ↔ Opposed check_08883c70dd4b_41 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十六条（节选）　对未核定公布为文物保护单位的不可移动文物无法实施原址保护的，应当实施迁移异地保护或者考古发掘。
条件义务
-/
def check_ccd1e62d2979_16 : Clause := .duty "对未核定公布为文物保护单位的不可移动文物无法实施原址保护的" "" "实施迁移异地保护或者考古发掘"
theorem rule_ccd1e62d2979_16 (f : Key → Fact) :
    evaluate check_ccd1e62d2979_16 f = .opposed ↔ Opposed check_ccd1e62d2979_16 f :=
  opposed_iff _ _
example : probes check_ccd1e62d2979_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十七条（节选）　经依法批准迁移不可移动文物的，文物行政主管部门应当依法组织验收。
条件义务
-/
def check_ccd1e62d2979_17 : Clause := .duty "经依法批准迁移不可移动文物的" "文物行政主管部门" "依法组织验收"
theorem rule_ccd1e62d2979_17 (f : Key → Fact) :
    evaluate check_ccd1e62d2979_17 f = .opposed ↔ Opposed check_ccd1e62d2979_17 f :=
  opposed_iff _ _
example : probes check_ccd1e62d2979_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十九条（节选）　县（市、区）人民政府文物行政主管部门应当与国有不可移动文物的使用人签订文物保护责任书，并报市人民政府文物行政主管部门备案。
并列义务
-/
def check_ccd1e62d2979_19 : Clause := .both "县（市、区）人民政府文物行政主管部门" "与国有不可移动文物的使用人签订文物保护责任书" "报市人民政府文物行政主管部门备案"
theorem rule_ccd1e62d2979_19 (f : Key → Fact) :
    evaluate check_ccd1e62d2979_19 f = .opposed ↔ Opposed check_ccd1e62d2979_19 f :=
  opposed_iff _ _
example : probes check_ccd1e62d2979_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第二十条（节选）　召开业主大会会议的，业主委员会应当于会议召开十五日前将会议议题及其具体内容、时间、地点、方式等在物业管理区域内显著位置公示。
条件义务
-/
def check_56d1cfab6dd6_20 : Clause := .duty "召开业主大会会议的" "业主委员会" "于会议召开十五日前将会议议题及其具体内容、时间、地点、方式等在物业管理区域内显著位置公示"
theorem rule_56d1cfab6dd6_20 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_20 f = .opposed ↔ Opposed check_56d1cfab6dd6_20 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十九条（节选）　业主大会选聘物业服务企业提供物业服务的，应当将服务内容、标准、期限、选聘方法以及选聘结果向业主公示。
条件义务
-/
def check_56d1cfab6dd6_39 : Clause := .duty "业主大会选聘物业服务企业提供物业服务的" "" "将服务内容、标准、期限、选聘方法以及选聘结果向业主公示"
theorem rule_56d1cfab6dd6_39 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_39 f = .opposed ↔ Opposed check_56d1cfab6dd6_39 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四十三条（节选）　业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的，应当及时将相关情况告知物业服务人。
条件义务
-/
def check_56d1cfab6dd6_43 : Clause := .duty "业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的" "" "及时将相关情况告知物业服务人"
theorem rule_56d1cfab6dd6_43 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_43 f = .opposed ↔ Opposed check_56d1cfab6dd6_43 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四十九条（节选）　住房和城乡建设主管部门应当对物业服务企业及其项目经理进行信用评价，并记入市物业服务企业信用信息管理平台。
并列义务
-/
def check_56d1cfab6dd6_49 : Clause := .both "住房和城乡建设主管部门" "对物业服务企业及其项目经理进行信用评价" "记入市物业服务企业信用信息管理平台"
theorem rule_56d1cfab6dd6_49 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_49 f = .opposed ↔ Opposed check_56d1cfab6dd6_49 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十五条（节选）　维修资金余额不足首期筹集金额百分之三十的，业主委员会或者物业管理委员会应当及时通知、督促业主续交。
条件义务
-/
def check_56d1cfab6dd6_55 : Clause := .duty "维修资金余额不足首期筹集金额百分之三十的" "业主委员会或者物业管理委员会" "及时通知、督促业主续交"
theorem rule_56d1cfab6dd6_55 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_55 f = .opposed ↔ Opposed check_56d1cfab6dd6_55 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第十一条（节选）　危险废物重点监管单位应当在出入口、贮存库、处置设施、产生设施等重要点位安装视频监控，并与固体废物污染环境防治信息平台联网。
并列义务
-/
def check_30e576357e9a_11 : Clause := .both "危险废物重点监管单位" "在出入口、贮存库、处置设施、产生设施等重要点位安装视频监控" "与固体废物污染环境防治信息平台联网"
theorem rule_30e576357e9a_11 (f : Key → Fact) :
    evaluate check_30e576357e9a_11 f = .opposed ↔ Opposed check_30e576357e9a_11 f :=
  opposed_iff _ _
example : probes check_30e576357e9a_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第十六条（节选）　出租人发现承租人利用出租场所从事生态环境违法行为的，应当向生态环境主管部门报告。
条件义务
-/
def check_30e576357e9a_16 : Clause := .duty "出租人发现承租人利用出租场所从事生态环境违法行为的" "" "向生态环境主管部门报告"
theorem rule_30e576357e9a_16 (f : Key → Fact) :
    evaluate check_30e576357e9a_16 f = .opposed ↔ Opposed check_30e576357e9a_16 f :=
  opposed_iff _ _
example : probes check_30e576357e9a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第十九条（节选）　赔偿义务人不同意磋商或者经磋商未达成一致的，赔偿权利人及其指定的部门或者机构应当依法提起生态环境损害赔偿诉讼。
条件义务
-/
def check_30e576357e9a_19 : Clause := .duty "赔偿义务人不同意磋商或者经磋商未达成一致的" "赔偿权利人及其指定的部门或者机构" "依法提起生态环境损害赔偿诉讼"
theorem rule_30e576357e9a_19 (f : Key → Fact) :
    evaluate check_30e576357e9a_19 f = .opposed ↔ Opposed check_30e576357e9a_19 f :=
  opposed_iff _ _
example : probes check_30e576357e9a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第五条（节选）　市、县（市、区）人民政府应当将生态环境教育纳入国民经济和社会发展计划，并组织实施。
并列义务
-/
def check_64c2593cbcf4_5 : Clause := .both "市、县（市、区）人民政府" "将生态环境教育纳入国民经济和社会发展计划" "组织实施"
theorem rule_64c2593cbcf4_5 (f : Key → Fact) :
    evaluate check_64c2593cbcf4_5 f = .opposed ↔ Opposed check_64c2593cbcf4_5 f :=
  opposed_iff _ _
example : probes check_64c2593cbcf4_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第三十六条（节选）　紧急情况下要求有关单位采取紧急处置措施的，应当随后补发特种设备安全监察指令。
条件义务
-/
def check_3c3275fb22f5_36 : Clause := .duty "紧急情况下要求有关单位采取紧急处置措施的" "" "随后补发特种设备安全监察指令"
theorem rule_3c3275fb22f5_36 (f : Key → Fact) :
    evaluate check_3c3275fb22f5_36 f = .opposed ↔ Opposed check_3c3275fb22f5_36 f :=
  opposed_iff _ _
example : probes check_3c3275fb22f5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十一条（节选）　市、县（市、区）文化主管部门应当依法组织认定非物质文化遗产代表性项目的代表性传承人、保护单位，并向社会公布。
并列义务
-/
def check_21ca395ce06e_11 : Clause := .both "市、县（市、区）文化主管部门" "依法组织认定非物质文化遗产代表性项目的代表性传承人、保护单位" "向社会公布"
theorem rule_21ca395ce06e_11 (f : Key → Fact) :
    evaluate check_21ca395ce06e_11 f = .opposed ↔ Opposed check_21ca395ce06e_11 f :=
  opposed_iff _ _
example : probes check_21ca395ce06e_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十二条（节选）　对列入非物质文化遗产代表性项目名录的，市、县（市、区）文化主管部门应当组织项目保护单位制定项目保护规划。
条件义务
-/
def check_21ca395ce06e_12 : Clause := .duty "对列入非物质文化遗产代表性项目名录的" "市、县（市、区）文化主管部门" "组织项目保护单位制定项目保护规划"
theorem rule_21ca395ce06e_12 (f : Key → Fact) :
    evaluate check_21ca395ce06e_12 f = .opposed ↔ Opposed check_21ca395ce06e_12 f :=
  opposed_iff _ _
example : probes check_21ca395ce06e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十五条（节选）　市、有关县级人民政府应当根据衡水湖水质保护需要依法划定畜禽养殖禁养区，并向社会公布。
并列义务
-/
def check_d15d64d8fec7_25 : Clause := .both "市、有关县级人民政府" "根据衡水湖水质保护需要依法划定畜禽养殖禁养区" "向社会公布"
theorem rule_d15d64d8fec7_25 (f : Key → Fact) :
    evaluate check_d15d64d8fec7_25 f = .opposed ↔ Opposed check_d15d64d8fec7_25 f :=
  opposed_iff _ _
example : probes check_d15d64d8fec7_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
