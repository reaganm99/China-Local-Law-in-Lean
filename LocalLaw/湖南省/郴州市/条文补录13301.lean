import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第十九条（节选）　历史文化名城人民政府、历史文化名镇和名村所在地县（市、区）人民政府应当在历史文化街区、名镇、名村的主要出入口设置标志牌，对保护范围内的历史建筑建立档案，设置保护标志。
同一义务下的连续要求记录
-/
def check_4b5aa0d8d87f_19 : Rule :=
  ⟨"历史文化名城人民政府、历史文化名镇和名村所在地县（市、区）人民政府", ["在历史文化街区、名镇、名村的主要出入口设置标志牌", "对保护范围内的历史建筑建立档案", "设置保护标志"]⟩
theorem rule_4b5aa0d8d87f_19 (e : Evidence) :
    complete check_4b5aa0d8d87f_19 e = true ↔ e.sameCase = true ∧ e.context check_4b5aa0d8d87f_19.subject = .yes ∧
      (∃ a ∈ check_4b5aa0d8d87f_19.actions, documented check_4b5aa0d8d87f_19 e a = true) ∧
      ∀ a ∈ check_4b5aa0d8d87f_19.actions, e.applicable a = .no ∨ documented check_4b5aa0d8d87f_19 e a = true :=
  complete_iff check_4b5aa0d8d87f_19 e
set_option maxRecDepth 4096 in
example : tests check_4b5aa0d8d87f_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
