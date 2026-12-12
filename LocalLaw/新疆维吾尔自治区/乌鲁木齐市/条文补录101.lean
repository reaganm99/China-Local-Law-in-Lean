import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文
第十六条　在市人民代表大会会议期间提出的代表建议，有关承办单位应当在交办之日起三个月内办结答复代表。对综合性强、涉及面广、处理难度大或问题反映比较集中的建议，承办单位应当重点研究，不能在三个月内办理答复的，经交办机关同意，并向代表说明情况后，可以延长办结时间，但最长不得超过六个月。
在市人民代表大会闭会期间提出的代表建议，承办单位应当在交办之日起三个月内办结答复。
承办单位办结代表建议后，应当及时向市人民代表大会常务委员会代表工作机构报送代表建议办理情况总结报告。
数量上限 · 「最长不得超过六个月」
-/
def check_03b132b1d4ce_16 := ceilingMet 6
theorem rule_03b132b1d4ce_16 (actual : Nat) : check_03b132b1d4ce_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_03b132b1d4ce_16 5, check_03b132b1d4ce_16 6, check_03b132b1d4ce_16 7) = (true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第十九条　携带犬只外出应当遵守下列规范：
（一）为犬只挂犬牌；
（二）为犬只束牵引带，牵引带长度不得超过两米，在拥挤场合自觉收紧牵引带；
（三）为体（肩）高超过三十五公分的犬只戴嘴套；
（四）单位饲养烈性犬只因免疫、诊疗等原因需要离开饲养场所的，应当将其装入犬笼；
（五）即时清除犬只粪便；
（六）法律法规及其他有关规定。
数量上限 · 「不得超过两米」
-/
def check_9526c430861e_19 := ceilingMet 2
theorem rule_9526c430861e_19 (actual : Nat) : check_9526c430861e_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9526c430861e_19 1, check_9526c430861e_19 2, check_9526c430861e_19 3) = (true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十四条　违反本条例规定，饲养未登记、未延续登记犬只的，或者违反本条例未办理养犬人住所变更登记的，由公安机关责令改正，对单位处一千元以上一万元以下罚款，对个人处二百元以上一千元以下罚款，并督促养犬人在不超过三十天的期限内进行登记；拒不改正的，收容犬只。
违反本条例规定，个人饲养烈性犬只的，由公安机关收容犬只。
违反本条例规定，未将犬只送交符合规定的单位、个人或者犬只收容场所的，由公安机关责令改正，对单位处一千元以上一万元以下罚款，对个人处二百元以上一千元以下罚款；拒不改正的，收容犬只。
数量上限 · 「不超过三十天」
-/
def check_9526c430861e_34 := ceilingMet 30
theorem rule_9526c430861e_34 (actual : Nat) : check_9526c430861e_34 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_9526c430861e_34 29, check_9526c430861e_34 30, check_9526c430861e_34 31) = (true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十九条　违反本条例规定，未按照动物防疫相关规定处置犬只尸体的，由动物卫生监督机构责令改正，拒不改正的，对个人处一千元以下罚款，对单位处三千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_9526c430861e_39 := ceilingMet 100000
theorem rule_9526c430861e_39 (actual : Nat) : check_9526c430861e_39 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_9526c430861e_39 99999, check_9526c430861e_39 100000, check_9526c430861e_39 100001) = (true, true, false) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文
第二十三条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_4fb05441b184_23 := moreThanHalf
theorem rule_4fb05441b184_23 (total yes : Nat) :
    check_4fb05441b184_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fb05441b184_23 6 3, check_4fb05441b184_23 6 4, check_4fb05441b184_23 5 3, check_4fb05441b184_23 5 6, check_4fb05441b184_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文
第四十三条　交付常务委员会表决的法规案由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4fb05441b184_43 := moreThanHalf
theorem rule_4fb05441b184_43 (total yes : Nat) :
    check_4fb05441b184_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fb05441b184_43 6 3, check_4fb05441b184_43 6 4, check_4fb05441b184_43 5 3, check_4fb05441b184_43 5 6, check_4fb05441b184_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文
