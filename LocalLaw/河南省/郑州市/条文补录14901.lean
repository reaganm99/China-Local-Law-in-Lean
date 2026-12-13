import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二十条（节选）　县（市）、区商务部门应当会同公安、应急管理、消防救援、市场监督管理、城市管理、卫生健康等部门和单位，对会展活动进行现场联合检查，维护会展活动正常秩序。
明示主体的整句履行义务
-/
def check_a8758115b564_20 : Rule :=
  ⟨"县（市）、区商务部门", "县（市）、区商务部门", "", "会同公安、应急管理、消防救援、市场监督管理、城市管理、卫生健康等部门和单位，对会展活动进行现场联合检查，维护会展活动正常秩序", .duty⟩
theorem rule_a8758115b564_20 (e : Evidence) :
    review check_a8758115b564_20 e = outcome check_a8758115b564_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8758115b564_20.context = .yes ∧ e.party check_a8758115b564_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8758115b564_20.action = .yes ∧ qualification check_a8758115b564_20 e = .yes :=
  review_iff check_a8758115b564_20 e
example : tests check_a8758115b564_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十一条（节选）　市、区市政工程管理机构应当经常观测、检查城市桥涵的内部结构变化情况，随时记录，积累资料，防止意外事故发生，保证桥涵安全。
明示主体的整句履行义务
-/
def check_dacd27a390c5_21 : Rule :=
  ⟨"市、区市政工程管理机构", "市、区市政工程管理机构", "", "经常观测、检查城市桥涵的内部结构变化情况，随时记录，积累资料，防止意外事故发生，保证桥涵安全", .duty⟩
theorem rule_dacd27a390c5_21 (e : Evidence) :
    review check_dacd27a390c5_21 e = outcome check_dacd27a390c5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_21.context = .yes ∧ e.party check_dacd27a390c5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_21.action = .yes ∧ qualification check_dacd27a390c5_21 e = .yes :=
  review_iff check_dacd27a390c5_21 e
example : tests check_dacd27a390c5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当设立社会急救医疗专项资金，纳入财政预算，足额保障。
明示主体的整句履行义务
-/
def check_1fed1a9eb02e_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "设立社会急救医疗专项资金，纳入财政预算，足额保障", .duty⟩
theorem rule_1fed1a9eb02e_27 (e : Evidence) :
    review check_1fed1a9eb02e_27 e = outcome check_1fed1a9eb02e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fed1a9eb02e_27.context = .yes ∧ e.party check_1fed1a9eb02e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fed1a9eb02e_27.action = .yes ∧ qualification check_1fed1a9eb02e_27 e = .yes :=
  review_iff check_1fed1a9eb02e_27 e
example : tests check_1fed1a9eb02e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十三条（节选）　市、县（市）、区有关部门和单位应当聚焦安全生产、消防安全、信访稳定、民生服务等重点领域，推动人员、资源、服务、管理下沉网格，加强业务指导，解决实际问题。
明示主体的整句履行义务
-/
def check_a143e5bd4fff_13 : Rule :=
  ⟨"市、县（市）、区有关部门和单位", "市、县（市）、区有关部门和单位", "", "聚焦安全生产、消防安全、信访稳定、民生服务等重点领域，推动人员、资源、服务、管理下沉网格，加强业务指导，解决实际问题", .duty⟩
theorem rule_a143e5bd4fff_13 (e : Evidence) :
    review check_a143e5bd4fff_13 e = outcome check_a143e5bd4fff_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a143e5bd4fff_13.context = .yes ∧ e.party check_a143e5bd4fff_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a143e5bd4fff_13.action = .yes ∧ qualification check_a143e5bd4fff_13 e = .yes :=
  review_iff check_a143e5bd4fff_13 e
example : tests check_a143e5bd4fff_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
