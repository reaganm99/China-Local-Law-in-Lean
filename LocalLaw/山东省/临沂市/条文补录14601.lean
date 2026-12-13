import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十二条（节选）　县（区）人民政府有关部门和乡镇人民政府、街道办事处应当指导村民委员会通过村规民约规范婚礼程序、婚宴规模、礼金标准等。
适用语境与履行义务
-/
def check_5697bfb4a235_12 : Rule :=
  ⟨"县（区）人民政府有关部门和乡镇人民政府、街道办事处", "县（区）人民政府有关部门和乡镇人民政府、街道办事处", "", "指导村民委员会通过村规民约规范婚礼程序、婚宴规模、礼金标准等", .duty⟩
theorem rule_5697bfb4a235_12 (e : Evidence) :
    review check_5697bfb4a235_12 e = outcome check_5697bfb4a235_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5697bfb4a235_12.context = .yes ∧ e.party check_5697bfb4a235_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5697bfb4a235_12.action = .yes ∧ qualification check_5697bfb4a235_12 e = .yes :=
  review_iff check_5697bfb4a235_12 e
example : tests check_5697bfb4a235_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十六条（节选）　县（区）人民政府有关部门和乡镇人民政府、街道办事处应当指导村民委员会通过村规民约控制丧礼仪式规模、天数、用餐和礼金标准等。
适用语境与履行义务
-/
def check_5697bfb4a235_16 : Rule :=
  ⟨"县（区）人民政府有关部门和乡镇人民政府、街道办事处", "县（区）人民政府有关部门和乡镇人民政府、街道办事处", "", "指导村民委员会通过村规民约控制丧礼仪式规模、天数、用餐和礼金标准等", .duty⟩
theorem rule_5697bfb4a235_16 (e : Evidence) :
    review check_5697bfb4a235_16 e = outcome check_5697bfb4a235_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5697bfb4a235_16.context = .yes ∧ e.party check_5697bfb4a235_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5697bfb4a235_16.action = .yes ∧ qualification check_5697bfb4a235_16 e = .yes :=
  review_iff check_5697bfb4a235_16 e
example : tests check_5697bfb4a235_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
