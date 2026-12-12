import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十二条（节选）　上道路行驶时应当按照规定悬挂号牌，
明示办理依据核对
-/
def check_924585373bff_22 : Rule :=
  ⟨"上道路行驶时应当", false, "按照规定", "悬挂号牌", .rules, false⟩
theorem rule_924585373bff_22 (e : Evidence) :
    review check_924585373bff_22 e = .met ↔ observed check_924585373bff_22 e :=
  met_iff check_924585373bff_22 e
example : tests check_924585373bff_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
