import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十八条（节选）　在山区、丘陵区、风沙区、河谷川道区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目或者从事其他生产建设活动，扰动地表、损坏地貌植被的，生产建设单位应当依法编制水土保持方案，报项目立项的本级人民政府行政审批部门批准。
依法履行事项核对
-/
def check_c433522ff25f_18 : Rule := ⟨"在山区、丘陵区、风沙区、河谷川道区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目或者从事其他生产建设活动，扰动地表、损坏地貌植被的，", "生产建设单位", .duty, "编制水土保持方案，报项目立项的本级人民政府行政审批部门批准"⟩
theorem rule_c433522ff25f_18 (e : Evidence) :
    review check_c433522ff25f_18 e = .confirmed ↔ verified check_c433522ff25f_18 e :=
  verified_iff check_c433522ff25f_18 e
example : tests check_c433522ff25f_18 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
