import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二十三条（节选）　湿地公园及其外围保护地带、周边景观控制区以经法定程序批准的《辽宁铁岭莲花湖国家湿地公园总体规划》划定的范围为准，并由铁岭市人民政府依法向社会公示，标界立碑。
依法办理主体核对
-/
def check_09a088c37066_23 : Rule := ⟨"湿地公园及其外围保护地带、周边景观控制区以经法定程序批准的《辽宁铁岭莲花湖国家湿地公园总体规划》划定的范围为准，并", "铁岭市人民政府", .assigned, "向社会公示，标界立碑"⟩
theorem rule_09a088c37066_23 (e : Evidence) :
    review check_09a088c37066_23 e = .confirmed ↔ verified check_09a088c37066_23 e :=
  verified_iff check_09a088c37066_23 e
example : tests check_09a088c37066_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
