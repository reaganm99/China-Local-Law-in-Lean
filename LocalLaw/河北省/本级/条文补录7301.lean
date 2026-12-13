import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_f7dd40b06231_2 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、生态效益", "过程", []⟩
theorem rule_f7dd40b06231_2 (e : Evidence) :
    review check_f7dd40b06231_2 e = .matched ↔ fits check_f7dd40b06231_2 e :=
  matched_iff check_f7dd40b06231_2 e
example : tests check_f7dd40b06231_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二条（节选）　本条例所称农村集体经济组织，是指乡（镇）、村农民以生产资料及其它资产集体所有制形式建立的独立核算的经济组织。
定义的属类与限定语核对
-/
def check_42084d06dd79_2 : Rule :=
  ⟨"农村集体经济组织", "乡（镇）、村农民以生产资料及其它资产集体所有制形式建立的独立核算", "经济组织", []⟩
theorem rule_42084d06dd79_2 (e : Evidence) :
    review check_42084d06dd79_2 e = .matched ↔ fits check_42084d06dd79_2 e :=
  matched_iff check_42084d06dd79_2 e
example : tests check_42084d06dd79_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三条（节选）　本条例所称农民合作社，是指农业生产经营者和农业生产经营服务的提供者、利用者，在农村家庭承包经营基础上，自愿联合，自主创办，民主管理的互助性经济组织。
定义的属类与限定语核对
-/
def check_93c79d4d222c_3 : Rule :=
  ⟨"农民合作社", "农业生产经营者和农业生产经营服务的提供者、利用者，在农村家庭承包经营基础上，自愿联合，自主创办，民主管理", "互助性经济组织", []⟩
theorem rule_93c79d4d222c_3 (e : Evidence) :
    review check_93c79d4d222c_3 e = .matched ↔ fits check_93c79d4d222c_3 e :=
  matched_iff check_93c79d4d222c_3 e
example : tests check_93c79d4d222c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三条（节选）　本条例所称劳动和社会保障监察，是指县级以上人民政府劳动和社会保障行政部门依法对用人单位、就业服务机构及劳动者遵守劳动和社会保障法律、法规的情况进行监督检查，对违反劳动和社会保障法律、法规的行为依法进行处理的行政执法活动。
定义的属类与限定语核对
-/
def check_d625ad9909b8_3 : Rule :=
  ⟨"劳动和社会保障监察", "县级以上人民政府劳动和社会保障行政部门依法对用人单位、就业服务机构及劳动者遵守劳动和社会保障法律、法规的情况进行监督检查，对违反劳动和社会保障法律、法规的行为依法进行处理", "行政执法活动", []⟩
theorem rule_d625ad9909b8_3 (e : Evidence) :
    review check_d625ad9909b8_3 e = .matched ↔ fits check_d625ad9909b8_3 e :=
  matched_iff check_d625ad9909b8_3 e
example : tests check_d625ad9909b8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三十三条（节选）　本条例所称就业服务机构，是指从事职业介绍、职业技能鉴定及劳动和社会保障行政部门管辖的从事职业培训的就业服务机构。
定义的属类与限定语核对
-/
def check_d625ad9909b8_33 : Rule :=
  ⟨"就业服务机构", "从事职业介绍、职业技能鉴定及劳动和社会保障行政部门管辖的从事职业培训", "就业服务机构", []⟩
theorem rule_d625ad9909b8_33 (e : Evidence) :
    review check_d625ad9909b8_33 e = .matched ↔ fits check_d625ad9909b8_33 e :=
  matched_iff check_d625ad9909b8_33 e
example : tests check_d625ad9909b8_33 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三条（节选）　本条例所称的不正当竞争，是指经营者违反《中华人民共和国反不正当竞争法》和本条例的规定，损害其他经营者以及消费者的合法权益，扰乱市场经济秩序的行为。
定义的属类与限定语核对
-/
def check_6cd6b81ec9d7_3 : Rule :=
  ⟨"不正当竞争", "经营者违反《中华人民共和国反不正当竞争法》和本条例的规定，损害其他经营者以及消费者的合法权益，扰乱市场经济秩序", "行为", []⟩
theorem rule_6cd6b81ec9d7_3 (e : Evidence) :
    review check_6cd6b81ec9d7_3 e = .matched ↔ fits check_6cd6b81ec9d7_3 e :=
  matched_iff check_6cd6b81ec9d7_3 e
