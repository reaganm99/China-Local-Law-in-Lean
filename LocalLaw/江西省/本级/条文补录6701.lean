import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第八条（节选）　县级以上人民政府应当设立专利专项资金，
同一记录办理事项核对
-/
def check_a0df11f840b3_8 : Rule :=
  ⟨"县级以上人民政府应当", false, .actCreate, "专利专项资金"⟩
theorem rule_a0df11f840b3_8 (e : Evidence) :
    review check_a0df11f840b3_8 e = .matched ↔ backed check_a0df11f840b3_8 e :=
  matched_iff check_a0df11f840b3_8 e
example : tests check_a0df11f840b3_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第十三条（节选）　县级以上人民政府用于扶持企业发展的其他各项资金，应当安排一定比例用于扶持中小企业发展。
同一记录办理事项核对
-/
def check_b953d58365b5_13 : Rule :=
  ⟨"县级以上人民政府用于扶持企业发展的其他各项资金，应当", false, .actArrange, "一定比例用于扶持中小企业发展"⟩
theorem rule_b953d58365b5_13 (e : Evidence) :
    review check_b953d58365b5_13 e = .matched ↔ backed check_b953d58365b5_13 e :=
  matched_iff check_b953d58365b5_13 e
example : tests check_b953d58365b5_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十八条（节选）　对施工中的翻模、滑（爬）模等自行架设设施，以及自行设计、组装或者改装的施工挂（吊）篮、移动模架等设施，在投入使用前，施工单位应当组织验收，
同一记录办理事项核对
-/
def check_27bf1934bd0d_28 : Rule :=
  ⟨"对施工中的翻模、滑（爬）模等自行架设设施，以及自行设计、组装或者改装的施工挂（吊）篮、移动模架等设施，在投入使用前，施工单位应当", false, .actOrganize, "验收"⟩
theorem rule_27bf1934bd0d_28 (e : Evidence) :
    review check_27bf1934bd0d_28 e = .matched ↔ backed check_27bf1934bd0d_28 e :=
  matched_iff check_27bf1934bd0d_28 e
example : tests check_27bf1934bd0d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第五十条（节选）　上级人力资源和社会保障主管部门根据工作需要，可以调查处理下级人力资源和社会保障主管部门管辖的案件。
同一记录可选事项核对
-/
def check_c2c209d22cd7_50 : Rule :=
  ⟨"上级人力资源和社会保障主管部门根据工作需要，可以", true, .actInvestigate, "处理下级人力资源和社会保障主管部门管辖的案件"⟩
theorem rule_c2c209d22cd7_50 (e : Evidence) :
    review check_c2c209d22cd7_50 e = .matched ↔ backed check_c2c209d22cd7_50 e :=
  matched_iff check_c2c209d22cd7_50 e
example : tests check_c2c209d22cd7_50 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十四条（节选）　列入会议议程的议案，提案人和省人民代表大会有关专门委员会、省人民代表大会常务委员会有关办事机构应当提供有关资料。
同一记录办理事项核对
-/
def check_c00bf9c04d49_24 : Rule :=
  ⟨"列入会议议程的议案，提案人和省人民代表大会有关专门委员会、省人民代表大会常务委员会有关办事机构应当", false, .actSupply, "有关资料"⟩
theorem rule_c00bf9c04d49_24 (e : Evidence) :
    review check_c00bf9c04d49_24 e = .matched ↔ backed check_c00bf9c04d49_24 e :=
  matched_iff check_c00bf9c04d49_24 e
example : tests check_c00bf9c04d49_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十二条（节选）　省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院，向会议提出的工作报告，经代表团审议后，会议应当作出相应的决议。
同一记录办理事项核对
-/
def check_c00bf9c04d49_32 : Rule :=
  ⟨"省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院，向会议提出的工作报告，经代表团审议后，会议应当", false, .actRender, "相应的决议"⟩
theorem rule_c00bf9c04d49_32 (e : Evidence) :
    review check_c00bf9c04d49_32 e = .matched ↔ backed check_c00bf9c04d49_32 e :=
  matched_iff check_c00bf9c04d49_32 e
example : tests check_c00bf9c04d49_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第二十五条（节选）　被投诉、举报的行政机关或者单位及其工作人员，应当接受企业负担监督主管部门和其他有关部门的调查，
同一记录办理事项核对
-/
def check_9c6fca3bdf23_25 : Rule :=
  ⟨"被投诉、举报的行政机关或者单位及其工作人员，应当", false, .actUndergo, "企业负担监督主管部门和其他有关部门的调查"⟩
theorem rule_9c6fca3bdf23_25 (e : Evidence) :
    review check_9c6fca3bdf23_25 e = .matched ↔ backed check_9c6fca3bdf23_25 e :=
  matched_iff check_9c6fca3bdf23_25 e
example : tests check_9c6fca3bdf23_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十六条（节选）　县级以上人民政府及有关部门、单位应当落实国家各项减税降费政策和本地降成本措施，
同一记录办理事项核对
-/
def check_abfeea60a4d5_26 : Rule :=
  ⟨"县级以上人民政府及有关部门、单位应当", false, .actImplement, "国家各项减税降费政策和本地降成本措施"⟩
theorem rule_abfeea60a4d5_26 (e : Evidence) :
    review check_abfeea60a4d5_26 e = .matched ↔ backed check_abfeea60a4d5_26 e :=
  matched_iff check_abfeea60a4d5_26 e
