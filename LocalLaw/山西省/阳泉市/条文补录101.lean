import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第三十条　住宅专项维修资金由业主委员会自行管理的，出现本办法第二十八条所列情形，需要立即实施维修的，按照以下程序办理：
（一）物业服务企业按照应急使用预案的规定，持有关材料向业主委员会提出列支住宅专项维修资金的申请；
（二）涉及电梯、消防设施故障的，物业服务企业应当同时书面报告市场监督管理部门、应急管理部门，由相关管理部门实地查勘确认；
（三）经业主委员会审核同意后，物业服务企业应当在物业区域内的显著位置张贴公告，公告时间不少于三日；
（四）业主委员会向专户管理银行发出划转住宅专项维修资金的通知；
（五）专户管理银行将所需住宅专项维修资金划转至维修单位；
（六）业主委员会将应急使用情况报市、县（区）人民政府住房和城乡建设行政主管部门备案。
数量下限 · 「不少于三日」
-/
def check_28d1f0f418bf_30 := floorMet 3
theorem rule_28d1f0f418bf_30 (actual : Nat) : check_28d1f0f418bf_30 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_28d1f0f418bf_30 2, check_28d1f0f418bf_30 3, check_28d1f0f418bf_30 4) = (false, true, true) := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第三十九条　开发建设单位未按照本办法规定分摊住宅共用部位、共用设施设备的维修和更新、改造费用的，由市、县（区）人民政府住房和城乡建设行政主管部门责令限期改正；逾期未改正的，处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_28d1f0f418bf_39 := ceilingMet 1000000
theorem rule_28d1f0f418bf_39 (actual : Nat) : check_28d1f0f418bf_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_28d1f0f418bf_39 999999, check_28d1f0f418bf_39 1000000, check_28d1f0f418bf_39 1000001) = (true, true, false) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第二十八条　市人民代表大会法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明。审议结果的报告和法规草案修改稿经主席团会议审议通过后，印发会议，交各代表团审议。
法规草案修改稿经各代表团审议后，由法制委员会根据审议意见进行修改，提出法规草案表决稿，由主席团提请全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_88a1a68cbcbc_28 := moreThanHalf
theorem rule_88a1a68cbcbc_28 (total yes : Nat) :
    check_88a1a68cbcbc_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_88a1a68cbcbc_28 6 3, check_88a1a68cbcbc_28 6 4, check_88a1a68cbcbc_28 5 3, check_88a1a68cbcbc_28 5 6, check_88a1a68cbcbc_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第五十条　法制委员会根据常务委员会组成人员的审议意见和有关方面的意见进行修改，提出法规草案表决稿，由主任会议研究后，提请常务委员会全体会议表决。
法规草案表决稿以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_88a1a68cbcbc_50 := moreThanHalf
theorem rule_88a1a68cbcbc_50 (total yes : Nat) :
    check_88a1a68cbcbc_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_88a1a68cbcbc_50 6 3, check_88a1a68cbcbc_50 6 4, check_88a1a68cbcbc_50 5 3, check_88a1a68cbcbc_50 5 6, check_88a1a68cbcbc_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第六十条　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，提请常务委员会全体会议表决。
法规解释草案表决稿以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_88a1a68cbcbc_60 := moreThanHalf
theorem rule_88a1a68cbcbc_60 (total yes : Nat) :
    check_88a1a68cbcbc_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_88a1a68cbcbc_60 6 3, check_88a1a68cbcbc_60 6 4, check_88a1a68cbcbc_60 5 3, check_88a1a68cbcbc_60 5 6, check_88a1a68cbcbc_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第十九条　城市供水单位因工程施工、设备维修等原因确需停止供水或者降低供水水压的，应当经城市供水行政主管部门批准并提前二十四小时通知用水单位和个人；因发生灾害或者紧急事故不能提前通知的，应当在抢修的同时通知用水单位和个人，并向城市供水行政主管部门报告。
