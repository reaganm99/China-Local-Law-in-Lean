import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十三条（节选）　鼓励村（居）民委员会、业主委员会、行业协会按照规定程序将文明行为相关内容纳入村规民约、居民公约、管理规约和行业协会章程，引导成员共同遵守。
单项政策用词核对
-/
def check_25db63ff0069_23 : Rule :=
  ⟨"", "村（居）民委员会、业主委员会、行业协会按照规定程序将文明行为相关内容纳入村规民约、居民公约、管理规约和行业协会章程，引导成员共同遵守", .encourage, none⟩
theorem rule_25db63ff0069_23 (e : Evidence) (t : Term) :
    review check_25db63ff0069_23 e t = .stated ↔
    e.applies check_25db63ff0069_23 = .yes ∧ e.matchesTopic check_25db63ff0069_23 = .yes ∧
    (t = check_25db63ff0069_23.main ∨ check_25db63ff0069_23.paired = some t) :=
  stated_iff check_25db63ff0069_23 e t
example : tests check_25db63ff0069_23 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
