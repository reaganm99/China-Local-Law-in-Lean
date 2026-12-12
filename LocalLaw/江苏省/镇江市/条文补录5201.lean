import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第二十二条（节选）　南朝陵墓石刻相关可移动文物的保护，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_c90b427a2c0c_22 : Rule :=
  ⟨"南朝陵墓石刻相关可移动文物的保护，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c90b427a2c0c_22 (e : Evidence) :
    review check_c90b427a2c0c_22 e = .conforms ↔ aligned check_c90b427a2c0c_22 e :=
  aligned_iff check_c90b427a2c0c_22 e
example : tests check_c90b427a2c0c_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第七条（节选）　鼓励单位和个人参与山体保护工作，对做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_f497d4000a5c_7 : Rule :=
  ⟨"鼓励单位和个人参与山体保护工作，对做出显著成绩的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_f497d4000a5c_7 (e : Evidence) :
    review check_f497d4000a5c_7 e = .conforms ↔ aligned check_f497d4000a5c_7 e :=
  aligned_iff check_f497d4000a5c_7 e
example : tests check_f497d4000a5c_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
