import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第八条（节选）　维护管理责任人不明确或者有争议的，由所在区的人民政府依法协调处理。
依法办理主体核对
-/
def check_d2c355d8f302_8 : Rule := ⟨"维护管理责任人不明确或者有争议的，", "所在区的人民政府", .assigned, "协调处理"⟩
theorem rule_d2c355d8f302_8 (e : Evidence) :
    review check_d2c355d8f302_8 e = .confirmed ↔ verified check_d2c355d8f302_8 e :=
  verified_iff check_d2c355d8f302_8 e
example : tests check_d2c355d8f302_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
