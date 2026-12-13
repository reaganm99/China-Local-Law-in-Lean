import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十八条（节选）　（三）以发帖、回复、留言、弹幕、发送音视频等形式参与网络活动，
列明手段与对应事项核对
-/
def check_ca1911cce052_18 : Rule :=
  ⟨"（三）以", ["发帖", "回复", "留言", "弹幕", "发送音视频"], "形式", "参与网络活动"⟩
theorem rule_ca1911cce052_18 (e : Evidence) :
    review check_ca1911cce052_18 e = .listed ↔ matched check_ca1911cce052_18 e :=
  listed_iff check_ca1911cce052_18 e
example : tests check_ca1911cce052_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
