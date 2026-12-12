import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十九条（节选）　公民、法人或者其他组织乱采、滥挖、盗猎或者盗卖与代表性项目密切相关的珍稀矿产、植物、动物等原材料的，由有关机关依法予以处理。
依法办理主体核对
-/
def check_db93bfc20414_29 : Rule := ⟨"公民、法人或者其他组织乱采、滥挖、盗猎或者盗卖与代表性项目密切相关的珍稀矿产、植物、动物等原材料的，", "有关机关", .assigned, "予以处理"⟩
theorem rule_db93bfc20414_29 (e : Evidence) :
    review check_db93bfc20414_29 e = .confirmed ↔ verified check_db93bfc20414_29 e :=
  verified_iff check_db93bfc20414_29 e
example : tests check_db93bfc20414_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
