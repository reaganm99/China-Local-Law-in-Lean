import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十四条（节选）　村民委员会应当引导村民按照下列要求做好自家庭院和房前屋后清洁：（一）保持农具堆放间、仓房、畜禽养殖棚圈等建筑物、构筑物整洁完好；（二）及时维修破损房屋，清除残墙断壁、废弃物；
列举前两项分别核对
-/
def check_88a5f9195744_14 : Rule :=
  ⟨"村民委员会应当引导村民按照下列要求做好自家庭院和房前屋后清洁", .must, "保持农具堆放间、仓房、畜禽养殖棚圈等建筑物、构筑物整洁完好", "及时维修破损房屋，清除残墙断壁、废弃物"⟩
theorem rule_88a5f9195744_14 (e : Evidence) (i : Position) :
    review check_88a5f9195744_14 e i = .fulfilled ↔
    e.applies check_88a5f9195744_14 i (words check_88a5f9195744_14 i) = .yes ∧
    e.fact check_88a5f9195744_14 i (words check_88a5f9195744_14 i) = .yes :=
  positive_iff check_88a5f9195744_14 e i
example : tests check_88a5f9195744_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
