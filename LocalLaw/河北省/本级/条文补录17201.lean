import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十二条（节选）　自贸试验区应当落实医疗器械注册人制度，优化二类医疗器械审批流程，支持开展医疗器械跨区域生产试点。
明确要求的主语或事项与履行记录
-/
def check_655c23a0381a_32 : Rule :=
  ⟨"自贸试验区", .subject, "应当落实医疗器械注册人制度，优化二类医疗器械审批流程，支持开展医疗器械跨区域生产试点"⟩
theorem rule_655c23a0381a_32 (e : Evidence) :
    review check_655c23a0381a_32 e = .supports ↔ e.scope check_655c23a0381a_32.lead = .yes ∧
      e.subject check_655c23a0381a_32.lead = .yes ∧ frameMatches check_655c23a0381a_32 e = .yes ∧ e.excepted = .no ∧
      found check_655c23a0381a_32 e true = true ∧ found check_655c23a0381a_32 e false = false :=
  support_iff check_655c23a0381a_32 e
example : tests check_655c23a0381a_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十四条（节选）　自贸试验区应当放宽装备制造产业售后维修进出口、入境维修复出口管理，健全装备制造出口产品退换货制度，允许进口入境期限较短的二手研发用关键设备。
明确要求的主语或事项与履行记录
-/
def check_655c23a0381a_34 : Rule :=
  ⟨"自贸试验区", .subject, "应当放宽装备制造产业售后维修进出口、入境维修复出口管理，健全装备制造出口产品退换货制度，允许进口入境期限较短的二手研发用关键设备"⟩
theorem rule_655c23a0381a_34 (e : Evidence) :
    review check_655c23a0381a_34 e = .supports ↔ e.scope check_655c23a0381a_34.lead = .yes ∧
      e.subject check_655c23a0381a_34.lead = .yes ∧ frameMatches check_655c23a0381a_34 e = .yes ∧ e.excepted = .no ∧
      found check_655c23a0381a_34 e true = true ∧ found check_655c23a0381a_34 e false = false :=
  support_iff check_655c23a0381a_34 e
example : tests check_655c23a0381a_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十九条（节选）　自贸试验区应当积极承接北京非首都功能疏解转移，与北京中关村、天津滨海新区等各类开发园区深度合作，加快建设京津冀产业合作新平台，共同打造高端产业链和世界级产业集群。
明确要求的主语或事项与履行记录
-/
def check_655c23a0381a_39 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极承接北京非首都功能疏解转移，与北京中关村、天津滨海新区等各类开发园区深度合作，加快建设京津冀产业合作新平台，共同打造高端产业链和世界级产业集群"⟩
theorem rule_655c23a0381a_39 (e : Evidence) :
    review check_655c23a0381a_39 e = .supports ↔ e.scope check_655c23a0381a_39.lead = .yes ∧
      e.subject check_655c23a0381a_39.lead = .yes ∧ frameMatches check_655c23a0381a_39 e = .yes ∧ e.excepted = .no ∧
      found check_655c23a0381a_39 e true = true ∧ found check_655c23a0381a_39 e false = false :=
  support_iff check_655c23a0381a_39 e
example : tests check_655c23a0381a_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十三条（节选）　塞罕坝机械林场应当建立森林草原防火专家组,对森林草原火灾预防、科学灭火组织指挥、力量调动使用、灭火措施、应急处置、火灾调查评估规划等提出意见建议。
明确要求的主语或事项与履行记录
-/
def check_53829ec33b70_13 : Rule :=
  ⟨"塞罕坝机械林场", .subject, "应当建立森林草原防火专家组,对森林草原火灾预防、科学灭火组织指挥、力量调动使用、灭火措施、应急处置、火灾调查评估规划等提出意见建议"⟩
theorem rule_53829ec33b70_13 (e : Evidence) :
    review check_53829ec33b70_13 e = .supports ↔ e.scope check_53829ec33b70_13.lead = .yes ∧
      e.subject check_53829ec33b70_13.lead = .yes ∧ frameMatches check_53829ec33b70_13 e = .yes ∧ e.excepted = .no ∧
      found check_53829ec33b70_13 e true = true ∧ found check_53829ec33b70_13 e false = false :=
  support_iff check_53829ec33b70_13 e
