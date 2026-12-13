import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第五十二条（节选）　单位或者个人弄虚作假，骗取政府专利资助、奖励的，由实施资助、奖励的机关撤销奖励，追回资助、奖励资金，有关单位或者个人五年内不得申报政府专利资助，相关信息纳入社会信用信息服务平台。
适用语境与禁止行为
-/
def check_5516b293877e_52 : Rule :=
  ⟨"单位或者个人弄虚作假，骗取政府专利资助、奖励的，由实施资助、奖励的机关撤销奖励，追回资助、奖励资金", "有关单位或者个人五年内", "", "申报政府专利资助，相关信息纳入社会信用信息服务平台", .ban⟩
theorem rule_5516b293877e_52 (e : Evidence) :
    review check_5516b293877e_52 e = outcome check_5516b293877e_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_5516b293877e_52.context = .yes ∧ e.party check_5516b293877e_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5516b293877e_52.action = .yes ∧ qualification check_5516b293877e_52 e = .yes :=
  review_iff check_5516b293877e_52 e
example : tests check_5516b293877e_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十六条（节选）　常委会会议期间召开的主任会议，各组召集人可以列席。
适用语境与选择办理
-/
def check_38997af1f283_16 : Rule :=
  ⟨"常委会会议期间召开的主任会议", "各组召集人", "", "列席", .choice⟩
theorem rule_38997af1f283_16 (e : Evidence) :
    review check_38997af1f283_16 e = outcome check_38997af1f283_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_38997af1f283_16.context = .yes ∧ e.party check_38997af1f283_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38997af1f283_16.action = .yes ∧ qualification check_38997af1f283_16 e = .yes :=
  review_iff check_38997af1f283_16 e
example : tests check_38997af1f283_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第四十四条（节选）　未经评价的经营绩效和未经确认的国有资本保值增值结果，不得作为国家出资企业业绩考核和工资总额确定等的依据。
适用语境与禁止行为
-/
def check_1607f82761db_44 : Rule :=
  ⟨"未经评价的经营绩效和未经确认的国有资本保值增值结果", "未经评价的经营绩效和未经确认的国有资本保值增值结果", "", "作为国家出资企业业绩考核和工资总额确定等的依据", .ban⟩
theorem rule_1607f82761db_44 (e : Evidence) :
    review check_1607f82761db_44 e = outcome check_1607f82761db_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1607f82761db_44.context = .yes ∧ e.party check_1607f82761db_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1607f82761db_44.action = .yes ∧ qualification check_1607f82761db_44 e = .yes :=
  review_iff check_1607f82761db_44 e
example : tests check_1607f82761db_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十五条（节选）　公共图书馆应当按照国家、省和行业标准有效改善古籍和其他珍贵、易损文献信息的存藏条件，建立相应的保护制度，采取专门的保护措施，确保其安全。
适用语境与履行义务
-/
def check_50741d75a530_25 : Rule :=
  ⟨"公共图书馆", "公共图书馆", "", "按照国家、省和行业标准有效改善古籍和其他珍贵、易损文献信息的存藏条件，建立相应的保护制度，采取专门的保护措施，确保其安全", .duty⟩
theorem rule_50741d75a530_25 (e : Evidence) :
    review check_50741d75a530_25 e = outcome check_50741d75a530_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_50741d75a530_25.context = .yes ∧ e.party check_50741d75a530_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50741d75a530_25.action = .yes ∧ qualification check_50741d75a530_25 e = .yes :=
  review_iff check_50741d75a530_25 e
example : tests check_50741d75a530_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十二条（节选）　招标投标违法违规信息记录和信用评价结果应当作为资格审查、评标、定标的评审因素。
适用语境与履行义务
-/
def check_f89ec83c9176_32 : Rule :=
  ⟨"招标投标违法违规信息记录和信用评价结果", "招标投标违法违规信息记录和信用评价结果", "", "作为资格审查、评标、定标的评审因素", .duty⟩
theorem rule_f89ec83c9176_32 (e : Evidence) :
    review check_f89ec83c9176_32 e = outcome check_f89ec83c9176_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f89ec83c9176_32.context = .yes ∧ e.party check_f89ec83c9176_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f89ec83c9176_32.action = .yes ∧ qualification check_f89ec83c9176_32 e = .yes :=
  review_iff check_f89ec83c9176_32 e
