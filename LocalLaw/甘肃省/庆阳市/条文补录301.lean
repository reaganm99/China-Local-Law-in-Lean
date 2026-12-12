import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第十六条　农村村民有下列情形之一的，可以以户为单位向户籍所在村民小组提出宅基地和建房（规划许可）书面申请：
（一）无宅基地的；
（二）因子女结婚等原因确需分户居住而现有的宅基地低于分户标准的；
（三）现住房影响乡（镇）国土空间规划、村庄规划，需要搬迁重建的；
（四）符合政策规定迁入村集体经济组织落户为正式成员且在原籍没有宅基地的；
（五）因自然灾害损毁或者避让地质灾害搬迁的；
（六）符合本省规定的其他条件。
村民小组收到申请后，应当提交村民小组会议讨论，经讨论通过的，在本小组范围内公示，公示无异议或者异议不成立的，由村民小组提交村集体经济组织或者村民委员会审查盖章后，报送乡（镇）人民政府。
在乡、村庄规划区内不扩大原宅基地面积改造或者建设二层以下农村住房的，在村委会协调相邻权利人关系的基础上，由个人自主进行。自然资源主管部门应当免费提供农村住房建设规划技术导则。
市、县（区）人民政府应当完善以户为单位取得宅基地分配资格的具体条件和认定规则，不得以户籍登记作为分户申请宅基地的前置条件。
列举情形之一 · 「农村村民有下列情形之一的，可以以户为单位向户籍所在村民小组提出宅基地和建房（规划许可）书面申请：」
-/
def check_f78c0f63a0fc_16 := review .alternative 6
theorem rule_f78c0f63a0fc_16 (xs : List Item) :
    check_f78c0f63a0fc_16 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f78c0f63a0fc_16 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f78c0f63a0fc_16 (List.replicate 6 .no) = .clear := by decide
example : check_f78c0f63a0fc_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_f78c0f63a0fc_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第二十条　机动车驾驶人在公共停车设施停车时，应当遵守下列规定：
（一）服从停车设施管理人员指挥，有序停放车辆；
（二）按照收费标准缴纳停车费；
（三）正确使用停车设施、设备；
（四）不得停放载有易燃、易爆、有毒、有害等危险物品的车辆；
（五）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在公共停车设施停车时，应当遵守下列规定：」
-/
def check_75c11ec3df8f_20 := review .obligation 5
theorem rule_75c11ec3df8f_20 (xs : List Item) :
    check_75c11ec3df8f_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_75c11ec3df8f_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_75c11ec3df8f_20 (List.replicate 5 .yes) = .clear := by decide
example : check_75c11ec3df8f_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_75c11ec3df8f_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第三十五条　有下列情形之一的，不得设置道路临时停车泊位：
（一）城市主干道；
（二）在设有禁停标志、标线的路段，在机动车与非机动车道、人行道之间设有隔离设施的路段以及人行横道、施工地段；
（三）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点不足五十米以内的路段；
（四）公共汽车站、急救站、加油站、消防栓或者消防队（站）门前以及距离上述地点三十米以内的路段，使用上述设施的除外；
（五）消防通道和消防登高面、盲道；
（六）设有燃气管道、光缆线路等地下设施的路段；
（七）人行道上设置停车泊位剩余宽度不足三米的路段；
（八）不具备停车条件的城镇巷道；
（九）法律、法规规定的其他禁止施划道路临时停车泊位的路段。
已经施划的道路临时停车泊位不符合设置规定的，县（区）公安机关交通管理部门应当立即撤除并向社会公告。
列举情形之一 · 「有下列情形之一的，不得设置道路临时停车泊位：」
-/
def check_75c11ec3df8f_35 := review .alternative 9
theorem rule_75c11ec3df8f_35 (xs : List Item) :
    check_75c11ec3df8f_35 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_75c11ec3df8f_35 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_75c11ec3df8f_35 (List.replicate 9 .no) = .clear := by decide
example : check_75c11ec3df8f_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_75c11ec3df8f_35 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第十七条　瓶装燃气经营者、瓶装燃气服务站点，除遵守法律、法规和国家标准或者行业标准有关气瓶充装的规定外，还应当遵守下列规定：
（一）应当使用符合国家标准的气瓶充装燃气；
（二）应当按照技术规范充装燃气；
（三）存放气瓶的场所与公共建筑和居民住宅建筑的距离应当符合安全要求和有关规定；
（四）先抽出残液后再充装燃气；
（五）按照国家规定对燃气设施定期进行检测、检修、更新，保障设施安全运行；
（六）在充装后的燃气气瓶上标明充装单位和服务电话，并做好出站登记；
（七）建立用户服务信息系统，并与住房和城乡建设部门综合智慧监管服务平台对接；
（八）建立用户档案并定期对用户燃气设施进行隐患排查整改；
（九）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者、瓶装燃气服务站点，除遵守法律、法规和国家标准或者行业标准有关气瓶充装的规定外，还应当遵守下列规定：」
-/
def check_a9765f70e928_17 := review .obligation 9
theorem rule_a9765f70e928_17 (xs : List Item) :
    check_a9765f70e928_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a9765f70e928_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a9765f70e928_17 (List.replicate 9 .yes) = .clear := by decide