二十四小时内不能恢复正常供水的，城市供水单位应当采取应急供水措施，保证居民基本生活用水需要。
提前量 · 「提前二十四小时」
-/
def check_f00cbfab531b_19 := leadDifference 24
theorem rule_f00cbfab531b_19 (actual : Nat) : check_f00cbfab531b_19 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_f00cbfab531b_19 23, check_f00cbfab531b_19 24, check_f00cbfab531b_19 25) = (-1, 0, 1) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第十条　城市新建、改建、扩建工程项目按照城市绿地系统规划安排绿化用地，绿地面积占建设项目用地总面积的比例，应当符合下列标准：
（一）新建居住区不低于百分之三十，改建、扩建居住区不低于百分之二十五；
（二）新建学校、医院、休（疗）养院、机关团体、公共文化活动场所等单位不低于百分之三十五，改建的单位不低于百分之三十；
（三）新建商业中心、交通枢纽、仓储等不低于百分之二十；
（四）道路红线宽度五十米以上的，不低于百分之三十；道路红线宽度四十米以上五十米以下的，不低于百分之二十五；道路红线宽度四十米以下的，不低于百分之二十；园林景观路绿地率不低于百分之四十。
比例下限 · 「不低于百分之三十五」
-/
def check_6b9dbf899700_10 := fractionMin 35 100
theorem rule_6b9dbf899700_10 (total part : Nat) :
    check_6b9dbf899700_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_6b9dbf899700_10 100 34, check_6b9dbf899700_10 100 35, check_6b9dbf899700_10 100 36, check_6b9dbf899700_10 0 0, check_6b9dbf899700_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第四十四条　违反本条例规定，在禁煤区内销售煤炭及其制品的，或者在非禁煤区销售不符合民用散煤质量标准煤炭的，由市、县（区）人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e7df511470a1_44 := scaledBand 1 5
theorem rule_e7df511470a1_44 (base paid : Nat) :
    check_e7df511470a1_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e7df511470a1_44 101 100, check_e7df511470a1_44 101 101, check_e7df511470a1_44 101 505, check_e7df511470a1_44 101 506, check_e7df511470a1_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文
第二十一条　违反本条例规定，生产、销售不符合标准的燃料的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处燃料货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_206f65518703_21 := scaledBand 1 5
theorem rule_206f65518703_21 (base paid : Nat) :
    check_206f65518703_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_206f65518703_21 101 100, check_206f65518703_21 101 101, check_206f65518703_21 101 505, check_206f65518703_21 101 506, check_206f65518703_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十五条　物业管理委员会的任期一般不超过三年。
