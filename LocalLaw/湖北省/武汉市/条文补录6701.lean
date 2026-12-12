import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十五条（节选）　风景区管委会应当设立景物、景点、景区保护说明标牌，
同一记录办理事项核对
-/
def check_423e666bec29_25 : Rule :=
  ⟨"风景区管委会应当", false, .actCreate, "景物、景点、景区保护说明标牌"⟩
theorem rule_423e666bec29_25 (e : Evidence) :
    review check_423e666bec29_25 e = .matched ↔ backed check_423e666bec29_25 e :=
  matched_iff check_423e666bec29_25 e
example : tests check_423e666bec29_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十九条（节选）　风景区管委会应当组织建立风景区内生产经营活动诚信档案。
同一记录办理事项核对
-/
def check_423e666bec29_49 : Rule :=
  ⟨"风景区管委会应当", false, .actOrganize, "建立风景区内生产经营活动诚信档案"⟩
theorem rule_423e666bec29_49 (e : Evidence) :
    review check_423e666bec29_49 e = .matched ↔ backed check_423e666bec29_49 e :=
  matched_iff check_423e666bec29_49 e
example : tests check_423e666bec29_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_e5f148387d01_44 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_e5f148387d01_44 (e : Evidence) :
    review check_e5f148387d01_44 e = .matched ↔ backed check_e5f148387d01_44 e :=
  matched_iff check_e5f148387d01_44 e
example : tests check_e5f148387d01_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第二十四条（节选）　住房租赁企业应当遵守反垄断、反不正当竞争、价格等有关法律、法规的规定，
同一记录办理事项核对
-/
def check_6d3113ccfabc_24 : Rule :=
  ⟨"住房租赁企业应当", false, .actObserve, "反垄断、反不正当竞争、价格等有关法律、法规的规定"⟩
theorem rule_6d3113ccfabc_24 (e : Evidence) :
    review check_6d3113ccfabc_24 e = .matched ↔ backed check_6d3113ccfabc_24 e :=
  matched_iff check_6d3113ccfabc_24 e
example : tests check_6d3113ccfabc_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三条（节选）　养老服务应当遵循政府主导、社会参与、家庭尽责、市场运作、保障基本、普惠多样的原则，
同一记录办理事项核对
-/
def check_44df46b30abd_3 : Rule :=
  ⟨"养老服务应当", false, .actFollow, "政府主导、社会参与、家庭尽责、市场运作、保障基本、普惠多样的原则"⟩
theorem rule_44df46b30abd_3 (e : Evidence) :
    review check_44df46b30abd_3 e = .matched ↔ backed check_44df46b30abd_3 e :=
  matched_iff check_44df46b30abd_3 e
example : tests check_44df46b30abd_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十六条（节选）　市、区人民政府应当完善社区养老服务体系，
同一记录办理事项核对
-/
def check_44df46b30abd_26 : Rule :=
  ⟨"市、区人民政府应当", false, .actImprove, "社区养老服务体系"⟩
theorem rule_44df46b30abd_26 (e : Evidence) :
    review check_44df46b30abd_26 e = .matched ↔ backed check_44df46b30abd_26 e :=
  matched_iff check_44df46b30abd_26 e
example : tests check_44df46b30abd_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十六条（节选）　重要基础设施、大型地下工程项目位于地质灾害易发区的，运营单位应当开展地质灾害监测和日常巡查，
同一记录办理事项核对
-/
def check_e1a445aef35f_26 : Rule :=
  ⟨"重要基础设施、大型地下工程项目位于地质灾害易发区的，运营单位应当", false, .actCarryOut, "地质灾害监测和日常巡查"⟩
theorem rule_e1a445aef35f_26 (e : Evidence) :
    review check_e1a445aef35f_26 e = .matched ↔ backed check_e1a445aef35f_26 e :=
  matched_iff check_e1a445aef35f_26 e
example : tests check_e1a445aef35f_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第五十六条（节选）　依法承担查处违法建设职责的部门和乡（镇）人民政府、区人民政府确定的部门或者机构应当建立健全日常巡查、检查制度，
同一记录办理事项核对
-/
def check_052e8e0f0cf3_56 : Rule :=
  ⟨"依法承担查处违法建设职责的部门和乡（镇）人民政府、区人民政府确定的部门或者机构应当", false, .actBuildAndImprove, "日常巡查、检查制度"⟩
