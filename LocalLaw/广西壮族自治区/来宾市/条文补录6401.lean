import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十条（节选）　鼓励和支持建设单位、产权人委托城市公共供水企业统一负责城市二次供水设施的建设、改造，合理布置城市二次供水设施，促进节能降耗。
两项政策用词核对
-/
def check_e378c312b932_10 : Rule :=
  ⟨"", "建设单位、产权人委托城市公共供水企业统一负责城市二次供水设施的建设、改造，合理布置城市二次供水设施，促进节能降耗", .encourage, (some .support)⟩
theorem rule_e378c312b932_10 (e : Evidence) (t : Term) :
    review check_e378c312b932_10 e t = .stated ↔
    e.applies check_e378c312b932_10 = .yes ∧ e.matchesTopic check_e378c312b932_10 = .yes ∧
    (t = check_e378c312b932_10.main ∨ check_e378c312b932_10.paired = some t) :=
  stated_iff check_e378c312b932_10 e t
example : tests check_e378c312b932_10 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十九条（节选）　鼓励高层住宅小区的物业服务企业、其他管理人根据需要建立微型消防站。
单项政策用词核对
-/
def check_414f7201db68_19 : Rule :=
  ⟨"", "高层住宅小区的物业服务企业、其他管理人根据需要建立微型消防站", .encourage, none⟩
theorem rule_414f7201db68_19 (e : Evidence) (t : Term) :
    review check_414f7201db68_19 e t = .stated ↔
    e.applies check_414f7201db68_19 = .yes ∧ e.matchesTopic check_414f7201db68_19 = .yes ∧
    (t = check_414f7201db68_19.main ∨ check_414f7201db68_19.paired = some t) :=
  stated_iff check_414f7201db68_19 e t
example : tests check_414f7201db68_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
