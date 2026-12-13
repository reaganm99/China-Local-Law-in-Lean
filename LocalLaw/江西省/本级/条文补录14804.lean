import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二十五条（节选）　从事会计代理记账业务的中介机构(以下简称代理记账机构)，必须按照国家有关规定经审查批准后，方可从事会计代理记账业务。
单类引用要求核对
-/
def check_306f0468118d_25 : Rule :=
  ⟨"从事会计代理记账业务的中介机构(以下简称代理记账机构)，必须", "按照国家有关规定", .national, none, "经审查批准后，方可从事会计代理记账业务"⟩
theorem rule_306f0468118d_25 (e : Evidence) :
    review check_306f0468118d_25 e = .conforms ↔ aligned check_306f0468118d_25 e :=
  aligned_iff check_306f0468118d_25 e
example : tests check_306f0468118d_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
