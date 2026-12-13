import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进本市法治建设。
同一义务下的连续要求记录
-/
def check_6a4070e826e5_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进本市法治建设"]⟩
theorem rule_6a4070e826e5_3 (e : Evidence) :
    complete check_6a4070e826e5_3 e = true ↔ e.sameCase = true ∧ e.context check_6a4070e826e5_3.subject = .yes ∧
      (∃ a ∈ check_6a4070e826e5_3.actions, documented check_6a4070e826e5_3 e a = true) ∧
      ∀ a ∈ check_6a4070e826e5_3.actions, e.applicable a = .no ∨ documented check_6a4070e826e5_3 e a = true :=
  complete_iff check_6a4070e826e5_3 e
set_option maxRecDepth 4096 in
example : tests check_6a4070e826e5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十八条（节选）　市、县（市）区人民政府住房和城乡建设主管部门、城市管理综合执法部门等应当宣传、贯彻、执行物业管理法律、法规和相关规定，对物业服务人、建设单位和有关专业经营单位等加强法治宣传教育，对物业管理工作人员和业主大会筹备组成员、业主委员会成员、物业管理委员会成员等加强法治宣传教育和业务培训。
同一义务下的连续要求记录
-/
def check_e0f78c6b535f_28 : Rule :=
  ⟨"市、县（市）区人民政府住房和城乡建设主管部门、城市管理综合执法部门等", ["宣传、贯彻、执行物业管理法律、法规和相关规定", "对物业服务人、建设单位和有关专业经营单位等加强法治宣传教育", "对物业管理工作人员和业主大会筹备组成员、业主委员会成员、物业管理委员会成员等加强法治宣传教育和业务培训"]⟩
theorem rule_e0f78c6b535f_28 (e : Evidence) :
    complete check_e0f78c6b535f_28 e = true ↔ e.sameCase = true ∧ e.context check_e0f78c6b535f_28.subject = .yes ∧
      (∃ a ∈ check_e0f78c6b535f_28.actions, documented check_e0f78c6b535f_28 e a = true) ∧
      ∀ a ∈ check_e0f78c6b535f_28.actions, e.applicable a = .no ∨ documented check_e0f78c6b535f_28 e a = true :=
  complete_iff check_e0f78c6b535f_28 e
set_option maxRecDepth 4096 in
example : tests check_e0f78c6b535f_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
