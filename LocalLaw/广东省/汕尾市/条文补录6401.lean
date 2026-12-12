import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第九条（节选）　提倡和鼓励居（村）民委员会组织居（村）民制定维护市容和环境卫生的居民公约（村规民约），动员居（村）民积极参加市容和环境卫生维护工作，共创整洁、优美、文明的生活环境。
两项政策用词核对
-/
def check_54e14f82404f_9 : Rule :=
  ⟨"", "居（村）民委员会组织居（村）民制定维护市容和环境卫生的居民公约（村规民约），动员居（村）民积极参加市容和环境卫生维护工作，共创整洁、优美、文明的生活环境", .promote, (some .encourage)⟩
theorem rule_54e14f82404f_9 (e : Evidence) (t : Term) :
    review check_54e14f82404f_9 e t = .stated ↔
    e.applies check_54e14f82404f_9 = .yes ∧ e.matchesTopic check_54e14f82404f_9 = .yes ∧
    (t = check_54e14f82404f_9.main ∨ check_54e14f82404f_9.paired = some t) :=
  stated_iff check_54e14f82404f_9 e t
example : tests check_54e14f82404f_9 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第二十九条（节选）　鼓励村民委员会、居民委员会、业主委员会、行业协会按照规定程序将文明行为相关内容纳入村规民约、居民公约、管理规约和行业协会章程，引导成员共同遵守。
单项政策用词核对
-/
def check_91b5f1221b2f_29 : Rule :=
  ⟨"", "村民委员会、居民委员会、业主委员会、行业协会按照规定程序将文明行为相关内容纳入村规民约、居民公约、管理规约和行业协会章程，引导成员共同遵守", .encourage, none⟩
theorem rule_91b5f1221b2f_29 (e : Evidence) (t : Term) :
    review check_91b5f1221b2f_29 e t = .stated ↔
    e.applies check_91b5f1221b2f_29 = .yes ∧ e.matchesTopic check_91b5f1221b2f_29 = .yes ∧
    (t = check_91b5f1221b2f_29.main ∨ check_91b5f1221b2f_29.paired = some t) :=
  stated_iff check_91b5f1221b2f_29 e t
example : tests check_91b5f1221b2f_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
