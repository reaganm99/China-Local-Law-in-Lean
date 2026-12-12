import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文
第二十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b5313527971d_24 := moreThanHalf
theorem rule_b5313527971d_24 (total yes : Nat) :
    check_b5313527971d_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b5313527971d_24 6 3, check_b5313527971d_24 6 4, check_b5313527971d_24 5 3, check_b5313527971d_24 5 6, check_b5313527971d_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文
第三十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_b5313527971d_38 := moreThanHalf
theorem rule_b5313527971d_38 (total yes : Nat) :
    check_b5313527971d_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b5313527971d_38 6 3, check_b5313527971d_38 6 4, check_b5313527971d_38 5 3, check_b5313527971d_38 5 6, check_b5313527971d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文
第四十七条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_b5313527971d_47 := moreThanHalf
theorem rule_b5313527971d_47 (total yes : Nat) :
    check_b5313527971d_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b5313527971d_47 6 3, check_b5313527971d_47 6 4, check_b5313527971d_47 5 3, check_b5313527971d_47 5 6, check_b5313527971d_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文
第三十一条　在噪声敏感建筑物集中区域禁止夜间进行产生噪声的建筑施工作业，但抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须夜间施工作业的，施工单位应当向建设工程主管部门申请夜间施工证明。
夜间施工证明应当载明施工时间、内容、方式、噪声污染防治措施以及投诉途径等内容。
施工单位取得夜间施工证明后，应当在施工前至少二十四小时在受影响区域和施工现场显著位置向周围单位和居民公布证明内容，并按照夜间施工证明的要求进行施工。
数量下限 · 「至少二十四小时」
-/
def check_eddb072bf372_31 := floorMet 24
theorem rule_eddb072bf372_31 (actual : Nat) : check_eddb072bf372_31 actual = true ↔ 24 - actual = 0 :=
  floor_gap 24 actual
