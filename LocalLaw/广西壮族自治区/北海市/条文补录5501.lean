import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十三条（节选）　对危害合浦汉墓群本体或者破坏合浦汉墓群历史风貌的现有建筑物、构筑物，由合浦县人民政府依法提出调查处理意见，报自治区人民政府批准。
依法办理主体核对
-/
def check_8db319d20e08_23 : Rule := ⟨"对危害合浦汉墓群本体或者破坏合浦汉墓群历史风貌的现有建筑物、构筑物，", "合浦县人民政府", .assigned, "提出调查处理意见，报自治区人民政府批准"⟩
theorem rule_8db319d20e08_23 (e : Evidence) :
    review check_8db319d20e08_23 e = .confirmed ↔ verified check_8db319d20e08_23 e :=
  verified_iff check_8db319d20e08_23 e
example : tests check_8db319d20e08_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十八条（节选）　现有的耗水量大或其他严重影响生态环境的项目，市人民政府可以依法搬迁。
依法许可事项核对
-/
def check_f3bf2095b7ad_28 : Rule := ⟨"现有的耗水量大或其他严重影响生态环境的项目，", "市人民政府", .permission, "搬迁"⟩
theorem rule_f3bf2095b7ad_28 (e : Evidence) :
    review check_f3bf2095b7ad_28 e = .confirmed ↔ verified check_f3bf2095b7ad_28 e :=
  verified_iff check_f3bf2095b7ad_28 e
example : tests check_f3bf2095b7ad_28 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
