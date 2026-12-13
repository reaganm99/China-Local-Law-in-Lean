import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第三十一条（节选）　鼓励、引导和支持符合条件的文化和旅游企业或者重大旅游项目通过申报发行企业债券、公司债券等渠道开展直接融资，
列明手段与对应事项核对
-/
def check_7fd1e2458ee1_31 : Rule :=
  ⟨"鼓励、引导和支持符合条件的文化和旅游企业或者重大旅游项目通过", ["申报发行企业债券", "公司债券"], "渠道", "开展直接融资"⟩
theorem rule_7fd1e2458ee1_31 (e : Evidence) :
    review check_7fd1e2458ee1_31 e = .listed ↔ matched check_7fd1e2458ee1_31 e :=
  listed_iff check_7fd1e2458ee1_31 e
example : tests check_7fd1e2458ee1_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
