import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七条（节选）　城市供水、排水、节约用水事业的发展应当纳入城市总体规划以及国民经济和社会发展计划。
适用语境与履行义务
-/
def check_e7d249ff2f7c_7 : Rule :=
  ⟨"城市供水、排水、节约用水事业的发展", "城市供水、排水、节约用水事业的发展", "", "纳入城市总体规划以及国民经济和社会发展计划", .duty⟩
theorem rule_e7d249ff2f7c_7 (e : Evidence) :
    review check_e7d249ff2f7c_7 e = outcome check_e7d249ff2f7c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_7.context = .yes ∧ e.party check_e7d249ff2f7c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_7.action = .yes ∧ qualification check_e7d249ff2f7c_7 e = .yes :=
  review_iff check_e7d249ff2f7c_7 e
example : tests check_e7d249ff2f7c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第九条（节选）　在本市地下水漏斗中心区域及城市公共供水管网覆盖的地方，不得凿新机井取用地下水。
适用语境与禁止行为
-/
def check_e7d249ff2f7c_9 : Rule :=
  ⟨"在本市地下水漏斗中心区域及城市公共供水管网覆盖的地方", "在本市地下水漏斗中心区域及城市公共供水管网覆盖的地方", "", "凿新机井取用地下水", .ban⟩
theorem rule_e7d249ff2f7c_9 (e : Evidence) :
    review check_e7d249ff2f7c_9 e = outcome check_e7d249ff2f7c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_9.context = .yes ∧ e.party check_e7d249ff2f7c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_9.action = .yes ∧ qualification check_e7d249ff2f7c_9 e = .yes :=
  review_iff check_e7d249ff2f7c_9 e
example : tests check_e7d249ff2f7c_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十三条（节选）　城市供水、排水、节约用水工程建设使用的管道、配件、设备、仪器和器具应当符合国家规定的质量技术标准和规范。
适用语境与履行义务
-/
def check_e7d249ff2f7c_13 : Rule :=
  ⟨"城市供水、排水、节约用水工程建设使用的管道、配件、设备、仪器和器具", "城市供水、排水、节约用水工程建设使用的管道、配件、设备、仪器和器具", "", "符合国家规定的质量技术标准和规范", .duty⟩
theorem rule_e7d249ff2f7c_13 (e : Evidence) :
    review check_e7d249ff2f7c_13 e = outcome check_e7d249ff2f7c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_13.context = .yes ∧ e.party check_e7d249ff2f7c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_13.action = .yes ∧ qualification check_e7d249ff2f7c_13 e = .yes :=
  review_iff check_e7d249ff2f7c_13 e
example : tests check_e7d249ff2f7c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十一条（节选）　用户应当按照供用水合同约定的时间和方式缴纳水费。
适用语境与履行义务
-/
def check_e7d249ff2f7c_31 : Rule :=
  ⟨"用户", "用户", "", "按照供用水合同约定的时间和方式缴纳水费", .duty⟩
theorem rule_e7d249ff2f7c_31 (e : Evidence) :
    review check_e7d249ff2f7c_31 e = outcome check_e7d249ff2f7c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_31.context = .yes ∧ e.party check_e7d249ff2f7c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_31.action = .yes ∧ qualification check_e7d249ff2f7c_31 e = .yes :=
  review_iff check_e7d249ff2f7c_31 e
example : tests check_e7d249ff2f7c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十九条（节选）　城市供水企业应当落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障公共供水安全。
适用语境与履行义务
-/
def check_e7d249ff2f7c_39 : Rule :=
  ⟨"城市供水企业", "城市供水企业", "", "落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障公共供水安全", .duty⟩
theorem rule_e7d249ff2f7c_39 (e : Evidence) :
    review check_e7d249ff2f7c_39 e = outcome check_e7d249ff2f7c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_39.context = .yes ∧ e.party check_e7d249ff2f7c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_39.action = .yes ∧ qualification check_e7d249ff2f7c_39 e = .yes :=
  review_iff check_e7d249ff2f7c_39 e
example : tests check_e7d249ff2f7c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十条（节选）　饮用水水源发生突发性污染事件时，市、饮用水水源所在地的区环境保护行政主管部门和城市供水企业应当立即向市、饮用水水源所在地的区人民政府报告，并向社会公开。
适用语境与履行义务
-/
def check_e7d249ff2f7c_40 : Rule :=
  ⟨"饮用水水源发生突发性污染事件时", "市、饮用水水源所在地的区环境保护行政主管部门和城市供水企业", "", "立即向市、饮用水水源所在地的区人民政府报告，并向社会公开", .duty⟩
theorem rule_e7d249ff2f7c_40 (e : Evidence) :
    review check_e7d249ff2f7c_40 e = outcome check_e7d249ff2f7c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_40.context = .yes ∧ e.party check_e7d249ff2f7c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_40.action = .yes ∧ qualification check_e7d249ff2f7c_40 e = .yes :=
  review_iff check_e7d249ff2f7c_40 e
example : tests check_e7d249ff2f7c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十一条（节选）　采取供水管制措施时，应当优先保障居民生活基本用水。
限定方式与履行义务
-/
def check_e7d249ff2f7c_41 : Rule :=
  ⟨"采取供水管制措施时", "采取供水管制措施时", "优先", "保障居民生活基本用水", .duty⟩
theorem rule_e7d249ff2f7c_41 (e : Evidence) :
    review check_e7d249ff2f7c_41 e = outcome check_e7d249ff2f7c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_41.context = .yes ∧ e.party check_e7d249ff2f7c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_41.action = .yes ∧ qualification check_e7d249ff2f7c_41 e = .yes :=
  review_iff check_e7d249ff2f7c_41 e
example : tests check_e7d249ff2f7c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十八条（节选）　城市排水应当服从防洪和抗旱的统一调度。
适用语境与履行义务
-/
def check_e7d249ff2f7c_58 : Rule :=
  ⟨"城市排水", "城市排水", "", "服从防洪和抗旱的统一调度", .duty⟩
theorem rule_e7d249ff2f7c_58 (e : Evidence) :
    review check_e7d249ff2f7c_58 e = outcome check_e7d249ff2f7c_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_58.context = .yes ∧ e.party check_e7d249ff2f7c_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_58.action = .yes ∧ qualification check_e7d249ff2f7c_58 e = .yes :=
  review_iff check_e7d249ff2f7c_58 e
example : tests check_e7d249ff2f7c_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十五条（节选）　非居民用户应当采用循环用水、一水多用等节约用水措施，降低水的消耗量，提高水的重复利用率。
适用语境与履行义务
-/
def check_e7d249ff2f7c_65 : Rule :=
  ⟨"非居民用户", "非居民用户", "", "采用循环用水、一水多用等节约用水措施，降低水的消耗量，提高水的重复利用率", .duty⟩
theorem rule_e7d249ff2f7c_65 (e : Evidence) :
    review check_e7d249ff2f7c_65 e = outcome check_e7d249ff2f7c_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_65.context = .yes ∧ e.party check_e7d249ff2f7c_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_65.action = .yes ∧ qualification check_e7d249ff2f7c_65 e = .yes :=
  review_iff check_e7d249ff2f7c_65 e
example : tests check_e7d249ff2f7c_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
