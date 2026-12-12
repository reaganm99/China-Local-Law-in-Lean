import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第十八条　法规草案修改稿经各代表团再次审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fd452a2f425b_18 := moreThanHalf
theorem rule_fd452a2f425b_18 (total yes : Nat) :
    check_fd452a2f425b_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd452a2f425b_18 6 3, check_fd452a2f425b_18 6 4, check_fd452a2f425b_18 5 3, check_fd452a2f425b_18 5 6, check_fd452a2f425b_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第二十二条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，听取或者印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_fd452a2f425b_22 := moreThanHalf
theorem rule_fd452a2f425b_22 (total yes : Nat) :
    check_fd452a2f425b_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd452a2f425b_22 6 3, check_fd452a2f425b_22 6 4, check_fd452a2f425b_22 5 3, check_fd452a2f425b_22 5 6, check_fd452a2f425b_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第二十七条　市人民代表大会、常务委员会会议审议法规案时，应当合理安排审议时间，每件法规案审议时间一般不少于两小时。
数量下限 · 「不少于两小时」
-/
def check_fd452a2f425b_27 := floorMet 2
theorem rule_fd452a2f425b_27 (actual : Nat) : check_fd452a2f425b_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fd452a2f425b_27 1, check_fd452a2f425b_27 2, check_fd452a2f425b_27 3) = (false, true, true) := by decide

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第三十三条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_fd452a2f425b_33 := moreThanHalf
theorem rule_fd452a2f425b_33 (total yes : Nat) :
    check_fd452a2f425b_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd452a2f425b_33 6 3, check_fd452a2f425b_33 6 4, check_fd452a2f425b_33 5 3, check_fd452a2f425b_33 5 6, check_fd452a2f425b_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第十二条　业主委员会委员候选人通过业主推荐或者自荐，经业主大会会议选举产生。业主委员会一般由五至十一人的单数委员组成，每届任期一般不超过五年，委员可以连选连任。
