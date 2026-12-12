import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第七条（节选）　红山文化遗址群保护管理机构应当依法多渠道筹集资金，用于红山文化遗址群保护。
依法履行事项核对
-/
def check_5bf3dd6a2f04_7 : Rule := ⟨"", "红山文化遗址群保护管理机构", .duty, "多渠道筹集资金，用于红山文化遗址群保护"⟩
theorem rule_5bf3dd6a2f04_7 (e : Evidence) :
    review check_5bf3dd6a2f04_7 e = .confirmed ↔ verified check_5bf3dd6a2f04_7 e :=
  verified_iff check_5bf3dd6a2f04_7 e
example : tests check_5bf3dd6a2f04_7 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十二条（节选）　红山文化遗址群保护管理机构应当依法在遗址保护范围和建设控制地带设立保护标志和界桩。
依法履行事项核对
-/
def check_5bf3dd6a2f04_12 : Rule := ⟨"", "红山文化遗址群保护管理机构", .duty, "在遗址保护范围和建设控制地带设立保护标志和界桩"⟩
theorem rule_5bf3dd6a2f04_12 (e : Evidence) :
    review check_5bf3dd6a2f04_12 e = .confirmed ↔ verified check_5bf3dd6a2f04_12 e :=
  verified_iff check_5bf3dd6a2f04_12 e
example : tests check_5bf3dd6a2f04_12 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
