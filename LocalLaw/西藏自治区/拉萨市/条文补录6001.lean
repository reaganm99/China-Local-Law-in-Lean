import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十三条（节选）　市人大常委会会议审议撤职案时，提案人应当到会说明理由，并答复审议中提出的问题。
同案两步履行核对
-/
def check_bf5276af94bf_33 : Rule :=
  ⟨"市人大常委会会议审议撤职案时，提案人应当", "到会说明理由", "并", "答复审议中提出的问题", .must⟩
theorem rule_bf5276af94bf_33 (e : Evidence) :
    review check_bf5276af94bf_33 e = .met ↔ complete check_bf5276af94bf_33 e :=
  met_iff check_bf5276af94bf_33 e
example : tests check_bf5276af94bf_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十三条（节选）　向常务委员会提出议案，应当以国家通用语言文字和藏文书面提出，同时报送该议案的相关材料。
同案两步履行核对
-/
def check_53f650789672_13 : Rule :=
  ⟨"向常务委员会提出议案，应当", "以国家通用语言文字和藏文书面提出", "同时", "报送该议案的相关材料", .must⟩
theorem rule_53f650789672_13 (e : Evidence) :
    review check_53f650789672_13 e = .met ↔ complete check_53f650789672_13 e :=
  met_iff check_53f650789672_13 e
example : tests check_53f650789672_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十六条（节选）　常务委员会会议作出的决议、决定，通过的任免名单，报请西藏自治区人民代表大会常务委员会审议通过的地方性法规等，应当在《拉萨市人民代表大会常务委员会公报》上公告，并通过拉萨市新闻媒体向社会公布。
同案两步履行核对
-/
def check_53f650789672_46 : Rule :=
  ⟨"常务委员会会议作出的决议、决定，通过的任免名单，报请西藏自治区人民代表大会常务委员会审议通过的地方性法规等，应当", "在《拉萨市人民代表大会常务委员会公报》上公告", "并", "通过拉萨市新闻媒体向社会公布", .must⟩
theorem rule_53f650789672_46 (e : Evidence) :
    review check_53f650789672_46 e = .met ↔ complete check_53f650789672_46 e :=
  met_iff check_53f650789672_46 e
example : tests check_53f650789672_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十八条（节选）　提名人、推荐者应当向会议介绍候选人的基本情况和提名、推荐理由，并对代表提出的问题作必要的说明。
同案两步履行核对
-/
def check_ebd26707a46a_38 : Rule :=
  ⟨"提名人、推荐者应当", "向会议介绍候选人的基本情况和提名、推荐理由", "并", "对代表提出的问题作必要的说明", .must⟩
theorem rule_ebd26707a46a_38 (e : Evidence) :
    review check_ebd26707a46a_38 e = .met ↔ complete check_ebd26707a46a_38 e :=
  met_iff check_ebd26707a46a_38 e
example : tests check_ebd26707a46a_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第八条（节选）　以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须经本单位负责人批准，并在申请书上签名和加盖该单位的公章。
同案两步履行核对
-/
def check_4ea976024e74_8 : Rule :=
  ⟨"以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须", "经本单位负责人批准", "并", "在申请书上签名和加盖该单位的公章", .must⟩
theorem rule_4ea976024e74_8 (e : Evidence) :
    review check_4ea976024e74_8 e = .met ↔ complete check_4ea976024e74_8 e :=
  met_iff check_4ea976024e74_8 e
example : tests check_4ea976024e74_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十五条（节选）　维修、清疏排水管道、沟渠，维修、更换路灯、电线杆及其它公共设施所产生的废弃物和城市道路绿化带栽培、修剪树木或者花卉等作业所产生的枝叶、泥土，作业单位或者城市绿地养护单位应当按照规定及时清除，不得乱堆乱放。
同案履行及禁止核对
-/
def check_bd5b83cfad63_35 : Rule :=
  ⟨"维修、清疏排水管道、沟渠，维修、更换路灯、电线杆及其它公共设施所产生的废弃物和城市道路绿化带栽培、修剪树木或者花卉等作业所产生的枝叶、泥土，作业单位或者城市绿地养护单位应当", "按照规定及时清除", "不得", "乱堆乱放", .mustNot⟩
theorem rule_bd5b83cfad63_35 (e : Evidence) :
    review check_bd5b83cfad63_35 e = .met ↔ complete check_bd5b83cfad63_35 e :=
  met_iff check_bd5b83cfad63_35 e
example : tests check_bd5b83cfad63_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十二条（节选）　因建设施工、拆除建筑物和房屋修缮、装修等产生的建筑垃圾、渣土等废弃物应当单独堆放，不得倒入生活垃圾收集站。
同案履行及禁止核对
-/
def check_bd5b83cfad63_42 : Rule :=
  ⟨"因建设施工、拆除建筑物和房屋修缮、装修等产生的建筑垃圾、渣土等废弃物应当", "单独堆放", "不得", "倒入生活垃圾收集站", .mustNot⟩
theorem rule_bd5b83cfad63_42 (e : Evidence) :
    review check_bd5b83cfad63_42 e = .met ↔ complete check_bd5b83cfad63_42 e :=
  met_iff check_bd5b83cfad63_42 e
example : tests check_bd5b83cfad63_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第八条（节选）　产生建筑垃圾的单位和个人，应当承担处置建筑垃圾的责任，并交纳处置费用。
同案两步履行核对
-/
def check_d62f32ccbf35_8 : Rule :=
  ⟨"产生建筑垃圾的单位和个人，应当", "承担处置建筑垃圾的责任", "并", "交纳处置费用", .must⟩
theorem rule_d62f32ccbf35_8 (e : Evidence) :
    review check_d62f32ccbf35_8 e = .met ↔ complete check_d62f32ccbf35_8 e :=
  met_iff check_d62f32ccbf35_8 e
example : tests check_d62f32ccbf35_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第六条（节选）　城关区人民政府、市国土资源规划时，涉及到管理和保护湿地的，应当与湿地保护规划衔接一致，并符合有关法律法规的规定。
同案两步履行核对
-/
def check_49b6eea29375_6 : Rule :=
  ⟨"城关区人民政府、市国土资源规划时，涉及到管理和保护湿地的，应当", "与湿地保护规划衔接一致", "并", "符合有关法律法规的规定", .must⟩
theorem rule_49b6eea29375_6 (e : Evidence) :
    review check_49b6eea29375_6 e = .met ↔ complete check_49b6eea29375_6 e :=
  met_iff check_49b6eea29375_6 e
example : tests check_49b6eea29375_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
