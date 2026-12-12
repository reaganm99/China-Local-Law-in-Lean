import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十五条（节选）　市和区（市、县）人民政府应当依法统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息。
依法履行事项核对
-/
def check_493a3e7989c6_35 : Rule := ⟨"", "市和区（市、县）人民政府", .duty, "统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息"⟩
theorem rule_493a3e7989c6_35 (e : Evidence) :
    review check_493a3e7989c6_35 e = .confirmed ↔ verified check_493a3e7989c6_35 e :=
  verified_iff check_493a3e7989c6_35 e
example : tests check_493a3e7989c6_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
