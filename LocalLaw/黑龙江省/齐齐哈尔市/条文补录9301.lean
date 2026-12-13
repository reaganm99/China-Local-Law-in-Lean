import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十一条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）常务委员会法制工作机构关于备案审查工作情况的报告；（八）关于市人民代表大会代表建议、批评和意见办理情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_1d64eb3027bf_21 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会法制工作机构关于备案审查工作情况的报告", "关于市人民代表大会代表建议、批评和意见办理情况的报告", "其他报告"]⟩
theorem rule_1d64eb3027bf_21 (i : Nat) (e : Evidence) :
    review check_1d64eb3027bf_21 i e = positive check_1d64eb3027bf_21.mode ↔
    e.scope check_1d64eb3027bf_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d64eb3027bf_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d64eb3027bf_21 i e
example : tests check_1d64eb3027bf_21 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第十条（节选）　物业承接现场查验二十日前，建设单位应当向物业服务人移交下列相关资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）共用设施设备清单及其安装、使用和维护保养等技术资料；（三）供水、供气、供热、供电、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_03e880ae9453_10 : Rule :=
  ⟨"物业承接现场查验二十日前，建设单位应当向物业服务人移交下列相关资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "共用设施设备清单及其安装、使用和维护保养等技术资料", "供水、供气、供热、供电、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "承接查验所必需的其他资料"]⟩
theorem rule_03e880ae9453_10 (i : Nat) (e : Evidence) :
    review check_03e880ae9453_10 i e = positive check_03e880ae9453_10.mode ↔
    e.scope check_03e880ae9453_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03e880ae9453_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_03e880ae9453_10 i e
example : tests check_03e880ae9453_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十五条（节选）　在历史街区保护范围内进行下列活动，应当制订保护方案，经所在地住建部门会同文广旅游行政主管部门批准，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系、道路等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型展览、大型演艺或者大型游乐活动等；（三）其他影响历史街区历史风貌、传统格局的活动。
按项核对办理要求
-/
def check_7677cf8e5ebb_25 : Rule :=
  ⟨"在历史街区保护范围内进行下列活动，应当制订保护方案，经所在地住建部门会同文广旅游行政主管部门批准，并依照有关法律、法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系、道路等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型展览、大型演艺或者大型游乐活动等", "其他影响历史街区历史风貌、传统格局的活动"]⟩
theorem rule_7677cf8e5ebb_25 (i : Nat) (e : Evidence) :
    review check_7677cf8e5ebb_25 i e = positive check_7677cf8e5ebb_25.mode ↔
    e.scope check_7677cf8e5ebb_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7677cf8e5ebb_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7677cf8e5ebb_25 i e
example : tests check_7677cf8e5ebb_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十九条（节选）　本市历史建筑的保护按照下列规定实施：（一）一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰；（二）二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局。
按项核对办理规定
-/
def check_7677cf8e5ebb_29 : Rule :=
  ⟨"本市历史建筑的保护按照下列规定实施：", .standard, ["一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰", "二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局"]⟩
theorem rule_7677cf8e5ebb_29 (i : Nat) (e : Evidence) :
    review check_7677cf8e5ebb_29 i e = positive check_7677cf8e5ebb_29.mode ↔
    e.scope check_7677cf8e5ebb_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7677cf8e5ebb_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7677cf8e5ebb_29 i e
example : tests check_7677cf8e5ebb_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第十五条（节选）　任何单位和个人不得从事损害城市绿化以及绿化设施的下列行为：（一）践踏草坪，在绿地内堆放杂物，放养家畜家禽；（二）攀树折枝，掐花摘果，钉栓刻划，就树搭棚，架设电线；（三）距树木一米以内堆放物料，二米以内挖沙取土、挖窖；（四）在绿地内种植作物、停放车辆；（五）剥树皮、挖树根等影响树木生长的行为；（六）损坏树木支架、边石、围栏、花坛、园椅、园灯等绿化设施；（七）损害城市绿化以及绿化设施的其他行为。
按项核对明列禁止
-/
def check_cfa8b89b2fd6_15 : Rule :=
  ⟨"任何单位和个人不得从事损害城市绿化以及绿化设施的下列行为：", .ban, ["践踏草坪，在绿地内堆放杂物，放养家畜家禽", "攀树折枝，掐花摘果，钉栓刻划，就树搭棚，架设电线", "距树木一米以内堆放物料，二米以内挖沙取土、挖窖", "在绿地内种植作物、停放车辆", "剥树皮、挖树根等影响树木生长的行为", "损坏树木支架、边石、围栏、花坛、园椅、园灯等绿化设施", "损害城市绿化以及绿化设施的其他行为"]⟩
theorem rule_cfa8b89b2fd6_15 (i : Nat) (e : Evidence) :
    review check_cfa8b89b2fd6_15 i e = positive check_cfa8b89b2fd6_15.mode ↔
    e.scope check_cfa8b89b2fd6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cfa8b89b2fd6_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cfa8b89b2fd6_15 i e
example : tests check_cfa8b89b2fd6_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十二条（节选）　景观照明设施的设置、维护责任，按照下列规定划分：（一）新建、改建、扩建建筑物、构筑物的景观照明设施设置，由建设单位负责，所需费用纳入建设工程成本。（二）既有建筑物、构筑物的景观照明设施设置、维护，由产权单位负责。（三）道路、桥梁、河道、公园、广场等公共设施、场所的景观照明设施设置、维护，由管理单位负责。
按项核对办理规定
-/
def check_6677b34f8a8a_12 : Rule :=
  ⟨"景观照明设施的设置、维护责任，按照下列规定划分：", .standard, ["新建、改建、扩建建筑物、构筑物的景观照明设施设置，由建设单位负责，所需费用纳入建设工程成本", "既有建筑物、构筑物的景观照明设施设置、维护，由产权单位负责", "道路、桥梁、河道、公园、广场等公共设施、场所的景观照明设施设置、维护，由管理单位负责"]⟩
theorem rule_6677b34f8a8a_12 (i : Nat) (e : Evidence) :
    review check_6677b34f8a8a_12 i e = positive check_6677b34f8a8a_12.mode ↔
    e.scope check_6677b34f8a8a_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6677b34f8a8a_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6677b34f8a8a_12 i e
example : tests check_6677b34f8a8a_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十五条（节选）　新建、改建、扩建的工程项目需要取水的，按照下列规定领取取水许可证：（一）建设项目批准后，建设单位应当持设计任务书等有关批准文件，向水行政主管部门提出取水许可申请，经水行政主管部门审批，建设单位方可进行取水工程施工；（二）取水工程竣工后，由建设单位报请原批准的水行政主管部门对工程进行验收并且核定取水量，发放取水许可证。
按项核对办理规定
-/
def check_a63113e4cea6_15 : Rule :=
  ⟨"新建、改建、扩建的工程项目需要取水的，按照下列规定领取取水许可证：", .standard, ["建设项目批准后，建设单位应当持设计任务书等有关批准文件，向水行政主管部门提出取水许可申请，经水行政主管部门审批，建设单位方可进行取水工程施工", "取水工程竣工后，由建设单位报请原批准的水行政主管部门对工程进行验收并且核定取水量，发放取水许可证"]⟩
theorem rule_a63113e4cea6_15 (i : Nat) (e : Evidence) :
    review check_a63113e4cea6_15 i e = positive check_a63113e4cea6_15.mode ↔
    e.scope check_a63113e4cea6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a63113e4cea6_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a63113e4cea6_15 i e
example : tests check_a63113e4cea6_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
