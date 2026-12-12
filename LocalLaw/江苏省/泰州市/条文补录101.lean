import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文
第三十条　全面推行工程建设项目分级分类管理。发展改革、自然资源规划、住房城乡建设、数据等部门应当根据项目性质、投资规模、风险程度等，分别制定审批流程图，明确审批事项、审批时限以及申报材料清单，推行工程建设项目联合审批、联合审图、联合验收。完善工程建设项目审批管理系统，推进工程建设项目审批管理系统与投资审批、规划、消防等管理系统数据实时共享，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
探索推动项目建设条件核实与固定资产投资项目节能审查等评估评价并行开展，同步落实建设条件和管控要求，推进“拿地即开工”。
对社会投资的低风险工程建设项目，可以合并办理建设工程规划许可和施工许可，全流程审批时间不超过十五个工作日。
数量上限 · 「不超过十五个工作日」
-/
def check_b18b82cdcd80_30 := ceilingMet 15
theorem rule_b18b82cdcd80_30 (actual : Nat) : check_b18b82cdcd80_30 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_b18b82cdcd80_30 14, check_b18b82cdcd80_30 15, check_b18b82cdcd80_30 16) = (true, true, false) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十四条　业主委员会由业主大会会议选举产生。业主委员会成员应当由具有完全民事行为能力，热心公益事业、责任心强，具有一定组织能力的业主担任。
业主参加业主委员会选举的，筹备组应当核查参选人的资格，提出业主委员会成员候选人名单，并报乡镇人民政府、街道办事处。筹备组应当在住宅物业管理区域内显著位置公示业主委员会成员候选人名单和基本信息，公示期限不得少于十五日。
鼓励和支持业主中的中共党员、人大代表、政协委员和其他社会知名人士参加业主委员会选举。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_14 := floorMet 15
theorem rule_c919c7221288_14 (actual : Nat) : check_c919c7221288_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_14 14, check_c919c7221288_14 15, check_c919c7221288_14 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十条　业主委员会应当将下列信息在住宅物业管理区域内显著位置公布，并及时更新：
（一）成员姓名、职责分工和联系方式；
（二）业主大会、业主委员会的决定；
（三）管理规约、业主大会议事规则、物业服务合同；
（四）业主大会、业主委员会工作经费的收支情况和业主委员会成员工作补贴等费用情况；
（五）住宅专项维修资金的筹集、使用情况；
（六）由业主委员会管理的业主共有部分的经营和收益收支情况；
（七）占用业主共有的道路或者其他场地用于停放汽车的车位、车库处分使用情况；
（八）其他应当向业主公布的信息。
前款第一项至第三项应当长期公布，第四项应当每半年公布一次，第五项应当及时公布，第六项、第七项应当每年公布一次，第四项至第七项公布期限均不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_20 := floorMet 15
theorem rule_c919c7221288_20 (actual : Nat) : check_c919c7221288_20 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_20 14, check_c919c7221288_20 15, check_c919c7221288_20 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十三条　住宅小区有下列情形之一的，住宅物业所在地乡镇人民政府、街道办事处可以组织成立物业管理委员会，代行业主大会和业主委员会的职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因多种原因未成立，经乡镇人民政府、街道办事处指导后仍不能成立的；
（三）业主委员会长期不能正常开展工作，需要重新选举业主委员会，经乡镇人民政府、街道办事处多次指导后仍不能选举产生新一届业主委员会的。
物业管理委员会由乡镇人民政府、街道办事处、村民委员会、居民委员会、社区服务机构、建设单位、业主代表等组成。业主代表由乡镇人民政府、街道办事处组织业主推荐产生。建设单位不派员参加的，不影响物业管理委员会成立。
物业管理委员会人数一般为九至十三人的单数，其中业主代表应当不少于物业管理委员会人数的百分之六十。
物业管理委员会的人员组成和基本信息，应当在住宅物业管理区域内显著位置公示，公示期限不得少于十五日。业主对物业管理委员会成员有异议的，由乡镇人民政府、街道办事处协调解决。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_23 := floorMet 15
theorem rule_c919c7221288_23 (actual : Nat) : check_c919c7221288_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_23 14, check_c919c7221288_23 15, check_c919c7221288_23 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十四条　物业管理委员会代行业主大会职责的，应当依照法律、法规的规定征求全体业主意见，形成业主共同决定，并将共同决定在住宅物业管理区域内显著位置公示，公示期限不得少于十五日。
物业管理委员会作出的决定违反法律、法规的，县级市（区）住宅物业管理主管部门应当责令其限期改正或者撤销其决定，并通告全体业主。
业主认为物业管理委员会作出的决定违反法律、法规的，可以向县级市（区）住宅物业管理主管部门投诉，县级市（区）住宅物业管理主管部门应当及时处理并答复业主。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_24 := floorMet 15
theorem rule_c919c7221288_24 (actual : Nat) : check_c919c7221288_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_24 14, check_c919c7221288_24 15, check_c919c7221288_24 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第三十六条　物业服务人应当将下列信息在住宅物业服务区域内显著位置公布，并及时更新：
（一）营业执照、项目负责人和从业人员基本情况以及联系方式、物业服务投诉电话、二十四小时应急服务电话等；
（二）物业服务事项、服务标准、质量要求、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防等专项设施设备的日常维修保养单位名称、联系方式和应急处置方案等，法律、法规规定需要具备专业资质的，还应当公布相关资质信息；
（四）上一年度物业服务合同履行情况；
（五）物业服务人管理的业主共有部分的经营和收益收支情况；
（六）公共能耗费分摊情况；
（七）占用业主共有的道路或者其他场地用于停放汽车的车位、车库处分使用情况；
（八）实行酬金制的住宅小区物业服务资金的收支情况；
（九）住宅专项维修资金使用情况；
（十）其他应当向业主公开的信息。
前款第一项至第三项应当长期公布，第四项至第七项应当每年公布一次，第八项应当每年至少公布一次，第九项应当及时公布。第四项至第九项公布期限不得少于十五日。业主对公布内容有异议的，物业服务人应当予以答复。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_36 := floorMet 15
theorem rule_c919c7221288_36 (actual : Nat) : check_c919c7221288_36 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_36 14, check_c919c7221288_36 15, check_c919c7221288_36 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第三十九条　物业服务收费可以采取包干制或者酬金制等方式，具体收费方式由物业服务合同约定。
实行酬金制的，物业服务人在预收的物业服务资金中按约定比例或者约定数额提取酬金，其余部分用于物业服务合同约定的支出，结余由业主享有，不足由业主承担。
实行酬金制的，物业服务人应当对物业服务资金单独列账核算，每年不少于一次公布物业服务资金的收支情况。业主委员会可以聘请专业机构对物业服务资金的年度收支情况进行审计。审计费用可以从公共收益中列支，没有公共收益的，由全体业主分摊。
数量下限 · 「不少于一次」
-/
def check_c919c7221288_39 := floorMet 1
theorem rule_c919c7221288_39 (actual : Nat) : check_c919c7221288_39 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c919c7221288_39 0, check_c919c7221288_39 1, check_c919c7221288_39 2) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第五十条　建设单位、物业服务人利用业主的共有部分产生的收入，在扣除合理成本之后的公共收益，属于业主共有。
公共收益的分配，有约定的，按照约定；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定。
公共收益由物业服务人管理的，应当单独列账，独立核算，不得擅自挪用，并接受业主委员会的监督；由业主委员会自行管理的，应当以业主委员会名义开设公共收益账户，接受业主和村民委员会、居民委员会的监督。
公共收益的收支情况应当每年在住宅物业管理区域内显著位置公示一次，公示期限不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_50 := floorMet 15
theorem rule_c919c7221288_50 (actual : Nat) : check_c919c7221288_50 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_50 14, check_c919c7221288_50 15, check_c919c7221288_50 16) = (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第五十一条　业主委员会或者十人以上业主对公共收益有异议的，可以要求查询有关财务账簿；经已交付使用物业专有部分占建筑物总面积五分之一以上业主且占总人数五分之一以上的业主提议，业主大会或者业主委员会应当按照业主大会议事规则的规定，委托专业机构对公共收益收支情况进行审计。
审计结果应当在住宅物业管理区域内显著位置公示，公示期限不得少于十五日。审计费用从公共收益中列支，没有公共收益的，由全体业主分摊。
数量下限 · 「不得少于十五日」
-/
def check_c919c7221288_51 := floorMet 15
theorem rule_c919c7221288_51 (actual : Nat) : check_c919c7221288_51 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c919c7221288_51 14, check_c919c7221288_51 15, check_c919c7221288_51 16) = (false, true, true) := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文
第十八条　公共体育场地设施应当根据其功能、特点向公众开放，开放时间应当与当地公众的工作时间、学习时间适当错开。
公共体育场地设施每周开放时间一般不得少于三十五小时，全年开放时间一般不得少于三百三十日。国家法定节假日、全民健身日和学校寒暑假期间，每天开放时间不得少于八小时。
公共体育场地设施因维修、保养、赛事活动等原因需要暂时停止开放的，应当提前七日向社会公告，涉及安全隐患整改、极端天气、自然灾害、公共卫生事件等情况的除外。
鼓励国家机关、企业事业单位和其他组织将其内部的体育场地设施向公众开放。
数量下限 · 「不得少于三十五小时」
-/
def check_213cdfb1590b_18 := floorMet 35
theorem rule_213cdfb1590b_18 (actual : Nat) : check_213cdfb1590b_18 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_213cdfb1590b_18 34, check_213cdfb1590b_18 35, check_213cdfb1590b_18 36) = (false, true, true) := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文
第四十二条　违反本条例第十六条第一款规定，侵占公共体育场地设施的，由体育主管部门会同有关部门予以制止，责令改正，并可处实际损失一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_213cdfb1590b_42 := scaledBand 1 5
theorem rule_213cdfb1590b_42 (base paid : Nat) :
    check_213cdfb1590b_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_213cdfb1590b_42 101 100, check_213cdfb1590b_42 101 101, check_213cdfb1590b_42 101 505, check_213cdfb1590b_42 101 506, check_213cdfb1590b_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第二十二条　养老服务收费应当按照国家和省价格管理的有关规定执行，收费标准根据养老机构的经营性质、设施设备条件、服务质量、照料护理等级、服务成本等因素确定。
