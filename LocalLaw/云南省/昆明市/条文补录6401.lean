import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十八条（节选）　支持养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务。
单项政策用词核对
-/
def check_314241a8136c_18 : Rule :=
  ⟨"", "养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务", .support, none⟩
theorem rule_314241a8136c_18 (e : Evidence) (t : Term) :
    review check_314241a8136c_18 e t = .stated ↔
    e.applies check_314241a8136c_18 = .yes ∧ e.matchesTopic check_314241a8136c_18 = .yes ∧
    (t = check_314241a8136c_18.main ∨ check_314241a8136c_18.paired = some t) :=
  stated_iff check_314241a8136c_18 e t
example : tests check_314241a8136c_18 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第八条（节选）　鼓励和支持高等院校、科研院所、企业等开展大气污染防治方面的科学技术研究，推广应用先进的大气污染防治技术和装备。
两项政策用词核对
-/
def check_2de1d706e95b_8 : Rule :=
  ⟨"", "高等院校、科研院所、企业等开展大气污染防治方面的科学技术研究，推广应用先进的大气污染防治技术和装备", .encourage, (some .support)⟩
theorem rule_2de1d706e95b_8 (e : Evidence) (t : Term) :
    review check_2de1d706e95b_8 e t = .stated ↔
    e.applies check_2de1d706e95b_8 = .yes ∧ e.matchesTopic check_2de1d706e95b_8 = .yes ∧
    (t = check_2de1d706e95b_8.main ∨ check_2de1d706e95b_8.paired = some t) :=
  stated_iff check_2de1d706e95b_8 e t
example : tests check_2de1d706e95b_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第七条（节选）　提倡和鼓励具备志愿服务条件的公民参加志愿服务活动。
两项政策用词核对
-/
def check_1c29325dfb70_7 : Rule :=
  ⟨"", "具备志愿服务条件的公民参加志愿服务活动", .promote, (some .encourage)⟩
theorem rule_1c29325dfb70_7 (e : Evidence) (t : Term) :
    review check_1c29325dfb70_7 e t = .stated ↔
    e.applies check_1c29325dfb70_7 = .yes ∧ e.matchesTopic check_1c29325dfb70_7 = .yes ∧
    (t = check_1c29325dfb70_7.main ∨ check_1c29325dfb70_7.paired = some t) :=
  stated_iff check_1c29325dfb70_7 e t
example : tests check_1c29325dfb70_7 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十七条（节选）　鼓励单位和个人向志愿服务活动进行捐赠。
单项政策用词核对
-/
def check_1c29325dfb70_27 : Rule :=
  ⟨"", "单位和个人向志愿服务活动进行捐赠", .encourage, none⟩
theorem rule_1c29325dfb70_27 (e : Evidence) (t : Term) :
    review check_1c29325dfb70_27 e t = .stated ↔
    e.applies check_1c29325dfb70_27 = .yes ∧ e.matchesTopic check_1c29325dfb70_27 = .yes ∧
    (t = check_1c29325dfb70_27.main ∨ check_1c29325dfb70_27.paired = some t) :=
  stated_iff check_1c29325dfb70_27 e t
example : tests check_1c29325dfb70_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
