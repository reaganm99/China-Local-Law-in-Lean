import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文
第二十一条　因市政建设等确需临时占用中小学校、幼儿园规划用地的，应当按照有关规定办理临时占用手续。临时占用中小学校、幼儿园规划用地一般不得超过一年。
禁止在批准临时占用的中小学校、幼儿园规划用地上建设永久性建筑物、构筑物和其他设施。学校、幼儿园建设需要时，占用者应当及时归还用地，并自行拆除临时建筑物、构筑物和其他设施。
数量上限 · 「不得超过一年」
-/
def check_b0480dd66ff8_21 := ceilingMet 1
theorem rule_b0480dd66ff8_21 (actual : Nat) : check_b0480dd66ff8_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b0480dd66ff8_21 0, check_b0480dd66ff8_21 1, check_b0480dd66ff8_21 2) = (true, true, false) := by decide

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文
第三十一条　违反本条例第十六条规定，住宅建设项目配套建设的中小学校、幼儿园未达到同时交付使用要求的，由城市管理综合行政执法部门或者县住房和城乡建设主管部门责令限期整改；逾期不整改的，处以应配套建设中小学校、幼儿园建设费用一倍以上二倍以下罚款，有违法所得的，没收违法所得，并纳入企业诚信记录。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_b0480dd66ff8_31 := scaledBand 1 2
theorem rule_b0480dd66ff8_31 (base paid : Nat) :
    check_b0480dd66ff8_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_b0480dd66ff8_31 101 100, check_b0480dd66ff8_31 101 101, check_b0480dd66ff8_31 101 202, check_b0480dd66ff8_31 101 203, check_b0480dd66ff8_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十七条　重点管理区内，个人携犬出户应当遵守下列规定：
（一）为犬只佩戴犬只标识牌，由具有完全民事行为能力的人牵引，注意避让老年人、残疾人、孕妇和儿童。
（二）小型犬只用长度不超过2米的犬绳、犬链牵引；大型犬只用长度不超过1.5米的犬绳、犬链牵引，并为犬只戴嘴套。
（三）携犬乘坐小型出租汽车，应当征得驾驶人同意，并为犬只戴嘴套或者将犬只装入犬袋（笼）。
（四）携犬只进入电梯间的，应当为犬只戴嘴套或者将犬只装入犬袋（笼）。
（五）及时清除犬只排泄物。
数量上限 · 「不超过2米」
-/
def check_858182c09009_17 := ceilingMet 2
theorem rule_858182c09009_17 (actual : Nat) : check_858182c09009_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_858182c09009_17 1, check_858182c09009_17 2, check_858182c09009_17 3) = (true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第二十一条　携带外来犬只进入重点管理区，应当遵守重点管理区的养犬规定。自进入之日起停留十五日以上的，应当按照本条例规定办理养犬登记。
单位或者个人运送犬只途经重点管理区的，应当将犬只装入犬笼，犬只在重点管理区内停留时间不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_858182c09009_21 := ceilingMet 24
theorem rule_858182c09009_21 (actual : Nat) : check_858182c09009_21 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_858182c09009_21 23, check_858182c09009_21 24, check_858182c09009_21 25) = (true, true, false) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第十一条　本市城市建成区、县（市）人民政府所在地镇建成区原则上不得设置用于销售食用农产品的临时经营区域。因农贸市场歇业、改造升级期间或者网点缺失确需设置的，县（市、区）人民政府应当组织商务、市场监督管理、自然资源、市政和园林管理、应急管理、农业农村等部门进行论证，并广泛听取意见。
临时经营区域的设置期限不得超过两年，到期后由县（市、区）人民政府组织撤销。
数量上限 · 「不得超过两年」
-/
def check_2a2244430007_11 := ceilingMet 2
theorem rule_2a2244430007_11 (actual : Nat) : check_2a2244430007_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2a2244430007_11 1, check_2a2244430007_11 2, check_2a2244430007_11 3) = (true, true, false) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第十四条　农贸市场因升级改造等情形需要歇业的，市场开办者应当提前三十日告知场内经营者，并同时向社会公告。
农贸市场需要终止经营的，市场开办者应当提前三个月书面告知所在地商务、市场监督管理部门和场内经营者，并同时向社会公告。
提前量 · 「提前三十日」
-/
def check_2a2244430007_14 := leadDifference 30
theorem rule_2a2244430007_14 (actual : Nat) : check_2a2244430007_14 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_2a2244430007_14 29, check_2a2244430007_14 30, check_2a2244430007_14 31) = (-1, 0, 1) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二十八条　出租汽车企业需停业、歇业的，应当提前三十日向原许可机关报告，并依法办理相关手续。
提前量 · 「提前三十日」
-/
def check_402b60b11e76_28 := leadDifference 30
theorem rule_402b60b11e76_28 (actual : Nat) : check_402b60b11e76_28 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_402b60b11e76_28 29, check_402b60b11e76_28 30, check_402b60b11e76_28 31) = (-1, 0, 1) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第三十八条　网约车企业应当承担承运人责任，按照国家、自治区有关规定开展经营服务，并遵守下列规定：
（一）网约车平台运行正常、稳定，提供二十四小时不间断服务；
（二）为乘客提供车辆、驾驶员信息，对车辆的运行和服务过程实行动态监控，保证线上登记的车辆、驾驶员与线下实际提供服务的车辆、驾驶员相一致；
（三）合理确定客运价格，明码标价；实行动态调价的，应当提前十五日报告交通运输主管部门并向社会公告；
（四）依法采集、保存、使用网络数据，加强数据保护和安全管理。
提前量 · 「提前十五日」
-/
def check_402b60b11e76_38 := leadDifference 15
theorem rule_402b60b11e76_38 (actual : Nat) : check_402b60b11e76_38 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_402b60b11e76_38 14, check_402b60b11e76_38 15, check_402b60b11e76_38 16) = (-1, 0, 1) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第三十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1cf7b48db569_31 := moreThanHalf
theorem rule_1cf7b48db569_31 (total yes : Nat) :
    check_1cf7b48db569_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1cf7b48db569_31 6 3, check_1cf7b48db569_31 6 4, check_1cf7b48db569_31 5 3, check_1cf7b48db569_31 5 6, check_1cf7b48db569_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第四十四条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在南宁人大网站、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
