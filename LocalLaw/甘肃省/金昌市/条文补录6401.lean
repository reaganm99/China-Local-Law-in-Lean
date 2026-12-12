import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第四十四条（节选）　提倡错峰作业，减少对上下班交通影响。
单项政策用词核对
-/
def check_70b5883bd33c_44 : Rule :=
  ⟨"", "错峰作业，减少对上下班交通影响", .promote, none⟩
theorem rule_70b5883bd33c_44 (e : Evidence) (t : Term) :
    review check_70b5883bd33c_44 e t = .stated ↔
    e.applies check_70b5883bd33c_44 = .yes ∧ e.matchesTopic check_70b5883bd33c_44 = .yes ∧
    (t = check_70b5883bd33c_44.main ∨ check_70b5883bd33c_44.paired = some t) :=
  stated_iff check_70b5883bd33c_44 e t
example : tests check_70b5883bd33c_44 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十九条（节选）　鼓励志愿服务组织和志愿者参与生活垃圾分类投放的宣传、监督、引导、示范等，参与收集、运输、处理环节的监督。
单项政策用词核对
-/
def check_640436e9e365_29 : Rule :=
  ⟨"", "志愿服务组织和志愿者参与生活垃圾分类投放的宣传、监督、引导、示范等，参与收集、运输、处理环节的监督", .encourage, none⟩
theorem rule_640436e9e365_29 (e : Evidence) (t : Term) :
    review check_640436e9e365_29 e t = .stated ↔
    e.applies check_640436e9e365_29 = .yes ∧ e.matchesTopic check_640436e9e365_29 = .yes ∧
    (t = check_640436e9e365_29.main ∨ check_640436e9e365_29.paired = some t) :=
  stated_iff check_640436e9e365_29 e t
example : tests check_640436e9e365_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
