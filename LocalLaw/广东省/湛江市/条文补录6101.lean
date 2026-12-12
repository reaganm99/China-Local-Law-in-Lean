import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第六条（节选）　市、县（市、区）人民政府设立历史建筑保护专项资金，专项资金的来源包括：（一）上级财政专项补助的资金；（二）本级财政预算安排的资金；
列举前两项归类核对
-/
def check_80df0ed8ef3c_6 : Rule :=
  ⟨"市、县（市、区）人民政府设立历史建筑保护专项资金，专项资金的来源包括", .member, "上级财政专项补助的资金", "本级财政预算安排的资金"⟩
theorem rule_80df0ed8ef3c_6 (e : Evidence) (i : Position) :
    review check_80df0ed8ef3c_6 e i = .listed ↔
    e.applies check_80df0ed8ef3c_6 i (words check_80df0ed8ef3c_6 i) = .yes ∧
    e.fact check_80df0ed8ef3c_6 i (words check_80df0ed8ef3c_6 i) = .yes :=
  positive_iff check_80df0ed8ef3c_6 e i
example : tests check_80df0ed8ef3c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
