import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十七条（节选）　鼓励具备相应资金、技术、人员、设备的单位和个人兴办城市市容和环境卫生作业服务企业，引导社会资本参与环境卫生设施的建设和经营。
单项政策用词核对
-/
def check_b29cbe1416e3_47 : Rule :=
  ⟨"", "具备相应资金、技术、人员、设备的单位和个人兴办城市市容和环境卫生作业服务企业，引导社会资本参与环境卫生设施的建设和经营", .encourage, none⟩
theorem rule_b29cbe1416e3_47 (e : Evidence) (t : Term) :
    review check_b29cbe1416e3_47 e t = .stated ↔
    e.applies check_b29cbe1416e3_47 = .yes ∧ e.matchesTopic check_b29cbe1416e3_47 = .yes ∧
    (t = check_b29cbe1416e3_47.main ∨ check_b29cbe1416e3_47.paired = some t) :=
  stated_iff check_b29cbe1416e3_47 e t
example : tests check_b29cbe1416e3_47 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
