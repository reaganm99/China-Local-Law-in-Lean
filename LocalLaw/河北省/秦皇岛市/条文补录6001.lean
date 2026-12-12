import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第八条（节选）　有关行业协会、动物保护组织等社会团体应当积极倡导依法文明科学养犬，协助做好养犬管理的宣传教育等工作。
并列行动分别核对
-/
def check_f0827efcffa1_8 : Rule :=
  ⟨"有关行业协会、动物保护组织等社会团体应当", "积极倡导依法文明科学养犬", "", "协助做好养犬管理的宣传教育等工作", .must⟩
theorem rule_f0827efcffa1_8 (e : Evidence) :
    review check_f0827efcffa1_8 e = .met ↔ complete check_f0827efcffa1_8 e :=
  met_iff check_f0827efcffa1_8 e
example : tests check_f0827efcffa1_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十三条（节选）　新时代文明实践所（站）、爱国主义教育基地、科普教育基地、图书馆、博物馆、文化馆、青少年活动中心、妇女儿童活动中心、基层综合性文化服务中心等单位，应当开展文明行为宣传引导活动，培养公民的文明意识和文明行为习惯。
并列行动分别核对
-/
def check_c340d8a07de7_23 : Rule :=
  ⟨"新时代文明实践所（站）、爱国主义教育基地、科普教育基地、图书馆、博物馆、文化馆、青少年活动中心、妇女儿童活动中心、基层综合性文化服务中心等单位，应当", "开展文明行为宣传引导活动", "", "培养公民的文明意识和文明行为习惯", .must⟩
theorem rule_c340d8a07de7_23 (e : Evidence) :
    review check_c340d8a07de7_23 e = .met ↔ complete check_c340d8a07de7_23 e :=
  met_iff check_c340d8a07de7_23 e
example : tests check_c340d8a07de7_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十五条（节选）　列入旅游行程中的收费景区不安排进入游览的，旅行社应当在旅游合同中注明并在签订旅游合同时提示旅游者，不得采用模糊或者不确定用语误导、欺骗旅游者。
同案履行及禁止核对
-/
def check_c815a808ddc9_15 : Rule :=
  ⟨"列入旅游行程中的收费景区不安排进入游览的，旅行社应当", "在旅游合同中注明并在签订旅游合同时提示旅游者", "不得", "采用模糊或者不确定用语误导、欺骗旅游者", .mustNot⟩
theorem rule_c815a808ddc9_15 (e : Evidence) :
    review check_c815a808ddc9_15 e = .met ↔ complete check_c815a808ddc9_15 e :=
  met_iff check_c815a808ddc9_15 e
example : tests check_c815a808ddc9_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第二十九条（节选）　在海水浴场内开展文化、娱乐、健身等大型群众性活动的组织者，应当与海水浴场经营管理单位协商确定活动举办地点和区域范围，并依照《大型群众性活动安全管理条例》《营业性演出管理条例》等的规定办理相关手续。
同案两步履行核对
-/
def check_89e5066661fc_29 : Rule :=
  ⟨"在海水浴场内开展文化、娱乐、健身等大型群众性活动的组织者，应当", "与海水浴场经营管理单位协商确定活动举办地点和区域范围", "并", "依照《大型群众性活动安全管理条例》《营业性演出管理条例》等的规定办理相关手续", .must⟩
theorem rule_89e5066661fc_29 (e : Evidence) :
    review check_89e5066661fc_29 e = .met ↔ complete check_89e5066661fc_29 e :=
  met_iff check_89e5066661fc_29 e
example : tests check_89e5066661fc_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第九条（节选）　耕地毗邻长城的，耕种作业应当符合长城保护要求，不得危及长城安全。
同案履行及禁止核对
-/
def check_c9e49466a76d_9 : Rule :=
  ⟨"耕地毗邻长城的，耕种作业应当", "符合长城保护要求", "不得", "危及长城安全", .mustNot⟩
theorem rule_c9e49466a76d_9 (e : Evidence) :
    review check_c9e49466a76d_9 e = .met ↔ complete check_c9e49466a76d_9 e :=
  met_iff check_c9e49466a76d_9 e
example : tests check_c9e49466a76d_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
