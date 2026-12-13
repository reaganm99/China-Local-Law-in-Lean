import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十九条（节选）　省商务、口岸主管部门按照各自职责建立综合管理服务平台，提供信息对接、政策推送等服务，实现海关、海事、边防检查、税务、外汇、邮政管理等部门之间信息互换、数据共享、监管互认、执法互助。
授权范围和办理记录
-/
def check_908c937e56f6_19 : Rule :=
  ⟨"省商务、口岸主管部门", .authorization, "按照各自职责", "建立综合管理服务平台，提供信息对接、政策推送等服务，实现海关、海事、边防检查、税务、外汇、邮政管理等部门之间信息互换、数据共享、监管互认、执法互助"⟩
theorem rule_908c937e56f6_19 (e : Evidence) :
    review check_908c937e56f6_19 e = .recorded ↔ e.scope check_908c937e56f6_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_908c937e56f6_19 e = .yes ∧ e.record check_908c937e56f6_19.action = .yes ∧
      e.follows check_908c937e56f6_19.basis check_908c937e56f6_19.action = .yes :=
  recorded_iff check_908c937e56f6_19 e
example : tests check_908c937e56f6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第四十一条（节选）　乡镇人民代表大会代表的选举，民生实事项目人大代表票决，依照《浙江省县、乡两级人民代表大会代表选举实施细则》《浙江省民生实事项目人大代表票决制规定》执行。
明示办理依据和办理记录
-/
def check_9b4fa6d2f573_41 : Rule :=
  ⟨"乡镇人民代表大会代表的选举，民生实事项目人大代表票决，", .standard, "依照《浙江省县、乡两级人民代表大会代表选举实施细则》《浙江省民生实事项目人大代表票决制规定》", "执行"⟩
theorem rule_9b4fa6d2f573_41 (e : Evidence) :
    review check_9b4fa6d2f573_41 e = .recorded ↔ e.scope check_9b4fa6d2f573_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9b4fa6d2f573_41 e = .yes ∧ e.record check_9b4fa6d2f573_41.action = .yes ∧
      e.follows check_9b4fa6d2f573_41.basis check_9b4fa6d2f573_41.action = .yes :=
  recorded_iff check_9b4fa6d2f573_41 e
example : tests check_9b4fa6d2f573_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十一条（节选）　法规案的提出、审议按照《浙江省地方立法条例》执行。
明示办理依据和办理记录
-/
def check_c378060d1ceb_31 : Rule :=
  ⟨"法规案的提出、审议", .standard, "按照《浙江省地方立法条例》", "执行"⟩
theorem rule_c378060d1ceb_31 (e : Evidence) :
    review check_c378060d1ceb_31 e = .recorded ↔ e.scope check_c378060d1ceb_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c378060d1ceb_31 e = .yes ∧ e.record check_c378060d1ceb_31.action = .yes ∧
      e.follows check_c378060d1ceb_31.basis check_c378060d1ceb_31.action = .yes :=
  recorded_iff check_c378060d1ceb_31 e
example : tests check_c378060d1ceb_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十七条（节选）　主席团根据各代表团和省人民代表大会财政经济委员会的审查意见，对关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、关于上一年度财政预算执行情况和本年度财政预算草案的报告，提出相应的决议草案，提交省人民代表大会全体会议表决。
所据情况和办理记录
-/
def check_c378060d1ceb_37 : Rule :=
  ⟨"主席团", .circumstance, "根据各代表团和省人民代表大会财政经济委员会的审查意见", "对关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、关于上一年度财政预算执行情况和本年度财政预算草案的报告，提出相应的决议草案，提交省人民代表大会全体会议表决"⟩
theorem rule_c378060d1ceb_37 (e : Evidence) :
    review check_c378060d1ceb_37 e = .recorded ↔ e.scope check_c378060d1ceb_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c378060d1ceb_37 e = .yes ∧ e.record check_c378060d1ceb_37.action = .yes ∧
      e.follows check_c378060d1ceb_37.basis check_c378060d1ceb_37.action = .yes :=
  recorded_iff check_c378060d1ceb_37 e
