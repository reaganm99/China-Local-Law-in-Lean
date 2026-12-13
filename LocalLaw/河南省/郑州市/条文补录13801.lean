import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第九条（节选）　停车场专项规划应当综合考虑人口规模和密度、土地开发状况、机动车保有量、道路交通承载能力、停车供需矛盾和公共交通服务水平等因素，科学确定公共停车场、专用停车场和城市道路路内停车泊位的区域布局、设置规模、中长期建设计划、建设时序等内容。
适用语境与履行义务
-/
def check_35b11c7e1a24_9 : Rule :=
  ⟨"停车场专项规划", "停车场专项规划", "", "综合考虑人口规模和密度、土地开发状况、机动车保有量、道路交通承载能力、停车供需矛盾和公共交通服务水平等因素，科学确定公共停车场、专用停车场和城市道路路内停车泊位的区域布局、设置规模、中长期建设计划、建设时序等内容", .duty⟩
theorem rule_35b11c7e1a24_9 (e : Evidence) :
    review check_35b11c7e1a24_9 e = outcome check_35b11c7e1a24_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b11c7e1a24_9.context = .yes ∧ e.party check_35b11c7e1a24_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b11c7e1a24_9.action = .yes ∧ qualification check_35b11c7e1a24_9 e = .yes :=
  review_iff check_35b11c7e1a24_9 e
example : tests check_35b11c7e1a24_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十条（节选）　公共停车场年度建设计划应当包括建设主体、责任单位、建设时序、投资规模、资金来源和停车泊位数量等内容。
适用语境与履行义务
-/
def check_35b11c7e1a24_10 : Rule :=
  ⟨"公共停车场年度建设计划", "公共停车场年度建设计划", "", "包括建设主体、责任单位、建设时序、投资规模、资金来源和停车泊位数量等内容", .duty⟩
theorem rule_35b11c7e1a24_10 (e : Evidence) :
    review check_35b11c7e1a24_10 e = outcome check_35b11c7e1a24_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b11c7e1a24_10.context = .yes ∧ e.party check_35b11c7e1a24_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b11c7e1a24_10.action = .yes ∧ qualification check_35b11c7e1a24_10 e = .yes :=
  review_iff check_35b11c7e1a24_10 e
example : tests check_35b11c7e1a24_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第四条（节选）　城市更新应当坚持以人民为中心，坚持统筹发展与安全，遵循规划引领、民生优先、保护生态、传承文化的原则，实行政府引导、市场运作、公众参与，注重“留改拆”并举，以保留利用提升为主，防止大拆大建。
适用语境与履行义务
-/
def check_acfc08276f16_4 : Rule :=
  ⟨"城市更新", "城市更新", "", "坚持以人民为中心，坚持统筹发展与安全，遵循规划引领、民生优先、保护生态、传承文化的原则，实行政府引导、市场运作、公众参与，注重“留改拆”并举，以保留利用提升为主，防止大拆大建", .duty⟩
theorem rule_acfc08276f16_4 (e : Evidence) :
    review check_acfc08276f16_4 e = outcome check_acfc08276f16_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_acfc08276f16_4.context = .yes ∧ e.party check_acfc08276f16_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acfc08276f16_4.action = .yes ∧ qualification check_acfc08276f16_4 e = .yes :=
  review_iff check_acfc08276f16_4 e
example : tests check_acfc08276f16_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十条（节选）　专门用于接送幼儿园儿童及中小学生的客车驾驶人应当具有三年以上与准驾车型相符的安全驾驶经历。
适用语境与履行义务
-/
def check_aa2dbb1b1725_10 : Rule :=
  ⟨"专门用于接送幼儿园儿童及中小学生的客车驾驶人", "专门用于接送幼儿园儿童及中小学生的客车驾驶人", "", "具有三年以上与准驾车型相符的安全驾驶经历", .duty⟩
theorem rule_aa2dbb1b1725_10 (e : Evidence) :
    review check_aa2dbb1b1725_10 e = outcome check_aa2dbb1b1725_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2dbb1b1725_10.context = .yes ∧ e.party check_aa2dbb1b1725_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2dbb1b1725_10.action = .yes ∧ qualification check_aa2dbb1b1725_10 e = .yes :=
  review_iff check_aa2dbb1b1725_10 e
example : tests check_aa2dbb1b1725_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十九条（节选）　机动车船、非道路移动机械及其发动机向大气排放污染物不得超过国家和省规定的污染物排放标准。
适用语境与禁止行为
-/
def check_9879d3c21ec6_29 : Rule :=
  ⟨"机动车船、非道路移动机械及其发动机向大气排放污染物", "机动车船、非道路移动机械及其发动机向大气排放污染物", "", "超过国家和省规定的污染物排放标准", .ban⟩
