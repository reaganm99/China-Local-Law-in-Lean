import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第三十四条（节选）　逾期不改正的，由市、县（市、区）人民政府有关主管部门依法予以处理。
依法办理主体核对
-/
def check_ee8a81935659_34 : Rule := ⟨"逾期不改正的，", "市、县（市、区）人民政府有关主管部门", .assigned, "予以处理"⟩
theorem rule_ee8a81935659_34 (e : Evidence) :
    review check_ee8a81935659_34 e = .confirmed ↔ verified check_ee8a81935659_34 e :=
  verified_iff check_ee8a81935659_34 e
example : tests check_ee8a81935659_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
