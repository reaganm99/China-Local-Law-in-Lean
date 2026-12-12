import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十二条（节选）　自治州人民代表大会通过的自治条例、单行条例、地方性法规，由常务委员会报请省人大常委会批准后公布施行。
报批后两项程序核对
-/
def check_07667c5b673a_32 : Rule := ⟨"自治州人民代表大会通过的自治条例、单行条例、地方性法规，由常务委员会", "报请", "省人大常委会", .approval, .publish, some .commence⟩
theorem rule_07667c5b673a_32 (e : Evidence) : review check_07667c5b673a_32 e = .met ↔ inOrder check_07667c5b673a_32 e :=
  ordered_iff check_07667c5b673a_32 e
example : tests check_07667c5b673a_32 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五十条（节选）　常务委员会通过的地方性法规，由常务委员会报请省人大常委会批准后公布实施。
报批后两项程序核对
-/
def check_07667c5b673a_50 : Rule := ⟨"常务委员会通过的地方性法规，由常务委员会", "报请", "省人大常委会", .approval, .publish, some .implement⟩
theorem rule_07667c5b673a_50 (e : Evidence) : review check_07667c5b673a_50 e = .met ↔ inOrder check_07667c5b673a_50 e :=
  ordered_iff check_07667c5b673a_50 e
example : tests check_07667c5b673a_50 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
