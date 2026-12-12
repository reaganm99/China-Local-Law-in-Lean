import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第二十八条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a8ca1805338b_28 := moreThanHalf
theorem rule_a8ca1805338b_28 (total yes : Nat) :
    check_a8ca1805338b_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ca1805338b_28 6 3, check_a8ca1805338b_28 6 4, check_a8ca1805338b_28 5 3, check_a8ca1805338b_28 5 6, check_a8ca1805338b_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第五十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a8ca1805338b_51 := moreThanHalf
theorem rule_a8ca1805338b_51 (total yes : Nat) :
    check_a8ca1805338b_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ca1805338b_51 6 3, check_a8ca1805338b_51 6 4, check_a8ca1805338b_51 5 3, check_a8ca1805338b_51 5 6, check_a8ca1805338b_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第六十四条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_a8ca1805338b_64 := moreThanHalf
theorem rule_a8ca1805338b_64 (total yes : Nat) :
    check_a8ca1805338b_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ca1805338b_64 6 3, check_a8ca1805338b_64 6 4, check_a8ca1805338b_64 5 3, check_a8ca1805338b_64 5 6, check_a8ca1805338b_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第二十条　建设项目施工需要占用城市绿地的，应当经城市园林绿化行政主管部门同意，并按照有关规定办理临时用地手续。
临时占用城市绿地的期限一般不得超过两年，法律法规另有规定的除外。占用期满后，占用单位应当清场退地，恢复原状。
数量上限 · 「不得超过两年」
-/
def check_381d4f5ef043_20 := ceilingMet 2
theorem rule_381d4f5ef043_20 (actual : Nat) : check_381d4f5ef043_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_381d4f5ef043_20 1, check_381d4f5ef043_20 2, check_381d4f5ef043_20 3) = (true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第十二条　城镇集中建设区域内建设工程施工单位应当按照下列要求加强施工工地管理，防止建筑垃圾污染环境：
（一）在工程建设施工现场设置硬质、连续的封闭围挡，其强度、构造应当符合相关技术规定；
（二）公示建设、施工、运输单位名称和投诉举报电话；
（三）在工地现场安装必要喷淋降尘设备；
（四）在工地出入口设置洗车槽、沉淀池等车辆冲洗设施并有效使用，确保车辆不带泥驶出工地，并做好洗车槽、沉淀池的泥浆污水处理工作。不具备设置条件的，应当配置冲洗车辆、洒水、喷淋等设备；
（五）及时清运建筑垃圾，做好信息登记，不能及时清运的，应当采取密闭式防尘网遮盖、洒水、防渗、防滑坡等措施；
（六）在施工现场出入口安装在线视频监控设备，确保清晰监控车辆出场冲洗效果及车辆车牌号码，建筑面积在五万平方米以上的，还应当安装颗粒物在线监测系统，视频监控录像存储时间不少于三十日；
（七）拆除工程施工应当采取湿法作业；
（八）对房屋建筑工地车行道路和出入口道路进行硬化；
（九）法律、法规规定的其他要求。
城镇集中建设区域外工程施工应当参照城镇集中建设区域内的建设工程管理建筑垃圾，科学合理处理建筑垃圾，防止污染环境。
数量下限 · 「不少于三十日」
-/
def check_48c968b262ab_12 := floorMet 30
theorem rule_48c968b262ab_12 (actual : Nat) : check_48c968b262ab_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_48c968b262ab_12 29, check_48c968b262ab_12 30, check_48c968b262ab_12 31) = (false, true, true) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十六条　燃气经营者应当履行下列燃气使用安全的监督管理职责：
（一）建立安全生产责任制，制定安全生产操作规程，落实安全生产主体责任；
（二）设立安全生产管理机构或者配备专职安全生产管理人员；
（三）定期检查、维护燃气设施安全运行，督促燃气用户整改安全隐患；
（四）制定服务标准，明确服务人员应当承担的责任；
（五）每年为燃气用户免费提供至少一次入户安全检查；
（六）定期开展从业人员安全生产教育和培训；
（七）法律、法规规定的其他监督管理职责。
数量下限 · 「至少一次」
-/
def check_696130ab9e2d_26 := floorMet 1
theorem rule_696130ab9e2d_26 (actual : Nat) : check_696130ab9e2d_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_696130ab9e2d_26 0, check_696130ab9e2d_26 1, check_696130ab9e2d_26 2) = (false, true, true) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十七条　违反本条例第二十四条第一项至第六项规定的，由燃气主管部门责令改正或者限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_696130ab9e2d_37 := ceilingMet 10000000
theorem rule_696130ab9e2d_37 (actual : Nat) : check_696130ab9e2d_37 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_696130ab9e2d_37 9999999, check_696130ab9e2d_37 10000000, check_696130ab9e2d_37 10000001) = (true, true, false) := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第十一条　"三山"保护规划编制过程中，市林业主管部门应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
市人民政府在批准"三山"保护规划前，应当报市人民代表大会常务委员会进行审议，并对常委会组成人员的审议意见进行研究处理。
市人民政府批准"三山"保护规划后，应当向社会公布，并报市人民代表大会常务委员会备案。
经批准的"三山"保护规划，不得擅自变更；因保护和建设确需调整的，应当按照原批准程序办理，并报市人民代表大会常务委员会备案。
数量下限 · 「不得少于三十日」
-/
def check_04b8ec46e703_11 := floorMet 30
theorem rule_04b8ec46e703_11 (actual : Nat) : check_04b8ec46e703_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_04b8ec46e703_11 29, check_04b8ec46e703_11 30, check_04b8ec46e703_11 31) = (false, true, true) := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文
第十三条　单位或者个人可以向红色资源所在地县（市、区）文化行政主管部门提出需列入保护名录的红色资源，并按下列程序进行认定：
（一）红色资源所在地的县（市、区）文化行政主管部门会同住房和城乡建设行政主管部门、退役军人事务行政主管部门和党史地方志工作机构核查后拟定列入红色资源保护名录的建议名单；
（二）列入红色资源保护名录的建议名单应当征求红色资源所有人、利害关系人和社会公众的意见，并向社会公示，公示时间不少于三十日；
（三）公示期满后，无异议或者异议不成立的，由县（市、区）文化行政主管部门提出列入红色资源保护名录的建议名单，经同级人民政府审核，报市人民政府批准后列入红色资源保护名录，并向社会公布。
数量下限 · 「不少于三十日」
-/
def check_6ed8869a1378_13 := floorMet 30
theorem rule_6ed8869a1378_13 (actual : Nat) : check_6ed8869a1378_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6ed8869a1378_13 29, check_6ed8869a1378_13 30, check_6ed8869a1378_13 31) = (false, true, true) := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第十条　农业生产生活区内禁止下列野外用火行为：
（一）焚烧秸秆、田基草、果园草等；
（二）焚烧垃圾；
（三）烧野蜂、熏蛇鼠等；
（四）其他容易引起火灾和大气污染的用火行为。
确因农业生产需要焚烧秸秆、田基草、果园草等，用火单位或者个人应当提前三天向所在地的村民委员会报告。用火单位或者个人应当指定专人监管用火现场，事先开设防火隔离带，在气象条件为森林火险等级三级及以下用火；用火结束后，应当检查清理火场，确保明火和火星彻底熄灭，严防失火。
提前量 · 「提前三天」
-/
def check_3abda6679910_10 := leadDifference 3
theorem rule_3abda6679910_10 (actual : Nat) : check_3abda6679910_10 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_3abda6679910_10 2, check_3abda6679910_10 3, check_3abda6679910_10 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
