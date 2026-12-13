import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第四条（节选）　排水与污水处理应当遵循尊重自然、统筹规划、配套建设、保障安全、综合利用的原则。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f9432a4443f3_4 : Rule :=
  ⟨"排水与污水处理", "排水与污水处理", "", "遵循尊重自然、统筹规划、配套建设、保障安全、综合利用的原则", .duty⟩
theorem rule_f9432a4443f3_4 (e : Evidence) :
    review check_f9432a4443f3_4 e = outcome check_f9432a4443f3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_4.context = .yes ∧ e.party check_f9432a4443f3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_4.action = .yes ∧ qualification check_f9432a4443f3_4 e = .yes :=
  review_iff check_f9432a4443f3_4 e
example : tests check_f9432a4443f3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第九条（节选）　未实施雨污分流区域，市、县级人民政府应当编制雨污分流改造计划，结合旧城区改建、道路建设等城市建设工程同步实施。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f9432a4443f3_9 : Rule :=
  ⟨"未实施雨污分流区域", "市、县级人民政府", "", "编制雨污分流改造计划，结合旧城区改建、道路建设等城市建设工程同步实施", .duty⟩
theorem rule_f9432a4443f3_9 (e : Evidence) :
    review check_f9432a4443f3_9 e = outcome check_f9432a4443f3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_9.context = .yes ∧ e.party check_f9432a4443f3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_9.action = .yes ∧ qualification check_f9432a4443f3_9 e = .yes :=
  review_iff check_f9432a4443f3_9 e
example : tests check_f9432a4443f3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十六条（节选）　新建、改建、扩建排水设施应当在接入公共排水设施点前井口处设置标识。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f9432a4443f3_16 : Rule :=
  ⟨"新建、改建、扩建排水设施", "新建、改建、扩建排水设施", "", "在接入公共排水设施点前井口处设置标识", .duty⟩
theorem rule_f9432a4443f3_16 (e : Evidence) :
    review check_f9432a4443f3_16 e = outcome check_f9432a4443f3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_16.context = .yes ∧ e.party check_f9432a4443f3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_16.action = .yes ∧ qualification check_f9432a4443f3_16 e = .yes :=
  review_iff check_f9432a4443f3_16 e
example : tests check_f9432a4443f3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十二条（节选）　对清理排水管网以及泵站等产生的污泥，排水行政主管部门应当根据其特性和相关规定对污泥安全处置。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f9432a4443f3_22 : Rule :=
  ⟨"对清理排水管网以及泵站等产生的污泥", "排水行政主管部门", "", "根据其特性和相关规定对污泥安全处置", .duty⟩
theorem rule_f9432a4443f3_22 (e : Evidence) :
    review check_f9432a4443f3_22 e = outcome check_f9432a4443f3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_22.context = .yes ∧ e.party check_f9432a4443f3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_22.action = .yes ∧ qualification check_f9432a4443f3_22 e = .yes :=
  review_iff check_f9432a4443f3_22 e
example : tests check_f9432a4443f3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
