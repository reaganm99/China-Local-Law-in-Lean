import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十二条（节选）　鼓励再生资源、物业管理、快递物流、餐饮服务等行业协会制定行业自律规范，引导督促会员做好生活垃圾源头减量、分类投放工作。
单项政策用词核对
-/
def check_31ab88d00845_12 : Rule :=
  ⟨"", "再生资源、物业管理、快递物流、餐饮服务等行业协会制定行业自律规范，引导督促会员做好生活垃圾源头减量、分类投放工作", .encourage, none⟩
theorem rule_31ab88d00845_12 (e : Evidence) (t : Term) :
    review check_31ab88d00845_12 e t = .stated ↔
    e.applies check_31ab88d00845_12 = .yes ∧ e.matchesTopic check_31ab88d00845_12 = .yes ∧
    (t = check_31ab88d00845_12.main ∨ check_31ab88d00845_12.paired = some t) :=
  stated_iff check_31ab88d00845_12 e t
example : tests check_31ab88d00845_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