example : tests check_f89ec83c9176_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十八条（节选）　代表受选民的监督，选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_1baae04b3e56_48 : Rule :=
  ⟨"代表受选民的监督", "选民", "", "罢免自己选出的代表", .right⟩
theorem rule_1baae04b3e56_48 (e : Evidence) :
    review check_1baae04b3e56_48 e = outcome check_1baae04b3e56_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_1baae04b3e56_48.context = .yes ∧ e.party check_1baae04b3e56_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1baae04b3e56_48.action = .yes ∧ qualification check_1baae04b3e56_48 e = .yes :=
  review_iff check_1baae04b3e56_48 e
example : tests check_1baae04b3e56_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第六条（节选）　未经登记并编入司法鉴定机构和司法鉴定人名册，任何组织和个人不得从事统一登记管理范围内的司法鉴定业务。
适用语境与禁止行为
-/
def check_8d9affa2c75a_6 : Rule :=
  ⟨"未经登记并编入司法鉴定机构和司法鉴定人名册", "任何组织和个人", "", "从事统一登记管理范围内的司法鉴定业务", .ban⟩
theorem rule_8d9affa2c75a_6 (e : Evidence) :
    review check_8d9affa2c75a_6 e = outcome check_8d9affa2c75a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9affa2c75a_6.context = .yes ∧ e.party check_8d9affa2c75a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9affa2c75a_6.action = .yes ∧ qualification check_8d9affa2c75a_6 e = .yes :=
  review_iff check_8d9affa2c75a_6 e
example : tests check_8d9affa2c75a_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，可以对有关设施、设备、物品采取查封、扣押等行政强制措施。
适用语境与选择办理
-/
def check_5be3f7717b57_21 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "", "对有关设施、设备、物品采取查封、扣押等行政强制措施", .choice⟩
theorem rule_5be3f7717b57_21 (e : Evidence) :
    review check_5be3f7717b57_21 e = outcome check_5be3f7717b57_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5be3f7717b57_21.context = .yes ∧ e.party check_5be3f7717b57_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5be3f7717b57_21.action = .yes ∧ qualification check_5be3f7717b57_21 e = .yes :=
  review_iff check_5be3f7717b57_21 e
example : tests check_5be3f7717b57_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第十八条（节选）　未经安全生产教育培训合格的从业人员，不得上岗作业。
适用语境与禁止行为
-/
def check_aada10e7d458_18 : Rule :=
  ⟨"未经安全生产教育培训合格的从业人员", "未经安全生产教育培训合格的从业人员", "", "上岗作业", .ban⟩
theorem rule_aada10e7d458_18 (e : Evidence) :
    review check_aada10e7d458_18 e = outcome check_aada10e7d458_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_18.context = .yes ∧ e.party check_aada10e7d458_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_18.action = .yes ∧ qualification check_aada10e7d458_18 e = .yes :=
  review_iff check_aada10e7d458_18 e
example : tests check_aada10e7d458_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十二条（节选）　生产经营单位的生产区域、生活区域、储存区域之间应当保持规定的安全距离。
适用语境与履行义务
-/
def check_aada10e7d458_22 : Rule :=
  ⟨"生产经营单位的生产区域、生活区域、储存区域之间", "生产经营单位的生产区域、生活区域、储存区域之间", "", "保持规定的安全距离", .duty⟩
theorem rule_aada10e7d458_22 (e : Evidence) :
    review check_aada10e7d458_22 e = outcome check_aada10e7d458_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_22.context = .yes ∧ e.party check_aada10e7d458_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_22.action = .yes ∧ qualification check_aada10e7d458_22 e = .yes :=
  review_iff check_aada10e7d458_22 e
example : tests check_aada10e7d458_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十七条（节选）　负有安全生产监督管理职责的部门应当相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作。
适用语境与履行义务
-/
def check_aada10e7d458_47 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作", .duty⟩
theorem rule_aada10e7d458_47 (e : Evidence) :
    review check_aada10e7d458_47 e = outcome check_aada10e7d458_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_47.context = .yes ∧ e.party check_aada10e7d458_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_47.action = .yes ∧ qualification check_aada10e7d458_47 e = .yes :=
  review_iff check_aada10e7d458_47 e
