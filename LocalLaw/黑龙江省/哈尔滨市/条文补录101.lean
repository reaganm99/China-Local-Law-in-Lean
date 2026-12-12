import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文
第六条　编制中小学校布局规划，应当按照国家和省有关规定，综合考虑居住区规模、学龄人口现状及变化趋势等因素，合理确定中小学校的布局、建设规模、用地面积和服务半径等内容。
中小学校布局规划草案应当公告，公告时间不少于三十日，并通过召开座谈会、论证会、听证会等方式，征求相关单位、专家学者和社会公众的意见。
数量下限 · 「不少于三十日」
-/
def check_88fd3e1c00e3_6 := floorMet 30
theorem rule_88fd3e1c00e3_6 (actual : Nat) : check_88fd3e1c00e3_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_88fd3e1c00e3_6 29, check_88fd3e1c00e3_6 30, check_88fd3e1c00e3_6 31) = (false, true, true) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文
第三十八条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_bfd4409ecff7_38 := moreThanHalf
theorem rule_bfd4409ecff7_38 (total yes : Nat) :
    check_bfd4409ecff7_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bfd4409ecff7_38 6 3, check_bfd4409ecff7_38 6 4, check_bfd4409ecff7_38 5 3, check_bfd4409ecff7_38 5 6, check_bfd4409ecff7_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文
第五十条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_bfd4409ecff7_50 := moreThanHalf
theorem rule_bfd4409ecff7_50 (total yes : Nat) :
    check_bfd4409ecff7_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bfd4409ecff7_50 6 3, check_bfd4409ecff7_50 6 4, check_bfd4409ecff7_50 5 3, check_bfd4409ecff7_50 5 6, check_bfd4409ecff7_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文
第六十二条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_bfd4409ecff7_62 := moreThanHalf
theorem rule_bfd4409ecff7_62 (total yes : Nat) :
    check_bfd4409ecff7_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bfd4409ecff7_62 6 3, check_bfd4409ecff7_62 6 4, check_bfd4409ecff7_62 5 3, check_bfd4409ecff7_62 5 6, check_bfd4409ecff7_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文
第二十一条　公共体育设施应当向社会开放。开放时间每年不少于300天，每天不少于8小时；受季节限制的公共体育设施的开放时间，由体育行政部门另行规定。
公共体育设施的管护责任单位应当公示公共体育设施的名称、地址、健身项目、使用方法及注意事项、开放时间、管护责任单位名称、服务监督联系方式等信息。
实行有偿使用的公共体育设施，应当对未成年人、老年人、残疾人实行优惠。
鼓励单位体育设施向社会开放。
数量下限 · 「不少于300天」
-/
def check_9caed8fef630_21 := floorMet 300
theorem rule_9caed8fef630_21 (actual : Nat) : check_9caed8fef630_21 actual = true ↔ 300 - actual = 0 :=
  floor_gap 300 actual
