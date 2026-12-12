import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十五条（节选）　县级以上人民政府职能部门需要委托社区服务管理机构办理临时性事务的，应当按照规定程序审核批准，
明示办理依据核对
-/
def check_9eca3a134421_15 : Rule :=
  ⟨"县级以上人民政府职能部门需要委托社区服务管理机构办理临时性事务的，应当", false, "按照规定程序", "审核批准", .process, false⟩
theorem rule_9eca3a134421_15 (e : Evidence) :
    review check_9eca3a134421_15 e = .met ↔ observed check_9eca3a134421_15 e :=
  met_iff check_9eca3a134421_15 e
example : tests check_9eca3a134421_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
