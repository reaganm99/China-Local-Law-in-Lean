import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第四十条（节选）　物业服务合同的缔结、终止、解除、续订等依照法律法规的规定执行。
两类引用要求核对
-/
def check_d79d5dd38fd4_40 : Rule :=
  ⟨"物业服务合同的缔结、终止、解除、续订等", "依照法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_d79d5dd38fd4_40 (e : Evidence) :
    review check_d79d5dd38fd4_40 e = .conforms ↔ aligned check_d79d5dd38fd4_40 e :=
  aligned_iff check_d79d5dd38fd4_40 e
example : tests check_d79d5dd38fd4_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第十二条（节选）　历史文化街区的申报、核定的条件和程序，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_998ca2410280_12 : Rule :=
  ⟨"历史文化街区的申报、核定的条件和程序，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_998ca2410280_12 (e : Evidence) :
    review check_998ca2410280_12 e = .conforms ↔ aligned check_998ca2410280_12 e :=
  aligned_iff check_998ca2410280_12 e
example : tests check_998ca2410280_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
