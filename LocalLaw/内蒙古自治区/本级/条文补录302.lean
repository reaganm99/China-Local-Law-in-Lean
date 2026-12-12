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

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第三十六条　互联网租赁电动自行车运营单位应当遵守下列规定：
（一）投放的电动自行车符合强制性国家标准并加强日常检测、维护；
（二）随车配备安全头盔并定期进行清洁、消毒；
（三）运用电子地图、电子围栏等现代技术手段进行运营维护和停放秩序管理；
（四）加强日常调度，平衡区域供给，及时清理挤占盲道、人行道、车行道、绿化带的电动自行车；
（五）建立健全车辆使用管理制度，配合有关部门依法管理；
（六）将车辆投放等信息按照规定报送有关主管部门；
（七）根据需要购买驾驶人人身意外伤害险、第三者责任险等保险；
（八）规范电动自行车集中充换电设施使用管理。
承租人应当文明驾驶、规范停放互联网租赁电动自行车。
分项义务 · 「互联网租赁电动自行车运营单位应当遵守下列规定：」
-/
def check_9139632c2e46_36 := review .obligation 8
theorem rule_9139632c2e46_36 (xs : List Item) :
    check_9139632c2e46_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9139632c2e46_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9139632c2e46_36 (List.replicate 8 .yes) = .clear := by decide
example : check_9139632c2e46_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_9139632c2e46_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第三十七条　使用电动自行车从事快递、外卖等经营活动的单位应当遵守下列规定：
（一）将电动自行车安全管理纳入内部安全生产制度，明确安全责任人；
（二）建立健全电动自行车管理台账，并在与驾驶人签订的配送协议中明示驾驶人的交通安全义务以及违约责任，组织开展交通安全、消防安全等法律、法规知识培训、考核；
（三）做好车辆停放秩序管理，定期开展电动自行车维护、保养和安全检查；
（四）不得安排患有妨碍安全驾驶疾病等存在明显安全隐患的人员驾驶电动自行车；
（五）依法参加工伤保险，根据需要购买驾驶人人身意外伤害险、第三者责任险等保险。
分项义务 · 「使用电动自行车从事快递、外卖等经营活动的单位应当遵守下列规定：」
-/
def check_9139632c2e46_37 := review .obligation 5
theorem rule_9139632c2e46_37 (xs : List Item) :
    check_9139632c2e46_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9139632c2e46_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9139632c2e46_37 (List.replicate 5 .yes) = .clear := by decide
example : check_9139632c2e46_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_9139632c2e46_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第十条　设立畜禽定点屠宰厂（场）应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间、检验室以及畜禽屠宰设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定要求的检验设备、消毒设施以及符合环境保护要求的污染防治设施；
（六）有病害畜禽及畜禽产品无害化处理设施或者无害化处理委托协议；
（七）依法取得动物防疫条件合格证；
（八）法律、法规规定的其他条件。
取得健康证明的屠宰技术人员应当依法定期体检。
分项义务 · 「设立畜禽定点屠宰厂（场）应当具备下列条件：」
-/
def check_d307f81e550e_10 := review .obligation 8
theorem rule_d307f81e550e_10 (xs : List Item) :
    check_d307f81e550e_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d307f81e550e_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d307f81e550e_10 (List.replicate 8 .yes) = .clear := by decide
example : check_d307f81e550e_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_d307f81e550e_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第十一条　小型畜禽屠宰场点应当具备下列条件：
（一）有符合环境保护、卫生健康和动物防疫要求的屠宰场所，具备待宰间、屠宰间和屠宰设备工具；
（二）有依法取得健康证明的屠宰技术人员；
（三）有经考核合格的兽医卫生检验人员；
（四）有病害畜禽及畜禽产品无害化处理设施或者无害化处理委托协议；
（五）法律、法规规定的其他条件。
取得健康证明的屠宰技术人员应当依法定期体检。
小型畜禽屠宰场点的管理由自治区人民政府农牧主管部门具体负责。
分项义务 · 「小型畜禽屠宰场点应当具备下列条件：」
-/
def check_d307f81e550e_11 := review .obligation 5
theorem rule_d307f81e550e_11 (xs : List Item) :
    check_d307f81e550e_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d307f81e550e_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d307f81e550e_11 (List.replicate 5 .yes) = .clear := by decide