example : tests check_abfeea60a4d5_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四条（节选）　传统村落的保护，应当遵循科学规划、整体保护、抢救优先、活态传承、合理利用、兼顾发展、政府主导、社会参与的原则。
同一记录办理事项核对
-/
def check_ec49ceb88006_4 : Rule :=
  ⟨"传统村落的保护，应当", false, .actFollow, "科学规划、整体保护、抢救优先、活态传承、合理利用、兼顾发展、政府主导、社会参与的原则"⟩
theorem rule_ec49ceb88006_4 (e : Evidence) :
    review check_ec49ceb88006_4 e = .matched ↔ backed check_ec49ceb88006_4 e :=
  matched_iff check_ec49ceb88006_4 e
example : tests check_ec49ceb88006_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十二条（节选）　省、设区的市应当设立科技成果转化基金，
同一记录办理事项核对
-/
def check_496b06ea21d0_22 : Rule :=
  ⟨"省、设区的市应当", false, .actCreate, "科技成果转化基金"⟩
theorem rule_496b06ea21d0_22 (e : Evidence) :
    review check_496b06ea21d0_22 e = .matched ↔ backed check_496b06ea21d0_22 e :=
  matched_iff check_496b06ea21d0_22 e
example : tests check_496b06ea21d0_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第八条（节选）　开采保护性矿种矿产资源和选冶保护性矿种矿产品，应当采取科学、安全、合理的新工艺、新方法、新技术，
同一记录办理事项核对
-/
def check_8c0f1066c9fe_8 : Rule :=
  ⟨"开采保护性矿种矿产资源和选冶保护性矿种矿产品，应当", false, .actTake, "科学、安全、合理的新工艺、新方法、新技术"⟩
theorem rule_8c0f1066c9fe_8 (e : Evidence) :
    review check_8c0f1066c9fe_8 e = .matched ↔ backed check_8c0f1066c9fe_8 e :=
  matched_iff check_8c0f1066c9fe_8 e
example : tests check_8c0f1066c9fe_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十三条（节选）　因极端降水、干旱、低温等气象灾害或者重大环境污染事故，造成或者可能造成候鸟栖息地破坏、食物匮乏等情形的，当地县级以上人民政府应当组织林业、生态环境、自然资源、水行政、农业农村等部门采取栖息地恢复和改造、生态补水、人工投食等措施，
同一记录办理事项核对
-/
def check_8654a3aeaf9c_13 : Rule :=
  ⟨"因极端降水、干旱、低温等气象灾害或者重大环境污染事故，造成或者可能造成候鸟栖息地破坏、食物匮乏等情形的，当地县级以上人民政府应当", false, .actOrganize, "林业、生态环境、自然资源、水行政、农业农村等部门采取栖息地恢复和改造、生态补水、人工投食等措施"⟩
theorem rule_8654a3aeaf9c_13 (e : Evidence) :
    review check_8654a3aeaf9c_13 e = .matched ↔ backed check_8654a3aeaf9c_13 e :=
  matched_iff check_8654a3aeaf9c_13 e
example : tests check_8654a3aeaf9c_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十二条（节选）　用于公路监督检查的专用车辆，应当设置统一的标志和示警灯。
同一记录办理事项核对
-/
def check_ce5dd1c93fb7_12 : Rule :=
  ⟨"用于公路监督检查的专用车辆，应当", false, .actSetUp, "统一的标志和示警灯"⟩
theorem rule_ce5dd1c93fb7_12 (e : Evidence) :
    review check_ce5dd1c93fb7_12 e = .matched ↔ backed check_ce5dd1c93fb7_12 e :=
  matched_iff check_ce5dd1c93fb7_12 e
example : tests check_ce5dd1c93fb7_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十九条（节选）　办理农民专业合作社设立登记、税务登记、组织机构代码证、年检等事项，市场监督管理、税务等部门应当提供便捷服务，
同一记录办理事项核对
-/
def check_b3e0c991adfe_29 : Rule :=
  ⟨"办理农民专业合作社设立登记、税务登记、组织机构代码证、年检等事项，市场监督管理、税务等部门应当", false, .actSupply, "便捷服务"⟩
theorem rule_b3e0c991adfe_29 (e : Evidence) :
    review check_b3e0c991adfe_29 e = .matched ↔ backed check_b3e0c991adfe_29 e :=
  matched_iff check_b3e0c991adfe_29 e
example : tests check_b3e0c991adfe_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十一条（节选）　县级以上人民政府应当安排资金，
同一记录办理事项核对
-/
def check_b3e0c991adfe_31 : Rule :=
  ⟨"县级以上人民政府应当", false, .actArrange, "资金"⟩
theorem rule_b3e0c991adfe_31 (e : Evidence) :
    review check_b3e0c991adfe_31 e = .matched ↔ backed check_b3e0c991adfe_31 e :=
  matched_iff check_b3e0c991adfe_31 e
example : tests check_b3e0c991adfe_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第三条（节选）　发展农田水利，应当遵循政府主导、部门协作、农民参与、社会支持的方针，
同一记录办理事项核对
-/
def check_be3134af0827_3 : Rule :=
  ⟨"发展农田水利，应当", false, .actFollow, "政府主导、部门协作、农民参与、社会支持的方针"⟩
theorem rule_be3134af0827_3 (e : Evidence) :
    review check_be3134af0827_3 e = .matched ↔ backed check_be3134af0827_3 e :=
  matched_iff check_be3134af0827_3 e
