import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十七条（节选）　鼓励和支持制定行业优质服务标准，引导企业主动发布综合信用承诺或者产品服务质量等专项承诺。
两项政策用词核对
-/
def check_44829883b391_27 : Rule :=
  ⟨"", "制定行业优质服务标准，引导企业主动发布综合信用承诺或者产品服务质量等专项承诺", .encourage, (some .support)⟩
theorem rule_44829883b391_27 (e : Evidence) (t : Term) :
    review check_44829883b391_27 e t = .stated ↔
    e.applies check_44829883b391_27 = .yes ∧ e.matchesTopic check_44829883b391_27 = .yes ∧
    (t = check_44829883b391_27.main ∨ check_44829883b391_27.paired = some t) :=
  stated_iff check_44829883b391_27 e t
example : tests check_44829883b391_27 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