example : check_d307f81e550e_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_d307f81e550e_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文
第四条　矛盾纠纷多元化解工作应当遵循下列原则：
（一）尊重当事人意愿；
（二）遵守法律法规、遵循国家政策、尊重公序良俗；
（三）公平公正、诚实守信、便民高效；
（四）和解、调解优先，并将和解、调解贯穿始终；
（五）预防与化解相结合，注重实质性解决争议。
分项义务 · 「矛盾纠纷多元化解工作应当遵循下列原则：」
-/
def check_e2f459ca545e_4 := review .obligation 5
theorem rule_e2f459ca545e_4 (xs : List Item) :
    check_e2f459ca545e_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e2f459ca545e_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e2f459ca545e_4 (List.replicate 5 .yes) = .clear := by decide
example : check_e2f459ca545e_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2f459ca545e_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文
第十条　矿业权应当通过招标、拍卖、挂牌等竞争性方式出让；对紧缺程度高、资源储量规模中型以上的战略性矿产资源，或者对勘查开采技术、生态环境保护有特殊要求的勘查区块，优先通过招标方式出让探矿权。
有下列情形之一的，可以通过协议方式出让矿业权：
（一）依照法律、行政法规或者国务院规定，相关矿产资源需由特定主体勘查、开采；
（二）为保障矿山安全生产或者矿业权合理设置等，需要在登记的开采区域深部、上部继续开采矿产资源或者在其周边进一步开采零星分散矿产资源；
（三）同一矿业权人在其登记的相邻勘查、开采区域之间无法单独设置矿业权的夹缝区域勘查、开采矿产资源；
（四）法律、行政法规或者国务院规定的其他情形。
矿业权出让应当按照国家规定纳入统一的公共资源交易平台体系。
矿业权出让需要评估的，按照国家有关规定执行。
列举情形之一 · 「有下列情形之一的，可以通过协议方式出让矿业权：」
-/
def check_4b2c6d067d90_10 := review .alternative 4
theorem rule_4b2c6d067d90_10 (xs : List Item) :
    check_4b2c6d067d90_10 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4b2c6d067d90_10 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4b2c6d067d90_10 (List.replicate 4 .no) = .clear := by decide
example : check_4b2c6d067d90_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_4b2c6d067d90_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文
第四十五条　信用服务机构及其从业人员开展相关业务，应当符合法律、法规规定以及国家和自治区有关信用服务行业规范，不得从事下列行为：
（一）通过虚假宣传、承诺评价等级等方式承揽业务；
（二）对信用主体进行恶意评级；
（三）出具虚假信用评价报告；
（四）法律、法规禁止的其他行为。
分项禁止 · 「信用服务机构及其从业人员开展相关业务，应当符合法律、法规规定以及国家和自治区有关信用服务行业规范，不得从事下列行为：」
-/
def check_e5e4a3629762_45 := review .prohibition 4
theorem rule_e5e4a3629762_45 (xs : List Item) :
    check_e5e4a3629762_45 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e5e4a3629762_45 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e5e4a3629762_45 (List.replicate 4 .no) = .clear := by decide
example : check_e5e4a3629762_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_e5e4a3629762_45 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文
第三十五条　在精神障碍患者康复过程中，其监护人应当履行下列职责：
（一）参加相关培训，提高护理患者和自我保护以及意外事件预防、应对、处置能力；
（二）妥善看护患者，照料其日常生活，防止其伤害自身或者危害他人；
（三）按照医嘱督促患者按时服药、接受治疗，配合随访等服务管理活动；
（四）帮助患者进行居家康复训练，协助社区康复机构开展康复训练；
（五）患者出现伤害自身、危害他人安全的行为或者危险时，及时报告所在地公安机关、嘎查村民委员会或者居民委员会，并协助做好应急处置；
（六）法律、法规规定的其他职责。
分项义务 · 「在精神障碍患者康复过程中，其监护人应当履行下列职责：」
-/
def check_b498fa8ea938_35 := review .obligation 6
theorem rule_b498fa8ea938_35 (xs : List Item) :
    check_b498fa8ea938_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b498fa8ea938_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b498fa8ea938_35 (List.replicate 6 .yes) = .clear := by decide
