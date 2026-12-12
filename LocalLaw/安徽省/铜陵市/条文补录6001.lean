import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十二条（节选）　工业遗产的修缮、改造应当符合工业遗产保护要求，并提前征求市文物行政主管部门的意见。
同案两步履行核对
-/
def check_6215f8bd69db_22 : Rule :=
  ⟨"工业遗产的修缮、改造应当", "符合工业遗产保护要求", "并", "提前征求市文物行政主管部门的意见", .must⟩
theorem rule_6215f8bd69db_22 (e : Evidence) :
    review check_6215f8bd69db_22 e = .met ↔ complete check_6215f8bd69db_22 e :=
  met_iff check_6215f8bd69db_22 e
example : tests check_6215f8bd69db_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
