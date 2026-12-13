import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十四条（节选）　有违法所得的，由有关部门依法追缴其违法所得。
依法办理主体核对
-/
def check_047e107cf487_54 : Rule := ⟨"有违法所得的，", "有关部门", .assigned, "追缴其违法所得"⟩
theorem rule_047e107cf487_54 (e : Evidence) :
    review check_047e107cf487_54 e = .confirmed ↔ verified check_047e107cf487_54 e :=
  verified_iff check_047e107cf487_54 e
example : tests check_047e107cf487_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
