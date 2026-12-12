import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十二条（节选）　常务委员会组成人员对专项工作报告的审议意见交由本级人民政府研究处理，人民政府应当将研究处理情况向常务委员会提出书面报告。
书面办理要求核对
-/
def check_c4ffbea6240c_12 : Rule :=
  ⟨"常务委员会组成人员对专项工作报告的审议意见交由本级人民政府研究处理，人民政府应当将研究处理情况向常务委员会提出", false, .report, "", false⟩
theorem rule_c4ffbea6240c_12 (e : Evidence) :
    review check_c4ffbea6240c_12 e = .met ↔ complete check_c4ffbea6240c_12 e :=
  review_iff check_c4ffbea6240c_12 e
example : tests check_c4ffbea6240c_12 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
