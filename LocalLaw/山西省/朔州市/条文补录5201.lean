import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法提出建议、批评和意见的权利，规范代表建议、批评和意见的办理工作，充分发挥代表作用，根据有关法律法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_880eefcdc7c9_1 : Rule :=
  ⟨"为了保障市人民代表大会代表（以下简称代表）依法提出建议、批评和意见的权利，规范代表建议、批评和意见的办理工作，充分发挥代表作用，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_880eefcdc7c9_1 (e : Evidence) :
    review check_880eefcdc7c9_1 e = .conforms ↔ aligned check_880eefcdc7c9_1 e :=
  aligned_iff check_880eefcdc7c9_1 e
example : tests check_880eefcdc7c9_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法提出议案权利，做好代表议案工作，充分发挥代表作用，根据有关法律法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_14f0b318237e_1 : Rule :=
  ⟨"为了保障市人民代表大会代表（以下简称代表）依法提出议案权利，做好代表议案工作，充分发挥代表作用，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_14f0b318237e_1 (e : Evidence) :
    review check_14f0b318237e_1 e = .conforms ↔ aligned check_14f0b318237e_1 e :=
  aligned_iff check_14f0b318237e_1 e
example : tests check_14f0b318237e_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十八条（节选）　质询案的提出和答复，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_75b84e53d7f9_38 : Rule :=
  ⟨"质询案的提出和答复，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_75b84e53d7f9_38 (e : Evidence) :
    review check_75b84e53d7f9_38 e = .conforms ↔ aligned check_75b84e53d7f9_38 e :=
  aligned_iff check_75b84e53d7f9_38 e
example : tests check_75b84e53d7f9_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
