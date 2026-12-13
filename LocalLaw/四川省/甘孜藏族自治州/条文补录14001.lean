import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十条（节选）　根据灭火任务需要，申请调动航空灭火飞机。
实际情况和需要核对
-/
def check_e735523eaed2_40 : Rule :=
  ⟨"", .record, .need, "根据灭火任务需要", "申请调动航空灭火飞机"⟩
theorem rule_e735523eaed2_40 (e : Evidence) :
    review check_e735523eaed2_40 e = .matched ↔ confirmed check_e735523eaed2_40 e :=
  matched_iff check_e735523eaed2_40 e
example : tests check_e735523eaed2_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
