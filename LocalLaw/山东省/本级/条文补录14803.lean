import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三条（节选）　发展循环经济应当坚持减量化优先，遵循市场引导、政府推动、单位实施、公众参与的原则。
同一义务下的连续要求记录
-/
def check_9a5819594652_3 : Rule :=
  ⟨"发展循环经济", ["坚持减量化优先", "遵循市场引导、政府推动、单位实施、公众参与的原则"]⟩
theorem rule_9a5819594652_3 (e : Evidence) :
    complete check_9a5819594652_3 e = true ↔ e.sameCase = true ∧ e.context check_9a5819594652_3.subject = .yes ∧
      (∃ a ∈ check_9a5819594652_3.actions, documented check_9a5819594652_3 e a = true) ∧
      ∀ a ∈ check_9a5819594652_3.actions, e.applicable a = .no ∨ documented check_9a5819594652_3 e a = true :=
  complete_iff check_9a5819594652_3 e
set_option maxRecDepth 4096 in
example : tests check_9a5819594652_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第三十一条（节选）　从事港口旅客运输服务的港口经营人应当做好旅客、车辆以及其他货物上下船舶的登记、疏导和秩序维护工作，提供安全、快捷、便利的服务，实行严格交接制度。
同一义务下的连续要求记录
-/
def check_4d5da570eeed_31 : Rule :=
  ⟨"从事港口旅客运输服务的港口经营人", ["做好旅客、车辆以及其他货物上下船舶的登记、疏导和秩序维护工作", "提供安全、快捷、便利的服务", "实行严格交接制度"]⟩
theorem rule_4d5da570eeed_31 (e : Evidence) :
    complete check_4d5da570eeed_31 e = true ↔ e.sameCase = true ∧ e.context check_4d5da570eeed_31.subject = .yes ∧
      (∃ a ∈ check_4d5da570eeed_31.actions, documented check_4d5da570eeed_31 e a = true) ∧
      ∀ a ∈ check_4d5da570eeed_31.actions, e.applicable a = .no ∨ documented check_4d5da570eeed_31 e a = true :=
  complete_iff check_4d5da570eeed_31 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
