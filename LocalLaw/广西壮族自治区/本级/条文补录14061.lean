import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十六条（节选）　县级以上人民政府有关部门对下列可能涉及专利的重大经济活动，应当会同专利管理部门组织审议，作出专利风险评价后方可决定实施:(一)国有及国有控股企业重大技术引进项目、重大合资合作项目的审批；(二)具有重要专利权的国有及国有控股企业并购、重组、转让项目的审批；(三)具有重要专利权的技术出口项目的审批；(四)涉及专利的重大项目和产品的政府投资活动；(五)其他对本地区经济社会发展和公共利益有重大影响的涉及专利的活动。
按项核对办理要求
-/
def check_eff5ff5e8164_26 : Rule :=
  ⟨"县级以上人民政府有关部门对下列可能涉及专利的重大经济活动，应当会同专利管理部门组织审议，作出专利风险评价后方可决定实施:", .duty, ["国有及国有控股企业重大技术引进项目、重大合资合作项目的审批", "具有重要专利权的国有及国有控股企业并购、重组、转让项目的审批", "具有重要专利权的技术出口项目的审批", "涉及专利的重大项目和产品的政府投资活动", "其他对本地区经济社会发展和公共利益有重大影响的涉及专利的活动"]⟩
theorem rule_eff5ff5e8164_26 (i : Nat) (e : Evidence) :
    review check_eff5ff5e8164_26 i e = positive check_eff5ff5e8164_26.mode ↔
    e.scope check_eff5ff5e8164_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eff5ff5e8164_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eff5ff5e8164_26 i e
example : tests check_eff5ff5e8164_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十五条（节选）　县级以上人民政府应当采取措施，完善乡村产业用地保障制度，保障乡村产业发展用地，建设用地指标应当向乡村产业发展用地倾斜，并落实以下规定：（一）将土地综合整治和生态修复新增的建设用地指标，优先用于乡村产业振兴；（二）将高标准农田建设、土地综合整治等农田整治新增的耕地指标，主要用于乡村振兴；（三）对农业生产过程中所需各类生产设施和附属设施用地，以及由于农业规模经营必须兴建的配套设施，在不占用永久基本农田的前提下，纳入设施农业用地管理；（四）单列用地指标支持农村一二三产业融合发展；（五）通过村屯整治、宅基地整理等节约的建设用地，可以采用入股、联营等方式发展乡村旅游、养老等产业。
按项核对办理要求
-/
def check_0abd633ae6c7_75 : Rule :=
  ⟨"县级以上人民政府应当采取措施，完善乡村产业用地保障制度，保障乡村产业发展用地，建设用地指标应当向乡村产业发展用地倾斜，并落实以下规定：", .duty, ["将土地综合整治和生态修复新增的建设用地指标，优先用于乡村产业振兴", "将高标准农田建设、土地综合整治等农田整治新增的耕地指标，主要用于乡村振兴", "对农业生产过程中所需各类生产设施和附属设施用地，以及由于农业规模经营必须兴建的配套设施，在不占用永久基本农田的前提下，纳入设施农业用地管理", "单列用地指标支持农村一二三产业融合发展", "通过村屯整治、宅基地整理等节约的建设用地，可以采用入股、联营等方式发展乡村旅游、养老等产业"]⟩
theorem rule_0abd633ae6c7_75 (i : Nat) (e : Evidence) :
    review check_0abd633ae6c7_75 i e = positive check_0abd633ae6c7_75.mode ↔
    e.scope check_0abd633ae6c7_75.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0abd633ae6c7_75 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0abd633ae6c7_75 i e
example : tests check_0abd633ae6c7_75 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十条（节选）　在乡村建设以下工程，应当由取得相应设计资质证书的单位进行设计，或者选用通用设计、标准设计：（一）幼儿园、学校、卫生院等公共建筑；（二）四层以上或者建筑面积四百五十平方米以上的住宅；（三）跨度在六米以上的民用建筑、厂房和仓库；（四）属工程设计规范规定的中型以上的独立烟囱、水塔和水池等构筑物；（五）中型以上的乡村公共设施；（六）县级以上人民政府确定的其他建设工程。
按项核对办理要求
-/
def check_0506156c8070_30 : Rule :=
  ⟨"在乡村建设以下工程，应当由取得相应设计资质证书的单位进行设计，或者选用通用设计、标准设计：", .duty, ["幼儿园、学校、卫生院等公共建筑", "四层以上或者建筑面积四百五十平方米以上的住宅", "跨度在六米以上的民用建筑、厂房和仓库", "属工程设计规范规定的中型以上的独立烟囱、水塔和水池等构筑物", "中型以上的乡村公共设施", "县级以上人民政府确定的其他建设工程"]⟩
theorem rule_0506156c8070_30 (i : Nat) (e : Evidence) :
    review check_0506156c8070_30 i e = positive check_0506156c8070_30.mode ↔
    e.scope check_0506156c8070_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0506156c8070_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0506156c8070_30 i e
example : tests check_0506156c8070_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十七条（节选）　经营性人力资源服务机构从事下列业务的，应当自开展业务之日起十五日内向登记地的设区的市或者县级人民政府人力资源社会保障行政部门备案：（一）人力资源供求信息的收集和发布；（二）就业和创业指导；（三）人力资源管理咨询；（四）人力资源测评；（五）人力资源培训；（六）承接人力资源服务外包；（七）法律、法规规定的其他人力资源服务。
按项核对办理要求
-/
def check_9384ca51bc0b_27 : Rule :=
  ⟨"经营性人力资源服务机构从事下列业务的，应当自开展业务之日起十五日内向登记地的设区的市或者县级人民政府人力资源社会保障行政部门备案：", .duty, ["人力资源供求信息的收集和发布", "就业和创业指导", "人力资源管理咨询", "人力资源测评", "人力资源培训", "承接人力资源服务外包", "法律、法规规定的其他人力资源服务"]⟩
theorem rule_9384ca51bc0b_27 (i : Nat) (e : Evidence) :
    review check_9384ca51bc0b_27 i e = positive check_9384ca51bc0b_27.mode ↔
    e.scope check_9384ca51bc0b_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9384ca51bc0b_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9384ca51bc0b_27 i e
example : tests check_9384ca51bc0b_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第五条（节选）　代表可以就下列事项提出议案：（一）制定、修改、废止或者解释自治区地方性法规；（二）改变或者撤销自治区人民代表大会常务委员会的不适当的决议、决定；（三）撤销自治区人民政府的不适当的决定和命令；（四）需要由自治区人民代表大会及其常务委员会决定或者批准的本自治区行政区域内的重大事项；（五）自治区人民代表大会及其常务委员会职权范围内的其他事项。
按项核对可选方式
-/
def check_e269e9779c04_5 : Rule :=
  ⟨"代表可以就下列事项提出议案：", .option, ["制定、修改、废止或者解释自治区地方性法规", "改变或者撤销自治区人民代表大会常务委员会的不适当的决议、决定", "撤销自治区人民政府的不适当的决定和命令", "需要由自治区人民代表大会及其常务委员会决定或者批准的本自治区行政区域内的重大事项", "自治区人民代表大会及其常务委员会职权范围内的其他事项"]⟩
theorem rule_e269e9779c04_5 (i : Nat) (e : Evidence) :
    review check_e269e9779c04_5 i e = positive check_e269e9779c04_5.mode ↔
    e.scope check_e269e9779c04_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e269e9779c04_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e269e9779c04_5 i e
example : tests check_e269e9779c04_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十三条（节选）　常委会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）自治区人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）自治区人民政府关于国有资产管理情况的报告；（五）自治区人民政府关于金融工作有关情况的报告；（六）常委会执法检查组提出的执法检查报告；（七）专门委员会关于自治区人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）常委会代表工作机构和有关机关关于自治区人民代表大会会议代表建议、批评和意见办理情况的报告；（九）常委会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_20a0ab9dc7a3_33 : Rule :=
  ⟨"常委会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "自治区人民政府关于年度环境状况和环境保护目标完成情况的报告", "自治区人民政府关于国有资产管理情况的报告", "自治区人民政府关于金融工作有关情况的报告", "常委会执法检查组提出的执法检查报告", "专门委员会关于自治区人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常委会代表工作机构和有关机关关于自治区人民代表大会会议代表建议、批评和意见办理情况的报告", "常委会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_20a0ab9dc7a3_33 (i : Nat) (e : Evidence) :
    review check_20a0ab9dc7a3_33 i e = positive check_20a0ab9dc7a3_33.mode ↔
    e.scope check_20a0ab9dc7a3_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20a0ab9dc7a3_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20a0ab9dc7a3_33 i e
example : tests check_20a0ab9dc7a3_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十四条（节选）　协商代表应当履行下列职责：（一）收集工资集体协商有关情况和资料；（二）参加工资集体协商，提出协商意见；（三）及时向本方人员通报协商情况，听取本方人员的意见建议，回答本方人员的询问；（四）代表本方参加工资集体协商争议的处理；（五）监督工资集体合同的履行；（六）法律、法规规定的其他职责。
按项核对明列职责
-/
def check_666f3d3ea3ae_14 : Rule :=
  ⟨"协商代表应当履行下列职责：", .role, ["收集工资集体协商有关情况和资料", "参加工资集体协商，提出协商意见", "及时向本方人员通报协商情况，听取本方人员的意见建议，回答本方人员的询问", "代表本方参加工资集体协商争议的处理", "监督工资集体合同的履行", "法律、法规规定的其他职责"]⟩
theorem rule_666f3d3ea3ae_14 (i : Nat) (e : Evidence) :
    review check_666f3d3ea3ae_14 i e = positive check_666f3d3ea3ae_14.mode ↔
    e.scope check_666f3d3ea3ae_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_666f3d3ea3ae_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_666f3d3ea3ae_14 i e
example : tests check_666f3d3ea3ae_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十一条（节选）　工资集体协商应当综合考虑下列因素：（一）企业的人工成本；（二）当地最低工资标准、工资指导线；（三）本地区城镇居民消费价格指数；（四）企业劳动生产率和经济效益；（五）上年度企业职工工资总额和职工平均工资水平；（六）企业长远发展的需求；（七）其他与工资集体协商有关的情况。
按项核对办理要求
-/
def check_666f3d3ea3ae_21 : Rule :=
  ⟨"工资集体协商应当综合考虑下列因素：", .duty, ["企业的人工成本", "当地最低工资标准、工资指导线", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "上年度企业职工工资总额和职工平均工资水平", "企业长远发展的需求", "其他与工资集体协商有关的情况"]⟩
