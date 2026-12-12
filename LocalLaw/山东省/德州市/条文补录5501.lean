import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十七条（节选）　公民、法人和其他组织应当依法收藏文物。
依法履行事项核对
-/
def check_493a620375db_27 : Rule := ⟨"", "公民、法人和其他组织", .duty, "收藏文物"⟩
theorem rule_493a620375db_27 (e : Evidence) :
    review check_493a620375db_27 e = .confirmed ↔ verified check_493a620375db_27 e :=
  verified_iff check_493a620375db_27 e
example : tests check_493a620375db_27 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
