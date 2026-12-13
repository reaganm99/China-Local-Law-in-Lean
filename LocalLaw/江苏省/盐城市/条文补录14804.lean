import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十条（节选）　鼓励、支持组织和个人以志愿服务、捐赠等形式参与黄海湿地保护。
列明手段与对应事项核对
-/
def check_621d53efe274_10 : Rule :=
  ⟨"鼓励、支持组织和个人以", ["志愿服务", "捐赠"], "形式", "参与黄海湿地保护"⟩
theorem rule_621d53efe274_10 (e : Evidence) :
    review check_621d53efe274_10 e = .listed ↔ matched check_621d53efe274_10 e :=
  listed_iff check_621d53efe274_10 e
example : tests check_621d53efe274_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
