import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十三条（节选）　人民检察院应当依法对涉及营商环境的司法活动履行法律监督职责。
依法履行事项核对
-/
def check_5f37970b3d5d_53 : Rule := ⟨"", "人民检察院", .duty, "对涉及营商环境的司法活动履行法律监督职责"⟩
theorem rule_5f37970b3d5d_53 (e : Evidence) :
    review check_5f37970b3d5d_53 e = .confirmed ↔ verified check_5f37970b3d5d_53 e :=
  verified_iff check_5f37970b3d5d_53 e
example : tests check_5f37970b3d5d_53 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
