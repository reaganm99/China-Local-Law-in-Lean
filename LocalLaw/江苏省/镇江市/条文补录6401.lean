import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十五条（节选）　鼓励通过政策引导、资金资助、简化手续等方式，促进对历史建筑、传统风貌建筑的合理利用。
单项政策用词核对
-/
def check_cb9e1d1b3a21_35 : Rule :=
  ⟨"", "通过政策引导、资金资助、简化手续等方式，促进对历史建筑、传统风貌建筑的合理利用", .encourage, none⟩
theorem rule_cb9e1d1b3a21_35 (e : Evidence) (t : Term) :
    review check_cb9e1d1b3a21_35 e t = .stated ↔
    e.applies check_cb9e1d1b3a21_35 = .yes ∧ e.matchesTopic check_cb9e1d1b3a21_35 = .yes ∧
    (t = check_cb9e1d1b3a21_35.main ∨ check_cb9e1d1b3a21_35.paired = some t) :=
  stated_iff check_cb9e1d1b3a21_35 e t
example : tests check_cb9e1d1b3a21_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十六条（节选）　鼓励机关、团体、企业事业单位将符合条件的历史建筑、传统风貌建筑等作为公共场所向社会开放。
单项政策用词核对
-/
def check_cb9e1d1b3a21_36 : Rule :=
  ⟨"", "机关、团体、企业事业单位将符合条件的历史建筑、传统风貌建筑等作为公共场所向社会开放", .encourage, none⟩
theorem rule_cb9e1d1b3a21_36 (e : Evidence) (t : Term) :
    review check_cb9e1d1b3a21_36 e t = .stated ↔
    e.applies check_cb9e1d1b3a21_36 = .yes ∧ e.matchesTopic check_cb9e1d1b3a21_36 = .yes ∧
    (t = check_cb9e1d1b3a21_36.main ∨ check_cb9e1d1b3a21_36.paired = some t) :=
  stated_iff check_cb9e1d1b3a21_36 e t
example : tests check_cb9e1d1b3a21_36 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
