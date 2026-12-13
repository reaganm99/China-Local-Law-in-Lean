import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第七条（节选）　村庄规划应当包括以下具体内容:（一）确定规划区范围，自然村落布局，村民聚居点布局和用地规模，住房选址、层数、色调与风格形态等规划要求;（二）保护自然风貌、民族风貌、历史风貌和人文风貌，坚持与自然相协调，以行政村或者自然村落为单元，培育建筑风貌和村庄特色；（三）统筹村庄住房布局，合理确定宅基地需求规模，划定宅基地用地范围；（四）村庄基础设施和公共服务设施等各项建设的用地布局、建设要求;（五）对耕地等自然资源和历史文化遗产保护、防灾减灾等作出具体安排。
逐项履行和适用性核对
-/
def check_b4ed4de3f226_7 : Rule :=
  ⟨"村庄规划应当包括以下具体内容:", .joint, "确定规划区范围，自然村落布局，村民聚居点布局和用地规模，住房选址、层数、色调与风格形态等规划要求", "保护自然风貌、民族风貌、历史风貌和人文风貌，坚持与自然相协调，以行政村或者自然村落为单元，培育建筑风貌和村庄特色", ["统筹村庄住房布局，合理确定宅基地需求规模，划定宅基地用地范围",
   "村庄基础设施和公共服务设施等各项建设的用地布局、建设要求",
   "对耕地等自然资源和历史文化遗产保护、防灾减灾等作出具体安排"]⟩
theorem rule_b4ed4de3f226_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b4ed4de3f226_7 s xs = hit check_b4ed4de3f226_7.mode ↔
      s = .yes ∧ xs.length = count check_b4ed4de3f226_7 ∧ witness check_b4ed4de3f226_7.mode ∈ xs :=
  hit_iff check_b4ed4de3f226_7 s xs
example : tests check_b4ed4de3f226_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
