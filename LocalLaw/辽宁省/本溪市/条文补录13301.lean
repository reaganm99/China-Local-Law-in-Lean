import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第五条（节选）　国家机关应当按照“谁执法谁普法”普法责任制要求，组织和开展法治宣传教育。
同一义务下的连续要求记录
-/
def check_8e2d0f0f9375_5 : Rule :=
  ⟨"国家机关", ["按照“谁执法谁普法”普法责任制要求", "组织和开展法治宣传教育"]⟩
theorem rule_8e2d0f0f9375_5 (e : Evidence) :
    complete check_8e2d0f0f9375_5 e = true ↔ e.sameCase = true ∧ e.context check_8e2d0f0f9375_5.subject = .yes ∧
      (∃ a ∈ check_8e2d0f0f9375_5.actions, documented check_8e2d0f0f9375_5 e a = true) ∧
      ∀ a ∈ check_8e2d0f0f9375_5.actions, e.applicable a = .no ∨ documented check_8e2d0f0f9375_5 e a = true :=
  complete_iff check_8e2d0f0f9375_5 e
set_option maxRecDepth 4096 in
example : tests check_8e2d0f0f9375_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十五条（节选）　国家机关、人民团体、企事业单位和其他社会组织应当通过多种载体、形式和方法，开展法律进农村、进社区、进校园、进机关、进企业、进军营、进网络等重点领域普法宣传活动，加大法律宣传日、宣传周、宣传月普法宣传力度，增强针对性和实效性。
同一义务下的连续要求记录
-/
def check_8e2d0f0f9375_15 : Rule :=
  ⟨"国家机关、人民团体、企事业单位和其他社会组织", ["通过多种载体、形式和方法", "开展法律进农村、进社区、进校园、进机关、进企业、进军营、进网络等重点领域普法宣传活动", "加大法律宣传日、宣传周、宣传月普法宣传力度", "增强针对性和实效性"]⟩
theorem rule_8e2d0f0f9375_15 (e : Evidence) :
    complete check_8e2d0f0f9375_15 e = true ↔ e.sameCase = true ∧ e.context check_8e2d0f0f9375_15.subject = .yes ∧
      (∃ a ∈ check_8e2d0f0f9375_15.actions, documented check_8e2d0f0f9375_15 e a = true) ∧
      ∀ a ∈ check_8e2d0f0f9375_15.actions, e.applicable a = .no ∨ documented check_8e2d0f0f9375_15 e a = true :=
  complete_iff check_8e2d0f0f9375_15 e
set_option maxRecDepth 4096 in
example : tests check_8e2d0f0f9375_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
