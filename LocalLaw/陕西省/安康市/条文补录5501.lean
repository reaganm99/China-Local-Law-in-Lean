import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十九条（节选）　业主大会、业主委员会或者物业管理委员会应当依法履行职责。
依法履行事项核对
-/
def check_653562bb8a03_49 : Rule := ⟨"", "业主大会、业主委员会或者物业管理委员会", .duty, "履行职责"⟩
theorem rule_653562bb8a03_49 (e : Evidence) :
    review check_653562bb8a03_49 e = .confirmed ↔ verified check_653562bb8a03_49 e :=
  verified_iff check_653562bb8a03_49 e
example : tests check_653562bb8a03_49 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