example : tests check_aada10e7d458_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十三条（节选）　负有安全生产监督管理职责的部门应当完善安全生产举报受理、核查、协调、督办、移送、答复等处理程序，公开电话、信箱或者电子邮箱等举报渠道，及时受理有关安全生产的报告或者举报，并将处理情况告知报告人或者举报人。
适用语境与履行义务
-/
def check_aada10e7d458_53 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "完善安全生产举报受理、核查、协调、督办、移送、答复等处理程序，公开电话、信箱或者电子邮箱等举报渠道，及时受理有关安全生产的报告或者举报，并将处理情况告知报告人或者举报人", .duty⟩
theorem rule_aada10e7d458_53 (e : Evidence) :
    review check_aada10e7d458_53 e = outcome check_aada10e7d458_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_53.context = .yes ∧ e.party check_aada10e7d458_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_53.action = .yes ∧ qualification check_aada10e7d458_53 e = .yes :=
  review_iff check_aada10e7d458_53 e
example : tests check_aada10e7d458_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第五十条（节选）　对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的，应当严格按照法定权限和程序进行，并在条件允许的情况下，为中小企业预留必要的流动资金和往来账户，依法保护中小企业和相关人员的合法权益。
适用语境与履行义务
-/
def check_d76a19df33c5_50 : Rule :=
  ⟨"对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的", "对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的", "", "严格按照法定权限和程序进行，并在条件允许的情况下，为中小企业预留必要的流动资金和往来账户，依法保护中小企业和相关人员的合法权益", .duty⟩
theorem rule_d76a19df33c5_50 (e : Evidence) :
    review check_d76a19df33c5_50 e = outcome check_d76a19df33c5_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d76a19df33c5_50.context = .yes ∧ e.party check_d76a19df33c5_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d76a19df33c5_50.action = .yes ∧ qualification check_d76a19df33c5_50 e = .yes :=
  review_iff check_d76a19df33c5_50 e
example : tests check_d76a19df33c5_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十五条（节选）　由县级以上人民政府委派财务总监或者总会计师的单位，其重大经济业务事项应当实行单位负责人与委派人员联签制度。
适用语境与履行义务
-/
def check_b2205d435db5_15 : Rule :=
  ⟨"由县级以上人民政府委派财务总监或者总会计师的单位", "其重大经济业务事项", "", "实行单位负责人与委派人员联签制度", .duty⟩
theorem rule_b2205d435db5_15 (e : Evidence) :
    review check_b2205d435db5_15 e = outcome check_b2205d435db5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2205d435db5_15.context = .yes ∧ e.party check_b2205d435db5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2205d435db5_15.action = .yes ∧ qualification check_b2205d435db5_15 e = .yes :=
  review_iff check_b2205d435db5_15 e
example : tests check_b2205d435db5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_8ce4bcdbcd26_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_8ce4bcdbcd26_3 (e : Evidence) :
    review check_8ce4bcdbcd26_3 e = outcome check_8ce4bcdbcd26_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ce4bcdbcd26_3.context = .yes ∧ e.party check_8ce4bcdbcd26_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ce4bcdbcd26_3.action = .yes ∧ qualification check_8ce4bcdbcd26_3 e = .yes :=
  review_iff check_8ce4bcdbcd26_3 e
example : tests check_8ce4bcdbcd26_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十三条（节选）　特定问题调查委员会有权要求有关单位负责人汇报情况，调阅有关的案卷和材料，询问有关人员，组织听证、论证、专项审计和必要的鉴定。
适用语境与行使权利
-/
def check_7398f4c8ec8c_43 : Rule :=
  ⟨"特定问题调查委员会", "特定问题调查委员会", "", "要求有关单位负责人汇报情况，调阅有关的案卷和材料，询问有关人员，组织听证、论证、专项审计和必要的鉴定", .right⟩
theorem rule_7398f4c8ec8c_43 (e : Evidence) :
    review check_7398f4c8ec8c_43 e = outcome check_7398f4c8ec8c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7398f4c8ec8c_43.context = .yes ∧ e.party check_7398f4c8ec8c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7398f4c8ec8c_43.action = .yes ∧ qualification check_7398f4c8ec8c_43 e = .yes :=
  review_iff check_7398f4c8ec8c_43 e
example : tests check_7398f4c8ec8c_43 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十二条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_8fce6ce59e44_12 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_8fce6ce59e44_12 (e : Evidence) :
    review check_8fce6ce59e44_12 e = outcome check_8fce6ce59e44_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fce6ce59e44_12.context = .yes ∧ e.party check_8fce6ce59e44_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fce6ce59e44_12.action = .yes ∧ qualification check_8fce6ce59e44_12 e = .yes :=
  review_iff check_8fce6ce59e44_12 e
