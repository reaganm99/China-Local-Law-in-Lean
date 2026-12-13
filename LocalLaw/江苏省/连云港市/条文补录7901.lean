import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四十条（节选）　任何单位和个人都应当爱护公共环境卫生，不得有下列影响公共环境卫生的行为：（一）随地吐痰、便溺；（二）乱扔果皮、烟头、纸屑、口香糖、饮料罐、塑料袋等；（三）乱倒污水、粪便，乱弃动物尸体；（四）向花坛、绿化带、雨水管道、窨井扫入或者倾倒垃圾；（五）其他影响公共环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_0159163edfa0_40 : Rule :=
  ⟨"任何单位和个人都应当爱护公共环境卫生，不得有下列影响公共环境卫生的行为：", .ban, "随地吐痰、便溺", "乱扔果皮、烟头、纸屑、口香糖、饮料罐、塑料袋等", ["乱倒污水、粪便，乱弃动物尸体",
   "向花坛、绿化带、雨水管道、窨井扫入或者倾倒垃圾",
   "其他影响公共环境卫生的行为"]⟩
theorem rule_0159163edfa0_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0159163edfa0_40 s xs = hit check_0159163edfa0_40.mode ↔
      s = .yes ∧ xs.length = count check_0159163edfa0_40 ∧ witness check_0159163edfa0_40.mode ∈ xs :=
  hit_iff check_0159163edfa0_40 s xs
example : tests check_0159163edfa0_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
