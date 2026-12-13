import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十九条（节选）　各片区应当创新投融资方式，推动形成“政府投资＋社会资本”等多种投融资机制。
同一义务下的连续要求记录
-/
def check_c0adb6b0108b_19 : Rule :=
  ⟨"各片区", ["创新投融资方式", "推动形成“政府投资＋社会资本”等多种投融资机制"]⟩
theorem rule_c0adb6b0108b_19 (e : Evidence) :
    complete check_c0adb6b0108b_19 e = true ↔ e.sameCase = true ∧ e.context check_c0adb6b0108b_19.subject = .yes ∧
      (∃ a ∈ check_c0adb6b0108b_19.actions, documented check_c0adb6b0108b_19 e a = true) ∧
      ∀ a ∈ check_c0adb6b0108b_19.actions, e.applicable a = .no ∨ documented check_c0adb6b0108b_19 e a = true :=
  complete_iff check_c0adb6b0108b_19 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十六条（节选）　自治区人民政府应当加强国际贸易“单一窗口”建设，推动“单一窗口”功能覆盖国际贸易管理全链条，积极推动“单一窗口”国际合作。
同一义务下的连续要求记录
-/
def check_c0adb6b0108b_26 : Rule :=
  ⟨"自治区人民政府", ["加强国际贸易“单一窗口”建设", "推动“单一窗口”功能覆盖国际贸易管理全链条", "积极推动“单一窗口”国际合作"]⟩
theorem rule_c0adb6b0108b_26 (e : Evidence) :
    complete check_c0adb6b0108b_26 e = true ↔ e.sameCase = true ∧ e.context check_c0adb6b0108b_26.subject = .yes ∧
      (∃ a ∈ check_c0adb6b0108b_26.actions, documented check_c0adb6b0108b_26 e a = true) ∧
      ∀ a ∈ check_c0adb6b0108b_26.actions, e.applicable a = .no ∨ documented check_c0adb6b0108b_26 e a = true :=
  complete_iff check_c0adb6b0108b_26 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第四条（节选）　家庭应当树立优良家风，弘扬家庭美德，重视家庭文明建设。
同一义务下的连续要求记录
-/
def check_4857007dc93b_4 : Rule :=
  ⟨"家庭", ["树立优良家风", "弘扬家庭美德", "重视家庭文明建设"]⟩
theorem rule_4857007dc93b_4 (e : Evidence) :
    complete check_4857007dc93b_4 e = true ↔ e.sameCase = true ∧ e.context check_4857007dc93b_4.subject = .yes ∧
      (∃ a ∈ check_4857007dc93b_4.actions, documented check_4857007dc93b_4 e a = true) ∧
      ∀ a ∈ check_4857007dc93b_4.actions, e.applicable a = .no ∨ documented check_4857007dc93b_4 e a = true :=
  complete_iff check_4857007dc93b_4 e
set_option maxRecDepth 4096 in
example : tests check_4857007dc93b_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
