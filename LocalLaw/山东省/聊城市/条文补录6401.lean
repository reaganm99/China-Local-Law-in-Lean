import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十九条（节选）　鼓励中小学校推广使用中小学生交通安全校服或者在校服规定位置增印反光警示条等安全标识。
单项政策用词核对
-/
def check_c558358b5288_59 : Rule :=
  ⟨"", "中小学校推广使用中小学生交通安全校服或者在校服规定位置增印反光警示条等安全标识", .encourage, none⟩
theorem rule_c558358b5288_59 (e : Evidence) (t : Term) :
    review check_c558358b5288_59 e t = .stated ↔
    e.applies check_c558358b5288_59 = .yes ∧ e.matchesTopic check_c558358b5288_59 = .yes ∧
    (t = check_c558358b5288_59.main ∨ check_c558358b5288_59.paired = some t) :=
  stated_iff check_c558358b5288_59 e t
example : tests check_c558358b5288_59 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
