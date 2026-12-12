import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十八条（节选）　物业经查验、交接后，发现隐蔽工程质量问题，影响房屋结构安全和正常使用的，由建设单位依法承担责任；
依法办理主体核对
-/
def check_f185a5f37f86_38 : Rule := ⟨"物业经查验、交接后，发现隐蔽工程质量问题，影响房屋结构安全和正常使用的，", "建设单位", .assigned, "承担责任"⟩
theorem rule_f185a5f37f86_38 (e : Evidence) :
    review check_f185a5f37f86_38 e = .confirmed ↔ verified check_f185a5f37f86_38 e :=
  verified_iff check_f185a5f37f86_38 e
example : tests check_f185a5f37f86_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
