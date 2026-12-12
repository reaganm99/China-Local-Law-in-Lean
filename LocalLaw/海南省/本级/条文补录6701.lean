import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十条（节选）　常务委员会联组会议、分组会议对议案或者有关的报告进行审议的时候，应当通知有关部门派人到会，
同一记录办理事项核对
-/
def check_03894ebd38e9_30 : Rule :=
  ⟨"常务委员会联组会议、分组会议对议案或者有关的报告进行审议的时候，应当", false, .actNotify, "有关部门派人到会"⟩
theorem rule_03894ebd38e9_30 (e : Evidence) :
    review check_03894ebd38e9_30 e = .matched ↔ backed check_03894ebd38e9_30 e :=
  matched_iff check_03894ebd38e9_30 e
example : tests check_03894ebd38e9_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十四条（节选）　辅警招聘工作应当遵循公开、平等、竞争、择优的原则，
同一记录办理事项核对
-/
def check_1f63e24732fc_14 : Rule :=
  ⟨"辅警招聘工作应当", false, .actFollow, "公开、平等、竞争、择优的原则"⟩
theorem rule_1f63e24732fc_14 (e : Evidence) :
    review check_1f63e24732fc_14 e = .matched ↔ backed check_1f63e24732fc_14 e :=
  matched_iff check_1f63e24732fc_14 e
example : tests check_1f63e24732fc_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第八条（节选）　老年人的子女及其他依法负有赡养、扶养义务的人员，应当履行对老年人经济供养、生活照料、精神慰藉等义务。
同一记录办理事项核对
-/
def check_0fd56186d8c8_8 : Rule :=
  ⟨"老年人的子女及其他依法负有赡养、扶养义务的人员，应当", false, .actFulfill, "对老年人经济供养、生活照料、精神慰藉等义务"⟩
theorem rule_0fd56186d8c8_8 (e : Evidence) :
    review check_0fd56186d8c8_8 e = .matched ↔ backed check_0fd56186d8c8_8 e :=
  matched_iff check_0fd56186d8c8_8 e
example : tests check_0fd56186d8c8_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十六条（节选）　市政设施行政主管部门应当设置热线电话，
同一记录办理事项核对
-/
def check_814bb514de71_16 : Rule :=
  ⟨"市政设施行政主管部门应当", false, .actSetUp, "热线电话"⟩
theorem rule_814bb514de71_16 (e : Evidence) :
    review check_814bb514de71_16 e = .matched ↔ backed check_814bb514de71_16 e :=
  matched_iff check_814bb514de71_16 e
example : tests check_814bb514de71_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十三条（节选）　市、县、自治县人民政府应当划定绿地区域，
同一记录办理事项核对
-/
def check_aeadc4615c3a_23 : Rule :=
  ⟨"市、县、自治县人民政府应当", false, .actDemarcate, "绿地区域"⟩
theorem rule_aeadc4615c3a_23 (e : Evidence) :
    review check_aeadc4615c3a_23 e = .matched ↔ backed check_aeadc4615c3a_23 e :=
  matched_iff check_aeadc4615c3a_23 e
example : tests check_aeadc4615c3a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第三十三条（节选）　教师应当遵守教师职业道德规范，
同一记录办理事项核对
-/
def check_ad1ec645f7f7_33 : Rule :=
  ⟨"教师应当", false, .actObserve, "教师职业道德规范"⟩
theorem rule_ad1ec645f7f7_33 (e : Evidence) :
    review check_ad1ec645f7f7_33 e = .matched ↔ backed check_ad1ec645f7f7_33 e :=
  matched_iff check_ad1ec645f7f7_33 e
example : tests check_ad1ec645f7f7_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十三条（节选）　委托流转的，委托方与受托方应当签订书面委托合同。
同一记录办理事项核对
-/
def check_12f4262db827_23 : Rule :=
  ⟨"委托流转的，委托方与受托方应当", false, .actSign, "书面委托合同"⟩