example : tests check_c378060d1ceb_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第七条（节选）　本省与上海市、江苏省、安徽省按照国家规定推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围。
明示办理依据和办理记录
-/
def check_37a56fd84efd_7 : Rule :=
  ⟨"本省与上海市、江苏省、安徽省", .standard, "按照国家规定", "推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围"⟩
theorem rule_37a56fd84efd_7 (e : Evidence) :
    review check_37a56fd84efd_7 e = .recorded ↔ e.scope check_37a56fd84efd_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37a56fd84efd_7 e = .yes ∧ e.record check_37a56fd84efd_7.action = .yes ∧
      e.follows check_37a56fd84efd_7.basis check_37a56fd84efd_7.action = .yes :=
  recorded_iff check_37a56fd84efd_7 e
example : tests check_37a56fd84efd_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第二条（节选）　对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构进行劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_6dd90267e2bc_2 : Rule :=
  ⟨"对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构进行劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_6dd90267e2bc_2 (e : Evidence) :
    review check_6dd90267e2bc_2 e = .recorded ↔ e.scope check_6dd90267e2bc_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6dd90267e2bc_2 e = .yes ∧ e.record check_6dd90267e2bc_2.action = .yes ∧
      e.follows check_6dd90267e2bc_2.basis check_6dd90267e2bc_2.action = .yes :=
  recorded_iff check_6dd90267e2bc_2 e
example : tests check_6dd90267e2bc_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第五条（节选）　各级工会依照《中华人民共和国劳动法》和《中华人民共和国工会法》的规定，依法维护劳动者的合法权益，对用人单位遵守劳动保障法律、法规、规章的情况进行监督。
明示办理依据和办理记录
-/
def check_6dd90267e2bc_5 : Rule :=
  ⟨"各级工会", .standard, "依照《中华人民共和国劳动法》和《中华人民共和国工会法》的规定", "依法维护劳动者的合法权益，对用人单位遵守劳动保障法律、法规、规章的情况进行监督"⟩
theorem rule_6dd90267e2bc_5 (e : Evidence) :
    review check_6dd90267e2bc_5 e = .recorded ↔ e.scope check_6dd90267e2bc_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6dd90267e2bc_5 e = .yes ∧ e.record check_6dd90267e2bc_5.action = .yes ∧
      e.follows check_6dd90267e2bc_5.basis check_6dd90267e2bc_5.action = .yes :=
  recorded_iff check_6dd90267e2bc_5 e
example : tests check_6dd90267e2bc_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十二条（节选）　省住房城乡建设主管部门根据本省气候特征和工程建设标准依法制定太阳能、浅层地热能、空气能等可再生能源建筑利用的地方标准。
明示办理依据和办理记录
-/
def check_b1a3141355f3_12 : Rule :=
  ⟨"省住房城乡建设主管部门", .standard, "根据本省气候特征和工程建设标准", "依法制定太阳能、浅层地热能、空气能等可再生能源建筑利用的地方标准"⟩
theorem rule_b1a3141355f3_12 (e : Evidence) :
    review check_b1a3141355f3_12 e = .recorded ↔ e.scope check_b1a3141355f3_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b1a3141355f3_12 e = .yes ∧ e.record check_b1a3141355f3_12.action = .yes ∧
      e.follows check_b1a3141355f3_12.basis check_b1a3141355f3_12.action = .yes :=
  recorded_iff check_b1a3141355f3_12 e
