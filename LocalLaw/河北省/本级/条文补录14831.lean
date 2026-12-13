import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十八条（节选）　申请人及其代理人因客观原因不能自行收集的证明材料,可以书面申请人民法院调查收集。
书面可选程序核对
-/
def check_5afa12e380ba_28 : Rule :=
  ⟨"申请人及其代理人因客观原因不能自行收集的证明材料,可以", true, .request, "人民法院调查收集", false⟩
theorem rule_5afa12e380ba_28 (e : Evidence) :
    review check_5afa12e380ba_28 e = .met ↔ complete check_5afa12e380ba_28 e :=
  review_iff check_5afa12e380ba_28 e
example : tests check_5afa12e380ba_28 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
