import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十九条（节选）　驾驶已登记的非机动车上道路行驶，应当按规定悬挂非机动车号牌，
明示办理依据核对
-/
def check_cd73cbb174f5_29 : Rule :=
  ⟨"驾驶已登记的非机动车上道路行驶，应当", false, "按规定", "悬挂非机动车号牌", .rules, false⟩
theorem rule_cd73cbb174f5_29 (e : Evidence) :
    review check_cd73cbb174f5_29 e = .met ↔ observed check_cd73cbb174f5_29 e :=
  met_iff check_cd73cbb174f5_29 e
example : tests check_cd73cbb174f5_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