example : tests check_b1a3141355f3_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十六条（节选）　司法鉴定机构和司法鉴定人申请变更、延续、注销登记的具体程序，依照本条例第十一条、第十二条规定的程序办理。
明示办理依据和办理记录
-/
def check_e4ea9ff0f7c0_16 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人申请变更、延续、注销登记的具体程序，", .standard, "依照本条例第十一条、第十二条规定的程序", "办理"⟩
theorem rule_e4ea9ff0f7c0_16 (e : Evidence) :
    review check_e4ea9ff0f7c0_16 e = .recorded ↔ e.scope check_e4ea9ff0f7c0_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4ea9ff0f7c0_16 e = .yes ∧ e.record check_e4ea9ff0f7c0_16.action = .yes ∧
      e.follows check_e4ea9ff0f7c0_16.basis check_e4ea9ff0f7c0_16.action = .yes :=
  recorded_iff check_e4ea9ff0f7c0_16 e
example : tests check_e4ea9ff0f7c0_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十二条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《浙江省预算审查监督条例》、省人民代表大会常务委员会的有关决定，确定对决算草案和预算执行情况报告的重点审查内容。
明示办理依据和办理记录
-/
def check_7dd7269b174e_22 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《浙江省预算审查监督条例》、省人民代表大会常务委员会的有关决定", "确定对决算草案和预算执行情况报告的重点审查内容"⟩
theorem rule_7dd7269b174e_22 (e : Evidence) :
    review check_7dd7269b174e_22 e = .recorded ↔ e.scope check_7dd7269b174e_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7dd7269b174e_22 e = .yes ∧ e.record check_7dd7269b174e_22.action = .yes ∧
      e.follows check_7dd7269b174e_22.basis check_7dd7269b174e_22.action = .yes :=
  recorded_iff check_7dd7269b174e_22 e
example : tests check_7dd7269b174e_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十八条（节选）　常务委员会开展规范性文件备案审查的具体程序和要求等，依照监督法、全国人民代表大会常务委员会的有关决定和《浙江省各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定执行。
明示办理依据和办理记录
-/
def check_7dd7269b174e_38 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查的具体程序和要求等，", .standard, "依照监督法、全国人民代表大会常务委员会的有关决定和《浙江省各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定", "执行"⟩
theorem rule_7dd7269b174e_38 (e : Evidence) :
    review check_7dd7269b174e_38 e = .recorded ↔ e.scope check_7dd7269b174e_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7dd7269b174e_38 e = .yes ∧ e.record check_7dd7269b174e_38.action = .yes ∧
      e.follows check_7dd7269b174e_38.basis check_7dd7269b174e_38.action = .yes :=
  recorded_iff check_7dd7269b174e_38 e
example : tests check_7dd7269b174e_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第八十一条（节选）　办理建设工程规划许可、竣工规划核实手续时对建筑面积的计算，按照国家和省房产测量规范执行。
明示办理依据和办理记录
-/
def check_60cad60d0f0b_81 : Rule :=
  ⟨"办理建设工程规划许可、竣工规划核实手续时对建筑面积的计算，", .standard, "按照国家和省房产测量规范", "执行"⟩
theorem rule_60cad60d0f0b_81 (e : Evidence) :
    review check_60cad60d0f0b_81 e = .recorded ↔ e.scope check_60cad60d0f0b_81.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_60cad60d0f0b_81 e = .yes ∧ e.record check_60cad60d0f0b_81.action = .yes ∧
      e.follows check_60cad60d0f0b_81.basis check_60cad60d0f0b_81.action = .yes :=
  recorded_iff check_60cad60d0f0b_81 e
example : tests check_60cad60d0f0b_81 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十三条（节选）　国土空间相关专项规划由自然资源主管部门或者行业主管部门按照国家和省规定的职责组织编制。
授权范围和办理记录
-/
def check_e17812b3f9ad_13 : Rule :=
  ⟨"国土空间相关专项规划由自然资源主管部门或者行业主管部门", .authorization, "按照国家和省规定的职责", "组织编制"⟩
