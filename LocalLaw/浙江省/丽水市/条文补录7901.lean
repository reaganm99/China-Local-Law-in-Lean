import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第二十四条（节选）　具有下列情形之一的业主委员会委员职务自行终止，由业主委员会确认并予以公告：（一）不再是本物业管理区域的业主的；（二）丧失民事行为能力的；（三）以书面形式向业主大会或者业主委员会提出辞职之日起满一个月的；（四）法律、法规和管理规约规定的其他情形。
择一事由和适用性核对
-/
def check_515ba591fc22_24 : Rule :=
  ⟨"具有下列情形之一的业主委员会委员职务自行终止，由业主委员会确认并予以公告：", .trigger, "不再是本物业管理区域的业主的", "丧失民事行为能力的", ["以书面形式向业主大会或者业主委员会提出辞职之日起满一个月的",
   "法律、法规和管理规约规定的其他情形"]⟩
theorem rule_515ba591fc22_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_515ba591fc22_24 s xs = hit check_515ba591fc22_24.mode ↔
      s = .yes ∧ xs.length = count check_515ba591fc22_24 ∧ witness check_515ba591fc22_24.mode ∈ xs :=
  hit_iff check_515ba591fc22_24 s xs
example : tests check_515ba591fc22_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
