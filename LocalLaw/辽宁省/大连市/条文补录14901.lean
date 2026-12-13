import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第九条（节选）　市及区（市）县人民政府卫生健康主管部门应当组建相应级别、专业的医疗质量控制组织，开展医疗质量管理与控制工作。
明示主体的整句履行义务
-/
def check_f52d7f10f5c5_9 : Rule :=
  ⟨"市及区（市）县人民政府卫生健康主管部门", "市及区（市）县人民政府卫生健康主管部门", "", "组建相应级别、专业的医疗质量控制组织，开展医疗质量管理与控制工作", .duty⟩
theorem rule_f52d7f10f5c5_9 (e : Evidence) :
    review check_f52d7f10f5c5_9 e = outcome check_f52d7f10f5c5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52d7f10f5c5_9.context = .yes ∧ e.party check_f52d7f10f5c5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52d7f10f5c5_9.action = .yes ∧ qualification check_f52d7f10f5c5_9 e = .yes :=
  review_iff check_f52d7f10f5c5_9 e
example : tests check_f52d7f10f5c5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十七条（节选）　市及区（市）县人民政府公安、住房城乡建设、交通运输、卫生健康、应急管理、人防、气象等有关部门应当配合做好应急广播体系建设相关工作。
明示主体的整句履行义务
-/
def check_39094a5725f9_17 : Rule :=
  ⟨"市及区（市）县人民政府公安、住房城乡建设、交通运输、卫生健康、应急管理、人防、气象等有关部门", "市及区（市）县人民政府公安、住房城乡建设、交通运输、卫生健康、应急管理、人防、气象等有关部门", "", "配合做好应急广播体系建设相关工作", .duty⟩
theorem rule_39094a5725f9_17 (e : Evidence) :
    review check_39094a5725f9_17 e = outcome check_39094a5725f9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_39094a5725f9_17.context = .yes ∧ e.party check_39094a5725f9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39094a5725f9_17.action = .yes ∧ qualification check_39094a5725f9_17 e = .yes :=
  review_iff check_39094a5725f9_17 e
example : tests check_39094a5725f9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第十五条（节选）　市人民政府应当按照全市旅游发展规划，制定促进邮轮经济发展的政策措施，推进大连国际邮轮始发港建设。
明示主体的整句履行义务
-/
def check_fbac4d2b03b2_15 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "按照全市旅游发展规划，制定促进邮轮经济发展的政策措施，推进大连国际邮轮始发港建设", .duty⟩
theorem rule_fbac4d2b03b2_15 (e : Evidence) :
    review check_fbac4d2b03b2_15 e = outcome check_fbac4d2b03b2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbac4d2b03b2_15.context = .yes ∧ e.party check_fbac4d2b03b2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbac4d2b03b2_15.action = .yes ∧ qualification check_fbac4d2b03b2_15 e = .yes :=
  review_iff check_fbac4d2b03b2_15 e
example : tests check_fbac4d2b03b2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十三条（节选）　客运经营者不得为未取得旅行社业务经营许可的单位和个人提供旅游客运服务。
明示主体的整句禁止行为
-/
def check_fbac4d2b03b2_33 : Rule :=
  ⟨"客运经营者", "客运经营者", "", "为未取得旅行社业务经营许可的单位和个人提供旅游客运服务", .ban⟩
theorem rule_fbac4d2b03b2_33 (e : Evidence) :
    review check_fbac4d2b03b2_33 e = outcome check_fbac4d2b03b2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbac4d2b03b2_33.context = .yes ∧ e.party check_fbac4d2b03b2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbac4d2b03b2_33.action = .yes ∧ qualification check_fbac4d2b03b2_33 e = .yes :=
  review_iff check_fbac4d2b03b2_33 e
example : tests check_fbac4d2b03b2_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十一条（节选）　单位和个人可以依法成立殡仪服务机构，从事殡仪服务活动。
明示主体的整句选择办理
-/
def check_e2dbbb55ca39_31 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "依法成立殡仪服务机构，从事殡仪服务活动", .choice⟩
theorem rule_e2dbbb55ca39_31 (e : Evidence) :
    review check_e2dbbb55ca39_31 e = outcome check_e2dbbb55ca39_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2dbbb55ca39_31.context = .yes ∧ e.party check_e2dbbb55ca39_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2dbbb55ca39_31.action = .yes ∧ qualification check_e2dbbb55ca39_31 e = .yes :=
  review_iff check_e2dbbb55ca39_31 e
example : tests check_e2dbbb55ca39_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