theorem rule_e17812b3f9ad_13 (e : Evidence) :
    review check_e17812b3f9ad_13 e = .recorded ↔ e.scope check_e17812b3f9ad_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e17812b3f9ad_13 e = .yes ∧ e.record check_e17812b3f9ad_13.action = .yes ∧
      e.follows check_e17812b3f9ad_13.basis check_e17812b3f9ad_13.action = .yes :=
  recorded_iff check_e17812b3f9ad_13 e
example : tests check_e17812b3f9ad_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十二条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_c36d7bfedabb_62 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_c36d7bfedabb_62 (e : Evidence) :
    review check_c36d7bfedabb_62 e = .recorded ↔ e.scope check_c36d7bfedabb_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c36d7bfedabb_62 e = .yes ∧ e.record check_c36d7bfedabb_62.action = .yes ∧
      e.follows check_c36d7bfedabb_62.basis check_c36d7bfedabb_62.action = .yes :=
  recorded_iff check_c36d7bfedabb_62 e
example : tests check_c36d7bfedabb_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十条（节选）　省的地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_c36d7bfedabb_90 : Rule :=
  ⟨"省的地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_c36d7bfedabb_90 (e : Evidence) :
    review check_c36d7bfedabb_90 e = .recorded ↔ e.scope check_c36d7bfedabb_90.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c36d7bfedabb_90 e = .yes ∧ e.record check_c36d7bfedabb_90.action = .yes ∧
      e.follows check_c36d7bfedabb_90.basis check_c36d7bfedabb_90.action = .yes :=
  recorded_iff check_c36d7bfedabb_90 e
example : tests check_c36d7bfedabb_90 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十六条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席、副主席根据主席团的安排，组织本级人民代表大会代表或者受委托组织上一级人民代表大会代表开展闭会期间的活动。
明示办理依据和办理记录
-/
def check_476f77a6b93b_16 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席、副主席", .standard, "根据主席团的安排", "组织本级人民代表大会代表或者受委托组织上一级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_476f77a6b93b_16 (e : Evidence) :
    review check_476f77a6b93b_16 e = .recorded ↔ e.scope check_476f77a6b93b_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_476f77a6b93b_16 e = .yes ∧ e.record check_476f77a6b93b_16.action = .yes ∧
      e.follows check_476f77a6b93b_16.basis check_476f77a6b93b_16.action = .yes :=
  recorded_iff check_476f77a6b93b_16 e
example : tests check_476f77a6b93b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十七条（节选）　代表活动经费，由本级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，根据实际需要，提出计划，列入本级财政预算，专款专用。
所据情况和办理记录
-/
def check_476f77a6b93b_37 : Rule :=
  ⟨"代表活动经费，由本级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，", .circumstance, "根据实际需要", "提出计划，列入本级财政预算，专款专用"⟩
theorem rule_476f77a6b93b_37 (e : Evidence) :
    review check_476f77a6b93b_37 e = .recorded ↔ e.scope check_476f77a6b93b_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_476f77a6b93b_37 e = .yes ∧ e.record check_476f77a6b93b_37.action = .yes ∧
      e.follows check_476f77a6b93b_37.basis check_476f77a6b93b_37.action = .yes :=
  recorded_iff check_476f77a6b93b_37 e
example : tests check_476f77a6b93b_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第六条（节选）　村民委员会的成员按照《浙江省村民委员会选举办法》选举产生。
明示办理依据和办理记录
-/
def check_d911870738d1_6 : Rule :=
  ⟨"村民委员会的成员", .standard, "按照《浙江省村民委员会选举办法》", "选举产生"⟩
theorem rule_d911870738d1_6 (e : Evidence) :
    review check_d911870738d1_6 e = .recorded ↔ e.scope check_d911870738d1_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d911870738d1_6 e = .yes ∧ e.record check_d911870738d1_6.action = .yes ∧
      e.follows check_d911870738d1_6.basis check_d911870738d1_6.action = .yes :=
  recorded_iff check_d911870738d1_6 e