example : check_b498fa8ea938_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_b498fa8ea938_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文
第十二条　旗县级以上红十字会履行下列职责：
（一）宣传和执行《中华人民共和国红十字会法》等有关法律、法规，传播人道主义精神；
（二）开展应急救援、救灾、救助的相关工作，建立健全红十字应急救援体系和红十字会备灾救灾信息系统；
（三）开展应急救护培训，普及应急救护、防灾避险和卫生健康知识，组织志愿者参与现场救护；
（四）参与开展造血干细胞捐献的相关工作，参与、推动遗体和人体器官捐献、无偿献血的相关工作；
（五）发展红十字会基层组织、会员和志愿者；
（六）组织开展红十字志愿服务活动；
（七）开展红十字青少年工作；
（八）开展募捐活动；
（九）开展对外交流与合作；
（十）协助人民政府开展与其职责相关的其他人道主义服务活动。
分项义务 · 「旗县级以上红十字会履行下列职责：」
-/
def check_6d56e5c5938b_12 := review .obligation 10
theorem rule_6d56e5c5938b_12 (xs : List Item) :
    check_6d56e5c5938b_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6d56e5c5938b_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6d56e5c5938b_12 (List.replicate 10 .yes) = .clear := by decide
example : check_6d56e5c5938b_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_6d56e5c5938b_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第十六条　旗县级以上人民政府相关部门在草畜平衡和禁牧休牧监督管理工作中，应当履行下列职责：
（一）草原行政主管部门负责本行政区域内的草畜平衡和禁牧休牧监督检查、业务指导以及核定适宜载畜量等工作，确定草原生态保护补助奖励标准、办法，建立草原生态保护补助奖励资金发放台账；
（二）农牧部门负责推进草原畜牧业转型升级和产业融合发展，加强饲草供给和牲畜棚圈等基础设施建设；
（三）财政部门根据草原行政主管部门分配意见，负责及时下达草原生态保护补助奖励资金，并依据草原生态保护补助奖励资金发放台账按期兑付资金。
分项义务 · 「旗县级以上人民政府相关部门在草畜平衡和禁牧休牧监督管理工作中，应当履行下列职责：」
-/
def check_f8399a4da9b8_16 := review .obligation 3
theorem rule_f8399a4da9b8_16 (xs : List Item) :
    check_f8399a4da9b8_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f8399a4da9b8_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f8399a4da9b8_16 (List.replicate 3 .yes) = .clear := by decide
example : check_f8399a4da9b8_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_f8399a4da9b8_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第三十二条　苏木乡镇人民政府、街道办事处应当配备专职或者兼职草原管护员，划定管护责任区，实行网格化管理。
草原管护员应当履行下列职责：
（一）巡查管护区草原，掌握草原使用者、草原承包经营者的牲畜数量，督促落实草畜平衡和禁牧休牧制度；
（二）制止、举报违反草畜平衡和禁牧休牧制度及其他破坏草原植被的违法行为；
（三）报告、处理草原火情和鼠害、虫害等自然、生物灾害情况；
（四）配合有关部门开展草原生产力监测等其他草原保护、管理具体工作。
分项义务 · 「草原管护员应当履行下列职责：」
-/
def check_f8399a4da9b8_32 := review .obligation 4
theorem rule_f8399a4da9b8_32 (xs : List Item) :
    check_f8399a4da9b8_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f8399a4da9b8_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f8399a4da9b8_32 (List.replicate 4 .yes) = .clear := by decide
example : check_f8399a4da9b8_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_f8399a4da9b8_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第三十一条　具有下列情形之一的，行政执法行为应当予以补正或者更正：
（一）未说明理由且事后补充说明理由，当事人、利害关系人没有异议的；
（二）文字表述错误或者计算错误的；
（三）未载明决定作出日期的；
（四）程序上存在其他瑕疵，未侵犯公民、法人或者其他组织合法权益的。
补正或者更正应当以书面决定的方式作出。
列举情形之一 · 「具有下列情形之一的，行政执法行为应当予以补正或者更正：」
-/
def check_b978bc9677f3_31 := review .alternative 4
theorem rule_b978bc9677f3_31 (xs : List Item) :
    check_b978bc9677f3_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b978bc9677f3_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b978bc9677f3_31 (List.replicate 4 .no) = .clear := by decide
