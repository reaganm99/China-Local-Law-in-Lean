import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文
第三十三条　市、县（市、区）人民政府应当完善涉及市场主体政策措施的督促落实机制。与市场主体生产经营活动密切相关的政策措施实施满两年的，制定机关或者主要实施机关应当对政策执行情况进行评估，并根据评估情况进行调整。
行政规范性文件和政策措施应当保持连续性和相对稳定性，非因法定事由、非经法定程序，禁止随意撤销、撤回或者变更。因形势变化或者公共利益需要调整的，应当设置不少于三十日的适应期，为市场主体预留必要的适应调整时间，涉及国家安全和公布后不立即施行将有碍施行的除外。
数量下限 · 「不少于三十日」
-/
def check_a219ed69cdee_33 := floorMet 30
theorem rule_a219ed69cdee_33 (actual : Nat) : check_a219ed69cdee_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a219ed69cdee_33 29, check_a219ed69cdee_33 30, check_a219ed69cdee_33 31) = (false, true, true) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第二十三条　采暖期内，供热企业应当按照有关标准和规范的规定以及供用热合同的约定，按时连续稳定供热，不得擅自中断或者停止供热。
因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日通知用户；因突发事件不能正常供热的，供热企业应当立即组织抢修，及时报告供热主管部门，并通知受影响区域的用户。连续停止供热二十四小时以上的，供热企业应当退还停止供热期间的热费；实行分户用热计量的，应当向用户退还停止供热期间的基本热费。
提前量 · 「提前二日」
-/
def check_b895a1a5951d_23 := leadDifference 2
theorem rule_b895a1a5951d_23 (actual : Nat) : check_b895a1a5951d_23 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_b895a1a5951d_23 1, check_b895a1a5951d_23 2, check_b895a1a5951d_23 3) = (-1, 0, 1) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_644c50a64345_25 := moreThanHalf
theorem rule_644c50a64345_25 (total yes : Nat) :
    check_644c50a64345_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_644c50a64345_25 6 3, check_644c50a64345_25 6 4, check_644c50a64345_25 5 3, check_644c50a64345_25 5 6, check_644c50a64345_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文
第四十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员，并由法制委员会在常务委员会全体会议上作修改情况的说明。常务委员会组成人员未提出实质性修改意见的，可以由常务委员会全体会议主持人作出说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_644c50a64345_41 := moreThanHalf
theorem rule_644c50a64345_41 (total yes : Nat) :
    check_644c50a64345_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_644c50a64345_41 6 3, check_644c50a64345_41 6 4, check_644c50a64345_41 5 3, check_644c50a64345_41 5 6, check_644c50a64345_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文
第四十九条　市人民代表大会常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_644c50a64345_49 := moreThanHalf
theorem rule_644c50a64345_49 (total yes : Nat) :
    check_644c50a64345_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_644c50a64345_49 6 3, check_644c50a64345_49 6 4, check_644c50a64345_49 5 3, check_644c50a64345_49 5 6, check_644c50a64345_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第十五条　城市绿地的规划和设计应当符合国家、省有关标准和规范。新建、改建、扩建工程项目应当按照规定的标准规划、建设城市绿地。建设项目绿地面积应当符合下列标准：
（一）新建居住区绿地率不低于百分之三十，旧城改造居住区绿地率不低于百分之二十五；
（二）城市风貌保护区内绿地率不低于百分之四十；
（三）学校、医院、养老机构、机关团体、公共文化设施、科研设计等单位的绿地率不低于百分之三十五；
（四）交通枢纽、商业中心等绿地率不低于百分之二十；
（五）新建园林景观路绿地率不低于百分之四十；道路红线宽度大于五十米的，不低于百分之三十；红线宽度在四十米至五十米的，不低于百分之二十五；红线宽度小于四十米的，不低于百分之二十；
（六）其他建设项目用地的绿地面积应当符合国家相关规定。
法律法规和国家、省对绿地指标另有规定的，从其规定。
比例下限 · 「不低于百分之三十五」
-/
def check_4dd4e4997210_15 := fractionMin 35 100
theorem rule_4dd4e4997210_15 (total part : Nat) :
    check_4dd4e4997210_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_4dd4e4997210_15 100 34, check_4dd4e4997210_15 100 35, check_4dd4e4997210_15 100 36, check_4dd4e4997210_15 0 0, check_4dd4e4997210_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第十条　排放大气污染物的单位和其他生产经营者，应当保持大气污染物防治设施的正常使用。
