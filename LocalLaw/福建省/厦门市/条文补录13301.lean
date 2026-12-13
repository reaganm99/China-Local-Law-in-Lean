import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为努力率先实现社会主义现代化提供制度保障。
同一义务下的连续要求记录
-/
def check_1da5582e4105_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "为努力率先实现社会主义现代化提供制度保障"]⟩
theorem rule_1da5582e4105_3 (e : Evidence) :
    complete check_1da5582e4105_3 e = true ↔ e.sameCase = true ∧ e.context check_1da5582e4105_3.subject = .yes ∧
      (∃ a ∈ check_1da5582e4105_3.actions, documented check_1da5582e4105_3 e a = true) ∧
      ∀ a ∈ check_1da5582e4105_3.actions, e.applicable a = .no ∨ documented check_1da5582e4105_3 e a = true :=
  complete_iff check_1da5582e4105_3 e
set_option maxRecDepth 4096 in
example : tests check_1da5582e4105_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十五条（节选）　区民政部门、镇(街道)应当对保障对象的家庭收入、家庭财产情况和家庭人口变化情况定期进行核查，建立最低生活保障工作档案。
同一义务下的连续要求记录
-/
def check_1ae0a8d58382_25 : Rule :=
  ⟨"区民政部门、镇(街道)", ["对保障对象的家庭收入、家庭财产情况和家庭人口变化情况定期进行核查", "建立最低生活保障工作档案"]⟩
theorem rule_1ae0a8d58382_25 (e : Evidence) :
    complete check_1ae0a8d58382_25 e = true ↔ e.sameCase = true ∧ e.context check_1ae0a8d58382_25.subject = .yes ∧
      (∃ a ∈ check_1ae0a8d58382_25.actions, documented check_1ae0a8d58382_25 e a = true) ∧
      ∀ a ∈ check_1ae0a8d58382_25.actions, e.applicable a = .no ∨ documented check_1ae0a8d58382_25 e a = true :=
  complete_iff check_1ae0a8d58382_25 e
set_option maxRecDepth 4096 in
example : tests check_1ae0a8d58382_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
