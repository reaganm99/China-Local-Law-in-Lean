import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第十一条（节选）　矿山企业对本企业的安全生产负责，实行安全生产责任制：（一）矿长对企业安全生产工作全面负责；（二）分管安全工作的副矿长对企业安全工作具体负责，其他副矿长对其分管业务的安全生产工作负责；
按共同前提逐项核对前两项归属
-/
def check_ff68e9000a86_11 : Rule :=
  ⟨"矿山企业对本企业的安全生产负责，实行安全生产责任制", .member, "矿长对企业安全生产工作全面负责", "分管安全工作的副矿长对企业安全工作具体负责，其他副矿长对其分管业务的安全生产工作负责"⟩
theorem rule_ff68e9000a86_11 (e : Evidence) (i : Position) :
    review check_ff68e9000a86_11 e i = .listed ↔
    e.applies check_ff68e9000a86_11 i (words check_ff68e9000a86_11 i) = .yes ∧
    e.fact check_ff68e9000a86_11 i (words check_ff68e9000a86_11 i) = .yes :=
  positive_iff check_ff68e9000a86_11 e i
example : tests check_ff68e9000a86_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第十五条（节选）　各级工会组织依法维护职工生产安全的合法权益，组织职工对矿山安全生产和劳动保护工作进行监督：（一）督促矿山企业贯彻执行有关安全的法律、法规；（二）代表职工参加矿山企业召开的有关安全生产的会议，并有权提出意见、建议；
按共同前提逐项核对前两项归属
-/
def check_ff68e9000a86_15 : Rule :=
  ⟨"各级工会组织依法维护职工生产安全的合法权益，组织职工对矿山安全生产和劳动保护工作进行监督", .member, "督促矿山企业贯彻执行有关安全的法律、法规", "代表职工参加矿山企业召开的有关安全生产的会议，并有权提出意见、建议"⟩
theorem rule_ff68e9000a86_15 (e : Evidence) (i : Position) :
    review check_ff68e9000a86_15 e i = .listed ↔
    e.applies check_ff68e9000a86_15 i (words check_ff68e9000a86_15 i) = .yes ∧
    e.fact check_ff68e9000a86_15 i (words check_ff68e9000a86_15 i) = .yes :=
  positive_iff check_ff68e9000a86_15 e i
example : tests check_ff68e9000a86_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十八条（节选）　有下列情形之一的，未成年人或者其他组织和个人可以向学校、父母或者其他监护人所在的单位、村（居）民委员会、乡（镇）人民政府、街道办事处、妇女联合会、民政主管部门、未成年人保护组织反映、投诉和求助，或者向公安机关报案，相关单位和组织应当及时处理：（一）父母不履行家庭教育责任的；（二）父母死亡、失踪、病重、重度残疾或者因父母双方服刑、强制戒毒等其他原因不能履行家庭教育责任，其他监护人不履行家庭教育责任的；
按共同前提逐项核对前两项归属
-/
def check_54b4d3be4eb1_18 : Rule :=
  ⟨"有下列情形之一的，未成年人或者其他组织和个人可以向学校、父母或者其他监护人所在的单位、村（居）民委员会、乡（镇）人民政府、街道办事处、妇女联合会、民政主管部门、未成年人保护组织反映、投诉和求助，或者向公安机关报案，相关单位和组织应当及时处理", .member, "父母不履行家庭教育责任的", "父母死亡、失踪、病重、重度残疾或者因父母双方服刑、强制戒毒等其他原因不能履行家庭教育责任，其他监护人不履行家庭教育责任的"⟩
theorem rule_54b4d3be4eb1_18 (e : Evidence) (i : Position) :
    review check_54b4d3be4eb1_18 e i = .listed ↔
    e.applies check_54b4d3be4eb1_18 i (words check_54b4d3be4eb1_18 i) = .yes ∧
    e.fact check_54b4d3be4eb1_18 i (words check_54b4d3be4eb1_18 i) = .yes :=
  positive_iff check_54b4d3be4eb1_18 e i