example : tests check_be3134af0827_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二条（节选）　在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_d7b7cc1a341d_2 : Rule :=
  ⟨"在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_d7b7cc1a341d_2 (e : Evidence) :
    review check_d7b7cc1a341d_2 e = .matched ↔ backed check_d7b7cc1a341d_2 e :=
  matched_iff check_d7b7cc1a341d_2 e
example : tests check_d7b7cc1a341d_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十八条（节选）　经营者利用网络从事生产经营活动，应当遵守反不正当竞争法第十三条规定，
同一记录办理事项核对
-/
def check_d7b7cc1a341d_18 : Rule :=
  ⟨"经营者利用网络从事生产经营活动，应当", false, .actObserve, "反不正当竞争法第十三条规定"⟩
theorem rule_d7b7cc1a341d_18 (e : Evidence) :
    review check_d7b7cc1a341d_18 e = .matched ↔ backed check_d7b7cc1a341d_18 e :=
  matched_iff check_d7b7cc1a341d_18 e
example : tests check_d7b7cc1a341d_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十一条（节选）　省、设区的市司法行政部门应当建立完善随机抽取检查对象、随机选派检查人员工作机制，
同一记录办理事项核对
-/
def check_f31bf9506cb9_41 : Rule :=
  ⟨"省、设区的市司法行政部门应当", false, .actBuild, "完善随机抽取检查对象、随机选派检查人员工作机制"⟩
theorem rule_f31bf9506cb9_41 (e : Evidence) :
    review check_f31bf9506cb9_41 e = .matched ↔ backed check_f31bf9506cb9_41 e :=
  matched_iff check_f31bf9506cb9_41 e
example : tests check_f31bf9506cb9_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十三条（节选）　经营者应当遵守商业道德和市场公约，
同一记录办理事项核对
-/
def check_7380a93e5b7d_13 : Rule :=
  ⟨"经营者应当", false, .actObserve, "商业道德和市场公约"⟩
theorem rule_7380a93e5b7d_13 (e : Evidence) :
    review check_7380a93e5b7d_13 e = .matched ↔ backed check_7380a93e5b7d_13 e :=
  matched_iff check_7380a93e5b7d_13 e
example : tests check_7380a93e5b7d_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十八条（节选）　城乡规划主管部门及其他有关部门应当公布举报电话，
同一记录办理事项核对
-/
def check_e1b3cf9d3cad_68 : Rule :=
  ⟨"城乡规划主管部门及其他有关部门应当", false, .actPublish, "举报电话"⟩
theorem rule_e1b3cf9d3cad_68 (e : Evidence) :
    review check_e1b3cf9d3cad_68 e = .matched ↔ backed check_e1b3cf9d3cad_68 e :=
  matched_iff check_e1b3cf9d3cad_68 e
example : tests check_e1b3cf9d3cad_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .matched, .noRecord] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十四条（节选）　施工现场设置砂浆搅拌机的，应当配备降尘防尘装置，
同一记录办理事项核对
-/
def check_22c0a992b1de_24 : Rule :=
  ⟨"施工现场设置砂浆搅拌机的，应当", false, .actEquip, "降尘防尘装置"⟩
theorem rule_22c0a992b1de_24 (e : Evidence) :
    review check_22c0a992b1de_24 e = .matched ↔ backed check_22c0a992b1de_24 e :=
  matched_iff check_22c0a992b1de_24 e
example : tests check_22c0a992b1de_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十一条（节选）　学生应当遵守法律、法规、社会公共行为准则和学校规章制度，
同一记录办理事项核对
-/
def check_16bc05201aec_21 : Rule :=
  ⟨"学生应当", false, .actObserve, "法律、法规、社会公共行为准则和学校规章制度"⟩
theorem rule_16bc05201aec_21 (e : Evidence) :
    review check_16bc05201aec_21 e = .matched ↔ backed check_16bc05201aec_21 e :=
  matched_iff check_16bc05201aec_21 e
example : tests check_16bc05201aec_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第五条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_edbfb52739d6_5 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_edbfb52739d6_5 (e : Evidence) :
    review check_edbfb52739d6_5 e = .matched ↔ backed check_edbfb52739d6_5 e :=
  matched_iff check_edbfb52739d6_5 e
example : tests check_edbfb52739d6_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二条（节选）　农业技术推广必须遵循《农业技术推广法》第四条规定的各项原则，
同一记录办理事项核对
-/
def check_87477599c5d5_2 : Rule :=
  ⟨"农业技术推广必须", false, .actFollow, "《农业技术推广法》第四条规定的各项原则"⟩
theorem rule_87477599c5d5_2 (e : Evidence) :
    review check_87477599c5d5_2 e = .matched ↔ backed check_87477599c5d5_2 e :=
  matched_iff check_87477599c5d5_2 e
example : tests check_87477599c5d5_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十四条（节选）　对执法检查中发现的问题，执法检查组可以提出建议和意见，
同一记录可选事项核对
-/
def check_269aa5382a83_44 : Rule :=
  ⟨"对执法检查中发现的问题，执法检查组可以", true, .actPropose, "建议和意见"⟩
theorem rule_269aa5382a83_44 (e : Evidence) :
    review check_269aa5382a83_44 e = .matched ↔ backed check_269aa5382a83_44 e :=
  matched_iff check_269aa5382a83_44 e
example : tests check_269aa5382a83_44 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十一条（节选）　常务委员会应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_269aa5382a83_51 : Rule :=
  ⟨"常务委员会应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_269aa5382a83_51 (e : Evidence) :
    review check_269aa5382a83_51 e = .matched ↔ backed check_269aa5382a83_51 e :=
  matched_iff check_269aa5382a83_51 e