example : (check_eddb072bf372_31 23, check_eddb072bf372_31 24, check_eddb072bf372_31 25) = (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第十八条　符合容积率变更条件，需要更改容积率的，应当按下列程序进行：
（一）建设单位或者个人向城乡规划主管部门提出书面申请并说明变更的理由；
（二）城乡规划主管部门组织专家对调整的必要性和规划方案的合理性进行论证；
（三）采用多种形式征求利害关系人的意见，并在媒体和现场进行公示，公示时间不少于30日；
（四）经专家论证、征求利害关系人的意见后，城乡规划主管部门依法提出容积率调整建议并附论证、公示、听证等相关材料报市、县人民政府批准；
（五）经市、县人民政府批准后，城乡规划主管部门方可办理后续的规划审批，并及时将依法变更后的规划条件抄告同级土地主管部门。
数量下限 · 「不少于30日」
-/
def check_65f26fa73389_18 := floorMet 30
theorem rule_65f26fa73389_18 (actual : Nat) : check_65f26fa73389_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_65f26fa73389_18 29, check_65f26fa73389_18 30, check_65f26fa73389_18 31) = (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第三十二条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照建设工程规划许可及其附件、附图的内容进行建设。确需变更的，建设单位应当向城乡规划主管部门提出申请。变更内容不符合规划条件的，城乡规划主管部门不得批准。
变更内容涉及建设工程设计方案总平面图修改的，城乡规划主管部门应当将建设工程设计方案的总平面图的修改方案及原因在现场予以公示，公示时间不得少于7日，并
采取听证会的形式听取利害关系人的意见。
因变更内容给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于7日」
-/
def check_65f26fa73389_32 := floorMet 7
theorem rule_65f26fa73389_32 (actual : Nat) : check_65f26fa73389_32 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_65f26fa73389_32 6, check_65f26fa73389_32 7, check_65f26fa73389_32 8) = (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第四十七条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，公告的时间不少于30日；并采取论证会、听证会或者其他方式征求专家和公众的意见。
城乡规划组织编制机关应当在城乡规划批准后及时向社会公布。法律、行政法规规定不得公开的内容除外。
数量下限 · 「不少于30日」
-/
def check_65f26fa73389_47 := floorMet 30
theorem rule_65f26fa73389_47 (actual : Nat) : check_65f26fa73389_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_65f26fa73389_47 29, check_65f26fa73389_47 30, check_65f26fa73389_47 31) = (false, true, true) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第二十六条　供水设施在运行中发生故障时，供水企业或者二次供水管理单位应当在接报后及时抢修；因工程施工、设备检修等原因临时停止供水或者降低供水水压的,应当提前二十四小时通知用户；因突发事故停止供水的，应当在抢修同时通知用户，并向市城市供水、用水行政主管部门报告；应当采取应急供水措施，保证生活用水需要。
不能间断用水的单位，应当自备储水设施。
提前量 · 「提前二十四小时」
-/
def check_80292d0d0b18_26 := leadDifference 24
theorem rule_80292d0d0b18_26 (actual : Nat) : check_80292d0d0b18_26 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_80292d0d0b18_26 23, check_80292d0d0b18_26 24, check_80292d0d0b18_26 25) = (-1, 0, 1) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第四十六条　违反本条例第三十六条规定，由市城市供水、用水行政主管部门责令改正；情节严重的，应当及时报告公安机关依法处理。
用水损失依据管径的最大流量和时间评估。居民用户按照每日三小时计算；非居民用户按照每日营业时间或者工作时间的二倍计算，最多不超过二十四小时。对盗水时间无法认定的，按照一百八十日计算。
数量上限 · 「不超过二十四小时」
-/
def check_80292d0d0b18_46 := ceilingMet 24
theorem rule_80292d0d0b18_46 (actual : Nat) : check_80292d0d0b18_46 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_80292d0d0b18_46 23, check_80292d0d0b18_46 24, check_80292d0d0b18_46 25) = (true, true, false) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第十六条　供热运行期间供热单位应当保证正常、稳定、连续供热，实行二十四小时不间断服务，加强巡视检查，发现问题或者接到报修，应当及时处理，不得擅自停止供热。
采取分散锅炉间歇式供热的，严寒期每天锅炉供热运行时间不得少于十八小时，其他时间每天运行不得少于十六小时。
供热设施突发故障不能正常供热，需停热八小时以上的，热源单位和供热单位应当及时通知用户，并立即组织抢修，及时恢复供热，同时报告市、区供热管理机构或者部门。
向供热单位供应水、电、燃气、燃油、煤炭或者热能的单位，应当依法保障供应，不得擅自中断。确需停止供应的，应当提前通报市、区供热管理机构、部门和供热单位。
数量下限 · 「不得少于十八小时」
-/
def check_8169b94bbb00_16 := floorMet 18
theorem rule_8169b94bbb00_16 (actual : Nat) : check_8169b94bbb00_16 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8169b94bbb00_16 17, check_8169b94bbb00_16 18, check_8169b94bbb00_16 19) = (false, true, true) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第十五条　运营企业应当按照线路特许经营协议要求提供连续服务，不得擅自停止运营。
暂停线路运营的，应当提前三个月向交通运输主管部门提出报告，自拟暂停之日七日前向社会公告。
运营企业在取得线路运营权后无正当理由超过六个月不投入运营，或者运营后连续六个月以上停运的，视为自动终止运营。
提前量 · 「提前三个月」
-/
def check_3b5b6e0a5ba0_15 := leadDifference 3
theorem rule_3b5b6e0a5ba0_15 (actual : Nat) : check_3b5b6e0a5ba0_15 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_3b5b6e0a5ba0_15 2, check_3b5b6e0a5ba0_15 3, check_3b5b6e0a5ba0_15 4) = (-1, 0, 1) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第二十四条　由于道路交通管制、城市建设、道路改造、重大活动等因素影响城市公共汽车线路运行的，有关部门应当提前五日向社会公告，并告知交通运输主管部门；因突发事件导致城市公共汽车线路临时变更的，有关部门应当及时告知交通运输主管部门，由交通运输主管部门做出临时调整的决定，及时通知运营企业。
提前量 · 「提前五日」
-/
def check_3b5b6e0a5ba0_24 := leadDifference 5
theorem rule_3b5b6e0a5ba0_24 (actual : Nat) : check_3b5b6e0a5ba0_24 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_3b5b6e0a5ba0_24 4, check_3b5b6e0a5ba0_24 5, check_3b5b6e0a5ba0_24 6) = (-1, 0, 1) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第三十四条　违反本条例第十条规定，城市公共汽车客运场站和服务设施的日常管理单位未按照规定对有关场站设施进行管理和维护的，由交通运输主管部门责令限期改正；逾期未改正的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_3b5b6e0a5ba0_34 := ceilingMet 1000000
theorem rule_3b5b6e0a5ba0_34 (actual : Nat) : check_3b5b6e0a5ba0_34 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_3b5b6e0a5ba0_34 999999, check_3b5b6e0a5ba0_34 1000000, check_3b5b6e0a5ba0_34 1000001) = (true, true, false) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第三十八条　违反本条例第二十八条规定，有危害城市公共汽车客运服务设施行为的，由交通运输主管部门责令改正，对损坏的设施依法赔偿，并对个人处一千元以下罚款，对单位处五千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款上限 · 「一千元以下罚款」
-/
def check_3b5b6e0a5ba0_38 := ceilingMet 100000
theorem rule_3b5b6e0a5ba0_38 (actual : Nat) : check_3b5b6e0a5ba0_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_3b5b6e0a5ba0_38 99999, check_3b5b6e0a5ba0_38 100000, check_3b5b6e0a5ba0_38 100001) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第二十六条　经批准临时占用城市道路的期限不得超过六个月。期满后因特殊情况经批准可延期占用，延长期限最长为六个月。
数量上限 · 「不得超过六个月」
-/
def check_2a502540e6cd_26 := ceilingMet 6
theorem rule_2a502540e6cd_26 (actual : Nat) : check_2a502540e6cd_26 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_2a502540e6cd_26 5, check_2a502540e6cd_26 6, check_2a502540e6cd_26 7) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十六条　违反本条例第十条、第十一条规定，有下列行为之一的，由城市道路管理行政部门责令停止设计、施工，限期改正，可以并处三万元以下的罚款；已经取得设计、施工资格证书，情节严重的，提请原发证机关吊销设计、施工资格证书：
（一）未取得设计、施工资格或者未按照资质等级承担城市道路的设计、施工任务的；
（二）未按照城市道路设计、施工技术规范设计、施工的。
擅自使用未经验收或者验收不合格的城市道路的，由城市道路管理行政部门责令限期改正，给予警告，可以并处工程造价百分之二以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_2a502540e6cd_36 := ceilingMet 3000000
theorem rule_2a502540e6cd_36 (actual : Nat) : check_2a502540e6cd_36 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2a502540e6cd_36 2999999, check_2a502540e6cd_36 3000000, check_2a502540e6cd_36 3000001) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十七条　违反本条例第二十条规定，设在城市道路上的各类管线的检查井、箱盖或者城市道路附属设施出现破损、移位或者缺失等情况时，未按照规定设置警示标志或者及时进行修复、正位、补缺的，由城市道路管理行政部门责令限期改正，并可处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_2a502540e6cd_37 := ceilingMet 2000000
theorem rule_2a502540e6cd_37 (actual : Nat) : check_2a502540e6cd_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2a502540e6cd_37 1999999, check_2a502540e6cd_37 2000000, check_2a502540e6cd_37 2000001) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第四十条　违反本条例第二十三条、第二十六条和第二十九条规定，有下列行为之一的，由城市道路管理行政部门责令限期改正，并可处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）挖掘道路未按照批准的施工方案施工及挖掘现场未按照规定设置警示标志和采取安全防护措施的；
（二）占用期满后未恢复城市道路原状的；
（三）挖掘后未按照规定标准和期限进行回填和清理现场的；
（四）先行破路抢修，未在规定时间内补办批准手续的。
罚款上限 · 「二万元以下的罚款」
-/
def check_2a502540e6cd_40 := ceilingMet 2000000
theorem rule_2a502540e6cd_40 (actual : Nat) : check_2a502540e6cd_40 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2a502540e6cd_40 1999999, check_2a502540e6cd_40 2000000, check_2a502540e6cd_40 2000001) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第四十二条　违反本条例第三十三条规定，有下列行为之一的，由城市道路管理行政部门责令限期改正，可以处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自在城市道路上开设行车道口的；
（二）擅自依附道路边石搭设与路面相接的坡道的；
（三）擅自设置公共汽车站点、交通岗亭、信号标志的。
罚款上限 · 「二万元以下的罚款」
-/
def check_2a502540e6cd_42 := ceilingMet 2000000
theorem rule_2a502540e6cd_42 (actual : Nat) : check_2a502540e6cd_42 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2a502540e6cd_42 1999999, check_2a502540e6cd_42 2000000, check_2a502540e6cd_42 2000001) = (true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第四十三条　违反本条例第三十五条规定，擅自依附桥涵敷设管线、杆线或者未按照要求自行拆除、迁移管线的，由城市道路管理行政部门责令限期改正，并可处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_2a502540e6cd_43 := ceilingMet 2000000
theorem rule_2a502540e6cd_43 (actual : Nat) : check_2a502540e6cd_43 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2a502540e6cd_43 1999999, check_2a502540e6cd_43 2000000, check_2a502540e6cd_43 2000001) = (true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第六条　企业事业单位和其他生产经营者应当依法履行堆场扬尘污染防治义务，执行相关技术规范和标准，并遵守以下规定：
（一）建立健全堆场扬尘污染防治管理制度，制定防治方案，明确责任，指定专人负责堆场扬尘污染防治工作；
（二）定期对堆场的扬尘污染防治设施、设备进行检查、维护和更新，保证设备正常运行；
（三）如实记录物料堆放、装卸、传送等作业过程中的扬尘污染防治措施执行情况，记录保存期限不少于5年；
（四）在堆场显著位置设置扬尘监督信息牌，公示扬尘污染防治措施、负责人、监督管理主管部门等信息；
（五）法律、法规的其他规定。
数量下限 · 「不少于5年」
-/
def check_b6e44c453ae2_6 := floorMet 5
theorem rule_b6e44c453ae2_6 (actual : Nat) : check_b6e44c453ae2_6 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_b6e44c453ae2_6 4, check_b6e44c453ae2_6 5, check_b6e44c453ae2_6 6) = (false, true, true) := by decide

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文
第二条　本条例适用于本市行政区域内未满十八周岁公民的保护。
未满周岁 · 「未满十八周岁」
-/
def check_010531181eae_2 := younger 18
theorem rule_010531181eae_2 (actual : Nat) : check_010531181eae_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_010531181eae_2 17, check_010531181eae_2 18, check_010531181eae_2 19) = (true, false, false) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第三十七条　违反本条例第十四条规定，按照下列规定处罚：
（一）擅自改变林地用途，初次违法且未造成林木毁坏的，在作出处罚前主动恢复林业生产条件的可不予处罚；未造成林木毁坏的，由县级以上人民政府林业主管部门责令恢复林业生产条件，可以处恢复林业生产条件所需费用一倍以上二倍以下罚款；造成林木毁坏的，由县级以上林业主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用二倍以上三倍以下罚款；
（二）擅自在林地上修筑建筑物、构筑物和其他设施的，当事人应当立即停止施工，自行拆除。当事人接到责令限期恢复植被、林业生产条件决定后，在法定期限内不申请行政复议或者提起行政诉讼，期满又不自行拆除的，由作出处罚决定的机关依法申请人民法院强制执行，费用由当事人承担；
（三）在临时使用林地上修建永久性建筑物或者临时使用林地期满后一年内未恢复植被和林业生产条件的按照本条第一项进行处罚；
（四）擅自毁坏他人所有林木的，由县级以上人民政府林业主管部门责令停止违法行为，限期补种毁坏株数一倍以上三倍以下树木，可以并处毁坏林木价值五倍以下的罚款。构成犯罪的依法追究刑事责任。毁坏本人或者存在林权争议林木的按照滥伐林木处理；
（五）擅自开垦林地的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复植被和林业生产条件，在作出行政处罚决定前主动恢复植被和林业生产条件并达到恢复标准的不予处罚；逾期不恢复或者恢复未达标的，可以处恢复植被和林业生产条件所需费用二倍以下罚款；
（六）擅自采石、采砂、采土、采矿以及堆放渣土、垃圾等固体废弃物或者其他活动，造成森林植被和林业生产条件破坏的，按照本条第一项进行处罚。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_6de4a3562e15_37 := scaledBand 1 2
theorem rule_6de4a3562e15_37 (base paid : Nat) :
    check_6de4a3562e15_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_6de4a3562e15_37 101 100, check_6de4a3562e15_37 101 101, check_6de4a3562e15_37 101 202, check_6de4a3562e15_37 101 203, check_6de4a3562e15_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第九条　正常死亡的遗体，凭医疗卫生机构出具的死亡证明火化；非正常死亡的遗体和无名尸体，凭公安、司法部门出具的死亡证明或者验尸报告，通知当地殡仪馆运尸火化。无名尸体抬尸费用由所在区、县民政部门承担。
