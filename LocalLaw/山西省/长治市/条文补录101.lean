import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第十一条　中小学校、幼儿园布局专项规划在报送审批前，应当采取论证会或者听证会、向社会公示等方式征求专家和公众的意见，并将编制的依据、主要内容予以公告，公告时间不得少于三十日。
中小学校、幼儿园布局专项规划应当报经本级人民政府批准，向社会公布后实施。
数量下限 · 「不得少于三十日」
-/
def check_0262f14c67f1_11 := floorMet 30
theorem rule_0262f14c67f1_11 (actual : Nat) : check_0262f14c67f1_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0262f14c67f1_11 29, check_0262f14c67f1_11 30, check_0262f14c67f1_11 31) = (false, true, true) := by decide

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第十五条　城市居住区规划预留中小学校、幼儿园建设用地，应当按照国家、省有关规定的标准执行，并符合下列标准：
（一）每三千至五千人口，预留一所三至六个班规模的幼儿园建设用地，服务半径在三百至五百米以内；
（二）每五千至一万二千人口，预留一所六至十二个班规模的幼儿园建设用地，服务半径在三百至五百米以内；
（三）每一万五千至两万人口左右设置一所全日制小学，学校规模以每年级不超过六个班为宜；
（四）每两万至三万人口左右设置一所全日制初中，学校规模以每年级不超过十个班为宜；
（五）每十万人设置一所普通高中学校，学校规模以每年级八至十六个班为宜，最小不得低于每年级四个班，最大不得超过每年级十八个班；
（六）县（区）应当设置至少一所公办中等职业学校；
（七）二十万人口以上的县（区）应当设置一所达到标准的特殊教育学校。
前款第三项、第四项的学校服务半径按照《中小学校设计规范》规定，参照学校规模、住宿条件及交通环境确定，原则上分别不超过五百米、一千米。
数量上限 · 「不超过五百米」
-/
def check_0262f14c67f1_15 := ceilingMet 500
theorem rule_0262f14c67f1_15 (actual : Nat) : check_0262f14c67f1_15 actual = true ↔ actual - 500 = 0 :=
  ceiling_excess 500 actual
