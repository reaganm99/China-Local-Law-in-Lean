import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第九条（节选）　建设和运营城市轨道交通，应当注重环境保护，采取防噪声、防扬尘、防振动、防电磁辐射等措施，减少对周边环境的影响。
列明手段与对应事项核对
-/
def check_809b243de5be_9 : Rule :=
  ⟨"建设和运营城市轨道交通，应当注重环境保护，采取", ["防噪声", "防扬尘", "防振动", "防电磁辐射"], "措施", "减少对周边环境的影响"⟩
theorem rule_809b243de5be_9 (e : Evidence) :
    review check_809b243de5be_9 e = .listed ↔ matched check_809b243de5be_9 e :=
  listed_iff check_809b243de5be_9 e
example : tests check_809b243de5be_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