theorem rule_666f3d3ea3ae_21 (i : Nat) (e : Evidence) :
    review check_666f3d3ea3ae_21 i e = positive check_666f3d3ea3ae_21.mode ↔
    e.scope check_666f3d3ea3ae_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_666f3d3ea3ae_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_666f3d3ea3ae_21 i e
example : tests check_666f3d3ea3ae_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十七条（节选）　首次会议由协商要求提出方首席代表主持，并按照下列程序进行：（一）宣布议程和会议纪律；（二）一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应；（三）双方就协商事项发表各自意见，开展充分讨论；（四）双方首席代表归纳意见。
按项核对办理规定
-/
def check_666f3d3ea3ae_27 : Rule :=
  ⟨"首次会议由协商要求提出方首席代表主持，并按照下列程序进行：", .standard, ["宣布议程和会议纪律", "一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应", "双方就协商事项发表各自意见，开展充分讨论", "双方首席代表归纳意见"]⟩
theorem rule_666f3d3ea3ae_27 (i : Nat) (e : Evidence) :
    review check_666f3d3ea3ae_27 i e = positive check_666f3d3ea3ae_27.mode ↔
    e.scope check_666f3d3ea3ae_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_666f3d3ea3ae_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_666f3d3ea3ae_27 i e
example : tests check_666f3d3ea3ae_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十二条（节选）　企业方应当在工资集体合同订立之日起五日内，将下列资料报送所在地县级以上人民政府人力资源和社会保障部门：（一）要求书、答复书；（二）工资集体合同；（三）企业营业执照复印件；（四）双方协商代表名单以及代表资格证明；（五）职工代表大会或者职工大会审议通过的决议。
按项核对办理要求
-/
def check_666f3d3ea3ae_32 : Rule :=
  ⟨"企业方应当在工资集体合同订立之日起五日内，将下列资料报送所在地县级以上人民政府人力资源和社会保障部门：", .duty, ["要求书、答复书", "工资集体合同", "企业营业执照复印件", "双方协商代表名单以及代表资格证明", "职工代表大会或者职工大会审议通过的决议"]⟩
theorem rule_666f3d3ea3ae_32 (i : Nat) (e : Evidence) :
    review check_666f3d3ea3ae_32 i e = positive check_666f3d3ea3ae_32.mode ↔
    e.scope check_666f3d3ea3ae_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_666f3d3ea3ae_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_666f3d3ea3ae_32 i e
example : tests check_666f3d3ea3ae_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十四条（节选）　国有、集体企业以及国有、集体控股企业职工（代表）大会除行使第十三条规定的职权外，还行使下列职权：（一）听取和审议企业生产经营管理重大决策，企业重组、改制、破产和裁员的实施方案，企业的中高级管理人员的劳动报酬、廉洁从业情况的报告；（二）通过有关劳动报酬、工作时间、休息休假、生活福利、奖惩与裁员、企业改制职工分流安置等涉及职工切身利益重大事项的方案；（三）民主评议和监督企业的中高级管理人员，提出意见和建议。
按项核对明列职责
-/
def check_b25e711425e5_14 : Rule :=
  ⟨"国有、集体企业以及国有、集体控股企业职工（代表）大会除行使第十三条规定的职权外，还行使下列职权：", .role, ["听取和审议企业生产经营管理重大决策，企业重组、改制、破产和裁员的实施方案，企业的中高级管理人员的劳动报酬、廉洁从业情况的报告", "通过有关劳动报酬、工作时间、休息休假、生活福利、奖惩与裁员、企业改制职工分流安置等涉及职工切身利益重大事项的方案", "民主评议和监督企业的中高级管理人员，提出意见和建议"]⟩
theorem rule_b25e711425e5_14 (i : Nat) (e : Evidence) :
    review check_b25e711425e5_14 i e = positive check_b25e711425e5_14.mode ↔
    e.scope check_b25e711425e5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b25e711425e5_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b25e711425e5_14 i e
example : tests check_b25e711425e5_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十五条（节选）　建立职工代表大会制度的企业，职工代表名额按照下列规定确定：（一）职工人数五十人以上不足一百人的，职工代表名额不少于三十人；（二）职工人数一百人以上一千人以下的，代表名额以四十名为基数，职工每超过一百人，代表名额增加七名；（三）职工人数一千人以上的，职工代表名额按职工人数的百分之十确定，一般不超过四百人。
按项核对办理规定
-/
def check_b25e711425e5_15 : Rule :=
  ⟨"建立职工代表大会制度的企业，职工代表名额按照下列规定确定：", .standard, ["职工人数五十人以上不足一百人的，职工代表名额不少于三十人", "职工人数一百人以上一千人以下的，代表名额以四十名为基数，职工每超过一百人，代表名额增加七名", "职工人数一千人以上的，职工代表名额按职工人数的百分之十确定，一般不超过四百人"]⟩
theorem rule_b25e711425e5_15 (i : Nat) (e : Evidence) :
    review check_b25e711425e5_15 i e = positive check_b25e711425e5_15.mode ↔
    e.scope check_b25e711425e5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b25e711425e5_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b25e711425e5_15 i e
example : tests check_b25e711425e5_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十条（节选）　企业应当通过下列形式实行企业事务公开：（一）向职工（代表）大会报告；（二）向职工董事、职工监事通报；（三）召开企业情况发布会通报；（四）设立企业事务公开栏，或者通过企业内部信息网络、广播、电视、报刊、板报等形式公开通报；（五）法律、法规和企业章程规定的其他形式。
按项核对办理要求
-/
def check_b25e711425e5_40 : Rule :=
  ⟨"企业应当通过下列形式实行企业事务公开：", .duty, ["向职工（代表）大会报告", "向职工董事、职工监事通报", "召开企业情况发布会通报", "设立企业事务公开栏，或者通过企业内部信息网络、广播、电视、报刊、板报等形式公开通报", "法律、法规和企业章程规定的其他形式"]⟩
theorem rule_b25e711425e5_40 (i : Nat) (e : Evidence) :
    review check_b25e711425e5_40 i e = positive check_b25e711425e5_40.mode ↔
    e.scope check_b25e711425e5_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b25e711425e5_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b25e711425e5_40 i e
example : tests check_b25e711425e5_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十七条（节选）　各级人民政府和有关部门及其工作人员应当按照有利于市场主体的原则办理政务服务事项，并遵守下列规定：（一）按照办事指南的规定办理政务服务事项，不得对市场主体提出办事指南规定以外的要求；（二）能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供；（三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；（四）同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待；（五）遵守工作纪律，不得与市场主体有任何影响依法履职的交往。
按项核对办理要求
-/
def check_07de1756cc35_37 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员应当按照有利于市场主体的原则办理政务服务事项，并遵守下列规定：", .duty, ["按照办事指南的规定办理政务服务事项，不得对市场主体提出办事指南规定以外的要求", "能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供", "需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延", "同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待", "遵守工作纪律，不得与市场主体有任何影响依法履职的交往"]⟩
theorem rule_07de1756cc35_37 (i : Nat) (e : Evidence) :
    review check_07de1756cc35_37 i e = positive check_07de1756cc35_37.mode ↔
    e.scope check_07de1756cc35_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07de1756cc35_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07de1756cc35_37 i e
example : tests check_07de1756cc35_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十条（节选）　按照本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，适用下列规定：（一）属于招标投标的建设工程，招标人或者招标代理机构应当在招标文件中标明使用散装水泥、预拌混凝土和预拌砂浆的要求；（二）设计单位应当在施工图设计文件中明确使用散装水泥、预拌混凝土和预拌砂浆的等级；（三）施工图审查机构对未标明使用散装水泥、预拌混凝土和预拌砂浆等级的施工图设计文件，不予审查通过；（四）施工单位应当按照施工图设计文件的要求使用散装水泥、预拌混凝土和预拌砂浆；（五）监理单位应当对建设工程施工中使用散装水泥、预拌混凝土和预拌砂浆的情况进行监理。
按项核对办理要求
-/
def check_bb61ac1fccbc_20 : Rule :=
  ⟨"按照本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，适用下列规定：", .duty, ["属于招标投标的建设工程，招标人或者招标代理机构应当在招标文件中标明使用散装水泥、预拌混凝土和预拌砂浆的要求", "设计单位应当在施工图设计文件中明确使用散装水泥、预拌混凝土和预拌砂浆的等级", "施工图审查机构对未标明使用散装水泥、预拌混凝土和预拌砂浆等级的施工图设计文件，不予审查通过", "施工单位应当按照施工图设计文件的要求使用散装水泥、预拌混凝土和预拌砂浆", "监理单位应当对建设工程施工中使用散装水泥、预拌混凝土和预拌砂浆的情况进行监理"]⟩
theorem rule_bb61ac1fccbc_20 (i : Nat) (e : Evidence) :
    review check_bb61ac1fccbc_20 i e = positive check_bb61ac1fccbc_20.mode ↔
    e.scope check_bb61ac1fccbc_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb61ac1fccbc_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb61ac1fccbc_20 i e
example : tests check_bb61ac1fccbc_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十五条（节选）　承包合同应当具有下列内容：（一）发包方、承包方的名称或者姓名、住所；（二）发包方提供自然资源、资产的名称、位置、数量、质量、时间；（三）发包方提供的服务项目、生产经营条件、服务方式和有偿服务的收费方法及收费标准；（四）对承包的自然资源、资产在使用、维护、保养等方面的要求；（五）承包期限；（六）违约责任；（七）纠纷处理办法；（八）当事人约定的其他事项。
按项核对办理要求
-/
def check_3b4bc875ad85_15 : Rule :=
  ⟨"承包合同应当具有下列内容：", .duty, ["发包方、承包方的名称或者姓名、住所", "发包方提供自然资源、资产的名称、位置、数量、质量、时间", "发包方提供的服务项目、生产经营条件、服务方式和有偿服务的收费方法及收费标准", "对承包的自然资源、资产在使用、维护、保养等方面的要求", "承包期限", "违约责任", "纠纷处理办法", "当事人约定的其他事项"]⟩
theorem rule_3b4bc875ad85_15 (i : Nat) (e : Evidence) :
    review check_3b4bc875ad85_15 i e = positive check_3b4bc875ad85_15.mode ↔
    e.scope check_3b4bc875ad85_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4bc875ad85_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4bc875ad85_15 i e
example : tests check_3b4bc875ad85_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十二条（节选）　有下列情形之一的，合同无效：（一）违反本条例第十条第三款、第二十一条规定的；（二）一方以欺诈、胁迫的手段或者乘人之危，使对方在违背真实意思的情况下订立的；（三）发包方无权发包的；（四）法律、法规规定的其他情形。
按项核对择一事由
-/
def check_3b4bc875ad85_22 : Rule :=
  ⟨"有下列情形之一的，合同无效：", .trigger, ["违反本条例第十条第三款、第二十一条规定的", "一方以欺诈、胁迫的手段或者乘人之危，使对方在违背真实意思的情况下订立的", "发包方无权发包的", "法律、法规规定的其他情形"]⟩