example : (check_0262f14c67f1_15 499, check_0262f14c67f1_15 500, check_0262f14c67f1_15 501) = (true, true, false) := by decide

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第二十五条　在中小学校、幼儿园周边一定范围内进行规划建设活动，应当遵守下列规定：
（一）周边一千米范围内，不得新建殡仪馆、污水处理厂、垃圾填埋场、焦化、化工等建设项目；
（二）周边五百米范围内，不得新建看守所、强制戒毒所、监狱等羁押场所；
（三）周边三百米范围内，不得新建车站、集贸市场等嘈杂场所；
（四）互联网上网服务营业场所、营业性电子游戏室、桌球室、歌舞厅等经营性场所实际营业区域出入口距中小学校、幼儿园出入口交通行走距离不少于二百米；
（五）新建高压电线、油气长输管道或者市政道路等不得穿越或者跨越中小学校、幼儿园；
（六）易燃易爆、剧毒、放射性、腐蚀性等危险物品生产、经营、储存、使用场所或者设施与中小学校、幼儿园的间隔距离应当符合国家和省有关规定；
（七）学校主要教学用房设置窗户的外墙与铁路路轨的距离应当大于三百米，与高速路、地上轨道交通线或城市主干道的距离应当大于八十米；
（八）不得进行其他可能影响中小学校、幼儿园教学秩序和安全的规划建设活动。
数量下限 · 「不少于二百米」
-/
def check_0262f14c67f1_25 := floorMet 200
theorem rule_0262f14c67f1_25 (actual : Nat) : check_0262f14c67f1_25 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_0262f14c67f1_25 199, check_0262f14c67f1_25 200, check_0262f14c67f1_25 201) = (false, true, true) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第三十八条　违反本条例第十一条规定，对犬只未进行免疫接种或者犬只免疫有效期届满，未在规定时限内再次免疫的，由动物卫生监督机构给予警告，责令限期改正；逾期未改正的，由动物卫生监督机构强制免疫接种，所需费用由养犬人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_9dc1ad2a1490_38 := ceilingMet 100000
theorem rule_9dc1ad2a1490_38 (actual : Nat) : check_9dc1ad2a1490_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_9dc1ad2a1490_38 99999, check_9dc1ad2a1490_38 100000, check_9dc1ad2a1490_38 100001) = (true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十三条　违反本条例第二十一条、第二十二条，未按规定处置感染或者疑似感染犬只，未对死亡的犬只进行无害化处理的，由动物卫生监督机构责令予以无害化处理，所需处理费用由养犬人承担，可以处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_9dc1ad2a1490_43 := ceilingMet 300000
theorem rule_9dc1ad2a1490_43 (actual : Nat) : check_9dc1ad2a1490_43 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_9dc1ad2a1490_43 299999, check_9dc1ad2a1490_43 300000, check_9dc1ad2a1490_43 300001) = (true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十四条　违反本条例第二十九条第一款规定，在重点管理区域内从事犬只经营性养殖生产活动的，由市场监督管理部门责令改正；拒不改正的，予以取缔，没收犬只。
违反本条例第二十九条第二款规定，在住宅小区、商住楼内从事犬只销售、诊疗、寄养、美容等经营活动的，由市场监督管理部门责令改正；拒不改正的，没收犬只，可以对经营者按每只犬处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_9dc1ad2a1490_44 := ceilingMet 20000
theorem rule_9dc1ad2a1490_44 (actual : Nat) : check_9dc1ad2a1490_44 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_9dc1ad2a1490_44 19999, check_9dc1ad2a1490_44 20000, check_9dc1ad2a1490_44 20001) = (true, true, false) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第二十二条　老年人养老以居家为基础。市、县（区）人民政府应当建立健全家庭养老支持政策。有关部门应当在户口迁移、医保结算、公共交通等方面给予便利和优待；民政部门应当按照规定对符合条件的失能老年人家庭成员参加照护培训等相关职业技能培训给予职业培训补贴。
老年人的子女以及其他依法负有赡养、扶养义务的人，应当依法履行对老年人经济上供养、生活上照料和精神上慰藉的义务，照顾老年人的特殊需要。
鼓励家庭成员与老年人共同生活或者就近居住。鼓励用人单位在老年人患病住院治疗期间，为其子女或者其他负有赡养、扶养义务的人员进行照料护理提供时间、工作安排等方面的便利和支持。领取《独生子女父母光荣证》的老年人住院治疗的，子女每年享受不超过十五日的照料假。
数量上限 · 「不超过十五日」
-/
def check_2a31c16b0e0b_22 := ceilingMet 15
theorem rule_2a31c16b0e0b_22 (actual : Nat) : check_2a31c16b0e0b_22 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_2a31c16b0e0b_22 14, check_2a31c16b0e0b_22 15, check_2a31c16b0e0b_22 16) = (true, true, false) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第三十条　养老机构提供养老服务应当遵守下列规定：
（一）建立入住评估制度，按照国家和省有关标准对入住老年人进行评估，并根据评估结果确定照料护理等级；
（二）与收住老年人或者其代理人签订养老服务协议，建立老年人健康档案，档案的保管期限自老年人离开养老机构之日起不少于十年；
（三）建立健全内部管理制度，明确服务规范和工作流程；
（四）建立健全信息公开制度，将养老机构的名称、地址、联系方式、服务内容、服务方式、床位数量、管理制度等向社会公开；
（五）配备与运营规模相适应的管理人员和专业技术人员，按照相关强制性标准和服务合同约定，为收住老年人提供与其照料护理等级匹配的集中食宿、生活照料、文体娱乐、康复护理、精神慰藉等养老服务；
（六）建立健全建筑、消防、食品药品、传染病防治、安全值守、设施设备和康复辅具等安全管理制度，定期开展安全检查，及时消除安全隐患；
（七）针对自然灾害、事故灾难、公共卫生事件和社会安全事件制定突发事件应急预案，定期组织开展应急演练；
（八）国家和省、市规定的其他职责。
数量下限 · 「不少于十年」
-/
def check_2a31c16b0e0b_30 := floorMet 10
theorem rule_2a31c16b0e0b_30 (actual : Nat) : check_2a31c16b0e0b_30 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_2a31c16b0e0b_30 9, check_2a31c16b0e0b_30 10, check_2a31c16b0e0b_30 11) = (false, true, true) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第三十二条　养老机构采用预收费方式的，应当在服务场所、门户网站等显著位置公示预收费项目、标准等信息，并在服务协议中明确预收费的项目、标准、管理方式、退费条件以及方式、违约责任等。
养老服务费预收的周期最长不得超过十二个月，对单个老年人收取的押金最多不得超过该老年人月床位费的十二倍。
养老机构采用会员制收费的，应当明确会员权益、退出机制以及纠纷处理方式；但是有下列情形之一的，不得收取会员费：
（一）尚未建成或者已建成但尚不具备收住老年人条件；
（二）公办养老机构、公建民营、政府与社会力量合作建设；
（三）养老机构或者其法定代表人（主要负责人）、实际控制人为失信被执行人，或者因非法集资、诈骗受过行政处罚或者刑事处罚，被纳入养老服务、企业、社会组织严重失信主体名单，尚未移出。
押金、会员费应当采取商业银行第三方存管和风险保证金等方式进行管理。
养老机构应当将预收费的有关情况向负责监管的民政部门备案。
数量上限 · 「最长不得超过十二个月」
-/
def check_2a31c16b0e0b_32 := ceilingMet 12
theorem rule_2a31c16b0e0b_32 (actual : Nat) : check_2a31c16b0e0b_32 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_2a31c16b0e0b_32 11, check_2a31c16b0e0b_32 12, check_2a31c16b0e0b_32 13) = (true, true, false) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第三十四条　养老机构暂停、终止服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知收住老年人或者其代理人，并书面告知原备案民政部门。
需要安置老年人的，养老机构应当与收住老年人或者其代理人协商确定安置事宜并制定书面安置方案，并将有关情况告知民政部门。民政部门应当全程监管养老机构落实安置方案，并为其妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_2a31c16b0e0b_34 := leadDifference 60
theorem rule_2a31c16b0e0b_34 (actual : Nat) : check_2a31c16b0e0b_34 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_2a31c16b0e0b_34 59, check_2a31c16b0e0b_34 60, check_2a31c16b0e0b_34 61) = (-1, 0, 1) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第五十七条　养老机构有下列行为之一，由市、县（区）人民政府民政部门责令改正，给予警告；情节严重的，处三万元以下的罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动的；
（二）未按照有关强制性国家标准提供服务的；
（三）工作人员的资格不符合规定的；
（四）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关活动的；
（五）未依照有关规定预防和处置突发事件的；
（六）歧视、侮辱老年人以及其他侵害老年人人身和财产权益行为的；
（七）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（八）法律、法规规定的其他违法行为。
养老机构及其工作人员违反本条例有关规定，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_2a31c16b0e0b_57 := ceilingMet 3000000
theorem rule_2a31c16b0e0b_57 (actual : Nat) : check_2a31c16b0e0b_57 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2a31c16b0e0b_57 2999999, check_2a31c16b0e0b_57 3000000, check_2a31c16b0e0b_57 3000001) = (true, true, false) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文
第四十四条　常务委员会全体会议对法规草案进行表决时，有修正案的，先表决修正案。修正案应当在表决前宣读。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ff67299ea24b_44 := moreThanHalf
theorem rule_ff67299ea24b_44 (total yes : Nat) :
    check_ff67299ea24b_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff67299ea24b_44 6 3, check_ff67299ea24b_44 6 4, check_ff67299ea24b_44 5 3, check_ff67299ea24b_44 5 6, check_ff67299ea24b_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文
