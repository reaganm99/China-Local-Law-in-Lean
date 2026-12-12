import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十一条（节选）　市、旗县人民政府城乡规划行政主管部门应当依法对建设工程是否符合规划条件予以核实。
依法履行事项核对
-/
def check_4e29d5ce8ad7_31 : Rule := ⟨"", "市、旗县人民政府城乡规划行政主管部门", .duty, "对建设工程是否符合规划条件予以核实"⟩
theorem rule_4e29d5ce8ad7_31 (e : Evidence) :
    review check_4e29d5ce8ad7_31 e = .confirmed ↔ verified check_4e29d5ce8ad7_31 e :=
  verified_iff check_4e29d5ce8ad7_31 e
example : tests check_4e29d5ce8ad7_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