example : tests check_53829ec33b70_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十九条（节选）　塞罕坝机械林场内应当推动建立航空护林工作机制,根据实际情况开展塞罕坝森林草原航空巡护、侦察、灭火作业,提高火情监测水平和火灾扑救能力。
明确要求的主语或事项与履行记录
-/
def check_53829ec33b70_39 : Rule :=
  ⟨"塞罕坝机械林场内", .subject, "应当推动建立航空护林工作机制,根据实际情况开展塞罕坝森林草原航空巡护、侦察、灭火作业,提高火情监测水平和火灾扑救能力"⟩
theorem rule_53829ec33b70_39 (e : Evidence) :
    review check_53829ec33b70_39 e = .supports ↔ e.scope check_53829ec33b70_39.lead = .yes ∧
      e.subject check_53829ec33b70_39.lead = .yes ∧ frameMatches check_53829ec33b70_39 e = .yes ∧ e.excepted = .no ∧
      found check_53829ec33b70_39 e true = true ∧ found check_53829ec33b70_39 e false = false :=
  support_iff check_53829ec33b70_39 e
example : tests check_53829ec33b70_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十条（节选）　在塞罕坝机械林场以及周边区域从事旅游景区经营的单位应当在景区入口设置火源火种收集箱,安装火源火种探测设备,对进入人员、车辆进行防火检查,清查、阻止携带火源火种、易燃易爆物品人员进入景区景点。
明确要求的主语或事项与履行记录
-/
def check_53829ec33b70_50 : Rule :=
  ⟨"在塞罕坝机械林场以及周边区域从事旅游景区经营的单位", .subject, "应当在景区入口设置火源火种收集箱,安装火源火种探测设备,对进入人员、车辆进行防火检查,清查、阻止携带火源火种、易燃易爆物品人员进入景区景点"⟩
theorem rule_53829ec33b70_50 (e : Evidence) :
    review check_53829ec33b70_50 e = .supports ↔ e.scope check_53829ec33b70_50.lead = .yes ∧
      e.subject check_53829ec33b70_50.lead = .yes ∧ frameMatches check_53829ec33b70_50 e = .yes ∧ e.excepted = .no ∧
      found check_53829ec33b70_50 e true = true ∧ found check_53829ec33b70_50 e false = false :=
  support_iff check_53829ec33b70_50 e
example : tests check_53829ec33b70_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三条（节选）　养老服务是社会公共服务体系的重要组成部分，应当坚持政府主导、社会参与，市场运作、统筹发展，保障基本、普惠多样的原则，健全居家为基础，社区为依托，机构为支撑，居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，满足多层次、多样化的养老服务需求。
明确要求的主语或事项与履行记录
-/
def check_12d8829bab6e_3 : Rule :=
  ⟨"养老服务是社会公共服务体系的重要组成部分，", .subject, "应当坚持政府主导、社会参与，市场运作、统筹发展，保障基本、普惠多样的原则，健全居家为基础，社区为依托，机构为支撑，居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，满足多层次、多样化的养老服务需求"⟩
theorem rule_12d8829bab6e_3 (e : Evidence) :
    review check_12d8829bab6e_3 e = .supports ↔ e.scope check_12d8829bab6e_3.lead = .yes ∧
      e.subject check_12d8829bab6e_3.lead = .yes ∧ frameMatches check_12d8829bab6e_3 e = .yes ∧ e.excepted = .no ∧
      found check_12d8829bab6e_3 e true = true ∧ found check_12d8829bab6e_3 e false = false :=
  support_iff check_12d8829bab6e_3 e
