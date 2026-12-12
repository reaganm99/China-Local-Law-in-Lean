import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十五条（节选）　鼓励安装机械式立体停车设备。
单项政策用词核对
-/
def check_afc6089e8fc8_15 : Rule :=
  ⟨"", "安装机械式立体停车设备", .encourage, none⟩
theorem rule_afc6089e8fc8_15 (e : Evidence) (t : Term) :
    review check_afc6089e8fc8_15 e t = .stated ↔
    e.applies check_afc6089e8fc8_15 = .yes ∧ e.matchesTopic check_afc6089e8fc8_15 = .yes ∧
    (t = check_afc6089e8fc8_15.main ∨ check_afc6089e8fc8_15.paired = some t) :=
  stated_iff check_afc6089e8fc8_15 e t
example : tests check_afc6089e8fc8_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
