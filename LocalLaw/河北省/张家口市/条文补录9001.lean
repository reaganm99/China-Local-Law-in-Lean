import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十四条（节选）　取用地下水的单位和个人，应当厉行节约用水，使用先进节水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，降低用水消耗。
列明手段与对应事项核对
-/
def check_cbef9b900c60_14 : Rule :=
  ⟨"取用地下水的单位和个人，应当厉行节约用水，使用先进节水技术、工艺和设备，采取", ["循环用水", "综合利用及废水处理回用"], "措施", "降低用水消耗"⟩
theorem rule_cbef9b900c60_14 (e : Evidence) :
    review check_cbef9b900c60_14 e = .listed ↔ matched check_cbef9b900c60_14 e :=
  listed_iff check_cbef9b900c60_14 e
example : tests check_cbef9b900c60_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