set_option maxRecDepth 4096 in
example : tests check_12d8829bab6e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门应当出台相关扶持政策，促进养老事业和养老产业协同发展，推动与老年人生活相关的食品、药品、保健品等行业规范发展，培育智慧养老新业态，支持相关行业、企业在健康促进、健康监测、康复护理、辅助器具、智能看护、应急救援等领域，开展智能养老设备、老年人适用产品和新技术的研发、创新和应用，提高老年人用品的供给质量和水平。
明确要求的主语或事项与履行记录
-/
def check_12d8829bab6e_55 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .subject, "应当出台相关扶持政策，促进养老事业和养老产业协同发展，推动与老年人生活相关的食品、药品、保健品等行业规范发展，培育智慧养老新业态，支持相关行业、企业在健康促进、健康监测、康复护理、辅助器具、智能看护、应急救援等领域，开展智能养老设备、老年人适用产品和新技术的研发、创新和应用，提高老年人用品的供给质量和水平"⟩
theorem rule_12d8829bab6e_55 (e : Evidence) :
    review check_12d8829bab6e_55 e = .supports ↔ e.scope check_12d8829bab6e_55.lead = .yes ∧
      e.subject check_12d8829bab6e_55.lead = .yes ∧ frameMatches check_12d8829bab6e_55 e = .yes ∧ e.excepted = .no ∧
      found check_12d8829bab6e_55 e true = true ∧ found check_12d8829bab6e_55 e false = false :=
  support_iff check_12d8829bab6e_55 e
set_option maxRecDepth 4096 in
example : tests check_12d8829bab6e_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二十五条（节选）　对不明确腐蚀性、毒性、易燃性、反应性等危险特性的固体废物，由产生固体废物的单位自行或者委托有关技术鉴定机构进行鉴别，因原料、工艺改变导致固体废物属性发生变化的，应当及时予以鉴别。
明确要求的前件与履行记录
-/
def check_9283ed4b6456_25 : Rule :=
  ⟨"对不明确腐蚀性、毒性、易燃性、反应性等危险特性的固体废物，由产生固体废物的单位自行或者委托有关技术鉴定机构进行鉴别，因原料、工艺改变导致固体废物属性发生变化的，", .condition, "应当及时予以鉴别"⟩
theorem rule_9283ed4b6456_25 (e : Evidence) :
    review check_9283ed4b6456_25 e = .supports ↔ e.scope check_9283ed4b6456_25.lead = .yes ∧
      e.subject check_9283ed4b6456_25.lead = .yes ∧ frameMatches check_9283ed4b6456_25 e = .yes ∧ e.excepted = .no ∧
      found check_9283ed4b6456_25 e true = true ∧ found check_9283ed4b6456_25 e false = false :=
  support_iff check_9283ed4b6456_25 e
example : tests check_9283ed4b6456_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十三条（节选）　地方铁路建设项目的安全设施，应当与主体工程同时设计、同时施工、同时投入使用。
明确要求的主语或事项与履行记录
-/
def check_7f664a7cd69b_33 : Rule :=
  ⟨"地方铁路建设项目的安全设施，", .subject, "应当与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_7f664a7cd69b_33 (e : Evidence) :
    review check_7f664a7cd69b_33 e = .supports ↔ e.scope check_7f664a7cd69b_33.lead = .yes ∧
      e.subject check_7f664a7cd69b_33.lead = .yes ∧ frameMatches check_7f664a7cd69b_33 e = .yes ∧ e.excepted = .no ∧
      found check_7f664a7cd69b_33 e true = true ∧ found check_7f664a7cd69b_33 e false = false :=
  support_iff check_7f664a7cd69b_33 e
example : tests check_7f664a7cd69b_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二十六条（节选）　需要报经主管部门批准的建设项目，安全设施设计文件应当随项目设计文件一并审批；
明确要求的主语或事项与履行记录
-/
def check_16c5d607e5bb_26 : Rule :=
  ⟨"需要报经主管部门批准的建设项目，安全设施设计文件", .subject, "应当随项目设计文件一并审批"⟩
theorem rule_16c5d607e5bb_26 (e : Evidence) :
    review check_16c5d607e5bb_26 e = .supports ↔ e.scope check_16c5d607e5bb_26.lead = .yes ∧
      e.subject check_16c5d607e5bb_26.lead = .yes ∧ frameMatches check_16c5d607e5bb_26 e = .yes ∧ e.excepted = .no ∧
      found check_16c5d607e5bb_26 e true = true ∧ found check_16c5d607e5bb_26 e false = false :=
  support_iff check_16c5d607e5bb_26 e