example : tests check_54b4d3be4eb1_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十二条（节选）　政府非税收入纳入政府预算，按照类别和性质，实行分类管理：（一）政府性基金收入纳入政府性基金预算管理；（二）国有资本收益按照规定纳入一般公共预算、国有资本经营预算管理；
按共同前提逐项核对前两项归属
-/
def check_1034aad14dff_22 : Rule :=
  ⟨"政府非税收入纳入政府预算，按照类别和性质，实行分类管理", .member, "政府性基金收入纳入政府性基金预算管理", "国有资本收益按照规定纳入一般公共预算、国有资本经营预算管理"⟩
theorem rule_1034aad14dff_22 (e : Evidence) (i : Position) :
    review check_1034aad14dff_22 e i = .listed ↔
    e.applies check_1034aad14dff_22 i (words check_1034aad14dff_22 i) = .yes ∧
    e.fact check_1034aad14dff_22 i (words check_1034aad14dff_22 i) = .yes :=
  positive_iff check_1034aad14dff_22 e i
example : tests check_1034aad14dff_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十六条（节选）　在文物保护单位的建设控制地带内，禁止从事下列活动：（一）建设污染文物保护单位及其环境的设施；（二）存放易燃、易爆、易腐蚀等危及文物安全的物品；
按共同前提逐项核对前两项归属
-/
def check_bd47c9e6c64a_16 : Rule :=
  ⟨"在文物保护单位的建设控制地带内，禁止从事下列活动", .member, "建设污染文物保护单位及其环境的设施", "存放易燃、易爆、易腐蚀等危及文物安全的物品"⟩
theorem rule_bd47c9e6c64a_16 (e : Evidence) (i : Position) :
    review check_bd47c9e6c64a_16 e i = .listed ↔
    e.applies check_bd47c9e6c64a_16 i (words check_bd47c9e6c64a_16 i) = .yes ∧
    e.fact check_bd47c9e6c64a_16 i (words check_bd47c9e6c64a_16 i) = .yes :=
  positive_iff check_bd47c9e6c64a_16 e i
example : tests check_bd47c9e6c64a_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十七条（节选）　本条例下列用语的含义：（一）原种是指取自模式种采集水域或者取自其他天然水域并用于养殖生产的野生水生动物种，以及用于选育种的原始亲本；（二）良种是指生长快、抗逆性强、性状稳定和适应一定地区自然条件并用于养殖生产的水生动物种；
按共同前提逐项核对前两项归属
-/
def check_e4d6dc9cb056_37 : Rule :=
  ⟨"本条例下列用语的含义", .member, "原种是指取自模式种采集水域或者取自其他天然水域并用于养殖生产的野生水生动物种，以及用于选育种的原始亲本", "良种是指生长快、抗逆性强、性状稳定和适应一定地区自然条件并用于养殖生产的水生动物种"⟩
theorem rule_e4d6dc9cb056_37 (e : Evidence) (i : Position) :
    review check_e4d6dc9cb056_37 e i = .listed ↔
    e.applies check_e4d6dc9cb056_37 i (words check_e4d6dc9cb056_37 i) = .yes ∧
    e.fact check_e4d6dc9cb056_37 i (words check_e4d6dc9cb056_37 i) = .yes :=
  positive_iff check_e4d6dc9cb056_37 e i
example : tests check_e4d6dc9cb056_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四十八条（节选）　本条例所称五河干流，是指五河自下列起点至鄱阳湖入湖口河段：（一）赣江：赣州市八境台；（二）抚河：南城县万年桥；
按共同前提逐项核对前两项归属
-/
def check_7414f8ad09ff_48 : Rule :=
  ⟨"本条例所称五河干流，是指五河自下列起点至鄱阳湖入湖口河段", .member, "赣江：赣州市八境台", "抚河：南城县万年桥"⟩
theorem rule_7414f8ad09ff_48 (e : Evidence) (i : Position) :
    review check_7414f8ad09ff_48 e i = .listed ↔
    e.applies check_7414f8ad09ff_48 i (words check_7414f8ad09ff_48 i) = .yes ∧
    e.fact check_7414f8ad09ff_48 i (words check_7414f8ad09ff_48 i) = .yes :=
  positive_iff check_7414f8ad09ff_48 e i
