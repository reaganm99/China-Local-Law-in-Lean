import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十九条（节选）　市、县（市、区）人民政府应当深化政府数字化改革，依托统一政务服务平台，推进“两个健康”集成应用建设，实现涉企事项“一件事”集成、一站式服务，推动跨区域、跨部门、跨层级的政务服务业务协同。
同一义务下的连续要求记录
-/
def check_9fe79acee7f5_19 : Rule :=
  ⟨"市、县（市、区）人民政府", ["深化政府数字化改革", "依托统一政务服务平台", "推进“两个健康”集成应用建设", "实现涉企事项“一件事”集成、一站式服务", "推动跨区域、跨部门、跨层级的政务服务业务协同"]⟩
theorem rule_9fe79acee7f5_19 (e : Evidence) :
    complete check_9fe79acee7f5_19 e = true ↔ e.sameCase = true ∧ e.context check_9fe79acee7f5_19.subject = .yes ∧
      (∃ a ∈ check_9fe79acee7f5_19.actions, documented check_9fe79acee7f5_19 e a = true) ∧
      ∀ a ∈ check_9fe79acee7f5_19.actions, e.applicable a = .no ∨ documented check_9fe79acee7f5_19 e a = true :=
  complete_iff check_9fe79acee7f5_19 e
set_option maxRecDepth 4096 in
example : tests check_9fe79acee7f5_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
