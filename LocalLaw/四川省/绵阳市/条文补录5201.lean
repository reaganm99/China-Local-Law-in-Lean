import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十五条（节选）　历史文化街区申报、核定的条件和程序，依照国家和省的有关规定执行。
两类引用要求核对
-/
def check_08d775fd3901_15 : Rule :=
  ⟨"历史文化街区申报、核定的条件和程序，", "依照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_08d775fd3901_15 (e : Evidence) :
    review check_08d775fd3901_15 e = .conforms ↔ aligned check_08d775fd3901_15 e :=
  aligned_iff check_08d775fd3901_15 e
example : tests check_08d775fd3901_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第九条（节选）　对在保护工作中做出突出贡献的单位和个人，按照国家有关规定给予表扬和奖励。
单类引用要求核对
-/
def check_c2bddb678f07_9 : Rule :=
  ⟨"对在保护工作中做出突出贡献的单位和个人，", "按照国家有关规定", .national, none, "给予表扬和奖励"⟩
theorem rule_c2bddb678f07_9 (e : Evidence) :
    review check_c2bddb678f07_9 e = .conforms ↔ aligned check_c2bddb678f07_9 e :=
  aligned_iff check_c2bddb678f07_9 e
example : tests check_c2bddb678f07_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