example : tests check_6cd6b81ec9d7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二条（节选）　本条例所称见义勇为是指在法定职责、法定义务之外，为保护国家利益、社会公共利益和他人的人身、财产安全，不顾个人安危，挺身而出的行为。
定义的属类与限定语核对
-/
def check_98777e5c8912_2 : Rule :=
  ⟨"见义勇为", "在法定职责、法定义务之外，为保护国家利益、社会公共利益和他人的人身、财产安全，不顾个人安危，挺身而出", "行为", []⟩
theorem rule_98777e5c8912_2 (e : Evidence) :
    review check_98777e5c8912_2 e = .matched ↔ fits check_98777e5c8912_2 e :=
  matched_iff check_98777e5c8912_2 e
example : tests check_98777e5c8912_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第七十三条（节选）　本办法所称贫困残疾人，是指纳入城乡最低生活保障范围的残疾人。
定义的属类与限定语核对
-/
def check_cfdf99c13294_73 : Rule :=
  ⟨"贫困残疾人", "纳入城乡最低生活保障范围", "残疾人", []⟩
theorem rule_cfdf99c13294_73 (e : Evidence) :
    review check_cfdf99c13294_73 e = .matched ↔ fits check_cfdf99c13294_73 e :=
  matched_iff check_cfdf99c13294_73 e
example : tests check_cfdf99c13294_73 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第二条（节选）　本条例所称封山育林，是指对山区和坝上地区人工造林困难或者具有乔、灌、草天然下种、萌芽、萌蘖能力的荒山荒地、采伐迹地、疏林地等，通过封禁和人工辅助措施，使其成为森林、灌木林或者灌草植被地的管理方式。
定义的属类与限定语核对
-/
def check_d9a14071480b_2 : Rule :=
  ⟨"封山育林", "对山区和坝上地区人工造林困难或者具有乔、灌、草天然下种、萌芽、萌蘖能力的荒山荒地、采伐迹地、疏林地等，通过封禁和人工辅助措施，使其成为森林、灌木林或者灌草植被地", "管理方式", []⟩
theorem rule_d9a14071480b_2 (e : Evidence) :
    review check_d9a14071480b_2 e = .matched ↔ fits check_d9a14071480b_2 e :=
  matched_iff check_d9a14071480b_2 e
example : tests check_d9a14071480b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三条（节选）　本条例所称志愿服务，是指经志愿服务组织安排，自愿、无偿为国家、社会和他人提供服务的公益行为。
定义的属类与限定语核对
-/
def check_7e0768fe959d_3 : Rule :=
  ⟨"志愿服务", "经志愿服务组织安排，自愿、无偿为国家、社会和他人提供服务", "公益行为", []⟩
theorem rule_7e0768fe959d_3 (e : Evidence) :
    review check_7e0768fe959d_3 e = .matched ↔ fits check_7e0768fe959d_3 e :=
  matched_iff check_7e0768fe959d_3 e
example : tests check_7e0768fe959d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十三条（节选）　本条例所称新闻活动，是指采集、编辑和发表新闻的行为。
定义的属类与限定语核对
-/
def check_8a75f6250797_43 : Rule :=
  ⟨"新闻活动", "采集、编辑和发表新闻", "行为", []⟩
theorem rule_8a75f6250797_43 (e : Evidence) :
    review check_8a75f6250797_43 e = .matched ↔ fits check_8a75f6250797_43 e :=
  matched_iff check_8a75f6250797_43 e
example : tests check_8a75f6250797_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十八条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_a72f1bb9e6b2_48 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_a72f1bb9e6b2_48 (e : Evidence) :
    review check_a72f1bb9e6b2_48 e = .matched ↔ fits check_a72f1bb9e6b2_48 e :=
  matched_iff check_a72f1bb9e6b2_48 e
example : tests check_a72f1bb9e6b2_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十七条（节选）　本办法所称选民是指登记参加选举村民委员会组成人员的公民。
定义的属类与限定语核对
-/
def check_861609c9625e_47 : Rule :=
  ⟨"选民", "登记参加选举村民委员会组成人员", "公民", []⟩
theorem rule_861609c9625e_47 (e : Evidence) :
    review check_861609c9625e_47 e = .matched ↔ fits check_861609c9625e_47 e :=
  matched_iff check_861609c9625e_47 e