example : tests check_8fce6ce59e44_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第五条（节选）　工会必须遵守和维护宪法，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，深化改革和建设，保持和增强政治性、先进性、群众性。
适用语境与履行义务
-/
def check_6d2ca807370c_5 : Rule :=
  ⟨"工会", "工会", "", "遵守和维护宪法，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，深化改革和建设，保持和增强政治性、先进性、群众性", .duty⟩
theorem rule_6d2ca807370c_5 (e : Evidence) :
    review check_6d2ca807370c_5 e = outcome check_6d2ca807370c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2ca807370c_5.context = .yes ∧ e.party check_6d2ca807370c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2ca807370c_5.action = .yes ∧ qualification check_6d2ca807370c_5 e = .yes :=
  review_iff check_6d2ca807370c_5 e
example : tests check_6d2ca807370c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十一条（节选）　被撤销资格的，自撤销之日起，五年内不得申请教师资格。
适用语境与禁止行为
-/
def check_db3efb96d407_11 : Rule :=
  ⟨"被撤销资格的，自撤销之日起", "五年内", "", "申请教师资格", .ban⟩
theorem rule_db3efb96d407_11 (e : Evidence) :
    review check_db3efb96d407_11 e = outcome check_db3efb96d407_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_db3efb96d407_11.context = .yes ∧ e.party check_db3efb96d407_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db3efb96d407_11.action = .yes ∧ qualification check_db3efb96d407_11 e = .yes :=
  review_iff check_db3efb96d407_11 e
example : tests check_db3efb96d407_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十三条（节选）　教师平均工资水平应当不低于或高于本地区国家公务员平均工资水平。
适用语境与履行义务
-/
def check_db3efb96d407_23 : Rule :=
  ⟨"教师平均工资水平", "教师平均工资水平", "", "不低于或高于本地区国家公务员平均工资水平", .duty⟩
theorem rule_db3efb96d407_23 (e : Evidence) :
    review check_db3efb96d407_23 e = outcome check_db3efb96d407_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_db3efb96d407_23.context = .yes ∧ e.party check_db3efb96d407_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db3efb96d407_23.action = .yes ∧ qualification check_db3efb96d407_23 e = .yes :=
  review_iff check_db3efb96d407_23 e
example : tests check_db3efb96d407_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十八条（节选）　设立文物收藏单位，应当报省文物行政部门备案。
适用语境与履行义务
-/
def check_803b2cd5f430_18 : Rule :=
  ⟨"设立文物收藏单位", "设立文物收藏单位", "", "报省文物行政部门备案", .duty⟩
theorem rule_803b2cd5f430_18 (e : Evidence) :
    review check_803b2cd5f430_18 e = outcome check_803b2cd5f430_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_803b2cd5f430_18.context = .yes ∧ e.party check_803b2cd5f430_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_803b2cd5f430_18.action = .yes ∧ qualification check_803b2cd5f430_18 e = .yes :=
  review_iff check_803b2cd5f430_18 e
example : tests check_803b2cd5f430_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十七条（节选）　文物出境、入境应当按照法律、法规规定的程序办理。
适用语境与履行义务
-/
def check_803b2cd5f430_27 : Rule :=
  ⟨"文物出境、入境", "文物出境、入境", "", "按照法律、法规规定的程序办理", .duty⟩
theorem rule_803b2cd5f430_27 (e : Evidence) :
    review check_803b2cd5f430_27 e = outcome check_803b2cd5f430_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_803b2cd5f430_27.context = .yes ∧ e.party check_803b2cd5f430_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_803b2cd5f430_27.action = .yes ∧ qualification check_803b2cd5f430_27 e = .yes :=
  review_iff check_803b2cd5f430_27 e
example : tests check_803b2cd5f430_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十二条（节选）　废水井、废矿井应当由原使用者及时封闭。
适用语境与履行义务
-/
def check_516d8b90dda1_22 : Rule :=
  ⟨"废水井、废矿井", "废水井、废矿井", "", "由原使用者及时封闭", .duty⟩
theorem rule_516d8b90dda1_22 (e : Evidence) :
    review check_516d8b90dda1_22 e = outcome check_516d8b90dda1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_516d8b90dda1_22.context = .yes ∧ e.party check_516d8b90dda1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_516d8b90dda1_22.action = .yes ∧ qualification check_516d8b90dda1_22 e = .yes :=
  review_iff check_516d8b90dda1_22 e