第五十条　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿。
表决稿以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ff67299ea24b_50 := moreThanHalf
theorem rule_ff67299ea24b_50 (total yes : Nat) :
    check_ff67299ea24b_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff67299ea24b_50 6 3, check_ff67299ea24b_50 6 4, check_ff67299ea24b_50 5 3, check_ff67299ea24b_50 5 6, check_ff67299ea24b_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第二十三条　产生含挥发性有机物废气的生产和服务活动，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放。
工业涂装企业应当使用低挥发性有机物含量的涂料，并建立台账，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_7d1c0d672e3e_23 := floorMet 3
theorem rule_7d1c0d672e3e_23 (actual : Nat) : check_7d1c0d672e3e_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_7d1c0d672e3e_23 2, check_7d1c0d672e3e_23 3, check_7d1c0d672e3e_23 4) = (false, true, true) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第二十四条　排污单位和其他生产经营者，应当保持大气污染物防治设施的正常使用。
工业企业大气污染物防治设施因检修暂停使用的，应当提前五个工作日书面报告当地人民政府生态环境主管部门;因突发故障不能正常使用的，应当采取措施确保排放达标，不能达标的，应当停产，并在二十四小时内向当地人民政府生态环境主管部门书面报告。工业企业大气污染物防治设施修复前，不得恢复生产。
提前量 · 「提前五个工作日」
-/
def check_7d1c0d672e3e_24 := leadDifference 5
theorem rule_7d1c0d672e3e_24 (actual : Nat) : check_7d1c0d672e3e_24 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_7d1c0d672e3e_24 4, check_7d1c0d672e3e_24 5, check_7d1c0d672e3e_24 6) = (-1, 0, 1) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第三十八条　违反本条例规定，销售不符合民用散煤质量标准的煤炭，或者在禁煤区内销售煤炭及其制品的，由市、县（区）人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。 
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_7d1c0d672e3e_38 := scaledBand 1 3
theorem rule_7d1c0d672e3e_38 (base paid : Nat) :
    check_7d1c0d672e3e_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7d1c0d672e3e_38 101 100, check_7d1c0d672e3e_38 101 101, check_7d1c0d672e3e_38 101 303, check_7d1c0d672e3e_38 101 304, check_7d1c0d672e3e_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第二十五条　驾驶电动车的，应当年满十六周岁。
