import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十一条（节选）　鼓励在有条件的场所安装机械式立体停车设施。
单项政策用词核对
-/
def check_81c89f070323_21 : Rule :=
  ⟨"", "在有条件的场所安装机械式立体停车设施", .encourage, none⟩
theorem rule_81c89f070323_21 (e : Evidence) (t : Term) :
    review check_81c89f070323_21 e t = .stated ↔
    e.applies check_81c89f070323_21 = .yes ∧ e.matchesTopic check_81c89f070323_21 = .yes ∧
    (t = check_81c89f070323_21.main ∨ check_81c89f070323_21.paired = some t) :=
  stated_iff check_81c89f070323_21 e t
example : tests check_81c89f070323_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