example : check_b978bc9677f3_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_b978bc9677f3_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第三十二条　具有下列情形之一的，行政执法行为应当撤销：
（一）主要事实不清、证据不足的；
（二）适用法律、法规、规章错误的；
（三）违反法定程序的，但是可以补正或者更正的除外；
（四）超越法定职权的；
（五）滥用职权的；
（六）具体行政行为明显不当的；
（七）法律、法规、规章规定的其他应当撤销的情形。
列举情形之一 · 「具有下列情形之一的，行政执法行为应当撤销：」
-/
def check_b978bc9677f3_32 := review .alternative 7
theorem rule_b978bc9677f3_32 (xs : List Item) :
    check_b978bc9677f3_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_b978bc9677f3_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_b978bc9677f3_32 (List.replicate 7 .no) = .clear := by decide
example : check_b978bc9677f3_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_b978bc9677f3_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文
第十八条　法定和授权的计量检定机构进行计量检定、校准和测试应当遵守下列规定：
（一）使用的计量标准具有旗县级以上人民政府市场监督管理部门颁发的计量标准考核证书；
（二）在旗县级以上人民政府市场监督管理部门规定的区域和项目范围内进行；
（三）执行现行的计量检定规程、校准规范和测试方法；
（四）从事计量检定、校准和测试的人员应当持有相应的有效证明。
分项义务 · 「法定和授权的计量检定机构进行计量检定、校准和测试应当遵守下列规定：」
-/
def check_67c8054eef66_18 := review .obligation 4
theorem rule_67c8054eef66_18 (xs : List Item) :
    check_67c8054eef66_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_67c8054eef66_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_67c8054eef66_18 (List.replicate 4 .yes) = .clear := by decide
example : check_67c8054eef66_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_67c8054eef66_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文
第八条　旗县级以上人民政府人民防空主管部门应当履行下列职责：
（一）会同发展和改革部门、行业主管部门依据国民经济和社会发展规划、国土空间规划，编制重要经济目标防护建设总体规划；
（二）会同行业主管部门指导、检查重要经济目标单位编制防护建设规划，制定防护方案，落实防护建设，组织应急支援，开展防护宣传、教育和防护专业队伍组建、训练演练等工作；
（三）会同行业主管部门对新建重要经济目标和已建成的重要经济目标改建、扩建、维修的防护设施建设情况组织验收；
（四）会同统计部门组织开展重要经济目标统计调查；
（五）战时组织支援重要经济目标单位消除空袭后果行动；
（六）承办本级人民政府和同级军事机关交办的重要经济目标防护管理工作其他有关事项。
分项义务 · 「旗县级以上人民政府人民防空主管部门应当履行下列职责：」
-/
def check_460ee8a1af61_8 := review .obligation 6
theorem rule_460ee8a1af61_8 (xs : List Item) :
    check_460ee8a1af61_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_460ee8a1af61_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_460ee8a1af61_8 (List.replicate 6 .yes) = .clear := by decide
example : check_460ee8a1af61_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_460ee8a1af61_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文
第九条　旗县级以上人民政府发展和改革等相关立项审批部门应当履行下列职责：
（一）参与编制重要经济目标防护建设总体规划；
（二）按照权限审批、核准、备案重要经济目标防护建设投资项目；
（三）承办本级人民政府和同级军事机关交办的重要经济目标防护管理工作其他有关事项。
分项义务 · 「旗县级以上人民政府发展和改革等相关立项审批部门应当履行下列职责：」
-/
def check_460ee8a1af61_9 := review .obligation 3
theorem rule_460ee8a1af61_9 (xs : List Item) :
    check_460ee8a1af61_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_460ee8a1af61_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_460ee8a1af61_9 (List.replicate 3 .yes) = .clear := by decide
example : check_460ee8a1af61_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_460ee8a1af61_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文
第十条　旗县级以上人民政府重要经济目标行业主管部门应当履行下列职责：
（一）编制专项规划和审批重大项目时,统筹安排重要经济目标防护建设；
（二）指导、检查重要经济目标单位编制防护建设规划，制定防护方案，落实防护建设，开展防护宣传、教育和防护专业队伍组建、训练演练等工作；
（三）承办本级人民政府和同级军事机关交办的重要经济目标防护管理工作其他有关事项。
分项义务 · 「旗县级以上人民政府重要经济目标行业主管部门应当履行下列职责：」
-/
def check_460ee8a1af61_10 := review .obligation 3
theorem rule_460ee8a1af61_10 (xs : List Item) :
    check_460ee8a1af61_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_460ee8a1af61_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_460ee8a1af61_10 (List.replicate 3 .yes) = .clear := by decide
