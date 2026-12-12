import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十七条（节选）　行为人因实施不文明行为，多次受到行政处罚仍不改正的，行政处罚的实施机关可以依法在合理范围内、以适当方式公开其不文明行为。
依法许可事项核对
-/
def check_f8042fac423a_37 : Rule := ⟨"行为人因实施不文明行为，多次受到行政处罚仍不改正的，", "行政处罚的实施机关", .permission, "在合理范围内、以适当方式公开其不文明行为"⟩
theorem rule_f8042fac423a_37 (e : Evidence) :
    review check_f8042fac423a_37 e = .confirmed ↔ verified check_f8042fac423a_37 e :=
  verified_iff check_f8042fac423a_37 e
example : tests check_f8042fac423a_37 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
