import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第九条（节选）　本市畅通人民建议征集渠道，保障建议人通过书信、电话、电子邮件、互联网媒体等形式提出建议。
列明手段与对应事项核对
-/
def check_0235666387e4_9 : Rule :=
  ⟨"本市畅通人民建议征集渠道，保障建议人通过", ["书信", "电话", "电子邮件", "互联网媒体"], "形式", "提出建议"⟩
theorem rule_0235666387e4_9 (e : Evidence) :
    review check_0235666387e4_9 e = .listed ↔ matched check_0235666387e4_9 e :=
  listed_iff check_0235666387e4_9 e
example : tests check_0235666387e4_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十五条（节选）　本市探索创建优化营商环境法治宣传新模式，采取以案释法、场景互动等方式提升法治宣传效能。
列明手段与对应事项核对
-/
def check_9f983cac7d49_95 : Rule :=
  ⟨"本市探索创建优化营商环境法治宣传新模式，采取", ["以案释法", "场景互动"], "方式", "提升法治宣传效能"⟩
theorem rule_9f983cac7d49_95 (e : Evidence) :
    review check_9f983cac7d49_95 e = .listed ↔ matched check_9f983cac7d49_95 e :=
  listed_iff check_9f983cac7d49_95 e
example : tests check_9f983cac7d49_95 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
