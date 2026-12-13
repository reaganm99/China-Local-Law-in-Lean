import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十四条（节选）　南北山绿化规划区域内的林木，按下列规定确定权属：（一）依法承包土地上营造的林木归该土地承包经营权人所有；（二）承包或者租赁林地、荒地、荒山上营造的林木，归承包方或者承租方所有，合同另有约定的，从其约定；（三）农户在已经划定的自留地和房前屋后栽植的林木，归该农户所有；（四）单位或者个人在其依法使用的土地上营造的林木，归该单位或者个人所有；（五）义务营造的林木，归土地使用权人所有；（六）单位与单位、单位与个人、个人与个人合作营造的林木，有协议约定的，从其约定；无协议的，归合作方共有。
连续编号分项核对·列举事项的分项归属
-/
def check_313ea1f1c963_14 : Rule :=
  ⟨"南北山绿化规划区域内的林木，按下列规定确定权属：", .candidate, ["依法承包土地上营造的林木归该土地承包经营权人所有", "承包或者租赁林地、荒地、荒山上营造的林木，归承包方或者承租方所有，合同另有约定的，从其约定", "农户在已经划定的自留地和房前屋后栽植的林木，归该农户所有", "单位或者个人在其依法使用的土地上营造的林木，归该单位或者个人所有", "义务营造的林木，归土地使用权人所有", "单位与单位、单位与个人、个人与个人合作营造的林木，有协议约定的，从其约定；无协议的，归合作方共有"]⟩
theorem rule_313ea1f1c963_14 (e : Evidence) :
    confirmed check_313ea1f1c963_14 e = true ↔ e.sameCase = true ∧ e.common check_313ea1f1c963_14.head = .yes ∧
      (∃ s ∈ check_313ea1f1c963_14.items, matched check_313ea1f1c963_14 e s = true) ∧
      (requiresAll check_313ea1f1c963_14.mode = true → ∀ s ∈ check_313ea1f1c963_14.items, accounted check_313ea1f1c963_14 e s = true) :=
  confirmed_iff check_313ea1f1c963_14 e
set_option maxRecDepth 4096 in
example : tests check_313ea1f1c963_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十条（节选）　爱护公共设施，遵守下列规定：（一）不得侵占、挪用或者故意损毁道路交通、文化体育、环境卫生、园林景观等公共设施；（二）不得故意损毁电梯、消防等特种设备；（三）不得擅自在建筑物、构筑物的外墙及市政公用设施、管线及其他设施和树木上张贴、挂钉、涂写、刻画；（四）不得擅自在公共场所、建筑物、构筑物的外墙及市政公用设施设立广告牌、广告灯箱等；（五）不得在城市园林绿地内攀折树枝、采摘花果、践踏草坪、聚餐、烧烤，损坏花坛绿篱；（六）其他爱护公共设施的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_c36ce0762149_10 : Rule :=
  ⟨"爱护公共设施，遵守下列规定：", .candidate, ["不得侵占、挪用或者故意损毁道路交通、文化体育、环境卫生、园林景观等公共设施", "不得故意损毁电梯、消防等特种设备", "不得擅自在建筑物、构筑物的外墙及市政公用设施、管线及其他设施和树木上张贴、挂钉、涂写、刻画", "不得擅自在公共场所、建筑物、构筑物的外墙及市政公用设施设立广告牌、广告灯箱等", "不得在城市园林绿地内攀折树枝、采摘花果、践踏草坪、聚餐、烧烤，损坏花坛绿篱", "其他爱护公共设施的文明行为规范"]⟩
theorem rule_c36ce0762149_10 (e : Evidence) :
    confirmed check_c36ce0762149_10 e = true ↔ e.sameCase = true ∧ e.common check_c36ce0762149_10.head = .yes ∧
      (∃ s ∈ check_c36ce0762149_10.items, matched check_c36ce0762149_10 e s = true) ∧
      (requiresAll check_c36ce0762149_10.mode = true → ∀ s ∈ check_c36ce0762149_10.items, accounted check_c36ce0762149_10 e s = true) :=
  confirmed_iff check_c36ce0762149_10 e
set_option maxRecDepth 4096 in
example : tests check_c36ce0762149_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十三条（节选）　文明旅游，遵守下列规定：（一）尊重英雄人物和历史文化名人，在瞻仰、参观英雄烈士纪念设施、历史文化名人故居时，应当遵守礼仪规范和参观秩序；（二）保护文物古迹、风景名胜、旅游设施等旅游资源，尊重当地风俗习惯，服从景区、景点工作人员引导和管理。
连续编号分项核对·列举事项的分项归属
-/
def check_c36ce0762149_13 : Rule :=
  ⟨"文明旅游，遵守下列规定：", .candidate, ["尊重英雄人物和历史文化名人，在瞻仰、参观英雄烈士纪念设施、历史文化名人故居时，应当遵守礼仪规范和参观秩序", "保护文物古迹、风景名胜、旅游设施等旅游资源，尊重当地风俗习惯，服从景区、景点工作人员引导和管理"]⟩
