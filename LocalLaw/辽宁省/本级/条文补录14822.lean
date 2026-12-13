import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十七条（节选）　申请人及其代理人因客观原因不能自行收集的证明材料，可以书面申请人民法院调查收集。
书面可选程序核对
-/
def check_d7cc887e46a1_27 : Rule :=
  ⟨"申请人及其代理人因客观原因不能自行收集的证明材料，可以", true, .request, "人民法院调查收集", false⟩
theorem rule_d7cc887e46a1_27 (e : Evidence) :
    review check_d7cc887e46a1_27 e = .met ↔ complete check_d7cc887e46a1_27 e :=
  review_iff check_d7cc887e46a1_27 e
example : tests check_d7cc887e46a1_27 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