业主委员会可以设立候补委员，其中候补委员所占比例不得超过委员会总人数的三分之一，其选举产生规则、任职资格和职务终止规则与业主委员会委员相同。业主委员会委员出现空缺时，由候补委员按照得票多少依次递补。
鼓励和支持业主中符合条件的中国共产党党员、人大代表、政协委员、民主党派人士、公职人员、居（村）民委员会成员以及具有财会、管理、法律等专业知识的人员参加业主委员会选举。
筹备组应当审查候选人资格，提出候选人名单，在选举日的十五日前将候选人基本信息向全体业主公示，公示时间不得少于七日，并报送街道办事处、镇人民政府。
数量上限 · 「不超过五年」
-/
def check_edf1389b5a53_12 := ceilingMet 5
theorem rule_edf1389b5a53_12 (actual : Nat) : check_edf1389b5a53_12 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_edf1389b5a53_12 4, check_edf1389b5a53_12 5, check_edf1389b5a53_12 6) = (true, true, false) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第二十八条　建设项目的规划管理实行建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、建设工程规划核实等制度。规划许可证件有效期为一年，需要延期的，应当在期限届满三十日前向原审批机关申请，经批准延期的，其延长期限不得超过六个月。
取得选址意见书之日起一年内未取得建设用地规划许可证或者未取得有关部门批准、核准文件，且未经批准延期的，选址意见书失效。
取得建设用地规划许可证之日起一年内未取得国有土地使用证，且未经批准延期的，建设用地规划许可证失效。
取得建设工程规划许可证或者乡村建设规划许可证之日起一年内未进行建设，且未经批准延期的，建设工程规划许可证或者乡村建设规划许可证失效。
其他规划文书的时效由审批机关在核发该文书时确定。
数量上限 · 「不得超过六个月」
-/
def check_8f1c9dab5d9a_28 := ceilingMet 6
theorem rule_8f1c9dab5d9a_28 (actual : Nat) : check_8f1c9dab5d9a_28 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_8f1c9dab5d9a_28 5, check_8f1c9dab5d9a_28 6, check_8f1c9dab5d9a_28 7) = (true, true, false) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十四条　建设工程实行批前公示和批后公告制度。
城乡规划主管部门或者省人民政府确定的镇人民政府在核发建设工程规划许可证前，应当对拟批准的内容进行批前公示，公示期不得少于七日。
建设单位或者个人在取得建设工程规划许可证后，应当在施工现场设立建设工程规划许可公告牌，对外公示建设工程规划许可证及建设工程设计方案总平面图等内容，并在建设工程竣工验收前保持公告牌及其内容的完整。
数量下限 · 「不得少于七日」
-/
def check_8f1c9dab5d9a_34 := floorMet 7
theorem rule_8f1c9dab5d9a_34 (actual : Nat) : check_8f1c9dab5d9a_34 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8f1c9dab5d9a_34 6, check_8f1c9dab5d9a_34 7, check_8f1c9dab5d9a_34 8) = (false, true, true) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十六条　经审定的修建性详细规划、建设工程设计方案不得擅自修改。符合下列情形之一的，按照规定的程序修改：
（一）因控制性详细规划的修改导致无法按照修建性详细规划、建设工程设计方案建设的；
（二）因文物保护、地质灾害和其他涉及公共利益原因致使无法按照修建性详细规划、建设工程设计方案建设的；
（三）整体建设项目或者分期建设项目内的独立地块，在尚未实施建设、不违背规划条件的前提下，建设单位申请修改的；
（四）法律、法规规定的其他情形。
修改修建性详细规划、建设工程设计方案，应当召开听证会听取利害关系人的意见。城乡规划主管部门应当将修改草案予以公示，公示时间不得少于十日。因修改给利害关系人合法权益造成损失的，建设单位应当依法给予补偿。
数量下限 · 「不得少于十日」
-/
def check_8f1c9dab5d9a_36 := floorMet 10
theorem rule_8f1c9dab5d9a_36 (actual : Nat) : check_8f1c9dab5d9a_36 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_8f1c9dab5d9a_36 9, check_8f1c9dab5d9a_36 10, check_8f1c9dab5d9a_36 11) = (false, true, true) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十八条　建设单位或者个人因工程建设需要可以在用地红线范围内修建临时工棚、围墙或者其他临时建（构）筑物。
临时建（构）筑物应当设置明显标识，使用期限不得超过二年。临时建筑物不得超过两层，总高度不得超过七米，不得开发地下空间。
因特殊情况需在局部地段临时修建城市市政、公用设施的，应当向城乡规划主管部门申请办理临时建设工程规划许可证。
数量上限 · 「不得超过二年」
-/
def check_8f1c9dab5d9a_38 := ceilingMet 2
theorem rule_8f1c9dab5d9a_38 (actual : Nat) : check_8f1c9dab5d9a_38 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8f1c9dab5d9a_38 1, check_8f1c9dab5d9a_38 2, check_8f1c9dab5d9a_38 3) = (true, true, false) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第三十四条　违反本条例第十六条规定，排水户未取得排水许可证，向城镇排水设施排放污水的，由城市管理行政执法部门责令停止违法行为，限期采取治理措施，补办排水许可证，可以处五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五十万元以下罚款」
-/
def check_2a9b5e9f7e0f_34 := ceilingMet 50000000
theorem rule_2a9b5e9f7e0f_34 (actual : Nat) : check_2a9b5e9f7e0f_34 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_2a9b5e9f7e0f_34 49999999, check_2a9b5e9f7e0f_34 50000000, check_2a9b5e9f7e0f_34 50000001) = (true, true, false) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第二十条　户外商业广告设置人应当按照有关法律、法规的规定，在户外商业广告设施上发布不低于百分之二十的公益广告。
比例下限 · 「不低于百分之二十」
-/
def check_5ccb4ed885ae_20 := fractionMin 20 100
theorem rule_5ccb4ed885ae_20 (total part : Nat) :
    check_5ccb4ed885ae_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_5ccb4ed885ae_20 100 19, check_5ccb4ed885ae_20 100 20, check_5ccb4ed885ae_20 100 21, check_5ccb4ed885ae_20 0 0, check_5ccb4ed885ae_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第七条　电梯制造单位对电梯安全性能负责，并履行下列职责：
