import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三条（节选）　文明行为促进工作应当弘扬开放包容、明礼诚信、勤俭自强、和谐奋进的延边风尚，建设整洁环保的生活环境、便捷高效的服务体系、规范有序的社会秩序。
同一义务下的连续要求记录
-/
def check_79ab1049284c_3 : Rule :=
  ⟨"文明行为促进工作", ["弘扬开放包容、明礼诚信、勤俭自强、和谐奋进的延边风尚", "建设整洁环保的生活环境、便捷高效的服务体系、规范有序的社会秩序"]⟩
theorem rule_79ab1049284c_3 (e : Evidence) :
    complete check_79ab1049284c_3 e = true ↔ e.sameCase = true ∧ e.context check_79ab1049284c_3.subject = .yes ∧
      (∃ a ∈ check_79ab1049284c_3.actions, documented check_79ab1049284c_3 e a = true) ∧
      ∀ a ∈ check_79ab1049284c_3.actions, e.applicable a = .no ∨ documented check_79ab1049284c_3 e a = true :=
  complete_iff check_79ab1049284c_3 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四条（节选）　文明行为促进工作应当坚持党委领导、政府主导、各方配合、公众参与的原则，建立健全以人为本、社会共治、奖惩结合、系统推进和法治德治相结合的长效工作机制。
同一义务下的连续要求记录
-/
def check_79ab1049284c_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持党委领导、政府主导、各方配合、公众参与的原则", "建立健全以人为本、社会共治、奖惩结合、系统推进和法治德治相结合的长效工作机制"]⟩
theorem rule_79ab1049284c_4 (e : Evidence) :
    complete check_79ab1049284c_4 e = true ↔ e.sameCase = true ∧ e.context check_79ab1049284c_4.subject = .yes ∧
      (∃ a ∈ check_79ab1049284c_4.actions, documented check_79ab1049284c_4 e a = true) ∧
      ∀ a ∈ check_79ab1049284c_4.actions, e.applicable a = .no ∨ documented check_79ab1049284c_4 e a = true :=
  complete_iff check_79ab1049284c_4 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十一条（节选）　公民应当弘扬家庭美德，传承优良家风，重视家庭文明建设。
同一义务下的连续要求记录
-/
def check_79ab1049284c_21 : Rule :=
  ⟨"公民", ["弘扬家庭美德", "传承优良家风", "重视家庭文明建设"]⟩
theorem rule_79ab1049284c_21 (e : Evidence) :
    complete check_79ab1049284c_21 e = true ↔ e.sameCase = true ∧ e.context check_79ab1049284c_21.subject = .yes ∧
      (∃ a ∈ check_79ab1049284c_21.actions, documented check_79ab1049284c_21 e a = true) ∧
      ∀ a ∈ check_79ab1049284c_21.actions, e.applicable a = .no ∨ documented check_79ab1049284c_21 e a = true :=
  complete_iff check_79ab1049284c_21 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
