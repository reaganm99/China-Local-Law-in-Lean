import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十条（节选）　热源单位和供热单位应当按照规定对其维护管理的重要供热设施，
明示办理依据核对
-/
def check_99fc5d1f9424_40 : Rule :=
  ⟨"热源单位和供热单位应当", false, "按照规定", "对其维护管理的重要供热设施", .rules, false⟩
theorem rule_99fc5d1f9424_40 (e : Evidence) :
    review check_99fc5d1f9424_40 e = .met ↔ observed check_99fc5d1f9424_40 e :=
  met_iff check_99fc5d1f9424_40 e
example : tests check_99fc5d1f9424_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
