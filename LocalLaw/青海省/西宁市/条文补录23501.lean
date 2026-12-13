import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第二十条（节选）　经承包取得的林地使用权和林木所有权，在不改变林地用途的前提下，可依法继承、抵押、入股。
同一事项的主体范围与行使权利
-/
def check_313ea1f1c963_20 : Rule :=
  ⟨"经承包取得的林地使用权和林木所", "依原条核实的行为主体或事项", "", "，在不改变林地用途的前提下，可依法继承、抵押、入股", .right⟩
theorem rule_313ea1f1c963_20 (e : Evidence) :
    review check_313ea1f1c963_20 e = outcome check_313ea1f1c963_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_313ea1f1c963_20.context = .yes ∧ e.party check_313ea1f1c963_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_313ea1f1c963_20.action = .yes ∧ qualification check_313ea1f1c963_20 e = .yes :=
  review_iff check_313ea1f1c963_20 e
example : tests check_313ea1f1c963_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十五条（节选）　（二）生活垃圾收集、运输车辆应当有明显的垃圾分类标识，根据区域生活垃圾的产生量确定收集频率和运输线路；
同一事项的主体范围与履行义务
-/
def check_31c67b253720_35 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）生活垃圾收集、运输车辆", "", "有明显的垃圾分类标识，根据区域生活垃圾的产生量确定收集频率和运输线路", .duty⟩
theorem rule_31c67b253720_35 (e : Evidence) :
    review check_31c67b253720_35 e = outcome check_31c67b253720_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c67b253720_35.context = .yes ∧ e.party check_31c67b253720_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c67b253720_35.action = .yes ∧ qualification check_31c67b253720_35 e = .yes :=
  review_iff check_31c67b253720_35 e
example : tests check_31c67b253720_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十条（节选）　（二）按照技术标准分类处理生活垃圾，不得将已分类的生活垃圾混合处理；
同一事项的主体范围与禁止行为
-/
def check_31c67b253720_40 : Rule :=
  ⟨"（二）按照技术标准分类处理生活垃圾", "依原条核实的行为主体或事项", "", "将已分类的生活垃圾混合处理", .ban⟩
theorem rule_31c67b253720_40 (e : Evidence) :
    review check_31c67b253720_40 e = outcome check_31c67b253720_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c67b253720_40.context = .yes ∧ e.party check_31c67b253720_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c67b253720_40.action = .yes ∧ qualification check_31c67b253720_40 e = .yes :=
  review_iff check_31c67b253720_40 e
example : tests check_31c67b253720_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十四条（节选）　电梯的安装、改造、重大修理过程，应当经电梯检验检测机构按照安全技术规范的要求进行监督检验。
同一事项的主体范围与履行义务
-/
def check_fa6a11f072a8_14 : Rule :=
  ⟨"电梯的安装、改造、重大修理过程", "依原条核实的行为主体或事项", "", "经电梯检验检测机构按照安全技术规范的要求进行监督检验", .duty⟩
theorem rule_fa6a11f072a8_14 (e : Evidence) :
    review check_fa6a11f072a8_14 e = outcome check_fa6a11f072a8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa6a11f072a8_14.context = .yes ∧ e.party check_fa6a11f072a8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa6a11f072a8_14.action = .yes ∧ qualification check_fa6a11f072a8_14 e = .yes :=
  review_iff check_fa6a11f072a8_14 e
example : tests check_fa6a11f072a8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