example : (check_9caed8fef630_21 299, check_9caed8fef630_21 300, check_9caed8fef630_21 301) = (false, true, true) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第三十三条　犬只外出活动时，应当由具有完全民事行为能力的人牵领或者携带，并遵守下列规定：
（一）为犬只挂犬牌；
（二）用犬绳牵领犬只，犬绳长度不得超过2米；
（三）在公共楼道、电梯及其他拥挤场合为犬只戴嘴套或者怀抱；
（四）不得携犬与他人争道抢行，主动避让行人尤其是老年人、残疾人、孕妇和儿童；
（五）有效制止犬只追咬行人、持续吠叫或者在人员聚集处追逐嬉闹；
（六）及时清理犬只的排泄物；
（七）不得乘坐公共汽车、电车、轮渡等公共交通工具，乘坐出租汽车的，应当征得驾驶人员同意。
数量上限 · 「不得超过2米」
-/
def check_fe3a14d16910_33 := ceilingMet 2
theorem rule_fe3a14d16910_33 (actual : Nat) : check_fe3a14d16910_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_fe3a14d16910_33 1, check_fe3a14d16910_33 2, check_fe3a14d16910_33 3) = (true, true, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第五十二条　养犬人违反本条例规定未对犬只免疫的，由动物卫生监督机构责令改正，给予警告；拒不改正的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_fe3a14d16910_52 := ceilingMet 100000
theorem rule_fe3a14d16910_52 (actual : Nat) : check_fe3a14d16910_52 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_fe3a14d16910_52 99999, check_fe3a14d16910_52 100000, check_fe3a14d16910_52 100001) = (true, true, false) := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第十九条　劳动者投诉拖欠克扣工资、解除或终止劳动合同经济补偿金、赔偿金等涉及个人权益处分案件，人社部门在立案后，可以根据投诉人的请求，在劳动者和用人单位双方自愿的情况下进行调解，并制作调解笔录。
经调解双方达成一致意见的，应当制作调解协议书，调解协议书一经 双方签字即发生法律效力。
调解期限自双方同意调解之日起不超过五个工作日，调解期间不计入办案时限。
数量上限 · 「不超过五个工作日」
-/
def check_0827004afcca_19 := ceilingMet 5
theorem rule_0827004afcca_19 (actual : Nat) : check_0827004afcca_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_0827004afcca_19 4, check_0827004afcca_19 5, check_0827004afcca_19 6) = (true, true, false) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第二十九条　保护规划报送审批前，应当经专家委员会评审，规划委员会审议通过。
保护规划草案应当予以公示，公示时间不少于三十日，并通过召开论证会、听证会等方式征求有关部门、专家和公众的意见。保护规划报送审批文件应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_826390397154_29 := floorMet 30
theorem rule_826390397154_29 (actual : Nat) : check_826390397154_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_826390397154_29 29, check_826390397154_29 30, check_826390397154_29 31) = (false, true, true) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第二十一条　制定和修改城乡规划，对城乡规划实施情况进行评估，应当采取听证会、论证会、座谈会等方式或者通过政府网站、媒体征求相关部门、专家和公众的意见。
城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，公告的时间不得少于三十日。
经依法批准的城乡规划应当及时向社会公布，法律、行政法规规定不得公开的内容除外。
数量下限 · 「不得少于三十日」
-/
def check_74a9f6ad62ef_21 := floorMet 30
theorem rule_74a9f6ad62ef_21 (actual : Nat) : check_74a9f6ad62ef_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_74a9f6ad62ef_21 29, check_74a9f6ad62ef_21 30, check_74a9f6ad62ef_21 31) = (false, true, true) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第四十八条　对涉及历史建筑、历史文化街区保护的建设工程、重要地块的建设工程以及对周围建筑和环境产生重大影响的重要建筑，城乡规划主管部门在核发建设工程规划许可证或者乡村建设规划许可证前，应当将建设项目的修建性详细规划草案、建设工程设计方案的总平面图草案在工程现场、网站或者展示场所依法予以公示，公示时间不得少于十日。必要时，应当采取论证会、听证会等方式听取相关专家、利害关系人的意见。
数量下限 · 「不得少于十日」
-/
def check_74a9f6ad62ef_48 := floorMet 10
theorem rule_74a9f6ad62ef_48 (actual : Nat) : check_74a9f6ad62ef_48 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_74a9f6ad62ef_48 9, check_74a9f6ad62ef_48 10, check_74a9f6ad62ef_48 11) = (false, true, true) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第六十七条　未按照规定进行配套建设的，由建设工程所在地市、县（市）城乡规划主管部门责令限期补建，在规定期限内未补建或者无法进行补建的，处应配建部分建设工程造价五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_74a9f6ad62ef_67 := scaledBand 5 10
theorem rule_74a9f6ad62ef_67 (base paid : Nat) :
    check_74a9f6ad62ef_67 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_74a9f6ad62ef_67 101 504, check_74a9f6ad62ef_67 101 505, check_74a9f6ad62ef_67 101 1010, check_74a9f6ad62ef_67 101 1011, check_74a9f6ad62ef_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第四十三条　任何单位或者个人不得有下列行为：
