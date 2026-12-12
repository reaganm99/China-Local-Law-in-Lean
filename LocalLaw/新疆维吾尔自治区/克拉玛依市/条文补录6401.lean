import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十八条（节选）　鼓励自然人、法人和非法人组织在开展市场交易、企业管理、行业自律、金融服务、社会公益等活动中查询相关信用信息和使用信用报告等信用产品。
单项政策用词核对
-/
def check_7d8aeb5944ad_28 : Rule :=
  ⟨"", "自然人、法人和非法人组织在开展市场交易、企业管理、行业自律、金融服务、社会公益等活动中查询相关信用信息和使用信用报告等信用产品", .encourage, none⟩
theorem rule_7d8aeb5944ad_28 (e : Evidence) (t : Term) :
    review check_7d8aeb5944ad_28 e t = .stated ↔
    e.applies check_7d8aeb5944ad_28 = .yes ∧ e.matchesTopic check_7d8aeb5944ad_28 = .yes ∧
    (t = check_7d8aeb5944ad_28.main ∨ check_7d8aeb5944ad_28.paired = some t) :=
  stated_iff check_7d8aeb5944ad_28 e t
example : tests check_7d8aeb5944ad_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
