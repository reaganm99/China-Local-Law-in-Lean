import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十三条（节选）　冷湖天文观测环境区域内已建成的建筑和设备的户外照明设施，影响天文观测环境的，应当由自治州人民政府组织有关部门和专家提出解决方案，
首项明确行为的履行义务
-/
def check_96408371ba92_13 : Rule :=
  ⟨"冷湖天文观测环境区域内已建成的建筑和设备的户外照明设施，影响天文观测环境的，", "本分句依上下文确定的适用主体", "", "由自治州人民政府组织有关部门和专家提出解决方案", .duty⟩
theorem rule_96408371ba92_13 (e : Evidence) :
    review check_96408371ba92_13 e = outcome check_96408371ba92_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_96408371ba92_13.context = .yes ∧ e.party check_96408371ba92_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96408371ba92_13.action = .yes ∧ qualification check_96408371ba92_13 e = .yes :=
  review_iff check_96408371ba92_13 e
example : tests check_96408371ba92_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
