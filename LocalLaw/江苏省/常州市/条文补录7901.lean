import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十五条（节选）　在历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内进行建设活动，应当符合保护规划，并遵循下列要求：（一）历史城区保护范围内，不得新建影响传统格局和历史风貌的建筑物、构筑物以及高架路、大型立交桥等市政设施，电力、通信、供水、排水、燃气等管线应当地下敷设；（二）历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施外，不得进行新建、扩建活动；（三）中国传统村落、历史地段保护范围内，新建、改建、扩建建筑物、构筑物的高度、体量、形态和色彩等，不得与传统格局和历史风貌相冲突；（四）历史建筑保护范围内，除因保护需要建设附属设施外，不得新建建筑物、构筑物。
逐项履行和适用性核对
-/
def check_b939f66f4944_35 : Rule :=
  ⟨"在历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内进行建设活动，应当符合保护规划，并遵循下列要求：", .joint, "历史城区保护范围内，不得新建影响传统格局和历史风貌的建筑物、构筑物以及高架路、大型立交桥等市政设施，电力、通信、供水、排水、燃气等管线应当地下敷设", "历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施外，不得进行新建、扩建活动", ["中国传统村落、历史地段保护范围内，新建、改建、扩建建筑物、构筑物的高度、体量、形态和色彩等，不得与传统格局和历史风貌相冲突",
   "历史建筑保护范围内，除因保护需要建设附属设施外，不得新建建筑物、构筑物"]⟩
theorem rule_b939f66f4944_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b939f66f4944_35 s xs = hit check_b939f66f4944_35.mode ↔
      s = .yes ∧ xs.length = count check_b939f66f4944_35 ∧ witness check_b939f66f4944_35.mode ∈ xs :=
  hit_iff check_b939f66f4944_35 s xs
example : tests check_b939f66f4944_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
