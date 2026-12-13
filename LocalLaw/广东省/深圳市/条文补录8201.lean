import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第九条（节选）　计划预算委员会进行初步审查时，应当举行全体会议，
参照事件与行动次序核对
-/
def check_4900fe93bf39_9 : Rule :=
  ⟨"计划预算委员会进行初步审查", .during, .duty, "举行全体会议"⟩
theorem rule_4900fe93bf39_9 (e : Evidence) :
    review check_4900fe93bf39_9 e = present check_4900fe93bf39_9.mode ↔ matched check_4900fe93bf39_9 e :=
  present_iff check_4900fe93bf39_9 e
example : tests check_4900fe93bf39_9 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十三条（节选）　受援人通过虚假陈述或者提供虚假申请材料骗取法律援助的，应当支付由此产生的法律援助费用，
条件与行为同案核对
-/
def check_f5ff2b8418a7_53 : Rule :=
  ⟨"受援人通过虚假陈述或者提供虚假申请材料骗取法律援助", .condition, .duty, "支付由此产生的法律援助费用"⟩
theorem rule_f5ff2b8418a7_53 (e : Evidence) :
    review check_f5ff2b8418a7_53 e = present check_f5ff2b8418a7_53.mode ↔ matched check_f5ff2b8418a7_53 e :=
  present_iff check_f5ff2b8418a7_53 e
example : tests check_f5ff2b8418a7_53 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十七条（节选）　深圳大运会知识产权权利人发现其权利被侵犯的，可以向市场监管部门和海关等投诉，
条件与行为同案核对
-/
def check_dfaa6934c8e3_17 : Rule :=
  ⟨"深圳大运会知识产权权利人发现其权利被侵犯", .condition, .option, "向市场监管部门和海关等投诉"⟩
theorem rule_dfaa6934c8e3_17 (e : Evidence) :
    review check_dfaa6934c8e3_17 e = present check_dfaa6934c8e3_17.mode ↔ matched check_dfaa6934c8e3_17 e :=
  present_iff check_dfaa6934c8e3_17 e
example : tests check_dfaa6934c8e3_17 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
