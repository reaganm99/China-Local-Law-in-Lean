import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十四条（节选）　违反本条例第二十条第二款、第二十三条第三款、第二十五条第一款和第三款、第二十六条第三款和第四款规定，幼儿园有下列行为之一的，由县（市）区教育主管部门责令限期改正，给予警告；情节严重的，责令其停止办园；有违法所得的，没收违法所得：（一）拒绝接收具有接受普通教育能力的残疾儿童入园或者歧视残疾儿童的；（二）未经监护人委托或者同意为儿童用药的；
按共同前提逐项核对前两项归属
-/
def check_d9106782bc39_44 : Rule :=
  ⟨"违反本条例第二十条第二款、第二十三条第三款、第二十五条第一款和第三款、第二十六条第三款和第四款规定，幼儿园有下列行为之一的，由县（市）区教育主管部门责令限期改正，给予警告；情节严重的，责令其停止办园；有违法所得的，没收违法所得", .member, "拒绝接收具有接受普通教育能力的残疾儿童入园或者歧视残疾儿童的", "未经监护人委托或者同意为儿童用药的"⟩
theorem rule_d9106782bc39_44 (e : Evidence) (i : Position) :
    review check_d9106782bc39_44 e i = .listed ↔
    e.applies check_d9106782bc39_44 i (words check_d9106782bc39_44 i) = .yes ∧
    e.fact check_d9106782bc39_44 i (words check_d9106782bc39_44 i) = .yes :=
  positive_iff check_d9106782bc39_44 e i
example : tests check_d9106782bc39_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十二条（节选）　在文物保护单位的保护范围内，不得进行下列活动：（一）刻划、涂污或者损坏文物，损毁、移动文物保护单位标志；（二）存放或者排放危害文物安全的易燃易爆和腐蚀性物品；
按共同前提逐项核对前两项归属
-/
def check_5308d29a92f2_12 : Rule :=
  ⟨"在文物保护单位的保护范围内，不得进行下列活动", .member, "刻划、涂污或者损坏文物，损毁、移动文物保护单位标志", "存放或者排放危害文物安全的易燃易爆和腐蚀性物品"⟩
theorem rule_5308d29a92f2_12 (e : Evidence) (i : Position) :
    review check_5308d29a92f2_12 e i = .listed ↔
    e.applies check_5308d29a92f2_12 i (words check_5308d29a92f2_12 i) = .yes ∧
    e.fact check_5308d29a92f2_12 i (words check_5308d29a92f2_12 i) = .yes :=
  positive_iff check_5308d29a92f2_12 e i
example : tests check_5308d29a92f2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
