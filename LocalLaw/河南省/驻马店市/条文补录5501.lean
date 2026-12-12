import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第三十六条（节选）　根据饮用水水源保护工作的需要，生态环境、水行政等主管部门可以依法将本部门行政处罚权委托水库管理机构。
依法许可事项核对
-/
def check_21aab0de83b8_36 : Rule := ⟨"根据饮用水水源保护工作的需要，", "生态环境、水行政等主管部门", .permission, "将本部门行政处罚权委托水库管理机构"⟩
theorem rule_21aab0de83b8_36 (e : Evidence) :
    review check_21aab0de83b8_36 e = .confirmed ↔ verified check_21aab0de83b8_36 e :=
  verified_iff check_21aab0de83b8_36 e
example : tests check_21aab0de83b8_36 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