example : tests check_516d8b90dda1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第八条（节选）　准予登记的机动车必须是符合机动车国家安全技术标准，并经国家机动车产品主管部门许可生产的产品。
适用语境与履行义务
-/
def check_c95c89e21102_8 : Rule :=
  ⟨"准予登记的机动车", "准予登记的机动车", "", "是符合机动车国家安全技术标准，并经国家机动车产品主管部门许可生产的产品", .duty⟩
theorem rule_c95c89e21102_8 (e : Evidence) :
    review check_c95c89e21102_8 e = outcome check_c95c89e21102_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_8.context = .yes ∧ e.party check_c95c89e21102_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_8.action = .yes ∧ qualification check_c95c89e21102_8 e = .yes :=
  review_iff check_c95c89e21102_8 e
example : tests check_c95c89e21102_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十一条（节选）　公路客运车辆营运时，在普通公路上行驶单程400公里以上、在高速公路上行驶单程600公里以上的，应当配备两名以上具有客运车辆驾驶资格的驾驶员。
适用语境与履行义务
-/
def check_c95c89e21102_11 : Rule :=
  ⟨"公路客运车辆营运时，在普通公路上行驶单程400公里以上、在高速公路上行驶单程600公里以上的", "公路客运车辆营运时，在普通公路上行驶单程400公里以上、在高速公路上行驶单程600公里以上的", "", "配备两名以上具有客运车辆驾驶资格的驾驶员", .duty⟩
theorem rule_c95c89e21102_11 (e : Evidence) :
    review check_c95c89e21102_11 e = outcome check_c95c89e21102_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_11.context = .yes ∧ e.party check_c95c89e21102_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_11.action = .yes ∧ qualification check_c95c89e21102_11 e = .yes :=
  review_iff check_c95c89e21102_11 e
example : tests check_c95c89e21102_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十七条（节选）　在没有设置出租车临时停靠站点的道路上，出租车应当遵守机动车临时停车的规定。
适用语境与履行义务
-/
def check_c95c89e21102_27 : Rule :=
  ⟨"在没有设置出租车临时停靠站点的道路上", "出租车", "", "遵守机动车临时停车的规定", .duty⟩
theorem rule_c95c89e21102_27 (e : Evidence) :
    review check_c95c89e21102_27 e = outcome check_c95c89e21102_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_27.context = .yes ∧ e.party check_c95c89e21102_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_27.action = .yes ∧ qualification check_c95c89e21102_27 e = .yes :=
  review_iff check_c95c89e21102_27 e
example : tests check_c95c89e21102_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十三条（节选）　高速公路沿线的各级人民政府及所属部门应当协助做好高速公路的交通安全管理工作。
适用语境与履行义务
-/
def check_c95c89e21102_33 : Rule :=
  ⟨"高速公路沿线的各级人民政府及所属部门", "高速公路沿线的各级人民政府及所属部门", "", "协助做好高速公路的交通安全管理工作", .duty⟩
theorem rule_c95c89e21102_33 (e : Evidence) :
    review check_c95c89e21102_33 e = outcome check_c95c89e21102_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_33.context = .yes ∧ e.party check_c95c89e21102_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_33.action = .yes ∧ qualification check_c95c89e21102_33 e = .yes :=
  review_iff check_c95c89e21102_33 e
example : tests check_c95c89e21102_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十九条（节选）　客运站与客运业主签订进站经营合同时，应当明确交通安全责任。
适用语境与履行义务
-/
def check_c95c89e21102_59 : Rule :=
  ⟨"客运站与客运业主签订进站经营合同时", "客运站与客运业主签订进站经营合同时", "", "明确交通安全责任", .duty⟩
theorem rule_c95c89e21102_59 (e : Evidence) :
    review check_c95c89e21102_59 e = outcome check_c95c89e21102_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_59.context = .yes ∧ e.party check_c95c89e21102_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_59.action = .yes ∧ qualification check_c95c89e21102_59 e = .yes :=
  review_iff check_c95c89e21102_59 e
example : tests check_c95c89e21102_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十条（节选）　特殊情况下，县级以上防汛指挥机构可以宣布提前或者延长本行政区域内的防汛期，报省防汛指挥机构备案。
适用语境与选择办理
-/
def check_b04108c9d107_20 : Rule :=
  ⟨"特殊情况下", "县级以上防汛指挥机构", "", "宣布提前或者延长本行政区域内的防汛期，报省防汛指挥机构备案", .choice⟩
