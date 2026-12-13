import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十二条（节选）　藏医医疗机构应当坚持以藏医药服务为主的办院模式和服务功能，
首项明确行为的履行义务
-/
def check_ce04c12af57f_12 : Rule :=
  ⟨"本条适用范围与共同条件", "藏医医疗机构", "", "坚持以藏医药服务为主的办院模式和服务功能", .duty⟩
theorem rule_ce04c12af57f_12 (e : Evidence) :
    review check_ce04c12af57f_12 e = outcome check_ce04c12af57f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_12.context = .yes ∧ e.party check_ce04c12af57f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_12.action = .yes ∧ qualification check_ce04c12af57f_12 e = .yes :=
  review_iff check_ce04c12af57f_12 e
example : tests check_ce04c12af57f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十六条（节选）　州、县人民政府医疗保障部门应当制定符合藏医药服务特点的医保支付方式，
首项明确行为的履行义务
-/
def check_ce04c12af57f_16 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县人民政府医疗保障部门", "", "制定符合藏医药服务特点的医保支付方式", .duty⟩
theorem rule_ce04c12af57f_16 (e : Evidence) :
    review check_ce04c12af57f_16 e = outcome check_ce04c12af57f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_16.context = .yes ∧ e.party check_ce04c12af57f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_16.action = .yes ∧ qualification check_ce04c12af57f_16 e = .yes :=
  review_iff check_ce04c12af57f_16 e
example : tests check_ce04c12af57f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十五条（节选）　州、县人民政府藏医药主管部门和药品监督管理部门应当收集整理藏药产品，
首项明确行为的履行义务
-/
def check_ce04c12af57f_25 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县人民政府藏医药主管部门和药品监督管理部门", "", "收集整理藏药产品", .duty⟩
theorem rule_ce04c12af57f_25 (e : Evidence) :
    review check_ce04c12af57f_25 e = outcome check_ce04c12af57f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_25.context = .yes ∧ e.party check_ce04c12af57f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_25.action = .yes ∧ qualification check_ce04c12af57f_25 e = .yes :=
  review_iff check_ce04c12af57f_25 e
example : tests check_ce04c12af57f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十二条（节选）　州、县人民政府应当支持藏医药科技创新，
首项明确行为的履行义务
-/
def check_ce04c12af57f_32 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县人民政府", "", "支持藏医药科技创新", .duty⟩
theorem rule_ce04c12af57f_32 (e : Evidence) :
    review check_ce04c12af57f_32 e = outcome check_ce04c12af57f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_32.context = .yes ∧ e.party check_ce04c12af57f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_32.action = .yes ∧ qualification check_ce04c12af57f_32 e = .yes :=
  review_iff check_ce04c12af57f_32 e
example : tests check_ce04c12af57f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十五条（节选）　州、县人民政府藏医药主管部门应当建立藏医药传承人名录，
首项明确行为的履行义务
-/
def check_ce04c12af57f_35 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县人民政府藏医药主管部门", "", "建立藏医药传承人名录", .duty⟩
theorem rule_ce04c12af57f_35 (e : Evidence) :
    review check_ce04c12af57f_35 e = outcome check_ce04c12af57f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_35.context = .yes ∧ e.party check_ce04c12af57f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_35.action = .yes ∧ qualification check_ce04c12af57f_35 e = .yes :=
  review_iff check_ce04c12af57f_35 e
example : tests check_ce04c12af57f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十四条（节选）　州、县人民政府及其相关部门应当加强对藏医药服务的监督检查，
首项明确行为的履行义务
-/
def check_ce04c12af57f_44 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县人民政府及其相关部门", "", "加强对藏医药服务的监督检查", .duty⟩
theorem rule_ce04c12af57f_44 (e : Evidence) :
    review check_ce04c12af57f_44 e = outcome check_ce04c12af57f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_44.context = .yes ∧ e.party check_ce04c12af57f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_44.action = .yes ∧ qualification check_ce04c12af57f_44 e = .yes :=
  review_iff check_ce04c12af57f_44 e
example : tests check_ce04c12af57f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