第四十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4fb05441b184_48 := moreThanHalf
theorem rule_4fb05441b184_48 (total yes : Nat) :
    check_4fb05441b184_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fb05441b184_48 6 3, check_4fb05441b184_48 6 4, check_4fb05441b184_48 5 3, check_4fb05441b184_48 5 6, check_4fb05441b184_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文
第十三条　市发改委、财政局和审计局应当提前三十日，将准备提交市人大常委会审议的本年度计划和预算、上半年执行情况报告、上一年度决算草案、市本级预算执行及其他财政收支情况审计工作报告的主要内容，提交市人民代表大会财政经济委员会进行初步审查。
提前量 · 「提前三十日」
-/
def check_55f0e797b17b_13 := leadDifference 30
theorem rule_55f0e797b17b_13 (actual : Nat) : check_55f0e797b17b_13 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_55f0e797b17b_13 29, check_55f0e797b17b_13 30, check_55f0e797b17b_13 31) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第二十九条　违反本条例第十九条第一至五项、第二十条第一至五项规定，未履行相关义务的，由城市管理主管部门责令限期改正；逾期不改正的，处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_34e5a026d9a4_29 := ceilingMet 2000000
theorem rule_34e5a026d9a4_29 (actual : Nat) : check_34e5a026d9a4_29 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_34e5a026d9a4_29 1999999, check_34e5a026d9a4_29 2000000, check_34e5a026d9a4_29 2000001) = (true, true, false) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第十四条　城乡规划报送审批前，组织编制机关应当依法将城乡规划编制草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_4c38efe96492_14 := floorMet 30
theorem rule_4c38efe96492_14 (actual : Nat) : check_4c38efe96492_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4c38efe96492_14 29, check_4c38efe96492_14 30, check_4c38efe96492_14 31) = (false, true, true) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第四十五条　城乡规划编制单位超越资质等级许可的范围承揽城乡规划编制工作或者违反国家有关标准编制城乡规划的，由城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上两倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
未依法取得资质证书承揽城乡规划编制工作的，由城乡规划主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。
以欺骗手段取得资质证书承揽城乡规划编制工作的，由原发证机关吊销资质证书，依照本条第一款规定处以罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_4c38efe96492_45 := scaledBand 1 2
theorem rule_4c38efe96492_45 (base paid : Nat) :
    check_4c38efe96492_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_4c38efe96492_45 101 100, check_4c38efe96492_45 101 101, check_4c38efe96492_45 101 202, check_4c38efe96492_45 101 203, check_4c38efe96492_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第十七条　城市公共供水特许经营权的授予应当遵循下列程序：
（一）实行特许经营的城市公共供水项目，由市水务行政主管部门报市人民政府批准后，向社会公开发布招标条件，受理投标；
（二）根据招标条件，对特许经营权的投标人进行资格审查和方案预审，推荐出符合条件的投标候选人；
（三）组织评审委员会依法进行评审，并经过质询和公开答辩，择优选择特许经营权授予对象；
（四）向社会公示中标结果，公示时间不少于二十日；
（五）公示期满，对中标结果没有异议的，由市水务行政主管部门与中标者签订特许经营协议，并颁发城市公共供水特许经营权证。
数量下限 · 「不少于二十日」
-/
def check_59caad0b5898_17 := floorMet 20
theorem rule_59caad0b5898_17 (actual : Nat) : check_59caad0b5898_17 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_59caad0b5898_17 19, check_59caad0b5898_17 20, check_59caad0b5898_17 21) = (false, true, true) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第二十二条　城市供水企业应当保证不间断供水，不得擅自停水。城市供水企业因工程施工、设备维修等原因确需降压或者停水的，应当经水务行政主管部门批准并提前二十四小时通知用户；连续停止供水超过二十四小时的，城市供水企业应采取供水补救措施，保证停水区域居民基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_59caad0b5898_22 := leadDifference 24
theorem rule_59caad0b5898_22 (actual : Nat) : check_59caad0b5898_22 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_59caad0b5898_22 23, check_59caad0b5898_22 24, check_59caad0b5898_22 25) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第二十四条　源水企业因工程施工、设备维修等原因需要暂停供水的，应当提前七十二小时告知城市供水企业。
提前量 · 「提前七十二小时」
-/
def check_59caad0b5898_24 := leadDifference 72
theorem rule_59caad0b5898_24 (actual : Nat) : check_59caad0b5898_24 actual = 0 ↔ actual = 72 :=
  lead_exact 72 actual
