import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十一条（节选）　公共绿地应当保持完好整洁，禁止下列行为：（一）擅自砍伐、挖掘、损毁树木；（二）擅自在绿地内挖坑、取土、堆放物料、摆摊设点；（三）擅自改变城市绿化规划用地性质，破坏绿化规划用地的地形、地貌、水体、植被和绿化景观；（四）侵占绿地或者擅自改变绿地使用性质；（五）倾倒垃圾、污水；（六）攀登园林建筑、雕塑，损坏园林设施；（七）损坏草坪、绿篱、花坛，攀折花木、采摘果实；（八）损害公共绿地的其他行为。
逐项禁止与行为发生核对
-/
def check_e574ee3bd24c_31 : Rule :=
  ⟨"公共绿地应当保持完好整洁，禁止下列行为：", .ban, "擅自砍伐、挖掘、损毁树木", "擅自在绿地内挖坑、取土、堆放物料、摆摊设点", ["擅自改变城市绿化规划用地性质，破坏绿化规划用地的地形、地貌、水体、植被和绿化景观",
   "侵占绿地或者擅自改变绿地使用性质",
   "倾倒垃圾、污水",
   "攀登园林建筑、雕塑，损坏园林设施",
   "损坏草坪、绿篱、花坛，攀折花木、采摘果实",
   "损害公共绿地的其他行为"]⟩
theorem rule_e574ee3bd24c_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e574ee3bd24c_31 s xs = hit check_e574ee3bd24c_31.mode ↔
      s = .yes ∧ xs.length = count check_e574ee3bd24c_31 ∧ witness check_e574ee3bd24c_31.mode ∈ xs :=
  hit_iff check_e574ee3bd24c_31 s xs
example : tests check_e574ee3bd24c_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