theorem rule_9879d3c21ec6_29 (e : Evidence) :
    review check_9879d3c21ec6_29 e = outcome check_9879d3c21ec6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9879d3c21ec6_29.context = .yes ∧ e.party check_9879d3c21ec6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9879d3c21ec6_29.action = .yes ∧ qualification check_9879d3c21ec6_29 e = .yes :=
  review_iff check_9879d3c21ec6_29 e
example : tests check_9879d3c21ec6_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十二条（节选）　国有、集体企业和事业单位违反职工代表大会制度和其他民主管理制度，工会有权提出意见，保障职工依法行使民主管理的权利。
适用语境与行使权利
-/
def check_f4fa7755f77a_12 : Rule :=
  ⟨"国有、集体企业和事业单位违反职工代表大会制度和其他民主管理制度", "工会", "", "提出意见，保障职工依法行使民主管理的权利", .right⟩
theorem rule_f4fa7755f77a_12 (e : Evidence) :
    review check_f4fa7755f77a_12 e = outcome check_f4fa7755f77a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4fa7755f77a_12.context = .yes ∧ e.party check_f4fa7755f77a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4fa7755f77a_12.action = .yes ∧ qualification check_f4fa7755f77a_12 e = .yes :=
  review_iff check_f4fa7755f77a_12 e
example : tests check_f4fa7755f77a_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第四条（节选）　郑州市人民政府负责对嵩山历史建筑群保护管理工作的领导，郑州市文物行政部门应当加强对嵩山历史建筑群保护管理工作的监督、指导。
适用语境与履行义务
-/
def check_77057484193a_4 : Rule :=
  ⟨"郑州市人民政府负责对嵩山历史建筑群保护管理工作的领导", "郑州市文物行政部门", "", "加强对嵩山历史建筑群保护管理工作的监督、指导", .duty⟩
theorem rule_77057484193a_4 (e : Evidence) :
    review check_77057484193a_4 e = outcome check_77057484193a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_77057484193a_4.context = .yes ∧ e.party check_77057484193a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77057484193a_4.action = .yes ∧ qualification check_77057484193a_4 e = .yes :=
  review_iff check_77057484193a_4 e
example : tests check_77057484193a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十五条（节选）　经批准掘动城市道路，应当按规定向市政工程管理机构缴纳掘动修复费，并在限定期限内掘动。
适用语境与履行义务
-/
def check_dacd27a390c5_15 : Rule :=
  ⟨"经批准掘动城市道路", "经批准掘动城市道路", "", "按规定向市政工程管理机构缴纳掘动修复费，并在限定期限内掘动", .duty⟩
theorem rule_dacd27a390c5_15 (e : Evidence) :
    review check_dacd27a390c5_15 e = outcome check_dacd27a390c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_15.context = .yes ∧ e.party check_dacd27a390c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_15.action = .yes ∧ qualification check_dacd27a390c5_15 e = .yes :=
  review_iff check_dacd27a390c5_15 e
example : tests check_dacd27a390c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十二条（节选）　市、区市政工程管理机构应当在桥涵设置限载、限高、限速标志。
适用语境与履行义务
-/
def check_dacd27a390c5_22 : Rule :=
  ⟨"市、区市政工程管理机构", "市、区市政工程管理机构", "", "在桥涵设置限载、限高、限速标志", .duty⟩
theorem rule_dacd27a390c5_22 (e : Evidence) :
    review check_dacd27a390c5_22 e = outcome check_dacd27a390c5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_22.context = .yes ∧ e.party check_dacd27a390c5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_22.action = .yes ∧ qualification check_dacd27a390c5_22 e = .yes :=
  review_iff check_dacd27a390c5_22 e
example : tests check_dacd27a390c5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十七条（节选）　建筑工地、高空作业场所等应当停止作业。
适用语境与履行义务
-/
def check_9eb365395497_27 : Rule :=
  ⟨"建筑工地、高空作业场所等", "建筑工地、高空作业场所等", "", "停止作业", .duty⟩
theorem rule_9eb365395497_27 (e : Evidence) :
    review check_9eb365395497_27 e = outcome check_9eb365395497_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb365395497_27.context = .yes ∧ e.party check_9eb365395497_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb365395497_27.action = .yes ∧ qualification check_9eb365395497_27 e = .yes :=
  review_iff check_9eb365395497_27 e
example : tests check_9eb365395497_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十三条（节选）　遗体火化后，殡仪馆应当向丧事承办人出具火化证明。
适用语境与履行义务
-/
def check_4793a41b5594_13 : Rule :=
  ⟨"遗体火化后", "殡仪馆", "", "向丧事承办人出具火化证明", .duty⟩
theorem rule_4793a41b5594_13 (e : Evidence) :
    review check_4793a41b5594_13 e = outcome check_4793a41b5594_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4793a41b5594_13.context = .yes ∧ e.party check_4793a41b5594_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4793a41b5594_13.action = .yes ∧ qualification check_4793a41b5594_13 e = .yes :=
  review_iff check_4793a41b5594_13 e
example : tests check_4793a41b5594_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
