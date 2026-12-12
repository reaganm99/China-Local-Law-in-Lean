import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十三条（节选）　受害人可以依法向农村土地承包仲裁机构申请仲裁，或者向人民法院起诉。
依法许可事项核对
-/
def check_a0e9d924ed5c_53 : Rule := ⟨"", "受害人", .permission, "向农村土地承包仲裁机构申请仲裁，或者向人民法院起诉"⟩
theorem rule_a0e9d924ed5c_53 (e : Evidence) :
    review check_a0e9d924ed5c_53 e = .confirmed ↔ verified check_a0e9d924ed5c_53 e :=
  verified_iff check_a0e9d924ed5c_53 e
example : tests check_a0e9d924ed5c_53 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
