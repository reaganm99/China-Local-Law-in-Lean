import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，为本市全面建设社会主义现代化提供法治保障。
同一义务下的连续要求记录
-/
def check_0ce8f41ab7e1_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "为本市全面建设社会主义现代化提供法治保障"]⟩
theorem rule_0ce8f41ab7e1_3 (e : Evidence) :
    complete check_0ce8f41ab7e1_3 e = true ↔ e.sameCase = true ∧ e.context check_0ce8f41ab7e1_3.subject = .yes ∧
      (∃ a ∈ check_0ce8f41ab7e1_3.actions, documented check_0ce8f41ab7e1_3 e a = true) ∧
      ∀ a ∈ check_0ce8f41ab7e1_3.actions, e.applicable a = .no ∨ documented check_0ce8f41ab7e1_3 e a = true :=
  complete_iff check_0ce8f41ab7e1_3 e
set_option maxRecDepth 4096 in
example : tests check_0ce8f41ab7e1_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十一条（节选）　司法机关和市场监管、网信等部门应当依法查处恶意索赔、恶意炒作、虚假举报、敲诈勒索等侵害企业合法权益的行为，对侵权人获取的非法利益依法追缴后及时发还企业。
同一义务下的连续要求记录
-/
def check_8dd29563165c_31 : Rule :=
  ⟨"司法机关和市场监管、网信等部门", ["依法查处恶意索赔、恶意炒作、虚假举报、敲诈勒索等侵害企业合法权益的行为", "对侵权人获取的非法利益依法追缴后及时发还企业"]⟩
theorem rule_8dd29563165c_31 (e : Evidence) :
    complete check_8dd29563165c_31 e = true ↔ e.sameCase = true ∧ e.context check_8dd29563165c_31.subject = .yes ∧
      (∃ a ∈ check_8dd29563165c_31.actions, documented check_8dd29563165c_31 e a = true) ∧
      ∀ a ∈ check_8dd29563165c_31.actions, e.applicable a = .no ∨ documented check_8dd29563165c_31 e a = true :=
  complete_iff check_8dd29563165c_31 e
set_option maxRecDepth 4096 in
example : tests check_8dd29563165c_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