物业管理委员会应当在任期内成立业主大会、选举业主委员会，任期届满因客观原因仍无法成立业主大会、选举业主委员会的，应当由物业所在地的街道办事处或者乡（镇）人民政府重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_464a96bedbd1_25 := ceilingMet 3
theorem rule_464a96bedbd1_25 (actual : Nat) : check_464a96bedbd1_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_464a96bedbd1_25 2, check_464a96bedbd1_25 3, check_464a96bedbd1_25 4) = (true, true, false) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第四十一条　业主大会决定解聘物业服务人的，应当提前六十日书面通知物业服务人，物业服务合同另有约定的除外。
物业服务合同期限届满前六个月，业主大会或者物业管理委员会应当组织业主决定续聘或者另聘物业服务人。原物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主委员会或者物业管理委员会。
提前量 · 「提前六十日」
-/
def check_464a96bedbd1_41 := leadDifference 60
theorem rule_464a96bedbd1_41 (actual : Nat) : check_464a96bedbd1_41 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_464a96bedbd1_41 59, check_464a96bedbd1_41 60, check_464a96bedbd1_41 61) = (-1, 0, 1) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十四条　驾驶电动自行车上道路行驶，驾驶人应当熟悉车辆性能，掌握驾驶技术，并遵守下列规定：
（一）驾驶人年满十六周岁，没有妨碍安全驾驶的身体缺陷和疾病；
（二）携带行驶证和悬挂号牌，互联网租赁电动自行车行驶证由相关企业集中保管；
（三）驾驶人和乘坐人员佩戴符合国家标准的安全头盔并系扣牢固；
（四）在非机动车道内行驶，没有划设非机动车道的，靠车行道右侧行驶；
（五）转弯、变更车道、靠边停车时减速慢行，转弯时让直行车辆、行人优先通行；
（六）行经人行横道遇行人正在通过时，让行人优先通行；
（七）骑行经过没有交通信号路口时，减速或者停车观察，确认安全后通过；
（八）在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，应当开启照明灯光，减速慢行；
（九）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_6d4f4192b9b5_24 := floorMet 16
theorem rule_6d4f4192b9b5_24 (actual : Nat) : check_6d4f4192b9b5_24 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_6d4f4192b9b5_24 15, check_6d4f4192b9b5_24 16, check_6d4f4192b9b5_24 17) = (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十八条　市、县（区）人民政府应当规范互联网租赁电动自行车发展，制定具体管理办法。
互联网租赁电动自行车企业应当依法规范经营，随车配备安全头盔，定期检测、维护，保障其安全使用，不得向未满十六周岁未成年人提供服务。
未满周岁 · 「未满十六周岁」
-/
def check_6d4f4192b9b5_28 := younger 16
theorem rule_6d4f4192b9b5_28 (actual : Nat) : check_6d4f4192b9b5_28 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6d4f4192b9b5_28 15, check_6d4f4192b9b5_28 16, check_6d4f4192b9b5_28 17) = (true, false, false) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第十条　电梯制造单位进行电梯及其安全保护装置和主要部件的设计时，应当开展有关电梯安全性能的风险评价，采取适当措施消除风险隐患，保证其所设计的电梯及其安全保护装置和主要部件不存在危及人身、财产安全等危险。
电梯制造单位应当明确电梯的主要部件和安全保护装置质量保证期限自安全监督检验合格之日起不得低于五年。在质量保证期限内，存在质量问题的，电梯的制造单位应当负责免费修理或者更换。
数量下限 · 「不得低于五年」
-/
def check_5b0652b90ba5_10 := floorMet 5
theorem rule_5b0652b90ba5_10 (actual : Nat) : check_5b0652b90ba5_10 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_5b0652b90ba5_10 4, check_5b0652b90ba5_10 5, check_5b0652b90ba5_10 6) = (false, true, true) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第十六条　电梯使用单位是电梯使用安全的责任主体，应当对电梯的使用安全负责，并履行下列职责：
（一）设置电梯安全管理机构或者配备安全管理人员，并对安全管理人员进行教育和培训；
（二）在电梯轿厢或者出入口显著位置张贴特种设备使用标志、安全注意事项标志、警示标志、应急救援和值班电话等；
（三）确保电梯紧急报警装置、视频监控能够有效使用，视频信息保存期限不少于三十日；
（四）为电梯轿厢和井道公共移动通信信号覆盖提供便利条件；
（五）电梯出现故障或者存在安全隐患时，设置停用标志，立即组织修理，并告知电梯停止使用的原因、预计修复时间；
（六）委托有资质的电梯维护保养单位进行维护保养，并签订规范的维护保养合同；
（七）按照安全技术规范规定向电梯检验机构提出定期检验要求；
（八）建立电梯安全管理制度，逐台建立并保存电梯安全技术档案；
（九）法律、法规、安全技术规范规定的其他职责。
数量下限 · 「不少于三十日」
-/
def check_5b0652b90ba5_16 := floorMet 30
theorem rule_5b0652b90ba5_16 (actual : Nat) : check_5b0652b90ba5_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5b0652b90ba5_16 29, check_5b0652b90ba5_16 30, check_5b0652b90ba5_16 31) = (false, true, true) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第十七条　电梯维护保养单位应当履行下列保养职责：
（一）按照一梯一档的要求，如实记录维护保养和故障处置情况，档案保存期限不少于四年；
（二）安排现场作业人员不得少于二人并采取安全防护措施；
（三）设立二十四小时值班电话，发现故障或者接到故障通知后，应当及时排除；
（四）发现电梯存在严重事故隐患的，应当及时告知电梯使用单位，并向电梯所在地市场监督管理部门报告；
（五）法律、法规、安全技术规范规定的其他职责。
数量下限 · 「不少于四年」
-/
def check_5b0652b90ba5_17 := floorMet 4
theorem rule_5b0652b90ba5_17 (actual : Nat) : check_5b0652b90ba5_17 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_5b0652b90ba5_17 3, check_5b0652b90ba5_17 4, check_5b0652b90ba5_17 5) = (false, true, true) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文
第十五条　违反本规定，养犬人拒不配合农业农村部门对犬只进行杜氏利什曼原虫检测的，由农业农村部门责令限期改正，并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_1ee0c16b754a_15 := ceilingMet 50000
theorem rule_1ee0c16b754a_15 (actual : Nat) : check_1ee0c16b754a_15 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_1ee0c16b754a_15 49999, check_1ee0c16b754a_15 50000, check_1ee0c16b754a_15 50001) = (true, true, false) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文
第十七条　违反本规定，从事犬只经营、诊疗等活动的单位和个人不按照规定处置染疫犬只及其排泄物、尸体的，由农业农村部门责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下的罚款。
罚款上限 · 「三千元以下的罚款」
-/
def check_1ee0c16b754a_17 := ceilingMet 300000
theorem rule_1ee0c16b754a_17 (actual : Nat) : check_1ee0c16b754a_17 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_1ee0c16b754a_17 299999, check_1ee0c16b754a_17 300000, check_1ee0c16b754a_17 300001) = (true, true, false) := by decide

end LocalLaw.Supplement