theorem rule_12f4262db827_23 (e : Evidence) :
    review check_12f4262db827_23 e = .matched ↔ backed check_12f4262db827_23 e :=
  matched_iff check_12f4262db827_23 e
example : tests check_12f4262db827_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十七条（节选）　人民法院在审理离婚案件时，对有未成年子女的夫妻双方，应当提供家庭教育指导。
同一记录办理事项核对
-/
def check_99cf8c9b3150_27 : Rule :=
  ⟨"人民法院在审理离婚案件时，对有未成年子女的夫妻双方，应当", false, .actSupply, "家庭教育指导"⟩
theorem rule_99cf8c9b3150_27 (e : Evidence) :
    review check_99cf8c9b3150_27 e = .matched ↔ backed check_99cf8c9b3150_27 e :=
  matched_iff check_99cf8c9b3150_27 e
example : tests check_99cf8c9b3150_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第十一条（节选）　集中采购部门集中类目录和分散采购项目中属于国家、省、市、县、自治县重点项目或者采购金额较大项目的，采购人应当采取公开招标的方式确定采购代理机构，
同一记录办理事项核对
-/
def check_fcd4a79e07d1_11 : Rule :=
  ⟨"集中采购部门集中类目录和分散采购项目中属于国家、省、市、县、自治县重点项目或者采购金额较大项目的，采购人应当", false, .actTake, "公开招标的方式确定采购代理机构"⟩
theorem rule_fcd4a79e07d1_11 (e : Evidence) :
    review check_fcd4a79e07d1_11 e = .matched ↔ backed check_fcd4a79e07d1_11 e :=
  matched_iff check_fcd4a79e07d1_11 e
example : tests check_fcd4a79e07d1_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十五条（节选）　大型、重点公共场所和风景区、公园的主要景点应当设立盲文简介和盲人手摸模型。
同一记录办理事项核对
-/
def check_557cbf929148_25 : Rule :=
  ⟨"大型、重点公共场所和风景区、公园的主要景点应当", false, .actCreate, "盲文简介和盲人手摸模型"⟩
theorem rule_557cbf929148_25 (e : Evidence) :
    review check_557cbf929148_25 e = .matched ↔ backed check_557cbf929148_25 e :=
  matched_iff check_557cbf929148_25 e
example : tests check_557cbf929148_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十四条（节选）　每年农历三月，为本省民族团结进步宣传月，各级人民政府应当开展各种民族团结进步宣传活动。
同一记录办理事项核对
-/
def check_682abff5c0bc_24 : Rule :=
  ⟨"每年农历三月，为本省民族团结进步宣传月，各级人民政府应当", false, .actCarryOut, "各种民族团结进步宣传活动"⟩
theorem rule_682abff5c0bc_24 (e : Evidence) :
    review check_682abff5c0bc_24 e = .matched ↔ backed check_682abff5c0bc_24 e :=
  matched_iff check_682abff5c0bc_24 e
example : tests check_682abff5c0bc_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十四条（节选）　在少数民族地区，应当开展适合当地民族特点的职业技术培训。
同一记录办理事项核对
-/
def check_467d15cffff0_14 : Rule :=
  ⟨"在少数民族地区，应当", false, .actCarryOut, "适合当地民族特点的职业技术培训"⟩
theorem rule_467d15cffff0_14 (e : Evidence) :
    review check_467d15cffff0_14 e = .matched ↔ backed check_467d15cffff0_14 e :=
  matched_iff check_467d15cffff0_14 e
example : tests check_467d15cffff0_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、依法、平等、诚信的原则。
同一记录办理事项核对
-/
def check_6f1dcee04ca7_4 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、依法、平等、诚信的原则"⟩
theorem rule_6f1dcee04ca7_4 (e : Evidence) :
    review check_6f1dcee04ca7_4 e = .matched ↔ backed check_6f1dcee04ca7_4 e :=
  matched_iff check_6f1dcee04ca7_4 e
