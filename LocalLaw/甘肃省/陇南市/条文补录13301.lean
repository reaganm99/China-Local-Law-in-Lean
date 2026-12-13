import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十五条（节选）　市、县（区）国家机关、企业事业单位、人民团体、社会组织应当有组织的到哈达铺红军长征旧址进行现场教学、红色寻访、社会实践等活动，开展党性教育、党史教育和爱国主义教育、革命传统教育。
同一义务下的连续要求记录
-/
def check_df932d460ccb_25 : Rule :=
  ⟨"市、县（区）国家机关、企业事业单位、人民团体、社会组织", ["有组织的到哈达铺红军长征旧址进行现场教学、红色寻访、社会实践等活动", "开展党性教育、党史教育和爱国主义教育、革命传统教育"]⟩
theorem rule_df932d460ccb_25 (e : Evidence) :
    complete check_df932d460ccb_25 e = true ↔ e.sameCase = true ∧ e.context check_df932d460ccb_25.subject = .yes ∧
      (∃ a ∈ check_df932d460ccb_25.actions, documented check_df932d460ccb_25 e a = true) ∧
      ∀ a ∈ check_df932d460ccb_25.actions, e.applicable a = .no ∨ documented check_df932d460ccb_25 e a = true :=
  complete_iff check_df932d460ccb_25 e
set_option maxRecDepth 4096 in
example : tests check_df932d460ccb_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