对有争议的纠纷案件遗体，存放时间不超过6个月。需要保留的，经有关行政或者司法机关确认，可以办理续存。存放期内所需费用由有关责任人或者存放人负责。
数量上限 · 「不超过6个月」
-/
def check_7540a8dd8169_9 := ceilingMet 6
theorem rule_7540a8dd8169_9 (actual : Nat) : check_7540a8dd8169_9 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7540a8dd8169_9 5, check_7540a8dd8169_9 6, check_7540a8dd8169_9 7) = (true, true, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第十三条　停尸时间一般不超过72小时。传染性遗体必须在24小时内火化。
数量上限 · 「不超过72小时」
-/
def check_7540a8dd8169_13 := ceilingMet 72
theorem rule_7540a8dd8169_13 (actual : Nat) : check_7540a8dd8169_13 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_7540a8dd8169_13 71, check_7540a8dd8169_13 72, check_7540a8dd8169_13 73) = (true, true, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第二十八条　凡未经民政、工商行政管理部门批准，擅自承办经营丧葬业务的，由民政部门会同工商行政管理部门没收违法所得，并处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_7540a8dd8169_28 := scaledBand 1 3
theorem rule_7540a8dd8169_28 (base paid : Nat) :
    check_7540a8dd8169_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7540a8dd8169_28 101 100, check_7540a8dd8169_28 101 101, check_7540a8dd8169_28 101 303, check_7540a8dd8169_28 101 304, check_7540a8dd8169_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第二十九条　凡违反本条例规定，建立有偿服务性质的公墓、骨灰林、骨灰堂等殡仪设施，由民政部门会同建设、土地行政管理部门予以取缔，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_7540a8dd8169_29 := scaledBand 1 3
theorem rule_7540a8dd8169_29 (base paid : Nat) :
    check_7540a8dd8169_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7540a8dd8169_29 101 100, check_7540a8dd8169_29 101 101, check_7540a8dd8169_29 101 303, check_7540a8dd8169_29 101 304, check_7540a8dd8169_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第三十条　对擅自承办遗体运送、存放、火化业务的，由民政部门会同工商行政管理部门没收违法所得，并处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_7540a8dd8169_30 := scaledBand 1 3
theorem rule_7540a8dd8169_30 (base paid : Nat) :
    check_7540a8dd8169_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7540a8dd8169_30 101 100, check_7540a8dd8169_30 101 101, check_7540a8dd8169_30 101 303, check_7540a8dd8169_30 101 304, check_7540a8dd8169_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第三十一条　对违反本条例第十四条，经批评教育拒不改正者，由民政部门会同公
安部门分别给予下列处罚：
（一）对户外搭灵棚、设灵堂、摆放花圈者，由民政部门予以制止，责令其拆除，并没收其物品。
（二）对办丧事使用、摆设封建迷信丧葬用品、变相封建迷信丧葬用品和有扰民行为的处以200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_7540a8dd8169_31 := ceilingMet 20000
theorem rule_7540a8dd8169_31 (actual : Nat) : check_7540a8dd8169_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_7540a8dd8169_31 19999, check_7540a8dd8169_31 20000, check_7540a8dd8169_31 20001) = (true, true, false) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第三十三条　对转卖、传销墓穴的，由民政部门会同建设、土地行政管理部门处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_7540a8dd8169_33 := scaledBand 1 3
theorem rule_7540a8dd8169_33 (base paid : Nat) :
    check_7540a8dd8169_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7540a8dd8169_33 101 100, check_7540a8dd8169_33 101 101, check_7540a8dd8169_33 101 303, check_7540a8dd8169_33 101 304, check_7540a8dd8169_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第十二条　有堤防的河道管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及护堤地；无堤防的河道管理范围根据历史最高洪水位或者设计洪水位确定。
