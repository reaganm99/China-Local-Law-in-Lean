import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十四条（节选）　常务委员会应当按照规定将立法规划和立法计划书面报送省人民代表大会常务委员会。
明示办理依据核对
-/
def check_f3d48d5c2350_14 : Rule :=
  ⟨"常务委员会应当", false, "按照规定", "将立法规划和立法计划书面报送省人民代表大会常务委员会", .rules, false⟩
theorem rule_f3d48d5c2350_14 (e : Evidence) :
    review check_f3d48d5c2350_14 e = .met ↔ observed check_f3d48d5c2350_14 e :=
  met_iff check_f3d48d5c2350_14 e
example : tests check_f3d48d5c2350_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