example : check_460ee8a1af61_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_460ee8a1af61_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文
第十一条　重要经济目标单位应当履行下列义务：
（一）编制本单位建设规划时应当落实重要经济目标防护建设规划，明确具体防护工作任务；
（二）编制重要经济目标防护方案并组织实施；
（三）成立防护指挥机构，落实防护专管人员，负责战时防空、平时防护和应急支援的组织实施，加强指挥场所建设，配置指挥保障设施设备，战时结合实际开设地下指挥场所；
（四）组织开展防护知识宣传、教育和培训，组建重要经济目标防护专业队伍并进行训练演练；
（五）采取综合防护措施，加强信息网络防护建设；
（六）制定防护物资储备目录，落实重要经济目标防护措施，储备专用的防护物资、装备、器材；
（七）战时组织本单位重要经济目标防护行动和消除空袭后果行动；
（八）承办人民防空主管部门交办的重要经济目标防护管理工作其他有关事项。
分项义务 · 「重要经济目标单位应当履行下列义务：」
-/
def check_460ee8a1af61_11 := review .obligation 8
theorem rule_460ee8a1af61_11 (xs : List Item) :
    check_460ee8a1af61_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_460ee8a1af61_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_460ee8a1af61_11 (List.replicate 8 .yes) = .clear := by decide
example : check_460ee8a1af61_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_460ee8a1af61_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第二十一条　保护单位应当履行下列义务：
（一）制定并实施非物质文化遗产代表性项目保护与传承计划，为代表性传承人开展传承活动提供必要条件；
（二）收集、整理非物质文化遗产代表性项目的资料、实物，对有关资料、实物和场所等予以保护；
（三）配合旗县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）传授非物质文化遗产代表性项目有关知识和技艺，开展公益性宣传、展示、讲学和学术研究等活动；
（五）定期向旗县级以上人民政府文化主管部门报告非物质文化遗产代表性项目保护及专项资金使用情况，并接受监督。
分项义务 · 「保护单位应当履行下列义务：」
-/
def check_6aff1fe5dfaf_21 := review .obligation 5
theorem rule_6aff1fe5dfaf_21 (xs : List Item) :
    check_6aff1fe5dfaf_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6aff1fe5dfaf_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6aff1fe5dfaf_21 (List.replicate 5 .yes) = .clear := by decide
example : check_6aff1fe5dfaf_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_6aff1fe5dfaf_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第二十七条　代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）配合旗县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查；
（三）妥善保存相关实物和资料；
（四）积极参与展览、展示、表演、研讨和交流等公益性宣传活动。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_6aff1fe5dfaf_27 := review .obligation 4
theorem rule_6aff1fe5dfaf_27 (xs : List Item) :
    check_6aff1fe5dfaf_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6aff1fe5dfaf_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6aff1fe5dfaf_27 (List.replicate 4 .yes) = .clear := by decide
example : check_6aff1fe5dfaf_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_6aff1fe5dfaf_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文
第二十四条　不可移动革命文物保护管理责任人应当履行下列职责：
（一）开展日常巡查、监测，排查安全隐患；
（二）根据需要组织开展革命文物修缮、环境整治、陈列展示等工作；
（三）做好革命文物本体及其保护标志的日常维护；
（四）定期更新记录档案，实施动态管理；
（五）发现重大安全隐患或者险情，立即向所在地旗县级人民政府文物行政部门报告并采取相应抢救性保护措施；
（六）配合有关部门和单位开展宣传教育、监督检查、修缮修复等工作；
（七）法律、法规规定的其他职责。
旗县级以上人民政府文物行政部门应当对革命文物保护管理责任人履行职责提供技术支持和专业指导。
分项义务 · 「不可移动革命文物保护管理责任人应当履行下列职责：」
-/
def check_2076cf565ee9_24 := review .obligation 7
theorem rule_2076cf565ee9_24 (xs : List Item) :
    check_2076cf565ee9_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2076cf565ee9_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2076cf565ee9_24 (List.replicate 7 .yes) = .clear := by decide
