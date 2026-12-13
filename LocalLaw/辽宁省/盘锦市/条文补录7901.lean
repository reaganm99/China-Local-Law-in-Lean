import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十三条（节选）　公共供水单位应当遵守下列规定:（一）加强供水设施的维护和管理,建立巡查制度,强化信息化管理,定期进行管网查漏,降低供水管网漏损率;（二）不得向未取得用水计划的非居民用水户供水;（三）建立健全供水统计制度,定期向城市节约用水管理部门报送取水、供水统计报表和非居民用水户的实际用水量。
逐项履行和适用性核对
-/
def check_53638b5fc022_23 : Rule :=
  ⟨"公共供水单位应当遵守下列规定:", .joint, "加强供水设施的维护和管理,建立巡查制度,强化信息化管理,定期进行管网查漏,降低供水管网漏损率", "不得向未取得用水计划的非居民用水户供水", ["建立健全供水统计制度,定期向城市节约用水管理部门报送取水、供水统计报表和非居民用水户的实际用水量"]⟩
theorem rule_53638b5fc022_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_53638b5fc022_23 s xs = hit check_53638b5fc022_23.mode ↔
      s = .yes ∧ xs.length = count check_53638b5fc022_23 ∧ witness check_53638b5fc022_23.mode ∈ xs :=
  hit_iff check_53638b5fc022_23 s xs
example : tests check_53638b5fc022_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