example : tests check_16c5d607e5bb_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十二条（节选）　县级以上人民政府气象主管机构及其所属的气象台站，应当推广先进的气象科学技术，提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平，并根据需要和条件，制作或者发布农业气象预报、城市环境气象预报、火险气象等级和大气污染气象潜势预报等专业气象预报。
明确要求的主语或事项与履行记录
-/
def check_39d6bb55eb58_12 : Rule :=
  ⟨"县级以上人民政府气象主管机构及其所属的气象台站，", .subject, "应当推广先进的气象科学技术，提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平，并根据需要和条件，制作或者发布农业气象预报、城市环境气象预报、火险气象等级和大气污染气象潜势预报等专业气象预报"⟩
theorem rule_39d6bb55eb58_12 (e : Evidence) :
    review check_39d6bb55eb58_12 e = .supports ↔ e.scope check_39d6bb55eb58_12.lead = .yes ∧
      e.subject check_39d6bb55eb58_12.lead = .yes ∧ frameMatches check_39d6bb55eb58_12 e = .yes ∧ e.excepted = .no ∧
      found check_39d6bb55eb58_12 e true = true ∧ found check_39d6bb55eb58_12 e false = false :=
  support_iff check_39d6bb55eb58_12 e
example : tests check_39d6bb55eb58_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第九条（节选）　警车、消防车、救护车、工程救险车安装、使用警报器和标志灯具，应当报省公安机关交通管理部门批准，取得使用证件。
明确要求的主语或事项与履行记录
-/
def check_50416c5d08e1_9 : Rule :=
  ⟨"警车、消防车、救护车、工程救险车安装、使用警报器和标志灯具，", .subject, "应当报省公安机关交通管理部门批准，取得使用证件"⟩
theorem rule_50416c5d08e1_9 (e : Evidence) :
    review check_50416c5d08e1_9 e = .supports ↔ e.scope check_50416c5d08e1_9.lead = .yes ∧
      e.subject check_50416c5d08e1_9.lead = .yes ∧ frameMatches check_50416c5d08e1_9 e = .yes ∧ e.excepted = .no ∧
      found check_50416c5d08e1_9 e true = true ∧ found check_50416c5d08e1_9 e false = false :=
  support_iff check_50416c5d08e1_9 e
example : tests check_50416c5d08e1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十八条（节选）　村集体经济组织或者村民委员会主管会计的任免和调换，必须经村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议通过，经乡农经管理机构考核、批准，报县级人民政府农业行政主管部门和财政部门备案。
明确要求的主语或事项与履行记录
-/
def check_59bcded3f42a_28 : Rule :=
  ⟨"村集体经济组织或者村民委员会主管会计的任免和调换，", .subject, "必须经村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议通过，经乡农经管理机构考核、批准，报县级人民政府农业行政主管部门和财政部门备案"⟩
theorem rule_59bcded3f42a_28 (e : Evidence) :
    review check_59bcded3f42a_28 e = .supports ↔ e.scope check_59bcded3f42a_28.lead = .yes ∧
      e.subject check_59bcded3f42a_28.lead = .yes ∧ frameMatches check_59bcded3f42a_28 e = .yes ∧ e.excepted = .no ∧
      found check_59bcded3f42a_28 e true = true ∧ found check_59bcded3f42a_28 e false = false :=
  support_iff check_59bcded3f42a_28 e
example : tests check_59bcded3f42a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十六条（节选）　经产前诊断，依照《母婴保健法》和本条例规定需要终止妊娠的，由医师提出终止妊娠的医学意见，当事人应当到指定的医疗保健机构接受终止妊娠手术。
明确要求的前件与履行记录
-/
def check_78aeaaba71f9_16 : Rule :=
  ⟨"经产前诊断，依照《母婴保健法》和本条例规定需要终止妊娠的，由医师提出终止妊娠的医学意见，当事人", .condition, "应当到指定的医疗保健机构接受终止妊娠手术"⟩
