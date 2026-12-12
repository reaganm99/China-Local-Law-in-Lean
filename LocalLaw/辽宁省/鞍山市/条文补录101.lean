import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第三十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f9df89fcc933_34 := moreThanHalf
theorem rule_f9df89fcc933_34 (total yes : Nat) :
    check_f9df89fcc933_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f9df89fcc933_34 6 3, check_f9df89fcc933_34 6 4, check_f9df89fcc933_34 5 3, check_f9df89fcc933_34 5 6, check_f9df89fcc933_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第四十八条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会、立法协商、实地调研等多种形式。
地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群众代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
法制委员会、有关的专门委员会和常务委员会工作机构，应当根据法规草案的内容，将法规草案发送相关领域的市人民代表大会代表、县（市）区人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_f9df89fcc933_48 := floorMet 30
theorem rule_f9df89fcc933_48 (actual : Nat) : check_f9df89fcc933_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f9df89fcc933_48 29, check_f9df89fcc933_48 30, check_f9df89fcc933_48 31) = (false, true, true) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第五十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f9df89fcc933_52 := moreThanHalf
theorem rule_f9df89fcc933_52 (total yes : Nat) :
    check_f9df89fcc933_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f9df89fcc933_52 6 3, check_f9df89fcc933_52 6 4, check_f9df89fcc933_52 5 3, check_f9df89fcc933_52 5 6, check_f9df89fcc933_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第六十二条　常务委员会法制工作机构对提出的地方性法规解释要求进行审查后，认为确有必要的，在征求有关的专门委员会、市人民政府相关部门的意见后，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
地方性法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案的表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f9df89fcc933_62 := moreThanHalf
theorem rule_f9df89fcc933_62 (total yes : Nat) :
    check_f9df89fcc933_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f9df89fcc933_62 6 3, check_f9df89fcc933_62 6 4, check_f9df89fcc933_62 5 3, check_f9df89fcc933_62 5 6, check_f9df89fcc933_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第十条　政府有关部门应当简化市场主体开办程序，除国家法律、法规等另有规定的，自受理市场主体设立申请起到办结，不得超过3个工作日。
政府有关部门应当优化市场主体注销办理流程，精简申请材料、压缩办理时间、降低注销成本。对设立后未开展生产经营活动或者无债权债务的市场主体，按照简易程序办理注销。对有债权债务的市场主体，在债权债务依法解决后及时办理注销。
市、县人民政府应当建立企业破产工作协调机制，依法协调解决企业破产过程中涉及的有关问题。
数量上限 · 「不得超过3个工作日」
-/
def check_0935029951d5_10 := ceilingMet 3
theorem rule_0935029951d5_10 (actual : Nat) : check_0935029951d5_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0935029951d5_10 2, check_0935029951d5_10 3, check_0935029951d5_10 4) = (true, true, false) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第六条　市管委会是全市住房公积金管理的决策机构，履行下列职责：
（一）依据有关法律、法规和政策，结合本市实际，制定和调整本市住房公积金的具体管理措施，并监督实施；
（二）拟订本市住房公积金的统一缴存比例，审核有条件的单位提高缴存比例，批准单位降低住房公积金的缴存比例和缓缴的条件；
（三）确定住房公积金的最高贷款额度；
（四）审议住房公积金贷款呆账、坏账核销的申请；
（五）审批住房公积金归集、使用计划；
（六）审议住房公积金增值收益分配方案；
（七）审批住房公积金归集、使用计划执行情况的报告。
市管委会应当建立健全议事决策制度。每次会议应当有四分之三以上委员参加，决议应当经全体委员三分之二多数通过方为有效。
比例下限 · 「四分之三以上」
-/
def check_ed219cc9e0fa_6 := fractionMin 3 4
theorem rule_ed219cc9e0fa_6 (total part : Nat) :
    check_ed219cc9e0fa_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_ed219cc9e0fa_6 4 2, check_ed219cc9e0fa_6 4 3, check_ed219cc9e0fa_6 4 4, check_ed219cc9e0fa_6 0 0, check_ed219cc9e0fa_6 4 5) =
    (false, true, true, false, false) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文