theorem rule_3b4bc875ad85_22 (i : Nat) (e : Evidence) :
    review check_3b4bc875ad85_22 i e = positive check_3b4bc875ad85_22.mode ↔
    e.scope check_3b4bc875ad85_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4bc875ad85_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4bc875ad85_22 i e
example : tests check_3b4bc875ad85_22 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十八条（节选）　日常养护责任人应当履行下列养护职责，并接受古树名木主管部门的指导和监督检查：（一）按照养护技术规范做好松土、浇水等日常养护工作，并防止对古树名木及其生长环境的人为损害；（二）对古树名木进行经常性的看护和观察，对其生长情况进行观测，发现古树名木遭受损害或者出现生长异常等情形的，及时向所在地县级人民政府古树名木主管部门报告。
按项核对办理要求
-/
def check_84cb87b14cc1_18 : Rule :=
  ⟨"日常养护责任人应当履行下列养护职责，并接受古树名木主管部门的指导和监督检查：", .duty, ["按照养护技术规范做好松土、浇水等日常养护工作，并防止对古树名木及其生长环境的人为损害", "对古树名木进行经常性的看护和观察，对其生长情况进行观测，发现古树名木遭受损害或者出现生长异常等情形的，及时向所在地县级人民政府古树名木主管部门报告"]⟩
theorem rule_84cb87b14cc1_18 (i : Nat) (e : Evidence) :
    review check_84cb87b14cc1_18 i e = positive check_84cb87b14cc1_18.mode ↔
    e.scope check_84cb87b14cc1_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84cb87b14cc1_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84cb87b14cc1_18 i e
example : tests check_84cb87b14cc1_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十二条（节选）　司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续或者备案手续并予以公告：(一)申请终止司法鉴定执业；(二)死亡或者丧失行为能力；(三)无正当理由停止执业一年以上；(四)《司法鉴定人执业证》或者司法鉴定备案有效期届满未按时申请延续；(五)相关的专业执业证已经失效；(六)受到开除公职处分；(七)所在司法鉴定机构登记被注销或者撤销，个人未通过其他司法鉴定机构申请登记；(八)法律、法规规定的其他情形。
按项核对择一事由
-/
def check_31a6894971ec_22 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续或者备案手续并予以公告：", .trigger, ["申请终止司法鉴定执业", "死亡或者丧失行为能力", "无正当理由停止执业一年以上", "《司法鉴定人执业证》或者司法鉴定备案有效期届满未按时申请延续", "相关的专业执业证已经失效", "受到开除公职处分", "所在司法鉴定机构登记被注销或者撤销，个人未通过其他司法鉴定机构申请登记", "法律、法规规定的其他情形"]⟩
theorem rule_31a6894971ec_22 (i : Nat) (e : Evidence) :
    review check_31a6894971ec_22 i e = positive check_31a6894971ec_22.mode ↔
    e.scope check_31a6894971ec_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31a6894971ec_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31a6894971ec_22 i e
example : tests check_31a6894971ec_22 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十三条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否符合铸牢中华民族共同体意识的要求；（三）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；（四）是否违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定；（五）是否违反法定程序；（六）采取的措施与其目的是否符合比例原则；（七）是否明显违背社会主义核心价值观和公序良俗；（八）是否存在因现实情况发生重大变化而不宜继续施行的情形；（九）是否存在同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用的情形；（十）是否存在其他违反法律法规规定或者明显不适当的情形。
按项核对审议与决定事项
-/
def check_e2d3e0481cbb_23 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容：", .agenda, ["是否符合党中央的重大决策部署和国家重大改革方向", "是否符合铸牢中华民族共同体意识的要求", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务", "是否违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定", "是否违反法定程序", "采取的措施与其目的是否符合比例原则", "是否明显违背社会主义核心价值观和公序良俗", "是否存在因现实情况发生重大变化而不宜继续施行的情形", "是否存在同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用的情形", "是否存在其他违反法律法规规定或者明显不适当的情形"]⟩
theorem rule_e2d3e0481cbb_23 (i : Nat) (e : Evidence) :
    review check_e2d3e0481cbb_23 i e = positive check_e2d3e0481cbb_23.mode ↔
    e.scope check_e2d3e0481cbb_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2d3e0481cbb_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2d3e0481cbb_23 i e
example : tests check_e2d3e0481cbb_23 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十七条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
按项核对择一事由
-/
def check_e2d3e0481cbb_37 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, ["引用的法律、法规已经修改或者废止", "条文序号错误", "规定的事项不明确", "可能造成理解歧义、执行不当等问题", "其他可能影响规范性文件适用的情形"]⟩
theorem rule_e2d3e0481cbb_37 (i : Nat) (e : Evidence) :
    review check_e2d3e0481cbb_37 i e = positive check_e2d3e0481cbb_37.mode ↔
    e.scope check_e2d3e0481cbb_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2d3e0481cbb_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2d3e0481cbb_37 i e
example : tests check_e2d3e0481cbb_37 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第八条（节选）　重大事项议案或者报告应当包括以下主要内容：（一）重大事项的基本情况；（二）需要解决的主要问题和解决方案；（三）与重大事项有关的法律、法规、规章、政策依据；（四）各方面对重大事项的意见及协商协调情况；（五）重大事项的决策方案以及必要性、可行性说明。
按项核对办理要求
-/
def check_d16c39584e59_8 : Rule :=
  ⟨"重大事项议案或者报告应当包括以下主要内容：", .duty, ["重大事项的基本情况", "需要解决的主要问题和解决方案", "与重大事项有关的法律、法规、规章、政策依据", "各方面对重大事项的意见及协商协调情况", "重大事项的决策方案以及必要性、可行性说明"]⟩
theorem rule_d16c39584e59_8 (i : Nat) (e : Evidence) :
    review check_d16c39584e59_8 i e = positive check_d16c39584e59_8.mode ↔
    e.scope check_d16c39584e59_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d16c39584e59_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d16c39584e59_8 i e
example : tests check_d16c39584e59_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十八条（节选）　选举投票前应当做好下列准备工作：（一）根据选举委员会的决定，凭身份证或者选民证，发放选票；（二）核实参选人数，复查选民登记情况，确认外出选民的委托投票人；（三）制作票箱、印制选票，选票上的代表候选人名次按姓氏笔画为序；（四）布置投票站或者选举大会会场，安排主持人；（五）组织选民推选监票员、计票员若干人；（六）制订选举投票方法及注意事项。
按项核对列明工作
-/
def check_d618a471594d_38 : Rule :=
  ⟨"选举投票前应当做好下列准备工作：", .task, ["根据选举委员会的决定，凭身份证或者选民证，发放选票", "核实参选人数，复查选民登记情况，确认外出选民的委托投票人", "制作票箱、印制选票，选票上的代表候选人名次按姓氏笔画为序", "布置投票站或者选举大会会场，安排主持人", "组织选民推选监票员、计票员若干人", "制订选举投票方法及注意事项"]⟩
theorem rule_d618a471594d_38 (i : Nat) (e : Evidence) :
    review check_d618a471594d_38 i e = positive check_d618a471594d_38.mode ↔
    e.scope check_d618a471594d_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d618a471594d_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d618a471594d_38 i e
example : tests check_d618a471594d_38 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十一条（节选）　市场监督管理部门在对合同格式条款进行监督检查时，可以依法采取下列措施：（一）对合同提供方的经营、服务场所实施现场检查；（二）询问合同当事人、利害关系人和证人；（三）查阅、复制有关资料；（四）法律、法规规定的其他措施。
按项核对可选方式
-/
def check_27510068e21b_21 : Rule :=
  ⟨"市场监督管理部门在对合同格式条款进行监督检查时，可以依法采取下列措施：", .option, ["对合同提供方的经营、服务场所实施现场检查", "询问合同当事人、利害关系人和证人", "查阅、复制有关资料", "法律、法规规定的其他措施"]⟩
theorem rule_27510068e21b_21 (i : Nat) (e : Evidence) :
    review check_27510068e21b_21 i e = positive check_27510068e21b_21.mode ↔
    e.scope check_27510068e21b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27510068e21b_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_27510068e21b_21 i e
example : tests check_27510068e21b_21 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十六条（节选）　证明同一事实的数个证据材料，其证明效力按下列规定确定：（一）国家机关以及其他职能部门依职权制作的公文文书优于其他书证；（二）鉴定意见、现场笔录、勘验笔录、档案材料以及经过公证或者登记的书证优于其他书证、视听资料和证人证言；（三）原件、原物优于复制件、复制品；（四）法定鉴定部门的鉴定意见优于其他鉴定部门的鉴定意见；（五）其他证人证言优于与权属纠纷当事人有亲属关系或者其他密切关系的证人提供的对该当事人有利的证据；（六）数个种类不同、内容一致的证据优于一个孤立的证据。
按项核对办理规定
-/
def check_edea94233596_36 : Rule :=
  ⟨"证明同一事实的数个证据材料，其证明效力按下列规定确定：", .standard, ["国家机关以及其他职能部门依职权制作的公文文书优于其他书证", "鉴定意见、现场笔录、勘验笔录、档案材料以及经过公证或者登记的书证优于其他书证、视听资料和证人证言", "原件、原物优于复制件、复制品", "法定鉴定部门的鉴定意见优于其他鉴定部门的鉴定意见", "其他证人证言优于与权属纠纷当事人有亲属关系或者其他密切关系的证人提供的对该当事人有利的证据", "数个种类不同、内容一致的证据优于一个孤立的证据"]⟩
theorem rule_edea94233596_36 (i : Nat) (e : Evidence) :
    review check_edea94233596_36 i e = positive check_edea94233596_36.mode ↔
    e.scope check_edea94233596_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edea94233596_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_edea94233596_36 i e
