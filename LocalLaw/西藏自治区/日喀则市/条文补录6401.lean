import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十八条（节选）　鼓励商业网站与相关专业网站设立网络销售平台，帮助推介传统工艺产品；
单项政策用词核对
-/
def check_42c965811658_28 : Rule :=
  ⟨"", "商业网站与相关专业网站设立网络销售平台，帮助推介传统工艺产品", .encourage, none⟩
theorem rule_42c965811658_28 (e : Evidence) (t : Term) :
    review check_42c965811658_28 e t = .stated ↔
    e.applies check_42c965811658_28 = .yes ∧ e.matchesTopic check_42c965811658_28 = .yes ∧
    (t = check_42c965811658_28.main ∨ check_42c965811658_28.paired = some t) :=
  stated_iff check_42c965811658_28 e t
example : tests check_42c965811658_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
