import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第十二条　常务委员会编制立法规划和立法计划前，应当向市人民代表大会代表，市人民政府和各区、县级市人民代表大会常务委员会以及其他有关部门、基层立法联系点和社会公众征集立法建议项目。征集立法建议项目的时间应当不少于三十日。
本市行政区域内的国家机关、各政党和各社会团体、各企业事业组织、公民都可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面向常务委员会提出制定、修改、废止地方性法规的建议，并说明理由。
数量下限 · 「不少于三十日」
-/
def check_ef6133525b40_12 := floorMet 30
theorem rule_ef6133525b40_12 (actual : Nat) : check_ef6133525b40_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ef6133525b40_12 29, check_ef6133525b40_12 30, check_ef6133525b40_12 31) = (false, true, true) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ef6133525b40_35 := moreThanHalf
theorem rule_ef6133525b40_35 (total yes : Nat) :
    check_ef6133525b40_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ef6133525b40_35 6 3, check_ef6133525b40_35 6 4, check_ef6133525b40_35 5 3, check_ef6133525b40_35 5 6, check_ef6133525b40_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第五十五条　法规草案修改稿经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不交付表决，交市人民代表大会法制委员会和有关的专门委员会进一步审议。
对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_ef6133525b40_55 := moreThanHalf
theorem rule_ef6133525b40_55 (total yes : Nat) :
    check_ef6133525b40_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ef6133525b40_55 6 3, check_ef6133525b40_55 6 4, check_ef6133525b40_55 5 3, check_ef6133525b40_55 5 6, check_ef6133525b40_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第六十五条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。
法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_ef6133525b40_65 := moreThanHalf
theorem rule_ef6133525b40_65 (total yes : Nat) :
    check_ef6133525b40_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ef6133525b40_65 6 3, check_ef6133525b40_65 6 4, check_ef6133525b40_65 5 3, check_ef6133525b40_65 5 6, check_ef6133525b40_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第十三条　危险化学品道路运输企业或者单位应当对专用车辆驾驶人员、装卸管理人员、押运人员等从业人员，以及本企业或者单位与危险化学品道路运输活动紧密相关的其他人员进行岗前安全教育培训和定期安全教育，未经岗前安全教育培训考核合格的人员，不得上岗作业。
