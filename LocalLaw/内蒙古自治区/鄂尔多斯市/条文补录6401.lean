import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十五条（节选）　鼓励实行市场调节价的停车场对停放时间不满三十分钟的车辆，免收停车服务费。
单项政策用词核对
-/
def check_445459cded0a_25 : Rule :=
  ⟨"", "实行市场调节价的停车场对停放时间不满三十分钟的车辆，免收停车服务费", .encourage, none⟩
theorem rule_445459cded0a_25 (e : Evidence) (t : Term) :
    review check_445459cded0a_25 e t = .stated ↔
    e.applies check_445459cded0a_25 = .yes ∧ e.matchesTopic check_445459cded0a_25 = .yes ∧
    (t = check_445459cded0a_25.main ∨ check_445459cded0a_25.paired = some t) :=
  stated_iff check_445459cded0a_25 e t
example : tests check_445459cded0a_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十七条（节选）　鼓励单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动。
单项政策用词核对
-/
def check_d1405020d9d6_17 : Rule :=
  ⟨"", "单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动", .encourage, none⟩
theorem rule_d1405020d9d6_17 (e : Evidence) (t : Term) :
    review check_d1405020d9d6_17 e t = .stated ↔
    e.applies check_d1405020d9d6_17 = .yes ∧ e.matchesTopic check_d1405020d9d6_17 = .yes ∧
    (t = check_d1405020d9d6_17.main ∨ check_d1405020d9d6_17.paired = some t) :=
  stated_iff check_d1405020d9d6_17 e t
example : tests check_d1405020d9d6_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十三条（节选）　支持在干线运输、园区短驳、陆港场站等区域，统筹布局建设智能网联重型载货汽车充换电站，利用现有加油站、加气站、停车场以及符合条件的存量建设用地改建、增建充换电站。
单项政策用词核对
-/
def check_f34818534d4b_23 : Rule :=
  ⟨"", "在干线运输、园区短驳、陆港场站等区域，统筹布局建设智能网联重型载货汽车充换电站，利用现有加油站、加气站、停车场以及符合条件的存量建设用地改建、增建充换电站", .support, none⟩
theorem rule_f34818534d4b_23 (e : Evidence) (t : Term) :
    review check_f34818534d4b_23 e t = .stated ↔
    e.applies check_f34818534d4b_23 = .yes ∧ e.matchesTopic check_f34818534d4b_23 = .yes ∧
    (t = check_f34818534d4b_23.main ∨ check_f34818534d4b_23.paired = some t) :=
  stated_iff check_f34818534d4b_23 e t
example : tests check_f34818534d4b_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