theorem rule_78aeaaba71f9_16 (e : Evidence) :
    review check_78aeaaba71f9_16 e = .supports ↔ e.scope check_78aeaaba71f9_16.lead = .yes ∧
      e.subject check_78aeaaba71f9_16.lead = .yes ∧ frameMatches check_78aeaaba71f9_16 e = .yes ∧ e.excepted = .no ∧
      found check_78aeaaba71f9_16 e true = true ∧ found check_78aeaaba71f9_16 e false = false :=
  support_iff check_78aeaaba71f9_16 e
example : tests check_78aeaaba71f9_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第九条（节选）　民用机场的规划、建设应当坚持科学布局、统筹协调、突出重点、安全绿色，依法落实国防要求，结合地区发展实际和机场功能定位统筹机场建设，节约集约用地，保护生态环境。
明确要求的主语或事项与履行记录
-/
def check_31b9e74b77e8_9 : Rule :=
  ⟨"民用机场的规划、建设", .subject, "应当坚持科学布局、统筹协调、突出重点、安全绿色，依法落实国防要求，结合地区发展实际和机场功能定位统筹机场建设，节约集约用地，保护生态环境"⟩
theorem rule_31b9e74b77e8_9 (e : Evidence) :
    review check_31b9e74b77e8_9 e = .supports ↔ e.scope check_31b9e74b77e8_9.lead = .yes ∧
      e.subject check_31b9e74b77e8_9.lead = .yes ∧ frameMatches check_31b9e74b77e8_9 e = .yes ∧ e.excepted = .no ∧
      found check_31b9e74b77e8_9 e true = true ∧ found check_31b9e74b77e8_9 e false = false :=
  support_iff check_31b9e74b77e8_9 e
example : tests check_31b9e74b77e8_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第十八条（节选）　民用机场应当具备防范和处置无人驾驶航空器的能力，依法配备必要的探测、反制设备，并在有关机关的监督和指导下按照规定的权限和程序使用。
明确要求的主语或事项与履行记录
-/
def check_31b9e74b77e8_18 : Rule :=
  ⟨"民用机场", .subject, "应当具备防范和处置无人驾驶航空器的能力，依法配备必要的探测、反制设备，并在有关机关的监督和指导下按照规定的权限和程序使用"⟩
theorem rule_31b9e74b77e8_18 (e : Evidence) :
    review check_31b9e74b77e8_18 e = .supports ↔ e.scope check_31b9e74b77e8_18.lead = .yes ∧
      e.subject check_31b9e74b77e8_18.lead = .yes ∧ frameMatches check_31b9e74b77e8_18 e = .yes ∧ e.excepted = .no ∧
      found check_31b9e74b77e8_18 e true = true ∧ found check_31b9e74b77e8_18 e false = false :=
  support_iff check_31b9e74b77e8_18 e
example : tests check_31b9e74b77e8_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第二十八条（节选）　县级以上人民政府气象主管机构及其所属的气象台站应当提高公众气象预报的准确性、及时性和服务水平，完善灾害性天气监测、预报系统，提高灾害性天气预报、警报的准确率和时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测。
明确要求的主语或事项与履行记录
-/
def check_4f4e48859405_28 : Rule :=
  ⟨"县级以上人民政府气象主管机构及其所属的气象台站", .subject, "应当提高公众气象预报的准确性、及时性和服务水平，完善灾害性天气监测、预报系统，提高灾害性天气预报、警报的准确率和时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测"⟩
theorem rule_4f4e48859405_28 (e : Evidence) :
    review check_4f4e48859405_28 e = .supports ↔ e.scope check_4f4e48859405_28.lead = .yes ∧
      e.subject check_4f4e48859405_28.lead = .yes ∧ frameMatches check_4f4e48859405_28 e = .yes ∧ e.excepted = .no ∧
      found check_4f4e48859405_28 e true = true ∧ found check_4f4e48859405_28 e false = false :=
  support_iff check_4f4e48859405_28 e