example : tests check_edea94233596_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十八条（节选）　县级以上人民政府应当组织有关主管部门对下列违反土地管理法律、法规的行为进行监督检查：（一）非法占用土地；（二）未按规定补充耕地或者缴纳耕地开垦费；（三）非法出让、出租土地，非法转让土地使用权；（四）违反规划用途使用土地；（五）拒不履行土地复垦义务；（六）未落实耕地进出平衡义务；（七）非法破坏耕地种植条件；（八）开发土地造成土地荒漠化、盐渍化；（九）法律、法规规定的其他行为。
按项核对办理要求
-/
def check_0cca74435909_58 : Rule :=
  ⟨"县级以上人民政府应当组织有关主管部门对下列违反土地管理法律、法规的行为进行监督检查：", .duty, ["非法占用土地", "未按规定补充耕地或者缴纳耕地开垦费", "非法出让、出租土地，非法转让土地使用权", "违反规划用途使用土地", "拒不履行土地复垦义务", "未落实耕地进出平衡义务", "非法破坏耕地种植条件", "开发土地造成土地荒漠化、盐渍化", "法律、法规规定的其他行为"]⟩
theorem rule_0cca74435909_58 (i : Nat) (e : Evidence) :
    review check_0cca74435909_58 i e = positive check_0cca74435909_58.mode ↔
    e.scope check_0cca74435909_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0cca74435909_58 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0cca74435909_58 i e
example : tests check_0cca74435909_58 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十五条（节选）　房地产开发项目建设用地方式按下列规定确定：（一）商品房建设用地通过出让方式供应；（二）保障性安居工程住房和城市基础设施、公用设施建设用地通过划拨方式供应。
按项核对办理规定
-/
def check_9dd09d1d19e5_15 : Rule :=
  ⟨"房地产开发项目建设用地方式按下列规定确定：", .standard, ["商品房建设用地通过出让方式供应", "保障性安居工程住房和城市基础设施、公用设施建设用地通过划拨方式供应"]⟩
theorem rule_9dd09d1d19e5_15 (i : Nat) (e : Evidence) :
    review check_9dd09d1d19e5_15 i e = positive check_9dd09d1d19e5_15.mode ↔
    e.scope check_9dd09d1d19e5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dd09d1d19e5_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9dd09d1d19e5_15 i e
example : tests check_9dd09d1d19e5_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十九条（节选）　依法应当经公路管理机构同意的作业，当事人必须按照国家的有关规定提交申请材料，公路管理机构按照下列权限审批：（一）涉及国道、省道的，由设区的市公路管理机构审批，报自治区公路管理机构备案；（二）涉及县道、乡道的，由县级公路管理机构审批，报设区的市公路管理机构备案；（三）涉及高速公路的，由自治区高速公路管理机构审批。
按项核对办理要求
-/
def check_88f858509487_19 : Rule :=
  ⟨"依法应当经公路管理机构同意的作业，当事人必须按照国家的有关规定提交申请材料，公路管理机构按照下列权限审批：", .duty, ["涉及国道、省道的，由设区的市公路管理机构审批，报自治区公路管理机构备案", "涉及县道、乡道的，由县级公路管理机构审批，报设区的市公路管理机构备案", "涉及高速公路的，由自治区高速公路管理机构审批"]⟩
theorem rule_88f858509487_19 (i : Nat) (e : Evidence) :
    review check_88f858509487_19 i e = positive check_88f858509487_19.mode ↔
    e.scope check_88f858509487_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88f858509487_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88f858509487_19 i e
example : tests check_88f858509487_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十条（节选）　超限运输车辆行驶公路，按照下列权限审批：（一）跨自治区、设区的市运输的，由自治区公路管理机构审批；（二）设区的市内、跨县级行政区域运输的，由设区的市公路管理机构审批；（三）在县级行政区域内运输的，由县级公路管理机构审批；（四）超限运输车辆行驶高速公路的，由自治区高速公路管理机构审批。
按项核对办理规定
-/
def check_88f858509487_20 : Rule :=
  ⟨"超限运输车辆行驶公路，按照下列权限审批：", .standard, ["跨自治区、设区的市运输的，由自治区公路管理机构审批", "设区的市内、跨县级行政区域运输的，由设区的市公路管理机构审批", "在县级行政区域内运输的，由县级公路管理机构审批", "超限运输车辆行驶高速公路的，由自治区高速公路管理机构审批"]⟩
theorem rule_88f858509487_20 (i : Nat) (e : Evidence) :
    review check_88f858509487_20 i e = positive check_88f858509487_20.mode ↔
    e.scope check_88f858509487_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88f858509487_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88f858509487_20 i e
example : tests check_88f858509487_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第七条（节选）　台湾同胞投资者可以依法采用下列投资形式：（一）举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业）；（二）开展补偿贸易、加工装配、合作生产；（三）购买、承包或者租赁公司、企业；（四）购买股票、债券等有价证券；（五）购置房产；（六）取得土地使用权，开发经营；（七）法律、行政法规或者国务院规定的其他投资形式。
按项核对可选方式
-/
def check_60290c8d1d1c_7 : Rule :=
  ⟨"台湾同胞投资者可以依法采用下列投资形式：", .option, ["举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业）", "开展补偿贸易、加工装配、合作生产", "购买、承包或者租赁公司、企业", "购买股票、债券等有价证券", "购置房产", "取得土地使用权，开发经营", "法律、行政法规或者国务院规定的其他投资形式"]⟩
theorem rule_60290c8d1d1c_7 (i : Nat) (e : Evidence) :
    review check_60290c8d1d1c_7 i e = positive check_60290c8d1d1c_7.mode ↔
    e.scope check_60290c8d1d1c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60290c8d1d1c_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_60290c8d1d1c_7 i e
example : tests check_60290c8d1d1c_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十一条（节选）　鼓励台湾同胞投资者投资以下地域：（一）少数民族地区和贫困地区；（二）台湾同胞投资工业区（园）；（三）高新技术产业开发区、经济技术开发区、旅游开发区等各类开发区。
按项核对政策支持
-/
def check_60290c8d1d1c_11 : Rule :=
  ⟨"鼓励台湾同胞投资者投资以下地域：", .support, ["少数民族地区和贫困地区", "台湾同胞投资工业区（园）", "高新技术产业开发区、经济技术开发区、旅游开发区等各类开发区"]⟩
theorem rule_60290c8d1d1c_11 (i : Nat) (e : Evidence) :
    review check_60290c8d1d1c_11 i e = positive check_60290c8d1d1c_11.mode ↔
    e.scope check_60290c8d1d1c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60290c8d1d1c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_60290c8d1d1c_11 i e
example : tests check_60290c8d1d1c_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十五条（节选）　台湾同胞投资者合法权益受到侵害或者发生纠纷时，可以根据不同情况依法选择下列途径解决：（一）协商或者调解；（二）向有关部门投诉；（三）申请仲裁；（四）向行政机关申请裁决或者复议；（五）向司法机关提出申诉或者控告。
按项核对可选方式
-/
def check_60290c8d1d1c_25 : Rule :=
  ⟨"台湾同胞投资者合法权益受到侵害或者发生纠纷时，可以根据不同情况依法选择下列途径解决：", .option, ["协商或者调解", "向有关部门投诉", "申请仲裁", "向行政机关申请裁决或者复议", "向司法机关提出申诉或者控告"]⟩
theorem rule_60290c8d1d1c_25 (i : Nat) (e : Evidence) :
    review check_60290c8d1d1c_25 i e = positive check_60290c8d1d1c_25.mode ↔
    e.scope check_60290c8d1d1c_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60290c8d1d1c_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_60290c8d1d1c_25 i e
example : tests check_60290c8d1d1c_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十三条（节选）　下列情形应当使用规范汉字：（一）公文、公章、证件、公务使用的名片、电子屏幕、名称牌、指示牌、标志牌、标语（牌）、告示等用字；（二）以汉语文出版的报纸、期刊、图书、电子出版物、音像制品等出版物用字；（三）广告、商标用字；（四）非手写的门牌、招牌用字；（五）信息处理、信息技术产品用字以及在本自治区注册的网站的网页用字；（六）影视屏幕及舞台字幕用字；（七）在境内销售的商品的包装、说明书用字；（八）证书、奖状、奖杯、奖牌、执照、报表、标签、票据、门票用字；（九）板报、试卷、教学板书用字；（十）使用汉字书写的病历、处方、体检报告用字；（十一）各类会议、展览、庆典等活动的用字；（十二）应当使用规范汉字的其他情形。
按项核对办理要求
-/
def check_598f5d1b749b_13 : Rule :=
  ⟨"下列情形应当使用规范汉字：", .duty, ["公文、公章、证件、公务使用的名片、电子屏幕、名称牌、指示牌、标志牌、标语（牌）、告示等用字", "以汉语文出版的报纸、期刊、图书、电子出版物、音像制品等出版物用字", "广告、商标用字", "非手写的门牌、招牌用字", "信息处理、信息技术产品用字以及在本自治区注册的网站的网页用字", "影视屏幕及舞台字幕用字", "在境内销售的商品的包装、说明书用字", "证书、奖状、奖杯、奖牌、执照、报表、标签、票据、门票用字", "板报、试卷、教学板书用字", "使用汉字书写的病历、处方、体检报告用字", "各类会议、展览、庆典等活动的用字", "应当使用规范汉字的其他情形"]⟩
theorem rule_598f5d1b749b_13 (i : Nat) (e : Evidence) :
    review check_598f5d1b749b_13 i e = positive check_598f5d1b749b_13.mode ↔
    e.scope check_598f5d1b749b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_598f5d1b749b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_598f5d1b749b_13 i e
example : tests check_598f5d1b749b_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十七条（节选）　在城市、镇、乡规划区内以划拨方式取得国有土地使用权的建设项目，其建设用地规划许可证按照以下规定办理：（一）项目建设单位持有关部门对建设项目审批、核准或者备案的文件，建设项目选址意见书及附件、地形图、项目相关文件图纸，以及经依法审定的建设工程设计方案的总平面图（需要编制修建性详细规划的，应提供经依法审定的修建性详细规划），向城乡规划主管部门提出建设用地规划许可书面申请。（二）城乡规划主管部门审核建设单位提交的各项文件、资料、图纸等是否完备，并依据依法批准的控制性详细规划审核建设用地的位置、面积，确定建设用地范围。
按项核对办理规定
-/
def check_eb01f3285929_27 : Rule :=
  ⟨"在城市、镇、乡规划区内以划拨方式取得国有土地使用权的建设项目，其建设用地规划许可证按照以下规定办理：", .standard, ["项目建设单位持有关部门对建设项目审批、核准或者备案的文件，建设项目选址意见书及附件、地形图、项目相关文件图纸，以及经依法审定的建设工程设计方案的总平面图（需要编制修建性详细规划的，应提供经依法审定的修建性详细规划），向城乡规划主管部门提出建设用地规划许可书面申请", "城乡规划主管部门审核建设单位提交的各项文件、资料、图纸等是否完备，并依据依法批准的控制性详细规划审核建设用地的位置、面积，确定建设用地范围"]⟩
