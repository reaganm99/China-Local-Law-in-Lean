import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十八条（节选）　逾期不改正的或者改正不合格的，由同级人民政府文化主管部门依法取消其资格。
依法办理主体核对
-/
def check_f631fac10cb9_18 : Rule := ⟨"逾期不改正的或者改正不合格的，", "同级人民政府文化主管部门", .assigned, "取消其资格"⟩
theorem rule_f631fac10cb9_18 (e : Evidence) :
    review check_f631fac10cb9_18 e = .confirmed ↔ verified check_f631fac10cb9_18 e :=
  verified_iff check_f631fac10cb9_18 e
example : tests check_f631fac10cb9_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
