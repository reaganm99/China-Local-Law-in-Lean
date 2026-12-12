import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十九条（节选）　城市管理领域内未相对集中的行政处罚权，仍由相关行政管理部门依法行使。
依法办理主体核对
-/
def check_f4b7ae0af577_29 : Rule := ⟨"城市管理领域内未相对集中的行政处罚权，仍", "相关行政管理部门", .assigned, "行使"⟩
theorem rule_f4b7ae0af577_29 (e : Evidence) :
    review check_f4b7ae0af577_29 e = .confirmed ↔ verified check_f4b7ae0af577_29 e :=
  verified_iff check_f4b7ae0af577_29 e
example : tests check_f4b7ae0af577_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
