import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第八条（节选）　建设生活垃圾处置设施，应当符合环境卫生专项规划、有关国家标准和行业技术规范的要求。
适用语境与履行义务
-/
def check_1710a407b6c0_8 : Rule :=
  ⟨"建设生活垃圾处置设施", "建设生活垃圾处置设施", "", "符合环境卫生专项规划、有关国家标准和行业技术规范的要求", .duty⟩
theorem rule_1710a407b6c0_8 (e : Evidence) :
    review check_1710a407b6c0_8 e = outcome check_1710a407b6c0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1710a407b6c0_8.context = .yes ∧ e.party check_1710a407b6c0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1710a407b6c0_8.action = .yes ∧ qualification check_1710a407b6c0_8 e = .yes :=
  review_iff check_1710a407b6c0_8 e
example : tests check_1710a407b6c0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十二条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
限定方式与履行义务
-/
def check_1710a407b6c0_12 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "依法", "在指定的地点分类投放生活垃圾", .duty⟩
theorem rule_1710a407b6c0_12 (e : Evidence) :
    review check_1710a407b6c0_12 e = outcome check_1710a407b6c0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1710a407b6c0_12.context = .yes ∧ e.party check_1710a407b6c0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1710a407b6c0_12.action = .yes ∧ qualification check_1710a407b6c0_12 e = .yes :=
  review_iff check_1710a407b6c0_12 e
example : tests check_1710a407b6c0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十三条（节选）　州、县人民政府环境卫生主管部门应当建立健全城乡生活垃圾监督管理制度，加强对本辖区内生活垃圾收集、运输、处置各环节的监督管理和环境监测。
适用语境与履行义务
-/
def check_1710a407b6c0_23 : Rule :=
  ⟨"州、县人民政府环境卫生主管部门", "州、县人民政府环境卫生主管部门", "", "建立健全城乡生活垃圾监督管理制度，加强对本辖区内生活垃圾收集、运输、处置各环节的监督管理和环境监测", .duty⟩
theorem rule_1710a407b6c0_23 (e : Evidence) :
    review check_1710a407b6c0_23 e = outcome check_1710a407b6c0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1710a407b6c0_23.context = .yes ∧ e.party check_1710a407b6c0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1710a407b6c0_23.action = .yes ∧ qualification check_1710a407b6c0_23 e = .yes :=
  review_iff check_1710a407b6c0_23 e
example : tests check_1710a407b6c0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