浑河大伙房水库以下河段护堤地为两岸堤防背水坡堤脚外延不少于20米；其他河道护堤地为两岸堤防背水坡堤脚外延不少于10米。
数量下限 · 「不少于20米」
-/
def check_7bc2d5dfc859_12 := floorMet 20
theorem rule_7bc2d5dfc859_12 (actual : Nat) : check_7bc2d5dfc859_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_7bc2d5dfc859_12 19, check_7bc2d5dfc859_12 20, check_7bc2d5dfc859_12 21) = (false, true, true) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第三十条　违反本条例第十七条规定的，责令停止违法行为，对未及时清理或者清除阻水障碍物的，水行政主管部门组织清除，所需费用由设障者承担，并处3万元以下罚款。
罚款上限 · 「3万元以下罚款」
-/
def check_7bc2d5dfc859_30 := ceilingMet 3000000
theorem rule_7bc2d5dfc859_30 (actual : Nat) : check_7bc2d5dfc859_30 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_7bc2d5dfc859_30 2999999, check_7bc2d5dfc859_30 3000000, check_7bc2d5dfc859_30 3000001) = (true, true, false) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第十八条　业主委员会由业主大会选举产生，由委员5人以上11人以下单数组成。
业主委员会委员每届任期不超过5年，可以连选连任，具体任期由业主大会议事规则规定。
业主委员会委员具有同等表决权。
数量上限 · 「不超过5年」
-/
def check_59f22f234ef8_18 := ceilingMet 5
theorem rule_59f22f234ef8_18 (actual : Nat) : check_59f22f234ef8_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_59f22f234ef8_18 4, check_59f22f234ef8_18 5, check_59f22f234ef8_18 6) = (true, true, false) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第四十四条　物业服务人不得擅自终止服务。
提前解除物业服务合同的，提出解除合同的一方应当于60日前书面告知合同另一方，在物业管理区域内显著位置进行不少于7日的公告，并书面告知县（区）物业管理主管部门、街道办事处或者乡镇人民政府。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付该期间的物业费。
数量下限 · 「不少于7日」
-/
def check_59f22f234ef8_44 := floorMet 7
theorem rule_59f22f234ef8_44 (actual : Nat) : check_59f22f234ef8_44 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_59f22f234ef8_44 6, check_59f22f234ef8_44 7, check_59f22f234ef8_44 8) = (false, true, true) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第五十条　物业费由物业服务人向业主直接收取。业主应当根据物业服务合同约定，按时足额支付物业费。
收取物业费的时限由物业服务人与业主委员会协商确定，但一次收取物业费的时限不得超过一年。
业主与物业使用人约定由使用人支付物业费的，从其约定，业主负连带支付责任。
业主转让物业时，应当与物业服务人结清物业费；未结清的，买卖双方应当对物业费的结算作出约定，并告知物业服务人。
数量上限 · 「不得超过一年」
-/
def check_59f22f234ef8_50 := ceilingMet 1
theorem rule_59f22f234ef8_50 (actual : Nat) : check_59f22f234ef8_50 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_59f22f234ef8_50 0, check_59f22f234ef8_50 1, check_59f22f234ef8_50 2) = (true, true, false) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第六十一条　物业管理区域内规划用于停放汽车的车位、车库应当首先满足本物业管理区域内业主、物业使用人的需要。在满足本物业管理区域业主、物业使用人需要后，可以将车位、车库出租给本物业管理区域外的其他人，但租赁合同期限最长不超过6个月。
数量上限 · 「不超过6个月」
-/
def check_59f22f234ef8_61 := ceilingMet 6
theorem rule_59f22f234ef8_61 (actual : Nat) : check_59f22f234ef8_61 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_59f22f234ef8_61 5, check_59f22f234ef8_61 6, check_59f22f234ef8_61 7) = (true, true, false) := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第二十三条　违反本条例第十七条规定，拒绝监督检查、弄虚作假、未按规定报告有关情况或者拒不提供相关资料的，由市、县国土资源行政主管部门责令停止违法行为，予以警告，可以并处5万元以下的罚款；情节严重的，依法吊销采矿许可证或者建议原发证机关依法吊销采矿许可证。
罚款上限 · 「5万元以下的罚款」
-/
def check_c77d50ab62f6_23 := ceilingMet 5000000
theorem rule_c77d50ab62f6_23 (actual : Nat) : check_c77d50ab62f6_23 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c77d50ab62f6_23 4999999, check_c77d50ab62f6_23 5000000, check_c77d50ab62f6_23 5000001) = (true, true, false) := by decide

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文
第十条　市、县（区）有关部门按照各自职责向同级红色资源保护利用联席会议提交拟列入或者退出红色资源名录的综合意见和资料。
市、县（区）红色资源保护利用工作联席会议拟订列入或者退出红色资源名录的建议名单，经专家委员会的论证，向社会公示，公示时间不得少于十五个工作日。
红色资源保护利用工作联席会议根据专家委员会意见和公示结果，研究确定红色资源名录的名单，由同级人民政府公布。
数量下限 · 「不得少于十五个工作日」
-/
def check_b828ce1a951d_10 := floorMet 15
theorem rule_b828ce1a951d_10 (actual : Nat) : check_b828ce1a951d_10 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b828ce1a951d_10 14, check_b828ce1a951d_10 15, check_b828ce1a951d_10 16) = (false, true, true) := by decide

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文
第二十条　一百周岁以上老年人由县（区）人民政府发给长寿保健补助金；县（区）卫生部门应当定期组织上门巡诊，每年进行不少于一次的免费体检；市、县（区）老龄工作机构应当经常进行走访慰问。
数量下限 · 「不少于一次」
-/
def check_1d737ae02982_20 := floorMet 1
theorem rule_1d737ae02982_20 (actual : Nat) : check_1d737ae02982_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1d737ae02982_20 0, check_1d737ae02982_20 1, check_1d737ae02982_20 2) = (false, true, true) := by decide

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文
第三十七条　违反本条例第十五条规定，使用伪造的节能质量认证标志或者冒用节能质量认证标志的，由县级以上人民政府管理产品质量监督工作的部门责令公开改正，没收违法所得，可以并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_8cf206011961_37 := scaledBand 1 5
theorem rule_8cf206011961_37 (base paid : Nat) :
    check_8cf206011961_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_8cf206011961_37 101 100, check_8cf206011961_37 101 101, check_8cf206011961_37 101 505, check_8cf206011961_37 101 506, check_8cf206011961_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第十五条　非税收入的缓缴、减缴、免缴应当根据非税收入的项目，由非税收入管理机构会同执收单位制定具体办法，并向社会公开。在批准非税收入缓缴、减缴、免缴前，应当履行公示程序。公示期不得低于5个工作日。
数量下限 · 「不得低于5个工作日」
-/
def check_4b58b5f2d0f0_15 := floorMet 5
theorem rule_4b58b5f2d0f0_15 (actual : Nat) : check_4b58b5f2d0f0_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4b58b5f2d0f0_15 4, check_4b58b5f2d0f0_15 5, check_4b58b5f2d0f0_15 6) = (false, true, true) := by decide

end LocalLaw.Supplement
