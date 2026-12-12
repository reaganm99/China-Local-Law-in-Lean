import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十一条（节选）　提倡在扶贫济困、帮残助老、支教助学、卫生服务、环境保护、文体服务、科技推广、法制宣传、法律援助、抢险救灾、社区服务、大型社会活动等社会公益事业方面开展志愿服务活动。
单项政策用词核对
-/
def check_194f17f0e88d_21 : Rule :=
  ⟨"", "在扶贫济困、帮残助老、支教助学、卫生服务、环境保护、文体服务、科技推广、法制宣传、法律援助、抢险救灾、社区服务、大型社会活动等社会公益事业方面开展志愿服务活动", .promote, none⟩
theorem rule_194f17f0e88d_21 (e : Evidence) (t : Term) :
    review check_194f17f0e88d_21 e t = .stated ↔
    e.applies check_194f17f0e88d_21 = .yes ∧ e.matchesTopic check_194f17f0e88d_21 = .yes ∧
    (t = check_194f17f0e88d_21.main ∨ check_194f17f0e88d_21.paired = some t) :=
  stated_iff check_194f17f0e88d_21 e t
example : tests check_194f17f0e88d_21 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十二条（节选）　鼓励有关部门、企业事业单位在同等条件下优先录用、聘用志愿服务表现突出的志愿者。
单项政策用词核对
-/
def check_194f17f0e88d_32 : Rule :=
  ⟨"", "有关部门、企业事业单位在同等条件下优先录用、聘用志愿服务表现突出的志愿者", .encourage, none⟩
theorem rule_194f17f0e88d_32 (e : Evidence) (t : Term) :
    review check_194f17f0e88d_32 e t = .stated ↔
    e.applies check_194f17f0e88d_32 = .yes ∧ e.matchesTopic check_194f17f0e88d_32 = .yes ∧
    (t = check_194f17f0e88d_32.main ∨ check_194f17f0e88d_32.paired = some t) :=
  stated_iff check_194f17f0e88d_32 e t
example : tests check_194f17f0e88d_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