年满周岁 · 「年满十六周岁」
-/
def check_f3ddab4cf500_25 := floorMet 16
theorem rule_f3ddab4cf500_25 (actual : Nat) : check_f3ddab4cf500_25 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_f3ddab4cf500_25 15, check_f3ddab4cf500_25 16, check_f3ddab4cf500_25 17) = (false, true, true) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第二十九条　电动车载人载物应当遵守下列规定：
（一）年满十六周岁的未成年人驾驶电动车不得载人；
（二）成年人驾驶电动车可以搭载一名十二周岁以下未成年人；
（三）电动车载物应当符合核定的承载质量，严禁超载，载物的长、宽、高不得违反法律、法规规定，不得遗撒、飘散载运物。
年满周岁 · 「年满十六周岁」
-/
def check_f3ddab4cf500_29 := floorMet 16
theorem rule_f3ddab4cf500_29 (actual : Nat) : check_f3ddab4cf500_29 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_f3ddab4cf500_29 15, check_f3ddab4cf500_29 16, check_f3ddab4cf500_29 17) = (false, true, true) := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第二十一条　电梯维护保养单位应当履行下列义务：
（一）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定维护保养计划；
（二）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
（三）使用本单位作业人员开展维护保养；
（四）每年至少组织一次对本单位作业人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
（五）对电梯的维护保养质量进行不定期检查，对作业人员的职责履行情况进行监督，并予以记录；
（六）维护保养现场应当采取必要的安全防护措施，防护措施不足以保障安全的，应当派专人保护现场，确保施工安全；
（七）更换的电梯零部件应当具有产品质量合格证明，安全保护装置应当具有型式试验证明；
（八）发现故障或者接到故障通知后，应当及时排除故障；故障暂时难以排除的，应当将解决方案书面告知电梯使用单位，并告知电梯使用单位在故障排除前停用电梯。
（九）对公众聚集场所高强度使用的电梯以及使用年限超过十五年的电梯，增加维护保养频次和维护保养项目。
数量下限 · 「不少于四年」
-/
def check_c8d1b7493e21_21 := floorMet 4
theorem rule_c8d1b7493e21_21 (actual : Nat) : check_c8d1b7493e21_21 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_c8d1b7493e21_21 3, check_c8d1b7493e21_21 4, check_c8d1b7493e21_21 5) = (false, true, true) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十七条　违反本条例规定，个人在一级保护区内游泳、垂钓、从事水上训练或者其他可能污染水体活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_2d76088cec0c_37 := ceilingMet 50000
theorem rule_2d76088cec0c_37 (actual : Nat) : check_2d76088cec0c_37 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_2d76088cec0c_37 49999, check_2d76088cec0c_37 50000, check_2d76088cec0c_37 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
