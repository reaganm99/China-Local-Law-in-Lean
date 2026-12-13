import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十三条（节选）　鼓励和支持下列行为：（一）参与志愿服务、慈善募捐等公益活动，关爱困难家庭、空巢老人、留守儿童和残障人士等群体；（二）见义勇为和向见义勇为者提供援助；
按引导语核对前两项的归属
-/
def check_85561b286fe0_23 : Rule :=
  ⟨"鼓励和支持下列行为", .member, "参与志愿服务、慈善募捐等公益活动，关爱困难家庭、空巢老人、留守儿童和残障人士等群体", "见义勇为和向见义勇为者提供援助"⟩
theorem rule_85561b286fe0_23 (e : Evidence) (i : Position) :
    review check_85561b286fe0_23 e i = .listed ↔
    e.applies check_85561b286fe0_23 i (words check_85561b286fe0_23 i) = .yes ∧
    e.fact check_85561b286fe0_23 i (words check_85561b286fe0_23 i) = .yes :=
  positive_iff check_85561b286fe0_23 e i
example : tests check_85561b286fe0_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
