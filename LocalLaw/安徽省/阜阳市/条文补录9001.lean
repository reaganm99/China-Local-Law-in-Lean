import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十七条（节选）　（三）通过融资、合作、入股等方式，合理利用非物质文化遗产资源，
列明手段与对应事项核对
-/
def check_32ac79206290_17 : Rule :=
  ⟨"（三）通过", ["融资", "合作", "入股"], "方式", "合理利用非物质文化遗产资源"⟩
theorem rule_32ac79206290_17 (e : Evidence) :
    review check_32ac79206290_17 e = .listed ↔ matched check_32ac79206290_17 e :=
  listed_iff check_32ac79206290_17 e
example : tests check_32ac79206290_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
