import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第十二条（节选）　下列区域和场所，禁止饲养犬只，禁止犬只进入：（一）机关、人民团体、事业单位的办公场所，但是因办理养犬登记、免疫接种而携犬进入的除外；（二）医院、学校、幼儿园、少年儿童活动场所；
按共同前提逐项核对前两项归属
-/
def check_ed088fda0b03_12 : Rule :=
  ⟨"下列区域和场所，禁止饲养犬只，禁止犬只进入", .member, "机关、人民团体、事业单位的办公场所，但是因办理养犬登记、免疫接种而携犬进入的除外", "医院、学校、幼儿园、少年儿童活动场所"⟩
theorem rule_ed088fda0b03_12 (e : Evidence) (i : Position) :
    review check_ed088fda0b03_12 e i = .listed ↔
    e.applies check_ed088fda0b03_12 i (words check_ed088fda0b03_12 i) = .yes ∧
    e.fact check_ed088fda0b03_12 i (words check_ed088fda0b03_12 i) = .yes :=
  positive_iff check_ed088fda0b03_12 e i
example : tests check_ed088fda0b03_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
