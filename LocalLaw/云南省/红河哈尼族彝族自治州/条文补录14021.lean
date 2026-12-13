import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十八条（节选）　鼓励单位和个人自愿认养城市树木。
单项政策用词核对
-/
def check_e574ee3bd24c_28 : Rule :=
  ⟨"", "单位和个人自愿认养城市树木", .encourage, none⟩
theorem rule_e574ee3bd24c_28 (e : Evidence) (t : Term) :
    review check_e574ee3bd24c_28 e t = .stated ↔
    e.applies check_e574ee3bd24c_28 = .yes ∧ e.matchesTopic check_e574ee3bd24c_28 = .yes ∧
    (t = check_e574ee3bd24c_28.main ∨ check_e574ee3bd24c_28.paired = some t) :=
  stated_iff check_e574ee3bd24c_28 e t
example : tests check_e574ee3bd24c_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
