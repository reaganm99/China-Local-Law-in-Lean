import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十六条（节选）　鼓励其他生产经营单位投保安全生产责任保险，突出事故预防功能。
单项政策用词核对
-/
def check_8329ec8dcfcf_56 : Rule :=
  ⟨"", "其他生产经营单位投保安全生产责任保险，突出事故预防功能", .encourage, none⟩
theorem rule_8329ec8dcfcf_56 (e : Evidence) (t : Term) :
    review check_8329ec8dcfcf_56 e t = .stated ↔
    e.applies check_8329ec8dcfcf_56 = .yes ∧ e.matchesTopic check_8329ec8dcfcf_56 = .yes ∧
    (t = check_8329ec8dcfcf_56.main ∨ check_8329ec8dcfcf_56.paired = some t) :=
  stated_iff check_8329ec8dcfcf_56 e t
example : tests check_8329ec8dcfcf_56 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十六条（节选）　鼓励、支持文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动。
两项政策用词核对
-/
def check_e5b7f3e671d2_26 : Rule :=
  ⟨"", "文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动", .encourage, (some .support)⟩
theorem rule_e5b7f3e671d2_26 (e : Evidence) (t : Term) :
    review check_e5b7f3e671d2_26 e t = .stated ↔
    e.applies check_e5b7f3e671d2_26 = .yes ∧ e.matchesTopic check_e5b7f3e671d2_26 = .yes ∧
    (t = check_e5b7f3e671d2_26.main ∨ check_e5b7f3e671d2_26.paired = some t) :=
  stated_iff check_e5b7f3e671d2_26 e t
example : tests check_e5b7f3e671d2_26 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