（一）明确电梯质量保证期限不得少于两年。质量保证期限自电梯监督检验合格之日起计算，电梯销售合同对质量保证期限起算日期另有约定的除外；
（二）向电梯使用单位提供电梯备品备件，明示备品备件的价格、质量保证期限和维修价格；
（三）为电梯使用单位提供电梯安全运行必需的技术指导和服务，开展应急救援等专业技能培训，协助排除电梯故障；
（四）对电梯安全运行情况进行跟踪调查和了解，并作出记录，对运行中存在的问题提出改进建议。发现电梯存在严重事故隐患时，应当及时告知电梯使用单位，并向特种设备安全监督管理部门报告；
（五）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知使用单位，并向特种设备安全监督管理部门报告；
（六）法律、法规和安全技术规范规定的其他职责。
数量下限 · 「不得少于两年」
-/
def check_daae9d32e122_7 := floorMet 2
theorem rule_daae9d32e122_7 (actual : Nat) : check_daae9d32e122_7 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_daae9d32e122_7 1, check_daae9d32e122_7 2, check_daae9d32e122_7 3) = (false, true, true) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第十条　学校、幼儿园、医院、车站、商场、影剧院等公共聚集场所和新建住宅小区的乘客电梯，应当配备视频监控设施。住宅小区电梯更新、改造、重大修理时，应当加装视频监控设施。
视频监控设施应当保证正常运行，视频监控数据的保存期限不少于两个月。
视频监控影像资料的采集、保管、调取和使用应当依法进行，不得侵犯他人合法权益。
数量下限 · 「不少于两个月」
-/
def check_daae9d32e122_10 := floorMet 2
theorem rule_daae9d32e122_10 (actual : Nat) : check_daae9d32e122_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_daae9d32e122_10 1, check_daae9d32e122_10 2, check_daae9d32e122_10 3) = (false, true, true) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第十条　镇人民政府在编制村庄规划时，应当科学布局乡村绿化用地。村庄林木绿化率不低于百分之三十五，农田林网控制率不低于百分之九十。
比例下限 · 「不低于百分之三十五」
-/
def check_846c0842bf23_10 := fractionMin 35 100
theorem rule_846c0842bf23_10 (total part : Nat) :
    check_846c0842bf23_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_846c0842bf23_10 100 34, check_846c0842bf23_10 100 35, check_846c0842bf23_10 100 36, check_846c0842bf23_10 0 0, check_846c0842bf23_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第十五条　城市、镇规划区新建项目绿地率应当达到下列标准：
（一）居住区绿地率不低于百分之三十五；
（二）商业、金融、交通枢纽、市政公用设施等，绿地率不低于百分之二十五；
（三）机关团体、文化娱乐、体育、医疗卫生、教育科研等，绿地率不低于百分之三十五；
（四）新建城市道路，红线宽度五十米以上的不低于百分之三十，红线宽度五十米以下四十米以上的不低于百分之二十五，红线宽度四十米以下的不低于百分之二十，园林景观道路不低于百分之四十，城市快速路、主干道红线外单侧绿带宽度不低于二十米，新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（五）城市河流、湖泊、水库等水体周围的绿地率应当符合绿地系统规划和有关技术标准。
旧城区改建，绿地率可酌情降低，但不得低于前款规定标准的五个百分点。
数量下限 · 「不低于二十米」
-/
def check_846c0842bf23_15 := floorMet 20
theorem rule_846c0842bf23_15 (actual : Nat) : check_846c0842bf23_15 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_846c0842bf23_15 19, check_846c0842bf23_15 20, check_846c0842bf23_15 21) = (false, true, true) := by decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文
第十四条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，除遵守第十三条规定外，还应当遵守下列规定：
（一）年满十六周岁；
（二）悬挂号牌或者临时通行标志，并保持清晰、完整，不得故意遮挡、污损；
不得使用伪造、变造的登记证、号牌、临时通行标志，不得使用其他车辆的登记证、号牌、临时通行标志。
电动自行车驾驶人及乘坐人员应当佩戴安全头盔。
年满周岁 · 「年满十六周岁」
-/
def check_b6fb4ffae0f5_14 := floorMet 16
theorem rule_b6fb4ffae0f5_14 (actual : Nat) : check_b6fb4ffae0f5_14 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b6fb4ffae0f5_14 15, check_b6fb4ffae0f5_14 16, check_b6fb4ffae0f5_14 17) = (false, true, true) := by decide

end LocalLaw.Supplement