第二十四条　违反本条例第十七条规定，未经地方铁路产权单位或者使用单位同意或者未签订安全协议，在地方铁路线路安全保护区内建造建筑物、构筑物等设施，取土、挖砂、挖沟、采空作业或者堆放、悬挂物品，或者违反保证铁路安全的国家标准、行业标准和施工安全规范，影响铁路运输安全的，由市交通运输主管部门责令改正，可以处10万元以下的罚款。
地方铁路产权单位或者使用单位未派员对地方铁路线路安全保护区内施工现场进行安全监督的，由市交通运输主管部门责令改正，可以处3万元以下的罚款。
罚款上限 · 「10万元以下的罚款」
-/
def check_cb0a7a86f671_24 := ceilingMet 10000000
theorem rule_cb0a7a86f671_24 (actual : Nat) : check_cb0a7a86f671_24 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_cb0a7a86f671_24 9999999, check_cb0a7a86f671_24 10000000, check_cb0a7a86f671_24 10000001) = (true, true, false) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第三十一条　需要建设单位编制修建性详细规划的建设项目，建设单位应当根据建设地块规划条件（图则）的要求，委托具有相应资质的规划设计单位，编制建设项目修建性详细规划（建设工程设计方案总平面图），报城乡规划主管部门或者省人民政府确定的镇人民政府审定。
审定机关在审定前应当依法在有关政府网站上予以公示，并采取论证会、听证会或者其他方式征求专家和利害关系人的意见。涉及民事相邻关系的建设项目，建设单位应当按照城乡规划主管部门的要求，同时在建设项目现场醒目位置将修建性详细规划（建设工程设计方案总平面图）予以公示。公示的时间不得少于七日。
符合控制性详细规划和规划条件要求的，审定机关应当在受理之日起二十个工作日内出具审定意见；不符合的，应当在受理之日起二十个工作日内书面告知建设单位重新申报并说明理由。
审定意见有效期为一年，期满前三十日内经申请，可由审定机关批准延期一年。审定意见有效期满，建设单位未申请办理建设工程规划许可证或者乡村建设规划许可证，且未依法办理延期手续或者延期未获批准的，自行失效，建设单位应当重新申报。
数量下限 · 「不得少于七日」
-/
def check_57c46b0142f8_31 := floorMet 7
theorem rule_57c46b0142f8_31 (actual : Nat) : check_57c46b0142f8_31 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_57c46b0142f8_31 6, check_57c46b0142f8_31 7, check_57c46b0142f8_31 8) = (false, true, true) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第十八条　在供热期间，供热单位应当实行二十四小时不间断服务，保证安全、稳定、连续供热，并加强巡视检查，对发现的问题和接到的报修应当及时处理，不得擅自停止供热。
采用分散锅炉间歇式供热的，每天锅炉供热运行时间不得少于十六小时。
供热设施发生故障不能正常供热，需要停热八小时以上的，供热单位应当及时通知用户，并立即组织抢修，及时恢复供热，同时报告所在地供热行政主管部门。连续停热超过二十四小时的，供热单位应当自停热之日起至恢复供热之日止，按日向用户退还日标准热费两倍的热费，退还热费总额不超过用户当期交纳的热费。
数量下限 · 「不得少于十六小时」
-/
def check_320040013689_18 := floorMet 16
theorem rule_320040013689_18 (actual : Nat) : check_320040013689_18 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_320040013689_18 15, check_320040013689_18 16, check_320040013689_18 17) = (false, true, true) := by decide

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文
第二十九条　火车站、汽（电）车始末站、停（存）车场、公园、风景区、文化娱乐场所、商业服务场所，各种集贸市场的环境卫生，由直接经营、管理的单位负责。责任单位应设置环卫设施、配备专职清扫人员，实行每日至少一次清扫，全天保洁，垃圾日产日清。无清扫清运能力的，可委托市容和环境卫生行政主管部门有偿清扫、清运。
各种商业摊、亭、棚、点等，由经营者自备清扫工具和垃圾收集容器，随时清扫保洁，保持四周５米范围内环境整洁。
早、夜市场由市场管理部门负责清扫保洁，散市后半小时内清理场地，运走垃圾，恢复原貌。
数量下限 · 「至少一次」
-/
def check_04c0d6be4552_29 := floorMet 1
theorem rule_04c0d6be4552_29 (actual : Nat) : check_04c0d6be4552_29 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_04c0d6be4552_29 0, check_04c0d6be4552_29 1, check_04c0d6be4552_29 2) = (false, true, true) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第三十六条　违反本条例第十七条规定未造成损失的，由房产行政主管部门责令限期改正，并处以3000元以下罚款；造成损失的，由房产行政主管部门责令其赔偿陨失，并处以造成财产损失5倍以下的罚款。
罚款上限 · 「3000元以下罚款」
-/
def check_0b7d940cc60a_36 := ceilingMet 300000
theorem rule_0b7d940cc60a_36 (actual : Nat) : check_0b7d940cc60a_36 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_0b7d940cc60a_36 299999, check_0b7d940cc60a_36 300000, check_0b7d940cc60a_36 300001) = (true, true, false) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第二十一条　路面修复施工，应当遵守城市道路维修养护施工相关技术规范。
修复单位应当在道路修复完成后，及时通知市政管理部门，由市政管理部门会同公安交通管理部门、相关管线单位进行检查验收，并将验收结果告知属地街道办事处。未经验收或者验收不合格的城市道路，不得交付使用。
城市道路质保期至少一年，自交付使用之日起计算。质保期内如出现沉陷、破损、交通标线脱落等问题，修复单位应当及时整改。其质保期自整改完成交付使用之日起重新计算。超过质保期的，由城市道路养护单位负责维修。
数量下限 · 「至少一年」
-/
def check_b94fc1686d07_21 := floorMet 1
theorem rule_b94fc1686d07_21 (actual : Nat) : check_b94fc1686d07_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b94fc1686d07_21 0, check_b94fc1686d07_21 1, check_b94fc1686d07_21 2) = (false, true, true) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第二十八条　违反本条例规定，有下列行为之一，由市政管理部门或者其他有关部门责令限期改正，可以处以2万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）未经批准，擅自挖掘城市道路的；
（二）未按照市政设施类建设施工许可批准的位置、面积、期限挖掘城市道路，或者需要移动位置、扩大挖掘面积、延长挖掘期限，未在批准挖掘期限届满前按照原审批程序办理变更审批手续的；
（三）紧急抢修埋设在城市道路下的管线，不按照规定补办批准手续的；
（四）未在城市道路施工现场设置明显安全警示标志和规范的安全封闭围挡设施的；
（五）挖掘城市道路后，不及时清理现场的。
罚款上限 · 「2万元以下的罚款」
-/
def check_b94fc1686d07_28 := ceilingMet 2000000
theorem rule_b94fc1686d07_28 (actual : Nat) : check_b94fc1686d07_28 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_b94fc1686d07_28 1999999, check_b94fc1686d07_28 2000000, check_b94fc1686d07_28 2000001) = (true, true, false) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第二十九条　未遵守城市道路维修养护施工相关技术规范进行路面修复施工的，由市政管理部门责令停止施工，限期改正，可以并处3万元以下的罚款。
罚款上限 · 「3万元以下的罚款」
-/
def check_b94fc1686d07_29 := ceilingMet 3000000
theorem rule_b94fc1686d07_29 (actual : Nat) : check_b94fc1686d07_29 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b94fc1686d07_29 2999999, check_b94fc1686d07_29 3000000, check_b94fc1686d07_29 3000001) = (true, true, false) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第二十七条　管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气而影响用户用气的，应当将作业时间和影响区域提前48小时通过媒体予以公告，或者书面通知燃气用户，并按时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在90个工作日前向所在地燃气主管部门报告，经批准方可停业、歇业。
燃气经营者无法保障正常供应燃气，严重影响公共利益的，市、县（市）区人民政府应当采取必要措施，保障燃气安全供应。
提前量 · 「提前48小时」
-/
def check_8474f0cee302_27 := leadDifference 48
theorem rule_8474f0cee302_27 (actual : Nat) : check_8474f0cee302_27 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_8474f0cee302_27 47, check_8474f0cee302_27 48, check_8474f0cee302_27 49) = (-1, 0, 1) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第五十七条　违反本条例第四十一条、第四十二条规定，燃气用户及相关单位和个人有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；涉嫌犯罪的，依法移送有关机关处理：
（一）进行危害燃气设施安全的装饰装修活动的；
（二）擅自倾倒燃气气瓶残液的；
（三）改换燃气气瓶检验标志和漆色的。
罚款上限 · 「十万元以下罚款」
-/
def check_8474f0cee302_57 := ceilingMet 10000000
theorem rule_8474f0cee302_57 (actual : Nat) : check_8474f0cee302_57 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_8474f0cee302_57 9999999, check_8474f0cee302_57 10000000, check_8474f0cee302_57 10000001) = (true, true, false) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文
第四十二条　违反本条例第二十八条规定，擅自砍伐、移植城镇树木的，由城市管理行政执法主管部门责令停止违法行为，依法承担赔偿责任，并可以处所砍伐、移植树木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_b6151985deb4_42 := scaledBand 3 5
theorem rule_b6151985deb4_42 (base paid : Nat) :
    check_b6151985deb4_42 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_b6151985deb4_42 101 302, check_b6151985deb4_42 101 303, check_b6151985deb4_42 101 505, check_b6151985deb4_42 101 506, check_b6151985deb4_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文
