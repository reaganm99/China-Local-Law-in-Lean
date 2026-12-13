import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第九条（节选）　养犬人申请养犬登记的，应当提交下列材料：（一）申请表和文明养犬承诺书；（二）犬只狂犬病免疫证明；
按共同前提逐项核对前两项归属
-/
def check_448475a3e855_9 : Rule :=
  ⟨"养犬人申请养犬登记的，应当提交下列材料", .member, "申请表和文明养犬承诺书", "犬只狂犬病免疫证明"⟩
theorem rule_448475a3e855_9 (e : Evidence) (i : Position) :
    review check_448475a3e855_9 e i = .listed ↔
    e.applies check_448475a3e855_9 i (words check_448475a3e855_9 i) = .yes ∧
    e.fact check_448475a3e855_9 i (words check_448475a3e855_9 i) = .yes :=
  positive_iff check_448475a3e855_9 e i
example : tests check_448475a3e855_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第十四条（节选）　养犬人应当遵守下列规定：（一）不得占用小区楼道、楼顶、绿化带、地下车库、城市绿地等公共区域饲养犬只；（二）不得放任或者驱使犬只恐吓、伤害他人；
按共同前提逐项核对前两项归属
-/
def check_448475a3e855_14 : Rule :=
  ⟨"养犬人应当遵守下列规定", .member, "不得占用小区楼道、楼顶、绿化带、地下车库、城市绿地等公共区域饲养犬只", "不得放任或者驱使犬只恐吓、伤害他人"⟩
theorem rule_448475a3e855_14 (e : Evidence) (i : Position) :
    review check_448475a3e855_14 e i = .listed ↔
    e.applies check_448475a3e855_14 i (words check_448475a3e855_14 i) = .yes ∧
    e.fact check_448475a3e855_14 i (words check_448475a3e855_14 i) = .yes :=
  positive_iff check_448475a3e855_14 e i
example : tests check_448475a3e855_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十七条（节选）　违反本条例规定，有下列行为之一的，由县（市）综合行政执法部门按照下列规定处理：（一）未办理养犬登记的，责令限期办理养犬登记手续，给予警告；逾期未办理的，对个人处50元以上100元以下罚款；对单位处100元以上200元以下罚款。（二）养犬人占用小区楼道、顶楼、绿化带、地下车库、城市绿地等公共区域饲养犬只的，责令改正；拒不改正的，处100元以上200元以下罚款。
按共同前提逐项核对前两项归属
-/
def check_448475a3e855_27 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县（市）综合行政执法部门按照下列规定处理", .member, "未办理养犬登记的，责令限期办理养犬登记手续，给予警告；逾期未办理的，对个人处50元以上100元以下罚款；对单位处100元以上200元以下罚款", "养犬人占用小区楼道、顶楼、绿化带、地下车库、城市绿地等公共区域饲养犬只的，责令改正；拒不改正的，处100元以上200元以下罚款"⟩
theorem rule_448475a3e855_27 (e : Evidence) (i : Position) :
    review check_448475a3e855_27 e i = .listed ↔
    e.applies check_448475a3e855_27 i (words check_448475a3e855_27 i) = .yes ∧
    e.fact check_448475a3e855_27 i (words check_448475a3e855_27 i) = .yes :=
  positive_iff check_448475a3e855_27 e i
example : tests check_448475a3e855_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
