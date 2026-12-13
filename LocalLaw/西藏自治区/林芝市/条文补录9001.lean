import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四十三条（节选）　（六）采用拍照、录音、录像等方式记录执法过程；
列明手段与对应事项核对
-/
def check_c6fdfacb15a4_43 : Rule :=
  ⟨"（六）采用", ["拍照", "录音", "录像"], "方式", "记录执法过程"⟩
theorem rule_c6fdfacb15a4_43 (e : Evidence) :
    review check_c6fdfacb15a4_43 e = .listed ↔ matched check_c6fdfacb15a4_43 e :=
  listed_iff check_c6fdfacb15a4_43 e
example : tests check_c6fdfacb15a4_43 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
