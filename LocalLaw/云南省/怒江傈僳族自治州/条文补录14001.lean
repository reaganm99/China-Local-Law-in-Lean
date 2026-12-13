import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当加强环境卫生的宣传教育和舆论引导，增强公民自觉维护环境卫生意识。
同一义务下的连续要求记录
-/
def check_6b0da92686d8_8 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", ["加强环境卫生的宣传教育和舆论引导", "增强公民自觉维护环境卫生意识"]⟩
theorem rule_6b0da92686d8_8 (e : Evidence) :
    complete check_6b0da92686d8_8 e = true ↔ e.sameCase = true ∧ e.context check_6b0da92686d8_8.subject = .yes ∧
      (∃ a ∈ check_6b0da92686d8_8.actions, documented check_6b0da92686d8_8 e a = true) ∧
      ∀ a ∈ check_6b0da92686d8_8.actions, e.applicable a = .no ∨ documented check_6b0da92686d8_8 e a = true :=
  complete_iff check_6b0da92686d8_8 e
set_option maxRecDepth 4096 in
example : tests check_6b0da92686d8_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十四条（节选）　州、县（市）人民政府应当公布本级非物质文化遗产代表性项目名录（以下简称名录），明确保护责任单位，并对列入名录的项目予以保护。
同一义务下的连续要求记录
-/
def check_008e04bcb31b_14 : Rule :=
  ⟨"州、县（市）人民政府", ["公布本级非物质文化遗产代表性项目名录（以下简称名录）", "明确保护责任单位", "并对列入名录的项目予以保护"]⟩
theorem rule_008e04bcb31b_14 (e : Evidence) :
    complete check_008e04bcb31b_14 e = true ↔ e.sameCase = true ∧ e.context check_008e04bcb31b_14.subject = .yes ∧
      (∃ a ∈ check_008e04bcb31b_14.actions, documented check_008e04bcb31b_14 e a = true) ∧
      ∀ a ∈ check_008e04bcb31b_14.actions, e.applicable a = .no ∨ documented check_008e04bcb31b_14 e a = true :=
  complete_iff check_008e04bcb31b_14 e
set_option maxRecDepth 4096 in
example : tests check_008e04bcb31b_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
