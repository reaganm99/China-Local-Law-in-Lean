import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十七条（节选）　支持本市其他有条件的地区复制推广桐乡市相关管理措施探索形成的经验做法。
单项政策用词核对
-/
def check_2a059e1b9798_17 : Rule :=
  ⟨"", "本市其他有条件的地区复制推广桐乡市相关管理措施探索形成的经验做法", .support, none⟩
theorem rule_2a059e1b9798_17 (e : Evidence) (t : Term) :
    review check_2a059e1b9798_17 e t = .stated ↔
    e.applies check_2a059e1b9798_17 = .yes ∧ e.matchesTopic check_2a059e1b9798_17 = .yes ∧
    (t = check_2a059e1b9798_17.main ∨ check_2a059e1b9798_17.paired = some t) :=
  stated_iff check_2a059e1b9798_17 e t
example : tests check_2a059e1b9798_17 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第六条（节选）　鼓励组建西塘古镇保护志愿者服务队伍，聘请专家、乡贤、原住居民、行业协会人员等担任监督员，引导公众参与古镇保护工作。
单项政策用词核对
-/
def check_91d68ef1e1d6_6 : Rule :=
  ⟨"", "组建西塘古镇保护志愿者服务队伍，聘请专家、乡贤、原住居民、行业协会人员等担任监督员，引导公众参与古镇保护工作", .encourage, none⟩
theorem rule_91d68ef1e1d6_6 (e : Evidence) (t : Term) :
    review check_91d68ef1e1d6_6 e t = .stated ↔
    e.applies check_91d68ef1e1d6_6 = .yes ∧ e.matchesTopic check_91d68ef1e1d6_6 = .yes ∧
    (t = check_91d68ef1e1d6_6.main ∨ check_91d68ef1e1d6_6.paired = some t) :=
  stated_iff check_91d68ef1e1d6_6 e t
example : tests check_91d68ef1e1d6_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
