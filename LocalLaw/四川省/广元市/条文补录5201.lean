import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第十四条（节选）　饮用水水源保护区按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_4ee2f5f66ba0_14 : Rule :=
  ⟨"饮用水水源保护区", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_4ee2f5f66ba0_14 (e : Evidence) :
    review check_4ee2f5f66ba0_14 e = .conforms ↔ aligned check_4ee2f5f66ba0_14 e :=
  aligned_iff check_4ee2f5f66ba0_14 e
example : tests check_4ee2f5f66ba0_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第十二条（节选）　皇泽寺和千佛崖摩崖造像保护范围和建设控制地带依照有关法律法规的规定划定并公布。
两类引用要求核对
-/
def check_c754e6bd564d_12 : Rule :=
  ⟨"皇泽寺和千佛崖摩崖造像保护范围和建设控制地带", "依照有关法律法规的规定", .laws, (some .regulations), "划定并公布"⟩
theorem rule_c754e6bd564d_12 (e : Evidence) :
    review check_c754e6bd564d_12 e = .conforms ↔ aligned check_c754e6bd564d_12 e :=
  aligned_iff check_c754e6bd564d_12 e
example : tests check_c754e6bd564d_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
