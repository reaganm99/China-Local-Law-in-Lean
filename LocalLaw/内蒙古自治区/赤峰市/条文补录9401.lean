import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十九条（节选）　市、旗县区人民政府文化和旅游主管部门应当支持举报旅游不文明行为，及时进行调查核实，按照规定纳入旅游不文明行为记录，发挥约束和教育作用。
按明文援引核对办理
-/
def check_d778c271d5ab_29 : Rule :=
  ⟨"市、旗县区人民政府文化和旅游主管部门应当支持举报旅游不文明行为，及时进行调查核实，", "按照", "规定", "纳入旅游不文明行为记录，发挥约束和教育作用", .direct⟩
theorem rule_d778c271d5ab_29 (e : Evidence) :
    review check_d778c271d5ab_29 e = success check_d778c271d5ab_29.mode ↔
    e.scope check_d778c271d5ab_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d778c271d5ab_29.authority = .yes ∧ e.version check_d778c271d5ab_29.authority = .yes ∧
    route check_d778c271d5ab_29 e = .yes ∧ e.performed check_d778c271d5ab_29.act = .yes ∧
    e.conformity check_d778c271d5ab_29.authority check_d778c271d5ab_29.act = .yes :=
  success_iff check_d778c271d5ab_29 e
example : tests check_d778c271d5ab_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
