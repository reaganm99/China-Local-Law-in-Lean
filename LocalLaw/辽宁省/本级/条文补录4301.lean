import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第二十二条（节选）　公共人力资源服务机构应当履行公共就业和人才服务等公益性服务职能，免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续；（七）流动人员人事档案管理；（八）省、市、县人民政府确定的其他服务。
逐项履行核对
-/
def check_7dddee3249dd_22 : Rule := ⟨.duty, "公共人力资源服务机构应当履行公共就业和人才服务等公益性服务职能，免费提供下列服务：", ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "流动人员人事档案管理", "省、市、县人民政府确定的其他服务"]⟩
theorem rule_7dddee3249dd_22 (e : Evidence) (k : Nat) (s : String) (h : check_7dddee3249dd_22.items[k]? = some s) :
    (review check_7dddee3249dd_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7dddee3249dd_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7dddee3249dd_22 e k s h, applicable check_7dddee3249dd_22 e k s h⟩
example : probes check_7dddee3249dd_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第八条（节选）　价格主管部门具有下列职权：（一）进入被检查单位或者个人的经营、办公场所实施检查；（二）依法查阅或者调阅被检查单位或者个人与价格有关的报表、账簿、票据、文件等数据；（三）向价格违法案件当事人、有关单位或者知情人进行调查，抄录、复印有关证据材料，必要时可以依法采取拍照、录音、录像等方式取证；（四）必要时可暂时封存、扣留与价格违法案件有关的物品；（五）法律、法规赋予的其他职权。
逐项职权核对
-/
def check_74eb9f6ab263_8 : Rule := ⟨.power, "价格主管部门具有下列职权：", ["进入被检查单位或者个人的经营、办公场所实施检查", "依法查阅或者调阅被检查单位或者个人与价格有关的报表、账簿、票据、文件等数据", "向价格违法案件当事人、有关单位或者知情人进行调查，抄录、复印有关证据材料，必要时可以依法采取拍照、录音、录像等方式取证", "必要时可暂时封存、扣留与价格违法案件有关的物品", "法律、法规赋予的其他职权"]⟩
theorem rule_74eb9f6ab263_8 (e : Evidence) (k : Nat) (s : String) (h : check_74eb9f6ab263_8.items[k]? = some s) :
    (review check_74eb9f6ab263_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_74eb9f6ab263_8 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_74eb9f6ab263_8 e k s h, applicable check_74eb9f6ab263_8 e k s h⟩
example : probes check_74eb9f6ab263_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十九条（节选）　经营者不得实施下列法律规定的垄断行为：（一）具有竞争关系的经营者达成垄断协议或者经营者与交易相对人达成垄断协议，行业协会组织本行业的经营者达成垄断协议；（二）具有市场支配地位的经营者从事滥用市场支配地位的行为；（三）实施违反法律规定的具有或者可能具有排除、限制竞争效果的经营者集中；（四）法律规定禁止经营者从事的其他垄断行为。
逐项禁令核对
-/
def check_88c94f584724_19 : Rule := ⟨.prohibition, "经营者不得实施下列法律规定的垄断行为：", ["具有竞争关系的经营者达成垄断协议或者经营者与交易相对人达成垄断协议，行业协会组织本行业的经营者达成垄断协议", "具有市场支配地位的经营者从事滥用市场支配地位的行为", "实施违反法律规定的具有或者可能具有排除、限制竞争效果的经营者集中", "法律规定禁止经营者从事的其他垄断行为"]⟩
theorem rule_88c94f584724_19 (e : Evidence) (k : Nat) (s : String) (h : check_88c94f584724_19.items[k]? = some s) :
    (review check_88c94f584724_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88c94f584724_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_88c94f584724_19 e k s h, applicable check_88c94f584724_19 e k s h⟩
example : probes check_88c94f584724_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第十一条（节选）　劳动保障行政部门履行下列劳动监察职责：（一）宣传贯彻劳动法律、法规；（二）受理对违反劳动法律、法规行为的检举或者投诉；（三）对用人单位遵守劳动法律、法规情况进行监督检查，依法纠正和查处违反劳动法律、法规行为；（四）对劳动监察人员进行培训、管理和监督；（五）法律、法规规定的其他监察职责。
逐项分工核对
-/
def check_507fe8d4dca0_11 : Rule := ⟨.responsibility, "劳动保障行政部门履行下列劳动监察职责：", ["宣传贯彻劳动法律、法规", "受理对违反劳动法律、法规行为的检举或者投诉", "对用人单位遵守劳动法律、法规情况进行监督检查，依法纠正和查处违反劳动法律、法规行为", "对劳动监察人员进行培训、管理和监督", "法律、法规规定的其他监察职责"]⟩
theorem rule_507fe8d4dca0_11 (e : Evidence) (k : Nat) (s : String) (h : check_507fe8d4dca0_11.items[k]? = some s) :
    (review check_507fe8d4dca0_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_507fe8d4dca0_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_507fe8d4dca0_11 e k s h, applicable check_507fe8d4dca0_11 e k s h⟩
example : probes check_507fe8d4dca0_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第十八条（节选）　鉴定人执业享有下列权利：（一）了解、查阅与鉴定事项有关的资料，询问与鉴定事项有关的当事人、证人等；（二）拒绝接受不合法的鉴定指派和鉴定要求，拒绝回答与鉴定无关的问题；（三）实施鉴定所必需的检验、检查、勘查和模拟实验；（四）保留不同鉴定意见；（五）参加鉴定业务教育培训；（六）获得合法报酬；（七）法律、法规规定的其他权利。
逐项权利核对
-/
def check_bd4bf52e716e_18 : Rule := ⟨.right, "鉴定人执业享有下列权利：", ["了解、查阅与鉴定事项有关的资料，询问与鉴定事项有关的当事人、证人等", "拒绝接受不合法的鉴定指派和鉴定要求，拒绝回答与鉴定无关的问题", "实施鉴定所必需的检验、检查、勘查和模拟实验", "保留不同鉴定意见", "参加鉴定业务教育培训", "获得合法报酬", "法律、法规规定的其他权利"]⟩
theorem rule_bd4bf52e716e_18 (e : Evidence) (k : Nat) (s : String) (h : check_bd4bf52e716e_18.items[k]? = some s) :
    (review check_bd4bf52e716e_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bd4bf52e716e_18 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_bd4bf52e716e_18 e k s h, applicable check_bd4bf52e716e_18 e k s h⟩
example : probes check_bd4bf52e716e_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十九条（节选）　采矿权人在矿山生产过程中或者在停办和关闭矿山前，应当根据矿山地质环境保护与土地复垦方案，履行下列矿山地质环境治理和恢复义务：（一）整修被损坏的道路、建筑、地面设施，达到安全、可利用状态；（二）整治被破坏的土地，达到种植、养殖或者其他可供利用的状态；（三）整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，达到与周围环境相协调；（四）采取有效技术措施，使地下井巷、采空区达到安全状态；（五）依法处理矿山开采废弃物；（六）解决因采矿导致的地下水水位下降所造成的群众饮水问题；（七）法律、法规规定的其他矿山地质环境治理和恢复义务。
逐项履行核对
-/
def check_cf5fb2bd5728_19 : Rule := ⟨.duty, "采矿权人在矿山生产过程中或者在停办和关闭矿山前，应当根据矿山地质环境保护与土地复垦方案，履行下列矿山地质环境治理和恢复义务：", ["整修被损坏的道路、建筑、地面设施，达到安全、可利用状态", "整治被破坏的土地，达到种植、养殖或者其他可供利用的状态", "整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，达到与周围环境相协调", "采取有效技术措施，使地下井巷、采空区达到安全状态", "依法处理矿山开采废弃物", "解决因采矿导致的地下水水位下降所造成的群众饮水问题", "法律、法规规定的其他矿山地质环境治理和恢复义务"]⟩
theorem rule_cf5fb2bd5728_19 (e : Evidence) (k : Nat) (s : String) (h : check_cf5fb2bd5728_19.items[k]? = some s) :
    (review check_cf5fb2bd5728_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cf5fb2bd5728_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cf5fb2bd5728_19 e k s h, applicable check_cf5fb2bd5728_19 e k s h⟩
example : probes check_cf5fb2bd5728_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十三条（节选）　开发区管理机构依法履行下列主要职责：（一）贯彻执行法律、法规、规章，制定和实施开发区各项管理制度；（二）负责组织实施省、市开发区发展规划和政策措施，编制本开发区产业发展等相关规划；（三）根据国家和省有关产业政策，编制产业发展目录，统筹产业布局，按照有关规定负责审批或者审核开发区内的投资建设项目；（四）制定招商引资政策，健全招商引资机制，整合招商引资资源，搭建招商引资平台；（五）健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系；（六）协调落实区域内基础设施和公共服务设施的建设和管理；（七）发布公共信息，为企业和相关机构提供指导、咨询和服务；（八）按照有关规定依法履行各级人民政府下放的有关权限；（九）所在地人民政府赋予的其他与经济管理和社会投资服务相关职能。
逐项分工核对
-/
def check_520b224087ac_23 : Rule := ⟨.responsibility, "开发区管理机构依法履行下列主要职责：", ["贯彻执行法律、法规、规章，制定和实施开发区各项管理制度", "负责组织实施省、市开发区发展规划和政策措施，编制本开发区产业发展等相关规划", "根据国家和省有关产业政策，编制产业发展目录，统筹产业布局，按照有关规定负责审批或者审核开发区内的投资建设项目", "制定招商引资政策，健全招商引资机制，整合招商引资资源，搭建招商引资平台", "健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系", "协调落实区域内基础设施和公共服务设施的建设和管理", "发布公共信息，为企业和相关机构提供指导、咨询和服务", "按照有关规定依法履行各级人民政府下放的有关权限", "所在地人民政府赋予的其他与经济管理和社会投资服务相关职能"]⟩
theorem rule_520b224087ac_23 (e : Evidence) (k : Nat) (s : String) (h : check_520b224087ac_23.items[k]? = some s) :
    (review check_520b224087ac_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_520b224087ac_23 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_520b224087ac_23 e k s h, applicable check_520b224087ac_23 e k s h⟩
example : probes check_520b224087ac_23 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第九条（节选）　志愿者享有下列权利：（一）选择参加志愿服务活动，拒绝提供超出其自身能力的志愿服务；（二）获得志愿服务活动真实、准确、完整的信息；（三）获得从事志愿服务工作必要的条件、保障；（四）获得志愿服务活动所需培训；（五）无偿获得本人的志愿服务记录证明；（六）未经本人同意，个人信息不得被公开或者泄露；（七）自愿加入或者退出志愿服务组织；（八）参加志愿服务组织的志愿者，对志愿服务组织的工作提出建议和意见；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_64cbf5323ab4_9 : Rule := ⟨.right, "志愿者享有下列权利：", ["选择参加志愿服务活动，拒绝提供超出其自身能力的志愿服务", "获得志愿服务活动真实、准确、完整的信息", "获得从事志愿服务工作必要的条件、保障", "获得志愿服务活动所需培训", "无偿获得本人的志愿服务记录证明", "未经本人同意，个人信息不得被公开或者泄露", "自愿加入或者退出志愿服务组织", "参加志愿服务组织的志愿者，对志愿服务组织的工作提出建议和意见", "法律、法规规定的其他权利"]⟩
theorem rule_64cbf5323ab4_9 (e : Evidence) (k : Nat) (s : String) (h : check_64cbf5323ab4_9.items[k]? = some s) :
    (review check_64cbf5323ab4_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64cbf5323ab4_9 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_64cbf5323ab4_9 e k s h, applicable check_64cbf5323ab4_9 e k s h⟩
example : probes check_64cbf5323ab4_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十二条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）等候服务或者购买商品时，依次排队；（二）使用公共设施时，保证干净、整洁，避免损坏；（三）在公共场所活动时，着装得体，不说脏话粗话，不大声喧哗，不违规使用高音喇叭，控制电子产品外放音量；（四）参观展览会、博览会和观看演出、比赛时，遵守场所规则、服从现场管理，遵循参观、观看礼仪；（五）从事娱乐、健身、装修等活动时，避免噪声扰民；（六）其他维护公共秩序方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_12 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["等候服务或者购买商品时，依次排队", "使用公共设施时，保证干净、整洁，避免损坏", "在公共场所活动时，着装得体，不说脏话粗话，不大声喧哗，不违规使用高音喇叭，控制电子产品外放音量", "参观展览会、博览会和观看演出、比赛时，遵守场所规则、服从现场管理，遵循参观、观看礼仪", "从事娱乐、健身、装修等活动时，避免噪声扰民", "其他维护公共秩序方面的行为规范"]⟩
theorem rule_20b8f0a91543_12 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_12.items[k]? = some s) :
    (review check_20b8f0a91543_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_12 e k s h, applicable check_20b8f0a91543_12 e k s h⟩
example : probes check_20b8f0a91543_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十四条（节选）　公民应当维护道路交通安全，遵守下列行为规范：（一）步行通过路口或者横穿道路时，走人行横道或者过街设施，不闯红灯、不跨越隔离设施；（二）驾驶非机动车时，应当按照交通信号指示，礼让行人，不超速、不逆行；（三）驾驶机动车时，主动让行执行紧急任务的消防车、救护车等优先通行车辆，规范使用灯光、喇叭，低速通过斑马线、积水路段，礼让行人，不加塞抢道，车内人员不向车外抛撒物品；（四）停放车辆时，不占用消防通道、人行道等禁止停车区域，不抢占他人停车位、抢用无障碍停车位，不阻塞无障碍设施；（五）乘坐公共交通工具时，自觉排队，先下后上，主动给需要关爱的老、弱、病、残、孕及怀抱婴儿的乘客让座，不食用有刺激性气味的食物，不抢座、霸座，不妨碍驾驶人安全驾驶；（六）机动车在行驶或者等待交通信号时，不在车行道内向车内人员进行兜售、发送物品或者乞讨等妨碍交通安全的行为；（七）公交车、巡游出租车、网约车等载客时，驾驶人用语文明、规范服务，不甩客、不欺客、不拒载；（八）使用共享单车等互联网租赁交通工具时，不乱丢弃或者故意损坏，按照指定区域规范停放；（九）其他维护道路交通安全方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_14 : Rule := ⟨.duty, "公民应当维护道路交通安全，遵守下列行为规范：", ["步行通过路口或者横穿道路时，走人行横道或者过街设施，不闯红灯、不跨越隔离设施", "驾驶非机动车时，应当按照交通信号指示，礼让行人，不超速、不逆行", "驾驶机动车时，主动让行执行紧急任务的消防车、救护车等优先通行车辆，规范使用灯光、喇叭，低速通过斑马线、积水路段，礼让行人，不加塞抢道，车内人员不向车外抛撒物品", "停放车辆时，不占用消防通道、人行道等禁止停车区域，不抢占他人停车位、抢用无障碍停车位，不阻塞无障碍设施", "乘坐公共交通工具时，自觉排队，先下后上，主动给需要关爱的老、弱、病、残、孕及怀抱婴儿的乘客让座，不食用有刺激性气味的食物，不抢座、霸座，不妨碍驾驶人安全驾驶", "机动车在行驶或者等待交通信号时，不在车行道内向车内人员进行兜售、发送物品或者乞讨等妨碍交通安全的行为", "公交车、巡游出租车、网约车等载客时，驾驶人用语文明、规范服务，不甩客、不欺客、不拒载", "使用共享单车等互联网租赁交通工具时，不乱丢弃或者故意损坏，按照指定区域规范停放", "其他维护道路交通安全方面的行为规范"]⟩
theorem rule_20b8f0a91543_14 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_14.items[k]? = some s) :
    (review check_20b8f0a91543_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_14 e k s h, applicable check_20b8f0a91543_14 e k s h⟩
example : probes check_20b8f0a91543_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十六条（节选）　公民应当文明用餐，遵守下列行为规范：（一）自觉抵制违法食用野生动物及其制品；（二）自觉尊重不同民族、不同地区饮食习惯；（三）自觉遵循餐桌礼仪，提倡分餐、使用公勺公筷；（四）自觉养成健康饮酒习惯，不酗酒、不强行劝酒；（五）其他文明用餐方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_16 : Rule := ⟨.duty, "公民应当文明用餐，遵守下列行为规范：", ["自觉抵制违法食用野生动物及其制品", "自觉尊重不同民族、不同地区饮食习惯", "自觉遵循餐桌礼仪，提倡分餐、使用公勺公筷", "自觉养成健康饮酒习惯，不酗酒、不强行劝酒", "其他文明用餐方面的行为规范"]⟩
theorem rule_20b8f0a91543_16 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_16.items[k]? = some s) :
    (review check_20b8f0a91543_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_16 e k s h, applicable check_20b8f0a91543_16 e k s h⟩
example : probes check_20b8f0a91543_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十八条（节选）　公民应当维护乡风文明，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助，主动化解矛盾纠纷；（二）崇尚勤劳致富，抵制好逸恶劳；（三）保持干净整洁，按照规定处理农村生活垃圾、污水和粪污；（四）保护乡村风貌，维护乡村良俗，涵育文明乡风；（五）摒弃陈规陋习，文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费，文明殡葬、祭扫，抵制封建迷信；（六）其他维护乡风文明方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_18 : Rule := ⟨.duty, "公民应当维护乡风文明，遵守下列行为规范：", ["遵守村规民约，邻里和谐互助，主动化解矛盾纠纷", "崇尚勤劳致富，抵制好逸恶劳", "保持干净整洁，按照规定处理农村生活垃圾、污水和粪污", "保护乡村风貌，维护乡村良俗，涵育文明乡风", "摒弃陈规陋习，文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费，文明殡葬、祭扫，抵制封建迷信", "其他维护乡风文明方面的行为规范"]⟩
theorem rule_20b8f0a91543_18 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_18.items[k]? = some s) :
    (review check_20b8f0a91543_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_18 e k s h, applicable check_20b8f0a91543_18 e k s h⟩
example : probes check_20b8f0a91543_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十条（节选）　公民应当维护家庭文明，遵守下列行为规范：（一）夫妻互相忠实、互相尊重、互相关爱；（二）成年子女履行对父母的赡养、扶助和保护义务，关心照料和看望问候老年人；（三）父母履行对未成年子女抚养、教育、保护义务，不纵容子女不良行为；（四）家庭成员间敬老爱幼，平等和睦相处，互相帮助，禁止家庭暴力、虐待、遗弃行为；（五）其他维护家庭文明方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_20 : Rule := ⟨.duty, "公民应当维护家庭文明，遵守下列行为规范：", ["夫妻互相忠实、互相尊重、互相关爱", "成年子女履行对父母的赡养、扶助和保护义务，关心照料和看望问候老年人", "父母履行对未成年子女抚养、教育、保护义务，不纵容子女不良行为", "家庭成员间敬老爱幼，平等和睦相处，互相帮助，禁止家庭暴力、虐待、遗弃行为", "其他维护家庭文明方面的行为规范"]⟩
theorem rule_20b8f0a91543_20 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_20.items[k]? = some s) :
    (review check_20b8f0a91543_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_20 e k s h, applicable check_20b8f0a91543_20 e k s h⟩
example : probes check_20b8f0a91543_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十一条（节选）　学校应当建设文明校园，遵守下列行为规范：（一）坚持立德树人，育人为本、德育为先，培养德智体美劳全面发展的社会主义建设者和接班人；（二）加强学生礼仪礼节教育和心理健康教育，尊重教师，友爱同学，丰富校园文化生活，营造有利于学生修身立德的氛围；（三）注重师德师风建设，以德立身、以德立学、以德施教、以德育德，文明教学，关爱学生，尊重学生人格尊严；（四）开展法治宣传教育，增强师生法治意识，自觉抵制校园欺凌行为，建设平安校园；（五）其他校园文明方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_21 : Rule := ⟨.duty, "学校应当建设文明校园，遵守下列行为规范：", ["坚持立德树人，育人为本、德育为先，培养德智体美劳全面发展的社会主义建设者和接班人", "加强学生礼仪礼节教育和心理健康教育，尊重教师，友爱同学，丰富校园文化生活，营造有利于学生修身立德的氛围", "注重师德师风建设，以德立身、以德立学、以德施教、以德育德，文明教学，关爱学生，尊重学生人格尊严", "开展法治宣传教育，增强师生法治意识，自觉抵制校园欺凌行为，建设平安校园", "其他校园文明方面的行为规范"]⟩
theorem rule_20b8f0a91543_21 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_21.items[k]? = some s) :
    (review check_20b8f0a91543_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_21 e k s h, applicable check_20b8f0a91543_21 e k s h⟩
example : probes check_20b8f0a91543_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十二条（节选）　公民应当诚实守信，遵守下列行为规范：（一）信守承诺，弘扬契约精神，自觉履行法定和约定义务；（二）诚信经营，不虚假宣传，不制假售假，自觉抵制商业贿赂；（三）勤勉敬业，恪尽职守，遵守职业道德；（四）尊法守法，自觉履行生效法律文书；（五）其他诚信建设方面的行为规范。
逐项履行核对
-/
def check_20b8f0a91543_22 : Rule := ⟨.duty, "公民应当诚实守信，遵守下列行为规范：", ["信守承诺，弘扬契约精神，自觉履行法定和约定义务", "诚信经营，不虚假宣传，不制假售假，自觉抵制商业贿赂", "勤勉敬业，恪尽职守，遵守职业道德", "尊法守法，自觉履行生效法律文书", "其他诚信建设方面的行为规范"]⟩
theorem rule_20b8f0a91543_22 (e : Evidence) (k : Nat) (s : String) (h : check_20b8f0a91543_22.items[k]? = some s) :
    (review check_20b8f0a91543_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_20b8f0a91543_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_20b8f0a91543_22 e k s h, applicable check_20b8f0a91543_22 e k s h⟩
example : probes check_20b8f0a91543_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十七条（节选）　旅游经营者享有下列权利：（一）依法自主经营，自愿加入行业组织；（二）拒绝没有合法依据的收费、摊派、检查、评比或者被要求提供无偿服务等；（三）拒绝旅游者提出的违法或者违反职业道德、社会公德以及有可能危害人身、财产安全的要求；（四）依法开展经营业务不受地域限制；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_590508e1bd80_27 : Rule := ⟨.right, "旅游经营者享有下列权利：", ["依法自主经营，自愿加入行业组织", "拒绝没有合法依据的收费、摊派、检查、评比或者被要求提供无偿服务等", "拒绝旅游者提出的违法或者违反职业道德、社会公德以及有可能危害人身、财产安全的要求", "依法开展经营业务不受地域限制", "法律、法规规定的其他权利"]⟩
theorem rule_590508e1bd80_27 (e : Evidence) (k : Nat) (s : String) (h : check_590508e1bd80_27.items[k]? = some s) :
    (review check_590508e1bd80_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_590508e1bd80_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_590508e1bd80_27 e k s h, applicable check_590508e1bd80_27 e k s h⟩
example : probes check_590508e1bd80_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十八条（节选）　禁止旅游经营者实施下列行为：（一）未经许可或者超越核定的经营范围从事旅游经营业务；（二）假冒其他旅游经营者的注册商标、质量认证标志，或者擅自使用其他旅游经营者的名称；（三）以零负团费等形式招揽游客进行不正当竞争；（四）业务往来中，账外给付佣金或者收受回扣；（五）串通、哄抬旅游服务价格或者实施价格欺诈；（六）发布虚假旅游广告或者向旅游者提供虚假旅游服务信息；（七）诱骗、胁迫旅游者购买商品或者接受服务；（八）未依法与聘用的专职导游员签订劳动合同，并为其支付劳动报酬和缴纳社会保险费；（九）向旅游者索取包价旅游合同以外的费用；（十）未经旅游者同意，擅自转团、并团，或者强行滞留旅游团队，在旅途中甩团、甩客；（十一）擅自增加、减少或者变更旅游合同约定的服务项目，或者降低旅游服务质量标准；（十二）未经旅游者同意为其拍摄照片或者泄露其私人信息；（十三）提供不符合食品安全、卫生标准的餐饮服务；（十四）安排参观或者参与损害国家利益和民族尊严，含有民族、种族、宗教、地域、性别和身体发育等歧视，以及涉及淫秽色情、邪教、赌博和教唆吸毒的项目或者活动；（十五）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_590508e1bd80_28 : Rule := ⟨.prohibition, "禁止旅游经营者实施下列行为：", ["未经许可或者超越核定的经营范围从事旅游经营业务", "假冒其他旅游经营者的注册商标、质量认证标志，或者擅自使用其他旅游经营者的名称", "以零负团费等形式招揽游客进行不正当竞争", "业务往来中，账外给付佣金或者收受回扣", "串通、哄抬旅游服务价格或者实施价格欺诈", "发布虚假旅游广告或者向旅游者提供虚假旅游服务信息", "诱骗、胁迫旅游者购买商品或者接受服务", "未依法与聘用的专职导游员签订劳动合同，并为其支付劳动报酬和缴纳社会保险费", "向旅游者索取包价旅游合同以外的费用", "未经旅游者同意，擅自转团、并团，或者强行滞留旅游团队，在旅途中甩团、甩客", "擅自增加、减少或者变更旅游合同约定的服务项目，或者降低旅游服务质量标准", "未经旅游者同意为其拍摄照片或者泄露其私人信息", "提供不符合食品安全、卫生标准的餐饮服务", "安排参观或者参与损害国家利益和民族尊严，含有民族、种族、宗教、地域、性别和身体发育等歧视，以及涉及淫秽色情、邪教、赌博和教唆吸毒的项目或者活动", "法律、法规禁止的其他行为"]⟩
theorem rule_590508e1bd80_28 (e : Evidence) (k : Nat) (s : String) (h : check_590508e1bd80_28.items[k]? = some s) :
    (review check_590508e1bd80_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_590508e1bd80_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_590508e1bd80_28 e k s h, applicable check_590508e1bd80_28 e k s h⟩
example : probes check_590508e1bd80_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第二十九条（节选）　法律援助人员享有下列权利：（一）要求受援人提供与法律援助案件有关的证据或者材料；（二）请求法律援助机构出具所需的函件；（三）要求有关国家机关和单位依法给予协助；（四）依法获得法律援助办案补贴；（五）拒绝承办没有事实和法律依据的事项；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0d78b7c20544_29 : Rule := ⟨.right, "法律援助人员享有下列权利：", ["要求受援人提供与法律援助案件有关的证据或者材料", "请求法律援助机构出具所需的函件", "要求有关国家机关和单位依法给予协助", "依法获得法律援助办案补贴", "拒绝承办没有事实和法律依据的事项", "法律、法规规定的其他权利"]⟩
theorem rule_0d78b7c20544_29 (e : Evidence) (k : Nat) (s : String) (h : check_0d78b7c20544_29.items[k]? = some s) :
    (review check_0d78b7c20544_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d78b7c20544_29 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0d78b7c20544_29 e k s h, applicable check_0d78b7c20544_29 e k s h⟩
example : probes check_0d78b7c20544_29 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十一条（节选）　受援人享有下列权利：（一）了解法律援助进展情况；（二）有证据证明法律援助人员未依法维护其合法权益的，可以要求法律援助机构另行指派法律援助人员；（三）认为法律援助人员在法律援助活动中有违法违规行为的，可以向司法行政机关投诉；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0d78b7c20544_31 : Rule := ⟨.right, "受援人享有下列权利：", ["了解法律援助进展情况", "有证据证明法律援助人员未依法维护其合法权益的，可以要求法律援助机构另行指派法律援助人员", "认为法律援助人员在法律援助活动中有违法违规行为的，可以向司法行政机关投诉", "法律、法规规定的其他权利"]⟩
theorem rule_0d78b7c20544_31 (e : Evidence) (k : Nat) (s : String) (h : check_0d78b7c20544_31.items[k]? = some s) :
    (review check_0d78b7c20544_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d78b7c20544_31 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0d78b7c20544_31 e k s h, applicable check_0d78b7c20544_31 e k s h⟩
example : probes check_0d78b7c20544_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第八条（节选）　省、市、县人民政府应当落实消防安全责任制，履行下列消防安全职责：（一）将消防工作纳入国民经济和社会发展规划，做好消防规划与国土空间规划衔接；（二）建立常态化火灾隐患排查整治机制，组织实施重大火灾隐患和区域性火灾隐患治理工作，实行重大火灾隐患挂牌督办制度；（三）建立健全消防工作考核评价体系，加强消防工作考核结果运用；（四）推动消防科学研究和技术创新，推广使用先进的消防和应急救援技术、设备，发展消防公益事业；（五）法律、法规规定的其他职责。
逐项履行核对
-/
def check_7de84bb45287_8 : Rule := ⟨.duty, "省、市、县人民政府应当落实消防安全责任制，履行下列消防安全职责：", ["将消防工作纳入国民经济和社会发展规划，做好消防规划与国土空间规划衔接", "建立常态化火灾隐患排查整治机制，组织实施重大火灾隐患和区域性火灾隐患治理工作，实行重大火灾隐患挂牌督办制度", "建立健全消防工作考核评价体系，加强消防工作考核结果运用", "推动消防科学研究和技术创新，推广使用先进的消防和应急救援技术、设备，发展消防公益事业", "法律、法规规定的其他职责"]⟩
theorem rule_7de84bb45287_8 (e : Evidence) (k : Nat) (s : String) (h : check_7de84bb45287_8.items[k]? = some s) :
    (review check_7de84bb45287_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7de84bb45287_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7de84bb45287_8 e k s h, applicable check_7de84bb45287_8 e k s h⟩
example : probes check_7de84bb45287_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十六条（节选）　畜牧兽医主管部门依法实施畜禽产品质量安全监督检查时，可以采取下列措施：（一）对饲养、收购、屠宰、贮藏、运输的畜禽产品及相关场所进行现场检查、抽样检测；（二）调查、了解畜禽产品质量安全的有关情况；（三）查阅、复制与畜禽产品质量安全有关的记录和其他资料；（四）查封、扣押有证据证明不符合畜禽产品质量安全标准的畜禽产品，违法使用的投入品以及用于违法生产的工具、设备；（五）查封存在危害人体健康和生命安全重大隐患的生产场所；（六）法律、法规规定的其他措施。
逐项权限核对
-/
def check_95a90ad40c50_26 : Rule := ⟨.option, "畜牧兽医主管部门依法实施畜禽产品质量安全监督检查时，可以采取下列措施：", ["对饲养、收购、屠宰、贮藏、运输的畜禽产品及相关场所进行现场检查、抽样检测", "调查、了解畜禽产品质量安全的有关情况", "查阅、复制与畜禽产品质量安全有关的记录和其他资料", "查封、扣押有证据证明不符合畜禽产品质量安全标准的畜禽产品，违法使用的投入品以及用于违法生产的工具、设备", "查封存在危害人体健康和生命安全重大隐患的生产场所", "法律、法规规定的其他措施"]⟩
theorem rule_95a90ad40c50_26 (e : Evidence) (k : Nat) (s : String) (h : check_95a90ad40c50_26.items[k]? = some s) :
    (review check_95a90ad40c50_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95a90ad40c50_26 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_95a90ad40c50_26 e k s h, applicable check_95a90ad40c50_26 e k s h⟩
example : probes check_95a90ad40c50_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十四条（节选）　当事人可以依法自主选择下列途径化解矛盾纠纷：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）救济救助；（八）法律法规规定的其他方式。
逐项权限核对
-/
def check_6eb7027b236e_34 : Rule := ⟨.option, "当事人可以依法自主选择下列途径化解矛盾纠纷：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "救济救助", "法律法规规定的其他方式"]⟩
theorem rule_6eb7027b236e_34 (e : Evidence) (k : Nat) (s : String) (h : check_6eb7027b236e_34.items[k]? = some s) :
    (review check_6eb7027b236e_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6eb7027b236e_34 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_6eb7027b236e_34 e k s h, applicable check_6eb7027b236e_34 e k s h⟩
example : probes check_6eb7027b236e_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十四条（节选）　市、县人民政府应当为符合下列条件并具有我省户籍的老年人免费提供基本殡葬服务：（一）享受定期定量抚恤和生活补助待遇的优抚对象；（二）享受特困人员救助供养的；（三）享受最低生活保障的；（四）属于计划生育特殊家庭的。
逐项履行核对
-/
def check_02b3454c6206_24 : Rule := ⟨.duty, "市、县人民政府应当为符合下列条件并具有我省户籍的老年人免费提供基本殡葬服务：", ["享受定期定量抚恤和生活补助待遇的优抚对象", "享受特困人员救助供养的", "享受最低生活保障的", "属于计划生育特殊家庭的"]⟩
theorem rule_02b3454c6206_24 (e : Evidence) (k : Nat) (s : String) (h : check_02b3454c6206_24.items[k]? = some s) :
    (review check_02b3454c6206_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_02b3454c6206_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_02b3454c6206_24 e k s h, applicable check_02b3454c6206_24 e k s h⟩
example : probes check_02b3454c6206_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十八条（节选）　用能单位和个人应当逐步采取下列节能措施：（一）改造低效中、小燃煤锅炉（窑炉）；（二）采用高效节能电动机、风机、泵类设备，实施电机系统节能改造；（三）实施余热、余压利用和替代石油改造；（四）采用高效节电照明产品、照明系统和新型节电光源；（五）采用技术成熟、效益显著的先进节能技术、工艺、设备、材料和先进管理方式。
逐项履行核对
-/
def check_4aae65160395_18 : Rule := ⟨.duty, "用能单位和个人应当逐步采取下列节能措施：", ["改造低效中、小燃煤锅炉（窑炉）", "采用高效节能电动机、风机、泵类设备，实施电机系统节能改造", "实施余热、余压利用和替代石油改造", "采用高效节电照明产品、照明系统和新型节电光源", "采用技术成熟、效益显著的先进节能技术、工艺、设备、材料和先进管理方式"]⟩
theorem rule_4aae65160395_18 (e : Evidence) (k : Nat) (s : String) (h : check_4aae65160395_18.items[k]? = some s) :
    (review check_4aae65160395_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4aae65160395_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4aae65160395_18 e k s h, applicable check_4aae65160395_18 e k s h⟩
example : probes check_4aae65160395_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十一条（节选）　行政执法机关及其行政执法人员不得有下列情形：（一）不履行法定职责或者超越、滥用行政执法权；（二）违反法定程序；（三）违法委托行政执法；（四）野蛮、粗暴执法；（五）泄露国家秘密、商业秘密或个人隐私；（六）徇私枉法；（七）法律、法规、规章禁止的其他行为。
逐项禁令核对
-/
def check_3c0159d4cd24_21 : Rule := ⟨.prohibition, "行政执法机关及其行政执法人员不得有下列情形：", ["不履行法定职责或者超越、滥用行政执法权", "违反法定程序", "违法委托行政执法", "野蛮、粗暴执法", "泄露国家秘密、商业秘密或个人隐私", "徇私枉法", "法律、法规、规章禁止的其他行为"]⟩
theorem rule_3c0159d4cd24_21 (e : Evidence) (k : Nat) (s : String) (h : check_3c0159d4cd24_21.items[k]? = some s) :
    (review check_3c0159d4cd24_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3c0159d4cd24_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3c0159d4cd24_21 e k s h, applicable check_3c0159d4cd24_21 e k s h⟩
example : probes check_3c0159d4cd24_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十六条（节选）　非物质文化遗产代表性项目保护单位享有下列权利：（一）开展知识和技艺传授、展示、讲学、学术研究以及生产等活动；（二）依法向他人提供产品和服务；（三）参加非公益性活动并获取相应的报酬；（四）开展保护工作有经济困难的，可以向县级以上人民政府及其文化主管部门申请资助；（五）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_2465e5b3a339_16 : Rule := ⟨.right, "非物质文化遗产代表性项目保护单位享有下列权利：", ["开展知识和技艺传授、展示、讲学、学术研究以及生产等活动", "依法向他人提供产品和服务", "参加非公益性活动并获取相应的报酬", "开展保护工作有经济困难的，可以向县级以上人民政府及其文化主管部门申请资助", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_2465e5b3a339_16 (e : Evidence) (k : Nat) (s : String) (h : check_2465e5b3a339_16.items[k]? = some s) :
    (review check_2465e5b3a339_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2465e5b3a339_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2465e5b3a339_16 e k s h, applicable check_2465e5b3a339_16 e k s h⟩
example : probes check_2465e5b3a339_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十条（节选）　代表性传承人享有下列权利：（一）开展知识和技艺传授、展示、讲学、学术研究以及艺术创作与生产等活动；（二）享受政府规定的传承人补助费；（三）获得传承、传播工作或者开展其他活动的相应报酬；（四）提出非物质文化遗产保护工作的意见、建议；（五）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_2465e5b3a339_20 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["开展知识和技艺传授、展示、讲学、学术研究以及艺术创作与生产等活动", "享受政府规定的传承人补助费", "获得传承、传播工作或者开展其他活动的相应报酬", "提出非物质文化遗产保护工作的意见、建议", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_2465e5b3a339_20 (e : Evidence) (k : Nat) (s : String) (h : check_2465e5b3a339_20.items[k]? = some s) :
    (review check_2465e5b3a339_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2465e5b3a339_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2465e5b3a339_20 e k s h, applicable check_2465e5b3a339_20 e k s h⟩
example : probes check_2465e5b3a339_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十二条（节选）　对预算执行情况应当重点监督下列内容：（一）预算执行情况是否符合法律、法规和本级人民代表大会及其常务委员会预算决议、决定的要求；（二）预算收入是否依法应收尽收，及时、足额征缴入库；（三）本级预算及部门预算批复、支出拨付、结转结余资金管理与使用情况；（四）重点支出、重大投资项目资金拨付和使用情况；（五）上级财政补助资金的安排和使用及对下级政府的转移支付情况；（六）预算收入超收、短收及其处理情况；（七）预备费管理和使用情况；（八）政府债务管理情况；（九）预算信息公开情况；（十）其他需要重点监督的事项。
逐项履行核对
-/
def check_1310e570443d_22 : Rule := ⟨.duty, "对预算执行情况应当重点监督下列内容：", ["预算执行情况是否符合法律、法规和本级人民代表大会及其常务委员会预算决议、决定的要求", "预算收入是否依法应收尽收，及时、足额征缴入库", "本级预算及部门预算批复、支出拨付、结转结余资金管理与使用情况", "重点支出、重大投资项目资金拨付和使用情况", "上级财政补助资金的安排和使用及对下级政府的转移支付情况", "预算收入超收、短收及其处理情况", "预备费管理和使用情况", "政府债务管理情况", "预算信息公开情况", "其他需要重点监督的事项"]⟩
theorem rule_1310e570443d_22 (e : Evidence) (k : Nat) (s : String) (h : check_1310e570443d_22.items[k]? = some s) :
    (review check_1310e570443d_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1310e570443d_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1310e570443d_22 e k s h, applicable check_1310e570443d_22 e k s h⟩
example : probes check_1310e570443d_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十条（节选）　车辆通过高速公路收费站时，不得有下列妨碍高速公路交费通行秩序的行为：（一）拒交、逃交、少交车辆通行费；（二）调换或者使用伪造的高速公路通行凭证；（三）强行冲闯高速公路收费站；（四）故意堵塞收费道口；（五）辱骂、威胁、殴打高速公路收费人员；（六）以各种非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行；（七）破坏收费设施；（八）其他妨碍高速公路交费通行秩序的行为。
逐项禁令核对
-/
def check_8f1a263e830b_30 : Rule := ⟨.prohibition, "车辆通过高速公路收费站时，不得有下列妨碍高速公路交费通行秩序的行为：", ["拒交、逃交、少交车辆通行费", "调换或者使用伪造的高速公路通行凭证", "强行冲闯高速公路收费站", "故意堵塞收费道口", "辱骂、威胁、殴打高速公路收费人员", "以各种非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行", "破坏收费设施", "其他妨碍高速公路交费通行秩序的行为"]⟩
theorem rule_8f1a263e830b_30 (e : Evidence) (k : Nat) (s : String) (h : check_8f1a263e830b_30.items[k]? = some s) :
    (review check_8f1a263e830b_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8f1a263e830b_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8f1a263e830b_30 e k s h, applicable check_8f1a263e830b_30 e k s h⟩
example : probes check_8f1a263e830b_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
