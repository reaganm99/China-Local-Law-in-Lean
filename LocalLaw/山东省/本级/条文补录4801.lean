import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第九条（节选）　对在人才发展促进中做出显著成绩的单位和个人，按照规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_1322f8e03c76_9 : Rule :=
  ⟨"对", "在人才发展促进中做出显著成绩的", true, true, "，按照规定给予", .combined⟩
theorem rule_1322f8e03c76_9 (e : Evidence) :
    review check_1322f8e03c76_9 e = .combined ↔ ready check_1322f8e03c76_9 e :=
  ready_iff check_1322f8e03c76_9 e
example : tests check_1322f8e03c76_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第二十条（节选）　对在传承弘扬沂蒙精神和促进沂蒙革命老区振兴发展中做出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6418edba96e6_20 : Rule :=
  ⟨"对", "在传承弘扬沂蒙精神和促进沂蒙革命老区振兴发展中做出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_6418edba96e6_20 (e : Evidence) :
    review check_6418edba96e6_20 e = .listed ↔ ready check_6418edba96e6_20 e :=
  ready_iff check_6418edba96e6_20 e
example : tests check_6418edba96e6_20 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第八条（节选）　对在养老服务中做出突出贡献的单位和个人，由县级以上人民政府和有关部门按照规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_04240c5e77a3_8 : Rule :=
  ⟨"对", "在养老服务中做出突出贡献的", true, true, "，由县级以上人民政府和有关部门按照规定给予", .both⟩
theorem rule_04240c5e77a3_8 (e : Evidence) :
    review check_04240c5e77a3_8 e = .both ↔ ready check_04240c5e77a3_8 e :=
  ready_iff check_04240c5e77a3_8 e
example : tests check_04240c5e77a3_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十条（节选）　对在农产品质量安全工作中做出突出贡献的单位和个人，由县级以上人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f1aa2e44d4e4_10 : Rule :=
  ⟨"对", "在农产品质量安全工作中做出突出贡献的", true, true, "，由县级以上人民政府按照国家和省有关规定给予", .both⟩
theorem rule_f1aa2e44d4e4_10 (e : Evidence) :
    review check_f1aa2e44d4e4_10 e = .both ↔ ready check_f1aa2e44d4e4_10 e :=
  ready_iff check_f1aa2e44d4e4_10 e
example : tests check_f1aa2e44d4e4_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第五十一条（节选）　对在发展现代农业和促进农民增收中发挥显著作用的农民专业合作社及其带头人，以及在扶持、指导和服务农民专业合作社发展中做出突出贡献的单位和个人，按照规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_902dd3cdc014_51 : Rule :=
  ⟨"对", "在发展现代农业和促进农民增收中发挥显著作用的农民专业合作社及其带头人，以及在扶持、指导和服务农民专业合作社发展中做出突出贡献的", true, true, "，按照规定给予", .combined⟩
theorem rule_902dd3cdc014_51 (e : Evidence) :
    review check_902dd3cdc014_51 e = .combined ↔ ready check_902dd3cdc014_51 e :=
  ready_iff check_902dd3cdc014_51 e
example : tests check_902dd3cdc014_51 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第六条（节选）　省、市人民政府对在纪念地保护、管理工作中做出突出成绩的单位和个人，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7effc0f8ff6e_6 : Rule :=
  ⟨"省、市人民政府对", "在纪念地保护、管理工作中做出突出成绩的", true, true, "，给予", .listed⟩
theorem rule_7effc0f8ff6e_6 (e : Evidence) :
    review check_7effc0f8ff6e_6 e = .listed ↔ ready check_7effc0f8ff6e_6 e :=
  ready_iff check_7effc0f8ff6e_6 e
example : tests check_7effc0f8ff6e_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第十二条（节选）　县级以上人民政府及其有关部门对在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f2944509df6c_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_f2944509df6c_12 (e : Evidence) :
    review check_f2944509df6c_12 e = .both ↔ ready check_f2944509df6c_12 e :=
  ready_iff check_f2944509df6c_12 e
example : tests check_f2944509df6c_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第十条（节选）　各级人民政府对在促进就业工作中作出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b44000a27e24_10 : Rule :=
  ⟨"各级人民政府对", "在促进就业工作中作出显著成绩的", true, true, "，给予", .both⟩
theorem rule_b44000a27e24_10 (e : Evidence) :
    review check_b44000a27e24_10 e = .both ↔ ready check_b44000a27e24_10 e :=
  ready_iff check_b44000a27e24_10 e
