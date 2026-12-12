import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十六条（节选）　志愿服务组织从事营利性的经营活动，由民政主管部门依法给予行政处罚。
依法办理主体核对
-/
def check_674908747713_36 : Rule := ⟨"志愿服务组织从事营利性的经营活动，", "民政主管部门", .assigned, "给予行政处罚"⟩
theorem rule_674908747713_36 (e : Evidence) :
    review check_674908747713_36 e = .confirmed ↔ verified check_674908747713_36 e :=
  verified_iff check_674908747713_36 e
example : tests check_674908747713_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
