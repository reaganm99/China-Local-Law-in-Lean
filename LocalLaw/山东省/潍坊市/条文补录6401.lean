import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十八条（节选）　倡导绿色出行。
单项政策用词核对
-/
def check_141d49870ee7_18 : Rule :=
  ⟨"", "绿色出行", .advocate, none⟩
theorem rule_141d49870ee7_18 (e : Evidence) (t : Term) :
    review check_141d49870ee7_18 e t = .stated ↔
    e.applies check_141d49870ee7_18 = .yes ∧ e.matchesTopic check_141d49870ee7_18 = .yes ∧
    (t = check_141d49870ee7_18.main ∨ check_141d49870ee7_18.paired = some t) :=
  stated_iff check_141d49870ee7_18 e t
example : tests check_141d49870ee7_18 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十一条（节选）　鼓励运行和维护管理单位利用数字化、智慧化手段加强对海绵城市设施和监测设施的运行和维护。
单项政策用词核对
-/
def check_4d56495935c9_21 : Rule :=
  ⟨"", "运行和维护管理单位利用数字化、智慧化手段加强对海绵城市设施和监测设施的运行和维护", .encourage, none⟩
theorem rule_4d56495935c9_21 (e : Evidence) (t : Term) :
    review check_4d56495935c9_21 e t = .stated ↔
    e.applies check_4d56495935c9_21 = .yes ∧ e.matchesTopic check_4d56495935c9_21 = .yes ∧
    (t = check_4d56495935c9_21.main ∨ check_4d56495935c9_21.paired = some t) :=
  stated_iff check_4d56495935c9_21 e t
example : tests check_4d56495935c9_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