example : tests check_269aa5382a83_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十一条（节选）　未达到普通话水平等级标准的人员，其所在单位、学校应当组织培训。
同一记录办理事项核对
-/
def check_5347b250296c_21 : Rule :=
  ⟨"未达到普通话水平等级标准的人员，其所在单位、学校应当", false, .actOrganize, "培训"⟩
theorem rule_5347b250296c_21 (e : Evidence) :
    review check_5347b250296c_21 e = .matched ↔ backed check_5347b250296c_21 e :=
  matched_iff check_5347b250296c_21 e
example : tests check_5347b250296c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第八条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_59500a935225_8 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_59500a935225_8 (e : Evidence) :
    review check_59500a935225_8 e = .matched ↔ backed check_59500a935225_8 e :=
  matched_iff check_59500a935225_8 e
example : tests check_59500a935225_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十条（节选）　广播、电视、报刊、互联网等媒体，应当安排一定比例的版面、时段，
同一记录办理事项核对
-/
def check_b7594f51f245_50 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体，应当", false, .actArrange, "一定比例的版面、时段"⟩
theorem rule_b7594f51f245_50 (e : Evidence) :
    review check_b7594f51f245_50 e = .matched ↔ backed check_b7594f51f245_50 e :=
  matched_iff check_b7594f51f245_50 e
example : tests check_b7594f51f245_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二条（节选）　其他有关部门所属的气象工作机构，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_f9cd050fb1b9_2 : Rule :=
  ⟨"其他有关部门所属的气象工作机构，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_f9cd050fb1b9_2 (e : Evidence) :
    review check_f9cd050fb1b9_2 e = .matched ↔ backed check_f9cd050fb1b9_2 e :=
  matched_iff check_f9cd050fb1b9_2 e
example : tests check_f9cd050fb1b9_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十一条（节选）　无法避让的，应当征求有管辖权的水行政主管部门的意见，
同一记录办理事项核对
-/
def check_9635c3aa9001_21 : Rule :=
  ⟨"无法避让的，应当", false, .actSeek, "有管辖权的水行政主管部门的意见"⟩
theorem rule_9635c3aa9001_21 (e : Evidence) :
    review check_9635c3aa9001_21 e = .matched ↔ backed check_9635c3aa9001_21 e :=
  matched_iff check_9635c3aa9001_21 e
example : tests check_9635c3aa9001_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十三条（节选）　依法应当编制水土保持方案的生产建设项目中的水土保持设施，
同一记录办理事项核对
-/
def check_9635c3aa9001_23 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目中的水土保持设施"⟩
theorem rule_9635c3aa9001_23 (e : Evidence) :
    review check_9635c3aa9001_23 e = .matched ↔ backed check_9635c3aa9001_23 e :=
  matched_iff check_9635c3aa9001_23 e
example : tests check_9635c3aa9001_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十四条（节选）　省人民政府水行政主管部门应当完善水土保持监测网络，
同一记录办理事项核对
-/
def check_9635c3aa9001_34 : Rule :=
  ⟨"省人民政府水行政主管部门应当", false, .actImprove, "水土保持监测网络"⟩
theorem rule_9635c3aa9001_34 (e : Evidence) :
    review check_9635c3aa9001_34 e = .matched ↔ backed check_9635c3aa9001_34 e :=
  matched_iff check_9635c3aa9001_34 e
example : tests check_9635c3aa9001_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六条（节选）　经营者应当遵守自愿、平等、公平、诚实信用的原则，
同一记录办理事项核对
-/
def check_35382b1984c0_6 : Rule :=
  ⟨"经营者应当", false, .actObserve, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_35382b1984c0_6 (e : Evidence) :
    review check_35382b1984c0_6 e = .matched ↔ backed check_35382b1984c0_6 e :=
  matched_iff check_35382b1984c0_6 e
example : tests check_35382b1984c0_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十条（节选）　电信业务经营者发现任何组织或者个人通过电信网络传输有诈骗或者其他违法经营活动嫌疑的信息内容，应当保存相关记录和证据，
同一记录办理事项核对
-/
def check_35382b1984c0_30 : Rule :=
  ⟨"电信业务经营者发现任何组织或者个人通过电信网络传输有诈骗或者其他违法经营活动嫌疑的信息内容，应当", false, .actSave, "相关记录和证据"⟩
theorem rule_35382b1984c0_30 (e : Evidence) :
    review check_35382b1984c0_30 e = .matched ↔ backed check_35382b1984c0_30 e :=
  matched_iff check_35382b1984c0_30 e
example : tests check_35382b1984c0_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第九条（节选）　煤矿建设应当接受煤炭工程质量监督机构的监督检查，
同一记录办理事项核对
-/
def check_837e4969f6ce_9 : Rule :=
  ⟨"煤矿建设应当", false, .actUndergo, "煤炭工程质量监督机构的监督检查"⟩
theorem rule_837e4969f6ce_9 (e : Evidence) :
    review check_837e4969f6ce_9 e = .matched ↔ backed check_837e4969f6ce_9 e :=
  matched_iff check_837e4969f6ce_9 e
example : tests check_837e4969f6ce_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十二条（节选）　乡镇矿山企业较多的地方，乡（镇）人民政府应当配备矿山安全监督员。
同一记录办理事项核对
-/
def check_ff68e9000a86_22 : Rule :=
  ⟨"乡镇矿山企业较多的地方，乡（镇）人民政府应当", false, .actEquip, "矿山安全监督员"⟩
