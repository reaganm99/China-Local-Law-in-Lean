import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第三十条（节选）　鼓励新能源汽车用户在用电低谷时段充电，引导新能源汽车用户参与智能有序充电和车网互动。
单项政策用词核对
-/
def check_3d6189a46710_30 : Rule :=
  ⟨"", "新能源汽车用户在用电低谷时段充电，引导新能源汽车用户参与智能有序充电和车网互动", .encourage, none⟩
theorem rule_3d6189a46710_30 (e : Evidence) (t : Term) :
    review check_3d6189a46710_30 e t = .stated ↔
    e.applies check_3d6189a46710_30 = .yes ∧ e.matchesTopic check_3d6189a46710_30 = .yes ∧
    (t = check_3d6189a46710_30.main ∨ check_3d6189a46710_30.paired = some t) :=
  stated_iff check_3d6189a46710_30 e t
example : tests check_3d6189a46710_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第三十二条（节选）　鼓励有条件的自用和专用充电基础设施向社会公众开放。
单项政策用词核对
-/
def check_3d6189a46710_32 : Rule :=
  ⟨"", "有条件的自用和专用充电基础设施向社会公众开放", .encourage, none⟩
theorem rule_3d6189a46710_32 (e : Evidence) (t : Term) :
    review check_3d6189a46710_32 e t = .stated ↔
    e.applies check_3d6189a46710_32 = .yes ∧ e.matchesTopic check_3d6189a46710_32 = .yes ∧
    (t = check_3d6189a46710_32.main ∨ check_3d6189a46710_32.paired = some t) :=
  stated_iff check_3d6189a46710_32 e t
example : tests check_3d6189a46710_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