岗前安全教育培训记录保存期限不少于相关人员离职后十二个月；定期安全教育记录保存期限不得少于十二个月。
危险化学品道路运输企业或者单位可以委托第三方机构开展教育培训。鼓励采用现代信息化技术，开展多种方式的教育培训。
数量下限 · 「不得少于十二个月」
-/
def check_b4388f7cdf3e_13 := floorMet 12
theorem rule_b4388f7cdf3e_13 (actual : Nat) : check_b4388f7cdf3e_13 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_b4388f7cdf3e_13 11, check_b4388f7cdf3e_13 12, check_b4388f7cdf3e_13 13) = (false, true, true) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十条　违反本条例第二十二条规定，挖掘施工现场未设置明显的安全标志和防围设施的，或者竣工后未及时清理现场的，责令限期改正，并可以处二万元以下罚款。损坏城市道路的，应当修复或者给予赔偿。
罚款上限 · 「二万元以下罚款」
-/
def check_7b314c82ae9d_60 := ceilingMet 2000000
theorem rule_7b314c82ae9d_60 (actual : Nat) : check_7b314c82ae9d_60 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_7b314c82ae9d_60 1999999, check_7b314c82ae9d_60 2000000, check_7b314c82ae9d_60 2000001) = (true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十三条　违反本条例第二十五条规定，占用绿道堆放物品、非法设卡或设置障碍拦截行人和车辆的，责令清除障碍，可以处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_7b314c82ae9d_63 := ceilingMet 20000
theorem rule_7b314c82ae9d_63 (actual : Nat) : check_7b314c82ae9d_63 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_7b314c82ae9d_63 19999, check_7b314c82ae9d_63 20000, check_7b314c82ae9d_63 20001) = (true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十四条　违反本条例第二十六条规定，占用盲道堆放物品或设置障碍物的，责令清除障碍，可以处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_7b314c82ae9d_64 := ceilingMet 20000
theorem rule_7b314c82ae9d_64 (actual : Nat) : check_7b314c82ae9d_64 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_7b314c82ae9d_64 19999, check_7b314c82ae9d_64 20000, check_7b314c82ae9d_64 20001) = (true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十一条　违反本条例第四十一条第二、三款规定，损坏环境卫生设施的，责令恢复原状，并可处重建价二倍以上十倍以下罚款，罚款数额最高不得超过三万元；擅自拆除或者未按批准的拆迁方案进行拆迁的，责令限期改正，处原环境卫生设施造价一倍以上三倍以下罚款，罚款数额最高不得超过三万元。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_7b314c82ae9d_71 := scaledBand 2 10
theorem rule_7b314c82ae9d_71 (base paid : Nat) :
    check_7b314c82ae9d_71 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_7b314c82ae9d_71 101 201, check_7b314c82ae9d_71 101 202, check_7b314c82ae9d_71 101 1010, check_7b314c82ae9d_71 101 1011, check_7b314c82ae9d_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第七条　新业态经营场所实行名录管理。
市、区（县级市）消防救援机构应当根据本地实际，会同行业主管部门制定新业态经营场所名录并定期更新，报本级人民政府备案后向社会公布。
新业态经营场所名录报本级人民政府备案前，应当向社会公示，公示期不少于五个工作日。公示期内有异议的，应当组织复核。
在名录存续期间，新业态经营场所经营者办理注销登记，或者变更经营范围后不属于本条例规定的新业态经营场所的，应当在确定新的名录时予以调整。
数量下限 · 「不少于五个工作日」
-/
def check_070dc95d1ae0_7 := floorMet 5
theorem rule_070dc95d1ae0_7 (actual : Nat) : check_070dc95d1ae0_7 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_070dc95d1ae0_7 4, check_070dc95d1ae0_7 5, check_070dc95d1ae0_7 6) = (false, true, true) := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第十七条　无人棋牌室的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：
（一）安装全覆盖的二十四小时视频监控系统，监控录像资料留存不少于三十日；
（二）设置独立式火灾探测器等应急报警装置，按照规定应当设置火灾自动报警系统的，按有关规定执行；
（三）在显著位置张贴消防责任人联系方式；
（四）国家、省和本市规定的其他消防安全责任。
数量下限 · 「不少于三十日」
-/
def check_070dc95d1ae0_17 := floorMet 30
theorem rule_070dc95d1ae0_17 (actual : Nat) : check_070dc95d1ae0_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_070dc95d1ae0_17 29, check_070dc95d1ae0_17 30, check_070dc95d1ae0_17 31) = (false, true, true) := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第二十二条　违反本条例第十条第二项规定，新业态经营场所的经营者未按照国家标准、行业标准配备消防设施、器材，未设置消防安全标志的，或者未保持消防设施、器材、消防安全标志完好有效的，对单位依照《中华人民共和国消防法》第六十条第一款规定处罚；对个体工商户由消防救援机构责令限期改正，逾期不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_070dc95d1ae0_22 := ceilingMet 50000
theorem rule_070dc95d1ae0_22 (actual : Nat) : check_070dc95d1ae0_22 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_070dc95d1ae0_22 49999, check_070dc95d1ae0_22 50000, check_070dc95d1ae0_22 50001) = (true, true, false) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第十五条　村庄规划编制过程中应当采取座谈会、听证会、论证会等形式征求专家和村民的意见，并依法将村庄规划草案予以公告。公告的时间不得少于三十日。
镇人民政府应当充分考虑专家和村民意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_666a5303770d_15 := floorMet 30
theorem rule_666a5303770d_15 (actual : Nat) : check_666a5303770d_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_666a5303770d_15 29, check_666a5303770d_15 30, check_666a5303770d_15 31) = (false, true, true) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第十七条　经批准的村庄规划，应当严格执行。根据社会经济发展确需修改的，由镇人民政府向原审批机关提出申请，获得批准后，依照原规划编制和审批的程序执行。
经村民会议或者村民代表会议法定到会人员的过半数同意修改村庄规划的，村民委员会应当向镇人民政府提出，由镇人民政府按照本条第一款的规定处理。
过半数 · 「过半数」
-/
def check_666a5303770d_17 := moreThanHalf
theorem rule_666a5303770d_17 (total yes : Nat) :
    check_666a5303770d_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_666a5303770d_17 6 3, check_666a5303770d_17 6 4, check_666a5303770d_17 5 3, check_666a5303770d_17 5 6, check_666a5303770d_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第二十七条　因建设项目施工、地质勘查等需要，临时使用农民集体所有土地在村庄内搭建建筑物、构筑物的，应当依法报请县级以上自然资源主管部门批准，与土地所属的农村集体经济组织或者村民委员会签订临时使用土地合同。合同应当载明临时用地的地点、四至范围、面积与土地现状地类，土地用途和使用期限，土地复垦整治的措施，土地补偿费、青苗和地上附着物的补偿标准、金额、支付方式与期限以及违约责任等内容。临时使用土地的单位或者个人应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建筑物、构筑物。
