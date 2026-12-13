import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第五条（节选）　气象工作应当把公益性气象服务放在首位，为经济建设、防灾减灾、人民生活提供气象信息服务。
同一义务下的连续要求记录
-/
def check_39ea35ecfdcb_5 : Rule :=
  ⟨"气象工作", ["把公益性气象服务放在首位", "为经济建设、防灾减灾、人民生活提供气象信息服务"]⟩
theorem rule_39ea35ecfdcb_5 (e : Evidence) :
    complete check_39ea35ecfdcb_5 e = true ↔ e.sameCase = true ∧ e.context check_39ea35ecfdcb_5.subject = .yes ∧
      (∃ a ∈ check_39ea35ecfdcb_5.actions, documented check_39ea35ecfdcb_5 e a = true) ∧
      ∀ a ∈ check_39ea35ecfdcb_5.actions, e.applicable a = .no ∨ documented check_39ea35ecfdcb_5 e a = true :=
  complete_iff check_39ea35ecfdcb_5 e
set_option maxRecDepth 4096 in
example : tests check_39ea35ecfdcb_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第八条（节选）　各类气象台站应当执行国家统一制定的气象技术标准、规范和规程，保证所获取的气象信息具有准确性、代表性、比较性。
同一义务下的连续要求记录
-/
def check_39ea35ecfdcb_8 : Rule :=
  ⟨"各类气象台站", ["执行国家统一制定的气象技术标准、规范和规程", "保证所获取的气象信息具有准确性、代表性、比较性"]⟩
theorem rule_39ea35ecfdcb_8 (e : Evidence) :
    complete check_39ea35ecfdcb_8 e = true ↔ e.sameCase = true ∧ e.context check_39ea35ecfdcb_8.subject = .yes ∧
      (∃ a ∈ check_39ea35ecfdcb_8.actions, documented check_39ea35ecfdcb_8 e a = true) ∧
      ∀ a ∈ check_39ea35ecfdcb_8.actions, e.applicable a = .no ∨ documented check_39ea35ecfdcb_8 e a = true :=
  complete_iff check_39ea35ecfdcb_8 e
set_option maxRecDepth 4096 in
example : tests check_39ea35ecfdcb_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