example : tests check_6f1dcee04ca7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第六条（节选）　少数民族聚居镇人民政府中，应当配备一定比例的少数民族干部。
同一记录办理事项核对
-/
def check_3922394558f4_6 : Rule :=
  ⟨"少数民族聚居镇人民政府中，应当", false, .actEquip, "一定比例的少数民族干部"⟩
theorem rule_3922394558f4_6 (e : Evidence) :
    review check_3922394558f4_6 e = .matched ↔ backed check_3922394558f4_6 e :=
  matched_iff check_3922394558f4_6 e
example : tests check_3922394558f4_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十六条（节选）　残疾人联合会、老龄工作机构等可以组织残疾人、老年人等代表对本行政区域内的无障碍环境建设情况开展调查评估，
同一记录可选事项核对
-/
def check_a5a87b670d7f_26 : Rule :=
  ⟨"残疾人联合会、老龄工作机构等可以", true, .actOrganize, "残疾人、老年人等代表对本行政区域内的无障碍环境建设情况开展调查评估"⟩
theorem rule_a5a87b670d7f_26 (e : Evidence) :
    review check_a5a87b670d7f_26 e = .matched ↔ backed check_a5a87b670d7f_26 e :=
  matched_iff check_a5a87b670d7f_26 e
example : tests check_a5a87b670d7f_26 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十八条（节选）　提名推荐的候选人人数多于规定的候选人人数时，村民选举委员会应当召开选民大会，
同一记录办理事项核对
-/
def check_95be9d924bec_18 : Rule :=
  ⟨"提名推荐的候选人人数多于规定的候选人人数时，村民选举委员会应当", false, .actConvene, "选民大会"⟩
theorem rule_95be9d924bec_18 (e : Evidence) :
    review check_95be9d924bec_18 e = .matched ↔ backed check_95be9d924bec_18 e :=
  matched_iff check_95be9d924bec_18 e
example : tests check_95be9d924bec_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十二条（节选）　在松涛水库保护范围内，侵蚀沟道边缘的一定范围内以及25度以下坡耕地的一定坡间距，应当设置植物保护带。
同一记录办理事项核对
-/
def check_112288aac7f6_22 : Rule :=
  ⟨"在松涛水库保护范围内，侵蚀沟道边缘的一定范围内以及25度以下坡耕地的一定坡间距，应当", false, .actSetUp, "植物保护带"⟩
theorem rule_112288aac7f6_22 (e : Evidence) :
    review check_112288aac7f6_22 e = .matched ↔ backed check_112288aac7f6_22 e :=
  matched_iff check_112288aac7f6_22 e
example : tests check_112288aac7f6_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第三十条（节选）　市、县、自治县人民政府及其林业主管部门应当建立健全林木种子监督管理机制,加强林木种子执法队伍建设，
同一记录办理事项核对
-/
def check_b74b4ce88ee8_30 : Rule :=
  ⟨"市、县、自治县人民政府及其林业主管部门应当", false, .actBuildAndImprove, "林木种子监督管理机制,加强林木种子执法队伍建设"⟩
theorem rule_b74b4ce88ee8_30 (e : Evidence) :
    review check_b74b4ce88ee8_30 e = .matched ↔ backed check_b74b4ce88ee8_30 e :=
  matched_iff check_b74b4ce88ee8_30 e
example : tests check_b74b4ce88ee8_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第二十一条（节选）　被约谈的林长应当落实约谈提出的整改要求和整改措施。
同一记录办理事项核对
-/
def check_6da3d22aaf0e_21 : Rule :=
  ⟨"被约谈的林长应当", false, .actImplement, "约谈提出的整改要求和整改措施"⟩
theorem rule_6da3d22aaf0e_21 (e : Evidence) :
    review check_6da3d22aaf0e_21 e = .matched ↔ backed check_6da3d22aaf0e_21 e :=
  matched_iff check_6da3d22aaf0e_21 e
