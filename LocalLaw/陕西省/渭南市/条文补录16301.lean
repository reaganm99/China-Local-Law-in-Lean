import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十条（节选）　市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，有关部门应当按照规划组织实施绿化或者透水铺装，并按照下列规定确定责任人：（一）国有土地由使用人或者管理人负责；（二）没有使用人或者管理人的国有土地，由市、县（市、区）人民政府确定的部门负责；
按引导语核对前两项的归属
-/
def check_baec4ad0fda2_30 : Rule :=
  ⟨"市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，有关部门应当按照规划组织实施绿化或者透水铺装，并按照下列规定确定责任人", .member, "国有土地由使用人或者管理人负责", "没有使用人或者管理人的国有土地，由市、县（市、区）人民政府确定的部门负责"⟩
theorem rule_baec4ad0fda2_30 (e : Evidence) (i : Position) :
    review check_baec4ad0fda2_30 e i = .listed ↔
    e.applies check_baec4ad0fda2_30 i (words check_baec4ad0fda2_30 i) = .yes ∧
    e.fact check_baec4ad0fda2_30 i (words check_baec4ad0fda2_30 i) = .yes :=
  positive_iff check_baec4ad0fda2_30 e i
example : tests check_baec4ad0fda2_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