theorem rule_ff68e9000a86_22 (e : Evidence) :
    review check_ff68e9000a86_22 e = .matched ↔ backed check_ff68e9000a86_22 e :=
  matched_iff check_ff68e9000a86_22 e
example : tests check_ff68e9000a86_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十条（节选）　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务，
同一记录办理事项核对
-/
def check_a0a3e8b3a550_10 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_a0a3e8b3a550_10 (e : Evidence) :
    review check_a0a3e8b3a550_10 e = .matched ↔ backed check_a0a3e8b3a550_10 e :=
  matched_iff check_a0a3e8b3a550_10 e
example : tests check_a0a3e8b3a550_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利时，必须遵守宪法、法律，
同一记录办理事项核对
-/
def check_406dceff1c4c_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利时，必须", false, .actObserve, "宪法、法律"⟩
theorem rule_406dceff1c4c_4 (e : Evidence) :
    review check_406dceff1c4c_4 e = .matched ↔ backed check_406dceff1c4c_4 e :=
  matched_iff check_406dceff1c4c_4 e
example : tests check_406dceff1c4c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第七条（节选）　市、县、乡级总河长、副总河长、总湖长、副总湖长兼任责任水域河长、湖长的，还应当履行河长、湖长的相关职责。
同一记录办理事项核对
-/
def check_87b30ca91a15_7 : Rule :=
  ⟨"市、县、乡级总河长、副总河长、总湖长、副总湖长兼任责任水域河长、湖长的，还应当", false, .actFulfill, "河长、湖长的相关职责"⟩
theorem rule_87b30ca91a15_7 (e : Evidence) :
    review check_87b30ca91a15_7 e = .matched ↔ backed check_87b30ca91a15_7 e :=
  matched_iff check_87b30ca91a15_7 e
example : tests check_87b30ca91a15_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第七条（节选）　依法属于审计机关审计监督对象的单位的内部审计工作，应当接受审计机关的业务指导和监督。
同一记录办理事项核对
-/
def check_b27ad4300a79_7 : Rule :=
  ⟨"依法属于审计机关审计监督对象的单位的内部审计工作，应当", false, .actUndergo, "审计机关的业务指导和监督"⟩
theorem rule_b27ad4300a79_7 (e : Evidence) :
    review check_b27ad4300a79_7 e = .matched ↔ backed check_b27ad4300a79_7 e :=
  matched_iff check_b27ad4300a79_7 e
example : tests check_b27ad4300a79_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四条（节选）　家庭教育应当遵循未成年人身心发展的规律，
同一记录办理事项核对
-/
def check_54b4d3be4eb1_4 : Rule :=
  ⟨"家庭教育应当", false, .actFollow, "未成年人身心发展的规律"⟩
theorem rule_54b4d3be4eb1_4 (e : Evidence) :
    review check_54b4d3be4eb1_4 e = .matched ↔ backed check_54b4d3be4eb1_4 e :=
  matched_iff check_54b4d3be4eb1_4 e
example : tests check_54b4d3be4eb1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十三条（节选）　父母或者其他监护人应当参加有关机关、团体、企业事业单位、村（居）民委员会和其他组织依法开展的公益性家庭教育活动。
同一记录办理事项核对
-/
def check_54b4d3be4eb1_13 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actAttend, "有关机关、团体、企业事业单位、村（居）民委员会和其他组织依法开展的公益性家庭教育活动"⟩
theorem rule_54b4d3be4eb1_13 (e : Evidence) :
    review check_54b4d3be4eb1_13 e = .matched ↔ backed check_54b4d3be4eb1_13 e :=
  matched_iff check_54b4d3be4eb1_13 e
example : tests check_54b4d3be4eb1_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十条（节选）　其他与未成年人有关的公共服务机构和组织，应当开展公益性家庭教育指导服务。
同一记录办理事项核对
-/
def check_54b4d3be4eb1_40 : Rule :=
  ⟨"其他与未成年人有关的公共服务机构和组织，应当", false, .actCarryOut, "公益性家庭教育指导服务"⟩
theorem rule_54b4d3be4eb1_40 (e : Evidence) :
    review check_54b4d3be4eb1_40 e = .matched ↔ backed check_54b4d3be4eb1_40 e :=
  matched_iff check_54b4d3be4eb1_40 e
example : tests check_54b4d3be4eb1_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三条（节选）　广播电视事业应当遵守宪法和法律，
同一记录办理事项核对
-/
def check_3c7c0a43d31e_3 : Rule :=
  ⟨"广播电视事业应当", false, .actObserve, "宪法和法律"⟩
theorem rule_3c7c0a43d31e_3 (e : Evidence) :
    review check_3c7c0a43d31e_3 e = .matched ↔ backed check_3c7c0a43d31e_3 e :=
  matched_iff check_3c7c0a43d31e_3 e
example : tests check_3c7c0a43d31e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十五条（节选）　牯岭地区的单位和个人除应当遵守本条例第十四条和国务院《历史文化名城名镇名村保护条例》的规定外，
同一记录办理事项核对
-/
def check_7ccb75805a56_15 : Rule :=
  ⟨"牯岭地区的单位和个人除应当", false, .actObserve, "本条例第十四条和国务院《历史文化名城名镇名村保护条例》的规定外"⟩
theorem rule_7ccb75805a56_15 (e : Evidence) :
    review check_7ccb75805a56_15 e = .matched ↔ backed check_7ccb75805a56_15 e :=
  matched_iff check_7ccb75805a56_15 e
