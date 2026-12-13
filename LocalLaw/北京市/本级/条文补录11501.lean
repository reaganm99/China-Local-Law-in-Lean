import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十六条（节选）　申请在示范区设立有利于自主创新的社会团体、民办非企业单位、基金会，除法律、行政法规、国务院决定规定登记前须经批准的以外，申请人可以直接向市民政部门申请登记。
选择分支的明文例外
-/
def check_735b9808b856_16 : Rule :=
  ⟨"申请在示范区设立有利于自主创新的社会团体、民办非企业单位、基金会，除法律、行政法规、国务院决定规定登记前须经批准的以外，申请人可以直接向市民政部门申请登记。", "申请人可以直接向市民政部门申请登记", "法律、行政法规、国务院决定规定登记前须经批准的以", .option⟩
theorem rule_735b9808b856_16 (e : Evidence) :
    (review check_735b9808b856_16 e = .setAside ↔ e.generalCase check_735b9808b856_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_735b9808b856_16.exception = .yes) ∧
    (e.generalCase check_735b9808b856_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_735b9808b856_16.exception = .no → review check_735b9808b856_16 e = active check_735b9808b856_16 e) :=
  ⟨exception_iff check_735b9808b856_16 e, ordinary check_735b9808b856_16 e⟩
example : tests check_735b9808b856_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