临时使用土地期限一般不超过二年，建设周期较长的交通、水利、能源等基础设施使用的临时用地，期限不超过四年，但是法律、法规另有规定的除外。
临时使用土地期限届满，临时使用土地的单位或者个人应当自行拆除临时建筑物、构筑物，并自临时用地期满之日起一年内完成土地复垦。
数量上限 · 「不超过二年」
-/
def check_666a5303770d_27 := ceilingMet 2
theorem rule_666a5303770d_27 (actual : Nat) : check_666a5303770d_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_666a5303770d_27 1, check_666a5303770d_27 2, check_666a5303770d_27 3) = (true, true, false) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文
第三十九条　违反本条例第二十九条第二款规定，未按照国家有关强制性技术规范和标准从事雷电防护装置检测活动的，由气象主管机构责令停止违法行为，处五万元以上十万元以下的罚款。
违反本条例第二十九条第三款规定，未及时将检测业务信息录入广东省雷电防护装置检测监管信息共享系统的，由气象主管机构责令限期改正，逾期未改正的，处三千元以下罚款。
违反本条例第二十九条第四款规定，不配合气象主管机构监督检查，提供虚假材料或者拒绝提供反映其活动情况的真实材料的，由气象主管机构责令停止违法行为，处五万元以上十万元以下的罚款，并没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「三千元以下罚款」
-/
def check_ed55f0012df8_39 := ceilingMet 300000
theorem rule_ed55f0012df8_39 (actual : Nat) : check_ed55f0012df8_39 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_ed55f0012df8_39 299999, check_ed55f0012df8_39 300000, check_ed55f0012df8_39 300001) = (true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第十二条　烟花爆竹批发企业取得的《烟花爆竹经营（批发）许可证》的有效期限为三年，有效期满后拟继续从事烟花爆竹批发活动的，应当在有效期届满前三个月向原发证机关提出延期申请。
烟花爆竹零售经营者取得的《烟花爆竹经营（零售）许可证》有效期限最长不超过两年，具体期限由发证部门确定。《烟花爆竹经营（零售）许可证》有效期满后拟继续从事烟花爆竹零售经营活动的，应当在有效期届满前三个月向所在地的区（县级市）应急管理部门提出申请。
数量上限 · 「不超过两年」
-/
def check_e8afcb552413_12 := ceilingMet 2
theorem rule_e8afcb552413_12 (actual : Nat) : check_e8afcb552413_12 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e8afcb552413_12 1, check_e8afcb552413_12 2, check_e8afcb552413_12 3) = (true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十三条　违反本条例第十三条第二款规定，烟花爆竹零售经营者未对个人一次性购买超过十千克药量烟花爆竹的购买者进行实名登记的，由应急管理部门责令改正，可以处三百元以下罚款。
罚款上限 · 「三百元以下罚款」
-/
def check_e8afcb552413_33 := ceilingMet 30000
theorem rule_e8afcb552413_33 (actual : Nat) : check_e8afcb552413_33 actual = true ↔ actual - 30000 = 0 :=
  ceiling_excess 30000 actual
example : (check_e8afcb552413_33 29999, check_e8afcb552413_33 30000, check_e8afcb552413_33 30001) = (true, true, false) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第九条　生活垃圾处理专项规划编制过程中应当采取座谈会、听证会、论证会等形式征求专家和公众的意见，并依法公示生活垃圾处理专项规划草案，公示时间不得少于三十日。
经批准后的生活垃圾处理专项规划应当在市、县级市人民政府网站和辖区内主要新闻媒体公布。专项规划确需修改的，按照原审批程序办理。
数量下限 · 「不得少于三十日」
-/
def check_c7d9b1925f80_9 := floorMet 30
theorem rule_c7d9b1925f80_9 (actual : Nat) : check_c7d9b1925f80_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c7d9b1925f80_9 29, check_c7d9b1925f80_9 30, check_c7d9b1925f80_9 31) = (false, true, true) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第二十三条　生活垃圾收集、运输单位除遵守《广东省城乡生活垃圾管理条例》的规定以外，还应当遵守以下规定：
（一）配备相应的运输设备和作业人员；
（二）转运站的生活垃圾应当密闭存放，存放时间不得超过十二小时，所产生的污水按照国家标准处理后排放；
（三）建立生活垃圾管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向区（县级市）城市管理和综合执法部门报告。
数量上限 · 「不得超过十二小时」
-/
def check_c7d9b1925f80_23 := ceilingMet 12
theorem rule_c7d9b1925f80_23 (actual : Nat) : check_c7d9b1925f80_23 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_c7d9b1925f80_23 11, check_c7d9b1925f80_23 12, check_c7d9b1925f80_23 13) = (true, true, false) := by decide

end LocalLaw.Supplement
