import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十条　重点管理区内，个人接收临时寄养犬只，应当符合本条例第十六条第一款规定的条件，且养犬人已经为犬只办理养犬登记。犬只寄养数量不得超过一只，一年内累计寄养时间不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_de02767fde9a_20 := ceilingMet 30
theorem rule_de02767fde9a_20 (actual : Nat) : check_de02767fde9a_20 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_de02767fde9a_20 29, check_de02767fde9a_20 30, check_de02767fde9a_20 31) = (true, true, false) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文
第二十一条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_53d701852949_21 := moreThanHalf
theorem rule_53d701852949_21 (total yes : Nat) :
    check_53d701852949_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53d701852949_21 6 3, check_53d701852949_21 6 4, check_53d701852949_21 5 3, check_53d701852949_21 5 6, check_53d701852949_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文
第三十四条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明及时通过书面或者代表履职服务平台等途径发送市人民代表大会代表，各县（市）、区人民代表大会常务委员会，有关机关、组织、基层立法联系点和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明通过台州人大网向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经常务委员会主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_53d701852949_34 := floorMet 20
theorem rule_53d701852949_34 (actual : Nat) : check_53d701852949_34 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_53d701852949_34 19, check_53d701852949_34 20, check_53d701852949_34 21) = (false, true, true) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文
第三十九条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_53d701852949_39 := moreThanHalf
theorem rule_53d701852949_39 (total yes : Nat) :
    check_53d701852949_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53d701852949_39 6 3, check_53d701852949_39 6 4, check_53d701852949_39 5 3, check_53d701852949_39 5 6, check_53d701852949_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文
第五十七条　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市）、区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
市人民代表大会法制委员会研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由常务委员会公布，及时在台州市人民代表大会常务委员会公报和台州人大网以及《台州日报》上刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_53d701852949_57 := moreThanHalf
theorem rule_53d701852949_57 (total yes : Nat) :
    check_53d701852949_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53d701852949_57 6 3, check_53d701852949_57 6 4, check_53d701852949_57 5 3, check_53d701852949_57 5 6, check_53d701852949_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第四十条　城市轨道交通建设、运营单位应当按照消防管理、应急救援的有关规定，配置消防、防汛、防爆、防毒、报警、救援、疏散照明、逃生、防护监视等器材和设备。
城市轨道交通运营单位应当加强设施设备的日常检查、养护维修和更新改造，并且对城市轨道交通关键设施设备进行长期监测。城市轨道交通车站的公共区域及重点部位的视频监控系统应当与公安机关有关系统连接，视频图像信息保存期限不得少于九十日。
数量下限 · 「不得少于九十日」
-/
def check_b709531ec42e_40 := floorMet 90
theorem rule_b709531ec42e_40 (actual : Nat) : check_b709531ec42e_40 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_b709531ec42e_40 89, check_b709531ec42e_40 90, check_b709531ec42e_40 91) = (false, true, true) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第五十一条　违反本条例第三十六条第一款规定，使用高架线路桥下空间未为日常检查、检测和养护维修预留空间的，由交通运输主管部门责令限期改正，逾期未改正的，可以对个人处五千元以下罚款，对单位处三万元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_b709531ec42e_51 := ceilingMet 500000
theorem rule_b709531ec42e_51 (actual : Nat) : check_b709531ec42e_51 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_b709531ec42e_51 499999, check_b709531ec42e_51 500000, check_b709531ec42e_51 500001) = (true, true, false) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第十三条　居住出租房屋应当具备基本居住功能，并符合建筑、消防等安全要求。消防安全按照《浙江省居住出租房屋消防安全要求》规定执行。
群租房还应当符合下列要求：
（一）建立管理制度，确定管理人员，开展安全巡查，配备手动报警警铃；
（二）公共走道和每个居室设置独立式火灾探测报警器；
（三）疏散通道应当设置应急照明设施；
（四）商品房以外的其他群租房设置电动车统一存放和充电场所，安装充电完成自动断电的插座、装置，配备必要的消防设施、器材，并与其他功能区域采用不燃材料密闭防火分隔；
（五）房屋出入口安装视频监控，并保证其正常运行，采集的视频图像信息保存期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_b2492acd9a8e_13 := floorMet 30
theorem rule_b2492acd9a8e_13 (actual : Nat) : check_b2492acd9a8e_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b2492acd9a8e_13 29, check_b2492acd9a8e_13 30, check_b2492acd9a8e_13 31) = (false, true, true) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第二十九条　物业管理委员会由业主以及街道办事处或者乡（镇）人民政府、物业主管部门、公安派出所、社区居民委员会派员组成，并由街道办事处、乡（镇）人民政府委派的人员担任召集人。
物业管理委员会人数应当为十一人至十五人的单数，其中业主成员应当不少于百分之六十，由业主自荐或者街道办事处、乡（镇）人民政府在业主中推荐产生。物业管理委员会中的业主成员应当符合本条例第十九条第三款的规定。
物业管理委员会应当将组成人员名单在物业管理区域内公告，并通过电子信息技术等方式告知全体业主。业主对物业管理委员会组成人员有异议的，由街道办事处、乡（镇）人民政府协调解决。
比例下限 · 「不少于百分之六十」
-/
def check_2a6797460486_29 := fractionMin 60 100
theorem rule_2a6797460486_29 (total part : Nat) :
    check_2a6797460486_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_2a6797460486_29 100 59, check_2a6797460486_29 100 60, check_2a6797460486_29 100 61, check_2a6797460486_29 0 0, check_2a6797460486_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第三十条　电梯管理责任人应当保持电梯紧急报警装置有效应答。
管理责任人接到电梯乘客被困报警后，应当立即赶赴现场实施救援。
除不可抗力因素外，县级及以上城区的电梯，维护保养单位接到电梯乘客被困的报警后，应当在三十分钟内到达现场并实施救援，其他地区一般不得超过一小时。
数量上限 · 「不得超过一小时」
-/
def check_8fe19cdc3d45_30 := ceilingMet 1
theorem rule_8fe19cdc3d45_30 (actual : Nat) : check_8fe19cdc3d45_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8fe19cdc3d45_30 0, check_8fe19cdc3d45_30 1, check_8fe19cdc3d45_30 2) = (true, true, false) := by decide

end LocalLaw.Supplement