theorem rule_052e8e0f0cf3_56 (e : Evidence) :
    review check_052e8e0f0cf3_56 e = .matched ↔ backed check_052e8e0f0cf3_56 e :=
  matched_iff check_052e8e0f0cf3_56 e
example : tests check_052e8e0f0cf3_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四条（节选）　城市综合管理应当遵循以人为本、服务为先、依法管理、科学高效、公众参与的原则。
同一记录办理事项核对
-/
def check_3af3303b7a9b_4 : Rule :=
  ⟨"城市综合管理应当", false, .actFollow, "以人为本、服务为先、依法管理、科学高效、公众参与的原则"⟩
theorem rule_3af3303b7a9b_4 (e : Evidence) :
    review check_3af3303b7a9b_4 e = .matched ↔ backed check_3af3303b7a9b_4 e :=
  matched_iff check_3af3303b7a9b_4 e
example : tests check_3af3303b7a9b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五条（节选）　城市绿化应当遵循因地制宜、合理布局，
同一记录办理事项核对
-/
def check_141d63126827_5 : Rule :=
  ⟨"城市绿化应当", false, .actFollow, "因地制宜、合理布局"⟩
theorem rule_141d63126827_5 (e : Evidence) :
    review check_141d63126827_5 e = .matched ↔ backed check_141d63126827_5 e :=
  matched_iff check_141d63126827_5 e
example : tests check_141d63126827_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十一条（节选）　对申请移栽、砍伐城市道路、公园绿地的树木五十株以上或者城市道路、公园绿地以外的树木一百株以上的，绿化主管部门应当组织专家对其必要性和可行性进行论证，
同一记录办理事项核对
-/
def check_141d63126827_41 : Rule :=
  ⟨"对申请移栽、砍伐城市道路、公园绿地的树木五十株以上或者城市道路、公园绿地以外的树木一百株以上的，绿化主管部门应当", false, .actOrganize, "专家对其必要性和可行性进行论证"⟩
theorem rule_141d63126827_41 (e : Evidence) :
    review check_141d63126827_41 e = .matched ↔ backed check_141d63126827_41 e :=
  matched_iff check_141d63126827_41 e
example : tests check_141d63126827_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十三条（节选）　基本生态控制线范围内的建设，应当遵循低强度、低密度、高绿量的建设要求，
同一记录办理事项核对
-/
def check_2d0221cc7fc0_23 : Rule :=
  ⟨"基本生态控制线范围内的建设，应当", false, .actFollow, "低强度、低密度、高绿量的建设要求"⟩
theorem rule_2d0221cc7fc0_23 (e : Evidence) :
    review check_2d0221cc7fc0_23 e = .matched ↔ backed check_2d0221cc7fc0_23 e :=
  matched_iff check_2d0221cc7fc0_23 e
example : tests check_2d0221cc7fc0_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十六条（节选）　中小企业应当遵守国家劳动安全、职业卫生、社会保障、资源、环保、质量、财政、税收、金融等方面的法律、法规，
同一记录办理事项核对
-/
def check_c73a0e131120_26 : Rule :=
  ⟨"中小企业应当", false, .actObserve, "国家劳动安全、职业卫生、社会保障、资源、环保、质量、财政、税收、金融等方面的法律、法规"⟩
theorem rule_c73a0e131120_26 (e : Evidence) :
    review check_c73a0e131120_26 e = .matched ↔ backed check_c73a0e131120_26 e :=
  matched_iff check_c73a0e131120_26 e
example : tests check_c73a0e131120_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第六条（节选）　建立一级财务管理的工会组织，应当设立工会经审会。
同一记录办理事项核对
-/
def check_c6bac84f89d1_6 : Rule :=
  ⟨"建立一级财务管理的工会组织，应当", false, .actCreate, "工会经审会"⟩
theorem rule_c6bac84f89d1_6 (e : Evidence) :
    review check_c6bac84f89d1_6 e = .matched ↔ backed check_c6bac84f89d1_6 e :=
  matched_iff check_c6bac84f89d1_6 e
