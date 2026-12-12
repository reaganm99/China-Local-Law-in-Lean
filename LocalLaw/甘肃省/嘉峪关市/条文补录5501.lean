import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第三十六条（节选）　业主大会、业主委员会应当依法履行职责。
依法履行事项核对
-/
def check_7aabbf2f887c_36 : Rule := ⟨"", "业主大会、业主委员会", .duty, "履行职责"⟩
theorem rule_7aabbf2f887c_36 (e : Evidence) :
    review check_7aabbf2f887c_36 e = .confirmed ↔ verified check_7aabbf2f887c_36 e :=
  verified_iff check_7aabbf2f887c_36 e
example : tests check_7aabbf2f887c_36 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