养老机构的收费标准应当保持相对稳定，调整周期不得少于一年，并于调整前六十日书面告知入住的老年人或者其代理人。
市场监督管理部门应当加强对养老服务收费的监督和管理。
数量下限 · 「不得少于一年」
-/
def check_7ba8c41acfe3_22 := floorMet 1
theorem rule_7ba8c41acfe3_22 (actual : Nat) : check_7ba8c41acfe3_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7ba8c41acfe3_22 0, check_7ba8c41acfe3_22 1, check_7ba8c41acfe3_22 2) = (false, true, true) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第二十五条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_d069e9d7b926_25 := floorMet 30
theorem rule_d069e9d7b926_25 (actual : Nat) : check_d069e9d7b926_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d069e9d7b926_25 29, check_d069e9d7b926_25 30, check_d069e9d7b926_25 31) = (false, true, true) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第三十三条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d069e9d7b926_33 := moreThanHalf
theorem rule_d069e9d7b926_33 (total yes : Nat) :
    check_d069e9d7b926_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d069e9d7b926_33 6 3, check_d069e9d7b926_33 6 4, check_d069e9d7b926_33 5 3, check_d069e9d7b926_33 5 6, check_d069e9d7b926_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第四十九条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送相关领域的市人民代表大会代表、县级市（区）人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等方面征求意见。
