import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四条（节选）　城市供水、用水应当坚持开发水资源与计划用水、节约用水相结合，合理安排利用地表水和地下水，优先保障居民生活用水、统筹兼顾其他各项用水和年度用水实行总量控制的原则。
同一义务下的连续要求记录
-/
def check_e7d249ff2f7c_4 : Rule :=
  ⟨"城市供水、用水", ["坚持开发水资源与计划用水、节约用水相结合", "合理安排利用地表水和地下水", "优先保障居民生活用水、统筹兼顾其他各项用水和年度用水实行总量控制的原则"]⟩
theorem rule_e7d249ff2f7c_4 (e : Evidence) :
    complete check_e7d249ff2f7c_4 e = true ↔ e.sameCase = true ∧ e.context check_e7d249ff2f7c_4.subject = .yes ∧
      (∃ a ∈ check_e7d249ff2f7c_4.actions, documented check_e7d249ff2f7c_4 e a = true) ∧
      ∀ a ∈ check_e7d249ff2f7c_4.actions, e.applicable a = .no ∨ documented check_e7d249ff2f7c_4 e a = true :=
  complete_iff check_e7d249ff2f7c_4 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
