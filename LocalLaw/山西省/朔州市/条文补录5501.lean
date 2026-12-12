import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十九条（节选）　副市长、本市出席省人民代表大会的代表出缺，在市人民代表大会闭会期间，由常务委员会依法个别任命、补选，也可由市人民代表大会补选。
依法办理主体核对
-/
def check_6dfd6f3d15ff_59 : Rule := ⟨"副市长、本市出席省人民代表大会的代表出缺，在市人民代表大会闭会期间，", "常务委员会", .assigned, "个别任命、补选，也可由市人民代表大会补选"⟩
theorem rule_6dfd6f3d15ff_59 (e : Evidence) :
    review check_6dfd6f3d15ff_59 e = .confirmed ↔ verified check_6dfd6f3d15ff_59 e :=
  verified_iff check_6dfd6f3d15ff_59 e
example : tests check_6dfd6f3d15ff_59 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
