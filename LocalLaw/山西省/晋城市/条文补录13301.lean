import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动本行政区域法治建设。
同一义务下的连续要求记录
-/
def check_a4984693d1e8_4 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动本行政区域法治建设"]⟩
theorem rule_a4984693d1e8_4 (e : Evidence) :
    complete check_a4984693d1e8_4 e = true ↔ e.sameCase = true ∧ e.context check_a4984693d1e8_4.subject = .yes ∧
      (∃ a ∈ check_a4984693d1e8_4.actions, documented check_a4984693d1e8_4 e a = true) ∧
      ∀ a ∈ check_a4984693d1e8_4.actions, e.applicable a = .no ∨ documented check_a4984693d1e8_4 e a = true :=
  complete_iff check_a4984693d1e8_4 e
set_option maxRecDepth 4096 in
example : tests check_a4984693d1e8_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第八条（节选）　机关、事业单位等应当带头做好生活垃圾分类源头减量、分类投放，发挥示范作用。
同一义务下的连续要求记录
-/
def check_f9da8cd4ec11_8 : Rule :=
  ⟨"机关、事业单位等", ["带头做好生活垃圾分类源头减量、分类投放", "发挥示范作用"]⟩
theorem rule_f9da8cd4ec11_8 (e : Evidence) :
    complete check_f9da8cd4ec11_8 e = true ↔ e.sameCase = true ∧ e.context check_f9da8cd4ec11_8.subject = .yes ∧
      (∃ a ∈ check_f9da8cd4ec11_8.actions, documented check_f9da8cd4ec11_8 e a = true) ∧
      ∀ a ∈ check_f9da8cd4ec11_8.actions, e.applicable a = .no ∨ documented check_f9da8cd4ec11_8 e a = true :=
  complete_iff check_f9da8cd4ec11_8 e
set_option maxRecDepth 4096 in
example : tests check_f9da8cd4ec11_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
