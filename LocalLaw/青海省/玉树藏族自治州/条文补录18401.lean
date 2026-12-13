import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十二条（节选）　县（市）人民政府及其应急管理主管部门、消防救援机构，应当加强传统村落消防安全工作，
首项明确行为的履行义务
-/
def check_2523b0ec3d4b_32 : Rule :=
  ⟨"县（市）人民政府及其应急管理主管部门、消防救援机构，", "本分句依上下文确定的适用主体", "", "加强传统村落消防安全工作", .duty⟩
theorem rule_2523b0ec3d4b_32 (e : Evidence) :
    review check_2523b0ec3d4b_32 e = outcome check_2523b0ec3d4b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_32.context = .yes ∧ e.party check_2523b0ec3d4b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_32.action = .yes ∧ qualification check_2523b0ec3d4b_32 e = .yes :=
  review_iff check_2523b0ec3d4b_32 e
example : tests check_2523b0ec3d4b_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十六条（节选）　州、县（市）人民政府及其有关部门应当支持藏医药信息化、数字化建设，
首项明确行为的履行义务
-/
def check_1ac4fad5f85f_16 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府及其有关部门", "", "支持藏医药信息化、数字化建设", .duty⟩
theorem rule_1ac4fad5f85f_16 (e : Evidence) :
    review check_1ac4fad5f85f_16 e = outcome check_1ac4fad5f85f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_16.context = .yes ∧ e.party check_1ac4fad5f85f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_16.action = .yes ∧ qualification check_1ac4fad5f85f_16 e = .yes :=
  review_iff check_1ac4fad5f85f_16 e
example : tests check_1ac4fad5f85f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十二条（节选）　州、县（市）人民政府藏医药主管部门和市场监督管理部门应当收集整理藏医药产品，
首项明确行为的履行义务
-/
def check_1ac4fad5f85f_22 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府藏医药主管部门和市场监督管理部门", "", "收集整理藏医药产品", .duty⟩
theorem rule_1ac4fad5f85f_22 (e : Evidence) :
    review check_1ac4fad5f85f_22 e = outcome check_1ac4fad5f85f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_22.context = .yes ∧ e.party check_1ac4fad5f85f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_22.action = .yes ∧ qualification check_1ac4fad5f85f_22 e = .yes :=
  review_iff check_1ac4fad5f85f_22 e
example : tests check_1ac4fad5f85f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十八条（节选）　州、县（市）人民政府应当鼓励和支持藏医医疗机构建立现代医院管理制度，
首项明确行为的履行义务
-/
def check_1ac4fad5f85f_28 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府", "", "鼓励和支持藏医医疗机构建立现代医院管理制度", .duty⟩
theorem rule_1ac4fad5f85f_28 (e : Evidence) :
    review check_1ac4fad5f85f_28 e = outcome check_1ac4fad5f85f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_28.context = .yes ∧ e.party check_1ac4fad5f85f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_28.action = .yes ∧ qualification check_1ac4fad5f85f_28 e = .yes :=
  review_iff check_1ac4fad5f85f_28 e
example : tests check_1ac4fad5f85f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十条（节选）　州、县（市）人民政府及其有关部门应当加强藏医药文化宣传，
首项明确行为的履行义务
-/
def check_1ac4fad5f85f_40 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府及其有关部门", "", "加强藏医药文化宣传", .duty⟩
theorem rule_1ac4fad5f85f_40 (e : Evidence) :
    review check_1ac4fad5f85f_40 e = outcome check_1ac4fad5f85f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_40.context = .yes ∧ e.party check_1ac4fad5f85f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_40.action = .yes ∧ qualification check_1ac4fad5f85f_40 e = .yes :=
  review_iff check_1ac4fad5f85f_40 e
example : tests check_1ac4fad5f85f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
