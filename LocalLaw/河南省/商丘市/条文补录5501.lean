import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十五条（节选）　未及时拆除的，由市容环境卫生行政主管部门依法予以拆除。
依法办理主体核对
-/
def check_a6c9aa1e22f1_25 : Rule := ⟨"未及时拆除的，", "市容环境卫生行政主管部门", .assigned, "予以拆除"⟩
theorem rule_a6c9aa1e22f1_25 (e : Evidence) :
    review check_a6c9aa1e22f1_25 e = .confirmed ↔ verified check_a6c9aa1e22f1_25 e :=
  verified_iff check_a6c9aa1e22f1_25 e
example : tests check_a6c9aa1e22f1_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