example : tests check_7414f8ad09ff_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十七条（节选）　县级以上人民政府有关主管部门应当按照职责分工，履行下列消防工作职责：（一）发展改革主管部门应当将公共消防基础设施建设列入国民经济和社会发展计划；（二）财政主管部门应当妥善安排本级消防事业经费以及综合性应急救援队伍建设和工作所需经费的预算，并及时拨付；
按共同前提逐项核对前两项归属
-/
def check_af7a4912421b_17 : Rule :=
  ⟨"县级以上人民政府有关主管部门应当按照职责分工，履行下列消防工作职责", .member, "发展改革主管部门应当将公共消防基础设施建设列入国民经济和社会发展计划", "财政主管部门应当妥善安排本级消防事业经费以及综合性应急救援队伍建设和工作所需经费的预算，并及时拨付"⟩
theorem rule_af7a4912421b_17 (e : Evidence) (i : Position) :
    review check_af7a4912421b_17 e i = .listed ↔
    e.applies check_af7a4912421b_17 i (words check_af7a4912421b_17 i) = .yes ∧
    e.fact check_af7a4912421b_17 i (words check_af7a4912421b_17 i) = .yes :=
  positive_iff check_af7a4912421b_17 e i
example : tests check_af7a4912421b_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第八十条（节选）　本条例下列用语的含义：（一）专有部分，是指在构造上、利用上具有独立性，能够明确区分、可以排他使用，能够登记成为特定业主所有权的客体；（二）共用部位，是指根据法律、法规、规章和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位，一般包括：住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道等；
按共同前提逐项核对前两项归属
-/
def check_6f620ce6e5e2_80 : Rule :=
  ⟨"本条例下列用语的含义", .member, "专有部分，是指在构造上、利用上具有独立性，能够明确区分、可以排他使用，能够登记成为特定业主所有权的客体", "共用部位，是指根据法律、法规、规章和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位，一般包括：住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道等"⟩
theorem rule_6f620ce6e5e2_80 (e : Evidence) (i : Position) :
    review check_6f620ce6e5e2_80 e i = .listed ↔
    e.applies check_6f620ce6e5e2_80 i (words check_6f620ce6e5e2_80 i) = .yes ∧
    e.fact check_6f620ce6e5e2_80 i (words check_6f620ce6e5e2_80 i) = .yes :=
  positive_iff check_6f620ce6e5e2_80 e i
example : tests check_6f620ce6e5e2_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十六条（节选）　电梯维护保养单位应当按照下列规定向设区的市人民政府特种设备安全监督管理部门履行网上告知义务：（一）在本省行政区域内从事电梯维护保养业务的单位，在首次开展业务的五日前告知单位名称、地址以及经营场所地址、应急救援电话等信息。（二）电梯维护保养单位的名称、地址以及经营场所地址、应急救援电话等发生变更的，在变更之日起五个工作日内告知相关信息。
按共同前提逐项核对前两项归属
-/
def check_b111b306bc3f_36 : Rule :=
  ⟨"电梯维护保养单位应当按照下列规定向设区的市人民政府特种设备安全监督管理部门履行网上告知义务", .member, "在本省行政区域内从事电梯维护保养业务的单位，在首次开展业务的五日前告知单位名称、地址以及经营场所地址、应急救援电话等信息", "电梯维护保养单位的名称、地址以及经营场所地址、应急救援电话等发生变更的，在变更之日起五个工作日内告知相关信息"⟩
theorem rule_b111b306bc3f_36 (e : Evidence) (i : Position) :
    review check_b111b306bc3f_36 e i = .listed ↔
    e.applies check_b111b306bc3f_36 i (words check_b111b306bc3f_36 i) = .yes ∧
    e.fact check_b111b306bc3f_36 i (words check_b111b306bc3f_36 i) = .yes :=
  positive_iff check_b111b306bc3f_36 e i