example : check_2076cf565ee9_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_2076cf565ee9_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第十三条　供电企业为制止窃电行为，根据国家法律、法规的规定中断供电的，应当符合下列条件：
(一)予以事先通知；
(二)采取了防范设备重大损失、人身伤害的措施；
（三)不影响社会公共利益或者危害社会公共安全；
(四)不影响其他电力用户正常用电。
电力用户对供电企业以窃电为由中断供电有异议的，可以向电力行政管理部门投诉。受理投诉的电力行政管理部门应当在四十八小时内作出是否恢复供电的决定。
分项义务 · 「供电企业为制止窃电行为，根据国家法律、法规的规定中断供电的，应当符合下列条件：」
-/
def check_e2c2f9f0e4c1_13 := review .obligation 4
theorem rule_e2c2f9f0e4c1_13 (xs : List Item) :
    check_e2c2f9f0e4c1_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2c2f9f0e4c1_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2c2f9f0e4c1_13 (List.replicate 4 .yes) = .clear := by decide
example : check_e2c2f9f0e4c1_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2c2f9f0e4c1_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第十六条　电力行政管理部门对有下列情形之一的，应当受理，并指派电力监督检查人员调查处理：
(一)电力用户投诉的；
(二)知情人举报的；
(三)供电企业提请调查处理的；
(四)上级电力行政管理部门交办的；
(五)其他部门移送的。
电力行政管理部门应当为窃电行为的举报者保密。
列举情形之一 · 「电力行政管理部门对有下列情形之一的，应当受理，并指派电力监督检查人员调查处理：」
-/
def check_e2c2f9f0e4c1_16 := review .alternative 5
theorem rule_e2c2f9f0e4c1_16 (xs : List Item) :
    check_e2c2f9f0e4c1_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e2c2f9f0e4c1_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e2c2f9f0e4c1_16 (List.replicate 5 .no) = .clear := by decide
example : check_e2c2f9f0e4c1_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2c2f9f0e4c1_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第二十四条　食品小作坊从事食品生产加工活动应当遵守下列规定：
（一）生产加工食品所使用的原辅料、用水、食品添加剂、食品相关产品符合食品安全标准；
（二）建立进货查验记录制度，采购食品原料、食品添加剂和食品相关产品时，应当查验供货者的相关许可证、可溯源凭证和产品合格证明等文件，如实记录产品名称、规格、数量、生产批号或者生产日期、保质期、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭据票据；相关票据凭证和查验记录保留期限不得少于产品保质期满后六个月；没有明确保质期的，保留期限不得少于两年；
（三）建立食品生产加工记录制度，如实记录生产加工中原辅料投放品种名称、数量、生产日期，食品添加剂的名称、使用量、使用人等内容，记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于两年；
（四）从业人员应当保持个人卫生，生产加工食品时，应当将手洗净，穿戴清洁的工作衣帽，佩戴口罩或者面罩；
（五）按照保证食品安全的要求贮存食品，定期检查库存食品，及时清理变质或者超过保质期的食品；
（六）食品添加剂应当专柜存放、专人保管；
（七）生、熟食品加工用具、容器分开使用；
（八）贮存、运输和装卸食品的容器、工具和设备应当安全、无害、保持清洁，防止食品污染，并符合保证食品安全所需的温度等特殊要求，不得将食品与有毒、有害物品一同贮存、运输；
（九）直接接触食品的包装材料和容器应当清洁、无毒、无害；
（十）使用的洗涤剂、消毒剂应当对人体安全、无害，符合国家标准；
（十一）按照相关规定处理垃圾、污水；
（十二）不得接受委托生产加工，不得以分装形式生产加工，不得生产加工食品添加剂；
（十三）法律、法规的其他规定。
分项义务 · 「食品小作坊从事食品生产加工活动应当遵守下列规定：」
-/
def check_0c1b0e5c5225_24 := review .obligation 13
theorem rule_0c1b0e5c5225_24 (xs : List Item) :
    check_0c1b0e5c5225_24 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0c1b0e5c5225_24 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0c1b0e5c5225_24 (List.replicate 13 .yes) = .clear := by decide
