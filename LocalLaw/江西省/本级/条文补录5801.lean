import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十四条（节选）　承办机关应当在规定的时间内向常务委员会书面报告研究处理情况。
书面办理要求核对
-/
def check_5b9d75f7c1e4_24 : Rule :=
  ⟨"承办机关应当在规定的时间内向常务委员会", false, .report, "研究处理情况", false⟩
theorem rule_5b9d75f7c1e4_24 (e : Evidence) :
    review check_5b9d75f7c1e4_24 e = .met ↔ complete check_5b9d75f7c1e4_24 e :=
  review_iff check_5b9d75f7c1e4_24 e
example : tests check_5b9d75f7c1e4_24 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
