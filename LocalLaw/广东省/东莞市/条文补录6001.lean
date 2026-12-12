import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第三条（节选）　养犬管理应当维护公共利益和公共秩序，遵循养犬人自律、政府监管、社会参与、公众监督相结合的原则。
并列行动分别核对
-/
def check_f7977615917f_3 : Rule :=
  ⟨"养犬管理应当", "维护公共利益和公共秩序", "", "遵循养犬人自律、政府监管、社会参与、公众监督相结合的原则", .must⟩
theorem rule_f7977615917f_3 (e : Evidence) :
    review check_f7977615917f_3 e = .met ↔ complete check_f7977615917f_3 e :=
  met_iff check_f7977615917f_3 e
example : tests check_f7977615917f_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十三条（节选）　一个物业管理区域应当且只能开立一个共有收益账户，不得以个人名义开立共有收益账户。
同案履行及禁止核对
-/
def check_0c0536d35958_53 : Rule :=
  ⟨"一个物业管理区域应当", "且只能开立一个共有收益账户", "不得", "以个人名义开立共有收益账户", .mustNot⟩
theorem rule_0c0536d35958_53 (e : Evidence) :
    review check_0c0536d35958_53 e = .met ↔ complete check_0c0536d35958_53 e :=
  met_iff check_0c0536d35958_53 e
example : tests check_0c0536d35958_53 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十九条（节选）　申请电动自行车登记的，车辆所有人或者车辆销售者应当现场交验车辆，并提交车辆所有人身份证明、车辆来历证明、合格证明或者进口凭证。
同案两步履行核对
-/
def check_005da758baf8_19 : Rule :=
  ⟨"申请电动自行车登记的，车辆所有人或者车辆销售者应当", "现场交验车辆", "并", "提交车辆所有人身份证明、车辆来历证明、合格证明或者进口凭证", .must⟩
theorem rule_005da758baf8_19 (e : Evidence) :
    review check_005da758baf8_19 e = .met ↔ complete check_005da758baf8_19 e :=
  met_iff check_005da758baf8_19 e
example : tests check_005da758baf8_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第三十四条（节选）　市文化主管部门、镇人民政府（街道办事处）应当依法受理，并将处理结果告知举报人或者投诉人。
同案两步履行核对
-/
def check_3dc571c50201_34 : Rule :=
  ⟨"市文化主管部门、镇人民政府（街道办事处）应当", "依法受理", "并", "将处理结果告知举报人或者投诉人", .must⟩
theorem rule_3dc571c50201_34 (e : Evidence) :
    review check_3dc571c50201_34 e = .met ↔ complete check_3dc571c50201_34 e :=
  met_iff check_3dc571c50201_34 e
example : tests check_3dc571c50201_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第九条（节选）　市人民政府、镇人民政府（街道办事处）应当推广使用先进的水污染防治和水源水质保护实用技术，倡导和鼓励清洁生产。
并列行动分别核对
-/
def check_9e981f3d65a4_9 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处）应当", "推广使用先进的水污染防治和水源水质保护实用技术", "", "倡导和鼓励清洁生产", .must⟩
theorem rule_9e981f3d65a4_9 (e : Evidence) :
    review check_9e981f3d65a4_9 e = .met ↔ complete check_9e981f3d65a4_9 e :=
  met_iff check_9e981f3d65a4_9 e
example : tests check_9e981f3d65a4_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
