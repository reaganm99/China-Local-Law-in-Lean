import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十六条（节选）　企业事业单位和其他生产经营者有第十五条第一款、第十九条规定的违法行为，受到罚款处罚，被责令改正的，作出处罚决定的部门或者机构可以依法按日连续处罚。
依法许可事项核对
-/
def check_52e7d72d2274_26 : Rule := ⟨"企业事业单位和其他生产经营者有第十五条第一款、第十九条规定的违法行为，受到罚款处罚，被责令改正的，", "作出处罚决定的部门或者机构", .permission, "按日连续处罚"⟩
theorem rule_52e7d72d2274_26 (e : Evidence) :
    review check_52e7d72d2274_26 e = .confirmed ↔ verified check_52e7d72d2274_26 e :=
  verified_iff check_52e7d72d2274_26 e
example : tests check_52e7d72d2274_26 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
