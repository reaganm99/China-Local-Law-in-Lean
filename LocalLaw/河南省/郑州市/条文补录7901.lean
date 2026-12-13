import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十八条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_c00845561029_48 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_c00845561029_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c00845561029_48 s xs = hit check_c00845561029_48.mode ↔
      s = .yes ∧ xs.length = count check_c00845561029_48 ∧ witness check_c00845561029_48.mode ∈ xs :=
  hit_iff check_c00845561029_48 s xs
example : tests check_c00845561029_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十一条（节选）　以光电等形式设置的户外广告，除符合第十条规定外，还应当符合下列规定:（一）在建筑墙体设置的，其设置高度不超过建筑物顶部；（二）不得与道路来车方向成垂直视角设置；（三）除公共信息电子显示屏外，不得在严控区内设置；（四）开闭时间符合有关管理规定。
逐项履行和适用性核对
-/
def check_f317c6cba3f7_11 : Rule :=
  ⟨"以光电等形式设置的户外广告，除符合第十条规定外，还应当符合下列规定:", .joint, "在建筑墙体设置的，其设置高度不超过建筑物顶部", "不得与道路来车方向成垂直视角设置", ["除公共信息电子显示屏外，不得在严控区内设置",
   "开闭时间符合有关管理规定"]⟩
theorem rule_f317c6cba3f7_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f317c6cba3f7_11 s xs = hit check_f317c6cba3f7_11.mode ↔
      s = .yes ∧ xs.length = count check_f317c6cba3f7_11 ∧ witness check_f317c6cba3f7_11.mode ∈ xs :=
  hit_iff check_f317c6cba3f7_11 s xs
example : tests check_f317c6cba3f7_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
