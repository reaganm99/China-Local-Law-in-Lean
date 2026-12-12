import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十三条（节选）　鼓励新闻媒体、有资质的养犬行业协会或者动物保护组织和志愿者参与养犬宣传教育和监督活动，引导养犬人依法养犬、规范养犬、文明养犬。
单项政策用词核对
-/
def check_5432534a8641_33 : Rule :=
  ⟨"", "新闻媒体、有资质的养犬行业协会或者动物保护组织和志愿者参与养犬宣传教育和监督活动，引导养犬人依法养犬、规范养犬、文明养犬", .encourage, none⟩
theorem rule_5432534a8641_33 (e : Evidence) (t : Term) :
    review check_5432534a8641_33 e t = .stated ↔
    e.applies check_5432534a8641_33 = .yes ∧ e.matchesTopic check_5432534a8641_33 = .yes ∧
    (t = check_5432534a8641_33.main ∨ check_5432534a8641_33.paired = some t) :=
  stated_iff check_5432534a8641_33 e t
example : tests check_5432534a8641_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十条（节选）　鼓励房地产开发企业对居住建筑的建筑能效进行测评和标识。
单项政策用词核对
-/
def check_f8c9cf8043e2_10 : Rule :=
  ⟨"", "房地产开发企业对居住建筑的建筑能效进行测评和标识", .encourage, none⟩
theorem rule_f8c9cf8043e2_10 (e : Evidence) (t : Term) :
    review check_f8c9cf8043e2_10 e t = .stated ↔
    e.applies check_f8c9cf8043e2_10 = .yes ∧ e.matchesTopic check_f8c9cf8043e2_10 = .yes ∧
    (t = check_f8c9cf8043e2_10.main ∨ check_f8c9cf8043e2_10.paired = some t) :=
  stated_iff check_f8c9cf8043e2_10 e t
example : tests check_f8c9cf8043e2_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十条（节选）　鼓励和支持旅游志愿者无偿开展旅游咨询服务、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供公益服务。
两项政策用词核对
-/
def check_6749ea80942f_40 : Rule :=
  ⟨"", "旅游志愿者无偿开展旅游咨询服务、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供公益服务", .encourage, (some .support)⟩
theorem rule_6749ea80942f_40 (e : Evidence) (t : Term) :
    review check_6749ea80942f_40 e t = .stated ↔
    e.applies check_6749ea80942f_40 = .yes ∧ e.matchesTopic check_6749ea80942f_40 = .yes ∧
    (t = check_6749ea80942f_40.main ∨ check_6749ea80942f_40.paired = some t) :=
  stated_iff check_6749ea80942f_40 e t
example : tests check_6749ea80942f_40 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