theorem rule_eb01f3285929_27 (i : Nat) (e : Evidence) :
    review check_eb01f3285929_27 i e = positive check_eb01f3285929_27.mode ↔
    e.scope check_eb01f3285929_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb01f3285929_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb01f3285929_27 i e
example : tests check_eb01f3285929_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十八条（节选）　以出让方式取得国有土地使用权的建设项目，其建设用地规划许可证按照以下规定领取：（一）建设单位向城乡规划主管部门提交建设项目审批、核准或者备案文件，以及国有土地使用权出让合同；（二）城乡规划主管部门审核建设单位提供的各项文件、资料等是否完备，并依据依法批准的控制性详细规划，核验国有土地使用权出让合同中约定的建设用地规划条件，确定建设用地范围。
按项核对办理规定
-/
def check_eb01f3285929_28 : Rule :=
  ⟨"以出让方式取得国有土地使用权的建设项目，其建设用地规划许可证按照以下规定领取：", .standard, ["建设单位向城乡规划主管部门提交建设项目审批、核准或者备案文件，以及国有土地使用权出让合同", "城乡规划主管部门审核建设单位提供的各项文件、资料等是否完备，并依据依法批准的控制性详细规划，核验国有土地使用权出让合同中约定的建设用地规划条件，确定建设用地范围"]⟩
theorem rule_eb01f3285929_28 (i : Nat) (e : Evidence) :
    review check_eb01f3285929_28 i e = positive check_eb01f3285929_28.mode ↔
    e.scope check_eb01f3285929_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb01f3285929_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb01f3285929_28 i e
example : tests check_eb01f3285929_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十一条（节选）　城市、县人民政府城乡规划主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：（一）乡规划、村庄规划已经依法批准；（二）设有乡镇规划建设管理机构和配备有专职乡镇规划建设管理人员。
按项核对可选方式
-/
def check_eb01f3285929_41 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：", .option, ["乡规划、村庄规划已经依法批准", "设有乡镇规划建设管理机构和配备有专职乡镇规划建设管理人员"]⟩
theorem rule_eb01f3285929_41 (i : Nat) (e : Evidence) :
    review check_eb01f3285929_41 i e = positive check_eb01f3285929_41.mode ↔
    e.scope check_eb01f3285929_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb01f3285929_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb01f3285929_41 i e
example : tests check_eb01f3285929_41 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十六条（节选）　城乡规划主管部门和镇、乡人民政府应当重点加强以下城乡规划许可实施情况的监督检查：（一）建设用地和建设工程是否已办理规划许可；（二）城乡规划许可的执行情况；（三）规划控制情况；（四）建设工程竣工规划核实；（五）建（构）筑物的规划使用性质；（六）按照相关规定应当监督检查的其他内容。
按项核对办理要求
-/
def check_eb01f3285929_56 : Rule :=
  ⟨"城乡规划主管部门和镇、乡人民政府应当重点加强以下城乡规划许可实施情况的监督检查：", .duty, ["建设用地和建设工程是否已办理规划许可", "城乡规划许可的执行情况", "规划控制情况", "建设工程竣工规划核实", "建（构）筑物的规划使用性质", "按照相关规定应当监督检查的其他内容"]⟩
theorem rule_eb01f3285929_56 (i : Nat) (e : Evidence) :
    review check_eb01f3285929_56 i e = positive check_eb01f3285929_56.mode ↔
    e.scope check_eb01f3285929_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb01f3285929_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb01f3285929_56 i e
example : tests check_eb01f3285929_56 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第六条（节选）　下列工程建设项目,包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等采购,符合国家规定的范围和规模标准的,必须进行招标:(一)关系社会公共利益、公众安全的基础设施项目和公用事业项目；(二)使用国有资金投资项目,包括使用各级各类财政性资金、国有企业及事业单位资金，并且国有资金投资占控股或者主导地位的项目；(三)国家融资项目,包括使用政府发行债券所筹资金、政府对外借款或者担保所筹资金、政府授权投资主体融资、政府采用特许经营方式融资的项目；(四)使用国际组织或者外国政府资金的项目,包括使用世界银行和亚洲开发银行等国际组织贷款资金、外国政府及其机构贷款资金、国际组织或者外国政府援助资金的项目；(五)法律、法规规定必须进行招标的其他项目。
按项核对办理要求
-/
def check_a840c81e489b_6 : Rule :=
  ⟨"下列工程建设项目,包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等采购,符合国家规定的范围和规模标准的,必须进行招标:", .duty, ["关系社会公共利益、公众安全的基础设施项目和公用事业项目", "使用国有资金投资项目,包括使用各级各类财政性资金、国有企业及事业单位资金，并且国有资金投资占控股或者主导地位的项目", "国家融资项目,包括使用政府发行债券所筹资金、政府对外借款或者担保所筹资金、政府授权投资主体融资、政府采用特许经营方式融资的项目", "使用国际组织或者外国政府资金的项目,包括使用世界银行和亚洲开发银行等国际组织贷款资金、外国政府及其机构贷款资金、国际组织或者外国政府援助资金的项目", "法律、法规规定必须进行招标的其他项目"]⟩
theorem rule_a840c81e489b_6 (i : Nat) (e : Evidence) :
    review check_a840c81e489b_6 i e = positive check_a840c81e489b_6.mode ↔
    e.scope check_a840c81e489b_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a840c81e489b_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a840c81e489b_6 i e
example : tests check_a840c81e489b_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十七条（节选）　下列区域的植被应当重点保护：（一）重点保护区域；（二）一般保护区域内的水源涵养林区、水土保持林区、水土流失易发区和水土流失严重地区、湿地。
按项核对办理要求
-/
def check_43f787d9297f_37 : Rule :=
  ⟨"下列区域的植被应当重点保护：", .duty, ["重点保护区域", "一般保护区域内的水源涵养林区、水土保持林区、水土流失易发区和水土流失严重地区、湿地"]⟩
theorem rule_43f787d9297f_37 (i : Nat) (e : Evidence) :
    review check_43f787d9297f_37 i e = positive check_43f787d9297f_37.mode ↔
    e.scope check_43f787d9297f_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43f787d9297f_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43f787d9297f_37 i e
example : tests check_43f787d9297f_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十条（节选）　建设工程施工发包，除应当具备第九条规定的条件外，还应当具备下列条件：（一）依法领取了建设工程选址意见书、建设用地规划许可证、建设工程规划许可证；（二）依法取得了土地使用权；（三）按照国家有关规定到税务部门办理纳税手续；（四）有能够满足施工需要的施工图纸及有关技术资料；（五）建设资金已经落实；（六）法律、法规规定的其他条件。
按项核对办理要求
-/
def check_6dcfe50c32d3_10 : Rule :=
  ⟨"建设工程施工发包，除应当具备第九条规定的条件外，还应当具备下列条件：", .duty, ["依法领取了建设工程选址意见书、建设用地规划许可证、建设工程规划许可证", "依法取得了土地使用权", "按照国家有关规定到税务部门办理纳税手续", "有能够满足施工需要的施工图纸及有关技术资料", "建设资金已经落实", "法律、法规规定的其他条件"]⟩
theorem rule_6dcfe50c32d3_10 (i : Nat) (e : Evidence) :
    review check_6dcfe50c32d3_10 i e = positive check_6dcfe50c32d3_10.mode ↔
    e.scope check_6dcfe50c32d3_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6dcfe50c32d3_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6dcfe50c32d3_10 i e
example : tests check_6dcfe50c32d3_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十六条（节选）　对有良好志愿服务记录的志愿者，县级以上人民政府及其有关部门可以采取下列激励措施：（一）赠阅报刊、赠送市民卡和公共文化体育设施消费卡；（二）免费乘坐公共交通工具、游览旅游景点、享受健康保健体检、接受技能培训；（三）免押金办理图书借阅证；（四）其他激励措施。
按项核对可选方式
-/
def check_36cb7aec25a5_36 : Rule :=
  ⟨"对有良好志愿服务记录的志愿者，县级以上人民政府及其有关部门可以采取下列激励措施：", .option, ["赠阅报刊、赠送市民卡和公共文化体育设施消费卡", "免费乘坐公共交通工具、游览旅游景点、享受健康保健体检、接受技能培训", "免押金办理图书借阅证", "其他激励措施"]⟩
theorem rule_36cb7aec25a5_36 (i : Nat) (e : Evidence) :
    review check_36cb7aec25a5_36 i e = positive check_36cb7aec25a5_36.mode ↔
    e.scope check_36cb7aec25a5_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36cb7aec25a5_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36cb7aec25a5_36 i e
