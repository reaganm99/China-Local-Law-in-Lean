import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十四条（节选）　实验区应当统一规划岸线资源，严格实施自然岸线控制制度，加强海蚀地貌景观、深水岸线、沙滩岸线资源保护，促进岸线资源的合理利用。
同一义务下的连续要求记录
-/
def check_f566009be44a_54 : Rule :=
  ⟨"实验区", ["统一规划岸线资源", "严格实施自然岸线控制制度", "加强海蚀地貌景观、深水岸线、沙滩岸线资源保护", "促进岸线资源的合理利用"]⟩
theorem rule_f566009be44a_54 (e : Evidence) :
    complete check_f566009be44a_54 e = true ↔ e.sameCase = true ∧ e.context check_f566009be44a_54.subject = .yes ∧
      (∃ a ∈ check_f566009be44a_54.actions, documented check_f566009be44a_54 e a = true) ∧
      ∀ a ∈ check_f566009be44a_54.actions, e.applicable a = .no ∨ documented check_f566009be44a_54 e a = true :=
  complete_iff check_f566009be44a_54 e
set_option maxRecDepth 4096 in
example : tests check_f566009be44a_54 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进福建高质量发展。
同一义务下的连续要求记录
-/
def check_a8dc95d80edd_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进福建高质量发展"]⟩
theorem rule_a8dc95d80edd_3 (e : Evidence) :
    complete check_a8dc95d80edd_3 e = true ↔ e.sameCase = true ∧ e.context check_a8dc95d80edd_3.subject = .yes ∧
      (∃ a ∈ check_a8dc95d80edd_3.actions, documented check_a8dc95d80edd_3 e a = true) ∧
      ∀ a ∈ check_a8dc95d80edd_3.actions, e.applicable a = .no ∨ documented check_a8dc95d80edd_3 e a = true :=
  complete_iff check_a8dc95d80edd_3 e
set_option maxRecDepth 4096 in
example : tests check_a8dc95d80edd_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
