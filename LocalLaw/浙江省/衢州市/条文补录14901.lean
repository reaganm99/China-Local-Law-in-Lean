import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当围绕全民幸福生活需求，建设和完善生活所需教育、文化、医疗、体育、养老、休闲等基本服务功能与公共活动空间的生活单元，统筹布局各类商业网点提供便民商业服务，构建十五分钟幸福生活圈。
明示主体的整句履行义务
-/
def check_6479b605db2b_36 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "围绕全民幸福生活需求，建设和完善生活所需教育、文化、医疗、体育、养老、休闲等基本服务功能与公共活动空间的生活单元，统筹布局各类商业网点提供便民商业服务，构建十五分钟幸福生活圈", .duty⟩
theorem rule_6479b605db2b_36 (e : Evidence) :
    review check_6479b605db2b_36 e = outcome check_6479b605db2b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6479b605db2b_36.context = .yes ∧ e.party check_6479b605db2b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6479b605db2b_36.action = .yes ∧ qualification check_6479b605db2b_36 e = .yes :=
  review_iff check_6479b605db2b_36 e
example : tests check_6479b605db2b_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第十五条（节选）　生态环境、发展改革、经济和信息化、交通运输、商务、自然资源和规划、公安、应急管理、市场监督管理、综合行政执法等有关部门应当建立联合执法机制，实现信息及时、充分、有效共享。
明示主体的整句履行义务
-/
def check_411f5f8d79e5_15 : Rule :=
  ⟨"生态环境、发展改革、经济和信息化、交通运输、商务、自然资源和规划、公安、应急管理、市场监督管理、综合行政执法等有关部门", "生态环境、发展改革、经济和信息化、交通运输、商务、自然资源和规划、公安、应急管理、市场监督管理、综合行政执法等有关部门", "", "建立联合执法机制，实现信息及时、充分、有效共享", .duty⟩
theorem rule_411f5f8d79e5_15 (e : Evidence) :
    review check_411f5f8d79e5_15 e = outcome check_411f5f8d79e5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_411f5f8d79e5_15.context = .yes ∧ e.party check_411f5f8d79e5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411f5f8d79e5_15.action = .yes ∧ qualification check_411f5f8d79e5_15 e = .yes :=
  review_iff check_411f5f8d79e5_15 e
example : tests check_411f5f8d79e5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第六条（节选）　市公安机关交通管理部门、市市场监督管理部门应当会同市级有关部门依托一体化智能化公共数据平台，推动电动自行车管理数据归集、共享与分析研判，做好电动自行车生产、销售、登记、使用、维修、回收全生命周期的监督管理。
明示主体的整句履行义务
-/
def check_1fa2ea23285b_6 : Rule :=
  ⟨"市公安机关交通管理部门、市市场监督管理部门", "市公安机关交通管理部门、市市场监督管理部门", "", "会同市级有关部门依托一体化智能化公共数据平台，推动电动自行车管理数据归集、共享与分析研判，做好电动自行车生产、销售、登记、使用、维修、回收全生命周期的监督管理", .duty⟩
theorem rule_1fa2ea23285b_6 (e : Evidence) :
    review check_1fa2ea23285b_6 e = outcome check_1fa2ea23285b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa2ea23285b_6.context = .yes ∧ e.party check_1fa2ea23285b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa2ea23285b_6.action = .yes ∧ qualification check_1fa2ea23285b_6 e = .yes :=
  review_iff check_1fa2ea23285b_6 e
example : tests check_1fa2ea23285b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
