import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十三条（节选）　在历史文化街区、历史建筑的建设控制地带内进行新建、改建、扩建活动的，应当符合保护规划要求，并遵守下列规定：（一）在高度、体量、立面、色彩等方面与核心保护范围内的传统格局和历史风貌相协调；（二）不得破坏历史环境要素和景观特征；（三）不得危及核心保护范围内的建筑安全。
逐项履行和适用性核对
-/
def check_635bac02ae35_23 : Rule :=
  ⟨"在历史文化街区、历史建筑的建设控制地带内进行新建、改建、扩建活动的，应当符合保护规划要求，并遵守下列规定：", .joint, "在高度、体量、立面、色彩等方面与核心保护范围内的传统格局和历史风貌相协调", "不得破坏历史环境要素和景观特征", ["不得危及核心保护范围内的建筑安全"]⟩
theorem rule_635bac02ae35_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_635bac02ae35_23 s xs = hit check_635bac02ae35_23.mode ↔
      s = .yes ∧ xs.length = count check_635bac02ae35_23 ∧ witness check_635bac02ae35_23.mode ∈ xs :=
  hit_iff check_635bac02ae35_23 s xs
example : tests check_635bac02ae35_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
