import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十三条（节选）　市、区县（自治县）人民政府对在推进开放工作中取得重大成绩和突出贡献的单位和个人，予以表彰奖励。
表彰奖励适用对象核对
-/
def check_6021afe05ab6_43 : Rule :=
  ⟨"市、区县（自治县）人民政府对", "在推进开放工作中取得重大成绩和突出贡献的", true, true, "，予以", .combined⟩
theorem rule_6021afe05ab6_43 (e : Evidence) :
    review check_6021afe05ab6_43 e = .combined ↔ ready check_6021afe05ab6_43 e :=
  ready_iff check_6021afe05ab6_43 e
example : tests check_6021afe05ab6_43 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第六条（节选）　对在大足石刻保护工作中作出突出贡献的单位和个人，按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_b84bd87824c1_6 : Rule :=
  ⟨"对", "在大足石刻保护工作中作出突出贡献的", true, true, "，按照有关规定给予", .combined⟩
theorem rule_b84bd87824c1_6 (e : Evidence) :
    review check_b84bd87824c1_6 e = .combined ↔ ready check_b84bd87824c1_6 e :=
  ready_iff check_b84bd87824c1_6 e
example : tests check_b84bd87824c1_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五条（节选）　对保护妇女合法权益作出突出成绩和贡献的单位、个人，各级人民政府及有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9d665c54bbbc_5 : Rule :=
  ⟨"对", "保护妇女合法权益作出突出成绩和贡献的", true, true, "，各级人民政府及有关部门应当给予", .both⟩
theorem rule_9d665c54bbbc_5 (e : Evidence) :
    review check_9d665c54bbbc_5 e = .both ↔ ready check_9d665c54bbbc_5 e :=
  ready_iff check_9d665c54bbbc_5 e
example : tests check_9d665c54bbbc_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第十四条（节选）　对在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广应用安全生产先进科学技术、安全生产监督管理等方面取得显著成绩的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a76a38920ba6_14 : Rule :=
  ⟨"对", "在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广应用安全生产先进科学技术、安全生产监督管理等方面取得显著成绩的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_a76a38920ba6_14 (e : Evidence) :
    review check_a76a38920ba6_14 e = .listed ↔ ready check_a76a38920ba6_14 e :=
  ready_iff check_a76a38920ba6_14 e
example : tests check_a76a38920ba6_14 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第八条（节选）　对在农业技术推广工作中做出贡献的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_103868b70616_8 : Rule :=
  ⟨"对", "在农业技术推广工作中做出贡献的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_103868b70616_8 (e : Evidence) :
    review check_103868b70616_8 e = .both ↔ ready check_103868b70616_8 e :=
  ready_iff check_103868b70616_8 e
example : tests check_103868b70616_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第三十条（节选）　对川剧保护传承作出突出贡献的单位和个人，由市、区县（自治县）人民政府按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4efb20da22f9_30 : Rule :=
  ⟨"对", "川剧保护传承作出突出贡献的", true, true, "，由市、区县（自治县）人民政府按照国家和本市有关规定给予", .listed⟩
theorem rule_4efb20da22f9_30 (e : Evidence) :
    review check_4efb20da22f9_30 e = .listed ↔ ready check_4efb20da22f9_30 e :=
  ready_iff check_4efb20da22f9_30 e
example : tests check_4efb20da22f9_30 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第七条（节选）　市、区县（自治县）人民政府按照国家有关规定，对在水文工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0a720ed8e961_7 : Rule :=
  ⟨"市、区县（自治县）人民政府按照国家有关规定，对", "在水文工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_0a720ed8e961_7 (e : Evidence) :
    review check_0a720ed8e961_7 e = .both ↔ ready check_0a720ed8e961_7 e :=
  ready_iff check_0a720ed8e961_7 e
example : tests check_0a720ed8e961_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十一条（节选）　市、区县（自治县）人民政府对在知识产权保护和促进工作中作出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_cadb0a146849_11 : Rule :=
  ⟨"市、区县（自治县）人民政府对", "在知识产权保护和促进工作中作出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_cadb0a146849_11 (e : Evidence) :
    review check_cadb0a146849_11 e = .listed ↔ ready check_cadb0a146849_11 e :=
  ready_iff check_cadb0a146849_11 e
example : tests check_cadb0a146849_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第七条（节选）　对在自然灾害避险转移准备、监测预警、转移实施等工作中作出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7204e72cd1df_7 : Rule :=
  ⟨"对", "在自然灾害避险转移准备、监测预警、转移实施等工作中作出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_7204e72cd1df_7 (e : Evidence) :
    review check_7204e72cd1df_7 e = .listed ↔ ready check_7204e72cd1df_7 e :=
  ready_iff check_7204e72cd1df_7 e
example : tests check_7204e72cd1df_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第八条（节选）　对道路交通安全工作有突出贡献的单位和个人，应当予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_01e10a361e8c_8 : Rule :=
  ⟨"对", "道路交通安全工作有突出贡献的", true, true, "，应当予以", .listed⟩
theorem rule_01e10a361e8c_8 (e : Evidence) :
    review check_01e10a361e8c_8 e = .listed ↔ ready check_01e10a361e8c_8 e :=
  ready_iff check_01e10a361e8c_8 e
example : tests check_01e10a361e8c_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第八条（节选）　市、区县（自治县）人民政府对在遗体和人体器官捐献工作中做出突出贡献的单位和个人按照规定给予表彰。
表彰适用对象核对
-/
def check_68808a260b78_8 : Rule :=
  ⟨"市、区县（自治县）人民政府对", "在遗体和人体器官捐献工作中做出突出贡献的", true, true, "按照规定给予", .praise⟩
theorem rule_68808a260b78_8 (e : Evidence) :
    review check_68808a260b78_8 e = .praise ↔ ready check_68808a260b78_8 e :=
  ready_iff check_68808a260b78_8 e
example : tests check_68808a260b78_8 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第七条（节选）　市、区县（自治县）人民政府应当对在防汛抗旱工作中做出突出贡献的单位和个人给予表彰。
表彰适用对象核对
-/
def check_fc6ab9ce9327_7 : Rule :=
  ⟨"市、区县（自治县）人民政府应当对", "在防汛抗旱工作中做出突出贡献的", true, true, "给予", .praise⟩
theorem rule_fc6ab9ce9327_7 (e : Evidence) :
    review check_fc6ab9ce9327_7 e = .praise ↔ ready check_fc6ab9ce9327_7 e :=
  ready_iff check_fc6ab9ce9327_7 e
example : tests check_fc6ab9ce9327_7 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
