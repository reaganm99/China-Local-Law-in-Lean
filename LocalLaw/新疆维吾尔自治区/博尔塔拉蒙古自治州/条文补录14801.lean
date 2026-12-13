import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十四条（节选）　自治州和有关县（市）人民政府应当采取措施，鼓励和支持精河枸杞产业与历史文化、民族风情、特色旅游、健康养生、观光体验等融合发展，提升精河枸杞产业综合效益。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_14 : Rule :=
  ⟨"自治州和有关县（市）人民政府", ["采取措施", "鼓励和支持精河枸杞产业与历史文化、民族风情、特色旅游、健康养生、观光体验等融合发展", "提升精河枸杞产业综合效益"]⟩
theorem rule_f9c3cbbd5bd4_14 (e : Evidence) :
    complete check_f9c3cbbd5bd4_14 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_14.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_14.actions, documented check_f9c3cbbd5bd4_14 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_14.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_14 e a = true :=
  complete_iff check_f9c3cbbd5bd4_14 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十条（节选）　自治州和有关县（市）人民政府市场监督管理部门应当加强对精河枸杞地理标志证明商标、商品商标和枸杞区域公用品牌的保护，依法查处侵犯注册商标、专用标志专用权和制售假冒伪劣产品的行为，推动开展跨区域执法协作和维权援助，维护精河枸杞市场秩序。
同一义务下的连续要求记录
-/
def check_f9c3cbbd5bd4_40 : Rule :=
  ⟨"自治州和有关县（市）人民政府市场监督管理部门", ["加强对精河枸杞地理标志证明商标、商品商标和枸杞区域公用品牌的保护", "依法查处侵犯注册商标、专用标志专用权和制售假冒伪劣产品的行为", "推动开展跨区域执法协作和维权援助", "维护精河枸杞市场秩序"]⟩
theorem rule_f9c3cbbd5bd4_40 (e : Evidence) :
    complete check_f9c3cbbd5bd4_40 e = true ↔ e.sameCase = true ∧ e.context check_f9c3cbbd5bd4_40.subject = .yes ∧
      (∃ a ∈ check_f9c3cbbd5bd4_40.actions, documented check_f9c3cbbd5bd4_40 e a = true) ∧
      ∀ a ∈ check_f9c3cbbd5bd4_40.actions, e.applicable a = .no ∨ documented check_f9c3cbbd5bd4_40 e a = true :=
  complete_iff check_f9c3cbbd5bd4_40 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
