import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十六条（节选）　职业技能等级评价结果获得人力资源和社会保障部门备案的企业和产业工人，可以按照规定获得相应政策支持。
可选办理依据核对
-/
def check_9dd47e6b6c41_16 : Rule :=
  ⟨"职业技能等级评价结果获得人力资源和社会保障部门备案的企业和产业工人，可以", true, "按照规定", "获得相应政策支持", .rules, false⟩
theorem rule_9dd47e6b6c41_16 (e : Evidence) :
    review check_9dd47e6b6c41_16 e = .met ↔ observed check_9dd47e6b6c41_16 e :=
  met_iff check_9dd47e6b6c41_16 e
example : tests check_9dd47e6b6c41_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十七条（节选）　物业服务合同期满或者物业服务企业中途退出的，物业服务企业应当按照规定办理移交手续，
明示办理依据核对
-/
def check_9df7081475d8_47 : Rule :=
  ⟨"物业服务合同期满或者物业服务企业中途退出的，物业服务企业应当", false, "按照规定", "办理移交手续", .rules, false⟩
theorem rule_9df7081475d8_47 (e : Evidence) :
    review check_9df7081475d8_47 e = .met ↔ observed check_9df7081475d8_47 e :=
  met_iff check_9df7081475d8_47 e
example : tests check_9df7081475d8_47 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