（1） 在城市供水管道及其附属设施上私接管道取水；
（2） 在城市供水管道上直接装泵抽水；
（三）超越计量器具设旁通管取水；
（四）拆动、伪造、开启法定计量检定机构加封的计量器具或者设施封印取水；
（五）拆除、倒装、损坏、回拨、改装、封闭计量器具，或者用其他手段使计量器具少计量或者不计量取水；
（六）对智能计量器具屏蔽信号、损坏传输线路或者非法充值后取水；
（七）采用其他方式盗用城市供水的行为。
有前款规定行为之一的，应当补缴水费。
损失水量无法认定的，按照用户入户管或者在城市供水管道及其附属设施擅自接管管径的平均流量乘以损失水时间计算。损失水日数无法认定的，按照不少于一百八十日不多于三百六十日计算；每日损失水时间，非居民用户按照每日营业时间计算，居民用户按照每日三小时计算。
数量下限 · 「不少于一百八十日」
-/
def check_5631913bfe46_43 := floorMet 180
theorem rule_5631913bfe46_43 (actual : Nat) : check_5631913bfe46_43 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_5631913bfe46_43 179, check_5631913bfe46_43 180, check_5631913bfe46_43 181) = (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第三十一条　公交企业非因不可抗力原因不得停业、歇业。
公交企业终止营运的，应当提前3个月书面告知市交通运输行政主管部门。
市交通运输行政主管部门应当在公交企业终止营运前，依法确定新的经营者。
提前量 · 「提前3个月」
-/
def check_b5fb1aad4ce3_31 := leadDifference 3
theorem rule_b5fb1aad4ce3_31 (actual : Nat) : check_b5fb1aad4ce3_31 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_b5fb1aad4ce3_31 2, check_b5fb1aad4ce3_31 3, check_b5fb1aad4ce3_31 4) = (-1, 0, 1) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第三十二条　因公共交通线网规划调整、客流量发生较大变化等情况，市交通运输行政主管部门应当会同有关行政管理部门变更线路、航线、站点、码头，并提前10日向社会公示。
因城建施工、重大社会活动等情况，需要临时变更线路、航线、站点、码头的，建设单位或者主办单位应当提前5日书面告知市交通运输行政主管部门、市公安机关交通管理部门和市城市管理部门，市交通运输行政主管部门和市公安机关交通管理部门应当对线路、航线、站点、码头变更作出调整，并提前3日向社会公示，在沿线站点公告，设置临时站点、站牌。
提前量 · 「提前10日」
-/
def check_b5fb1aad4ce3_32 := leadDifference 10
theorem rule_b5fb1aad4ce3_32 (actual : Nat) : check_b5fb1aad4ce3_32 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_b5fb1aad4ce3_32 9, check_b5fb1aad4ce3_32 10, check_b5fb1aad4ce3_32 11) = (-1, 0, 1) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十条　交通运输行政主管部门认为需要公交企业负责人、驾驶员、乘务员当面接受调查的，可以向公交企业发出《调查处理通知书》，公交企业负责人接到《调查处理通知书》后，应当在规定的期限内带领被投诉驾驶员、乘务员到市公共交通管理机构接受调查。
交通运输行政主管部门在调查和处理期间，可以根据需要暂扣被投诉车辆《营运证》，暂扣期限最长不得超过7日，驾驶员可以凭暂扣证明继续营运。
数量上限 · 「最长不得超过7日」
-/
def check_b5fb1aad4ce3_50 := ceilingMet 7
theorem rule_b5fb1aad4ce3_50 (actual : Nat) : check_b5fb1aad4ce3_50 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_b5fb1aad4ce3_50 6, check_b5fb1aad4ce3_50 7, check_b5fb1aad4ce3_50 8) = (true, true, false) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第三十七条　违反本条例有下列行为之一的，由城市排水主管部门责令改正；拒不改正或者造成严重后果的，按照下列规定处罚：
（一）餐饮、汽车修理、洗车、建设工程施工等产生油脂或者泥砂的单位,未配建油水分离器或者沉砂池等预处理设施或者配建设施不能正常运行的，处以五万元以下罚款；
（二）排水户拒绝接受排水监测或者提供虚假资料的，处以二万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_36aa82c3d685_37 := ceilingMet 5000000
theorem rule_36aa82c3d685_37 (actual : Nat) : check_36aa82c3d685_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_36aa82c3d685_37 4999999, check_36aa82c3d685_37 5000000, check_36aa82c3d685_37 5000001) = (true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第十三条　禁止以任何名义和形式侵占城市绿地。
不得擅自改变城市绿地性质。确因公共利益需要改变城市绿地性质的，属于一级保护地块的城市绿地，市人民政府应当提前三十日提出调整方案，经市人大常委会审议批准后，依法履行相关审批程序；其他城市绿地经市、县（市）人民政府按照规定程序批准，并按照审批权限分别报市、县（市）人大常委会备案。
对于新建成的符合一级保护地块条件的城市绿地，市人民政府应当及时补充到保护目录中，报市人大常委会审议确定后，向社会公布。
提前量 · 「提前三十日」
-/
def check_89070957948b_13 := leadDifference 30
theorem rule_89070957948b_13 (actual : Nat) : check_89070957948b_13 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_89070957948b_13 29, check_89070957948b_13 30, check_89070957948b_13 31) = (-1, 0, 1) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第十七条　建设项目城市绿化用地面积占建设项目用地总面积的比例，应当符合下列规定：
（一）医院、疗养院、学校、机关团体不低于百分之三十五；
（二）交通枢纽、商业中心不低于百分之二十；
（三）产生有毒、有害气体、粉尘等污染物的单位不低于百分之三十，并设置宽度不少于五十米的防护林带；
（四）新建城市道路红线宽度在五十米以上的，不低于百分之三十；红线宽度在四十米以上至五十米以下的，不低于百分之二十五；红线宽度在四十米以下的，不低于百分之二十；园林景观路绿地率不低于百分之四十。
内河水系新建、改建工程两侧城市绿化用地，规划为防护绿地的，防护林带宽度不少于三十米。
新开发建设和旧城改造建设的居住区绿化用地面积占建设项目用地总面积的比例按照国家有关规定执行。
建设项目城市绿化用地面积占建设项目用地总面积的比例未达到前款规定标准的，建设单位应当按照自然资源和规划主管部门依法确定的地点及范围异地建设所缺面积的绿地，并承担建设费用，由有关主管部门追缴土地出让金等相关费用。
违反本条第一款、第二款、第三款规定的，责令限期改正，并对建设单位按照不足绿地面积数处以所在区域当年基准地价的一倍以上两倍以下罚款。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_89070957948b_17 := scaledBand 1 2
theorem rule_89070957948b_17 (base paid : Nat) :
    check_89070957948b_17 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_89070957948b_17 101 100, check_89070957948b_17 101 101, check_89070957948b_17 101 202, check_89070957948b_17 101 203, check_89070957948b_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第十八条　城市绿化工程的设计和监理，应当由具备相应资质的单位承担。