example : tests check_c6bac84f89d1_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十五条（节选）　建设单位在委托建筑工程项目的规划、设计、施工和监理时，应当明确约定执行有关法律、法规的规定和建筑节能标准，
同一记录办理事项核对
-/
def check_72b048b017f6_15 : Rule :=
  ⟨"建设单位在委托建筑工程项目的规划、设计、施工和监理时，应当", false, .actSpecify, "约定执行有关法律、法规的规定和建筑节能标准"⟩
theorem rule_72b048b017f6_15 (e : Evidence) :
    review check_72b048b017f6_15 e = .matched ↔ backed check_72b048b017f6_15 e :=
  matched_iff check_72b048b017f6_15 e
example : tests check_72b048b017f6_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十五条（节选）　建筑物的所有权人或者使用人在装修、使用、维护、改造建筑过程中，应当遵守建筑节能的规定和要求，
同一记录办理事项核对
-/
def check_72b048b017f6_25 : Rule :=
  ⟨"建筑物的所有权人或者使用人在装修、使用、维护、改造建筑过程中，应当", false, .actObserve, "建筑节能的规定和要求"⟩
theorem rule_72b048b017f6_25 (e : Evidence) :
    review check_72b048b017f6_25 e = .matched ↔ backed check_72b048b017f6_25 e :=
  matched_iff check_72b048b017f6_25 e
example : tests check_72b048b017f6_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_365b5dc7a592_4 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_365b5dc7a592_4 (e : Evidence) :
    review check_365b5dc7a592_4 e = .matched ↔ backed check_365b5dc7a592_4 e :=
  matched_iff check_365b5dc7a592_4 e
example : tests check_365b5dc7a592_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第四条（节选）　任何组织和个人都应当遵守城乡规划，
同一记录办理事项核对
-/
def check_382b34c31b66_4 : Rule :=
  ⟨"任何组织和个人都应当", false, .actObserve, "城乡规划"⟩
theorem rule_382b34c31b66_4 (e : Evidence) :
    review check_382b34c31b66_4 e = .matched ↔ backed check_382b34c31b66_4 e :=
  matched_iff check_382b34c31b66_4 e
example : tests check_382b34c31b66_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十九条（节选）　收藏的文物应当设立专库保管，
同一记录办理事项核对
-/
def check_11341d9b6433_19 : Rule :=
  ⟨"收藏的文物应当", false, .actCreate, "专库保管"⟩
theorem rule_11341d9b6433_19 (e : Evidence) :
    review check_11341d9b6433_19 e = .matched ↔ backed check_11341d9b6433_19 e :=
  matched_iff check_11341d9b6433_19 e
example : tests check_11341d9b6433_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十二条（节选）　妇女联合会应当组织开展家庭教育指导，
同一记录办理事项核对
-/
def check_486b456528a5_42 : Rule :=
  ⟨"妇女联合会应当", false, .actOrganizeWork, "家庭教育指导"⟩
theorem rule_486b456528a5_42 (e : Evidence) :
    review check_486b456528a5_42 e = .matched ↔ backed check_486b456528a5_42 e :=
  matched_iff check_486b456528a5_42 e
example : tests check_486b456528a5_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十七条（节选）　有关部门和单位应当落实防暑降温保障措施，
同一记录办理事项核对
-/
def check_319b0441d5e1_17 : Rule :=
  ⟨"有关部门和单位应当", false, .actImplement, "防暑降温保障措施"⟩
theorem rule_319b0441d5e1_17 (e : Evidence) :
    review check_319b0441d5e1_17 e = .matched ↔ backed check_319b0441d5e1_17 e :=
  matched_iff check_319b0441d5e1_17 e
example : tests check_319b0441d5e1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十七条（节选）　直接从江河、湖泊、水库或者地下取水并需要申请取水许可证的新建、改建、扩建的建设项目，建设单位应当编制建设项目水资源论证报告书，
同一记录办理事项核对
-/
def check_41e768e84e07_17 : Rule :=
  ⟨"直接从江河、湖泊、水库或者地下取水并需要申请取水许可证的新建、改建、扩建的建设项目，建设单位应当", false, .actPrepare, "建设项目水资源论证报告书"⟩
theorem rule_41e768e84e07_17 (e : Evidence) :
    review check_41e768e84e07_17 e = .matched ↔ backed check_41e768e84e07_17 e :=
  matched_iff check_41e768e84e07_17 e