example : tests check_861609c9625e_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三条（节选）　本条例所称民用建筑节能，是指居住建筑和公共建筑在保证使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗的活动。
定义的属类与限定语核对
-/
def check_b8f215997880_3 : Rule :=
  ⟨"民用建筑节能", "居住建筑和公共建筑在保证使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗", "活动", []⟩
theorem rule_b8f215997880_3 (e : Evidence) :
    review check_b8f215997880_3 e = .matched ↔ fits check_b8f215997880_3 e :=
  matched_iff check_b8f215997880_3 e
example : tests check_b8f215997880_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二条（节选）　本条例所称水文工作，是指对大气降水、地表水、土壤水、地下水动态和水环境进行监测、评价和预测的水事活动。
定义的属类与限定语核对
-/
def check_27b0267123e0_2 : Rule :=
  ⟨"水文工作", "对大气降水、地表水、土壤水、地下水动态和水环境进行监测、评价和预测", "水事活动", []⟩
theorem rule_27b0267123e0_2 (e : Evidence) :
    review check_27b0267123e0_2 e = .matched ↔ fits check_27b0267123e0_2 e :=
  matched_iff check_27b0267123e0_2 e
example : tests check_27b0267123e0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第七十四条（节选）　本条例所称港口，是指具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
定义的属类与限定语核对
-/
def check_eec7fa385f1c_74 : Rule :=
  ⟨"港口", "具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", []⟩
theorem rule_eec7fa385f1c_74 (e : Evidence) :
    review check_eec7fa385f1c_74 e = .matched ↔ fits check_eec7fa385f1c_74 e :=
  matched_iff check_eec7fa385f1c_74 e
example : tests check_eec7fa385f1c_74 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二条（节选）　本条例所称爱国卫生工作是指动员全民参与，消除危害健康因素，改善环境和生活质量，提高人民卫生素质，保护人民身体健康的社会性卫生活动。
定义的属类与限定语核对
-/
def check_b40629d06a8d_2 : Rule :=
  ⟨"爱国卫生工作", "动员全民参与，消除危害健康因素，改善环境和生活质量，提高人民卫生素质，保护人民身体健康", "社会性卫生活动", []⟩
theorem rule_b40629d06a8d_2 (e : Evidence) :
    review check_b40629d06a8d_2 e = .matched ↔ fits check_b40629d06a8d_2 e :=
  matched_iff check_b40629d06a8d_2 e
example : tests check_b40629d06a8d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第五十一条（节选）　本条例所称信用服务机构，是指依法设立，从事信用评级、咨询、风险控制等相关经营性活动，向社会提供信用产品的专业服务机构。
定义的属类与限定语核对
-/
def check_c80fa973b298_51 : Rule :=
  ⟨"信用服务机构", "依法设立，从事信用评级、咨询、风险控制等相关经营性活动，向社会提供信用产品", "专业服务机构", []⟩
theorem rule_c80fa973b298_51 (e : Evidence) :
    review check_c80fa973b298_51 e = .matched ↔ fits check_c80fa973b298_51 e :=
  matched_iff check_c80fa973b298_51 e
example : tests check_c80fa973b298_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第七十四条（节选）　本条例所称古树名木，是指百年以上树龄的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_9227b2ae6c0c_74 : Rule :=
  ⟨"古树名木", "百年以上树龄的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义", "树木", []⟩
theorem rule_9227b2ae6c0c_74 (e : Evidence) :
    review check_9227b2ae6c0c_74 e = .matched ↔ fits check_9227b2ae6c0c_74 e :=
  matched_iff check_9227b2ae6c0c_74 e
example : tests check_9227b2ae6c0c_74 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二条（节选）　本条例所称行政许可，是指行政机关根据公民、法人或者其他组织的申请，经依法审查，准予其从事特定活动的行为。
定义的属类与限定语核对
-/
def check_2575c7f92102_2 : Rule :=
  ⟨"行政许可", "行政机关根据公民、法人或者其他组织的申请，经依法审查，准予其从事特定活动", "行为", []⟩
theorem rule_2575c7f92102_2 (e : Evidence) :
    review check_2575c7f92102_2 e = .matched ↔ fits check_2575c7f92102_2 e :=
  matched_iff check_2575c7f92102_2 e
example : tests check_2575c7f92102_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
