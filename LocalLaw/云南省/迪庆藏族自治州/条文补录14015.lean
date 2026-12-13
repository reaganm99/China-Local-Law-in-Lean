import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十五条（节选）　禁止下列破坏城市绿化的行为：（一）擅自砍伐、更换、迁移、挖掘、损毁花草树木；（二）侵占绿地或者擅自改变绿地使用性质；（三）擅自在绿地内挖坑、取土、堆放物料、倾倒垃圾、废液或者摆摊设点；（四）穿行隔离绿化带、损坏草坪、绿篱、花坛，攀折花木、采摘果实。
逐项禁止与行为发生核对
-/
def check_1d9ccb0f1607_35 : Rule :=
  ⟨"禁止下列破坏城市绿化的行为：", .ban, "擅自砍伐、更换、迁移、挖掘、损毁花草树木", "侵占绿地或者擅自改变绿地使用性质", ["擅自在绿地内挖坑、取土、堆放物料、倾倒垃圾、废液或者摆摊设点",
   "穿行隔离绿化带、损坏草坪、绿篱、花坛，攀折花木、采摘果实"]⟩
theorem rule_1d9ccb0f1607_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1d9ccb0f1607_35 s xs = hit check_1d9ccb0f1607_35.mode ↔
      s = .yes ∧ xs.length = count check_1d9ccb0f1607_35 ∧ witness check_1d9ccb0f1607_35.mode ∈ xs :=
  hit_iff check_1d9ccb0f1607_35 s xs
example : tests check_1d9ccb0f1607_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
