import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十三条（节选）　鼓励其他企业、社会组织节约使用、重复利用办公用品。
单项政策用词核对
-/
def check_6b431ce82e03_13 : Rule :=
  ⟨"", "其他企业、社会组织节约使用、重复利用办公用品", .encourage, none⟩
theorem rule_6b431ce82e03_13 (e : Evidence) (t : Term) :
    review check_6b431ce82e03_13 e t = .stated ↔
    e.applies check_6b431ce82e03_13 = .yes ∧ e.matchesTopic check_6b431ce82e03_13 = .yes ∧
    (t = check_6b431ce82e03_13.main ∨ check_6b431ce82e03_13.paired = some t) :=
  stated_iff check_6b431ce82e03_13 e t
example : tests check_6b431ce82e03_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
