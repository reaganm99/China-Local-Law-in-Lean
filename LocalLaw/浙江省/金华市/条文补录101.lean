import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第十四条　传统村落保护发展规划应当报县（市、区）人民政府批准，国家或者省另有规定的除外。
传统村落保护发展规划报送审批前，应当经村民会议或者村民代表会议讨论同意，征求有关部门、专家的意见，并报县（市、区）传统村落保护主管部门进行技术审查。乡（镇）人民政府、街道办事处应当将保护发展规划草案予以公示，公示时间不少于十日。
传统村落名录公布后、保护发展规划批准前，应当妥善处理影响传统村落整体风貌的建设活动。
数量下限 · 「不少于十日」
-/
def check_caf39de3900f_14 := floorMet 10
theorem rule_caf39de3900f_14 (actual : Nat) : check_caf39de3900f_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_caf39de3900f_14 9, check_caf39de3900f_14 10, check_caf39de3900f_14 11) = (false, true, true) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第二十四条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9b09218cc756_24 := moreThanHalf
theorem rule_9b09218cc756_24 (total yes : Nat) :
    check_9b09218cc756_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b09218cc756_24 6 3, check_9b09218cc756_24 6 4, check_9b09218cc756_24 5 3, check_9b09218cc756_24 5 6, check_9b09218cc756_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过金华人大网等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_9b09218cc756_38 := floorMet 20
theorem rule_9b09218cc756_38 (actual : Nat) : check_9b09218cc756_38 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_9b09218cc756_38 19, check_9b09218cc756_38 20, check_9b09218cc756_38 21) = (false, true, true) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第四十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请本次常务委员会会议或者下次常务委员会会议表决。
经常务委员会会议一次审议就交付表决的地方性法规案，由法制委员会根据常务委员会组成人员的审议意见和各方面的意见对地方性法规草案进行修改，提出地方性法规草案表决稿，由主任会议提请本次常务委员会会议或者下次常务委员会会议表决。
表决前，由法制委员会向常务委员会全体会议作地方性法规草案修改情况的说明，并将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
地方性法规草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9b09218cc756_42 := moreThanHalf
theorem rule_9b09218cc756_42 (total yes : Nat) :
    check_9b09218cc756_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b09218cc756_42 6 3, check_9b09218cc756_42 6 4, check_9b09218cc756_42 5 3, check_9b09218cc756_42 5 6, check_9b09218cc756_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第五十六条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会予以公布。
过半数 · 「过半数」
-/
def check_9b09218cc756_56 := moreThanHalf
theorem rule_9b09218cc756_56 (total yes : Nat) :
    check_9b09218cc756_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b09218cc756_56 6 3, check_9b09218cc756_56 6 4, check_9b09218cc756_56 5 3, check_9b09218cc756_56 5 6, check_9b09218cc756_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第十八条　单位和个人应当自觉维护城市市容和环境卫生，禁止下列行为：
