import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十二条（节选）　市、县（区）人民政府应当加快数字商城、国际商城、绿色商城、链式商城建设，优化商城和物流园区空间布局，完善智慧物流园区和信息平台，建设跨境电商综合试验区和“一带一路”综合试验区，推动产业链、供应链、创新链协同发展。
同一义务下的连续要求记录
-/
def check_4042fff46363_12 : Rule :=
  ⟨"市、县（区）人民政府", ["加快数字商城、国际商城、绿色商城、链式商城建设", "优化商城和物流园区空间布局", "完善智慧物流园区和信息平台", "建设跨境电商综合试验区和“一带一路”综合试验区", "推动产业链、供应链、创新链协同发展"]⟩
theorem rule_4042fff46363_12 (e : Evidence) :
    complete check_4042fff46363_12 e = true ↔ e.sameCase = true ∧ e.context check_4042fff46363_12.subject = .yes ∧
      (∃ a ∈ check_4042fff46363_12.actions, documented check_4042fff46363_12 e a = true) ∧
      ∀ a ∈ check_4042fff46363_12.actions, e.applicable a = .no ∨ documented check_4042fff46363_12 e a = true :=
  complete_iff check_4042fff46363_12 e
set_option maxRecDepth 4096 in
example : tests check_4042fff46363_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