theorem rule_b04108c9d107_20 (e : Evidence) :
    review check_b04108c9d107_20 e = outcome check_b04108c9d107_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b04108c9d107_20.context = .yes ∧ e.party check_b04108c9d107_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b04108c9d107_20.action = .yes ∧ qualification check_b04108c9d107_20 e = .yes :=
  review_iff check_b04108c9d107_20 e
example : tests check_b04108c9d107_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十一条（节选）　各级防汛指挥机构、水行政主管部门或其授权的水文机构负责向社会发布水文情报预报和汛情公告，其他部门和单位不得发布。
适用语境与禁止行为
-/
def check_b04108c9d107_21 : Rule :=
  ⟨"各级防汛指挥机构、水行政主管部门或其授权的水文机构负责向社会发布水文情报预报和汛情公告", "其他部门和单位", "", "发布", .ban⟩
theorem rule_b04108c9d107_21 (e : Evidence) :
    review check_b04108c9d107_21 e = outcome check_b04108c9d107_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b04108c9d107_21.context = .yes ∧ e.party check_b04108c9d107_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b04108c9d107_21.action = .yes ∧ qualification check_b04108c9d107_21 e = .yes :=
  review_iff check_b04108c9d107_21 e
example : tests check_b04108c9d107_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十二条（节选）　公民不得在其居住地以外的市、县发动、组织当地公民的集会、游行、示威。
适用语境与禁止行为
-/
def check_f5ce9bba9c43_22 : Rule :=
  ⟨"公民", "公民", "", "在其居住地以外的市、县发动、组织当地公民的集会、游行、示威", .ban⟩
theorem rule_f5ce9bba9c43_22 (e : Evidence) :
    review check_f5ce9bba9c43_22 e = outcome check_f5ce9bba9c43_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5ce9bba9c43_22.context = .yes ∧ e.party check_f5ce9bba9c43_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5ce9bba9c43_22.action = .yes ∧ qualification check_f5ce9bba9c43_22 e = .yes :=
  review_iff check_f5ce9bba9c43_22 e
example : tests check_f5ce9bba9c43_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十二条（节选）　被提出罢免的居民委员会成员有权提出申辩意见。
适用语境与行使权利
-/
def check_a588f2b4c5d3_42 : Rule :=
  ⟨"被提出罢免的居民委员会成员", "被提出罢免的居民委员会成员", "", "提出申辩意见", .right⟩
theorem rule_a588f2b4c5d3_42 (e : Evidence) :
    review check_a588f2b4c5d3_42 e = outcome check_a588f2b4c5d3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a588f2b4c5d3_42.context = .yes ∧ e.party check_a588f2b4c5d3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a588f2b4c5d3_42.action = .yes ∧ qualification check_a588f2b4c5d3_42 e = .yes :=
  review_iff check_a588f2b4c5d3_42 e
example : tests check_a588f2b4c5d3_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第四十二条（节选）　相关部门应当完善培训、激励、管理和服务制度，为志愿服务提供保障。
适用语境与履行义务
-/
def check_1f657c3caf6d_42 : Rule :=
  ⟨"相关部门", "相关部门", "", "完善培训、激励、管理和服务制度，为志愿服务提供保障", .duty⟩
theorem rule_1f657c3caf6d_42 (e : Evidence) :
    review check_1f657c3caf6d_42 e = outcome check_1f657c3caf6d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f657c3caf6d_42.context = .yes ∧ e.party check_1f657c3caf6d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f657c3caf6d_42.action = .yes ∧ qualification check_1f657c3caf6d_42 e = .yes :=
  review_iff check_1f657c3caf6d_42 e
example : tests check_1f657c3caf6d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第九条（节选）　流动人口可以依法参加居住地人民代表大会、基层群众自治组织和企业职工（代表）大会选举等，参与居住地经济社会事务的管理，参加居住地劳动模范、先进工作者等的评选。
适用语境与选择办理
-/
def check_176346ce7c47_9 : Rule :=
  ⟨"流动人口", "流动人口", "", "依法参加居住地人民代表大会、基层群众自治组织和企业职工（代表）大会选举等，参与居住地经济社会事务的管理，参加居住地劳动模范、先进工作者等的评选", .choice⟩
