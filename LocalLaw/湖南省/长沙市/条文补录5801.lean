import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十二条（节选）　废弃的地下管线，管线产权单位应当自地下管线废弃之日起一个月内将地下管线废弃情况书面告知市城市建设档案馆。
书面办理要求核对
-/
def check_d5d0d0730aab_12 : Rule :=
  ⟨"废弃的地下管线，管线产权单位应当自地下管线废弃之日起一个月内将地下管线废弃情况", false, .inform, "市城市建设档案馆", false⟩
theorem rule_d5d0d0730aab_12 (e : Evidence) :
    review check_d5d0d0730aab_12 e = .met ↔ complete check_d5d0d0730aab_12 e :=
  review_iff check_d5d0d0730aab_12 e
example : tests check_d5d0d0730aab_12 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
