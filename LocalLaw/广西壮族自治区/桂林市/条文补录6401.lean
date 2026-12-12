import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十二条（节选）　鼓励桂林米粉进入学校、工厂、景区、旅游集散中心、高速公路服务区、车站、机场、康养机构、会展中心等消费场所；
单项政策用词核对
-/
def check_5b2b4ccb410b_12 : Rule :=
  ⟨"", "桂林米粉进入学校、工厂、景区、旅游集散中心、高速公路服务区、车站、机场、康养机构、会展中心等消费场所", .encourage, none⟩
theorem rule_5b2b4ccb410b_12 (e : Evidence) (t : Term) :
    review check_5b2b4ccb410b_12 e t = .stated ↔
    e.applies check_5b2b4ccb410b_12 = .yes ∧ e.matchesTopic check_5b2b4ccb410b_12 = .yes ∧
    (t = check_5b2b4ccb410b_12.main ∨ check_5b2b4ccb410b_12.paired = some t) :=
  stated_iff check_5b2b4ccb410b_12 e t
example : tests check_5b2b4ccb410b_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