违反本条前款规定的，责令限期改正，没收违法所得，并对设计或者监理单位处以合同约定价款的一倍以上两倍以下罚款；对建设单位处以设计费或者监理费百分之十以上百分之五十以下罚款。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_89070957948b_18 := scaledBand 1 2
theorem rule_89070957948b_18 (base paid : Nat) :
    check_89070957948b_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_89070957948b_18 101 100, check_89070957948b_18 101 101, check_89070957948b_18 101 202, check_89070957948b_18 101 203, check_89070957948b_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第三十二条　生产绿地的建设应当适应城市绿化发展的需要，生产绿地面积占城市建成区面积的比率应当不低于百分之二。
园林苗圃应当培育适宜本市生长的优质苗木和花草，逐步实现城市绿化苗木花草自给。
比例下限 · 「不低于百分之二」
-/
def check_89070957948b_32 := fractionMin 2 100
theorem rule_89070957948b_32 (total part : Nat) :
    check_89070957948b_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 100 * part = 0 :=
  fraction_min_gap 2 100 total part
example : (check_89070957948b_32 100 1, check_89070957948b_32 100 2, check_89070957948b_32 100 3, check_89070957948b_32 0 0, check_89070957948b_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十四条　临时占用绿地期限不得超过一年。超过一年确需继续占用的，应当在期满前十五个工作日内重新办理审批手续。每次延期时限为六个月，临时占用总期限不得超过两年。
数量上限 · 「不得超过一年」
-/
def check_89070957948b_44 := ceilingMet 1
theorem rule_89070957948b_44 (actual : Nat) : check_89070957948b_44 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_89070957948b_44 0, check_89070957948b_44 1, check_89070957948b_44 2) = (true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十五条　各类管线应当与街路、绿地内的树木保持安全间距，乔木的安全间距为2米，灌木的安全间距为1.5米。因特殊情况，需在安全间距内铺设、维修地下管线的，管线管理单位应当事先告知城市绿化主管部门，并在城市绿化专业人员指导下挖掘。
违反本条前款规定的，责令改正；造成树木损坏的，对管线管理单位处以树木赔偿费一倍以上三倍以下罚款；造成树木死亡的，对管线管理单位处以树木赔偿费三倍以上五倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_89070957948b_45 := scaledBand 1 3
theorem rule_89070957948b_45 (base paid : Nat) :
    check_89070957948b_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_89070957948b_45 101 100, check_89070957948b_45 101 101, check_89070957948b_45 101 303, check_89070957948b_45 101 304, check_89070957948b_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十八条　禁止擅自移植树木。
确因公共利益需要移植树木的，建设单位应当向树木所在地的市、县（市）城市绿化主管部门提出申请，经批准后方可实施移植。树木移植五日前，由审批部门在施工现场进行公示。
同一工程需要移植或者砍伐乔木超过五十株的，由市、县（市）城市绿化主管部门审核后报市人民政府批准。
违反本条第一款规定的，责令改正，并处以树木赔偿费三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_89070957948b_48 := scaledBand 3 5
theorem rule_89070957948b_48 (base paid : Nat) :
    check_89070957948b_48 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_89070957948b_48 101 302, check_89070957948b_48 101 303, check_89070957948b_48 101 505, check_89070957948b_48 101 506, check_89070957948b_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第五十条　违反本条例规定，城市轨道交通经营单位有下列行为之一的，由交通运输主管部门责令改正；逾期未改正的，处以一万元以下罚款。
（一）违反本条例第二十条规定，未设置保护区警示标志的。
（二）违反本条例第二十四条规定，未开展保护区日常巡查和检查或者未建立巡查、检查记录的。
（三）违反本条例第二十六条规定，未按照规定提供服务的。
（四）违反本条例第三十四条第二款规定，未对广告设施、商业网点进行安全检查的。
罚款上限 · 「一万元以下罚款」
-/
def check_8bb90a4ad258_50 := ceilingMet 1000000
theorem rule_8bb90a4ad258_50 (actual : Nat) : check_8bb90a4ad258_50 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_8bb90a4ad258_50 999999, check_8bb90a4ad258_50 1000000, check_8bb90a4ad258_50 1000001) = (true, true, false) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第五十三条　违反本条例第四十条、第四十一条规定的，城市轨道交通经营单位有权予以制止，并由交通运输主管部门责令改正，可以对个人处以五千元以下罚款，对单位处以三万元以下罚款；违反治安管理规定的，由公安机关依法处理。
罚款上限 · 「五千元以下罚款」
-/
def check_8bb90a4ad258_53 := ceilingMet 500000
theorem rule_8bb90a4ad258_53 (actual : Nat) : check_8bb90a4ad258_53 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_8bb90a4ad258_53 499999, check_8bb90a4ad258_53 500000, check_8bb90a4ad258_53 500001) = (true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第三十九条　经批准临时占用城市道路的，占道单位或者个人应当按照批准的位置、面积、结构、期限和用途占用。
临时占用城市道路期限最长为一年。占用期满后需要继续占用的，占道单位或者个人应当在期满前一个月重新办理审批手续。
占用期满后，占道单位或者个人应当及时清理占用现场，恢复城市道路的原状。
数量上限 · 「最长为一年」
-/
def check_764f5b15458f_39 := ceilingMet 1
theorem rule_764f5b15458f_39 (actual : Nat) : check_764f5b15458f_39 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_764f5b15458f_39 0, check_764f5b15458f_39 1, check_764f5b15458f_39 2) = (true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第四十八条　挖掘城市道路应当遵守下列规定：
（一）分段挖掘、分段施工，除经批准的特殊情况外，每段挖掘长度不得超过一百米；
（二）应当先割后挖，确需使用机械挖掘的，经城管部门认定后实施；
（三）挖掘车行道路面宽度不得小于七十厘米；
（四）开挖断面严禁上窄下宽；
（五）道路结构修复时应当满足其使用功能和结构安全。
数量上限 · 「不得超过一百米」
-/
def check_764f5b15458f_48 := ceilingMet 100
theorem rule_764f5b15458f_48 (actual : Nat) : check_764f5b15458f_48 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_764f5b15458f_48 99, check_764f5b15458f_48 100, check_764f5b15458f_48 101) = (true, true, false) := by decide

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文
第十一条　学校应当按照规定保证课间活动时长，不得拖堂、提前上课或者以其他方式挤占课间活动时间。
学校应当每日上下午各安排一次大课间活动，累计时长不少于一小时，并督促学生全员参与。
数量下限 · 「不少于一小时」
-/
def check_a8eb9c3d8121_11 := floorMet 1
theorem rule_a8eb9c3d8121_11 (actual : Nat) : check_a8eb9c3d8121_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a8eb9c3d8121_11 0, check_a8eb9c3d8121_11 1, check_a8eb9c3d8121_11 2) = (false, true, true) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第十条　建设单位在申请领取施工许可证时，应当具备国家和省规定的条件。其中建设资金的落实应当具备下列条件：
（一）已经按照规定交齐工程前期的各项费用；
（二）建设工期超过一年的工程，到位建设资金不少于工程合同价款的30%，建设工期不超过一年的，到位建设资金不少于工程合同价款的50%；
（三）已向施工单位支付不少于工程合同价款25%的预付工程款；
（四）不拖欠已竣工验收合格工程的工程款。
前款（一）、（二）、（三）项规定的资金到位条件，建设单位在申请领取施工许可证时应当提供有关资金到位证明、交费票据、财务收据等文件、票据；前款第（四）项拖欠工程款的确认，按照有关法规规定执行。
数量上限 · 「不超过一年」
-/
def check_8b7cb6ae18ec_10 := ceilingMet 1
theorem rule_8b7cb6ae18ec_10 (actual : Nat) : check_8b7cb6ae18ec_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8b7cb6ae18ec_10 0, check_8b7cb6ae18ec_10 1, check_8b7cb6ae18ec_10 2) = (true, true, false) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第十二条　建筑工程勘察、设计、施工、监理单位不得允许其他单位或者个人以本单位的名义承揽工程。
任何单位和个人不得以其他单位名义承揽工程。
违反本条一款规定的，责令改正，没收违法所得，对勘察、设计单位和工程监理单位处以合同约定的勘察费、设计费和监理酬金1倍以上2倍以下的罚款；对施工单位处以工程合同价款2％以上4％以下的罚款；可以责令停业整顿，建议资质批准机关降低资质等级；情节严重的，建议资质批准机关吊销资质证书。
违反本条二款规定的，予以取缔，没收违法所得，并处以工程合同价款2%以上4%以下的罚款。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_8b7cb6ae18ec_12 := scaledBand 1 2
theorem rule_8b7cb6ae18ec_12 (base paid : Nat) :
    check_8b7cb6ae18ec_12 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8b7cb6ae18ec_12 101 100, check_8b7cb6ae18ec_12 101 101, check_8b7cb6ae18ec_12 101 202, check_8b7cb6ae18ec_12 101 203, check_8b7cb6ae18ec_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文
