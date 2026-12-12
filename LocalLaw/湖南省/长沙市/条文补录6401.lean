import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第十五条（节选）　支持工程机械行业协会、高校院所、职业学校（含技工学校）、企业等加强对行业发展趋势和重点、难点问题的研究，提出建议和意见，引导工程机械产业可持续发展。
单项政策用词核对
-/
def check_7b42d3e9c05b_15 : Rule :=
  ⟨"", "工程机械行业协会、高校院所、职业学校（含技工学校）、企业等加强对行业发展趋势和重点、难点问题的研究，提出建议和意见，引导工程机械产业可持续发展", .support, none⟩
theorem rule_7b42d3e9c05b_15 (e : Evidence) (t : Term) :
    review check_7b42d3e9c05b_15 e t = .stated ↔
    e.applies check_7b42d3e9c05b_15 = .yes ∧ e.matchesTopic check_7b42d3e9c05b_15 = .yes ∧
    (t = check_7b42d3e9c05b_15.main ∨ check_7b42d3e9c05b_15.paired = some t) :=
  stated_iff check_7b42d3e9c05b_15 e t
example : tests check_7b42d3e9c05b_15 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十条（节选）　提倡单位或者个人认养公共绿地、古树名木。
单项政策用词核对
-/
def check_936d43f730bf_20 : Rule :=
  ⟨"", "单位或者个人认养公共绿地、古树名木", .promote, none⟩
theorem rule_936d43f730bf_20 (e : Evidence) (t : Term) :
    review check_936d43f730bf_20 e t = .stated ↔
    e.applies check_936d43f730bf_20 = .yes ∧ e.matchesTopic check_936d43f730bf_20 = .yes ∧
    (t = check_936d43f730bf_20.main ∨ check_936d43f730bf_20.paired = some t) :=
  stated_iff check_936d43f730bf_20 e t
example : tests check_936d43f730bf_20 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十六条（节选）　提倡和鼓励以不占土地或者少占土地的方式安葬骨灰。
两项政策用词核对
-/
def check_7017398b2769_26 : Rule :=
  ⟨"", "以不占土地或者少占土地的方式安葬骨灰", .promote, (some .encourage)⟩
theorem rule_7017398b2769_26 (e : Evidence) (t : Term) :
    review check_7017398b2769_26 e t = .stated ↔
    e.applies check_7017398b2769_26 = .yes ∧ e.matchesTopic check_7017398b2769_26 = .yes ∧
    (t = check_7017398b2769_26.main ∨ check_7017398b2769_26.paired = some t) :=
  stated_iff check_7017398b2769_26 e t
example : tests check_7017398b2769_26 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
