import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十一条（节选）　红军文物保护单位的保护范围和建设控制地带内，已有的污染文物保护单位及其环境的设施，由市、县级人民政府依法责令相关单位或者个人限期治理。
依法办理主体核对
-/
def check_05d6aa0fa83f_21 : Rule := ⟨"红军文物保护单位的保护范围和建设控制地带内，已有的污染文物保护单位及其环境的设施，", "市、县级人民政府", .assigned, "责令相关单位或者个人限期治理"⟩
theorem rule_05d6aa0fa83f_21 (e : Evidence) :
    review check_05d6aa0fa83f_21 e = .confirmed ↔ verified check_05d6aa0fa83f_21 e :=
  verified_iff check_05d6aa0fa83f_21 e
example : tests check_05d6aa0fa83f_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
