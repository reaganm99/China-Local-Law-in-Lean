import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第三十四条（节选）　逾期不拆除的，由县级人民政府依法强行拆除。
依法办理主体核对
-/
def check_966939bbf22f_34 : Rule := ⟨"逾期不拆除的，", "县级人民政府", .assigned, "强行拆除"⟩
theorem rule_966939bbf22f_34 (e : Evidence) :
    review check_966939bbf22f_34 e = .confirmed ↔ verified check_966939bbf22f_34 e :=
  verified_iff check_966939bbf22f_34 e
example : tests check_966939bbf22f_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