theorem rule_c36ce0762149_13 (e : Evidence) :
    confirmed check_c36ce0762149_13 e = true ↔ e.sameCase = true ∧ e.common check_c36ce0762149_13.head = .yes ∧
      (∃ s ∈ check_c36ce0762149_13.items, matched check_c36ce0762149_13 e s = true) ∧
      (requiresAll check_c36ce0762149_13.mode = true → ∀ s ∈ check_c36ce0762149_13.items, accounted check_c36ce0762149_13 e s = true) :=
  confirmed_iff check_c36ce0762149_13 e
set_option maxRecDepth 4096 in
example : tests check_c36ce0762149_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十五条（节选）　建设文明医院，遵守下列规定：（一）医疗卫生机构应当加强医务人员职业道德建设，制定落实文明行医规范，引导广大医务人员尊重、关爱患者，提供优质服务；（二）公民应当文明就医，尊重医务人员，配合开展诊疗活动，通过合法途径处理医疗纠纷，不得扰乱正常的医疗秩序。
连续编号分项核对·列举事项的分项归属
-/
def check_c36ce0762149_15 : Rule :=
  ⟨"建设文明医院，遵守下列规定：", .candidate, ["医疗卫生机构应当加强医务人员职业道德建设，制定落实文明行医规范，引导广大医务人员尊重、关爱患者，提供优质服务", "公民应当文明就医，尊重医务人员，配合开展诊疗活动，通过合法途径处理医疗纠纷，不得扰乱正常的医疗秩序"]⟩
theorem rule_c36ce0762149_15 (e : Evidence) :
    confirmed check_c36ce0762149_15 e = true ↔ e.sameCase = true ∧ e.common check_c36ce0762149_15.head = .yes ∧
      (∃ s ∈ check_c36ce0762149_15.items, matched check_c36ce0762149_15 e s = true) ∧
      (requiresAll check_c36ce0762149_15.mode = true → ∀ s ∈ check_c36ce0762149_15.items, accounted check_c36ce0762149_15 e s = true) :=
  confirmed_iff check_c36ce0762149_15 e
set_option maxRecDepth 4096 in
example : tests check_c36ce0762149_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第九条（节选）　物业管理区域应当按照下列规定划分：（一）物业配套设施设备共用的，应当划分为一个物业管理区域；但规模过大、划分为一个物业管理区域不便于管理的，或者已分割成多个封闭小区，且其配套设施设备能够分割、独立使用的，可以分别划分为独立的物业管理区域；（二）分期建设项目或者两个以上单位开发建设的项目，其配套设施设备共用的，可以划分为一个物业管理区域；（三）已建成、共用设施设备比较齐全且相对集中的项目，可以划分为一个物业管理区域。
连续编号分项核对·列举事项的分项归属
-/
def check_0e50ab69a8e7_9 : Rule :=
  ⟨"物业管理区域应当按照下列规定划分：", .candidate, ["物业配套设施设备共用的，应当划分为一个物业管理区域；但规模过大、划分为一个物业管理区域不便于管理的，或者已分割成多个封闭小区，且其配套设施设备能够分割、独立使用的，可以分别划分为独立的物业管理区域", "分期建设项目或者两个以上单位开发建设的项目，其配套设施设备共用的，可以划分为一个物业管理区域", "已建成、共用设施设备比较齐全且相对集中的项目，可以划分为一个物业管理区域"]⟩
theorem rule_0e50ab69a8e7_9 (e : Evidence) :
    confirmed check_0e50ab69a8e7_9 e = true ↔ e.sameCase = true ∧ e.common check_0e50ab69a8e7_9.head = .yes ∧
      (∃ s ∈ check_0e50ab69a8e7_9.items, matched check_0e50ab69a8e7_9 e s = true) ∧
      (requiresAll check_0e50ab69a8e7_9.mode = true → ∀ s ∈ check_0e50ab69a8e7_9.items, accounted check_0e50ab69a8e7_9 e s = true) :=
  confirmed_iff check_0e50ab69a8e7_9 e
set_option maxRecDepth 4096 in
example : tests check_0e50ab69a8e7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十一条（节选）　市人民政府可以根据大气污染防治需要，采取以下措施：（一）逐步优化新能源汽车使用环境；（二）逐步淘汰高排放机动车；（三）根据重污染天气预警等级限制大气污染物排放行业、企业生产，并制定重污染天气应急减排清单；（四）提高环境敏感区内污染排放执行标准；（五）确定禁止高排放机动车行驶的区域、时段，划定并公布禁止使用高排放非道路移动机械的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_666ea80f18bf_31 : Rule :=
  ⟨"市人民政府可以根据大气污染防治需要，采取以下措施：", .candidate, ["逐步优化新能源汽车使用环境", "逐步淘汰高排放机动车", "根据重污染天气预警等级限制大气污染物排放行业、企业生产，并制定重污染天气应急减排清单", "提高环境敏感区内污染排放执行标准", "确定禁止高排放机动车行驶的区域、时段，划定并公布禁止使用高排放非道路移动机械的区域"]⟩
