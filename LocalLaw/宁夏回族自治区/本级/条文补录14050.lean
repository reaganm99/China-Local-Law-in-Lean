import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十七条（节选）　（四）及时返还被征用单位和个人的财产，财产被征用或者征用后毁损、灭失的，实施征用的人民政府应当依法给予补偿；
依法履行事项核对
-/
def check_92ca26063da8_37 : Rule := ⟨"（四）及时返还被征用单位和个人的财产，财产被征用或者征用后毁损、灭失的，", "实施征用的人民政府", .duty, "给予补偿"⟩
theorem rule_92ca26063da8_37 (e : Evidence) :
    review check_92ca26063da8_37 e = .confirmed ↔ verified check_92ca26063da8_37 e :=
  verified_iff check_92ca26063da8_37 e
example : tests check_92ca26063da8_37 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
