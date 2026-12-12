import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十七条（节选）　经依法批准的城乡规划的修改，应当符合《中华人民共和国城乡规划法》《辽宁省实施〈中华人民共和国城乡规划法〉办法》和本条例等法律法规规定的条件，并按照规定的权限和程序修改、审批和备案。
同案两步履行核对
-/
def check_afed4ad3c930_17 : Rule :=
  ⟨"经依法批准的城乡规划的修改，应当", "符合《中华人民共和国城乡规划法》《辽宁省实施〈中华人民共和国城乡规划法〉办法》和本条例等法律法规规定的条件", "并", "按照规定的权限和程序修改、审批和备案", .must⟩
theorem rule_afed4ad3c930_17 (e : Evidence) :
    review check_afed4ad3c930_17 e = .met ↔ complete check_afed4ad3c930_17 e :=
  met_iff check_afed4ad3c930_17 e
example : tests check_afed4ad3c930_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第十二条（节选）　在进行建设工程或者农业生产等活动中，任何单位或者个人发现红色资源，应当保护现场，并立即按照规定向有关部门报告。
同案两步履行核对
-/
def check_c4f8dae6f95c_12 : Rule :=
  ⟨"在进行建设工程或者农业生产等活动中，任何单位或者个人发现红色资源，应当", "保护现场", "并", "立即按照规定向有关部门报告", .must⟩
theorem rule_c4f8dae6f95c_12 (e : Evidence) :
    review check_c4f8dae6f95c_12 e = .met ↔ complete check_c4f8dae6f95c_12 e :=
  met_iff check_c4f8dae6f95c_12 e
example : tests check_c4f8dae6f95c_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
