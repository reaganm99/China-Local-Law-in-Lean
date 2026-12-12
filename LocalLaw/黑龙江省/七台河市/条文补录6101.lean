import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十八条（节选）　村民委员会应当引导村民按照下列要求做好自家庭院和房前屋后清洁工作：（一）保持房屋、粮仓、仓房、畜禽养殖棚圈等建（构）筑物整洁完好；（二）整齐放置生产工具、农用物资、生活用品，柴草等堆放要符合防火和卫生要求；
列举前两项分别核对
-/
def check_e0e6eb9a73f8_28 : Rule :=
  ⟨"村民委员会应当引导村民按照下列要求做好自家庭院和房前屋后清洁工作", .must, "保持房屋、粮仓、仓房、畜禽养殖棚圈等建（构）筑物整洁完好", "整齐放置生产工具、农用物资、生活用品，柴草等堆放要符合防火和卫生要求"⟩
theorem rule_e0e6eb9a73f8_28 (e : Evidence) (i : Position) :
    review check_e0e6eb9a73f8_28 e i = .fulfilled ↔
    e.applies check_e0e6eb9a73f8_28 i (words check_e0e6eb9a73f8_28 i) = .yes ∧
    e.fact check_e0e6eb9a73f8_28 i (words check_e0e6eb9a73f8_28 i) = .yes :=
  positive_iff check_e0e6eb9a73f8_28 e i
example : tests check_e0e6eb9a73f8_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
