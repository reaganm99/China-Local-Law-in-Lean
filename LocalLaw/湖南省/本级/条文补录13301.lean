import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完善党委领导、人大主导、政府依托、各方参与的立法工作格局，以高质量立法推动高质量发展，为全面建设社会主义现代化新湖南提供法治保障。
同一义务下的连续要求记录
-/
def check_fc8a9b27dd84_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "完善党委领导、人大主导、政府依托、各方参与的立法工作格局", "以高质量立法推动高质量发展", "为全面建设社会主义现代化新湖南提供法治保障"]⟩
theorem rule_fc8a9b27dd84_3 (e : Evidence) :
    complete check_fc8a9b27dd84_3 e = true ↔ e.sameCase = true ∧ e.context check_fc8a9b27dd84_3.subject = .yes ∧
      (∃ a ∈ check_fc8a9b27dd84_3.actions, documented check_fc8a9b27dd84_3 e a = true) ∧
      ∀ a ∈ check_fc8a9b27dd84_3.actions, e.applicable a = .no ∨ documented check_fc8a9b27dd84_3 e a = true :=
  complete_iff check_fc8a9b27dd84_3 e
set_option maxRecDepth 4096 in
example : tests check_fc8a9b27dd84_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三条（节选）　行政执法必须做到有法必依、执法必严、违法必究，坚持合法、公正、公开、及时的原则。
同一义务下的连续要求记录
-/
def check_012111d661a3_3 : Rule :=
  ⟨"行政执法", ["做到有法必依、执法必严、违法必究", "坚持合法、公正、公开、及时的原则"]⟩
theorem rule_012111d661a3_3 (e : Evidence) :
    complete check_012111d661a3_3 e = true ↔ e.sameCase = true ∧ e.context check_012111d661a3_3.subject = .yes ∧
      (∃ a ∈ check_012111d661a3_3.actions, documented check_012111d661a3_3 e a = true) ∧
      ∀ a ∈ check_012111d661a3_3.actions, e.applicable a = .no ∨ documented check_012111d661a3_3 e a = true :=
  complete_iff check_012111d661a3_3 e
set_option maxRecDepth 4096 in
example : tests check_012111d661a3_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
