import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十九条（节选）　物业服务收费应当参考物业服务技术规范和相关标准，按照有关规定实行政府指导价和市场调节价。
同一义务下的连续要求记录
-/
def check_b41c2e8766ba_39 : Rule :=
  ⟨"物业服务收费", ["参考物业服务技术规范和相关标准", "按照有关规定实行政府指导价和市场调节价"]⟩
theorem rule_b41c2e8766ba_39 (e : Evidence) :
    complete check_b41c2e8766ba_39 e = true ↔ e.sameCase = true ∧ e.context check_b41c2e8766ba_39.subject = .yes ∧
      (∃ a ∈ check_b41c2e8766ba_39.actions, documented check_b41c2e8766ba_39 e a = true) ∧
      ∀ a ∈ check_b41c2e8766ba_39.actions, e.applicable a = .no ∨ documented check_b41c2e8766ba_39 e a = true :=
  complete_iff check_b41c2e8766ba_39 e
set_option maxRecDepth 4096 in
example : tests check_b41c2e8766ba_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
