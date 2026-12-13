import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第二十条（节选）　罚款应当使用财政部门统一印制的罚款收据，并全部缴同级财政。
同案两步履行核对
-/
def check_75da99fbd1ba_20 : Rule :=
  ⟨"罚款应当", "使用财政部门统一印制的罚款收据", "并", "全部缴同级财政", .must⟩
theorem rule_75da99fbd1ba_20 (e : Evidence) :
    review check_75da99fbd1ba_20 e = .met ↔ complete check_75da99fbd1ba_20 e :=
  met_iff check_75da99fbd1ba_20 e
example : tests check_75da99fbd1ba_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