theorem rule_176346ce7c47_9 (e : Evidence) :
    review check_176346ce7c47_9 e = outcome check_176346ce7c47_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_176346ce7c47_9.context = .yes ∧ e.party check_176346ce7c47_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_176346ce7c47_9.action = .yes ∧ qualification check_176346ce7c47_9 e = .yes :=
  review_iff check_176346ce7c47_9 e
example : tests check_176346ce7c47_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第十六条（节选）　对已经灭失或者状态已经发生改变的涉案财物，县级以上人民政府价格主管部门可以根据提出机关认定或者当事人、利害关系人共同认可的证据材料，比照价格认定基准日同类实物状态的价格水平或者根据正常使用予以合理折旧进行价格认定。
适用语境与选择办理
-/
def check_b5ad06b48b6d_16 : Rule :=
  ⟨"对已经灭失或者状态已经发生改变的涉案财物", "县级以上人民政府价格主管部门", "", "根据提出机关认定或者当事人、利害关系人共同认可的证据材料，比照价格认定基准日同类实物状态的价格水平或者根据正常使用予以合理折旧进行价格认定", .choice⟩
theorem rule_b5ad06b48b6d_16 (e : Evidence) :
    review check_b5ad06b48b6d_16 e = outcome check_b5ad06b48b6d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5ad06b48b6d_16.context = .yes ∧ e.party check_b5ad06b48b6d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5ad06b48b6d_16.action = .yes ∧ qualification check_b5ad06b48b6d_16 e = .yes :=
  review_iff check_b5ad06b48b6d_16 e
example : tests check_b5ad06b48b6d_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十六条（节选）　工业园区等区域应当同步配套建设污水集中处理设施，实行清污分流、雨污分流，实现废水分类收集、分质处理。
适用语境与履行义务
-/
def check_c29499afb362_16 : Rule :=
  ⟨"工业园区等区域", "工业园区等区域", "", "同步配套建设污水集中处理设施，实行清污分流、雨污分流，实现废水分类收集、分质处理", .duty⟩
theorem rule_c29499afb362_16 (e : Evidence) :
    review check_c29499afb362_16 e = outcome check_c29499afb362_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29499afb362_16.context = .yes ∧ e.party check_c29499afb362_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29499afb362_16.action = .yes ∧ qualification check_c29499afb362_16 e = .yes :=
  review_iff check_c29499afb362_16 e
example : tests check_c29499afb362_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十八条（节选）　清江流域各类船舶应当按照国家有关规定配置和使用污水、废油、垃圾等污染物、废弃物收集或者处理设备和器材，并持有合法有效的防止水域环境污染的证书与文书。
适用语境与履行义务
-/
def check_c29499afb362_28 : Rule :=
  ⟨"清江流域各类船舶", "清江流域各类船舶", "", "按照国家有关规定配置和使用污水、废油、垃圾等污染物、废弃物收集或者处理设备和器材，并持有合法有效的防止水域环境污染的证书与文书", .duty⟩
theorem rule_c29499afb362_28 (e : Evidence) :
    review check_c29499afb362_28 e = outcome check_c29499afb362_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29499afb362_28.context = .yes ∧ e.party check_c29499afb362_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29499afb362_28.action = .yes ∧ qualification check_c29499afb362_28 e = .yes :=
  review_iff check_c29499afb362_28 e
example : tests check_c29499afb362_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十三条（节选）　申请审定的品种应当符合特异性、一致性、稳定性要求。
适用语境与履行义务
-/
def check_359a14a5b043_23 : Rule :=
  ⟨"申请审定的品种", "申请审定的品种", "", "符合特异性、一致性、稳定性要求", .duty⟩
theorem rule_359a14a5b043_23 (e : Evidence) :
    review check_359a14a5b043_23 e = outcome check_359a14a5b043_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_359a14a5b043_23.context = .yes ∧ e.party check_359a14a5b043_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_359a14a5b043_23.action = .yes ∧ qualification check_359a14a5b043_23 e = .yes :=
  review_iff check_359a14a5b043_23 e
example : tests check_359a14a5b043_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第八条（节选）　县级以上红十字会应当加强对红十字会基层组织工作的指导，提升基层组织服务群众能力。
适用语境与履行义务
-/
def check_0bf31ff8f023_8 : Rule :=
  ⟨"县级以上红十字会", "县级以上红十字会", "", "加强对红十字会基层组织工作的指导，提升基层组织服务群众能力", .duty⟩
