import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十二条（节选）　鼓励单位和个人对芙蓉镇历史文化名镇物质文化遗产、非物质文化遗产和自然遗产进行科学研究、展示利用、旅游开发，实现其历史文化价值、科学艺术价值、社会经济价值。
单项政策用词核对
-/
def check_b671976286e9_12 : Rule :=
  ⟨"", "单位和个人对芙蓉镇历史文化名镇物质文化遗产、非物质文化遗产和自然遗产进行科学研究、展示利用、旅游开发，实现其历史文化价值、科学艺术价值、社会经济价值", .encourage, none⟩
theorem rule_b671976286e9_12 (e : Evidence) (t : Term) :
    review check_b671976286e9_12 e t = .stated ↔
    e.applies check_b671976286e9_12 = .yes ∧ e.matchesTopic check_b671976286e9_12 = .yes ∧
    (t = check_b671976286e9_12.main ∨ check_b671976286e9_12.paired = some t) :=
  stated_iff check_b671976286e9_12 e t
example : tests check_b671976286e9_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