example : tests check_4f4e48859405_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十九条（节选）　基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_cd176c1254da_29 : Rule :=
  ⟨"基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_cd176c1254da_29 (e : Evidence) :
    review check_cd176c1254da_29 e = .supports ↔ e.scope check_cd176c1254da_29.lead = .yes ∧
      e.subject check_cd176c1254da_29.lead = .yes ∧ frameMatches check_cd176c1254da_29 e = .yes ∧ e.excepted = .no ∧
      found check_cd176c1254da_29 e true = true ∧ found check_cd176c1254da_29 e false = false :=
  support_iff check_cd176c1254da_29 e
example : tests check_cd176c1254da_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十一条（节选）　公共汽车、出租车、轨道列车、渡轮等公共交通工具应当配备必要的消防器材和逃生工具，设置明显标识和使用说明，并保持完好、有效。
明确要求的主语或事项与履行记录
-/
def check_7f6d626aee9b_41 : Rule :=
  ⟨"公共汽车、出租车、轨道列车、渡轮等公共交通工具", .subject, "应当配备必要的消防器材和逃生工具，设置明显标识和使用说明，并保持完好、有效"⟩
theorem rule_7f6d626aee9b_41 (e : Evidence) :
    review check_7f6d626aee9b_41 e = .supports ↔ e.scope check_7f6d626aee9b_41.lead = .yes ∧
      e.subject check_7f6d626aee9b_41.lead = .yes ∧ frameMatches check_7f6d626aee9b_41 e = .yes ∧ e.excepted = .no ∧
      found check_7f6d626aee9b_41 e true = true ∧ found check_7f6d626aee9b_41 e false = false :=
  support_iff check_7f6d626aee9b_41 e
example : tests check_7f6d626aee9b_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十五条（节选）　港口所在地县级以上人民政府及其有关部门应当构建临港产业体系，加强港口与产业园区、物流园区、自贸试验区、综合保税区、保税物流中心的规划统筹和功能配套，依托沿海港口资源引导产业向临港区域集聚，支持精品钢铁、绿色石化、高端装备、医疗康养等临港产业和物流业、港航服务业发展，培育跨境电商、海水综合利用、滨海旅游等产业，推动港口、产业、城市融合发展。
明确要求的主语或事项与履行记录
-/
def check_eec7fa385f1c_45 : Rule :=
  ⟨"港口所在地县级以上人民政府及其有关部门", .subject, "应当构建临港产业体系，加强港口与产业园区、物流园区、自贸试验区、综合保税区、保税物流中心的规划统筹和功能配套，依托沿海港口资源引导产业向临港区域集聚，支持精品钢铁、绿色石化、高端装备、医疗康养等临港产业和物流业、港航服务业发展，培育跨境电商、海水综合利用、滨海旅游等产业，推动港口、产业、城市融合发展"⟩
theorem rule_eec7fa385f1c_45 (e : Evidence) :
    review check_eec7fa385f1c_45 e = .supports ↔ e.scope check_eec7fa385f1c_45.lead = .yes ∧
      e.subject check_eec7fa385f1c_45.lead = .yes ∧ frameMatches check_eec7fa385f1c_45 e = .yes ∧ e.excepted = .no ∧
      found check_eec7fa385f1c_45 e true = true ∧ found check_eec7fa385f1c_45 e false = false :=
  support_iff check_eec7fa385f1c_45 e
set_option maxRecDepth 4096 in
example : tests check_eec7fa385f1c_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十三条（节选）　单位和个人应当参加杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动。
明确要求的主语或事项与履行记录
-/
def check_b40629d06a8d_23 : Rule :=
  ⟨"单位和个人", .subject, "应当参加杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动"⟩
theorem rule_b40629d06a8d_23 (e : Evidence) :
    review check_b40629d06a8d_23 e = .supports ↔ e.scope check_b40629d06a8d_23.lead = .yes ∧
      e.subject check_b40629d06a8d_23.lead = .yes ∧ frameMatches check_b40629d06a8d_23 e = .yes ∧ e.excepted = .no ∧
      found check_b40629d06a8d_23 e true = true ∧ found check_b40629d06a8d_23 e false = false :=
  support_iff check_b40629d06a8d_23 e