第二十九条　经认定登记的技术合同，属于职务技术成果的，卖方应当按照本单位规定或者与科技人员约定的奖励、报酬的方式和数额，对完成、转化职务技术成果做出重要贡献的科技人员给予奖励和报酬。未规定、也未与科技人员约定奖励和报酬的方式和数额的，应当从技术交易的净收入中提取不低于百分之七十的比例，对完成、转化职务科技成果做出重要贡献的科技人员给予奖励和报酬。
比例下限 · 「不低于百分之七十」
-/
def check_4bb0702fabce_29 := fractionMin 70 100
theorem rule_4bb0702fabce_29 (total part : Nat) :
    check_4bb0702fabce_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_4bb0702fabce_29 100 69, check_4bb0702fabce_29 100 70, check_4bb0702fabce_29 100 71, check_4bb0702fabce_29 0 0, check_4bb0702fabce_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文
第十三条　校车服务提供者或者配备校车的学校应当配备校车实时监控平台，对校车运行情况进行实时监控并保存监控记录，保存期不少于三十日；涉及安全事故的，保存期不少于三年。校车实时监控平台应当接入政府相关监测平台。
数量下限 · 「不少于三十日」
-/
def check_ed2472ebe6fb_13 := floorMet 30
theorem rule_ed2472ebe6fb_13 (actual : Nat) : check_ed2472ebe6fb_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ed2472ebe6fb_13 29, check_ed2472ebe6fb_13 30, check_ed2472ebe6fb_13 31) = (false, true, true) := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第三十二条　违反本条例规定，未经批准建立公墓、公益性墓地的，由市或者区、县（市）民政部门会同住房和城乡建设、自然资源和规划等有关部门予以取缔，责令恢复原貌，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_1b7ca53c8619_32 := scaledBand 1 3
theorem rule_1b7ca53c8619_32 (base paid : Nat) :
    check_1b7ca53c8619_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1b7ca53c8619_32 101 100, check_1b7ca53c8619_32 101 101, check_1b7ca53c8619_32 101 303, check_1b7ca53c8619_32 101 304, check_1b7ca53c8619_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第三十三条　公益性墓地安葬本乡（镇）村民以外其他人员骨灰、收取经营性费用的，由市或者区、县（市）民政部门责令限期改正,处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_1b7ca53c8619_33 := scaledBand 1 3
