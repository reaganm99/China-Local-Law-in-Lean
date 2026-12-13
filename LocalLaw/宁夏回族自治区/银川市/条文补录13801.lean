import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十二条（节选）　举办大型活动时，承办者应当协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点。
适用语境与履行义务
-/
def check_ed070bb04c60_32 : Rule :=
  ⟨"举办大型活动时", "承办者", "", "协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点", .duty⟩
theorem rule_ed070bb04c60_32 (e : Evidence) :
    review check_ed070bb04c60_32 e = outcome check_ed070bb04c60_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed070bb04c60_32.context = .yes ∧ e.party check_ed070bb04c60_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed070bb04c60_32.action = .yes ∧ qualification check_ed070bb04c60_32 e = .yes :=
  review_iff check_ed070bb04c60_32 e
example : tests check_ed070bb04c60_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第九条（节选）　全社会都应当支持公共场所控制吸烟工作。
适用语境与履行义务
-/
def check_ba9a56074b51_9 : Rule :=
  ⟨"全社会都", "全社会都", "", "支持公共场所控制吸烟工作", .duty⟩
theorem rule_ba9a56074b51_9 (e : Evidence) :
    review check_ba9a56074b51_9 e = outcome check_ba9a56074b51_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9a56074b51_9.context = .yes ∧ e.party check_ba9a56074b51_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9a56074b51_9.action = .yes ∧ qualification check_ba9a56074b51_9 e = .yes :=
  review_iff check_ba9a56074b51_9 e
example : tests check_ba9a56074b51_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第六条（节选）　公共消火栓应当与公共基础设施同步规划、同步设计、同步建设。
适用语境与履行义务
-/
def check_4396f13557cf_6 : Rule :=
  ⟨"公共消火栓", "公共消火栓", "", "与公共基础设施同步规划、同步设计、同步建设", .duty⟩
theorem rule_4396f13557cf_6 (e : Evidence) :
    review check_4396f13557cf_6 e = outcome check_4396f13557cf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4396f13557cf_6.context = .yes ∧ e.party check_4396f13557cf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4396f13557cf_6.action = .yes ∧ qualification check_4396f13557cf_6 e = .yes :=
  review_iff check_4396f13557cf_6 e
example : tests check_4396f13557cf_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五条（节选）　行业主管部门应当督促本行业排放噪声的单位或者个人落实噪声污染防治措施，规范源头管控，协同开展噪声污染防治工作。
适用语境与履行义务
-/
def check_7ce56fcc2d7c_5 : Rule :=
  ⟨"行业主管部门", "行业主管部门", "", "督促本行业排放噪声的单位或者个人落实噪声污染防治措施，规范源头管控，协同开展噪声污染防治工作", .duty⟩
theorem rule_7ce56fcc2d7c_5 (e : Evidence) :
    review check_7ce56fcc2d7c_5 e = outcome check_7ce56fcc2d7c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ce56fcc2d7c_5.context = .yes ∧ e.party check_7ce56fcc2d7c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ce56fcc2d7c_5.action = .yes ∧ qualification check_7ce56fcc2d7c_5 e = .yes :=
  review_iff check_7ce56fcc2d7c_5 e
example : tests check_7ce56fcc2d7c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十六条（节选）　农村村民一户只能拥有一处宅基地，违法多占的宅基地应当交回集体调整使用或者及时复垦。
适用语境与履行义务
-/
def check_1b8f1ea5abd0_26 : Rule :=
  ⟨"农村村民一户只能拥有一处宅基地", "违法多占的宅基地", "", "交回集体调整使用或者及时复垦", .duty⟩
theorem rule_1b8f1ea5abd0_26 (e : Evidence) :
    review check_1b8f1ea5abd0_26 e = outcome check_1b8f1ea5abd0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b8f1ea5abd0_26.context = .yes ∧ e.party check_1b8f1ea5abd0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b8f1ea5abd0_26.action = .yes ∧ qualification check_1b8f1ea5abd0_26 e = .yes :=
  review_iff check_1b8f1ea5abd0_26 e
example : tests check_1b8f1ea5abd0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十七条（节选）　既有建筑的所有权人或者使用权人使用太阳能、浅层地能等可再生能源，物业服务单位和建筑管理单位应当为其安装设备、设施提供便利条件。
适用语境与履行义务
-/
def check_7a9044e63150_27 : Rule :=
  ⟨"既有建筑的所有权人或者使用权人使用太阳能、浅层地能等可再生能源", "物业服务单位和建筑管理单位", "", "为其安装设备、设施提供便利条件", .duty⟩
theorem rule_7a9044e63150_27 (e : Evidence) :
    review check_7a9044e63150_27 e = outcome check_7a9044e63150_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9044e63150_27.context = .yes ∧ e.party check_7a9044e63150_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9044e63150_27.action = .yes ∧ qualification check_7a9044e63150_27 e = .yes :=
  review_iff check_7a9044e63150_27 e
example : tests check_7a9044e63150_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第九条（节选）　房屋出租人应当与房屋承租人签订书面的房屋租赁合同。
适用语境与履行义务
-/
def check_a5bef903a226_9 : Rule :=
  ⟨"房屋出租人", "房屋出租人", "", "与房屋承租人签订书面的房屋租赁合同", .duty⟩
theorem rule_a5bef903a226_9 (e : Evidence) :
    review check_a5bef903a226_9 e = outcome check_a5bef903a226_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5bef903a226_9.context = .yes ∧ e.party check_a5bef903a226_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5bef903a226_9.action = .yes ∧ qualification check_a5bef903a226_9 e = .yes :=
  review_iff check_a5bef903a226_9 e
example : tests check_a5bef903a226_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十四条（节选）　在划定的贺兰山岩画保护范围内，凡不符合保护贺兰山岩画及其他文物古迹、自然环境风貌要求的建筑物、构筑物，应当改造或者征收。
适用语境与履行义务
-/
def check_00cc04e32c86_14 : Rule :=
  ⟨"在划定的贺兰山岩画保护范围内，凡不符合保护贺兰山岩画及其他文物古迹、自然环境风貌要求的建筑物、构筑物", "在划定的贺兰山岩画保护范围内，凡不符合保护贺兰山岩画及其他文物古迹、自然环境风貌要求的建筑物、构筑物", "", "改造或者征收", .duty⟩
theorem rule_00cc04e32c86_14 (e : Evidence) :
    review check_00cc04e32c86_14 e = outcome check_00cc04e32c86_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_00cc04e32c86_14.context = .yes ∧ e.party check_00cc04e32c86_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00cc04e32c86_14.action = .yes ∧ qualification check_00cc04e32c86_14 e = .yes :=
  review_iff check_00cc04e32c86_14 e
example : tests check_00cc04e32c86_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