example : tests check_7ccb75805a56_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第六条（节选）　其他专业技术人员、管理人员应当接受专业培训，
同一记录办理事项核对
-/
def check_8d837087e819_6 : Rule :=
  ⟨"其他专业技术人员、管理人员应当", false, .actUndergo, "专业培训"⟩
theorem rule_8d837087e819_6 (e : Evidence) :
    review check_8d837087e819_6 e = .matched ↔ backed check_8d837087e819_6 e :=
  matched_iff check_8d837087e819_6 e
example : tests check_8d837087e819_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十九条（节选）　仍有争议的，可以申请县级以上人民政府住房和城乡建设主管部门组织有关专家核准认定。
同一记录可选事项核对
-/
def check_8d837087e819_19 : Rule :=
  ⟨"仍有争议的，可以", true, .actApplyFor, "县级以上人民政府住房和城乡建设主管部门组织有关专家核准认定"⟩
theorem rule_8d837087e819_19 (e : Evidence) :
    review check_8d837087e819_19 e = .matched ↔ backed check_8d837087e819_19 e :=
  matched_iff check_8d837087e819_19 e
example : tests check_8d837087e819_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_d543a621503f_3 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_d543a621503f_3 (e : Evidence) :
    review check_d543a621503f_3 e = .matched ↔ backed check_d543a621503f_3 e :=
  matched_iff check_d543a621503f_3 e
example : tests check_d543a621503f_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当开展志愿服务公益宣传活动，
同一记录办理事项核对
-/
def check_d543a621503f_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "志愿服务公益宣传活动"⟩
theorem rule_d543a621503f_8 (e : Evidence) :
    review check_d543a621503f_8 e = .matched ↔ backed check_d543a621503f_8 e :=
  matched_iff check_d543a621503f_8 e
example : tests check_d543a621503f_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第五条（节选）　从事技术贸易活动，必须遵守国家法律、法规和政策，
同一记录办理事项核对
-/
def check_36dcc2842532_5 : Rule :=
  ⟨"从事技术贸易活动，必须", false, .actObserve, "国家法律、法规和政策"⟩
theorem rule_36dcc2842532_5 (e : Evidence) :
    review check_36dcc2842532_5 e = .matched ↔ backed check_36dcc2842532_5 e :=
  matched_iff check_36dcc2842532_5 e
example : tests check_36dcc2842532_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第七条（节选）　政府非税收入项目的设立，应当遵循经济和社会发展规律，
同一记录办理事项核对
-/
def check_1034aad14dff_7 : Rule :=
  ⟨"政府非税收入项目的设立，应当", false, .actFollow, "经济和社会发展规律"⟩
theorem rule_1034aad14dff_7 (e : Evidence) :
    review check_1034aad14dff_7 e = .matched ↔ backed check_1034aad14dff_7 e :=
  matched_iff check_1034aad14dff_7 e
example : tests check_1034aad14dff_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十八条（节选）　有关单位和个人应当配合审计、发展改革、市场监督管理等部门以及监察机关的监督检查，
同一记录办理事项核对
-/
def check_1034aad14dff_38 : Rule :=
  ⟨"有关单位和个人应当", false, .actAssist, "审计、发展改革、市场监督管理等部门以及监察机关的监督检查"⟩
theorem rule_1034aad14dff_38 (e : Evidence) :
    review check_1034aad14dff_38 e = .matched ↔ backed check_1034aad14dff_38 e :=
  matched_iff check_1034aad14dff_38 e
example : tests check_1034aad14dff_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十二条（节选）　任何单位和个人应当遵守保护无线电管理技术设施的规定，
同一记录办理事项核对
-/
def check_7afb6123e475_32 : Rule :=
  ⟨"任何单位和个人应当", false, .actObserve, "保护无线电管理技术设施的规定"⟩
theorem rule_7afb6123e475_32 (e : Evidence) :
    review check_7afb6123e475_32 e = .matched ↔ backed check_7afb6123e475_32 e :=
  matched_iff check_7afb6123e475_32 e
example : tests check_7afb6123e475_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十条（节选）　公共场所、公共交通站点、旅游景区景点等应当完善便利服务设施配置，
同一记录办理事项核对
-/
def check_83579ad42747_30 : Rule :=
  ⟨"公共场所、公共交通站点、旅游景区景点等应当", false, .actImprove, "便利服务设施配置"⟩
theorem rule_83579ad42747_30 (e : Evidence) :
    review check_83579ad42747_30 e = .matched ↔ backed check_83579ad42747_30 e :=
  matched_iff check_83579ad42747_30 e
example : tests check_83579ad42747_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十二条（节选）　机关、团体、企业事业单位和其他组织应当建立档案工作责任制，
同一记录办理事项核对
-/
def check_df63097d177b_12 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, .actBuild, "档案工作责任制"⟩
theorem rule_df63097d177b_12 (e : Evidence) :
    review check_df63097d177b_12 e = .matched ↔ backed check_df63097d177b_12 e :=
  matched_iff check_df63097d177b_12 e
example : tests check_df63097d177b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十一条（节选）　申请设立省级森林公园，应当提出申请报告，
同一记录办理事项核对
-/
def check_afc61c98027f_11 : Rule :=
  ⟨"申请设立省级森林公园，应当", false, .actPropose, "申请报告"⟩
theorem rule_afc61c98027f_11 (e : Evidence) :
    review check_afc61c98027f_11 e = .matched ↔ backed check_afc61c98027f_11 e :=
  matched_iff check_afc61c98027f_11 e