theorem rule_1b7ca53c8619_33 (base paid : Nat) :
    check_1b7ca53c8619_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1b7ca53c8619_33 101 100, check_1b7ca53c8619_33 101 101, check_1b7ca53c8619_33 101 303, check_1b7ca53c8619_33 101 304, check_1b7ca53c8619_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第三十四条　违反本条例规定有下列行为之一的，由市或者区、县（市）民政部门会同市场监督管理部门责令停止违法行为，没收全部成品、半成品和违法所得，可以并处违法所得一倍以上三倍以下罚款:
（一）制作、销售冥币和纸人、纸马（牛）等扎糊的封建迷信丧葬用品的;
（二）销售棺木等土葬用品的。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_1b7ca53c8619_34 := scaledBand 1 3
theorem rule_1b7ca53c8619_34 (base paid : Nat) :
    check_1b7ca53c8619_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1b7ca53c8619_34 101 100, check_1b7ca53c8619_34 101 101, check_1b7ca53c8619_34 101 303, check_1b7ca53c8619_34 101 304, check_1b7ca53c8619_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第十一条　电梯的安装、改造、修理单位应当遵守下列规定：
（一）施工时落实安全防护措施，确保施工安全；
（二）如实填写施工相关记录或者报告；
（三）对更换的电梯部件和安全保护装置提供不少于一年的质量保证，并履行保修义务；
（四）不得设置技术障碍，影响电梯正常运行；
（五）不得将安装、改造、修理业务再委托给其他单位；
（六）不得出借、出租电梯安装改造维修资质证书。
电梯使用管理单位经电梯所有权人同意委托其他具有相应许可的单位进行电梯改造的，改造单位应当按照安全技术规范的要求对电梯进行校验和调试，出具质量证明书，更换电梯产品铭牌，在质量证明书、产品铭牌中标明改造单位名称、许可证编号、改造日期等信息，完善相关技术资料，并对改造后电梯的安全性能负责。
电梯修理单位对电梯修理质量负责。
数量下限 · 「不少于一年」
-/
def check_7772e4cc1411_11 := floorMet 1
theorem rule_7772e4cc1411_11 (actual : Nat) : check_7772e4cc1411_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7772e4cc1411_11 0, check_7772e4cc1411_11 1, check_7772e4cc1411_11 2) = (false, true, true) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第四十一条　电梯检验机构接受安全评估委托后，应当组成不少于三人的专家组，按照相关规定和安全技术规范要求，对电梯的安全状况予以评估，并出具安全评估报告。
电梯经安全评估后，电梯所有权人、电梯使用管理单位应当将评估结论在电梯的显著位置公布。
数量下限 · 「不少于三人」
-/
def check_7772e4cc1411_41 := floorMet 3
theorem rule_7772e4cc1411_41 (actual : Nat) : check_7772e4cc1411_41 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_7772e4cc1411_41 2, check_7772e4cc1411_41 3, check_7772e4cc1411_41 4) = (false, true, true) := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第十四条　听证陈述人一般不少于十人，不多于二十人。
数量下限 · 「不少于十人」
-/
def check_38db80434386_14 := floorMet 10
theorem rule_38db80434386_14 (actual : Nat) : check_38db80434386_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_38db80434386_14 9, check_38db80434386_14 10, check_38db80434386_14 11) = (false, true, true) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文
第十六条　违法建设的所有人为违法建设的当事人。
无法确定当事人的，防控查处机关应当在违法建设现场显著位置或者违法建设所在地县级以上公共媒体发布公告，督促当事人接受处理，责令其限期拆除违法建设，告知其逾期不拆除的，防控查处机关将依法实施强制拆除或者没收。公告期限不得少于六十日。
公告期满仍无法确定当事人的，防控查处机关可以在公证机构办理证据保全手续后，向本级人民政府报告，根据人民政府作出的拆除决定依法实施强制拆除；不能拆除的，依法予以没收。
数量下限 · 「不得少于六十日」
-/
def check_348b32b5451e_16 := floorMet 60
theorem rule_348b32b5451e_16 (actual : Nat) : check_348b32b5451e_16 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_348b32b5451e_16 59, check_348b32b5451e_16 60, check_348b32b5451e_16 61) = (false, true, true) := by decide

end LocalLaw.Supplement