example : check_a9765f70e928_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_a9765f70e928_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第十九条　取得燃气经营许可证的瓶装燃气经营者可以设立瓶装燃气服务站点，瓶装燃气服务站点应当符合下列条件：
（一）符合燃气发展规划，有设计规范和安全条件的固定经营场所；
（二）有符合标准的燃气计量、消防、安全保护等设施；
（三）有相应的安全管理、经营管理制度和燃气事故处置应急预案；
（四）有经培训合格的专业技术人员和专业服务人员。
瓶装燃气经营者应当对其瓶装服务站点的工作人员、送气服务人员和车辆加强培训管理，并承担相应的责任。
未取得燃气经营许可证的，不得设立瓶装燃气服务站点，不得从事瓶装燃气送气服务等活动。
分项义务 · 「取得燃气经营许可证的瓶装燃气经营者可以设立瓶装燃气服务站点，瓶装燃气服务站点应当符合下列条件：」
-/
def check_a9765f70e928_19 := review .obligation 4
theorem rule_a9765f70e928_19 (xs : List Item) :
    check_a9765f70e928_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a9765f70e928_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a9765f70e928_19 (List.replicate 4 .yes) = .clear := by decide
example : check_a9765f70e928_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_a9765f70e928_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十四条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会定期、临时会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）督促管理规约的实施；
（五）督促业主交纳物业服务费及其他相关费用；
（六）组织和监督住宅专项维修资金的交存、补交、续交和使用；
（七）业主大会决定的其他职责。
业主委员会会议应当有过半数委员出席，作出决定应当经全体委员过半数通过。业主委员会委员不得委托他人出席业主委员会会议。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_e39cb1f0f207_24 := review .obligation 7
theorem rule_e39cb1f0f207_24 (xs : List Item) :
    check_e39cb1f0f207_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e39cb1f0f207_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e39cb1f0f207_24 (List.replicate 7 .yes) = .clear := by decide
example : check_e39cb1f0f207_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_e39cb1f0f207_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十六条　业主委员会委员有下列情形之一的，经占总人数百分之二十以上的业主或者三分之一以上业主委员会委员提议，业主大会或者业主委员会根据业主大会的授权有权终止其委员资格：
（一）拒不履行业主义务的；
（二）无故缺席业主委员会会议连续三次以上的；
（三）法律、法规、业主大会议事规则规定的其他情形。
业主委员会委员因物业转让、灭失等原因不再是业主的，或者有丧失民事行为能力等情形的，其委员资格自行终止。
列举情形之一 · 「业主委员会委员有下列情形之一的，经占总人数百分之二十以上的业主或者三分之一以上业主委员会委员提议，业主大会或者业主委员会根据业主大会的授权有权终止其委员资格：」
-/
def check_e39cb1f0f207_26 := review .alternative 3
theorem rule_e39cb1f0f207_26 (xs : List Item) :
    check_e39cb1f0f207_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e39cb1f0f207_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e39cb1f0f207_26 (List.replicate 3 .no) = .clear := by decide
example : check_e39cb1f0f207_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_e39cb1f0f207_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第六十三条　物业管理区域内禁止下列行为：
（一）改变人民防空工程主体结构，拆除人民防空工程设施设备或者采用其他方法危害人民防空工程安全和使用效能；
（二）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途的；
（三）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的；
（四）擅自利用物业共用部位、共用设施设备进行经营的；
（五）损坏房屋承重结构，破坏房屋外貌，擅自改变房屋用途；
（六）对房屋的内外承重墙、梁、柱、楼板、阳台、天台、屋面等进行违章凿、拆、搭占等；
（七）存放不符合安全标准的易燃、易爆、剧毒、放射性危险物品和超过荷载的物品；
（八）利用房屋从事危害公共利益和侵害他人正当权益的活动；
（九）从建筑物中抛掷物品；
（十）违反规定饲养烈性犬等危险动物；
（十一）违反规定使用高音喇叭；
（十二）排放有毒、有害等污染环境的物质；
（十三）占用、堵塞、封闭疏散通道、安全出口、消防通道、消防登高面，损坏消防设施及器材；
（十四）法律、法规和管理规约、临时管理规约禁止的其他行为。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_e39cb1f0f207_63 := review .prohibition 14
theorem rule_e39cb1f0f207_63 (xs : List Item) :
    check_e39cb1f0f207_63 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_e39cb1f0f207_63 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_e39cb1f0f207_63 (List.replicate 14 .no) = .clear := by decide
example : check_e39cb1f0f207_63 (List.replicate 14 .unknown) = .pending := by decide
example : check_e39cb1f0f207_63 (List.replicate 13 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
