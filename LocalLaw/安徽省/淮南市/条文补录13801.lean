import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第九条（节选）　物业服务企业应当协助筹备组开展筹备工作。
适用语境与履行义务
-/
def check_07db8bafcc31_9 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "协助筹备组开展筹备工作", .duty⟩
theorem rule_07db8bafcc31_9 (e : Evidence) :
    review check_07db8bafcc31_9 e = outcome check_07db8bafcc31_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_07db8bafcc31_9.context = .yes ∧ e.party check_07db8bafcc31_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07db8bafcc31_9.action = .yes ∧ qualification check_07db8bafcc31_9 e = .yes :=
  review_iff check_07db8bafcc31_9 e
example : tests check_07db8bafcc31_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十五条（节选）　道路规划红线外与建筑物外缘之间的业主所有的开放场地，需要设置停车场的，由业主大会或者业主大会授权的业主委员会向城市管理部门提出申请，城市管理部门应当及时组织设置。
限定方式与履行义务
-/
def check_6c355f97f29f_15 : Rule :=
  ⟨"道路规划红线外与建筑物外缘之间的业主所有的开放场地，需要设置停车场的，由业主大会或者业主大会授权的业主委员会向城市管理部门提出申请", "城市管理部门", "及时", "组织设置", .duty⟩
theorem rule_6c355f97f29f_15 (e : Evidence) :
    review check_6c355f97f29f_15 e = outcome check_6c355f97f29f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c355f97f29f_15.context = .yes ∧ e.party check_6c355f97f29f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c355f97f29f_15.action = .yes ∧ qualification check_6c355f97f29f_15 e = .yes :=
  review_iff check_6c355f97f29f_15 e
example : tests check_6c355f97f29f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第六条（节选）　市人民政府可以根据城市管理的需要，依照法定程序对城市管理行政执法的范围进行调整。
适用语境与选择办理
-/
def check_d5683fd7101c_6 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "根据城市管理的需要，依照法定程序对城市管理行政执法的范围进行调整", .choice⟩
theorem rule_d5683fd7101c_6 (e : Evidence) :
    review check_d5683fd7101c_6 e = outcome check_d5683fd7101c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5683fd7101c_6.context = .yes ∧ e.party check_d5683fd7101c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5683fd7101c_6.action = .yes ∧ qualification check_d5683fd7101c_6 e = .yes :=
  review_iff check_d5683fd7101c_6 e
example : tests check_d5683fd7101c_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十四条（节选）　城市公共停车场（位）的设置应当遵循适应城市发展水平并适度超前的原则，科学规划，合理配置，保证公众出行安全和便利。
适用语境与履行义务
-/
def check_060a05c4725d_34 : Rule :=
  ⟨"城市公共停车场（位）的设置", "城市公共停车场（位）的设置", "", "遵循适应城市发展水平并适度超前的原则，科学规划，合理配置，保证公众出行安全和便利", .duty⟩
theorem rule_060a05c4725d_34 (e : Evidence) :
    review check_060a05c4725d_34 e = outcome check_060a05c4725d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_060a05c4725d_34.context = .yes ∧ e.party check_060a05c4725d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060a05c4725d_34.action = .yes ∧ qualification check_060a05c4725d_34 e = .yes :=
  review_iff check_060a05c4725d_34 e
example : tests check_060a05c4725d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十六条（节选）　公民有权劝阻不文明行为，举报违法行为。
适用语境与行使权利
-/
def check_8331c10064b1_26 : Rule :=
  ⟨"公民", "公民", "", "劝阻不文明行为，举报违法行为", .right⟩
theorem rule_8331c10064b1_26 (e : Evidence) :
    review check_8331c10064b1_26 e = outcome check_8331c10064b1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8331c10064b1_26.context = .yes ∧ e.party check_8331c10064b1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8331c10064b1_26.action = .yes ∧ qualification check_8331c10064b1_26 e = .yes :=
  review_iff check_8331c10064b1_26 e
example : tests check_8331c10064b1_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
