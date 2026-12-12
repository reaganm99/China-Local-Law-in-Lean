import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十条（节选）　年度立法计划应当按规定报省人民代表大会常务委员会。
明示办理依据核对
-/
def check_73c48b1aaf1b_10 : Rule :=
  ⟨"年度立法计划应当", false, "按规定", "报省人民代表大会常务委员会", .rules, false⟩
theorem rule_73c48b1aaf1b_10 (e : Evidence) :
    review check_73c48b1aaf1b_10 e = .met ↔ observed check_73c48b1aaf1b_10 e :=
  met_iff check_73c48b1aaf1b_10 e
example : tests check_73c48b1aaf1b_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
