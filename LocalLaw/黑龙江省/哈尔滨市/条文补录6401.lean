import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第九条（节选）　鼓励社会力量资助村民委员会对自觉遵守环境卫生行为规范的村民进行物质激励。
单项政策用词核对
-/
def check_88a5f9195744_9 : Rule :=
  ⟨"", "社会力量资助村民委员会对自觉遵守环境卫生行为规范的村民进行物质激励", .encourage, none⟩
theorem rule_88a5f9195744_9 (e : Evidence) (t : Term) :
    review check_88a5f9195744_9 e t = .stated ↔
    e.applies check_88a5f9195744_9 = .yes ∧ e.matchesTopic check_88a5f9195744_9 = .yes ∧
    (t = check_88a5f9195744_9.main ∨ check_88a5f9195744_9.paired = some t) :=
  stated_iff check_88a5f9195744_9 e t
example : tests check_88a5f9195744_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十一条（节选）　鼓励建立历史文化名城保护专业志愿者服务队伍，引导公众参与历史文化名城保护和宣传工作。
单项政策用词核对
-/
def check_826390397154_11 : Rule :=
  ⟨"", "建立历史文化名城保护专业志愿者服务队伍，引导公众参与历史文化名城保护和宣传工作", .encourage, none⟩
theorem rule_826390397154_11 (e : Evidence) (t : Term) :
    review check_826390397154_11 e t = .stated ↔
    e.applies check_826390397154_11 = .yes ∧ e.matchesTopic check_826390397154_11 = .yes ∧
    (t = check_826390397154_11.main ∨ check_826390397154_11.paired = some t) :=
  stated_iff check_826390397154_11 e t
example : tests check_826390397154_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
