import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第九条（节选）　经批准的村庄规划，应当严格执行，不得擅自修改。
同案履行及禁止核对
-/
def check_ae0edef0af31_9 : Rule :=
  ⟨"经批准的村庄规划，应当", "严格执行", "不得", "擅自修改", .mustNot⟩
theorem rule_ae0edef0af31_9 (e : Evidence) :
    review check_ae0edef0af31_9 e = .met ↔ complete check_ae0edef0af31_9 e :=
  met_iff check_ae0edef0af31_9 e
example : tests check_ae0edef0af31_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第十六条（节选）　运输城市建筑垃圾应当按照规定的方式、路线、时间等进行，不得沿途丢弃、抛撒、遗撒。
同案履行及禁止核对
-/
def check_28ac0bec9152_16 : Rule :=
  ⟨"运输城市建筑垃圾应当", "按照规定的方式、路线、时间等进行", "不得", "沿途丢弃、抛撒、遗撒", .mustNot⟩
theorem rule_28ac0bec9152_16 (e : Evidence) :
    review check_28ac0bec9152_16 e = .met ↔ complete check_28ac0bec9152_16 e :=
  met_iff check_28ac0bec9152_16 e
example : tests check_28ac0bec9152_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第八条（节选）　对雨水、污水管网混接、错接或者尚未实行雨水、污水分流的，市、县（市、区）人民政府应当组织相关部门制定改造计划，逐步实施到位。
并列行动分别核对
-/
def check_7d8ce92a3769_8 : Rule :=
  ⟨"对雨水、污水管网混接、错接或者尚未实行雨水、污水分流的，市、县（市、区）人民政府应当", "组织相关部门制定改造计划", "", "逐步实施到位", .must⟩
theorem rule_7d8ce92a3769_8 (e : Evidence) :
    review check_7d8ce92a3769_8 e = .met ↔ complete check_7d8ce92a3769_8 e :=
  met_iff check_7d8ce92a3769_8 e
example : tests check_7d8ce92a3769_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十二条（节选）　经批准同意的，作业人或者相关行为人应当提前通知电力设施所有人或者管理人到场进行安全指导，并全面落实安全防护方案。
同案两步履行核对
-/
def check_c4140f9d5dbf_12 : Rule :=
  ⟨"经批准同意的，作业人或者相关行为人应当", "提前通知电力设施所有人或者管理人到场进行安全指导", "并", "全面落实安全防护方案", .must⟩
theorem rule_c4140f9d5dbf_12 (e : Evidence) :
    review check_c4140f9d5dbf_12 e = .met ↔ complete check_c4140f9d5dbf_12 e :=
  met_iff check_c4140f9d5dbf_12 e
example : tests check_c4140f9d5dbf_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