example : tests check_36cb7aec25a5_36 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十二条（节选）　国家机关工作人员应当树立全心全意为人民服务的宗旨意识，在执行公务活动中，自觉遵守下列规定：（一）着装整洁规范；（二）平等对待服务对象；（三）使用文明规范用语，语气平和，态度和蔼；（四）按照规定主动出示工作证件或者其他执行公务证件，亮明身份；（五）不拒绝、不推诿属于职责范围内的事项；（六）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_12 : Rule :=
  ⟨"国家机关工作人员应当树立全心全意为人民服务的宗旨意识，在执行公务活动中，自觉遵守下列规定：", .duty, ["着装整洁规范", "平等对待服务对象", "使用文明规范用语，语气平和，态度和蔼", "按照规定主动出示工作证件或者其他执行公务证件，亮明身份", "不拒绝、不推诿属于职责范围内的事项", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_12 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_12 i e = positive check_641e3d33b94c_12.mode ↔
    e.scope check_641e3d33b94c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_12 i e
example : tests check_641e3d33b94c_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十三条（节选）　公民应当在公共场所言行举止文明，自觉遵守下列规定：（一）购买商品或者等候服务时依次排队；（二）不在禁止吸烟的场所吸烟；（三）上下楼梯靠右侧通行，乘坐电梯先下后上，不在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；（四）在参观展览会、博览会和观看文艺演出、体育比赛等活动时，服从现场管理，注重礼仪，保持场地整洁；（五）不争吵谩骂，不大声喧哗，轻声接打电话；（六）开展广场舞、露天演唱等娱乐、健身、宣传活动时，合理利用场地、设施和音响器材，噪声值不超过社会生活环境噪声排放标准、不扰民；（七）使用高音喇叭、音响等开展商业营销活动时，噪声值不超过社会生活环境噪声排放标准、不扰民；（八）不妨碍公共秩序和公共交通；（九）不拆解、破坏共享交通工具及其相关设施设备，使用后有序停放；（十）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_13 : Rule :=
  ⟨"公民应当在公共场所言行举止文明，自觉遵守下列规定：", .duty, ["购买商品或者等候服务时依次排队", "不在禁止吸烟的场所吸烟", "上下楼梯靠右侧通行，乘坐电梯先下后上，不在运行的自动扶梯、自动人行道逆行以及在其出入口滞留", "在参观展览会、博览会和观看文艺演出、体育比赛等活动时，服从现场管理，注重礼仪，保持场地整洁", "不争吵谩骂，不大声喧哗，轻声接打电话", "开展广场舞、露天演唱等娱乐、健身、宣传活动时，合理利用场地、设施和音响器材，噪声值不超过社会生活环境噪声排放标准、不扰民", "使用高音喇叭、音响等开展商业营销活动时，噪声值不超过社会生活环境噪声排放标准、不扰民", "不妨碍公共秩序和公共交通", "不拆解、破坏共享交通工具及其相关设施设备，使用后有序停放", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_13 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_13 i e = positive check_641e3d33b94c_13.mode ↔
    e.scope check_641e3d33b94c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_13 i e
example : tests check_641e3d33b94c_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十四条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随地吐痰、便溺；（二）不乱扔烟头、果皮、纸屑等垃圾；（三）不乱涂、乱画、乱刻；（四）不损坏公共环境卫生设施、花草树木；（五）文明如厕，维护公共厕所的清洁、卫生，爱护设备、设施；（六）不随意张贴、散发、喷涂广告或者传单；（七）不乱堆放杂物；（八）不擅自在街道两侧和公共场地摆摊设点、占道经营；（九）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_14 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定：", .duty, ["不随地吐痰、便溺", "不乱扔烟头、果皮、纸屑等垃圾", "不乱涂、乱画、乱刻", "不损坏公共环境卫生设施、花草树木", "文明如厕，维护公共厕所的清洁、卫生，爱护设备、设施", "不随意张贴、散发、喷涂广告或者传单", "不乱堆放杂物", "不擅自在街道两侧和公共场地摆摊设点、占道经营", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_14 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_14 i e = positive check_641e3d33b94c_14.mode ↔
    e.scope check_641e3d33b94c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_14 i e
example : tests check_641e3d33b94c_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十七条（节选）　家庭、学校、社会应当加强学生文明习惯养成教育，中小学生应当结合自我教育自觉养成文明行为习惯，自觉遵守下列规定：（一）热爱祖国，升国旗、奏唱国歌时肃立行礼；（二）尊重和感恩父母、老师、长辈；（三）团结同学，不恃强凌弱，不给同学起侮辱性绰号，不歧视他人；（四）尊重他人的劳动成果；（五）勤俭节约，爱护公共财物；（六）自觉使用礼貌用语；（七）安全、合理使用网络，不沉迷网络游戏，不浏览不良信息；（八）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_17 : Rule :=
  ⟨"家庭、学校、社会应当加强学生文明习惯养成教育，中小学生应当结合自我教育自觉养成文明行为习惯，自觉遵守下列规定：", .duty, ["热爱祖国，升国旗、奏唱国歌时肃立行礼", "尊重和感恩父母、老师、长辈", "团结同学，不恃强凌弱，不给同学起侮辱性绰号，不歧视他人", "尊重他人的劳动成果", "勤俭节约，爱护公共财物", "自觉使用礼貌用语", "安全、合理使用网络，不沉迷网络游戏，不浏览不良信息", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_17 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_17 i e = positive check_641e3d33b94c_17.mode ↔
    e.scope check_641e3d33b94c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_17 i e
example : tests check_641e3d33b94c_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十一条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）遵守旅游管理规定和文明旅游公约，尊重当地风俗习惯、文化传统和宗教信仰；（二）服从景区景点引导、管理，不违法从事危及他人以及自身人身财产安全的活动；（三）爱护公共环境卫生，保护生态环境，不破坏、损毁公共设施和文物古迹、风景名胜等文化旅游资源；（四）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_21 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .duty, ["遵守旅游管理规定和文明旅游公约，尊重当地风俗习惯、文化传统和宗教信仰", "服从景区景点引导、管理，不违法从事危及他人以及自身人身财产安全的活动", "爱护公共环境卫生，保护生态环境，不破坏、损毁公共设施和文物古迹、风景名胜等文化旅游资源", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_21 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_21 i e = positive check_641e3d33b94c_21.mode ↔
    e.scope check_641e3d33b94c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_21 i e
example : tests check_641e3d33b94c_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十二条（节选）　公民应当深切缅怀英雄烈士，参加英雄烈士纪念活动或者参观英雄烈士纪念设施时，自觉遵守下列规定：（一）保持安静和庄严肃穆，不得嬉闹喧哗；（二）爱护历史文物，不得亵渎、侵占、破坏、污损英雄烈士纪念设施；（三）衣着端庄得体，不得身着、佩戴与英雄烈士纪念设施环境、氛围不符的服饰、图标；（四）服从组织引导，不得扰乱公共秩序；（五）法律、法规的其他规定。
按项核对办理要求
-/
def check_641e3d33b94c_22 : Rule :=
  ⟨"公民应当深切缅怀英雄烈士，参加英雄烈士纪念活动或者参观英雄烈士纪念设施时，自觉遵守下列规定：", .duty, ["保持安静和庄严肃穆，不得嬉闹喧哗", "爱护历史文物，不得亵渎、侵占、破坏、污损英雄烈士纪念设施", "衣着端庄得体，不得身着、佩戴与英雄烈士纪念设施环境、氛围不符的服饰、图标", "服从组织引导，不得扰乱公共秩序", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_22 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_22 i e = positive check_641e3d33b94c_22.mode ↔
    e.scope check_641e3d33b94c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_22 i e
example : tests check_641e3d33b94c_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处、居民委员会、村民委员会应当采取下列措施，建设文明村镇：（一）加强基层群众性自治组织建设，依法制定村规民约，提升自我教育、自我管理、自我服务能力；（二）完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌；（三）开展文明乡风教育，推动移风易俗，治理陈规陋习；（四）培育弘扬新乡贤文化，妥善处理民间纠纷；（五）倡导邻里守望相助，为老年人、妇女、儿童、残疾人等提供帮助；（六）完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活；（七）加强村镇集市贸易管理，推动归行划市、路市分离、划点贸易。
按项核对办理要求
-/
def check_641e3d33b94c_44 : Rule :=
  ⟨"乡镇人民政府、街道办事处、居民委员会、村民委员会应当采取下列措施，建设文明村镇：", .duty, ["加强基层群众性自治组织建设，依法制定村规民约，提升自我教育、自我管理、自我服务能力", "完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌", "开展文明乡风教育，推动移风易俗，治理陈规陋习", "培育弘扬新乡贤文化，妥善处理民间纠纷", "倡导邻里守望相助，为老年人、妇女、儿童、残疾人等提供帮助", "完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活", "加强村镇集市贸易管理，推动归行划市、路市分离、划点贸易"]⟩
theorem rule_641e3d33b94c_44 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_44 i e = positive check_641e3d33b94c_44.mode ↔
    e.scope check_641e3d33b94c_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_44 i e
example : tests check_641e3d33b94c_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十五条（节选）　国家机关、企业事业单位应当采取下列措施，加强文明单位建设：（一）完善单位规章制度，科学、民主、规范管理；（二）建设健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明；（三）规范执行公务行为，公正文明执行公务，保障当事人合法权益；（四）规范经营行为，诚信守约，照章纳税；（五）规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，优质高效文明服务。
按项核对办理要求
-/
def check_641e3d33b94c_45 : Rule :=
  ⟨"国家机关、企业事业单位应当采取下列措施，加强文明单位建设：", .duty, ["完善单位规章制度，科学、民主、规范管理", "建设健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明", "规范执行公务行为，公正文明执行公务，保障当事人合法权益", "规范经营行为，诚信守约，照章纳税", "规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，优质高效文明服务"]⟩
theorem rule_641e3d33b94c_45 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_45 i e = positive check_641e3d33b94c_45.mode ↔
    e.scope check_641e3d33b94c_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_45 i e
example : tests check_641e3d33b94c_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十七条（节选）　各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：（一）道路、桥梁、公共交通工具、公交站台、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）商场、超市、农贸市场、集市市场等生活设施；（五）公共厕所、垃圾存放清运、污水收集处理等环卫设施；（六）体育场馆、图书馆、博物馆、科技馆、文化馆、美术馆、影剧院等公共文化设施；（七）公园、广场等休闲娱乐设施；（八）行政区划、景区景点、居住小区、街道、楼宇、门牌等地名指位设施；（九）广告栏、宣传栏等广告宣传设施；（十）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_641e3d33b94c_57 : Rule :=
  ⟨"各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：", .duty, ["道路、桥梁、公共交通工具、公交站台、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "商场、超市、农贸市场、集市市场等生活设施", "公共厕所、垃圾存放清运、污水收集处理等环卫设施", "体育场馆、图书馆、博物馆、科技馆、文化馆、美术馆、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "行政区划、景区景点、居住小区、街道、楼宇、门牌等地名指位设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_641e3d33b94c_57 (i : Nat) (e : Evidence) :
    review check_641e3d33b94c_57 i e = positive check_641e3d33b94c_57.mode ↔
    e.scope check_641e3d33b94c_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641e3d33b94c_57 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641e3d33b94c_57 i e
example : tests check_641e3d33b94c_57 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十条（节选）　林木种苗生产经营者有下列情形之一的，不需要办理生产经营许可证，但应当向当地县级人民政府林业主管部门备案：（一）在生产经营许可证载明的有效区域内设立分支机构的；（二）专门经营不再分装的包装林木种苗的；（三）受具有生产经营许可证的生产经营者书面委托，生产、代销其林木种苗的。
按项核对择一事由
-/
def check_a1748d8fa2ae_20 : Rule :=
  ⟨"林木种苗生产经营者有下列情形之一的，不需要办理生产经营许可证，但应当向当地县级人民政府林业主管部门备案：", .trigger, ["在生产经营许可证载明的有效区域内设立分支机构的", "专门经营不再分装的包装林木种苗的", "受具有生产经营许可证的生产经营者书面委托，生产、代销其林木种苗的"]⟩
theorem rule_a1748d8fa2ae_20 (i : Nat) (e : Evidence) :
    review check_a1748d8fa2ae_20 i e = positive check_a1748d8fa2ae_20.mode ↔
    e.scope check_a1748d8fa2ae_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a1748d8fa2ae_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a1748d8fa2ae_20 i e
example : tests check_a1748d8fa2ae_20 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十三条（节选）　自治区水文机构对申请人提出的设立专用水文测站的申请，应当根据下列不同情形分别作出处理：（一）申请材料齐全、符合法定形式、属于本机构受理范围的，应当予以受理；（二）提交的材料不完备或者申请书内容填注不明的，应当当场或者在五日内一次告知申请人补正；（三）不属于本机构受理范围的，应当即时告知申请人向有受理权限的机构提出申请。
按项核对办理要求
-/
def check_11b53b821def_13 : Rule :=
  ⟨"自治区水文机构对申请人提出的设立专用水文测站的申请，应当根据下列不同情形分别作出处理：", .duty, ["申请材料齐全、符合法定形式、属于本机构受理范围的，应当予以受理", "提交的材料不完备或者申请书内容填注不明的，应当当场或者在五日内一次告知申请人补正", "不属于本机构受理范围的，应当即时告知申请人向有受理权限的机构提出申请"]⟩
theorem rule_11b53b821def_13 (i : Nat) (e : Evidence) :
    review check_11b53b821def_13 i e = positive check_11b53b821def_13.mode ↔
    e.scope check_11b53b821def_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11b53b821def_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11b53b821def_13 i e
example : tests check_11b53b821def_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十三条（节选）　从事河道采砂活动应当遵守下列规定:（一）按照河道采砂许可证的规定采砂;（二）不得在禁采区、禁采期采砂作业;（三）不得改变河势、损坏水工程、破坏水生态环境;（四）不得改变和损坏水文和防汛测报设施、破坏航道通航条件;（五）在通航河道采砂作业应当服从通航要求并设立明显标志;（六）及时清运砂石、平整弃料堆体或者采砂坑槽;（七）法律法规有关河道采砂的其他规定。
按项核对办理要求
-/
def check_ef0837f3a3ad_23 : Rule :=
  ⟨"从事河道采砂活动应当遵守下列规定:", .duty, ["按照河道采砂许可证的规定采砂", "不得在禁采区、禁采期采砂作业", "不得改变河势、损坏水工程、破坏水生态环境", "不得改变和损坏水文和防汛测报设施、破坏航道通航条件", "在通航河道采砂作业应当服从通航要求并设立明显标志", "及时清运砂石、平整弃料堆体或者采砂坑槽", "法律法规有关河道采砂的其他规定"]⟩
theorem rule_ef0837f3a3ad_23 (i : Nat) (e : Evidence) :
    review check_ef0837f3a3ad_23 i e = positive check_ef0837f3a3ad_23.mode ↔
    e.scope check_ef0837f3a3ad_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef0837f3a3ad_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ef0837f3a3ad_23 i e
example : tests check_ef0837f3a3ad_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十五条（节选）　县级以上人民政府应当按照下列规定，并根据本地实际加强海上搜寻救助力量建设：（一）指定具有海上搜寻救助能力的单位及其装备作为社会救助力量；（二）鼓励和扶持有关单位建立各种形式的海上搜寻救助队伍；（三）建立健全海上搜寻救助专家人才库；（四）建立完善海上搜寻救助保障设施。
按项核对办理要求
-/
def check_2042e8c3318b_25 : Rule :=
  ⟨"县级以上人民政府应当按照下列规定，并根据本地实际加强海上搜寻救助力量建设：", .duty, ["指定具有海上搜寻救助能力的单位及其装备作为社会救助力量", "鼓励和扶持有关单位建立各种形式的海上搜寻救助队伍", "建立健全海上搜寻救助专家人才库", "建立完善海上搜寻救助保障设施"]⟩
theorem rule_2042e8c3318b_25 (i : Nat) (e : Evidence) :
    review check_2042e8c3318b_25 i e = positive check_2042e8c3318b_25.mode ↔
    e.scope check_2042e8c3318b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2042e8c3318b_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2042e8c3318b_25 i e
example : tests check_2042e8c3318b_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四十二条（节选）　沿海县级以上人民政府海洋行政主管部门和有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）未按照本条例规定的权限和程序制定、修改海洋功能区划的；（二）违反本条例规定批准项目用海、出让海域使用权的；（三）对符合法定条件的海域使用申请不予受理，或者对不符合法定条件的海域使用申请予以批准的；（四）发现用海违法行为不予查处的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
按项核对择一事由
-/
def check_ed6d36e39005_42 : Rule :=
  ⟨"沿海县级以上人民政府海洋行政主管部门和有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：", .trigger, ["未按照本条例规定的权限和程序制定、修改海洋功能区划的", "违反本条例规定批准项目用海、出让海域使用权的", "对符合法定条件的海域使用申请不予受理，或者对不符合法定条件的海域使用申请予以批准的", "发现用海违法行为不予查处的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_ed6d36e39005_42 (i : Nat) (e : Evidence) :
    review check_ed6d36e39005_42 i e = positive check_ed6d36e39005_42.mode ↔
    e.scope check_ed6d36e39005_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed6d36e39005_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed6d36e39005_42 i e
example : tests check_ed6d36e39005_42 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十二条（节选）　港口建设项目开工前，建设单位应当按照项目管理权限向港口行政管理部门提交下列材料复印件予以备案：（一）施工图设计批复文件；（二）控制性用地、用海的批复；（三）质量监督手续材料；（四）与施工单位和监理单位签订的合同。
按项核对办理要求
-/
def check_e68db408a5d3_22 : Rule :=
  ⟨"港口建设项目开工前，建设单位应当按照项目管理权限向港口行政管理部门提交下列材料复印件予以备案：", .duty, ["施工图设计批复文件", "控制性用地、用海的批复", "质量监督手续材料", "与施工单位和监理单位签订的合同"]⟩
theorem rule_e68db408a5d3_22 (i : Nat) (e : Evidence) :
    review check_e68db408a5d3_22 i e = positive check_e68db408a5d3_22.mode ↔
    e.scope check_e68db408a5d3_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e68db408a5d3_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e68db408a5d3_22 i e
example : tests check_e68db408a5d3_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十九条（节选）　业主委员会由业主大会会议依法选举产生，对业主大会负责，受业主大会监督，履行下列职责：（一）执行业主大会的决定；（二）召集业主大会会议，报告物业管理实施情况、业主委员会履职情况；（三）与业主大会选聘、续聘的物业服务人签订物业服务合同，与退出的物业服务人进行交接；（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同，调解业主之间、业主与物业服务人之间因物业使用、维护和管理产生的纠纷；（五）监督管理规约的实施，对违反管理规约的行为进行制止；（六）督促业主支付物业费及其他相关费用；（七）组织和监督物业专项维修资金的筹集和使用；（八）提出业主共有部分经营管理方案以及经营收益的管理、分配与使用方案；（九）在物业管理区域内配合有关主管部门开展执法工作；（十）配合、支持街道办事处、乡镇人民政府、居（村）民委员会依法履行职责，在街道办事处、乡镇人民政府、居（村）民委员会监督、指导下参与社区治理工作；（十一）业主大会赋予的其他职责。
按项核对明列职责
-/
def check_d2c63f5fc350_29 : Rule :=
  ⟨"业主委员会由业主大会会议依法选举产生，对业主大会负责，受业主大会监督，履行下列职责：", .role, ["执行业主大会的决定", "召集业主大会会议，报告物业管理实施情况、业主委员会履职情况", "与业主大会选聘、续聘的物业服务人签订物业服务合同，与退出的物业服务人进行交接", "及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同，调解业主之间、业主与物业服务人之间因物业使用、维护和管理产生的纠纷", "监督管理规约的实施，对违反管理规约的行为进行制止", "督促业主支付物业费及其他相关费用", "组织和监督物业专项维修资金的筹集和使用", "提出业主共有部分经营管理方案以及经营收益的管理、分配与使用方案", "在物业管理区域内配合有关主管部门开展执法工作", "配合、支持街道办事处、乡镇人民政府、居（村）民委员会依法履行职责，在街道办事处、乡镇人民政府、居（村）民委员会监督、指导下参与社区治理工作", "业主大会赋予的其他职责"]⟩
theorem rule_d2c63f5fc350_29 (i : Nat) (e : Evidence) :
    review check_d2c63f5fc350_29 i e = positive check_d2c63f5fc350_29.mode ↔
    e.scope check_d2c63f5fc350_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2c63f5fc350_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2c63f5fc350_29 i e
example : tests check_d2c63f5fc350_29 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十七条（节选）　建设单位应当在物业承接查验前二十日内向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、绿化工程竣工图等竣工验收资料；（二）共用设施设备清单及其安装、使用和维护保养等技术资料；（三）供电、供水、供燃气、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）物业服务用房的清单；（六）按照国家有关规定承接查验所必需的其他资料。
按项核对办理要求
-/
def check_d2c63f5fc350_47 : Rule :=
  ⟨"建设单位应当在物业承接查验前二十日内向物业服务人移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、绿化工程竣工图等竣工验收资料", "共用设施设备清单及其安装、使用和维护保养等技术资料", "供电、供水、供燃气、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "物业服务用房的清单", "按照国家有关规定承接查验所必需的其他资料"]⟩
theorem rule_d2c63f5fc350_47 (i : Nat) (e : Evidence) :
    review check_d2c63f5fc350_47 i e = positive check_d2c63f5fc350_47.mode ↔
    e.scope check_d2c63f5fc350_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2c63f5fc350_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2c63f5fc350_47 i e
example : tests check_d2c63f5fc350_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十五条（节选）　县级以上人民政府特种设备安全监督管理部门应当对下列电梯的使用管理单位、维护保养单位实施重点监督检查：（一）重大活动需要使用的;（二）公众聚集场所使用的；（三）超高层建筑使用的；（四）使用年限达到设计年限或者使用次数的；（五）移装的；（六）故障频率或者投诉率较高的；（七）其他需要实施重点监督检查的。
按项核对办理要求
-/
def check_aa9480b84d91_35 : Rule :=
  ⟨"县级以上人民政府特种设备安全监督管理部门应当对下列电梯的使用管理单位、维护保养单位实施重点监督检查：", .duty, ["重大活动需要使用的", "公众聚集场所使用的", "超高层建筑使用的", "使用年限达到设计年限或者使用次数的", "移装的", "故障频率或者投诉率较高的", "其他需要实施重点监督检查的"]⟩
theorem rule_aa9480b84d91_35 (i : Nat) (e : Evidence) :
    review check_aa9480b84d91_35 i e = positive check_aa9480b84d91_35.mode ↔
    e.scope check_aa9480b84d91_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aa9480b84d91_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aa9480b84d91_35 i e
example : tests check_aa9480b84d91_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十二条（节选）　失信惩戒措施补充清单确定的惩戒措施应当限制在下列范围内：（一）在行政管理和公共服务中，限制享受相关便利；（二）在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查；（三）在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制；（四）在公共资源交易中，予以相应减分、降低信用等次；（五）限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例；（六）在评比表彰中，作出相应限制；（七）取消财政性资金补助、项目支持；（八）地方性法规规定的其他惩戒措施。
按项核对办理要求
-/
def check_c7b050c547da_42 : Rule :=
  ⟨"失信惩戒措施补充清单确定的惩戒措施应当限制在下列范围内：", .duty, ["在行政管理和公共服务中，限制享受相关便利", "在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查", "在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制", "在公共资源交易中，予以相应减分、降低信用等次", "限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例", "在评比表彰中，作出相应限制", "取消财政性资金补助、项目支持", "地方性法规规定的其他惩戒措施"]⟩
theorem rule_c7b050c547da_42 (i : Nat) (e : Evidence) :
    review check_c7b050c547da_42 i e = positive check_c7b050c547da_42.mode ↔
    e.scope check_c7b050c547da_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7b050c547da_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7b050c547da_42 i e
example : tests check_c7b050c547da_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第九条（节选）　开展科普活动可以采取下列形式：（一）举办科技活动周、科普讲座、专题报告、研讨会和科技成果、科普作品展示会；（二）举办科技咨询、服务、信息发布和示范活动；（三）在学校开设科技活动课，开展科技发明、制作，组织科学考察、科普夏（冬）令营活动；（四）建立文化、科技、卫生下乡下厂制度，开展科技帮扶、技术培训和技术、技能竞赛活动；（五）编写、制作、出版、发行科普读物、音像制品和电子出版物，开展科普文艺活动；（六）开通科普网站，开设或者转播广播、电视科普节目，开辟报刊科普专栏、专版，运用各种大众传媒刊载、播放科普公益广告；（七）实施科普教育工程和科普示范工程，创建并开放青少年科技教育基地、科普示范基地，开放科学技术场馆，开设科普图书、报刊阅读场所，放映科普电影、科普录像；（八）设立科普画廊、科普橱窗和科普广告牌，展示科普知识文字、图片、模型和实物；（九）其他科普活动形式。
按项核对可选方式
-/
def check_a2780e125de7_9 : Rule :=
  ⟨"开展科普活动可以采取下列形式：", .option, ["举办科技活动周、科普讲座、专题报告、研讨会和科技成果、科普作品展示会", "举办科技咨询、服务、信息发布和示范活动", "在学校开设科技活动课，开展科技发明、制作，组织科学考察、科普夏（冬）令营活动", "建立文化、科技、卫生下乡下厂制度，开展科技帮扶、技术培训和技术、技能竞赛活动", "编写、制作、出版、发行科普读物、音像制品和电子出版物，开展科普文艺活动", "开通科普网站，开设或者转播广播、电视科普节目，开辟报刊科普专栏、专版，运用各种大众传媒刊载、播放科普公益广告", "实施科普教育工程和科普示范工程，创建并开放青少年科技教育基地、科普示范基地，开放科学技术场馆，开设科普图书、报刊阅读场所，放映科普电影、科普录像", "设立科普画廊、科普橱窗和科普广告牌，展示科普知识文字、图片、模型和实物", "其他科普活动形式"]⟩
theorem rule_a2780e125de7_9 (i : Nat) (e : Evidence) :
    review check_a2780e125de7_9 i e = positive check_a2780e125de7_9.mode ↔
    e.scope check_a2780e125de7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a2780e125de7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a2780e125de7_9 i e
example : tests check_a2780e125de7_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十五条（节选）　保护责任人按照下列规定确定：（一）国家所有的，为其使用人或者管理人；（二）集体所有的，为该集体组织；（三）私人所有的，为其所有人、使用人或者所有人、使用人委托的人；（四）权属不明确的，由红色资源管理部门指定。
按项核对办理规定
-/
def check_0e52eec342f2_25 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，为其使用人或者管理人", "集体所有的，为该集体组织", "私人所有的，为其所有人、使用人或者所有人、使用人委托的人", "权属不明确的，由红色资源管理部门指定"]⟩
theorem rule_0e52eec342f2_25 (i : Nat) (e : Evidence) :
    review check_0e52eec342f2_25 i e = positive check_0e52eec342f2_25.mode ↔
    e.scope check_0e52eec342f2_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e52eec342f2_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e52eec342f2_25 i e
example : tests check_0e52eec342f2_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十三条（节选）　查处统计违法行为的权限，按照下列规定执行：（一）各级人民政府统计机构的统计违法行为，由本级人民政府会同上一级人民政府统计机构和监察机关查处；（二）下级人民政府的统计违法行为，由上一级人民政府责成统计机构和监察机关查处；（三）机关、社会团体、企业事业单位和其他经济组织的统计违法行为，由行为发生地人民政府统计机构会同监察机关或者有关主管部门查处；（四）重大统计违法行为，由上一级人民政府统计机构会同监察机关查处。
按项核对办理规定
-/
def check_a95482820f0a_13 : Rule :=
  ⟨"查处统计违法行为的权限，按照下列规定执行：", .standard, ["各级人民政府统计机构的统计违法行为，由本级人民政府会同上一级人民政府统计机构和监察机关查处", "下级人民政府的统计违法行为，由上一级人民政府责成统计机构和监察机关查处", "机关、社会团体、企业事业单位和其他经济组织的统计违法行为，由行为发生地人民政府统计机构会同监察机关或者有关主管部门查处", "重大统计违法行为，由上一级人民政府统计机构会同监察机关查处"]⟩
theorem rule_a95482820f0a_13 (i : Nat) (e : Evidence) :
    review check_a95482820f0a_13 i e = positive check_a95482820f0a_13.mode ↔
    e.scope check_a95482820f0a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a95482820f0a_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a95482820f0a_13 i e
example : tests check_a95482820f0a_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十六条（节选）　审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点说明下列内容：（一）本级人民代表大会常务委员会有关决议以及审议意见的落实情况；（二）审计查出问题的整改情况；（三）审计移交、移送违纪违法事项以及相关责任人的处理情况；（四）被审计单位建立健全财务管理以及相关规章制度情况；（五）尚未完成整改的问题及其原因；（六）进一步落实整改的措施以及建议；（七）其他需要报告的事项。
按项核对办理要求
-/
def check_716111822760_46 : Rule :=
  ⟨"审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点说明下列内容：", .duty, ["本级人民代表大会常务委员会有关决议以及审议意见的落实情况", "审计查出问题的整改情况", "审计移交、移送违纪违法事项以及相关责任人的处理情况", "被审计单位建立健全财务管理以及相关规章制度情况", "尚未完成整改的问题及其原因", "进一步落实整改的措施以及建议", "其他需要报告的事项"]⟩
theorem rule_716111822760_46 (i : Nat) (e : Evidence) :
    review check_716111822760_46 i e = positive check_716111822760_46.mode ↔
    e.scope check_716111822760_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_716111822760_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_716111822760_46 i e
example : tests check_716111822760_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第八条（节选）　窃电行为经查证属实的，窃电量按照下列方法计算确定：（一）擅自在供用电设施上接线窃电的，窃电量按照所接设备的额定容量（千伏安视同千瓦）乘以窃电时间；（二）通过自制、改制或者无铭牌容量的用电装置窃电的，窃电量按照实测的最大电流值确定的装置容量乘以窃电时间；（三）在总表上窃电的，窃电量按照各分表电量之和减去总表抄见电量，没有安装分表或者分表安装不全的，窃电量按照窃电容量乘以实际窃电时间再减去总表抄见电量；（四）能查明产品产量的，窃电量按照产品单耗电量乘以产品产量，加上其他辅助用电量，再减去用电计量装置的抄见电量；（五）采用其他方式窃电的，窃电量按照窃电容量乘以实际窃电时间再减去抄见电量；（六）窃电时间确实无法查明的，按照国家的有关规定处理。
按项核对办理规定
-/
def check_e38e2c5daf31_8 : Rule :=
  ⟨"窃电行为经查证属实的，窃电量按照下列方法计算确定：", .standard, ["擅自在供用电设施上接线窃电的，窃电量按照所接设备的额定容量（千伏安视同千瓦）乘以窃电时间", "通过自制、改制或者无铭牌容量的用电装置窃电的，窃电量按照实测的最大电流值确定的装置容量乘以窃电时间", "在总表上窃电的，窃电量按照各分表电量之和减去总表抄见电量，没有安装分表或者分表安装不全的，窃电量按照窃电容量乘以实际窃电时间再减去总表抄见电量", "能查明产品产量的，窃电量按照产品单耗电量乘以产品产量，加上其他辅助用电量，再减去用电计量装置的抄见电量", "采用其他方式窃电的，窃电量按照窃电容量乘以实际窃电时间再减去抄见电量", "窃电时间确实无法查明的，按照国家的有关规定处理"]⟩
theorem rule_e38e2c5daf31_8 (i : Nat) (e : Evidence) :
    review check_e38e2c5daf31_8 i e = positive check_e38e2c5daf31_8.mode ↔
    e.scope check_e38e2c5daf31_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e38e2c5daf31_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e38e2c5daf31_8 i e
example : tests check_e38e2c5daf31_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十二条（节选）　设立风景名胜区按以下规定办理：（一）市、县级风景名胜区由市、县人民政府风景名胜区行政主管部门组织有关部门提出风景名胜资源调查评价报告，报市、县人民政府审定公布，并报自治区建设行政主管部门备案；（二）自治区级风景名胜区由市、县人民政府提出风景名胜资源调查评价报告，报自治区人民政府审定公布，并报国务院建设行政主管部门备案；（三）国家重点风景名胜区由自治区人民政府提出风景名胜资源调查评价报告，报国务院审定公布。
按项核对办理规定
-/
def check_ad85c9b891b0_12 : Rule :=
  ⟨"设立风景名胜区按以下规定办理：", .standard, ["市、县级风景名胜区由市、县人民政府风景名胜区行政主管部门组织有关部门提出风景名胜资源调查评价报告，报市、县人民政府审定公布，并报自治区建设行政主管部门备案", "自治区级风景名胜区由市、县人民政府提出风景名胜资源调查评价报告，报自治区人民政府审定公布，并报国务院建设行政主管部门备案", "国家重点风景名胜区由自治区人民政府提出风景名胜资源调查评价报告，报国务院审定公布"]⟩
theorem rule_ad85c9b891b0_12 (i : Nat) (e : Evidence) :
    review check_ad85c9b891b0_12 i e = positive check_ad85c9b891b0_12.mode ↔
    e.scope check_ad85c9b891b0_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad85c9b891b0_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad85c9b891b0_12 i e
example : tests check_ad85c9b891b0_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