公开征求意见的情况，根据需要印发常务委员会会议。对公众关注度高的，还应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_1cf7b48db569_44 := floorMet 30
theorem rule_1cf7b48db569_44 (actual : Nat) : check_1cf7b48db569_44 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1cf7b48db569_44 29, check_1cf7b48db569_44 30, check_1cf7b48db569_44 31) = (false, true, true) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第四十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，有关的专门委员会、常务委员会组成人员五人以上联名，可以提出对个别意见分歧较大的重要条款单独表决的建议，由主任会议决定是否单独表决；主任会议也可以直接决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
根据单独表决的情况，主任会议可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_1cf7b48db569_48 := moreThanHalf
theorem rule_1cf7b48db569_48 (total yes : Nat) :
    check_1cf7b48db569_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1cf7b48db569_48 6 3, check_1cf7b48db569_48 6 4, check_1cf7b48db569_48 5 3, check_1cf7b48db569_48 5 6, check_1cf7b48db569_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十三条　城市桥梁养护维修作业应当遵守下列规定：
（一）影响交通畅通的，需提前三日向社会公布养护维修作业的时间；
（二）设置必要的安全设施、警示标志，在夜间或者恶劣天气作业的，现场还应当设置显著的警示信号；
（三）养护维修作业人员应当穿着统一的安全标志服；
（四）养护维修作业车辆、机械设备应当安装示警灯，喷涂明显的标志图案；
（五）施工物料应当堆放在作业区内，养护维修作业完毕后，应当及时清除遗留物；
（六）除紧急抢修外，养护维修作业应当避开交通高峰时段，尽量在夜间施工作业。
养护维修作业车辆进行作业时，应当开启示警灯，在保证交通安全畅通的情况下，其行驶时间、路线和方向不受交通标志、标线限制。
提前量 · 「提前三日」
-/
def check_3146eda80855_13 := leadDifference 3
theorem rule_3146eda80855_13 (actual : Nat) : check_3146eda80855_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_3146eda80855_13 2, check_3146eda80855_13 3, check_3146eda80855_13 4) = (-1, 0, 1) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十七条　违反本条例第七条规定，擅自在城市桥梁上敷设各类管线的，由市政设施行政主管部门责令限期改正，并可处二万元以下罚款；造成桥梁设施损害的，依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_3146eda80855_17 := ceilingMet 2000000
theorem rule_3146eda80855_17 (actual : Nat) : check_3146eda80855_17 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_3146eda80855_17 1999999, check_3146eda80855_17 2000000, check_3146eda80855_17 2000001) = (true, true, false) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第二十条　承担城市桥梁养护、维修的单位违反本条例第十三条规定的，按以下规定进行处罚：
（一）影响正常交通秩序未提前三日向社会公布养护维修作业的时间，由市政设施行政主管部门处二百元罚款；
（二）进行养护维修作业，未设置必要的安全设施、警示标志的，由市政设施行政主管部门责令其改正，拒不改正的，处二万元以下罚款；
（三）养护维修作业完毕后不及时清除遗留物的，由市政设施行政主管部门责令其改正，拒不改正的，市政行政主管部门代为清除，由责任单位承担清除费用，并可对责任单位处五百元以上一千元以下罚款；
（四）非紧急抢修的养护维修作业，没有避开交通高峰时段的，由市政设施行政主管部门责令其改正，拒不改正的，处五百元以上一千元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_3146eda80855_20 := ceilingMet 2000000
theorem rule_3146eda80855_20 (actual : Nat) : check_3146eda80855_20 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_3146eda80855_20 1999999, check_3146eda80855_20 2000000, check_3146eda80855_20 2000001) = (true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第二十三条　严格控制大明山内建筑高度。自然保护区内新建建筑不得超过12米，标志性、轮廓式建筑不得超过15米。生态保护地带内新建建筑不得超过15米，标志性、轮廓式建筑不得超过18米。
数量上限 · 「不得超过12米」
-/
def check_594d0714b7a3_23 := ceilingMet 12
theorem rule_594d0714b7a3_23 (actual : Nat) : check_594d0714b7a3_23 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_594d0714b7a3_23 11, check_594d0714b7a3_23 12, check_594d0714b7a3_23 13) = (true, true, false) := by decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文
第十三条　因工程施工、设备维修维护、清洗消毒等原因需要中断供水或者降压供水的，二次供水设施管理单位应当提前二十四小时通知用户；因发生灾害、紧急事故等情况中断供水或者降压供水的，二次供水设施管理单位应当在采取抢修等应急处置措施的同时通知用户，并报告二次供水管理部门。
预计连续超过二十四小时不能恢复正常供水的，二次供水设施管理单位应当采取应急措施供水，保障居民生活用水基本需求。
提前量 · 「提前二十四小时」
-/
def check_add27807f3fc_13 := leadDifference 24
theorem rule_add27807f3fc_13 (actual : Nat) : check_add27807f3fc_13 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_add27807f3fc_13 23, check_add27807f3fc_13 24, check_add27807f3fc_13 25) = (-1, 0, 1) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第八条　任何单位和个人，不得擅自占用城市道路，因特殊情况，确需临时占用道路的单位和个人，应当经公安交通管理部门同意，市政主管部门批准，并按规定缴纳城市道路占用费和押金。城市道路占用费缴纳具体办法由市人民政府另定。
临时占用道路期限最长不超过六个月。超过六个月需办理延期审批手续。
数量上限 · 「不超过六个月」
-/
def check_8307063fe04e_8 := ceilingMet 6
theorem rule_8307063fe04e_8 (actual : Nat) : check_8307063fe04e_8 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_8307063fe04e_8 5, check_8307063fe04e_8 6, check_8307063fe04e_8 7) = (true, true, false) := by decide

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文
第二十三条　殡葬服务单位在接到遗体收运的通知后，应及时收运，因特殊情况不能及时收运的，最迟不超过24小时。
数量上限 · 「不超过24小时」
-/
def check_cb2c1575f409_23 := ceilingMet 24
theorem rule_cb2c1575f409_23 (actual : Nat) : check_cb2c1575f409_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_cb2c1575f409_23 23, check_cb2c1575f409_23 24, check_cb2c1575f409_23 25) = (true, true, false) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第十八条　道路维修以及停电、停水、截断通信线路等可能影响灭火救援的，有关单位应当提前二十四小时通知当地消防救援机构。因紧急情况停电、停水、截断通信线路的，应当立即通知当地消防救援机构。
提前量 · 「提前二十四小时」
-/
def check_4ce3e9d15f02_18 := leadDifference 24
theorem rule_4ce3e9d15f02_18 (actual : Nat) : check_4ce3e9d15f02_18 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_4ce3e9d15f02_18 23, check_4ce3e9d15f02_18 24, check_4ce3e9d15f02_18 25) = (-1, 0, 1) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第十条　燃气经营企业设立燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站等燃气设施，应当符合国家和自治区规范要求，并取得燃气设施合格标识。
燃气经营企业不得擅自变更燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站等燃气设施的设立地点；确需变更的，应当提前30日申请变更。
提前量 · 「提前30日」
-/
def check_03e98c852a3e_10 := leadDifference 30
theorem rule_03e98c852a3e_10 (actual : Nat) : check_03e98c852a3e_10 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_03e98c852a3e_10 29, check_03e98c852a3e_10 30, check_03e98c852a3e_10 31) = (-1, 0, 1) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第十八条　燃气经营企业应当对用户的燃气使用安全提供入户免费检查服务，每年至少二次，检查结果应当书面告知用户。燃气用户拒不配合燃气经营企业入户检查，或者燃气经营企业发现因用户不遵守用气规定出现安全隐患的，燃气经营企业可以根据供气用气合同采取暂时停止供气的措施。
安全隐患消除后，燃气经营企业应当在二十四小时内恢复供气。
数量下限 · 「至少二次」
-/
def check_03e98c852a3e_18 := floorMet 2
theorem rule_03e98c852a3e_18 (actual : Nat) : check_03e98c852a3e_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_03e98c852a3e_18 1, check_03e98c852a3e_18 2, check_03e98c852a3e_18 3) = (false, true, true) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第十条　从事旅馆业、典当业、机动车维修业、按摩服务业经营活动的，应当在经营场所的出入口、营业厅、电梯轿厢、保管库房、停车场等区域安装视频监控设备，设置显著的提示标识，并确保设备正常运行。视频监控录像资料保存时间不少于六十日。
任何单位和个人不得删改、传播或者非法使用视频监控录像资料，不得非法透露有关个人信息。
数量下限 · 「不少于六十日」
-/
def check_18dd069506f0_10 := floorMet 60
theorem rule_18dd069506f0_10 (actual : Nat) : check_18dd069506f0_10 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_18dd069506f0_10 59, check_18dd069506f0_10 60, check_18dd069506f0_10 61) = (false, true, true) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第十一条　在高考、中考或重大活动等噪声敏感期间，对建筑施工等产生环境噪声污染的活动，市人民政府可以作出限制作业区域、时间的决定，并提前七日向社会公布。
提前量 · 「提前七日」
-/
def check_19822b9404c3_11 := leadDifference 7
theorem rule_19822b9404c3_11 (actual : Nat) : check_19822b9404c3_11 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_19822b9404c3_11 6, check_19822b9404c3_11 7, check_19822b9404c3_11 8) = (-1, 0, 1) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第二十二条　在城市市区范围内，禁止在午间、夜间进行产生噪声的施工作业，但因抢修、抢险作业，或生产工艺要求及其他特殊情况必须连续作业的除外。
因生产工艺要求及其他特殊情况必须连续施工作业的，应当持有相对集中行政审批部门出具的证明，并提前二日公告附近居民。
进行午间、夜间施工作业，禁止使用电锯、风镐等高噪声设备。
提前量 · 「提前二日」
-/
def check_19822b9404c3_22 := leadDifference 2
theorem rule_19822b9404c3_22 (actual : Nat) : check_19822b9404c3_22 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_19822b9404c3_22 1, check_19822b9404c3_22 2, check_19822b9404c3_22 3) = (-1, 0, 1) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第二十三条　从事生活垃圾运输的单位应当遵守下列规定：
（一）分类后的生活垃圾，应当分类装载、分类运输，不得混装、混运，运输车辆外部应当清晰标示所运输生活垃圾的类别；
（二）实行密闭化运输，在运输过程中不得沿途丢弃、遗撒生活垃圾或者滴漏污水；
（三）按照规定的时间运输生活垃圾；
（四）运输至垃圾转运站的生活垃圾应当密闭存放，存放时间不得超过二十四小时；
（五）按照环境保护的有关要求处理在收集和运输生活垃圾过程中产生的废水、废气、废渣、噪声等；
（六）生活垃圾运输车辆应当安装卫星定位和监控系统，并保持系统正常运行；
（七）建立管理台账，记录生活垃圾的来源、种类、数量、去向等，并定期向环境卫生主管部门报告。
数量上限 · 「不得超过二十四小时」
-/
def check_6a263c1c4962_23 := ceilingMet 24
theorem rule_6a263c1c4962_23 (actual : Nat) : check_6a263c1c4962_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_6a263c1c4962_23 23, check_6a263c1c4962_23 24, check_6a263c1c4962_23 25) = (true, true, false) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第二十六条　生活垃圾处置单位应当遵守下列规定：
（一）采用的技术、设备和材料符合国家标准；
（二）制定安全生产管理制度，按照规定配备安全生产设施、设备；
（三）对场（厂）区道路、厂房和生活垃圾处置设施设备及其辅助设施设备进行定期保养和维护，并将年度保养维护计划报送环境卫生主管部门备案；
（四）配备环境污染防治设施并保持其正常运行，按照规定处理废水、废气、废渣、噪声等，防止对周边环境造成污染；
（五）委托具有相应检测资质的单位定期进行环境监测，并向环境卫生主管部门、生态环境主管部门报告监测结果；
（六）在生活垃圾处置设施设备运行场所安装使用污染物排放在线监测系统，实时监测污染物排放情况，将污染排放数据实时公开，并保持在线监测系统与环境卫生主管部门、生态环境主管部门的监管系统互联互通；
（七）建立信息公开制度，定期向社会公开所排放的主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及生活垃圾处置设施设备的运行情况等；
（八）建立管理台账，如实完整记录接收、处置生活垃圾的数量、类别和处置生活垃圾过程中排放废水、废气、废渣、噪声等污染物的情况；处置厨余垃圾的，应当记录厨余垃圾资源化利用形成的产品的质量检验、出厂销售流向等情况；
（九）国家、自治区和本市的其他有关规定。
取得特许经营的生活垃圾处置单位，不得擅自停业、歇业；确需停业、歇业的，应当提前六个月向环境卫生主管部门提交申请，经依法核准后方可停业、歇业。
提前量 · 「提前六个月」
-/
def check_6a263c1c4962_26 := leadDifference 6
theorem rule_6a263c1c4962_26 (actual : Nat) : check_6a263c1c4962_26 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_6a263c1c4962_26 5, check_6a263c1c4962_26 6, check_6a263c1c4962_26 7) = (-1, 0, 1) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第四十八条　个人违反本条例第十七条规定，未按照规定投放生活垃圾的，由城市管理综合行政执法部门或者县环境卫生主管部门责令改正；情节严重的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_6a263c1c4962_48 := ceilingMet 20000
theorem rule_6a263c1c4962_48 (actual : Nat) : check_6a263c1c4962_48 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_6a263c1c4962_48 19999, check_6a263c1c4962_48 20000, check_6a263c1c4962_48 20001) = (true, true, false) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第二十三条　在道路上驾驶电动自行车，驾驶人应当年满十六周岁，遵守道路交通安全法律法规和下列规定：
（一）在车辆后部悬挂号牌，保持号牌清晰、完整；
（二）携带行驶证或者电子行驶证；
（三）确保车辆制动器、动力装置、前后灯等装置齐全有效；
（四）在非机动车道内或者在没有设置非机动车道的道路上通行的，最高时速不得超过十五公里；因非机动车道被占用而借用机动车道通行的，最高时速不得超过二十五公里；
（五）在人行道上通行的应当推行，不得骑行，遇有交通标志或者交通警察现场指挥时，应当按照交通标志或者交通警察的指挥通行；
（六）行经人行横道遇行人正在通过时，停车让行；
（七）从人行横道通过路口、路段时，主动避让行人；
（八）转弯时，应当开启转向灯，没有转向灯的，应当在确保安全的前提下转弯；在夜间行驶或者遇有雾、霾、雨等低能见度情况下行驶时，应当开启前照灯。
年满周岁 · 「年满十六周岁」
-/
def check_35a80e532b79_23 := floorMet 16
theorem rule_35a80e532b79_23 (actual : Nat) : check_35a80e532b79_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_35a80e532b79_23 15, check_35a80e532b79_23 16, check_35a80e532b79_23 17) = (false, true, true) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第十九条　查处机关经现场调查和向建设项目所在地村（居）民委员会等基层组织调查，无法确定违法建设单位、所有人、管理人的，应当在违法建（构）筑物上张贴公告，同时在本级人民政府、本单位门户网站或者市级公开发行的报刊上刊登公告，督促建设单位或者所有人、管理人依法接受调查，公告期不少于十五日。公告期届满仍无法确定建设单位或者所有人、管理人的，由查处机关报经县级以上人民政府批准后依法强制拆除或者没收。
数量下限 · 「不少于十五日」
-/
def check_c3eb31063bae_19 := floorMet 15
theorem rule_c3eb31063bae_19 (actual : Nat) : check_c3eb31063bae_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c3eb31063bae_19 14, check_c3eb31063bae_19 15, check_c3eb31063bae_19 16) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第七条　残疾人申请残疾人机动轮椅车登记应当符合下列条件：
（一）下肢残障且上肢功能正常，并持有《中华人民共和国残疾人证》；
（二）年满十六周岁；
（三）无妨碍安全驾驶的其他疾病或者身体缺陷。
因原注册登记的车辆已转让、灭失或者报废等原因重新申请残疾人机动轮椅车注册登记的，公安机关交通管理部门应当收回原注册登记车辆的行驶证及号牌并注销登记，牌证无法收回的，应当公告作废。
年满周岁 · 「年满十六周岁」
-/
def check_c0ea741b3101_7 := floorMet 16
theorem rule_c0ea741b3101_7 (actual : Nat) : check_c0ea741b3101_7 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_c0ea741b3101_7 15, check_c0ea741b3101_7 16, check_c0ea741b3101_7 17) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第十一条　沿街单位和住宅小区设置机动车道匝的，在空间距离可以满足的前提下，应当符合下列规定：
（一）入口所在道路为城市支路的，道匝栏杆距离道路红线不得少于三米；
（二）入口所在道路为城市次干路的，道匝栏杆距离道路红线不得少于六米；
（三）入口所在道路为城市主干路的，道匝栏杆距离道路红线不得少于十米。
新建、改（扩）建的城市沿街建设项目设置出入口机动车道匝的，道匝设置方案应当在报请城乡规划行政主管部门审定的建设工程设计方案中予以明确。
数量下限 · 「不得少于三米」
-/
def check_c0ea741b3101_11 := floorMet 3
theorem rule_c0ea741b3101_11 (actual : Nat) : check_c0ea741b3101_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c0ea741b3101_11 2, check_c0ea741b3101_11 3, check_c0ea741b3101_11 4) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第十二条　道路停车泊位由市人民政府确定的管理部门负责设置、维护及撤销。除依法设置的道路停车泊位外，禁止在城市道路范围内停放车辆。
设置道路停车泊位应当遵循科学、合理、便民的原则，尽量避免对道路交通安全及通行造成影响。
设置道路停车泊位应当经过论证，并在管理部门网站、停车泊位点所在社区居委会、停车泊位点公示停车泊位设置方案征求意见，公示时间不少于五个工作日。
道路停车泊位应当设置统一的公示牌，明示设置单位、监督电话、是否收费等内容，收费的停车泊位还应当公示经营者名称、收费项目、计费时段、计费方式、收费标准、价格举报电话等内容。
管理部门应当每两年对道路停车泊位的设置进行评估，并根据评估结果进行调整。
数量下限 · 「不少于五个工作日」
-/
def check_c0ea741b3101_12 := floorMet 5
theorem rule_c0ea741b3101_12 (actual : Nat) : check_c0ea741b3101_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c0ea741b3101_12 4, check_c0ea741b3101_12 5, check_c0ea741b3101_12 6) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第十四条　在本市道路停车泊位停放机动车，不得超过限时停车标志、标线标明的时间。在没有限时停车标志、标线的道路停车泊位上，机动车持续停放时间不得超过七十二小时。
交通警察发现机动车违反前款规定的，应当对机动车停放情况拍照取证、粘贴车位使用时限提示，并以电话、短信等形式通知机动车所有人在二十四小时内将机动车驶离。经通知逾期不驶离，或者机动车所有人未按规定提供联系方式信息导致无法通知的，由公安交通管理部门依法处理。
数量上限 · 「不得超过七十二小时」
-/
def check_c0ea741b3101_14 := ceilingMet 72
theorem rule_c0ea741b3101_14 (actual : Nat) : check_c0ea741b3101_14 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_c0ea741b3101_14 71, check_c0ea741b3101_14 72, check_c0ea741b3101_14 73) = (true, true, false) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第二十八条　机动车在道路上发生故障难以移动时，应当采取持续开启危险报警闪光灯、在来车方向设置警告标志等措施扩大示警距离，并立即报警、联系拖曳车辆。
在城市快速路上车辆发生故障或者交通事故的，应当在来车方向设置警告标志，警告标志距离事故车辆白天不得少于五十米，夜间不得少于八十米。
数量下限 · 「不得少于五十米」
-/
def check_c0ea741b3101_28 := floorMet 50
theorem rule_c0ea741b3101_28 (actual : Nat) : check_c0ea741b3101_28 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_c0ea741b3101_28 49, check_c0ea741b3101_28 50, check_c0ea741b3101_28 51) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第三十五条　在城市道路上进行市容保洁、市政维护、绿化养护等作业的，应当遵守下列规定：
（一）避开交通高峰时段，但应急、抢修等特殊情形除外；
（二）作业车辆开启黄色标志灯或者危险报警闪光灯；
（三）在车行道停车作业时，划出作业区，并在作业区来车方向白天不少于五十米、夜间不少于八十米的地点设置反光的施工标志或者危险警告标志；
（四）作业人员按照规定穿戴警示服饰或者反光服饰。
数量下限 · 「不少于五十米」
-/
def check_c0ea741b3101_35 := floorMet 50
theorem rule_c0ea741b3101_35 (actual : Nat) : check_c0ea741b3101_35 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_c0ea741b3101_35 49, check_c0ea741b3101_35 50, check_c0ea741b3101_35 51) = (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第四十二条　公安机关交通管理部门利用交通技术监控设备进行测速的，应当在距离测速地点来车方向设置明显警示标志，警示点与测速点之间的距离不得少于五百米。
数量下限 · 「不得少于五百米」
-/
def check_c0ea741b3101_42 := floorMet 500
theorem rule_c0ea741b3101_42 (actual : Nat) : check_c0ea741b3101_42 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_c0ea741b3101_42 499, check_c0ea741b3101_42 500, check_c0ea741b3101_42 501) = (false, true, true) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第十一条　市环境保护行政主管部门会同水利及相关部门确定流域重点排污单位名录。
重点排污单位应当安装水污染物排放自动监测设备，与环境保护行政主管部门的监控设备联网，并保证监测设备正常运行。城镇污水集中处理单位和工业企业应当对其排水自行监测并保存原始监测记录至少三年。
重点排污单位应当每年在所在地主要新闻媒体向社会公开主要污染物的名称、排放方式、排放浓度和总量、超标情况，以及污染防治设施的建设和运行情况。
数量下限 · 「至少三年」
-/
def check_04302eb74247_11 := floorMet 3
theorem rule_04302eb74247_11 (actual : Nat) : check_04302eb74247_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_04302eb74247_11 2, check_04302eb74247_11 3, check_04302eb74247_11 4) = (false, true, true) := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文
第四十三条　违反本条例第二十八条第二款规定，未建立茉莉花种植台账，或者建立茉莉花种植台账但是不如实记录可供追溯的相关信息的，由横州市农业行政主管部门责令限期改正；逾期不改正的，可以处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_849bde8cc364_43 := ceilingMet 200000
theorem rule_849bde8cc364_43 (actual : Nat) : check_849bde8cc364_43 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_849bde8cc364_43 199999, check_849bde8cc364_43 200000, check_849bde8cc364_43 200001) = (true, true, false) := by decide

end LocalLaw.Supplement
