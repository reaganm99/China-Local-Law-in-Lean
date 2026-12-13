import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十一条（节选）　在践行简约适度、绿色低碳、文明健康的生活方式和消费方式方面，倡导下列文明行为：（一）优先使用绿色低碳产品，减少使用不可降解的塑料制品和一次性物品，拒绝过度包装。（二）优先选择步行、骑自行车或者乘坐公共交通工具出行；机动车长时间停车等候时关闭发动机。（三）文明用餐，按需点餐，使用公筷公勺，不酗酒不劝酒。（四）实施绿色殡葬、安全文明祭祀。（五）积极参与全民阅读、全民健身等活动。（六）其他绿色环保、文明健康的生活方式和消费方式。
列举事项的分项归属
-/
def check_d4e6b0b673cf_21 : Rule :=
  ⟨"在践行简约适度、绿色低碳、文明健康的生活方式和消费方式方面，倡导下列文明行为：", .candidate, ["优先使用绿色低碳产品，减少使用不可降解的塑料制品和一次性物品，拒绝过度包装", "优先选择步行、骑自行车或者乘坐公共交通工具出行；机动车长时间停车等候时关闭发动机", "文明用餐，按需点餐，使用公筷公勺，不酗酒不劝酒", "实施绿色殡葬、安全文明祭祀", "积极参与全民阅读、全民健身等活动", "其他绿色环保、文明健康的生活方式和消费方式"]⟩
theorem rule_d4e6b0b673cf_21 (e : Evidence) :
    confirmed check_d4e6b0b673cf_21 e = true ↔ e.sameCase = true ∧ e.common check_d4e6b0b673cf_21.head = .yes ∧
      (∃ s ∈ check_d4e6b0b673cf_21.items, matched check_d4e6b0b673cf_21 e s = true) ∧
      (requiresAll check_d4e6b0b673cf_21.mode = true → ∀ s ∈ check_d4e6b0b673cf_21.items, accounted check_d4e6b0b673cf_21 e s = true) :=
  confirmed_iff check_d4e6b0b673cf_21 e
set_option maxRecDepth 4096 in
example : tests check_d4e6b0b673cf_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
