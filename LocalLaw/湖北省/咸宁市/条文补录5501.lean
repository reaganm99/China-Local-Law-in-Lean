import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十六条（节选）　对因清理水产养殖、畜禽养殖或者实施退垸（渔、田）还湖还湿等导致转产转业的农（渔）民，市、流域县（市、区）人民政府应当依法给予补偿或者采取资金支持、技能培训、转移就业、社会保障等方式予以扶持。
依法履行事项核对
-/
def check_d9d13e4a2565_16 : Rule := ⟨"对因清理水产养殖、畜禽养殖或者实施退垸（渔、田）还湖还湿等导致转产转业的农（渔）民，", "市、流域县（市、区）人民政府", .duty, "给予补偿或者采取资金支持、技能培训、转移就业、社会保障等方式予以扶持"⟩
theorem rule_d9d13e4a2565_16 (e : Evidence) :
    review check_d9d13e4a2565_16 e = .confirmed ↔ verified check_d9d13e4a2565_16 e :=
  verified_iff check_d9d13e4a2565_16 e
example : tests check_d9d13e4a2565_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
