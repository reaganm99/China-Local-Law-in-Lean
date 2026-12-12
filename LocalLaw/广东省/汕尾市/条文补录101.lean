import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文
第十四条　企业公共信用信息中的失信信息披露期限不得超过五年。披露期限届满后不得再行披露。披露期限自失信行为认定之日起计算；失信行为处于持续状态的，披露期限自失信行为终止之日起计算。
法律、法规和国家对企业公共信用信息公开期限另有规定的，从其规定。
数量上限 · 「不得超过五年」
-/
def check_80f3ed62bca2_14 := ceilingMet 5
theorem rule_80f3ed62bca2_14 (actual : Nat) : check_80f3ed62bca2_14 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_80f3ed62bca2_14 4, check_80f3ed62bca2_14 5, check_80f3ed62bca2_14 6) = (true, true, false) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文
第三十一条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_689b32c685c6_31 := moreThanHalf
theorem rule_689b32c685c6_31 (total yes : Nat) :
    check_689b32c685c6_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_689b32c685c6_31 6 3, check_689b32c685c6_31 6 4, check_689b32c685c6_31 5 3, check_689b32c685c6_31 5 6, check_689b32c685c6_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文
第四十三条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付表决前，主任会议可以决定将个别意见分歧较大的重要条款提请单独表决，并根据单独表决的情况，决定将法规草案表决稿交付表决，或者决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_689b32c685c6_43 := moreThanHalf
theorem rule_689b32c685c6_43 (total yes : Nat) :
    check_689b32c685c6_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_689b32c685c6_43 6 3, check_689b32c685c6_43 6 4, check_689b32c685c6_43 5 3, check_689b32c685c6_43 5 6, check_689b32c685c6_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第十四条　市、城区人民政府应当按照规划要求组织建设品清湖沿岸防护设施、沿岸防护林、沿岸街道（镇）园林和绿地；组织有关部门开展屿仔岛生态环境整治，清理品清湖非法围填海域土石方及湖面垃圾，保持湖面清洁，改善品清湖沿岸景观。
城区人民政府应当有计划推进品清湖渔船避风塘“退塘还湖”工作。
市、城区自然资源、农业农村、林业主管部门按职责保护和修复品清湖水生野生动物的自然产卵场、繁殖场、索饵场、洄游通道，实施渔业资源增殖放流，营造与修复红树林，修复海洋生态系统，维护品清湖海域生物多样性。
单位和个人自行开展规模性水生生物在品清湖增殖放流活动的，应当提前15日向城区农业农村主管部门报告增殖放流的种类、数量、规格、时间和地点等事项，接受监督检查。
提前量 · 「提前15日」
-/
def check_413127287423_14 := leadDifference 15
theorem rule_413127287423_14 (actual : Nat) : check_413127287423_14 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_413127287423_14 14, check_413127287423_14 15, check_413127287423_14 16) = (-1, 0, 1) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第二十八条　违反本条例第十六条规定，由相关主管部门按照下列规定予以处罚：
（一）新建入海排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
（二）非法围海、填海的，由海洋综合执法机构责令退还非法占用的海域，恢复原状，并处非法占用海域期间内海域面积应缴纳的海域使用金十倍以上二十倍以下的罚款。
（三）非法采挖海砂的，由海洋综合执法机构责令改正，依照《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国海域使用管理法》等法律法规的规定予以处罚。构成犯罪的，依法追究刑事责任。
（四）船舶及相关作业向海洋排放不符合规定的船舶压载水，由海事管理机构或者海洋综合执法机构按照职责分工责令改正，处二万元以上十万元以下的罚款。船舶及相关作业向海域排放本条例禁止排放的污染物、废弃物或者其他有害物质，由海事管理机构或者海洋综合执法机构按照职责分工责令改正，处十万元以上五十万元以下的罚款。
（五）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，违反关于禁渔区、禁渔期的规定进行捕捞的，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞或者渔获物中幼鱼超过规定比例的，由海洋综合执法机构依照《中华人民共和国渔业法》等有关规定执行。
（六）以筑池、网箱、浮筏等方式非法占用品清湖海域从事渔业养殖活动的，由海洋综合执法机构责令退还非法占用的海域，恢复原状，没收违法所得，并处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_413127287423_28 := scaledBand 10 20
theorem rule_413127287423_28 (base paid : Nat) :
    check_413127287423_28 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_413127287423_28 101 1009, check_413127287423_28 101 1010, check_413127287423_28 101 2020, check_413127287423_28 101 2021, check_413127287423_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第二十四条　出租房屋床位在十张以上的，出租人、管理人还应当遵守以下规定：