（一）将室内、门前或者责任区内的垃圾扫入道路或者他人责任区；
（二）向花坛、绿化带、窨井扫入或者倾倒垃圾等废弃物；
（三）在街道、广场等公共场所屠宰家禽家畜，加工肉类或者水产品；
（四）其他影响城市市容和环境卫生的行为。
违反前款第一项或者第二项规定之一的，处二百元以下的罚款。违反前款第三项规定的，处五百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_51bfe6fd98bd_18 := ceilingMet 20000
theorem rule_51bfe6fd98bd_18 (actual : Nat) : check_51bfe6fd98bd_18 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_51bfe6fd98bd_18 19999, check_51bfe6fd98bd_18 20000, check_51bfe6fd98bd_18 20001) = (true, true, false) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第二十一条　对有合理餐饮、农产品、日用品服务等需求但缺少经营场所的区域，市、县（市、区）、镇（乡）人民政府可以在特定路段、时段准许临时经营。临时经营应当遵守下列规定：
（一）按照规定的场所、时段、种类经营；
（二）非营业时间应当将经营用具搬离或者按规定整理收纳；
（三）自备垃圾分类收集容器，保持摊架、摊棚和地面清洁；
（四）不得妨碍交通、产生噪音；
（五）不得损坏市政公用设施或者其他设备；
（六）法律、法规规定的其他义务。
从事食品经营的，应当随摊摆放或者悬挂健康证和许可证。
违反第一款第一项规定的，责令改正；拒不改正的，可以处五十元以下的罚款。违反第一款第二项、第三项规定的，责令改正；拒不改正的，处二百元以下的罚款。违反第一款第四项至第六项规定的，由有关主管部门依照相关法律、法规的规定进行处罚。
罚款上限 · 「五十元以下的罚款」
-/
def check_51bfe6fd98bd_21 := ceilingMet 5000
theorem rule_51bfe6fd98bd_21 (actual : Nat) : check_51bfe6fd98bd_21 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_51bfe6fd98bd_21 4999, check_51bfe6fd98bd_21 5000, check_51bfe6fd98bd_21 5001) = (true, true, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十七条　违反本条例第二十三条、第二十四条规定，违法占用城市绿化规划用地、已建绿地或者临时占用城市绿化规划用地、已建绿地超过批准（承诺）期限的，依法由综合行政执法部门责令限期退还、恢复原状；造成损失的，处所占绿化用地面积的绿化补偿费的一倍以上三倍以下的罚款。
违反本条例第二十五条第一款规定，违法占用、拆除按照规定已折算为绿地面积的立体绿化及设施的，依法由综合行政执法部门责令停止违法行为，限期恢复原状，依照前款规定予以处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_76c62f684cd1_37 := scaledBand 1 3
theorem rule_76c62f684cd1_37 (base paid : Nat) :
    check_76c62f684cd1_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_76c62f684cd1_37 101 100, check_76c62f684cd1_37 101 101, check_76c62f684cd1_37 101 303, check_76c62f684cd1_37 101 304, check_76c62f684cd1_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十八条　违反本条例第二十八条第一款规定，擅自砍伐城市树木的，依法由综合行政执法部门责令停止违法行为，限期在原地或者异地补种砍伐株数三倍的树木，可以处树木价值三倍以上五倍以下罚款。
违反本条例第二十八条第三款规定，未按照规定补植树木或者采取其他补救措施的，依法由综合行政执法部门责令限期改正，可以处树木价值一倍以上二倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_76c62f684cd1_38 := scaledBand 3 5
theorem rule_76c62f684cd1_38 (base paid : Nat) :
    check_76c62f684cd1_38 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_76c62f684cd1_38 101 302, check_76c62f684cd1_38 101 303, check_76c62f684cd1_38 101 505, check_76c62f684cd1_38 101 506, check_76c62f684cd1_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第三十二条　违反本条例第九条第六项规定，在学校周边、城市道路、广场等公共场所散发商业性传单、卡片等广告宣传品的，由综合行政执法部门责令改正，可以处五十元以下罚款；拒不改正的，处二百元罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_801df106f9dd_32 := ceilingMet 5000
theorem rule_801df106f9dd_32 (actual : Nat) : check_801df106f9dd_32 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_801df106f9dd_32 4999, check_801df106f9dd_32 5000, check_801df106f9dd_32 5001) = (true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第十五条　业主委员会委员、候补委员候选人通过下列渠道推荐：
（一）业主自荐或者十人以上业主联名推荐；
（二）居（村）民委员会推荐；
（三）法律、法规规定的其他渠道推荐。
业主大会筹备组应当根据业主委员会委员、候补委员候选人产生办法，从按照前款渠道推荐的人员中，提出首届业主委员会委员、候补委员候选人名单。
业主委员会换届选举时，由本届业主委员会根据业主委员会委员、候补委员候选人产生办法，从按照本条第一款规定渠道推荐的人员中，提出下届业主委员会委员、候补委员候选人名单。
业主委员会委员、候补委员候选人名单应当予以公示，公示时间不少于七日。业主对候选人名单有异议的，由筹备组或者本届业主委员会协调解决。
数量下限 · 「不少于七日」
-/
def check_9d30557dfcb1_15 := floorMet 7
theorem rule_9d30557dfcb1_15 (actual : Nat) : check_9d30557dfcb1_15 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_9d30557dfcb1_15 6, check_9d30557dfcb1_15 7, check_9d30557dfcb1_15 8) = (false, true, true) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第十三条　电梯管理责任人是电梯安全使用管理的责任主体，应当对电梯日常使用安全负责，履行下列义务：
（一）建立电梯安全运行管理制度；
（二）依法建立电梯安全管理组织或者配备电梯安全管理人员；制定电梯事故应急预案，有条件的定期组织演练；
（三）在轿厢内、出入口或者其他显著位置公布电梯维护保养信息、检验信息和救援报警电话；
（四）保证电梯紧急报警装置和紧急呼救系统能够正常使用；
（五）协助做好电梯的改造、修理、维护保养和检验、检测工作；
（六）建立并长期保存真实、完整的电梯安全技术档案，管理责任人变更时将电梯安全技术档案完整移交给变更后的电梯管理责任人；
（七）对因故障、检修等原因暂停使用的电梯，在电梯出入口设置停用标识，并采取避免电梯乘用的安全措施；
（八）对运载装修材料、装修垃圾以及容易造成电梯损坏的家具、家用电器等物品的，采取有效的安全防护技术措施或者安排人员进行现场管理；
（九）对公众聚集场所和住宅小区所使用的电梯实施实时监控，监控数据保存不少于一个月；
（十）对公众聚集场所使用的电梯和使用年限超过十年的电梯，根据日常运行的实际需要，与维护保养单位约定增加维护保养频次和维护保养项目；
（十一）法律、法规规定的其他安全管理义务。
自行管理的电梯，管理责任人可以将前款所列义务中的一项或者多项委托他人管理，受托人对受托事项履行安全管理义务。
数量下限 · 「不少于一个月」
-/
def check_d935fa7b2b65_13 := floorMet 1
theorem rule_d935fa7b2b65_13 (actual : Nat) : check_d935fa7b2b65_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d935fa7b2b65_13 0, check_d935fa7b2b65_13 1, check_d935fa7b2b65_13 2) = (false, true, true) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第十七条　电梯维护保养单位应当对维护保养质量负责，履行以下义务：
（一）接受维护保养委托后，不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包；
（二）定期对电梯进行清洁、润滑、调整和检查等维护保养工作，并经安全管理人员签字确认；在电梯的显著位置载明近期电梯维护保养记录；
（三）建立日常维护保养以及自行检查情况档案，记录的内容至少保存四年；
（四）对本单位电梯作业人员每年至少组织一次安全教育和技能培训，教育培训记录保存不少于四年；
（五）对日常维护保养中发现电梯不符合安全技术规范、存在事故隐患的，书面告知电梯管理责任人，并提出整改建议意见;存在严重事故隐患的，同时向特种设备安全监督管理部门报告；
（六）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度；接到电梯困人故障或者事故报告后，在规定时间内抵达现场，并实施救援；
（七）在本市首次开展维护保养业务时，将维护保养单位名称、人员情况和联系方式等信息报告市特种设备安全监督管理部门；相关信息发生变更的，及时报告市特种设备安全监督管理部门；
（八）其他与电梯维护保养相关的职责与义务。
鼓励维护保养单位采用现代信息管理技术对电梯维护保养行为和维护保养质量实施监控。
数量下限 · 「不少于四年」
-/
def check_d935fa7b2b65_17 := floorMet 4
theorem rule_d935fa7b2b65_17 (actual : Nat) : check_d935fa7b2b65_17 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_d935fa7b2b65_17 3, check_d935fa7b2b65_17 4, check_d935fa7b2b65_17 5) = (false, true, true) := by decide

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文
第十条　市、县（市、区）人民政府建立红色资源名录制度，对红色资源实行分级分类保护。
红色资源名录应当载明红色资源的名称、类型、保护等级、产权归属、历史价值、文化内涵、保护责任人等内容；对不可移动红色资源，应当载明地理坐标等信息。
文化和旅游主管部门应当会同党史研究、档案、退役军人事务、住房和城乡建设等部门和机构定期开展或者依申请开展红色资源调查，组织专家评审，提出列入红色资源名录的建议名单。建议名单应当征求红色资源所有权人、其他利害关系人意见，并向社会公示，公示时间不得少于十五日。建议名单经红色资源保护利用联席会议研究通过后，由文化和旅游主管部门报本级人民政府审定，向社会公布。
红色资源认定和分级分类保护办法由市文化和旅游主管部门提出，经市红色资源保护利用联席会议审核，报市人民政府批准。
数量下限 · 「不得少于十五日」
-/
def check_c75a32c3a4b7_10 := floorMet 15
theorem rule_c75a32c3a4b7_10 (actual : Nat) : check_c75a32c3a4b7_10 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c75a32c3a4b7_10 14, check_c75a32c3a4b7_10 15, check_c75a32c3a4b7_10 16) = (false, true, true) := by decide

end LocalLaw.Supplement
