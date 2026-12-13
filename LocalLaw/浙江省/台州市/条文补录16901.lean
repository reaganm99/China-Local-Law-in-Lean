import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十八条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设工作机构应当实施以下鼓励支持措施：（一）制定道德模范、优秀志愿者、见义勇为个人等文明人物的奖励和关爱政策；（二）组织面向大众的急救知识培训；
按共同前提逐项核对前两项归属
-/
def check_25db63ff0069_18 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门、精神文明建设工作机构应当实施以下鼓励支持措施", .member, "制定道德模范、优秀志愿者、见义勇为个人等文明人物的奖励和关爱政策", "组织面向大众的急救知识培训"⟩
theorem rule_25db63ff0069_18 (e : Evidence) (i : Position) :
    review check_25db63ff0069_18 e i = .listed ↔
    e.applies check_25db63ff0069_18 i (words check_25db63ff0069_18 i) = .yes ∧
    e.fact check_25db63ff0069_18 i (words check_25db63ff0069_18 i) = .yes :=
  positive_iff check_25db63ff0069_18 e i
example : tests check_25db63ff0069_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
