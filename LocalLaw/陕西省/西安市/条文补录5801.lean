import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十九条（节选）　召开业主大会会议，业主委员会应当于会议召开十五日前将会议内容书面告知居民委员会。
书面办理要求核对
-/
def check_299bd6a0a564_19 : Rule :=
  ⟨"召开业主大会会议，业主委员会应当于会议召开十五日前将会议内容", false, .inform, "居民委员会", false⟩
theorem rule_299bd6a0a564_19 (e : Evidence) :
    review check_299bd6a0a564_19 e = .met ↔ complete check_299bd6a0a564_19 e :=
  review_iff check_299bd6a0a564_19 e
example : tests check_299bd6a0a564_19 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