theorem rule_666ea80f18bf_31 (e : Evidence) :
    confirmed check_666ea80f18bf_31 e = true ↔ e.sameCase = true ∧ e.common check_666ea80f18bf_31.head = .yes ∧
      (∃ s ∈ check_666ea80f18bf_31.items, matched check_666ea80f18bf_31 e s = true) ∧
      (requiresAll check_666ea80f18bf_31.mode = true → ∀ s ∈ check_666ea80f18bf_31.items, accounted check_666ea80f18bf_31 e s = true) :=
  confirmed_iff check_666ea80f18bf_31 e
set_option maxRecDepth 4096 in
example : tests check_666ea80f18bf_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十一条（节选）　生活垃圾分类投放管理责任人应当遵守下列规定并履行相应职责：（一）建立生活垃圾分类日常管理制度，并公示生活垃圾分类投放时间、地点、方式等；（二）对分类投放工作进行指导、宣传；（三）监督责任区生活垃圾分类投放。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_31c67b253720_31 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当遵守下列规定并履行相应职责：", .role, ["建立生活垃圾分类日常管理制度，并公示生活垃圾分类投放时间、地点、方式等", "对分类投放工作进行指导、宣传", "监督责任区生活垃圾分类投放"]⟩
theorem rule_31c67b253720_31 (e : Evidence) :
    confirmed check_31c67b253720_31 e = true ↔ e.sameCase = true ∧ e.common check_31c67b253720_31.head = .yes ∧
      (∃ s ∈ check_31c67b253720_31.items, matched check_31c67b253720_31 e s = true) ∧
      (requiresAll check_31c67b253720_31.mode = true → ∀ s ∈ check_31c67b253720_31.items, accounted check_31c67b253720_31 e s = true) :=
  confirmed_iff check_31c67b253720_31 e
set_option maxRecDepth 4096 in
example : tests check_31c67b253720_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十九条（节选）　电梯使用单位按照下列方式确定：（一）新安装电梯未移交业主的，项目建设单位为电梯使用单位；（二）委托物业服务企业或者其他单位管理的，受委托物业服务企业或者其他单位为电梯使用单位；（三）未委托物业服务企业或者其他单位管理的，电梯所有权人为电梯使用单位；（四）出租、出借或者以其他方式转移含有电梯的场所使用权的，应当约定电梯使用单位；没有约定的，电梯所有权人为电梯使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_fa6a11f072a8_19 : Rule :=
  ⟨"电梯使用单位按照下列方式确定：", .candidate, ["新安装电梯未移交业主的，项目建设单位为电梯使用单位", "委托物业服务企业或者其他单位管理的，受委托物业服务企业或者其他单位为电梯使用单位", "未委托物业服务企业或者其他单位管理的，电梯所有权人为电梯使用单位", "出租、出借或者以其他方式转移含有电梯的场所使用权的，应当约定电梯使用单位；没有约定的，电梯所有权人为电梯使用单位"]⟩
theorem rule_fa6a11f072a8_19 (e : Evidence) :
    confirmed check_fa6a11f072a8_19 e = true ↔ e.sameCase = true ∧ e.common check_fa6a11f072a8_19.head = .yes ∧
      (∃ s ∈ check_fa6a11f072a8_19.items, matched check_fa6a11f072a8_19 e s = true) ∧
      (requiresAll check_fa6a11f072a8_19.mode = true → ∀ s ∈ check_fa6a11f072a8_19.items, accounted check_fa6a11f072a8_19 e s = true) :=
  confirmed_iff check_fa6a11f072a8_19 e
set_option maxRecDepth 4096 in
example : tests check_fa6a11f072a8_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十六条（节选）　负责特种设备安全监督管理的部门对电梯实行分级分类管理，并对下列电梯实施重点监督检查：（一）学校、幼儿园、医院、车站、商场、宾馆等公众聚集场所的；（二）故障频率较高或者投诉较多的；（三）经过安全评估认定为需要重大修理、改造或者更换的；（四）其他需要实施重点监督检查的。
连续编号分项核对·列举事项的分项归属
-/
def check_fa6a11f072a8_36 : Rule :=
  ⟨"负责特种设备安全监督管理的部门对电梯实行分级分类管理，并对下列电梯实施重点监督检查：", .candidate, ["学校、幼儿园、医院、车站、商场、宾馆等公众聚集场所的", "故障频率较高或者投诉较多的", "经过安全评估认定为需要重大修理、改造或者更换的", "其他需要实施重点监督检查的"]⟩
theorem rule_fa6a11f072a8_36 (e : Evidence) :
    confirmed check_fa6a11f072a8_36 e = true ↔ e.sameCase = true ∧ e.common check_fa6a11f072a8_36.head = .yes ∧
      (∃ s ∈ check_fa6a11f072a8_36.items, matched check_fa6a11f072a8_36 e s = true) ∧
      (requiresAll check_fa6a11f072a8_36.mode = true → ∀ s ∈ check_fa6a11f072a8_36.items, accounted check_fa6a11f072a8_36 e s = true) :=
  confirmed_iff check_fa6a11f072a8_36 e
set_option maxRecDepth 4096 in
example : tests check_fa6a11f072a8_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
