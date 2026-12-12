import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十五条（节选）　市、县（区）人民检察院应当依法在非物质文化遗产保护和保存相关领域开展公益诉讼。
依法履行事项核对
-/
def check_d51081f77de1_25 : Rule := ⟨"", "市、县（区）人民检察院", .duty, "在非物质文化遗产保护和保存相关领域开展公益诉讼"⟩
theorem rule_d51081f77de1_25 (e : Evidence) :
    review check_d51081f77de1_25 e = .confirmed ↔ verified check_d51081f77de1_25 e :=
  verified_iff check_d51081f77de1_25 e
example : tests check_d51081f77de1_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