example : tests check_b111b306bc3f_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第六十八条（节选）　本条例下列用语的含义：（一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物；（二）可回收物，是指适宜回收利用的生活垃圾，包含：废弃的纸类、塑料、金属、玻璃、织物等；
按共同前提逐项核对前两项归属
-/
def check_65e1f07e5d9b_68 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物", "可回收物，是指适宜回收利用的生活垃圾，包含：废弃的纸类、塑料、金属、玻璃、织物等"⟩
theorem rule_65e1f07e5d9b_68 (e : Evidence) (i : Position) :
    review check_65e1f07e5d9b_68 e i = .listed ↔
    e.applies check_65e1f07e5d9b_68 i (words check_65e1f07e5d9b_68 i) = .yes ∧
    e.fact check_65e1f07e5d9b_68 i (words check_65e1f07e5d9b_68 i) = .yes :=
  positive_iff check_65e1f07e5d9b_68 e i
example : tests check_65e1f07e5d9b_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十一条（节选）　除下列情形外，出租汽车驾驶员不得无故拒载：（一）乘客不能控制自己行为且无人随车监护的；（二）乘客携带易燃、易爆、有毒等危险品的；
按共同前提逐项核对前两项归属
-/
def check_27675f8628bd_31 : Rule :=
  ⟨"除下列情形外，出租汽车驾驶员不得无故拒载", .member, "乘客不能控制自己行为且无人随车监护的", "乘客携带易燃、易爆、有毒等危险品的"⟩
theorem rule_27675f8628bd_31 (e : Evidence) (i : Position) :
    review check_27675f8628bd_31 e i = .listed ↔
    e.applies check_27675f8628bd_31 i (words check_27675f8628bd_31 i) = .yes ∧
    e.fact check_27675f8628bd_31 i (words check_27675f8628bd_31 i) = .yes :=
  positive_iff check_27675f8628bd_31 e i
example : tests check_27675f8628bd_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十七条（节选）　本条例下列用语的含义：（一）邮政设施：是指用于提供邮政服务的邮政营业场所、邮件处理场所、邮筒（箱）、邮政报刊亭、信报箱等。（二）邮件：是指邮政企业寄递的信件、包裹、汇款通知、报刊和其他印刷品等。
按共同前提逐项核对前两项归属
-/
def check_16f0dc247c9c_57 : Rule :=
  ⟨"本条例下列用语的含义", .member, "邮政设施：是指用于提供邮政服务的邮政营业场所、邮件处理场所、邮筒（箱）、邮政报刊亭、信报箱等", "邮件：是指邮政企业寄递的信件、包裹、汇款通知、报刊和其他印刷品等"⟩
theorem rule_16f0dc247c9c_57 (e : Evidence) (i : Position) :
    review check_16f0dc247c9c_57 e i = .listed ↔
    e.applies check_16f0dc247c9c_57 i (words check_16f0dc247c9c_57 i) = .yes ∧
    e.fact check_16f0dc247c9c_57 i (words check_16f0dc247c9c_57 i) = .yes :=
  positive_iff check_16f0dc247c9c_57 e i
example : tests check_16f0dc247c9c_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第四十四条（节选）　本条例下列用语的含义：（一）核心景区：指风景名胜区范围内自然景物、人文景物最集中的、最具观赏价值、最需要严格保护的区域，包括规划中确定的生态保护区、自然景观保护区和史迹保护区。（二）外围保护地带：指为了保护景源特征及其生态环境的完整性、历史文化与社会的延续性、地域单元的相对独立性，保护、利用、管理的必要性与可行性划定的外围保护区域。
按共同前提逐项核对前两项归属
-/
def check_f49e4e0b1b01_44 : Rule :=
  ⟨"本条例下列用语的含义", .member, "核心景区：指风景名胜区范围内自然景物、人文景物最集中的、最具观赏价值、最需要严格保护的区域，包括规划中确定的生态保护区、自然景观保护区和史迹保护区", "外围保护地带：指为了保护景源特征及其生态环境的完整性、历史文化与社会的延续性、地域单元的相对独立性，保护、利用、管理的必要性与可行性划定的外围保护区域"⟩
theorem rule_f49e4e0b1b01_44 (e : Evidence) (i : Position) :
    review check_f49e4e0b1b01_44 e i = .listed ↔
    e.applies check_f49e4e0b1b01_44 i (words check_f49e4e0b1b01_44 i) = .yes ∧
    e.fact check_f49e4e0b1b01_44 i (words check_f49e4e0b1b01_44 i) = .yes :=
  positive_iff check_f49e4e0b1b01_44 e i
example : tests check_f49e4e0b1b01_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
