import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十四条（节选）　市、县（区）人民政府文化旅游主管部门和其他有关部门应当利用新兴媒体，运用现代科技手段，以静态展览、动态展示、活态展演、互动体验等方式，开展河湟文化宣传活动，
列明手段与对应事项核对
-/
def check_1d37096abfea_34 : Rule :=
  ⟨"市、县（区）人民政府文化旅游主管部门和其他有关部门应当利用新兴媒体，运用现代科技手段，以", ["静态展览", "动态展示", "活态展演", "互动体验"], "方式", "开展河湟文化宣传活动"⟩
theorem rule_1d37096abfea_34 (e : Evidence) :
    review check_1d37096abfea_34 e = .listed ↔ matched check_1d37096abfea_34 e :=
  listed_iff check_1d37096abfea_34 e
example : tests check_1d37096abfea_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
