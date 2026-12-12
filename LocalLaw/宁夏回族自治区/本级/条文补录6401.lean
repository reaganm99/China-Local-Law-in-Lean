import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十条（节选）　鼓励、支持公民、法人和其他组织通过捐赠财产、设立项目、提供服务等方式自愿开展慈善帮扶活动，引导慈善组织加大社会救助方面支出，创新慈善帮扶形式。
两项政策用词核对
-/
def check_719fa6e5c2d3_60 : Rule :=
  ⟨"", "公民、法人和其他组织通过捐赠财产、设立项目、提供服务等方式自愿开展慈善帮扶活动，引导慈善组织加大社会救助方面支出，创新慈善帮扶形式", .encourage, (some .support)⟩
theorem rule_719fa6e5c2d3_60 (e : Evidence) (t : Term) :
    review check_719fa6e5c2d3_60 e t = .stated ↔
    e.applies check_719fa6e5c2d3_60 = .yes ∧ e.matchesTopic check_719fa6e5c2d3_60 = .yes ∧
    (t = check_719fa6e5c2d3_60.main ∨ check_719fa6e5c2d3_60.paired = some t) :=
  stated_iff check_719fa6e5c2d3_60 e t
example : tests check_719fa6e5c2d3_60 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