example : tests check_6da3d22aaf0e_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十七条（节选）　利用档案应当遵守查阅档案的有关规定，
同一记录办理事项核对
-/
def check_68bc4ca3ed03_17 : Rule :=
  ⟨"利用档案应当", false, .actObserve, "查阅档案的有关规定"⟩
theorem rule_68bc4ca3ed03_17 (e : Evidence) :
    review check_68bc4ca3ed03_17 e = .matched ↔ backed check_68bc4ca3ed03_17 e :=
  matched_iff check_68bc4ca3ed03_17 e
example : tests check_68bc4ca3ed03_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十九条（节选）　森林火灾扑灭后，当地人民政府森林防火指挥机构应当组织火灾扑救队伍对火灾现场进行全面检查、清理余火，
同一记录办理事项核对
-/
def check_e9152350f818_49 : Rule :=
  ⟨"森林火灾扑灭后，当地人民政府森林防火指挥机构应当", false, .actOrganize, "火灾扑救队伍对火灾现场进行全面检查、清理余火"⟩
theorem rule_e9152350f818_49 (e : Evidence) :
    review check_e9152350f818_49 e = .matched ↔ backed check_e9152350f818_49 e :=
  matched_iff check_e9152350f818_49 e
example : tests check_e9152350f818_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十八条（节选）　社区、学校、企业应当采取设立法制宣传栏等形式开展法制宣传。
同一记录办理事项核对
-/
def check_5f1c1849c1ef_18 : Rule :=
  ⟨"社区、学校、企业应当", false, .actTake, "设立法制宣传栏等形式开展法制宣传"⟩
theorem rule_5f1c1849c1ef_18 (e : Evidence) :
    review check_5f1c1849c1ef_18 e = .matched ↔ backed check_5f1c1849c1ef_18 e :=
  matched_iff check_5f1c1849c1ef_18 e
example : tests check_5f1c1849c1ef_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第六条（节选）　外国的组织或者个人在本省行政区域内从事测绘地理信息活动，应当遵守国家有关规定，
同一记录办理事项核对
-/
def check_259d9aa9d1dc_6 : Rule :=
  ⟨"外国的组织或者个人在本省行政区域内从事测绘地理信息活动，应当", false, .actObserve, "国家有关规定"⟩
theorem rule_259d9aa9d1dc_6 (e : Evidence) :
    review check_259d9aa9d1dc_6 e = .matched ↔ backed check_259d9aa9d1dc_6 e :=
  matched_iff check_259d9aa9d1dc_6 e
example : tests check_259d9aa9d1dc_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十四条（节选）　遇险船舶、设施、航空器及人员应当采取一切有效措施积极自救；
同一记录办理事项核对
-/
def check_40a5c8f5e54a_14 : Rule :=
  ⟨"遇险船舶、设施、航空器及人员应当", false, .actTake, "一切有效措施积极自救"⟩
theorem rule_40a5c8f5e54a_14 (e : Evidence) :
    review check_40a5c8f5e54a_14 e = .matched ↔ backed check_40a5c8f5e54a_14 e :=
  matched_iff check_40a5c8f5e54a_14 e
example : tests check_40a5c8f5e54a_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三十二条（节选）　各级爱卫会办事机构应当设置举报电话或信箱，
同一记录办理事项核对
-/
def check_1e8dbf9f5a46_32 : Rule :=
  ⟨"各级爱卫会办事机构应当", false, .actSetUp, "举报电话或信箱"⟩
theorem rule_1e8dbf9f5a46_32 (e : Evidence) :
    review check_1e8dbf9f5a46_32 e = .matched ↔ backed check_1e8dbf9f5a46_32 e :=
  matched_iff check_1e8dbf9f5a46_32 e
example : tests check_1e8dbf9f5a46_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十二条（节选）　生态环境监测和评价活动应当遵守生态环境监测和评价标准规范要求，
同一记录办理事项核对
-/
def check_764739cdae21_12 : Rule :=
  ⟨"生态环境监测和评价活动应当", false, .actObserve, "生态环境监测和评价标准规范要求"⟩
