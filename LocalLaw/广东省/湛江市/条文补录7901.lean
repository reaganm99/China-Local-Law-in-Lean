import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第十七条（节选）　在历史建筑的建设控制地带内进行新建、扩建、改建活动的，应当符合保护规划要求，并遵守下列规定：（一）在高度、体量、立面、色彩等方面与核心保护范围内的传统格局和历史风貌相协调；（二）不得破坏历史环境要素和景观特征；（三）不得危及核心保护范围内的建筑安全。
逐项履行和适用性核对
-/
def check_80df0ed8ef3c_17 : Rule :=
  ⟨"在历史建筑的建设控制地带内进行新建、扩建、改建活动的，应当符合保护规划要求，并遵守下列规定：", .joint, "在高度、体量、立面、色彩等方面与核心保护范围内的传统格局和历史风貌相协调", "不得破坏历史环境要素和景观特征", ["不得危及核心保护范围内的建筑安全"]⟩
theorem rule_80df0ed8ef3c_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_80df0ed8ef3c_17 s xs = hit check_80df0ed8ef3c_17.mode ↔
      s = .yes ∧ xs.length = count check_80df0ed8ef3c_17 ∧ witness check_80df0ed8ef3c_17.mode ∈ xs :=
  hit_iff check_80df0ed8ef3c_17 s xs
example : tests check_80df0ed8ef3c_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