各机关、组织和公民等方面提出的意见送法制工作委员会，由法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_d069e9d7b926_49 := floorMet 30
theorem rule_d069e9d7b926_49 (actual : Nat) : check_d069e9d7b926_49 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d069e9d7b926_49 29, check_d069e9d7b926_49 30, check_d069e9d7b926_49 31) = (false, true, true) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第五十三条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d069e9d7b926_53 := moreThanHalf
theorem rule_d069e9d7b926_53 (total yes : Nat) :
    check_d069e9d7b926_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d069e9d7b926_53 6 3, check_d069e9d7b926_53 6 4, check_d069e9d7b926_53 5 3, check_d069e9d7b926_53 5 6, check_d069e9d7b926_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第六十四条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县级市（区）人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《泰州市人民代表大会常务委员会公报》、泰州人大网和《泰州日报》上刊载。
过半数 · 「过半数」
-/
def check_d069e9d7b926_64 := moreThanHalf
theorem rule_d069e9d7b926_64 (total yes : Nat) :
    check_d069e9d7b926_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d069e9d7b926_64 6 3, check_d069e9d7b926_64 6 4, check_d069e9d7b926_64 5 3, check_d069e9d7b926_64 5 6, check_d069e9d7b926_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第六十六条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关、批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_d069e9d7b926_66 := floorMet 30
