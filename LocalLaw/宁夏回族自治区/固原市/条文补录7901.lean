import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十六条（节选）　公民应当秉承积极健康向上的理念，遵守下列规定：（一）弘扬劳动精神、奋斗精神、奉献精神、创造精神、勤俭节约精神，克服“等靠要”思想；（二）自觉履行约定和法定义务，不弄虚作假、失信失约；（三）保护传统村落、历史建筑和民俗文化，积极参加健康有益的群众性文化体育、节日民俗活动；（四）不贩毒吸毒，不参与赌博、不为赌博提供条件，不参与色情以及其他低俗活动，不侵犯他人隐私和自由。
逐项履行和适用性核对
-/
def check_52b903b3ab1c_16 : Rule :=
  ⟨"公民应当秉承积极健康向上的理念，遵守下列规定：", .joint, "弘扬劳动精神、奋斗精神、奉献精神、创造精神、勤俭节约精神，克服“等靠要”思想", "自觉履行约定和法定义务，不弄虚作假、失信失约", ["保护传统村落、历史建筑和民俗文化，积极参加健康有益的群众性文化体育、节日民俗活动",
   "不贩毒吸毒，不参与赌博、不为赌博提供条件，不参与色情以及其他低俗活动，不侵犯他人隐私和自由"]⟩
theorem rule_52b903b3ab1c_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_52b903b3ab1c_16 s xs = hit check_52b903b3ab1c_16.mode ↔
      s = .yes ∧ xs.length = count check_52b903b3ab1c_16 ∧ witness check_52b903b3ab1c_16.mode ∈ xs :=
  hit_iff check_52b903b3ab1c_16 s xs
example : tests check_52b903b3ab1c_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
