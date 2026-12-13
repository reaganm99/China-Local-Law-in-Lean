import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十四条（节选）　市、旗县级人民政府积极引进和扶持废旧地膜回收利用企业，对废旧地膜回收利用企业在用地、用电、用水等方面，按照有关规定，给予政策支持。
按明文援引核对办理
-/
def check_011a6b502191_14 : Rule :=
  ⟨"市、旗县级人民政府积极引进和扶持废旧地膜回收利用企业，对废旧地膜回收利用企业在用地、用电、用水等方面，", "按照", "有关规定", "给予政策支持", .direct⟩
theorem rule_011a6b502191_14 (e : Evidence) :
    review check_011a6b502191_14 e = success check_011a6b502191_14.mode ↔
    e.scope check_011a6b502191_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_011a6b502191_14.authority = .yes ∧ e.version check_011a6b502191_14.authority = .yes ∧
    route check_011a6b502191_14 e = .yes ∧ e.performed check_011a6b502191_14.act = .yes ∧
    e.conformity check_011a6b502191_14.authority check_011a6b502191_14.act = .yes :=
  success_iff check_011a6b502191_14 e
example : tests check_011a6b502191_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