example : tests check_b44000a27e24_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十四条（节选）　对在工会劳动法律监督工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6d6846166020_24 : Rule :=
  ⟨"对", "在工会劳动法律监督工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .listed⟩
theorem rule_6d6846166020_24 (e : Evidence) :
    review check_6d6846166020_24 e = .listed ↔ ready check_6d6846166020_24 e :=
  ready_iff check_6d6846166020_24 e
example : tests check_6d6846166020_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第九条（节选）　对在文物保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_bf4fbe9dcf81_9 : Rule :=
  ⟨"对", "在文物保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_bf4fbe9dcf81_9 (e : Evidence) :
    review check_bf4fbe9dcf81_9 e = .listed ↔ ready check_bf4fbe9dcf81_9 e :=
  ready_iff check_bf4fbe9dcf81_9 e
example : tests check_bf4fbe9dcf81_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第九条（节选）　对在建筑节能工作中做出显著成绩的单位和个人，由县级以上人民政府或者住房城乡建设主管部门给予表彰。
表彰适用对象核对
-/
def check_0962f592862f_9 : Rule :=
  ⟨"对", "在建筑节能工作中做出显著成绩的", true, true, "，由县级以上人民政府或者住房城乡建设主管部门给予", .praise⟩
theorem rule_0962f592862f_9 (e : Evidence) :
    review check_0962f592862f_9 e = .praise ↔ ready check_0962f592862f_9 e :=
  ready_iff check_0962f592862f_9 e
example : tests check_0962f592862f_9 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十二条（节选）　县级以上人民政府对在特殊教育工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8055cd1bac91_12 : Rule :=
  ⟨"县级以上人民政府对", "在特殊教育工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_8055cd1bac91_12 (e : Evidence) :
    review check_8055cd1bac91_12 e = .listed ↔ ready check_8055cd1bac91_12 e :=
  ready_iff check_8055cd1bac91_12 e
example : tests check_8055cd1bac91_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在红十字事业发展中做出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4a2b9f1a077d_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在红十字事业发展中做出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_4a2b9f1a077d_7 (e : Evidence) :
    review check_4a2b9f1a077d_7 e = .listed ↔ ready check_4a2b9f1a077d_7 e :=
  ready_iff check_4a2b9f1a077d_7 e
example : tests check_4a2b9f1a077d_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第十条（节选）　对在推动绿色低碳高质量发展工作中取得显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_74e2876335f4_10 : Rule :=
  ⟨"对", "在推动绿色低碳高质量发展工作中取得显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_74e2876335f4_10 (e : Evidence) :
    review check_74e2876335f4_10 e = .listed ↔ ready check_74e2876335f4_10 e :=
  ready_iff check_74e2876335f4_10 e
example : tests check_74e2876335f4_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十条（节选）　对发展老年教育事业做出突出贡献的单位和个人，由县级以上人民政府按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_eee2441a15a0_10 : Rule :=
  ⟨"对", "发展老年教育事业做出突出贡献的", true, true, "，由县级以上人民政府按照有关规定给予", .listed⟩
theorem rule_eee2441a15a0_10 (e : Evidence) :
    review check_eee2441a15a0_10 e = .listed ↔ ready check_eee2441a15a0_10 e :=
  ready_iff check_eee2441a15a0_10 e
example : tests check_eee2441a15a0_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第七条（节选）　各级人民政府或者有关部门对在遗体捐献工作中作出突出成绩的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f5adfa62d31a_7 : Rule :=
  ⟨"各级人民政府或者有关部门对", "在遗体捐献工作中作出突出成绩的", true, true, "，应当给予", .listed⟩
theorem rule_f5adfa62d31a_7 (e : Evidence) :
    review check_f5adfa62d31a_7 e = .listed ↔ ready check_f5adfa62d31a_7 e :=
  ready_iff check_f5adfa62d31a_7 e
example : tests check_f5adfa62d31a_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第二十四条（节选）　县级以上人民政府对在院前急救工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3e6fad004101_24 : Rule :=
  ⟨"县级以上人民政府对", "在院前急救工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_3e6fad004101_24 (e : Evidence) :
    review check_3e6fad004101_24 e = .listed ↔ ready check_3e6fad004101_24 e :=
  ready_iff check_3e6fad004101_24 e
example : tests check_3e6fad004101_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第九条（节选）　对在黄河河道管理工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_538932b88f87_9 : Rule :=
  ⟨"对", "在黄河河道管理工作中做出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_538932b88f87_9 (e : Evidence) :
    review check_538932b88f87_9 e = .both ↔ ready check_538932b88f87_9 e :=
  ready_iff check_538932b88f87_9 e
example : tests check_538932b88f87_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