example : tests check_d911870738d1_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三条（节选）　审计机关依照法律、法规规定的职责、权限和程序进行审计监督。
明示办理依据和办理记录
-/
def check_0c47ceb99515_3 : Rule :=
  ⟨"审计机关", .standard, "依照法律、法规规定的职责、权限和程序", "进行审计监督"⟩
theorem rule_0c47ceb99515_3 (e : Evidence) :
    review check_0c47ceb99515_3 e = .recorded ↔ e.scope check_0c47ceb99515_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c47ceb99515_3 e = .yes ∧ e.record check_0c47ceb99515_3.action = .yes ∧
      e.follows check_0c47ceb99515_3.basis check_0c47ceb99515_3.action = .yes :=
  recorded_iff check_0c47ceb99515_3 e
example : tests check_0c47ceb99515_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十七条（节选）　建设工程质量监督机构应建立健全质量监督检查机制，按照法律、法规和工程技术标准，采取定点抽查、随机巡查等方式，对建筑物及其构配件、商品混凝土的质量实施监督检查。
明示办理依据和办理记录
-/
def check_8ef5f872e704_37 : Rule :=
  ⟨"建设工程质量监督机构应建立健全质量监督检查机制，", .standard, "按照法律、法规和工程技术标准", "采取定点抽查、随机巡查等方式，对建筑物及其构配件、商品混凝土的质量实施监督检查"⟩
theorem rule_8ef5f872e704_37 (e : Evidence) :
    review check_8ef5f872e704_37 e = .recorded ↔ e.scope check_8ef5f872e704_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ef5f872e704_37 e = .yes ∧ e.record check_8ef5f872e704_37.action = .yes ∧
      e.follows check_8ef5f872e704_37.basis check_8ef5f872e704_37.action = .yes :=
  recorded_iff check_8ef5f872e704_37 e
example : tests check_8ef5f872e704_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第五条（节选）　文化广电旅游、海事、渔业等有关部门，按照规定职责负责本系统（行业）无线电管理的有关工作。
授权范围和办理记录
-/
def check_733d5bc98035_5 : Rule :=
  ⟨"文化广电旅游、海事、渔业等有关部门，", .authorization, "按照规定职责", "负责本系统（行业）无线电管理的有关工作"⟩
theorem rule_733d5bc98035_5 (e : Evidence) :
    review check_733d5bc98035_5 e = .recorded ↔ e.scope check_733d5bc98035_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_733d5bc98035_5 e = .yes ∧ e.record check_733d5bc98035_5.action = .yes ∧
      e.follows check_733d5bc98035_5.basis check_733d5bc98035_5.action = .yes :=
  recorded_iff check_733d5bc98035_5 e
example : tests check_733d5bc98035_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十条（节选）　鼓励社会团体、企业事业单位等根据本单位实际，对在标准化工作中作出显著成绩的个人给予奖励，并将其主导或者参与标准制定情况纳入个人工作业绩考核指标，作为申报职称的业绩成果。
所据情况和办理记录
-/
def check_93dc882ded32_50 : Rule :=
  ⟨"鼓励社会团体、企业事业单位等", .circumstance, "根据本单位实际", "对在标准化工作中作出显著成绩的个人给予奖励，并将其主导或者参与标准制定情况纳入个人工作业绩考核指标，作为申报职称的业绩成果"⟩
theorem rule_93dc882ded32_50 (e : Evidence) :
    review check_93dc882ded32_50 e = .recorded ↔ e.scope check_93dc882ded32_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_93dc882ded32_50 e = .yes ∧ e.record check_93dc882ded32_50.action = .yes ∧
      e.follows check_93dc882ded32_50.basis check_93dc882ded32_50.action = .yes :=
  recorded_iff check_93dc882ded32_50 e
example : tests check_93dc882ded32_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第八条（节选）　全省渔港布局规划和渔港建设规划的调整，按照本条例第五条、第六条规定的程序办理。
明示办理依据和办理记录
-/
def check_2b02537c1054_8 : Rule :=
  ⟨"全省渔港布局规划和渔港建设规划的调整，", .standard, "按照本条例第五条、第六条规定的程序", "办理"⟩