工业企业大气污染物防治设施拆除、闲置或者因检修暂停使用的，应当提前五个工作日书面报告当地生态环境主管部门；因突发故障不能正常使用的，应当采取措施确保排放达标。
提前量 · 「提前五个工作日」
-/
def check_141d49870ee7_10 := leadDifference 5
theorem rule_141d49870ee7_10 (actual : Nat) : check_141d49870ee7_10 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_141d49870ee7_10 4, check_141d49870ee7_10 5, check_141d49870ee7_10 6) = (-1, 0, 1) := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十三条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）着装整洁得体，言行举止文明；
（二）等候服务依次排队，有序礼让，遵守“一米线”等文明引导标识；
（三）乘坐电梯先下后上，上下楼梯靠右侧通行；
（四）娱乐、健身时合理使用场地、设施、设备，避免干扰他人；
（五）在公共场所和公共交通工具内控制手机及其他电子设备音量；
（六）城市管理区内携犬出行牵领犬只的绳（链）不超过两米；
（七）城市管理区内不饲养列入危险犬只名录的犬只；
（八）其他维护公共场所秩序的文明行为规范。
前款第七项规定的危险犬只名录由市农业农村主管部门会同同级公安机关确定，并向社会公布。
数量上限 · 「不超过两米」
-/
def check_13f2540452ed_13 := ceilingMet 2
theorem rule_13f2540452ed_13 (actual : Nat) : check_13f2540452ed_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_13f2540452ed_13 1, check_13f2540452ed_13 2, check_13f2540452ed_13 3) = (true, true, false) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第三十四条　违反本条例规定，损毁、擅自移动保护标志和保护界桩，未造成严重后果的，由公安机关或者文化和旅游部门责令恢复原状，给予警告，可以并处二百元以下罚款；造成严重后果的，依法承担民事责任和行政责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_5ff8c5397f83_34 := ceilingMet 20000
theorem rule_5ff8c5397f83_34 (actual : Nat) : check_5ff8c5397f83_34 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_5ff8c5397f83_34 19999, check_5ff8c5397f83_34 20000, check_5ff8c5397f83_34 20001) = (true, true, false) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第三十八条　违反本条例规定，拒不配合或者妨碍文物执法人员监督检查的，处警告或者二百元以下罚款；情节严重的，处五日以上十日以下拘留，可以并处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_5ff8c5397f83_38 := ceilingMet 50000
theorem rule_5ff8c5397f83_38 (actual : Nat) : check_5ff8c5397f83_38 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_5ff8c5397f83_38 49999, check_5ff8c5397f83_38 50000, check_5ff8c5397f83_38 50001) = (true, true, false) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文
第三十七条　消防安全重点单位应当设置使用消防物联网监测设备，监控信息应当实时传输至市级消防大数据应用平台。
鼓励消防安全重点单位以外的其他单位应用大数据、物联网等技术，采用消防物联网监测、电气火灾监测、视频分析预警等措施，推进消防安全管理信息化建设。
消防控制室应当实行二十四小时值班制度，每班不少于两人；与消防大数据应用平台联网并实现控制功能，符合相关标准要求的，每班不少于一人。
消防物联网监测设备应当参照消防设施要求进行管理，确保完好有效。
数量下限 · 「不少于两人」
-/
def check_7e65bc0b89c6_37 := floorMet 2
theorem rule_7e65bc0b89c6_37 (actual : Nat) : check_7e65bc0b89c6_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7e65bc0b89c6_37 1, check_7e65bc0b89c6_37 2, check_7e65bc0b89c6_37 3) = (false, true, true) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十二条　业主大会会议可以采用集体讨论、书面征求意见或者通过信息化手段等形式召开。凡书面投票表决的，表决意见由业主本人签字；业主委托其他业主签字的，应当出具书面授权委托书，每一业主接受的委托不得超过三人。采用互联网方式表决的，应当通过市住房和城乡建设主管部门建立的电子投票系统进行。
业主大会会议召开十五日前，业主委员会应当通知全体业主，将会议议题及其具体内容、时间、地点、方式等在物业服务区域内显著位置公示，并同时告知居民委员会，居民委员会应当派代表列席会议。
业主委员会未按照规定召集业主大会会议的，业主可以请求物业所在地街道办事处、镇人民政府责令限期召集；逾期仍未召集的，由物业所在地街道办事处、镇人民政府组织召集。
数量上限 · 「不得超过三人」
-/
def check_979647aa11db_32 := ceilingMet 3
theorem rule_979647aa11db_32 (actual : Nat) : check_979647aa11db_32 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_979647aa11db_32 2, check_979647aa11db_32 3, check_979647aa11db_32 4) = (true, true, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十七条　业主委员会应当按照业主大会议事规则的规定定期召开会议，经三分之一以上业主委员会成员提议，业主委员会应当召开临时会议。
业主委员会会议由主任或者执行成员负责召集，有三分之二以上成员出席方可召开，业主委员会成员不得委托他人出席会议，作出决定时应当经全体成员过半数签字同意。候补成员可以列席业主委员会会议，但不具有表决权。
业主委员会应当在会议召开五日前将会议议题告知居民委员会，并听取意见和建议。居民委员会可以根据情况派代表参加。
业主委员会主任、执行成员无正当理由不召集业主委员会会议的，业主委员会其他成员或者业主可以申请物业所在地居民委员会或者街道办事处、镇人民政府督促限期召集；逾期仍未召集的，由物业所在地居民委员会或者街道办事处、镇人民政府组织召集。
过半数 · 「过半数」
-/
def check_979647aa11db_37 := moreThanHalf
theorem rule_979647aa11db_37 (total yes : Nat) :
    check_979647aa11db_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_979647aa11db_37 6 3, check_979647aa11db_37 6 4, check_979647aa11db_37 5 3, check_979647aa11db_37 5 6, check_979647aa11db_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十八条　业主委员会每届任期不超过五年，具体由业主大会议事规则明确。
任期内，业主委员会成员经递补人数仍不足总数的三分之二，或者业主委员会拒不依法履行职责损害业主权益的，街道办事处、镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
数量上限 · 「不超过五年」
-/
def check_979647aa11db_38 := ceilingMet 5
theorem rule_979647aa11db_38 (actual : Nat) : check_979647aa11db_38 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_979647aa11db_38 4, check_979647aa11db_38 5, check_979647aa11db_38 6) = (true, true, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第五十一条　物业服务区域发生失管状况时，街道办事处、镇人民政府应当组织召开物业联席会议，确定应急物业服务人，提供供电、供水、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处、镇人民政府应当将服务内容、期限、费用等相关事项在物业服务区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、镇人民政府应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_979647aa11db_51 := ceilingMet 6
theorem rule_979647aa11db_51 (actual : Nat) : check_979647aa11db_51 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_979647aa11db_51 5, check_979647aa11db_51 6, check_979647aa11db_51 7) = (true, true, false) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第十七条　电梯使用单位是电梯使用安全的责任主体，应当履行下列义务：
（一）建立电梯安全管理制度，配备电梯安全管理人员，按照有关规定管理电梯钥匙，保证电梯紧急报警装置有效使用，并保持与值班人员通讯畅通；
（二）制定电梯事故应急专项预案，并定期进行应急演练；
（三）在电梯显著位置张贴电梯使用、维护保养标识，电梯检验、安全警示等标志；
（四）对电梯使用情况进行日常检查，及时发现和处置存在的事故隐患，及时制止不安全乘用电梯行为；
（五）电梯发生故障或者发现影响电梯安全运行的事故隐患时，立即停止使用，在电梯口的显著位置设置停用标志，及时组织检修；
（六）发生乘客被困故障时，通知电梯维护保养单位，对被困乘客实施应急救援；
（七）电梯发生事故时，按照预案组织抢救，并及时向事故发生地特种设备安全监督管理部门和有关部门报告；
（八）电梯停止运行时，及时检查电梯轿厢，防止电梯轿厢内滞留乘客；
（九）对已经停用的电梯，应当在显著位置设置停用标志，落实必要的防护措施，防止违规使用；
（十）对运载家具、家用电器等容易造成电梯损坏的，采取有效的安全防护措施或者安排人员进行现场管理；
（十一）配置实时监控系统的电梯，监控数据保存不少于一个月；
（十二）法律法规以及安全技术规范规定的其他义务。
数量下限 · 「不少于一个月」
-/
def check_fc4a37c559f5_17 := floorMet 1
theorem rule_fc4a37c559f5_17 (actual : Nat) : check_fc4a37c559f5_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fc4a37c559f5_17 0, check_fc4a37c559f5_17 1, check_fc4a37c559f5_17 2) = (false, true, true) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第二十三条　电梯维护保养单位应当履行下列义务：
（一）至少每十五日对电梯进行一次清洁、润滑、调整和检查等维护保养工作，真实记录维护保养情况，并经电梯使用单位安全管理人员签字确认；
（二）维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
（三）发现事故隐患及时告知电梯使用单位，发现严重事故隐患及时报告所在地特种设备安全监督管理部门；
（四）在电梯的显著位置载明近期电梯维护保养信息；
（五）建立维护保养档案，档案保存不少于四年；
（六）制定应急措施和救援预案，针对维护保养的不同类别电梯，每半年至少开展一次应急演练；
（七）公布二十四小时值班电话，接到电梯困人故障或者事故报告后，在三十分钟内赶到现场实施应急救援；
（八）每年至少组织一次对本单位电梯作业人员的安全教育和技能培训，教育培训记录保存不少于二年；
（九）法律法规以及安全技术规范规定的其他义务。
数量下限 · 「不少于四年」
-/
def check_fc4a37c559f5_23 := floorMet 4
theorem rule_fc4a37c559f5_23 (actual : Nat) : check_fc4a37c559f5_23 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_fc4a37c559f5_23 3, check_fc4a37c559f5_23 4, check_fc4a37c559f5_23 5) = (false, true, true) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第三十一条　非经营性道路停车泊位停放机动车，不得超过限时停车标志、标线标明的时间。尚未设置限时停车标志、标线的非经营性道路停车泊位上，机动车持续停放时间不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_3b38080ff161_31 := ceilingMet 24
theorem rule_3b38080ff161_31 (actual : Nat) : check_3b38080ff161_31 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_3b38080ff161_31 23, check_3b38080ff161_31 24, check_3b38080ff161_31 25) = (true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第四十八条　机动车行驶时，驾驶人、乘坐人员应当按照规定使用安全带。
从事营运的机动车驾驶人应当督促乘坐人员按照规定使用安全带。
学龄前儿童乘坐小型汽车的，应当在后排座位设置的符合国家标准的儿童安全座椅上乘坐或者由驾驶人以外的成年人看护，并在后排乘坐。
驾驶人不得安排未满十二周岁的未成年人乘坐副驾驶座位。
未满周岁 · 「未满十二周岁」
-/
def check_3b38080ff161_48 := younger 12
theorem rule_3b38080ff161_48 (actual : Nat) : check_3b38080ff161_48 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_3b38080ff161_48 11, check_3b38080ff161_48 12, check_3b38080ff161_48 13) = (true, false, false) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十五条　违反本条例规定，在重点保护区域内公共场所露天使用液化气罐的，由青州市综合行政执法主管部门责令改正，给予警告;拒不改正的，对个人可以处五百元以下罚款，对单位可以处五千元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_b4d17d614b45_35 := ceilingMet 50000
theorem rule_b4d17d614b45_35 (actual : Nat) : check_b4d17d614b45_35 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_b4d17d614b45_35 49999, check_b4d17d614b45_35 50000, check_b4d17d614b45_35 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
