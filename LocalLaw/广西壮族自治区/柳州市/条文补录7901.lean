import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十一条（节选）　公园广场应当按照依法批准的建设与管理规划进行建设，并遵守下列规定：（一）充分利用原有地形、地势、水体、植被和历史文化遗址等自然、人文条件，科学配置植物，注重生态效果，彰显文化内涵和地方特色；（二）新建建（构）筑物，其形式、体量、色彩与公园广场整体风格相协调，并按要求依法办理相关审批手续。
逐项履行和适用性核对
-/
def check_fdcc39418e9d_11 : Rule :=
  ⟨"公园广场应当按照依法批准的建设与管理规划进行建设，并遵守下列规定：", .joint, "充分利用原有地形、地势、水体、植被和历史文化遗址等自然、人文条件，科学配置植物，注重生态效果，彰显文化内涵和地方特色", "新建建（构）筑物，其形式、体量、色彩与公园广场整体风格相协调，并按要求依法办理相关审批手续", []⟩
theorem rule_fdcc39418e9d_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fdcc39418e9d_11 s xs = hit check_fdcc39418e9d_11.mode ↔
      s = .yes ∧ xs.length = count check_fdcc39418e9d_11 ∧ witness check_fdcc39418e9d_11.mode ∈ xs :=
  hit_iff check_fdcc39418e9d_11 s xs
example : tests check_fdcc39418e9d_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第四十九条（节选）　有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_625dff11d637_49 : Rule :=
  ⟨"有下列情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新情况，需要明确适用地方性法规依据的", []⟩
theorem rule_625dff11d637_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_625dff11d637_49 s xs = hit check_625dff11d637_49.mode ↔
      s = .yes ∧ xs.length = count check_625dff11d637_49 ∧ witness check_625dff11d637_49.mode ∈ xs :=
  hit_iff check_625dff11d637_49 s xs
example : tests check_625dff11d637_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
