import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十八条（节选）　单位饲养犬只，应当具备下列条件:（一）能够独立承担法律责任；（二）具有独立场所及犬笼、犬舍、围墙等设施；
按共同前提逐项核对前两项归属
-/
def check_3ff74e0b5e16_18 : Rule :=
  ⟨"单位饲养犬只，应当具备下列条件", .member, "能够独立承担法律责任", "具有独立场所及犬笼、犬舍、围墙等设施"⟩
theorem rule_3ff74e0b5e16_18 (e : Evidence) (i : Position) :
    review check_3ff74e0b5e16_18 e i = .listed ↔
    e.applies check_3ff74e0b5e16_18 i (words check_3ff74e0b5e16_18 i) = .yes ∧
    e.fact check_3ff74e0b5e16_18 i (words check_3ff74e0b5e16_18 i) = .yes :=
  positive_iff check_3ff74e0b5e16_18 e i
example : tests check_3ff74e0b5e16_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十九条（节选）　个人饲养犬只，应当具备下列条件:（一）有合法的身份证明；（二）具有完全民事行为能力；
按共同前提逐项核对前两项归属
-/
def check_3ff74e0b5e16_19 : Rule :=
  ⟨"个人饲养犬只，应当具备下列条件", .member, "有合法的身份证明", "具有完全民事行为能力"⟩
theorem rule_3ff74e0b5e16_19 (e : Evidence) (i : Position) :
    review check_3ff74e0b5e16_19 e i = .listed ↔
    e.applies check_3ff74e0b5e16_19 i (words check_3ff74e0b5e16_19 i) = .yes ∧
    e.fact check_3ff74e0b5e16_19 i (words check_3ff74e0b5e16_19 i) = .yes :=
  positive_iff check_3ff74e0b5e16_19 e i
example : tests check_3ff74e0b5e16_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十七条（节选）　养犬人应当遵守下列规定:（一）按时携带犬只进行免疫、电子标识植入和登记；（二）不得在集体宿舍内饲养犬只；
按共同前提逐项核对前两项归属
-/
def check_3ff74e0b5e16_27 : Rule :=
  ⟨"养犬人应当遵守下列规定", .member, "按时携带犬只进行免疫、电子标识植入和登记", "不得在集体宿舍内饲养犬只"⟩
theorem rule_3ff74e0b5e16_27 (e : Evidence) (i : Position) :
    review check_3ff74e0b5e16_27 e i = .listed ↔
    e.applies check_3ff74e0b5e16_27 i (words check_3ff74e0b5e16_27 i) = .yes ∧
    e.fact check_3ff74e0b5e16_27 i (words check_3ff74e0b5e16_27 i) = .yes :=
  positive_iff check_3ff74e0b5e16_27 e i
example : tests check_3ff74e0b5e16_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十三条（节选）　养犬人违反本条例规定，有下列情形之一的，由农业农村部门予以处罚：（一）违反本条例第十六条第一款、第二十七条第一项、第四十一条规定的，责令限期补办相关手续；强制接种、免疫，费用由养犬人承担。（二）违反本条例第二十七条第七项规定的，不采取措施并不及时报告的，处以二百元以上五百元以下罚款。
按共同前提逐项核对前两项归属
-/
def check_3ff74e0b5e16_43 : Rule :=
  ⟨"养犬人违反本条例规定，有下列情形之一的，由农业农村部门予以处罚", .member, "违反本条例第十六条第一款、第二十七条第一项、第四十一条规定的，责令限期补办相关手续；强制接种、免疫，费用由养犬人承担", "违反本条例第二十七条第七项规定的，不采取措施并不及时报告的，处以二百元以上五百元以下罚款"⟩
theorem rule_3ff74e0b5e16_43 (e : Evidence) (i : Position) :
    review check_3ff74e0b5e16_43 e i = .listed ↔
    e.applies check_3ff74e0b5e16_43 i (words check_3ff74e0b5e16_43 i) = .yes ∧
    e.fact check_3ff74e0b5e16_43 i (words check_3ff74e0b5e16_43 i) = .yes :=
  positive_iff check_3ff74e0b5e16_43 e i
example : tests check_3ff74e0b5e16_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
