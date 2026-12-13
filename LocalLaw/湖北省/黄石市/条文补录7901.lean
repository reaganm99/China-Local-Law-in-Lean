import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十二条（节选）　公民应当自觉维护市容和环境卫生，不得有下列影响市容和环境卫生的行为：（一）随地吐痰、乱扔果皮、纸屑、烟蒂、食品包装袋（盒）等；（二）乱倒污水（油）、粪便，随意丢弃动物尸体等；（三）从建（构）筑物内向外抛撒物品等；（四）在露天场所、垃圾收集容器内焚烧垃圾等；（五）在道路、公共场所等抛撒、焚烧冥钞等祭祀品；（六）法律、法规规定的其他影响市容和环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_87aa5a181f3a_32 : Rule :=
  ⟨"公民应当自觉维护市容和环境卫生，不得有下列影响市容和环境卫生的行为：", .ban, "随地吐痰、乱扔果皮、纸屑、烟蒂、食品包装袋（盒）等", "乱倒污水（油）、粪便，随意丢弃动物尸体等", ["从建（构）筑物内向外抛撒物品等",
   "在露天场所、垃圾收集容器内焚烧垃圾等",
   "在道路、公共场所等抛撒、焚烧冥钞等祭祀品",
   "法律、法规规定的其他影响市容和环境卫生的行为"]⟩
theorem rule_87aa5a181f3a_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_87aa5a181f3a_32 s xs = hit check_87aa5a181f3a_32.mode ↔
      s = .yes ∧ xs.length = count check_87aa5a181f3a_32 ∧ witness check_87aa5a181f3a_32.mode ∈ xs :=
  hit_iff check_87aa5a181f3a_32 s xs
example : tests check_87aa5a181f3a_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
