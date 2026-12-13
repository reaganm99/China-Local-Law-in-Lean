import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第九条（节选）　劳动者在劳动过程中应当遵守劳动卫生制度，严格执行劳动卫生操作规范。
同一义务下的连续要求记录
-/
def check_7e65e32e17f3_9 : Rule :=
  ⟨"劳动者在劳动过程中", ["遵守劳动卫生制度", "严格执行劳动卫生操作规范"]⟩
theorem rule_7e65e32e17f3_9 (e : Evidence) :
    complete check_7e65e32e17f3_9 e = true ↔ e.sameCase = true ∧ e.context check_7e65e32e17f3_9.subject = .yes ∧
      (∃ a ∈ check_7e65e32e17f3_9.actions, documented check_7e65e32e17f3_9 e a = true) ∧
      ∀ a ∈ check_7e65e32e17f3_9.actions, e.applicable a = .no ∨ documented check_7e65e32e17f3_9 e a = true :=
  complete_iff check_7e65e32e17f3_9 e
set_option maxRecDepth 4096 in
example : tests check_7e65e32e17f3_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十五条（节选）　任何单位和个人都应当尊重执法人员，对其依法履行职务的行为予以配合。
同一义务下的连续要求记录
-/
def check_6554fedcb342_65 : Rule :=
  ⟨"任何单位和个人都", ["尊重执法人员", "对其依法履行职务的行为予以配合"]⟩
theorem rule_6554fedcb342_65 (e : Evidence) :
    complete check_6554fedcb342_65 e = true ↔ e.sameCase = true ∧ e.context check_6554fedcb342_65.subject = .yes ∧
      (∃ a ∈ check_6554fedcb342_65.actions, documented check_6554fedcb342_65 e a = true) ∧
      ∀ a ∈ check_6554fedcb342_65.actions, e.applicable a = .no ∨ documented check_6554fedcb342_65 e a = true :=
  complete_iff check_6554fedcb342_65 e
set_option maxRecDepth 4096 in
example : tests check_6554fedcb342_65 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
