import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第二十一条（节选）　探索通过股权激励、收益分成和佣金提取等方式合法取得收益。
列明手段与对应事项核对
-/
def check_efe234ed0d7d_21 : Rule :=
  ⟨"探索通过", ["股权激励", "收益分成和佣金提取"], "方式", "合法取得收益"⟩
theorem rule_efe234ed0d7d_21 (e : Evidence) :
    review check_efe234ed0d7d_21 e = .listed ↔ matched check_efe234ed0d7d_21 e :=
  listed_iff check_efe234ed0d7d_21 e
example : tests check_efe234ed0d7d_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
