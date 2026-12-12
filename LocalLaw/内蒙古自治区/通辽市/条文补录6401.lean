import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十一条（节选）　鼓励对初期雨水进行集中收集与处理，加强对初期雨水的排放调控，减少初期雨水对受纳水体的污染。
单项政策用词核对
-/
def check_b81ffa0b4bf9_21 : Rule :=
  ⟨"", "对初期雨水进行集中收集与处理，加强对初期雨水的排放调控，减少初期雨水对受纳水体的污染", .encourage, none⟩
theorem rule_b81ffa0b4bf9_21 (e : Evidence) (t : Term) :
    review check_b81ffa0b4bf9_21 e t = .stated ↔
    e.applies check_b81ffa0b4bf9_21 = .yes ∧ e.matchesTopic check_b81ffa0b4bf9_21 = .yes ∧
    (t = check_b81ffa0b4bf9_21.main ∨ check_b81ffa0b4bf9_21.paired = some t) :=
  stated_iff check_b81ffa0b4bf9_21 e t
example : tests check_b81ffa0b4bf9_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