example : tests check_afc61c98027f_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十五条（节选）　对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_06fceebdb4c2_25 : Rule :=
  ⟨"对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_06fceebdb4c2_25 (e : Evidence) :
    review check_06fceebdb4c2_25 e = .matched ↔ backed check_06fceebdb4c2_25 e :=
  matched_iff check_06fceebdb4c2_25 e
example : tests check_06fceebdb4c2_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三条（节选）　气象灾害防御应当遵循以人为本、科学防御、政府主导、部门联动、社会参与的原则。
同一记录办理事项核对
-/
def check_161f3c56700e_3 : Rule :=
  ⟨"气象灾害防御应当", false, .actFollow, "以人为本、科学防御、政府主导、部门联动、社会参与的原则"⟩
theorem rule_161f3c56700e_3 (e : Evidence) :
    review check_161f3c56700e_3 e = .matched ↔ backed check_161f3c56700e_3 e :=
  matched_iff check_161f3c56700e_3 e
example : tests check_161f3c56700e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配备兼职气象灾害防御协理员，
同一记录办理事项核对
-/
def check_161f3c56700e_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当", false, .actEquip, "兼职气象灾害防御协理员"⟩
theorem rule_161f3c56700e_6 (e : Evidence) :
    review check_161f3c56700e_6 e = .matched ↔ backed check_161f3c56700e_6 e :=
  matched_iff check_161f3c56700e_6 e
example : tests check_161f3c56700e_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十条（节选）　广播、电视、报纸、通信等单位应当建立气象灾害信息发布绿色通道，
同一记录办理事项核对
-/
def check_161f3c56700e_30 : Rule :=
  ⟨"广播、电视、报纸、通信等单位应当", false, .actBuild, "气象灾害信息发布绿色通道"⟩
theorem rule_161f3c56700e_30 (e : Evidence) :
    review check_161f3c56700e_30 e = .matched ↔ backed check_161f3c56700e_30 e :=
  matched_iff check_161f3c56700e_30 e
example : tests check_161f3c56700e_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十一条（节选）　接受供水服务的单位和个人应当缴纳水费。
同一记录办理事项核对
-/
def check_1719c6a94816_21 : Rule :=
  ⟨"接受供水服务的单位和个人应当", false, .actPay, "水费"⟩
theorem rule_1719c6a94816_21 (e : Evidence) :
    review check_1719c6a94816_21 e = .matched ↔ backed check_1719c6a94816_21 e :=
  matched_iff check_1719c6a94816_21 e
example : tests check_1719c6a94816_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第二十四条（节选）　取得河道砂石开采权的单位和个人应当缴纳河道砂石开采权出让费。
同一记录办理事项核对
-/
def check_7414f8ad09ff_24 : Rule :=
  ⟨"取得河道砂石开采权的单位和个人应当", false, .actPay, "河道砂石开采权出让费"⟩
theorem rule_7414f8ad09ff_24 (e : Evidence) :
    review check_7414f8ad09ff_24 e = .matched ↔ backed check_7414f8ad09ff_24 e :=
  matched_iff check_7414f8ad09ff_24 e
example : tests check_7414f8ad09ff_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第三条（节选）　接受法制教育是公民依法享有的权利和应尽的义务，一切有接受教育能力的公民都应当接受法制教育。
同一记录办理事项核对
-/
def check_cfff438c4e64_3 : Rule :=
  ⟨"接受法制教育是公民依法享有的权利和应尽的义务，一切有接受教育能力的公民都应当", false, .actUndergo, "法制教育"⟩
theorem rule_cfff438c4e64_3 (e : Evidence) :
    review check_cfff438c4e64_3 e = .matched ↔ backed check_cfff438c4e64_3 e :=
  matched_iff check_cfff438c4e64_3 e
example : tests check_cfff438c4e64_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十四条（节选）　城乡建设、水利、能源、交通、通信、生态保护、地质勘查、资源开发、不动产和其他领域的测绘活动，应当接受县级以上人民政府自然资源主管部门的监督。
同一记录办理事项核对
-/
def check_7233263cad29_14 : Rule :=
  ⟨"城乡建设、水利、能源、交通、通信、生态保护、地质勘查、资源开发、不动产和其他领域的测绘活动，应当", false, .actUndergo, "县级以上人民政府自然资源主管部门的监督"⟩
theorem rule_7233263cad29_14 (e : Evidence) :
    review check_7233263cad29_14 e = .matched ↔ backed check_7233263cad29_14 e :=
  matched_iff check_7233263cad29_14 e
example : tests check_7233263cad29_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十一条（节选）　鄱阳湖湿地区域内的湿地自然保护区、湿地公园管理机构应当建立健全珍稀水禽、水生野生动物救护机制，
同一记录办理事项核对
-/
def check_017f367cf7cb_41 : Rule :=
  ⟨"鄱阳湖湿地区域内的湿地自然保护区、湿地公园管理机构应当", false, .actBuildAndImprove, "珍稀水禽、水生野生动物救护机制"⟩
theorem rule_017f367cf7cb_41 (e : Evidence) :
    review check_017f367cf7cb_41 e = .matched ↔ backed check_017f367cf7cb_41 e :=
  matched_iff check_017f367cf7cb_41 e
example : tests check_017f367cf7cb_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十八条（节选）　环保部门应当建立环境保护现场检查制度，
同一记录办理事项核对
-/
def check_d9d8aef24565_18 : Rule :=
  ⟨"环保部门应当", false, .actBuild, "环境保护现场检查制度"⟩