example : check_0c1b0e5c5225_24 (List.replicate 13 .unknown) = .pending := by decide
example : check_0c1b0e5c5225_24 (List.replicate 12 .no) = .wrongCount := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第二十七条　小餐饮店从事餐饮服务应当遵守下列规定：
（一）采购使用的食品原辅料、食品添加剂、用水、食品相关产品应当符合食品安全标准和其他国家标准；
（二）采购食品、食品原料、食品添加剂和食品相关产品时，应当查验并保存供货者的相关许可证、可溯源凭证和产品合格证明等文件；
（三）按照保证食品安全的要求贮存食品，定期检查库存食品，及时清理变质或者超过保质期的食品；
（四）加工区域与生活区域分离，生、熟食品加工用具、容器分开使用并有明显标识；
（五）使用食品添加剂的，应当如实记录食品添加剂的名称、数量、使用时间、使用人员；
（六）从业人员应当保持个人卫生，加工制作食品时，应当将手洗净，穿戴清洁的工作衣帽，佩戴口罩或者面罩；
（七）贮存、运输和装卸食品的容器、工具和设备应当安全、无害、保持清洁，防止食品污染，并符合保证食品安全所需的温度等特殊要求，不得将食品与有毒、有害物品一同贮存、运输；
（八）使用的餐具饮具应当清洁消毒并符合食品安全要求；无专用餐饮具清洗消毒设施的，应当使用符合食品安全要求的集中消毒餐饮具或者一次性餐饮具；
（九）使用的洗涤剂、消毒剂应当对人体安全、无害，符合国家标准；
（十）按照相关规定处理垃圾、污水；
（十一）法律、法规的其他规定。
分项义务 · 「小餐饮店从事餐饮服务应当遵守下列规定：」
-/
def check_0c1b0e5c5225_27 := review .obligation 11
theorem rule_0c1b0e5c5225_27 (xs : List Item) :
    check_0c1b0e5c5225_27 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0c1b0e5c5225_27 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0c1b0e5c5225_27 (List.replicate 11 .yes) = .clear := by decide
example : check_0c1b0e5c5225_27 (List.replicate 11 .unknown) = .pending := by decide
example : check_0c1b0e5c5225_27 (List.replicate 10 .no) = .wrongCount := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第三十一条　食品摊贩从事经营活动应当符合下列要求：
（一）查验供货者的许可证或者备案证明材料和食品出厂检验合格证或者其他合格证明，如实记录并保存相关凭证，保证食品来源可追溯；
（二）保持场所环境整洁、卫生，遵守城市市容和环境卫生管理的相关规定；
（三）配有防雨、防尘、防虫、防蝇、防鼠、防污染等设施以及密闭的废弃物容器；
（四）直接入口食品与其他食品分开存放，避免食品接触有毒物、不洁物；
（五）具有与经营的食品品种、数量相适应的容器、工具、设备和包装材料，并保持无毒、无害、清洁卫生；
（六）保持餐具、饮具干净卫生；
（七）经营过程中防止原料与成品交叉污染；
（八）法律、法规的其他规定。
分项义务 · 「食品摊贩从事经营活动应当符合下列要求：」
-/
def check_0c1b0e5c5225_31 := review .obligation 8
theorem rule_0c1b0e5c5225_31 (xs : List Item) :
    check_0c1b0e5c5225_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0c1b0e5c5225_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0c1b0e5c5225_31 (List.replicate 8 .yes) = .clear := by decide
example : check_0c1b0e5c5225_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_0c1b0e5c5225_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第三十四条　集中交易市场的开办者、柜台出租者、展销会的举办者应当履行下列义务：
（一）核验入场的食品小作坊、小餐饮店、小食杂店和食品摊贩登记证或者备案信息、生产经营主要食品品种及从业人员健康证明等信息，并留存复印件，建立相关档案，明确其食品安全责任；
（二）定期对入场的食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营条件、食品安全状况进行检查，并对检查情况进行记录，发现有违反本条例规定行为的，应当及时制止并立即报告所在地旗县级人民政府食品安全监督管理部门。
分项义务 · 「集中交易市场的开办者、柜台出租者、展销会的举办者应当履行下列义务：」
-/
def check_0c1b0e5c5225_34 := review .obligation 2
theorem rule_0c1b0e5c5225_34 (xs : List Item) :
    check_0c1b0e5c5225_34 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_0c1b0e5c5225_34 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_0c1b0e5c5225_34 (List.replicate 2 .yes) = .clear := by decide
example : check_0c1b0e5c5225_34 (List.replicate 2 .unknown) = .pending := by decide
example : check_0c1b0e5c5225_34 (List.replicate 1 .no) = .wrongCount := by decide

end LocalLaw.Supplement
