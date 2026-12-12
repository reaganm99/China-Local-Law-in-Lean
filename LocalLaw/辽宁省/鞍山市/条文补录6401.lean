import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十七条（节选）　鼓励创业投资引导基金通过参股创业投资企业、为创业投资企业提供融资担保等方式，引导社会资金投向创业投资企业，重点扶持科技型中小企业和高新技术产业领域的创业发展。
单项政策用词核对
-/
def check_fa3276c16b72_47 : Rule :=
  ⟨"", "创业投资引导基金通过参股创业投资企业、为创业投资企业提供融资担保等方式，引导社会资金投向创业投资企业，重点扶持科技型中小企业和高新技术产业领域的创业发展", .encourage, none⟩
theorem rule_fa3276c16b72_47 (e : Evidence) (t : Term) :
    review check_fa3276c16b72_47 e t = .stated ↔
    e.applies check_fa3276c16b72_47 = .yes ∧ e.matchesTopic check_fa3276c16b72_47 = .yes ∧
    (t = check_fa3276c16b72_47.main ∨ check_fa3276c16b72_47.paired = some t) :=
  stated_iff check_fa3276c16b72_47 e t
example : tests check_fa3276c16b72_47 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十一条（节选）　鼓励企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_6d29969ce931_21 : Rule :=
  ⟨"", "企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_6d29969ce931_21 (e : Evidence) (t : Term) :
    review check_6d29969ce931_21 e t = .stated ↔
    e.applies check_6d29969ce931_21 = .yes ∧ e.matchesTopic check_6d29969ce931_21 = .yes ∧
    (t = check_6d29969ce931_21.main ∨ check_6d29969ce931_21.paired = some t) :=
  stated_iff check_6d29969ce931_21 e t
example : tests check_6d29969ce931_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