example : (check_59caad0b5898_24 71, check_59caad0b5898_24 72, check_59caad0b5898_24 73) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第二十六条　城市供水企业确需停业、歇业的，应提前一百八十日向水务行政主管部门提出申请，经批准后方可停止、歇业。
提前量 · 「提前一百八十日」
-/
def check_59caad0b5898_26 := leadDifference 180
theorem rule_59caad0b5898_26 (actual : Nat) : check_59caad0b5898_26 actual = 0 ↔ actual = 180 :=
  lead_exact 180 actual
example : (check_59caad0b5898_26 179, check_59caad0b5898_26 180, check_59caad0b5898_26 181) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第二十六条　供热企业对城市热力设施充水试压，必须明确充水试压时间，并提前七日通知用热户。充水试压时，出现室内供热设施漏水等异常情况，用热户可以要求供热企业进行检修，供热企业应当及时进行检修。室内供热设施在保修期内的，检修费用由建设单位承担；室内供热设施超过保修期的，检修费用由用热户承担。
提前量 · 「提前七日」
-/
def check_b5316fb27c78_26 := leadDifference 7
theorem rule_b5316fb27c78_26 (actual : Nat) : check_b5316fb27c78_26 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_b5316fb27c78_26 6, check_b5316fb27c78_26 7, check_b5316fb27c78_26 8) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文
第二十九条　违反本条例规定，未经同意擅自占用城市绿化用地的，由乡镇人民政府、街道办事处依法责令限期退还、恢复原状。对从事非经营活动的，对个人可并处二百元以下罚款，对单位可并处一千元以下罚款；对从事经营活动的，有违法所得的，可并处违法所得三倍以下罚款，无违法所得的，可并处一万元以下罚款；造成损失的，应当负赔偿责任。
罚款上限 · 「二百元以下罚款」
-/
def check_ac4ce39fa7fc_29 := ceilingMet 20000
theorem rule_ac4ce39fa7fc_29 (actual : Nat) : check_ac4ce39fa7fc_29 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ac4ce39fa7fc_29 19999, check_ac4ce39fa7fc_29 20000, check_ac4ce39fa7fc_29 20001) = (true, true, false) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文
第三十一条　违反本条例有下列情形之一的，由乡镇人民政府、街道办事处责令停止侵害、补植同类树木，可并处罚款，属非经营活动的，对个人可并处二百元以下罚款，对单位可并处一千元以下罚款；属经营活动，有违法所得的，可并处违法所得三倍以下罚款，无违法所得的，可并处一万元以下罚款；造成损失的，应当负赔偿责任：
（一）损坏城市树木花草的；
（二）擅自砍伐城市树木的；
（三）砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的；
（四）损坏城市绿化设施的。
罚款上限 · 「二百元以下罚款」
-/
def check_ac4ce39fa7fc_31 := ceilingMet 20000
theorem rule_ac4ce39fa7fc_31 (actual : Nat) : check_ac4ce39fa7fc_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ac4ce39fa7fc_31 19999, check_ac4ce39fa7fc_31 20000, check_ac4ce39fa7fc_31 20001) = (true, true, false) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文
第三十二条　违反本条例规定，擅自迁移树木的，由城市管理行政综合执法部门责令停止侵害，对个人可并处二百元以下罚款，对单位可并处一千元以下罚款；造成损失的，应当负赔偿责任。
罚款上限 · 「二百元以下罚款」
-/
def check_ac4ce39fa7fc_32 := ceilingMet 20000
theorem rule_ac4ce39fa7fc_32 (actual : Nat) : check_ac4ce39fa7fc_32 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ac4ce39fa7fc_32 19999, check_ac4ce39fa7fc_32 20000, check_ac4ce39fa7fc_32 20001) = (true, true, false) := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文
第二十一条　擅自占用城市道路摆摊设点的，由城市道路行政主管部门处以500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_5263dfcf94ea_21 := ceilingMet 50000
theorem rule_5263dfcf94ea_21 (actual : Nat) : check_5263dfcf94ea_21 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_5263dfcf94ea_21 49999, check_5263dfcf94ea_21 50000, check_5263dfcf94ea_21 50001) = (true, true, false) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十五条　巡游车个体经营者应当按照规定办理从业资格注册手续，从事运营活动并承担安全生产责任，接受年度服务质量信誉考核；实行委托管理，受委托的企业应当符合本条例第八条规定的条件并取得经营许可。
巡游车个体经营者办理经营权延续手续时应当提供巡游车经营权证明、出租汽车从业资格证以及车辆保险单据。
巡游车个体经营者在经营权期限内，需要变更、终止巡游车车辆经营权的，应当提前三十日向原许可机关申请变更、终止。
提前量 · 「提前三十日」
-/
def check_1593c14a785c_15 := leadDifference 30
theorem rule_1593c14a785c_15 (actual : Nat) : check_1593c14a785c_15 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_1593c14a785c_15 29, check_1593c14a785c_15 30, check_1593c14a785c_15 31) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第十三条　经批准的户外商业、公益广告设施的设置权期限不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_b8a3b682fcd5_13 := ceilingMet 5
theorem rule_b8a3b682fcd5_13 (actual : Nat) : check_b8a3b682fcd5_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_b8a3b682fcd5_13 4, check_b8a3b682fcd5_13 5, check_b8a3b682fcd5_13 6) = (true, true, false) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第十七条　户外商业广告版面闲置时间不得超过三十日；逾期闲置的，应当临时以公益广告内容代替。
数量上限 · 「不得超过三十日」
-/
def check_b8a3b682fcd5_17 := ceilingMet 30
theorem rule_b8a3b682fcd5_17 (actual : Nat) : check_b8a3b682fcd5_17 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_b8a3b682fcd5_17 29, check_b8a3b682fcd5_17 30, check_b8a3b682fcd5_17 31) = (true, true, false) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第二十二条　根据城市规划和建设要求，需要拆除依法设置的户外广告设施的，应提前十五日书面通知设置人，由此给户外广告设施设置者造成的直接经济损失，应依法给予补偿。
提前量 · 「提前十五日」
-/
def check_b8a3b682fcd5_22 := leadDifference 15
theorem rule_b8a3b682fcd5_22 (actual : Nat) : check_b8a3b682fcd5_22 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_b8a3b682fcd5_22 14, check_b8a3b682fcd5_22 15, check_b8a3b682fcd5_22 16) = (-1, 0, 1) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文
第二十七条　年度行政检查应制定工作计划，年度行政检查工作计划应当包括检查范围、对象、事项、依据、时间等内容。
同一行政管理部门对同一企业的年度行政检查除直接关系公共安全、生态环境保护、人身健康、生命财产安全外，不得超过一次，上下级行政管理部门不得重复检查。
数量上限 · 「不得超过一次」
-/
def check_55bb1cc815a9_27 := ceilingMet 1
theorem rule_55bb1cc815a9_27 (actual : Nat) : check_55bb1cc815a9_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_55bb1cc815a9_27 0, check_55bb1cc815a9_27 1, check_55bb1cc815a9_27 2) = (true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第十五条　临时公共停车场设置期不得超过1年。设置期满后，临时公共停车场经营者可重新提出申请。
数量上限 · 「不得超过1年」
-/
def check_3d742c8d7643_15 := ceilingMet 1
theorem rule_3d742c8d7643_15 (actual : Nat) : check_3d742c8d7643_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3d742c8d7643_15 0, check_3d742c8d7643_15 1, check_3d742c8d7643_15 2) = (true, true, false) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第二十七条　占用城市道路设置临时停车泊位的，应当向市城市管理委员会提出申请，经市城市管理委员会和市公安机关交通管理部门依法批准并缴纳城市道路占用费后，方可按规定设置，设置期不得超过1年。
道路临时停车泊位关闭的，其申请者应当及时清理现场，恢复道路设施原状。因城市建设需要关闭道路临时停车泊位的，应当按照使用期限的剩余时间退还申请者相应费用。
未经批准，任何单位和个人不得擅自占用城市道路设置临时停车泊位。
数量上限 · 「不得超过1年」
-/
def check_3d742c8d7643_27 := ceilingMet 1
theorem rule_3d742c8d7643_27 (actual : Nat) : check_3d742c8d7643_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3d742c8d7643_27 0, check_3d742c8d7643_27 1, check_3d742c8d7643_27 2) = (true, true, false) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文
第十七条　食品生产加工、餐饮服务企业、职工食堂或者列为消防安全重点单位的餐饮类个体工商户应当每季度对集烟罩、排油烟管道等集排油烟设施进行不少于一次检查、清洗、保养。
数量下限 · 「不少于一次」
-/
def check_1750f1c76530_17 := floorMet 1
theorem rule_1750f1c76530_17 (actual : Nat) : check_1750f1c76530_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1750f1c76530_17 0, check_1750f1c76530_17 1, check_1750f1c76530_17 2) = (false, true, true) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第十七条　业主委员会委员实行任期制，每届任期不超过五年，可连选连任，业主委员会委员具有同等表决权。业主委员会任期内，委员出现空缺时，应当及时补足。业主委员会委员候补办法由业主大会决定或者在业主大会议事规则中规定。业主委员会委员人数不足总数的二分之一时，应当召开业主大会临时会议，重新选举业主委员会。
数量上限 · 「不超过五年」
-/
def check_5a700e25ed78_17 := ceilingMet 5
theorem rule_5a700e25ed78_17 (actual : Nat) : check_5a700e25ed78_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_5a700e25ed78_17 4, check_5a700e25ed78_17 5, check_5a700e25ed78_17 6) = (true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第五十八条　违反本条例规定，住宅物业的开发建设单位未通过招投标的方式选聘物业服务企业或者未经批准，擅自采用协议方式选聘物业服务企业的，由房产行政管理部门责令限期改正，给予警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_5a700e25ed78_58 := ceilingMet 10000000
theorem rule_5a700e25ed78_58 (actual : Nat) : check_5a700e25ed78_58 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_5a700e25ed78_58 9999999, check_5a700e25ed78_58 10000000, check_5a700e25ed78_58 10000001) = (true, true, false) := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第二十七条　违反本条例第二十条第二款的规定，未对从业人员进行安全生产教育和培训的，由市邮政管理机构责令限期改正，可给予警告或处一万元以下的罚款；逾期未改正的，责令停业整顿，可以处二万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_eb4dafc7cff9_27 := ceilingMet 1000000
theorem rule_eb4dafc7cff9_27 (actual : Nat) : check_eb4dafc7cff9_27 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_eb4dafc7cff9_27 999999, check_eb4dafc7cff9_27 1000000, check_eb4dafc7cff9_27 1000001) = (true, true, false) := by decide

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文
第三十一条　违反本条例规定，防雷装置所有者拒不委托防雷装置检测单位对防雷装置进行检测或者经检测不合格又拒不整改的，由气象主管机构责令限期改正，给予警告，可处三万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「三万元以下罚款」
-/
def check_4dbf274a3075_31 := ceilingMet 3000000
theorem rule_4dbf274a3075_31 (actual : Nat) : check_4dbf274a3075_31 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_4dbf274a3075_31 2999999, check_4dbf274a3075_31 3000000, check_4dbf274a3075_31 3000001) = (true, true, false) := by decide

end LocalLaw.Supplement
