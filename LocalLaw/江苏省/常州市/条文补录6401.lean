import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十一条（节选）　鼓励金融机构创新外贸金融服务模式，提供支付结算、出口信用保险等服务。
单项政策用词核对
-/
def check_1b1079f1390b_11 : Rule :=
  ⟨"", "金融机构创新外贸金融服务模式，提供支付结算、出口信用保险等服务", .encourage, none⟩
theorem rule_1b1079f1390b_11 (e : Evidence) (t : Term) :
    review check_1b1079f1390b_11 e t = .stated ↔
    e.applies check_1b1079f1390b_11 = .yes ∧ e.matchesTopic check_1b1079f1390b_11 = .yes ∧
    (t = check_1b1079f1390b_11.main ∨ check_1b1079f1390b_11.paired = some t) :=
  stated_iff check_1b1079f1390b_11 e t
example : tests check_1b1079f1390b_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二十八条（节选）　鼓励通过文化创意等产品的设计开发，展示焦溪古镇独特的遗产价值和文化内涵。
单项政策用词核对
-/
def check_26eddc1a7457_28 : Rule :=
  ⟨"", "通过文化创意等产品的设计开发，展示焦溪古镇独特的遗产价值和文化内涵", .encourage, none⟩
theorem rule_26eddc1a7457_28 (e : Evidence) (t : Term) :
    review check_26eddc1a7457_28 e t = .stated ↔
    e.applies check_26eddc1a7457_28 = .yes ∧ e.matchesTopic check_26eddc1a7457_28 = .yes ∧
    (t = check_26eddc1a7457_28.main ∨ check_26eddc1a7457_28.paired = some t) :=
  stated_iff check_26eddc1a7457_28 e t
example : tests check_26eddc1a7457_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
