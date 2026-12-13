import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十条（节选）　学校举办者应当按照国家规定为学校购买校方责任险，义务教育阶段学校投保校方责任险所需经费从公用经费中列支，其他学校投保校方责任险的费用按照国家和省有关规定执行。
单类引用要求核对
-/
def check_ccccba7c81f0_30 : Rule :=
  ⟨"学校举办者应当", "按照国家规定", .national, none, "为学校购买校方责任险，义务教育阶段学校投保校方责任险所需经费从公用经费中列支，其他学校投保校方责任险的费用按照国家和省有关规定执行"⟩
theorem rule_ccccba7c81f0_30 (e : Evidence) :
    review check_ccccba7c81f0_30 e = .conforms ↔ aligned check_ccccba7c81f0_30 e :=
  aligned_iff check_ccccba7c81f0_30 e
example : tests check_ccccba7c81f0_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
