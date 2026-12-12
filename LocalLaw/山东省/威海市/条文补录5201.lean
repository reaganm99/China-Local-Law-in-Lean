import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第十一条（节选）　列入保护名录的文物、历史建筑、古树名木，应当按照有关法律、法规的规定明确保护责任主体。
两类引用要求核对
-/
def check_c4c35e0d212c_11 : Rule :=
  ⟨"列入保护名录的文物、历史建筑、古树名木，应当", "按照有关法律、法规的规定", .laws, (some .regulations), "明确保护责任主体"⟩
theorem rule_c4c35e0d212c_11 (e : Evidence) :
    review check_c4c35e0d212c_11 e = .conforms ↔ aligned check_c4c35e0d212c_11 e :=
  aligned_iff check_c4c35e0d212c_11 e
example : tests check_c4c35e0d212c_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三条（节选）　实行分散供水的农村饮用水水源地的保护与管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_ccbaa8488601_3 : Rule :=
  ⟨"实行分散供水的农村饮用水水源地的保护与管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_ccbaa8488601_3 (e : Evidence) :
    review check_ccbaa8488601_3 e = .conforms ↔ aligned check_ccbaa8488601_3 e :=
  aligned_iff check_ccbaa8488601_3 e
example : tests check_ccbaa8488601_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
