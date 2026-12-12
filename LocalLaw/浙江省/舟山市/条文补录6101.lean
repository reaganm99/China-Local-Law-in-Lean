import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第十八条（节选）　个人办理犬只准养登记，应当提供下列材料：（一）个人身份证明和居民户口簿；（二）房产证明或者房屋租赁合同；
列举前两项分别核对
-/
def check_771c48d5516c_18 : Rule :=
  ⟨"个人办理犬只准养登记，应当提供下列材料", .must, "个人身份证明和居民户口簿", "房产证明或者房屋租赁合同"⟩
theorem rule_771c48d5516c_18 (e : Evidence) (i : Position) :
    review check_771c48d5516c_18 e i = .fulfilled ↔
    e.applies check_771c48d5516c_18 i (words check_771c48d5516c_18 i) = .yes ∧
    e.fact check_771c48d5516c_18 i (words check_771c48d5516c_18 i) = .yes :=
  positive_iff check_771c48d5516c_18 e i
example : tests check_771c48d5516c_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第五条（节选）　保护区管理机构履行以下职责：（一）贯彻落实有关保护区的法律、法规；（二）制定和实施保护区管理制度，实施保护区总体规划和保护与适度利用计划；
列举前两项归类核对
-/
def check_8ea69aa23dd1_5 : Rule :=
  ⟨"保护区管理机构履行以下职责", .member, "贯彻落实有关保护区的法律、法规", "制定和实施保护区管理制度，实施保护区总体规划和保护与适度利用计划"⟩
theorem rule_8ea69aa23dd1_5 (e : Evidence) (i : Position) :
    review check_8ea69aa23dd1_5 e i = .listed ↔
    e.applies check_8ea69aa23dd1_5 i (words check_8ea69aa23dd1_5 i) = .yes ∧
    e.fact check_8ea69aa23dd1_5 i (words check_8ea69aa23dd1_5 i) = .yes :=
  positive_iff check_8ea69aa23dd1_5 e i
example : tests check_8ea69aa23dd1_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
