import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十二条（节选）　支持民营企业参与全面加强基础设施建设，引导民营资本参与新型城镇化、交通水利等重大工程和补短板领域建设。
单项政策用词核对
-/
def check_2def7840c361_12 : Rule :=
  ⟨"", "民营企业参与全面加强基础设施建设，引导民营资本参与新型城镇化、交通水利等重大工程和补短板领域建设", .support, none⟩
theorem rule_2def7840c361_12 (e : Evidence) (t : Term) :
    review check_2def7840c361_12 e t = .stated ↔
    e.applies check_2def7840c361_12 = .yes ∧ e.matchesTopic check_2def7840c361_12 = .yes ∧
    (t = check_2def7840c361_12.main ∨ check_2def7840c361_12.paired = some t) :=
  stated_iff check_2def7840c361_12 e t
example : tests check_2def7840c361_12 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第九条（节选）　鼓励和支持志愿者、志愿服务组织参与轨道交通宣传、服务和管理等活动。
两项政策用词核对
-/
def check_512384e65fdf_9 : Rule :=
  ⟨"", "志愿者、志愿服务组织参与轨道交通宣传、服务和管理等活动", .encourage, (some .support)⟩
theorem rule_512384e65fdf_9 (e : Evidence) (t : Term) :
    review check_512384e65fdf_9 e t = .stated ↔
    e.applies check_512384e65fdf_9 = .yes ∧ e.matchesTopic check_512384e65fdf_9 = .yes ∧
    (t = check_512384e65fdf_9.main ∨ check_512384e65fdf_9.paired = some t) :=
  stated_iff check_512384e65fdf_9 e t
example : tests check_512384e65fdf_9 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