example : tests check_41e768e84e07_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十五条（节选）　在互联网上提供地图服务的，应当遵守国家、本省和本条例的有关规定，
同一记录办理事项核对
-/
def check_b34aa2023799_45 : Rule :=
  ⟨"在互联网上提供地图服务的，应当", false, .actObserve, "国家、本省和本条例的有关规定"⟩
theorem rule_b34aa2023799_45 (e : Evidence) :
    review check_b34aa2023799_45 e = .matched ↔ backed check_b34aa2023799_45 e :=
  matched_iff check_b34aa2023799_45 e
example : tests check_b34aa2023799_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十六条（节选）　市水行政主管部门应当建立湖泊保护诚信档案，
同一记录办理事项核对
-/
def check_5f86a9b1f830_36 : Rule :=
  ⟨"市水行政主管部门应当", false, .actBuild, "湖泊保护诚信档案"⟩
theorem rule_5f86a9b1f830_36 (e : Evidence) :
    review check_5f86a9b1f830_36 e = .matched ↔ backed check_5f86a9b1f830_36 e :=
  matched_iff check_5f86a9b1f830_36 e
example : tests check_5f86a9b1f830_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十二条（节选）　公共图书馆、阅览室应当配备禁毒知识读物和音像资料。
同一记录办理事项核对
-/
def check_88dc54c14d2b_12 : Rule :=
  ⟨"公共图书馆、阅览室应当", false, .actEquip, "禁毒知识读物和音像资料"⟩
theorem rule_88dc54c14d2b_12 (e : Evidence) :
    review check_88dc54c14d2b_12 e = .matched ↔ backed check_88dc54c14d2b_12 e :=
  matched_iff check_88dc54c14d2b_12 e
example : tests check_88dc54c14d2b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十七条（节选）　乘客应当遵守公共秩序和社会公德，
同一记录办理事项核对
-/
def check_172e9ad8f38b_37 : Rule :=
  ⟨"乘客应当", false, .actObserve, "公共秩序和社会公德"⟩
theorem rule_172e9ad8f38b_37 (e : Evidence) :
    review check_172e9ad8f38b_37 e = .matched ↔ backed check_172e9ad8f38b_37 e :=
  matched_iff check_172e9ad8f38b_37 e
example : tests check_172e9ad8f38b_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十五条（节选）　利用非物质文化遗产进行创作、改编、表演、展示、产品开发、旅游等活动，应当处理好保护传承和开发利用的关系，
同一记录办理事项核对
-/
def check_4d444733aee1_35 : Rule :=
  ⟨"利用非物质文化遗产进行创作、改编、表演、展示、产品开发、旅游等活动，应当", false, .actHandle, "好保护传承和开发利用的关系"⟩
theorem rule_4d444733aee1_35 (e : Evidence) :
    review check_4d444733aee1_35 e = .matched ↔ backed check_4d444733aee1_35 e :=
  matched_iff check_4d444733aee1_35 e
example : tests check_4d444733aee1_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十条（节选）　居住本市一年以上的台湾同胞，可以申请旁听市人民代表大会和市人民代表大会常务委员会会议。
同一记录可选事项核对
-/
def check_22888001b60e_20 : Rule :=
  ⟨"居住本市一年以上的台湾同胞，可以", true, .actApplyFor, "旁听市人民代表大会和市人民代表大会常务委员会会议"⟩
theorem rule_22888001b60e_20 (e : Evidence) :
    review check_22888001b60e_20 e = .matched ↔ backed check_22888001b60e_20 e :=
  matched_iff check_22888001b60e_20 e
example : tests check_22888001b60e_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十五条（节选）　国家机关处理涉及台湾同胞投资者或者台湾同胞投资企业的事项，必要时，应当告知同级台湾事务办事机构。
同一记录办理事项核对
-/
def check_22888001b60e_35 : Rule :=
  ⟨"国家机关处理涉及台湾同胞投资者或者台湾同胞投资企业的事项，必要时，应当", false, .actInform, "同级台湾事务办事机构"⟩
theorem rule_22888001b60e_35 (e : Evidence) :
    review check_22888001b60e_35 e = .matched ↔ backed check_22888001b60e_35 e :=
  matched_iff check_22888001b60e_35 e
example : tests check_22888001b60e_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