theorem rule_2b02537c1054_8 (e : Evidence) :
    review check_2b02537c1054_8 e = .recorded ↔ e.scope check_2b02537c1054_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b02537c1054_8 e = .yes ∧ e.record check_2b02537c1054_8.action = .yes ∧
      e.follows check_2b02537c1054_8.basis check_2b02537c1054_8.action = .yes :=
  recorded_iff check_2b02537c1054_8 e
example : tests check_2b02537c1054_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十九条（节选）　渔港水域的交通安全由渔政渔港监督管理机构按照《中华人民共和国海上交通安全法》、《中华人民共和国渔港水域交通安全管理条例》和《中华人民共和国内河交通安全管理条例》的规定实施监督管理。
明示办理依据和办理记录
-/
def check_2b02537c1054_19 : Rule :=
  ⟨"渔港水域的交通安全由渔政渔港监督管理机构", .standard, "按照《中华人民共和国海上交通安全法》、《中华人民共和国渔港水域交通安全管理条例》和《中华人民共和国内河交通安全管理条例》的规定", "实施监督管理"⟩
theorem rule_2b02537c1054_19 (e : Evidence) :
    review check_2b02537c1054_19 e = .recorded ↔ e.scope check_2b02537c1054_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b02537c1054_19 e = .yes ∧ e.record check_2b02537c1054_19.action = .yes ∧
      e.follows check_2b02537c1054_19.basis check_2b02537c1054_19.action = .yes :=
  recorded_iff check_2b02537c1054_19 e
example : tests check_2b02537c1054_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十条（节选）　建立健全省级生态环境保护督察制度，对设区的市、县（市、区）、有关部门执行生态环境保护法律法规、贯彻落实生态文明建设和生态环境保护决策部署、生态环境保护目标完成情况、突出生态环境问题整治等情况，按照省有关规定进行督察。
明示办理依据和办理记录
-/
def check_2f965052cd82_60 : Rule :=
  ⟨"建立健全省级生态环境保护督察制度，对设区的市、县（市、区）、有关部门执行生态环境保护法律法规、贯彻落实生态文明建设和生态环境保护决策部署、生态环境保护目标完成情况、突出生态环境问题整治等情况，", .standard, "按照省有关规定", "进行督察"⟩
theorem rule_2f965052cd82_60 (e : Evidence) :
    review check_2f965052cd82_60 e = .recorded ↔ e.scope check_2f965052cd82_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2f965052cd82_60 e = .yes ∧ e.record check_2f965052cd82_60.action = .yes ∧
      e.follows check_2f965052cd82_60.basis check_2f965052cd82_60.action = .yes :=
  recorded_iff check_2f965052cd82_60 e
example : tests check_2f965052cd82_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第十条（节选）　其他有关部门和单位按照各自职责，做好红色资源保护传承的相关工作。
授权范围和办理记录
-/
def check_a0a93f3d2fce_10 : Rule :=
  ⟨"其他有关部门和单位", .authorization, "按照各自职责", "做好红色资源保护传承的相关工作"⟩
theorem rule_a0a93f3d2fce_10 (e : Evidence) :
    review check_a0a93f3d2fce_10 e = .recorded ↔ e.scope check_a0a93f3d2fce_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a0a93f3d2fce_10 e = .yes ∧ e.record check_a0a93f3d2fce_10.action = .yes ∧
      e.follows check_a0a93f3d2fce_10.basis check_a0a93f3d2fce_10.action = .yes :=
  recorded_iff check_a0a93f3d2fce_10 e
example : tests check_a0a93f3d2fce_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十五条（节选）　退职人员基本养老金按照退休人员基本养老金的计发办法执行。
明示办理依据和办理记录
-/
def check_e81b1a594a42_35 : Rule :=
  ⟨"退职人员基本养老金", .standard, "按照退休人员基本养老金的计发办法", "执行"⟩
