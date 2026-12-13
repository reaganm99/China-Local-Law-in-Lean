import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三条（节选）　本条例所称山体，是指符合下列条件之一的山地和丘陵：（一）反映城市自然山水格局主要特征；（二）承载城市居民共同历史记忆；（三）具有防洪排涝、饮用水水源保护、生态修复等功能；（四）其他具有特殊生态、经济、社会或者文化价值。
择一事由和适用性核对
-/
def check_351d3dfb8959_3 : Rule :=
  ⟨"本条例所称山体，是指符合下列条件之一的山地和丘陵：", .trigger, "反映城市自然山水格局主要特征", "承载城市居民共同历史记忆", ["具有防洪排涝、饮用水水源保护、生态修复等功能",
   "其他具有特殊生态、经济、社会或者文化价值"]⟩
theorem rule_351d3dfb8959_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_351d3dfb8959_3 s xs = hit check_351d3dfb8959_3.mode ↔
      s = .yes ∧ xs.length = count check_351d3dfb8959_3 ∧ witness check_351d3dfb8959_3.mode ∈ xs :=
  hit_iff check_351d3dfb8959_3 s xs
example : tests check_351d3dfb8959_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十一条（节选）　在历史风貌建筑区的核心保护范围以及建设控制地带内进行建设活动，应当符合保护规划要求，并遵守下列规定：（一）在核心保护范围内，除建设必要基础设施和公共服务设施外，不得进行新建、扩建活动；（二）在核心保护范围内进行改建、扩建等建设活动不得改变传统格局和历史风貌，新建基础设施和公共服务设施应当与原有历史风貌相协调；（三）不得新建污染环境的设施，本条例实施前已经存在的污染环境的设施和企业等应当限期搬迁或者治理；（四）建设活动应当采取有效的保护措施，不得损害保护对象；（五）设置户外广告、招牌等外部设施的，应当符合保护规划。
逐项履行和适用性核对
-/
def check_05671ee0ffd9_41 : Rule :=
  ⟨"在历史风貌建筑区的核心保护范围以及建设控制地带内进行建设活动，应当符合保护规划要求，并遵守下列规定：", .joint, "在核心保护范围内，除建设必要基础设施和公共服务设施外，不得进行新建、扩建活动", "在核心保护范围内进行改建、扩建等建设活动不得改变传统格局和历史风貌，新建基础设施和公共服务设施应当与原有历史风貌相协调", ["不得新建污染环境的设施，本条例实施前已经存在的污染环境的设施和企业等应当限期搬迁或者治理",
   "建设活动应当采取有效的保护措施，不得损害保护对象",
   "设置户外广告、招牌等外部设施的，应当符合保护规划"]⟩
theorem rule_05671ee0ffd9_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_05671ee0ffd9_41 s xs = hit check_05671ee0ffd9_41.mode ↔
      s = .yes ∧ xs.length = count check_05671ee0ffd9_41 ∧ witness check_05671ee0ffd9_41.mode ∈ xs :=
  hit_iff check_05671ee0ffd9_41 s xs
example : tests check_05671ee0ffd9_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
