import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十六条（节选）　物业服务人应当在住宅小区内显著位置公示并及时更新下列事项：（一）物业服务人的基本情况、联系方式、物业服务投诉电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
列举前两项分别核对
-/
def check_f1658a0f6288_26 : Rule :=
  ⟨"物业服务人应当在住宅小区内显著位置公示并及时更新下列事项", .must, "物业服务人的基本情况、联系方式、物业服务投诉电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_f1658a0f6288_26 (e : Evidence) (i : Position) :
    review check_f1658a0f6288_26 e i = .fulfilled ↔
    e.applies check_f1658a0f6288_26 i (words check_f1658a0f6288_26 i) = .yes ∧
    e.fact check_f1658a0f6288_26 i (words check_f1658a0f6288_26 i) = .yes :=
  positive_iff check_f1658a0f6288_26 e i
example : tests check_f1658a0f6288_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十九条（节选）　专项资金的来源包括：（一）上级财政专项补助的资金；（二）本级财政预算安排的资金；
列举前两项归类核对
-/
def check_6d3924ce6023_29 : Rule :=
  ⟨"专项资金的来源包括", .member, "上级财政专项补助的资金", "本级财政预算安排的资金"⟩
theorem rule_6d3924ce6023_29 (e : Evidence) (i : Position) :
    review check_6d3924ce6023_29 e i = .listed ↔
    e.applies check_6d3924ce6023_29 i (words check_6d3924ce6023_29 i) = .yes ∧
    e.fact check_6d3924ce6023_29 i (words check_6d3924ce6023_29 i) = .yes :=
  positive_iff check_6d3924ce6023_29 e i
example : tests check_6d3924ce6023_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
