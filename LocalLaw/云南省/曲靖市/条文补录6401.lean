import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第二十六条（节选）　鼓励单位和个人通过捐赠、资助、投资等方式，在名城保护委员会的指导下依法参与名城的保护和合理利用。
单项政策用词核对
-/
def check_0fee583408cd_26 : Rule :=
  ⟨"", "单位和个人通过捐赠、资助、投资等方式，在名城保护委员会的指导下依法参与名城的保护和合理利用", .encourage, none⟩
theorem rule_0fee583408cd_26 (e : Evidence) (t : Term) :
    review check_0fee583408cd_26 e t = .stated ↔
    e.applies check_0fee583408cd_26 = .yes ∧ e.matchesTopic check_0fee583408cd_26 = .yes ∧
    (t = check_0fee583408cd_26.main ∨ check_0fee583408cd_26.paired = some t) :=
  stated_iff check_0fee583408cd_26 e t
example : tests check_0fee583408cd_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十五条（节选）　鼓励开展形式多样的群众性主题宣传教育活动，讲好红色故事，引导公众参与红色资源宣传。
单项政策用词核对
-/
def check_aa0101900a5b_25 : Rule :=
  ⟨"", "开展形式多样的群众性主题宣传教育活动，讲好红色故事，引导公众参与红色资源宣传", .encourage, none⟩
theorem rule_aa0101900a5b_25 (e : Evidence) (t : Term) :
    review check_aa0101900a5b_25 e t = .stated ↔
    e.applies check_aa0101900a5b_25 = .yes ∧ e.matchesTopic check_aa0101900a5b_25 = .yes ∧
    (t = check_aa0101900a5b_25.main ∨ check_aa0101900a5b_25.paired = some t) :=
  stated_iff check_aa0101900a5b_25 e t
example : tests check_aa0101900a5b_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
