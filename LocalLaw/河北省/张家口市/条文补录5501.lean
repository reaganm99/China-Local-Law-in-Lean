import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十六条（节选）　实行收费停放的道路临时停车泊位由市、县（区）人民政府依法确定的单位统一管理。
依法办理主体核对
-/
def check_7ffe1730425c_36 : Rule := ⟨"实行收费停放的道路临时停车泊位", "市、县（区）人民政府", .assigned, "确定的单位统一管理"⟩
theorem rule_7ffe1730425c_36 (e : Evidence) :
    review check_7ffe1730425c_36 e = .confirmed ↔ verified check_7ffe1730425c_36 e :=
  verified_iff check_7ffe1730425c_36 e
example : tests check_7ffe1730425c_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