theorem rule_764739cdae21_12 (e : Evidence) :
    review check_764739cdae21_12 e = .matched ↔ backed check_764739cdae21_12 e :=
  matched_iff check_764739cdae21_12 e
example : tests check_764739cdae21_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十六条（节选）　因不可抗力或者政府原因，需要继续延长保留期的，探矿权人应当提交能够说明原因的相关证明材料。
同一记录办理事项核对
-/
def check_06c0be1e6aae_26 : Rule :=
  ⟨"因不可抗力或者政府原因，需要继续延长保留期的，探矿权人应当", false, .actSubmit, "能够说明原因的相关证明材料"⟩
theorem rule_06c0be1e6aae_26 (e : Evidence) :
    review check_06c0be1e6aae_26 e = .matched ↔ backed check_06c0be1e6aae_26 e :=
  matched_iff check_06c0be1e6aae_26 e
example : tests check_06c0be1e6aae_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第七条（节选）　网格内应当配备网格员，
同一记录办理事项核对
-/
def check_60bfad2c2212_7 : Rule :=
  ⟨"网格内应当", false, .actEquip, "网格员"⟩
theorem rule_60bfad2c2212_7 (e : Evidence) :
    review check_60bfad2c2212_7 e = .matched ↔ backed check_60bfad2c2212_7 e :=
  matched_iff check_60bfad2c2212_7 e
example : tests check_60bfad2c2212_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第四条（节选）　省人民政府和有规章制定权的市人民政府制定规章时，应当遵循过罚相当的原则，
同一记录办理事项核对
-/
def check_22b3a6690805_4 : Rule :=
  ⟨"省人民政府和有规章制定权的市人民政府制定规章时，应当", false, .actFollow, "过罚相当的原则"⟩
theorem rule_22b3a6690805_4 (e : Evidence) :
    review check_22b3a6690805_4 e = .matched ↔ backed check_22b3a6690805_4 e :=
  matched_iff check_22b3a6690805_4 e
example : tests check_22b3a6690805_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十三条（节选）　重点旅游景区景点，较大的车站、机场、港口、高等院校和宾馆等地点，应当设置提供邮政普遍服务的邮政营业场所。
同一记录办理事项核对
-/
def check_54f7ec134c97_23 : Rule :=
  ⟨"重点旅游景区景点，较大的车站、机场、港口、高等院校和宾馆等地点，应当", false, .actSetUp, "提供邮政普遍服务的邮政营业场所"⟩
theorem rule_54f7ec134c97_23 (e : Evidence) :
    review check_54f7ec134c97_23 e = .matched ↔ backed check_54f7ec134c97_23 e :=
  matched_iff check_54f7ec134c97_23 e
example : tests check_54f7ec134c97_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十四条（节选）　国际船舶登记机构应当建立国际船舶登记信息记录簿，
同一记录办理事项核对
-/
def check_b4a055744cc3_14 : Rule :=
  ⟨"国际船舶登记机构应当", false, .actBuild, "国际船舶登记信息记录簿"⟩
theorem rule_b4a055744cc3_14 (e : Evidence) :
    review check_b4a055744cc3_14 e = .matched ↔ backed check_b4a055744cc3_14 e :=
  matched_iff check_b4a055744cc3_14 e
example : tests check_b4a055744cc3_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十七条（节选）　已办理临时船舶所有权登记的国际船舶，申请办理国际船舶抵押权登记的，抵押权人应当提交确认书，
同一记录办理事项核对
-/
def check_b4a055744cc3_17 : Rule :=
  ⟨"已办理临时船舶所有权登记的国际船舶，申请办理国际船舶抵押权登记的，抵押权人应当", false, .actSubmit, "确认书"⟩
theorem rule_b4a055744cc3_17 (e : Evidence) :
    review check_b4a055744cc3_17 e = .matched ↔ backed check_b4a055744cc3_17 e :=
  matched_iff check_b4a055744cc3_17 e
example : tests check_b4a055744cc3_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
