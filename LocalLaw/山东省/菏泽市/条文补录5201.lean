import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二条（节选）　古树名木的保护管理，依照相关法律法规的规定执行。
两类引用要求核对
-/
def check_599dd72c644a_2 : Rule :=
  ⟨"古树名木的保护管理，", "依照相关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_599dd72c644a_2 (e : Evidence) :
    review check_599dd72c644a_2 e = .conforms ↔ aligned check_599dd72c644a_2 e :=
  aligned_iff check_599dd72c644a_2 e
example : tests check_599dd72c644a_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十条（节选）　含有挥发性有机物的产品应当按照国家有关规定标识。
单类引用要求核对
-/
def check_27cc98f88101_30 : Rule :=
  ⟨"含有挥发性有机物的产品应当", "按照国家有关规定", .national, none, "标识"⟩
theorem rule_27cc98f88101_30 (e : Evidence) :
    review check_27cc98f88101_30 e = .conforms ↔ aligned check_27cc98f88101_30 e :=
  aligned_iff check_27cc98f88101_30 e
example : tests check_27cc98f88101_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十九条（节选）　船舶水污染防治依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_0556c9396557_29 : Rule :=
  ⟨"船舶水污染防治", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_0556c9396557_29 (e : Evidence) :
    review check_0556c9396557_29 e = .conforms ↔ aligned check_0556c9396557_29 e :=
  aligned_iff check_0556c9396557_29 e
example : tests check_0556c9396557_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
