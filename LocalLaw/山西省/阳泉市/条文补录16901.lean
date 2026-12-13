import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十二条（节选）　市、县（区）人民政府文化和旅游主管部门应当对非物质文化遗产代表性项目实行分类保护措施：（一）对于传承断裂、技艺失传、功能性丧失等客观存续条件消失的代表性项目，建立实物、文字、图片和音像等资料档案库，实行记忆性保护；（二）对于传承环境急剧变化、活态传承较为困难的代表性项目，改善或者提供相应的传承条件，推荐或者招募人员学艺，并会同同级教育、人力资源和社会保障等部门制定人才培养措施，实行抢救性保护；
按共同前提逐项核对前两项归属
-/
def check_3fc70492ab2d_12 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门应当对非物质文化遗产代表性项目实行分类保护措施", .member, "对于传承断裂、技艺失传、功能性丧失等客观存续条件消失的代表性项目，建立实物、文字、图片和音像等资料档案库，实行记忆性保护", "对于传承环境急剧变化、活态传承较为困难的代表性项目，改善或者提供相应的传承条件，推荐或者招募人员学艺，并会同同级教育、人力资源和社会保障等部门制定人才培养措施，实行抢救性保护"⟩
theorem rule_3fc70492ab2d_12 (e : Evidence) (i : Position) :
    review check_3fc70492ab2d_12 e i = .listed ↔
    e.applies check_3fc70492ab2d_12 i (words check_3fc70492ab2d_12 i) = .yes ∧
    e.fact check_3fc70492ab2d_12 i (words check_3fc70492ab2d_12 i) = .yes :=
  positive_iff check_3fc70492ab2d_12 e i
example : tests check_3fc70492ab2d_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