theorem rule_0bf31ff8f023_8 (e : Evidence) :
    review check_0bf31ff8f023_8 e = outcome check_0bf31ff8f023_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bf31ff8f023_8.context = .yes ∧ e.party check_0bf31ff8f023_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bf31ff8f023_8.action = .yes ∧ qualification check_0bf31ff8f023_8 e = .yes :=
  review_iff check_0bf31ff8f023_8 e
example : tests check_0bf31ff8f023_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十条（节选）　省人民政府住房和城乡建设主管部门应当制定、公开并及时更新绿色建筑技术推广目录。
适用语境与履行义务
-/
def check_eae75f59858a_30 : Rule :=
  ⟨"省人民政府住房和城乡建设主管部门", "省人民政府住房和城乡建设主管部门", "", "制定、公开并及时更新绿色建筑技术推广目录", .duty⟩
theorem rule_eae75f59858a_30 (e : Evidence) :
    review check_eae75f59858a_30 e = outcome check_eae75f59858a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_eae75f59858a_30.context = .yes ∧ e.party check_eae75f59858a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eae75f59858a_30.action = .yes ∧ qualification check_eae75f59858a_30 e = .yes :=
  review_iff check_eae75f59858a_30 e
example : tests check_eae75f59858a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第七条（节选）　全社会都应当崇尚、学习、捍卫英雄烈士。
适用语境与履行义务
-/
def check_ebb28f10c8a3_7 : Rule :=
  ⟨"全社会都", "全社会都", "", "崇尚、学习、捍卫英雄烈士", .duty⟩
theorem rule_ebb28f10c8a3_7 (e : Evidence) :
    review check_ebb28f10c8a3_7 e = outcome check_ebb28f10c8a3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb28f10c8a3_7.context = .yes ∧ e.party check_ebb28f10c8a3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb28f10c8a3_7.action = .yes ∧ qualification check_ebb28f10c8a3_7 e = .yes :=
  review_iff check_ebb28f10c8a3_7 e
example : tests check_ebb28f10c8a3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第五条（节选）　集体合同中约定的劳动报酬和劳动条件等标准不得低于当地人民政府规定的最低标准。
适用语境与禁止行为
-/
def check_a22c73038ed0_5 : Rule :=
  ⟨"集体合同中约定的劳动报酬和劳动条件等标准", "集体合同中约定的劳动报酬和劳动条件等标准", "", "低于当地人民政府规定的最低标准", .ban⟩
theorem rule_a22c73038ed0_5 (e : Evidence) :
    review check_a22c73038ed0_5 e = outcome check_a22c73038ed0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22c73038ed0_5.context = .yes ∧ e.party check_a22c73038ed0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22c73038ed0_5.action = .yes ∧ qualification check_a22c73038ed0_5 e = .yes :=
  review_iff check_a22c73038ed0_5 e
example : tests check_a22c73038ed0_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十九条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_cfc90dae5a2f_49 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_cfc90dae5a2f_49 (e : Evidence) :
    review check_cfc90dae5a2f_49 e = outcome check_cfc90dae5a2f_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_49.context = .yes ∧ e.party check_cfc90dae5a2f_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_49.action = .yes ∧ qualification check_cfc90dae5a2f_49 e = .yes :=
  review_iff check_cfc90dae5a2f_49 e
example : tests check_cfc90dae5a2f_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第七十一条（节选）　新闻媒体应当公正、客观报道食品安全信息，正确发挥公众舆论引导和舆论监督作用，弘扬诚实守信的食品安全生产经营行为，依法对食品安全中的违法行为进行曝光，营造良好的食品安全社会舆论环境。
适用语境与履行义务
-/
def check_73230c315ebb_71 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "公正、客观报道食品安全信息，正确发挥公众舆论引导和舆论监督作用，弘扬诚实守信的食品安全生产经营行为，依法对食品安全中的违法行为进行曝光，营造良好的食品安全社会舆论环境", .duty⟩
theorem rule_73230c315ebb_71 (e : Evidence) :
    review check_73230c315ebb_71 e = outcome check_73230c315ebb_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_73230c315ebb_71.context = .yes ∧ e.party check_73230c315ebb_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73230c315ebb_71.action = .yes ∧ qualification check_73230c315ebb_71 e = .yes :=
  review_iff check_73230c315ebb_71 e
example : tests check_73230c315ebb_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