theorem rule_d069e9d7b926_66 (actual : Nat) : check_d069e9d7b926_66 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d069e9d7b926_66 29, check_d069e9d7b926_66 30, check_d069e9d7b926_66 31) = (false, true, true) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第二十九条　市政、供水、供电、通信等负责公共消防设施维护管理的单位，应当保持消防供水、消防通信、消防车通道等公共消防设施的完好有效。
修建道路、停电、停水、截断通信线路等可能影响灭火救援的，有关单位应当提前二十四小时通知所在地县级市（区）人民政府消防救援机构；应急抢修的，抢修单位应当即时通知。
提前量 · 「提前二十四小时」
-/
def check_4aaa91f4290a_29 := leadDifference 24
theorem rule_4aaa91f4290a_29 (actual : Nat) : check_4aaa91f4290a_29 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_4aaa91f4290a_29 23, check_4aaa91f4290a_29 24, check_4aaa91f4290a_29 25) = (-1, 0, 1) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第三十七条　违反本条例第二十八条规定，盗窃电能的，由电力行政管理部门责令停止违法行为，并处实际查明所窃电量电费额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_60f694c8ea35_37 := scaledBand 2 5
theorem rule_60f694c8ea35_37 (base paid : Nat) :
    check_60f694c8ea35_37 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_60f694c8ea35_37 101 201, check_60f694c8ea35_37 101 202, check_60f694c8ea35_37 101 505, check_60f694c8ea35_37 101 506, check_60f694c8ea35_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第三十八条　违反本条例第三十一条第二款规定，用户不按照要求采取错峰、避峰、压减用电负荷措施的，由电力行政管理部门责令改正，给予警告；情节严重或者拒不改正的，可以中断供电，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_60f694c8ea35_38 := ceilingMet 5000000