theorem rule_d9d8aef24565_18 (e : Evidence) :
    review check_d9d8aef24565_18 e = .matched ↔ backed check_d9d8aef24565_18 e :=
  matched_iff check_d9d8aef24565_18 e
example : tests check_d9d8aef24565_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四条（节选）　生活垃圾管理应当遵循政府推动、全民参与、城乡统筹、属地管理、因地制宜、简便易行的原则，
同一记录办理事项核对
-/
def check_65e1f07e5d9b_4 : Rule :=
  ⟨"生活垃圾管理应当", false, .actFollow, "政府推动、全民参与、城乡统筹、属地管理、因地制宜、简便易行的原则"⟩
theorem rule_65e1f07e5d9b_4 (e : Evidence) :
    review check_65e1f07e5d9b_4 e = .matched ↔ backed check_65e1f07e5d9b_4 e :=
  matched_iff check_65e1f07e5d9b_4 e
example : tests check_65e1f07e5d9b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十二条（节选）　生产者应当遵守国家有关清洁生产的规定，
同一记录办理事项核对
-/
def check_65e1f07e5d9b_22 : Rule :=
  ⟨"生产者应当", false, .actObserve, "国家有关清洁生产的规定"⟩
theorem rule_65e1f07e5d9b_22 (e : Evidence) :
    review check_65e1f07e5d9b_22 e = .matched ↔ backed check_65e1f07e5d9b_22 e :=
  matched_iff check_65e1f07e5d9b_22 e
example : tests check_65e1f07e5d9b_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十一条（节选）　股份合作企业经营规模较大的应当设立监事会。
同一记录办理事项核对
-/
def check_05dc7d1961b0_21 : Rule :=
  ⟨"股份合作企业经营规模较大的应当", false, .actCreate, "监事会"⟩
theorem rule_05dc7d1961b0_21 (e : Evidence) :
    review check_05dc7d1961b0_21 e = .matched ↔ backed check_05dc7d1961b0_21 e :=
  matched_iff check_05dc7d1961b0_21 e
example : tests check_05dc7d1961b0_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十七条（节选）　企业终止清算结束后，清算组应当提出清算报告，
同一记录办理事项核对
-/
def check_05dc7d1961b0_47 : Rule :=
  ⟨"企业终止清算结束后，清算组应当", false, .actPropose, "清算报告"⟩
theorem rule_05dc7d1961b0_47 (e : Evidence) :
    review check_05dc7d1961b0_47 e = .matched ↔ backed check_05dc7d1961b0_47 e :=
  matched_iff check_05dc7d1961b0_47 e
example : tests check_05dc7d1961b0_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十条（节选）　用户交寄邮件，应当遵守禁止和限制寄递物品的相关规定，
同一记录办理事项核对
-/
def check_16f0dc247c9c_20 : Rule :=
  ⟨"用户交寄邮件，应当", false, .actObserve, "禁止和限制寄递物品的相关规定"⟩
theorem rule_16f0dc247c9c_20 (e : Evidence) :
    review check_16f0dc247c9c_20 e = .matched ↔ backed check_16f0dc247c9c_20 e :=
  matched_iff check_16f0dc247c9c_20 e
example : tests check_16f0dc247c9c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第六条（节选）　船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位，应当建立健全船舶污染防治制度。
同一记录办理事项核对
-/
def check_9105903affcf_6 : Rule :=
  ⟨"船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位，应当", false, .actBuildAndImprove, "船舶污染防治制度"⟩
theorem rule_9105903affcf_6 (e : Evidence) :
    review check_9105903affcf_6 e = .matched ↔ backed check_9105903affcf_6 e :=
  matched_iff check_9105903affcf_6 e
example : tests check_9105903affcf_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第九条（节选）　船舶航行、停泊以及从事船舶相关作业活动，应当遵守污染防治、饮用水水源保护等有关法律、法规，
同一记录办理事项核对
-/
def check_9105903affcf_9 : Rule :=
  ⟨"船舶航行、停泊以及从事船舶相关作业活动，应当", false, .actObserve, "污染防治、饮用水水源保护等有关法律、法规"⟩
theorem rule_9105903affcf_9 (e : Evidence) :
    review check_9105903affcf_9 e = .matched ↔ backed check_9105903affcf_9 e :=
  matched_iff check_9105903affcf_9 e
example : tests check_9105903affcf_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第四条（节选）　签订集体合同应当遵循平等协商一致的原则，
同一记录办理事项核对
-/
def check_a9f5c93d8fb4_4 : Rule :=
  ⟨"签订集体合同应当", false, .actFollow, "平等协商一致的原则"⟩
theorem rule_a9f5c93d8fb4_4 (e : Evidence) :
    review check_a9f5c93d8fb4_4 e = .matched ↔ backed check_a9f5c93d8fb4_4 e :=
  matched_iff check_a9f5c93d8fb4_4 e
example : tests check_a9f5c93d8fb4_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十九条（节选）　在鄱阳湖生态经济区内开发利用自然资源，应当采取有效措施防止环境污染和生态破坏。
同一记录办理事项核对
-/
def check_ec50cc93b5b7_49 : Rule :=
  ⟨"在鄱阳湖生态经济区内开发利用自然资源，应当", false, .actTake, "有效措施防止环境污染和生态破坏"⟩
theorem rule_ec50cc93b5b7_49 (e : Evidence) :
    review check_ec50cc93b5b7_49 e = .matched ↔ backed check_ec50cc93b5b7_49 e :=
  matched_iff check_ec50cc93b5b7_49 e
example : tests check_ec50cc93b5b7_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
