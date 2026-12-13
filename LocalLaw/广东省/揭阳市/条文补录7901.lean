import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第二十七条（节选）　在历史文化街区、历史风貌区的核心保护范围以及建设控制地带内进行建设活动，应当符合揭阳古城保护规划，并遵守下列要求：（一）在历史文化街区的核心保护范围内，除建设必要的基础设施和公益性公共服务设施外，不得进行新建、扩建活动，不得擅自拆除历史建筑之外的建筑物、构筑物或者其他设施；（二）在历史文化街区的建设控制地带以及历史风貌区保护范围内进行新建、改建、扩建等建设活动的，应当符合揭阳古城保护规划确定的建设控制要求，在高度、色彩、风格等方面保持与古城整体风貌相协调，不得破坏传统格局和历史风貌;（三）不得新建污染环境的设施，本条例实施前已经存在的污染环境的设施和企业，榕城区人民政府应当责令进行达标治理或者限期搬迁；（四）修建道路、地下工程以及其他市政公用设施的，应当采取保护措施，不得损害保护对象。
逐项履行和适用性核对
-/
def check_be9b879c95b4_27 : Rule :=
  ⟨"在历史文化街区、历史风貌区的核心保护范围以及建设控制地带内进行建设活动，应当符合揭阳古城保护规划，并遵守下列要求：", .joint, "在历史文化街区的核心保护范围内，除建设必要的基础设施和公益性公共服务设施外，不得进行新建、扩建活动，不得擅自拆除历史建筑之外的建筑物、构筑物或者其他设施", "在历史文化街区的建设控制地带以及历史风貌区保护范围内进行新建、改建、扩建等建设活动的，应当符合揭阳古城保护规划确定的建设控制要求，在高度、色彩、风格等方面保持与古城整体风貌相协调，不得破坏传统格局和历史风貌", ["不得新建污染环境的设施，本条例实施前已经存在的污染环境的设施和企业，榕城区人民政府应当责令进行达标治理或者限期搬迁",
   "修建道路、地下工程以及其他市政公用设施的，应当采取保护措施，不得损害保护对象"]⟩
theorem rule_be9b879c95b4_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_be9b879c95b4_27 s xs = hit check_be9b879c95b4_27.mode ↔
      s = .yes ∧ xs.length = count check_be9b879c95b4_27 ∧ witness check_be9b879c95b4_27.mode ∈ xs :=
  hit_iff check_be9b879c95b4_27 s xs
example : tests check_be9b879c95b4_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