example : tests check_b40629d06a8d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十一条（节选）　献血者的个人意愿应当得到尊重，个人隐私和信息受法律保护。
明确要求的主语或事项与履行记录
-/
def check_f605177db084_21 : Rule :=
  ⟨"献血者的个人意愿", .subject, "应当得到尊重，个人隐私和信息受法律保护"⟩
theorem rule_f605177db084_21 (e : Evidence) :
    review check_f605177db084_21 e = .supports ↔ e.scope check_f605177db084_21.lead = .yes ∧
      e.subject check_f605177db084_21.lead = .yes ∧ frameMatches check_f605177db084_21 e = .yes ∧ e.excepted = .no ∧
      found check_f605177db084_21 e true = true ∧ found check_f605177db084_21 e false = false :=
  support_iff check_f605177db084_21 e
example : tests check_f605177db084_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四十三条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分；
明确要求的前件与履行记录
-/
def check_f605177db084_43 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分"⟩
theorem rule_f605177db084_43 (e : Evidence) :
    review check_f605177db084_43 e = .supports ↔ e.scope check_f605177db084_43.lead = .yes ∧
      e.subject check_f605177db084_43.lead = .yes ∧ frameMatches check_f605177db084_43 e = .yes ∧ e.excepted = .no ∧
      found check_f605177db084_43 e true = true ∧ found check_f605177db084_43 e false = false :=
  support_iff check_f605177db084_43 e
example : tests check_f605177db084_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十五条（节选）　畜禽定点屠宰厂（点）屠宰的种猪、晚阉猪等肉品出厂（点）时，应当加盖专用检验标志，并在肉品品质检验合格证上标明相关信息。
明确要求的办理场合与履行记录
-/
def check_66b50374a6d6_25 : Rule :=
  ⟨"畜禽定点屠宰厂（点）屠宰的种猪、晚阉猪等肉品出厂（点）时，", .event, "应当加盖专用检验标志，并在肉品品质检验合格证上标明相关信息"⟩
theorem rule_66b50374a6d6_25 (e : Evidence) :
    review check_66b50374a6d6_25 e = .supports ↔ e.scope check_66b50374a6d6_25.lead = .yes ∧
      e.subject check_66b50374a6d6_25.lead = .yes ∧ frameMatches check_66b50374a6d6_25 e = .yes ∧ e.excepted = .no ∧
      found check_66b50374a6d6_25 e true = true ∧ found check_66b50374a6d6_25 e false = false :=
  support_iff check_66b50374a6d6_25 e
example : tests check_66b50374a6d6_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十六条（节选）　具有植物新品种权的品种，还应当经品种权人同意。
明确要求的主语或事项与履行记录
-/
def check_072129e34398_26 : Rule :=
  ⟨"具有植物新品种权的品种，还", .subject, "应当经品种权人同意"⟩
theorem rule_072129e34398_26 (e : Evidence) :
    review check_072129e34398_26 e = .supports ↔ e.scope check_072129e34398_26.lead = .yes ∧
      e.subject check_072129e34398_26.lead = .yes ∧ frameMatches check_072129e34398_26 e = .yes ∧ e.excepted = .no ∧
      found check_072129e34398_26 e true = true ∧ found check_072129e34398_26 e false = false :=
  support_iff check_072129e34398_26 e
example : tests check_072129e34398_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十六条（节选）　废弃食用菌菌包应当在下一生产周期开始前完成回收利用或者无害化处置，防止污染环境。
明确要求的主语或事项与履行记录
-/
def check_072129e34398_56 : Rule :=
  ⟨"废弃食用菌菌包", .subject, "应当在下一生产周期开始前完成回收利用或者无害化处置，防止污染环境"⟩
theorem rule_072129e34398_56 (e : Evidence) :
    review check_072129e34398_56 e = .supports ↔ e.scope check_072129e34398_56.lead = .yes ∧
      e.subject check_072129e34398_56.lead = .yes ∧ frameMatches check_072129e34398_56 e = .yes ∧ e.excepted = .no ∧
      found check_072129e34398_56 e true = true ∧ found check_072129e34398_56 e false = false :=
  support_iff check_072129e34398_56 e