第二十五条　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染物防治设施的正常使用。
工业企业大气污染防治设施拆除、闲置或者因检修暂停使用的，应当提前十五日书面报告当地生态环境主管部门；因突发故障不能正常使用的，应当采取措施确保排放达标，不能达标的，应当停产，并在二十四小时内向当地生态环境主管部门书面报告。工业企业大气污染物防治设施修复前，不得恢复生产。
提前量 · 「提前十五日」
-/
def check_61235a447140_25 := leadDifference 15
theorem rule_61235a447140_25 (actual : Nat) : check_61235a447140_25 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_61235a447140_25 14, check_61235a447140_25 15, check_61235a447140_25 16) = (-1, 0, 1) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第二十一条　建设工程施工应当遵守下列防尘规定：
（一）施工工地出入口应当公示施工扬尘污染防治措施、负责人、监督管理部门等信息；
（二）施工工地周围应当按照有关规定设置连续、密闭的围挡。市区内的中央商务区、主干路和次干路两侧的施工现场，围挡高度不得低于4米，其他地段的施工现场围挡高度不得低于3米，易对周边环境产生影响及其他特殊情况地块，围挡高度按照实际需要设置；县（市）区域内的施工现场，围挡高度不得低于2.5米；乡（镇）内的施工现场，围挡高度不得低于1.8米；
（三）施工工地地面、车行道路应当进行硬化等降尘处理；
（四）易产生扬尘的土方工程等施工时，应当采取洒水等抑尘措施；
（五）工程渣土等建筑垃圾、建筑土方在四十八小时内未能清运的，应当在施工工地内设置临时堆放场并采取围挡、遮盖等防尘措施；
（六）运输车辆在除泥、冲洗干净后方可驶出施工工地，不得使用空气压缩机等易产生扬尘的设备清理车辆、设备和物料的尘埃；
（七）需使用混凝土的，应当使用预拌混凝土或者进行密闭搅拌并采取相应的扬尘防治措施，禁止现场露天搅拌；
（八）闲置三个月以上的施工工地，应当对其裸露泥地进行临时绿化、铺装或者遮盖；
（九）对工程材料、砂石、土方等易产生扬尘的物料应当密闭处理。在施工工地内堆放的，应当采取覆盖防尘网或者防尘布，定期采取喷洒粉尘抑制剂、洒水等措施；
（十）在建筑物、构筑物上运送散装物料、建筑垃圾和渣土的，应当采用密闭方式清运、装卸，禁止高空抛掷、扬撒。
数量下限 · 「不得低于4米」
-/
def check_d40a66d9fc36_21 := floorMet 4
theorem rule_d40a66d9fc36_21 (actual : Nat) : check_d40a66d9fc36_21 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_d40a66d9fc36_21 3, check_d40a66d9fc36_21 4, check_d40a66d9fc36_21 5) = (false, true, true) := by decide

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文
第十七条　承办单位按照“接诉即办”原则办理诉求事项，应当自接到转交诉求事项之日起，五个工作日内办结；无法在五个工作日内办结的，承办单位应当在办结时限内申请延期，诉求事项办结累计不超过两个月。法律法规对办理时限有明确规定的从其规定。
数量上限 · 「不超过两个月」
-/
def check_91d11344c4e4_17 := ceilingMet 2
theorem rule_91d11344c4e4_17 (actual : Nat) : check_91d11344c4e4_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_91d11344c4e4_17 1, check_91d11344c4e4_17 2, check_91d11344c4e4_17 3) = (true, true, false) := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文
第三十二条　违反本条例规定，有下列行为之一的，由市、县（市）气象主管机构责令改正，给予警告，可以处5万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
（二）广播、电视、报纸、电信、网络等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「5万元以下的罚款」
-/
def check_7edc535ebdf6_32 := ceilingMet 5000000
theorem rule_7edc535ebdf6_32 (actual : Nat) : check_7edc535ebdf6_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_7edc535ebdf6_32 4999999, check_7edc535ebdf6_32 5000000, check_7edc535ebdf6_32 5000001) = (true, true, false) := by decide

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文
第十四条　生产建设项目的水土保持方案服务期不超过十年。
水土保持方案服务期满后，生产建设项目仍需继续运行并造成水土流失的，生产建设单位应当对水土保持方案进行重新编制或者补充、修改，并在方案服务期满三十日前，报原审批机关批准。
自水土保持方案批准之日起超过五年开工建设的，应当重新编制水土保持方案，并报原审批机关批准。
数量上限 · 「不超过十年」
-/
def check_bb56fd22be1f_14 := ceilingMet 10
theorem rule_bb56fd22be1f_14 (actual : Nat) : check_bb56fd22be1f_14 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_bb56fd22be1f_14 9, check_bb56fd22be1f_14 10, check_bb56fd22be1f_14 11) = (true, true, false) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第十八条　业主委员会是业主大会的执行机构，履行业主大会赋予的职责，接受业主大会和业主监督。业主委员会每届任期不超过五年。鼓励业主中符合条件的中国共产党党员参选业主委员会成员。
业主委员会履行下列职责：
（一）执行业主大会的决定和决议，维护业主合法权益；
（二）召集业主大会会议，报告物业管理实施情况、业主委员会履职情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）督促业主按约定支付物业服务费及其他相关费用；
（七）组织和监督专项维修资金的使用和筹集；
（八）制作和保管会议记录、业主共有部分的档案、会计凭证以及账簿、财务报表等有关文件，会议记录应当由参加会议人员签字；
（九）调解业主之间、物业服务企业与业主之间因物业使用、维护和管理产生的纠纷；
（十）紧急情况下需要维修建筑物及其附属设施的，可以依法申请使用专项维修资金；
（十一）业主大会赋予的其他职责。
数量上限 · 「不超过五年」
-/
def check_88c5a80c8c16_18 := ceilingMet 5
theorem rule_88c5a80c8c16_18 (actual : Nat) : check_88c5a80c8c16_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_88c5a80c8c16_18 4, check_88c5a80c8c16_18 5, check_88c5a80c8c16_18 6) = (true, true, false) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第二十一条　业主委员会应当及时向全体业主公开下列信息，公开时间不得少于七日：
（一）业主委员会成员和专职工作人员的姓名、职务、联系方式等信息；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）专项维修资金的交存、使用、增值、结存情况；
（六）物业共有部分的使用和收益情况；
（七）占用业主共有的道路或者其他场地用于停放汽车车位的处分情况；
（八）业主大会和业主委员会工作经费的收支情况；
（九）其他应当向业主公开的情况和资料。
数量下限 · 「不得少于七日」
-/
def check_88c5a80c8c16_21 := floorMet 7
theorem rule_88c5a80c8c16_21 (actual : Nat) : check_88c5a80c8c16_21 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_88c5a80c8c16_21 6, check_88c5a80c8c16_21 7, check_88c5a80c8c16_21 8) = (false, true, true) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第三十二条　物业服务企业应当向业主大会、业主委员会报告下列信息，并在物业管理区域显著位置公示：
（一）物业服务企业的营业执照（执业证照）、投诉电话及物业服务企业和项目负责人的信用信息；
（二）物业服务内容和质量要求，收费项目、标准和方式，合同履行情况；
（三）电梯、消防等具有专业技术要求的设施设备的维修保养单位名称、资质、联系方式、维修保养记录以及安全运行状况；
（四）协调水务部门出具供水二次加压调节水箱清洗记录及水箱水质检测报告；
（五）业主共有部分的经营收益收支情况和建筑物及其附属设施的维修资金使用情况；
（六）物业服务用房使用情况；
（七）按物业服务合同约定，定期向业主公布物业服务资金收支情况；
（八）法律、法规规定和物业服务合同约定其他应当公示的信息。
前款第一项至第四项的事项应当持续公开；其他事项，应当每半年至少公示一次，公示期不少于三十日。
具备条件的，可以同时通过电子信息技术方式向业主公示。
业主对公示内容提出异议的，物业服务企业应当及时答复。
业主对公布的收支明细情况有异议的，物业服务企业或者业主委员会应当予以答复和说明。业主可以要求业主委员会对收支情况组织进行审计。业主委员会应当按照物业服务合同的约定或者业主大会的决定组织进行审计，并向全体业主公布审计结果。
数量下限 · 「不少于三十日」
-/
def check_88c5a80c8c16_32 := floorMet 30
theorem rule_88c5a80c8c16_32 (actual : Nat) : check_88c5a80c8c16_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_88c5a80c8c16_32 29, check_88c5a80c8c16_32 30, check_88c5a80c8c16_32 31) = (false, true, true) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第三十六条　本市建立应急物业服务机制。物业管理区域突发失管状态时，街道办事处、乡镇人民政府应当组织实施应急物业服务或者指定应急物业服务单位，提供垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处、乡镇人民政府应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当组织业主共同决定选聘新物业服务企业，协调新物业服务企业和应急物业服务单位做好交接。
数量上限 · 「不超过六个月」
-/
def check_88c5a80c8c16_36 := ceilingMet 6
theorem rule_88c5a80c8c16_36 (actual : Nat) : check_88c5a80c8c16_36 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_88c5a80c8c16_36 5, check_88c5a80c8c16_36 6, check_88c5a80c8c16_36 7) = (true, true, false) := by decide

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文
第二十九条　违反本条例规定，应当编制矿山地质环境保护与土地复垦方案而未编制的，或者扩大开采规模、变更矿区范围或者开采方式，未重新编制矿山地质环境保护与土地复垦方案并经原审批部门审查并公示的，由自然资源主管部门责令限期改正，并列入矿业权人异常名录或者严重违法名单；逾期不改正的，处3万元以下的罚款，不受理其申请新的采矿许可证或者申请采矿许可证延续、变更、注销。
罚款上限 · 「3万元以下的罚款」
-/
def check_cab53316512f_29 := ceilingMet 3000000
theorem rule_cab53316512f_29 (actual : Nat) : check_cab53316512f_29 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_cab53316512f_29 2999999, check_cab53316512f_29 3000000, check_cab53316512f_29 3000001) = (true, true, false) := by decide

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文
第三十一条　违反本条例规定，未按规定计提矿山地质环境治理恢复基金的，由县级以上自然资源主管部门责令限期计提；逾期不计提的，处3万元以下的罚款。原发证部门不得受理其采矿权延续变更申请。
罚款上限 · 「3万元以下的罚款」
-/
def check_cab53316512f_31 := ceilingMet 3000000
theorem rule_cab53316512f_31 (actual : Nat) : check_cab53316512f_31 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_cab53316512f_31 2999999, check_cab53316512f_31 3000000, check_cab53316512f_31 3000001) = (true, true, false) := by decide

end LocalLaw.Supplement