（—）配备管理人员，制定管理制度，开展治安自查和消防安全检查、宣传工作；
（二）安装符合技防标准的出租房屋门禁视频系统；
（三）在出入口、主要通道等公共区域安装使用视频监控设备，留存监控录像资料时长不得低于十五日，且留存期间不得删改或者非法挪作他用；
（四）在出租房屋的显眼位置悬挂和张贴出租房屋治安与消防安全管理的有关规定，并在出租房屋内摆放相关的宣传教育资料；
（五）电气线路的规格应当满足用电设备负荷要求，电线、电缆应当穿金属管、封闭式金属线槽或者绝缘阻燃PVC电工套管保护。严禁私拉乱接电线、超负荷用电；
（六）疏散通道和公共区域应当设置消防应急照明灯，配备灭火器，安装智能火灾探测报警器；
（七）每间居室内应当安装智能火灾探测报警器，配备逃生防毒面具、灭火器、手电筒，并张贴安全疏散示意图。
数量下限 · 「不得低于十五日」
-/
def check_1f7a8b958c6a_24 := floorMet 15
theorem rule_1f7a8b958c6a_24 (actual : Nat) : check_1f7a8b958c6a_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1f7a8b958c6a_24 14, check_1f7a8b958c6a_24 15, check_1f7a8b958c6a_24 16) = (false, true, true) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第十二条　编制山体保护规划，应当采取论证会、听证会等方式广泛听取专家和公众等方面的意见。山体保护规划草案应当予以公告，公告的时间不得少于三十日。
山体保护规划送同级规划委员会审议后报本级人民政府批准并公布实施。
经批准的山体保护规划不得随意修改。依法需要修改的，依照规划编制和审批的程序执行。
数量下限 · 「不得少于三十日」
-/
def check_d1635d5953e7_12 := floorMet 30
theorem rule_d1635d5953e7_12 (actual : Nat) : check_d1635d5953e7_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d1635d5953e7_12 29, check_d1635d5953e7_12 30, check_d1635d5953e7_12 31) = (false, true, true) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第十九条　建设工程土石方施工应当符合下列扬尘污染防治要求：
（一）土石方工程作业时，应当采取遮盖、围挡、洒水等防尘措施，缩短土方裸露时间，当天不能回填或者清运的土方应当进行覆盖；对回填的沟槽应当采取洒水、覆盖等措施，配备固定式、移动式洒水降尘设备，落实洒水、喷雾降尘等措施，确保作业区域全覆盖；
（二）城市建成区土石方工程作业期间，应当在作业区域周边安装视频监控设备，视频监控录像存储时间不少于三十天；有条件的地区应当安装扬尘在线监测设备，并且与主管部门监控系统联网。
数量下限 · 「不少于三十天」
-/
def check_6f3808e8ec6e_19 := floorMet 30
theorem rule_6f3808e8ec6e_19 (actual : Nat) : check_6f3808e8ec6e_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6f3808e8ec6e_19 29, check_6f3808e8ec6e_19 30, check_6f3808e8ec6e_19 31) = (false, true, true) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第十条　市、县级人民政府应当加强水生态环境综合信息平台的建设和管理，各相关部门对水质、水量和水污染等水生态环境方面的监测数据及统计数据应当在信息平台上实时共享并向社会公开。
市生态环境主管部门应当会同市水行政主管部门加强水生态环境质量监测，每月10日前向社会公布上一个月份螺河、黄江等跨行政区域河流交接断面的水质，以及公平水库、龙潭水库、青年水库、南告水库、红花地水库、赤沙水库等水体的水质监测结果。
生态环境主管部门应当每月对主要城镇饮用水水源的取水口水质进行监测。卫生健康主管部门应当每年不少于两次对农村饮用水水源的取水点水质进行监测。
数量下限 · 「不少于两次」
-/
def check_bf13a5c89a4c_10 := floorMet 2
theorem rule_bf13a5c89a4c_10 (actual : Nat) : check_bf13a5c89a4c_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bf13a5c89a4c_10 1, check_bf13a5c89a4c_10 2, check_bf13a5c89a4c_10 3) = (false, true, true) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第十五条　海砂开采海域使用权和海砂采矿权应当根据国家和省有关规定，通过“两权合一”招标拍卖挂牌等市场化方式出让。
海砂开采海域使用权和海砂采矿权出让应当确定同一位置和同一期限。期限一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_6e496d53be81_15 := ceilingMet 3
theorem rule_6e496d53be81_15 (actual : Nat) : check_6e496d53be81_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6e496d53be81_15 2, check_6e496d53be81_15 3, check_6e496d53be81_15 4) = (true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第十九条　海砂开采人应当按照批准的开采总量进行开采。
海砂开采期间，海砂开采人应当建立海砂开采台账记录制度，如实填写海砂开采日志，负责海砂开采量的统计，有关海砂开采记录、日志等材料在海砂开采海域使用权和海砂采矿权到期后保存期不得少于一年，并接受监管部门的检查。
数量下限 · 「不得少于一年」
-/
def check_6e496d53be81_19 := floorMet 1
theorem rule_6e496d53be81_19 (actual : Nat) : check_6e496d53be81_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6e496d53be81_19 0, check_6e496d53be81_19 1, check_6e496d53be81_19 2) = (false, true, true) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第二十条　海砂开采人应当建立海砂运输台账记录制度，如实记录购砂者的名称、地址、运输船舶号、装运时间、海砂数量、卸砂点、联系方式等，并向购砂者按船次发放海砂来源证明单。海砂销售、运输台账和海砂来源证明底单在海砂开采海域使用权和海砂采矿权期限到期后保存期不得少于一年，并接受有关部门的检查。
海砂运输应当持有海砂来源证明单。航运、码头、堆场、搅拌站经营者不得承运、接收无海砂来源证明单的海砂。
市自然资源主管部门应当加强信息系统的建设与管理，方便有关单位查核海砂来源证明单等信息。
数量下限 · 「不得少于一年」
-/
def check_6e496d53be81_20 := floorMet 1
theorem rule_6e496d53be81_20 (actual : Nat) : check_6e496d53be81_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6e496d53be81_20 0, check_6e496d53be81_20 1, check_6e496d53be81_20 2) = (false, true, true) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第三十二条　违反本条例第十九条第二款、第二十一条第一款规定，海砂开采人未建立和执行海砂开采、海砂运输台账记录制度的，由海洋综合执法机构责令限期改正，予以警告，可以并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_6e496d53be81_32 := ceilingMet 2000000
theorem rule_6e496d53be81_32 (actual : Nat) : check_6e496d53be81_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_6e496d53be81_32 1999999, check_6e496d53be81_32 2000000, check_6e496d53be81_32 2000001) = (true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第三十三条　违反本条例第二十一条第一款第三项规定，不报告海砂开采情况或者弄虚作假的，由自然资源主管部门责令改正，予以警告，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_6e496d53be81_33 := ceilingMet 5000000
theorem rule_6e496d53be81_33 (actual : Nat) : check_6e496d53be81_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_6e496d53be81_33 4999999, check_6e496d53be81_33 5000000, check_6e496d53be81_33 5000001) = (true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第二十六条　任何单位和个人在电力线路保护区域内或周围打桩、钻探、开挖、爆破、使用起重机械、升降机械等施工作业，可能危及电力设施及供电安全的，应当取得所在地电力行政主管部门的批准，并提前十个工作日书面通知电力企业，采取安全措施后，方可进行作业。未经批准不得进行施工、爆破作业。
现场施工作业可能造成电力设施危害的，电力设施产权人有权要求有关单位或个人停止施工、进行整改。有关单位或个人拒不停止施工或者整改的，电力设施产权人可以报请电力行政主管部门同意后对作业区域中止供电。
在发生自然灾害、安全事故等紧急情况下，抢修、抢险作业可能危及电力设施安全的，有关单位或个人应当及时告知电力设施产权人，由电力设施产权人到现场进行安全指导监督。
提前量 · 「提前十个工作日」
-/
def check_0a0db946e73b_26 := leadDifference 10
theorem rule_0a0db946e73b_26 (actual : Nat) : check_0a0db946e73b_26 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0a0db946e73b_26 9, check_0a0db946e73b_26 10, check_0a0db946e73b_26 11) = (-1, 0, 1) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第三十六条　电力行政主管部门有权对供电企业和用户进行监督管理，并有权进入现场检查和查阅有关资料。
执法人员实施现场检查时，人数不得少于两人，并应当出示执法证件。被检查的供电企业和用户应当配合，并为执法人员提供必要便利和有关资料。
现场检查确认有破坏电力设施或者危害供用电安全行为的，执法人员应当立即予以制止和依法查处。
数量下限 · 「不得少于两人」
-/
def check_0a0db946e73b_36 := floorMet 2
theorem rule_0a0db946e73b_36 (actual : Nat) : check_0a0db946e73b_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0a0db946e73b_36 1, check_0a0db946e73b_36 2, check_0a0db946e73b_36 3) = (false, true, true) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第三十九条　供电企业中止供电应当按照下列方式和程序通知用户：
（一）因新建、改建、扩建或者计划检修供电设施需要中止供电的，供电企业应当于中止供电前七日在公共场所张贴中止供电通知停电区域、停电线路、停电时间或者在媒体上公告，对重要用户，在公告的同时还应当书面通知；
（二）因供电设施临时检修需要中止供电的，供电企业应当提前二十四小时公告停电区域、停电线路、停电时间，并书面通知重要用户；
（三）行政机关要求供电企业配合行政执法中止供电的，应当书面通知供电企业，明确停电时间、复电时间并提供执法依据，供电企业应当按照规定书面通知用户；
（四）用户违反本条例第三十八条第三项、第四项、第五项、第六项规定违法用电的，供电企业应当书面通知用户；
（五）因电力紧缺需要限电的，供电企业应当根据政府批准的有序用电方案进行停电或者限电，限电序位应当事前公告用户；
（六）因抢修需临时停电的，应当及时通知居民用户和其他用户。
引起中止供电或者限电的原因消除后，供电企业应当及时恢复正常供电。
提前量 · 「提前二十四小时」
-/
def check_0a0db946e73b_39 := leadDifference 24
theorem rule_0a0db946e73b_39 (actual : Nat) : check_0a0db946e73b_39 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_0a0db946e73b_39 23, check_0a0db946e73b_39 24, check_0a0db946e73b_39 25) = (-1, 0, 1) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文
第三十三条　违反本条例第十三条第三款规定，涂划、损毁或者擅自移动、拆除红色资源保护单位标志的，由县级以上文化行政主管部门责令恢复原状或者采取其他补救措施，可以处两百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款上限 · 「两百元以下罚款」
-/
def check_af3e5da15d36_33 := ceilingMet 20000
theorem rule_af3e5da15d36_33 (actual : Nat) : check_af3e5da15d36_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_af3e5da15d36_33 19999, check_af3e5da15d36_33 20000, check_af3e5da15d36_33 20001) = (true, true, false) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文
第三十四条　违反本条例第十七条第一项规定，在红色资源上刻划、涂污的，由县级以上文化行政主管部门责令恢复原状或者采取其他补救措施，可以处两百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第十七条第二、三、四项规定的，由有关行政主管部门依照各自职责分工，依法给予行政处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「两百元以下罚款」
-/
def check_af3e5da15d36_34 := ceilingMet 20000
theorem rule_af3e5da15d36_34 (actual : Nat) : check_af3e5da15d36_34 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_af3e5da15d36_34 19999, check_af3e5da15d36_34 20000, check_af3e5da15d36_34 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
