import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十四条（节选）　支持金融机构开展节水贷业务，引导社会力量参与节水项目建设运营。
单项政策用词核对
-/
def check_3a026e843f07_24 : Rule :=
  ⟨"", "金融机构开展节水贷业务，引导社会力量参与节水项目建设运营", .support, none⟩
theorem rule_3a026e843f07_24 (e : Evidence) (t : Term) :
    review check_3a026e843f07_24 e t = .stated ↔
    e.applies check_3a026e843f07_24 = .yes ∧ e.matchesTopic check_3a026e843f07_24 = .yes ∧
    (t = check_3a026e843f07_24.main ∨ check_3a026e843f07_24.paired = some t) :=
  stated_iff check_3a026e843f07_24 e t
example : tests check_3a026e843f07_24 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