example : tests check_072129e34398_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三十五条（节选）　危险货物托运人应当按照规定选择具有资质的承运人和承运车辆，向承运人说明危险货物的品名、性质、应急处置方法等情况。
明确要求的主语或事项与履行记录
-/
def check_58bf283e4050_35 : Rule :=
  ⟨"危险货物托运人", .subject, "应当按照规定选择具有资质的承运人和承运车辆，向承运人说明危险货物的品名、性质、应急处置方法等情况"⟩
theorem rule_58bf283e4050_35 (e : Evidence) :
    review check_58bf283e4050_35 e = .supports ↔ e.scope check_58bf283e4050_35.lead = .yes ∧
      e.subject check_58bf283e4050_35.lead = .yes ∧ frameMatches check_58bf283e4050_35 e = .yes ∧ e.excepted = .no ∧
      found check_58bf283e4050_35 e true = true ∧ found check_58bf283e4050_35 e false = false :=
  support_iff check_58bf283e4050_35 e
example : tests check_58bf283e4050_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十二条（节选）　长城利用应当以保护为前提，坚持把社会效益放在首位、社会效益和经济效益相统一，发挥长城在国防教育、爱国主义教育、传承中华优秀传统文化、弘扬民族精神、抗战精神中的独特作用。
明确要求的主语或事项与履行记录
-/
def check_ef59704e481b_32 : Rule :=
  ⟨"长城利用", .subject, "应当以保护为前提，坚持把社会效益放在首位、社会效益和经济效益相统一，发挥长城在国防教育、爱国主义教育、传承中华优秀传统文化、弘扬民族精神、抗战精神中的独特作用"⟩
theorem rule_ef59704e481b_32 (e : Evidence) :
    review check_ef59704e481b_32 e = .supports ↔ e.scope check_ef59704e481b_32.lead = .yes ∧
      e.subject check_ef59704e481b_32.lead = .yes ∧ frameMatches check_ef59704e481b_32 e = .yes ∧ e.excepted = .no ∧
      found check_ef59704e481b_32 e true = true ∧ found check_ef59704e481b_32 e false = false :=
  support_iff check_ef59704e481b_32 e
example : tests check_ef59704e481b_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第二条（节选）　在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置与恢复重建、防震减灾宣传教育与科技进步等防震减灾活动，应当遵守本条例。
明确要求的主语或事项与履行记录
-/
def check_61f683a2d737_2 : Rule :=
  ⟨"在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置与恢复重建、防震减灾宣传教育与科技进步等防震减灾活动，", .subject, "应当遵守本条例"⟩
theorem rule_61f683a2d737_2 (e : Evidence) :
    review check_61f683a2d737_2 e = .supports ↔ e.scope check_61f683a2d737_2.lead = .yes ∧
      e.subject check_61f683a2d737_2.lead = .yes ∧ frameMatches check_61f683a2d737_2 e = .yes ∧ e.excepted = .no ∧
      found check_61f683a2d737_2 e true = true ∧ found check_61f683a2d737_2 e false = false :=
  support_iff check_61f683a2d737_2 e
example : tests check_61f683a2d737_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十一条（节选）　自然保护区内应当按照自然保护区总体规划发展绿色生态农业，鼓励和推广使用高效、低毒、低残留农药。
明确要求的主语或事项与履行记录
-/
def check_98953e5f8e97_31 : Rule :=
  ⟨"自然保护区内", .subject, "应当按照自然保护区总体规划发展绿色生态农业，鼓励和推广使用高效、低毒、低残留农药"⟩
theorem rule_98953e5f8e97_31 (e : Evidence) :
    review check_98953e5f8e97_31 e = .supports ↔ e.scope check_98953e5f8e97_31.lead = .yes ∧
      e.subject check_98953e5f8e97_31.lead = .yes ∧ frameMatches check_98953e5f8e97_31 e = .yes ∧ e.excepted = .no ∧
      found check_98953e5f8e97_31 e true = true ∧ found check_98953e5f8e97_31 e false = false :=
  support_iff check_98953e5f8e97_31 e
example : tests check_98953e5f8e97_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