theorem rule_e81b1a594a42_35 (e : Evidence) :
    review check_e81b1a594a42_35 e = .recorded ↔ e.scope check_e81b1a594a42_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e81b1a594a42_35 e = .yes ∧ e.record check_e81b1a594a42_35.action = .yes ∧
      e.follows check_e81b1a594a42_35.basis check_e81b1a594a42_35.action = .yes :=
  recorded_iff check_e81b1a594a42_35 e
example : tests check_e81b1a594a42_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十九条（节选）　省人民政府根据本条例制定实施办法。
明示办理依据和办理记录
-/
def check_e81b1a594a42_59 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_e81b1a594a42_59 (e : Evidence) :
    review check_e81b1a594a42_59 e = .recorded ↔ e.scope check_e81b1a594a42_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e81b1a594a42_59 e = .yes ∧ e.record check_e81b1a594a42_59.action = .yes ∧
      e.follows check_e81b1a594a42_59.basis check_e81b1a594a42_59.action = .yes :=
  recorded_iff check_e81b1a594a42_59 e
example : tests check_e81b1a594a42_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十三条（节选）　协商代表的罢免、更换和替补，按照协商代表产生的程序进行，并以书面形式向对方通报。
明示办理依据和办理记录
-/
def check_b368bf21137f_13 : Rule :=
  ⟨"协商代表的罢免、更换和替补，", .standard, "按照协商代表产生的程序", "进行，并以书面形式向对方通报"⟩
theorem rule_b368bf21137f_13 (e : Evidence) :
    review check_b368bf21137f_13 e = .recorded ↔ e.scope check_b368bf21137f_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b368bf21137f_13 e = .yes ∧ e.record check_b368bf21137f_13.action = .yes ∧
      e.follows check_b368bf21137f_13.basis check_b368bf21137f_13.action = .yes :=
  recorded_iff check_b368bf21137f_13 e
example : tests check_b368bf21137f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十六条（节选）　国家机关、事业单位、社会团体及其他组织和与其建立劳动关系的劳动者一方进行集体协商和签订、履行集体合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_b368bf21137f_46 : Rule :=
  ⟨"国家机关、事业单位、社会团体及其他组织和与其建立劳动关系的劳动者一方进行集体协商和签订、履行集体合同，", .standard, "依照本条例", "执行"⟩
theorem rule_b368bf21137f_46 (e : Evidence) :
    review check_b368bf21137f_46 e = .recorded ↔ e.scope check_b368bf21137f_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b368bf21137f_46 e = .yes ∧ e.record check_b368bf21137f_46.action = .yes ∧
      e.follows check_b368bf21137f_46.basis check_b368bf21137f_46.action = .yes :=
  recorded_iff check_b368bf21137f_46 e
example : tests check_b368bf21137f_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第二十九条（节选）　在高新技术研究开发、成果转化和产业化活动中侵犯他人专利权及其他知识产权的，依照《中华人民共和国专利法》《浙江省专利条例》等有关法律、法规的规定承担法律责任。
明示办理依据和办理记录
-/
def check_1eb9bd6134b5_29 : Rule :=
  ⟨"在高新技术研究开发、成果转化和产业化活动中侵犯他人专利权及其他知识产权的，", .standard, "依照《中华人民共和国专利法》《浙江省专利条例》等有关法律、法规的规定", "承担法律责任"⟩
theorem rule_1eb9bd6134b5_29 (e : Evidence) :
    review check_1eb9bd6134b5_29 e = .recorded ↔ e.scope check_1eb9bd6134b5_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1eb9bd6134b5_29 e = .yes ∧ e.record check_1eb9bd6134b5_29.action = .yes ∧
      e.follows check_1eb9bd6134b5_29.basis check_1eb9bd6134b5_29.action = .yes :=
  recorded_iff check_1eb9bd6134b5_29 e
example : tests check_1eb9bd6134b5_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