theorem rule_60f694c8ea35_38 (actual : Nat) : check_60f694c8ea35_38 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_60f694c8ea35_38 4999999, check_60f694c8ea35_38 5000000, check_60f694c8ea35_38 5000001) = (true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第八条　电梯选型配置应当与建筑结构、使用需求相适应，满足电梯正常使用和安全、应急救援、消防、节能环保、无障碍通行等需要。
电梯机房、井道、底坑等土建工程设计和施工，应当符合法律、法规以及安全技术规范和相关标准要求。
电梯安装前，建设单位应当组织施工、监理以及电梯制造或者安装单位对电梯土建工程进行现场查验，符合要求后方可进行电梯安装施工。
既有住宅加装电梯的，应当委托依法取得相应许可的单位进行设计和施工，并做好房屋安全性论证，确保新增工程结构、井道、底坑等符合安全技术规范和相关标准要求。
电梯土建工程防渗漏保修期限自工程竣工验收合格之日起计算，不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_1fbe2c8d7213_8 := floorMet 5
theorem rule_1fbe2c8d7213_8 (actual : Nat) : check_1fbe2c8d7213_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_1fbe2c8d7213_8 4, check_1fbe2c8d7213_8 5, check_1fbe2c8d7213_8 6) = (false, true, true) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第十一条　电梯制造单位应当对其制造的电梯质量安全负责，保证安全性能符合法律、法规以及安全技术规范和相关标准要求，并履行下列电梯安全义务：
（一）明确电梯主要零部件和安全保护装置质量保证期限，自监督检验合格之日起不低于五年，在质量保证期限内出现质量问题的，予以免费修理或者更换；
（二）为电梯使用单位提供电梯安全运行必需的技术指导和服务，协助排除电梯故障；
（三）永久保存安全技术规范要求的出厂随附技术资料副本；
（四）配合相关部门调取电梯运行参数和故障记录等信息；
（五）法律、法规以及安全技术规范和相关标准规定的其他义务。
数量下限 · 「不低于五年」
-/
def check_1fbe2c8d7213_11 := floorMet 5
theorem rule_1fbe2c8d7213_11 (actual : Nat) : check_1fbe2c8d7213_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_1fbe2c8d7213_11 4, check_1fbe2c8d7213_11 5, check_1fbe2c8d7213_11 6) = (false, true, true) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第十七条　物业服务企业为电梯使用单位的，除履行本条例第十六条规定的义务外，还应当遵守下列规定：
（一）在物业服务合同中约定电梯安全使用管理方面的权利、义务；
（二）发现电梯出现故障、发生异常情况或者事故隐患的，及时向业主委员会和乡镇人民政府、街道办事处报告；
（三）在物业管理区域的显著位置，每年度公开一次电梯更新、改造、修理、维护保养、检验、检测等经费支出情况，接受业主监督，公开期限不得少于十五日；
（四）非电梯故障等安全原因，未经业主共同决定，不得擅自停用住宅电梯或者限制业主乘用电梯。
数量下限 · 「不得少于十五日」
-/
def check_1fbe2c8d7213_17 := floorMet 15
theorem rule_1fbe2c8d7213_17 (actual : Nat) : check_1fbe2c8d7213_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1fbe2c8d7213_17 14, check_1fbe2c8d7213_17 15, check_1fbe2c8d7213_17 16) = (false, true, true) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十二条　电梯维护保养单位应当对其维护保养的电梯安全性能负责，并履行下列义务：
（一）根据安全技术规范、维护保养说明书、电梯维护保养合同和电梯实际使用状况，制定、实施维护保养方案；
（二）定期对维护保养人员进行安全教育和技能培训，对维护保养的不同类别（类型）的电梯进行应急演练；
（三）对维护保养现场采取围蔽、警示或者安排专人保护等安全防护措施，保障施工安全；
（四）建立电梯维护保养档案，如实记载维护保养和故障处置情况，档案保存期限不得少于四年；
（五）发现故障或者接到故障通知后，及时排除故障，并告知电梯使用单位在故障排除前停止使用电梯；
（六）更换具有产品质量合格证明的电梯零部件和型式试验证明的安全保护装置，不得将国家明令淘汰或者已经报废的零部件用于电梯修理；
（七）不得取消电梯安全保护功能，影响电梯安全运行或者设置技术障碍，限制、干扰电梯正常使用；
（八）不得擅自将其承揽的业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包；
（九）法律、法规以及安全技术规范和相关标准规定的其他义务。
数量下限 · 「不得少于四年」
-/
def check_1fbe2c8d7213_22 := floorMet 4
theorem rule_1fbe2c8d7213_22 (actual : Nat) : check_1fbe2c8d7213_22 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_1fbe2c8d7213_22 3, check_1fbe2c8d7213_22 4, check_1fbe2c8d7213_22 5) = (false, true, true) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十五条　电梯的监督检验和定期检验由依法核准的电梯检验机构实施。
电梯使用单位应当按照安全技术规范要求，自行开展或者委托符合条件的电梯检验、检测机构、维护保养单位开展电梯检测。
电梯使用单位应当及时整改检测中发现的问题和隐患，并在电梯显著位置公示电梯检测内容以及检测发现问题和隐患的整改情况，公示期不少于十五日。
电梯检验、检测机构和自行开展检测的电梯使用单位、受委托实施检测的电梯维护保养单位应当及时将检验、检测相关数据上传至市场监督管理部门网络平台，并保证数据真实、完整。
数量下限 · 「不少于十五日」
-/
def check_1fbe2c8d7213_25 := floorMet 15
theorem rule_1fbe2c8d7213_25 (actual : Nat) : check_1fbe2c8d7213_25 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1fbe2c8d7213_25 14, check_1fbe2c8d7213_25 15, check_1fbe2c8d7213_25 16) = (false, true, true) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十七条　违反本条例第二十九条规定，在居住区绿地内实施扒翻种植等破坏绿地行为的，由城市管理部门责令停止侵害，可以并处损失费二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_737f61e9ffd7_37 := scaledBand 2 5
theorem rule_737f61e9ffd7_37 (base paid : Nat) :
    check_737f61e9ffd7_37 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_737f61e9ffd7_37 101 201, check_737f61e9ffd7_37 101 202, check_737f61e9ffd7_37 101 505, check_737f61e9ffd7_37 101 506, check_737f61e9ffd7_37 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
