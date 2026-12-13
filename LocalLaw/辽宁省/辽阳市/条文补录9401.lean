import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第十条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_4aa6790e2e10_10 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_4aa6790e2e10_10 (e : Evidence) :
    review check_4aa6790e2e10_10 e = success check_4aa6790e2e10_10.mode ↔
    e.scope check_4aa6790e2e10_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4aa6790e2e10_10.authority = .yes ∧ e.version check_4aa6790e2e10_10.authority = .yes ∧
    route check_4aa6790e2e10_10 e = .yes ∧ e.performed check_4aa6790e2e10_10.act = .yes ∧
    e.conformity check_4aa6790e2e10_10.authority check_4aa6790e2e10_10.act = .yes :=
  success_iff check_4aa6790e2e10_10 e
example : tests check_4aa6790e2e10_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十四条（节选）　市人民政府设立科技贷等专项融资风险补偿资金，按照规定为金融机构开展融资服务分担风险，对企业融资成本给予补贴。
按明文援引核对办理
-/
def check_ff4d8589746a_24 : Rule :=
  ⟨"市人民政府设立科技贷等专项融资风险补偿资金，", "按照", "规定", "为金融机构开展融资服务分担风险，对企业融资成本给予补贴", .direct⟩
theorem rule_ff4d8589746a_24 (e : Evidence) :
    review check_ff4d8589746a_24 e = success check_ff4d8589746a_24.mode ↔
    e.scope check_ff4d8589746a_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff4d8589746a_24.authority = .yes ∧ e.version check_ff4d8589746a_24.authority = .yes ∧
    route check_ff4d8589746a_24 e = .yes ∧ e.performed check_ff4d8589746a_24.act = .yes ∧
    e.conformity check_ff4d8589746a_24.authority check_ff4d8589746a_24.act = .yes :=
  success_iff check_ff4d8589746a_24 e
example : tests check_ff4d8589746a_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
