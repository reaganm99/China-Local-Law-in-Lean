import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十一条（节选）　库区周边治理修复工程应当按照规定依法履行相关的审批手续。
明示办理依据核对
-/
def check_02bd70752234_21 : Rule :=
  ⟨"库区周边治理修复工程应当", false, "按照规定", "依法履行相关的审批手续", .rules, false⟩
theorem rule_02bd70752234_21 (e : Evidence) :
    review check_02bd70752234_21 e = .met ↔ observed check_02bd70752234_21 e :=
  met_iff check_02bd70752234_21 e
example : tests check_02bd70752234_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
