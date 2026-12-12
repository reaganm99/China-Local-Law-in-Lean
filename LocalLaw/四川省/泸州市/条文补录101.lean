import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第十三条　山体保护专项规划按照下列程序编制和审批：
（一）市人民政府自然资源和规划行政主管部门依照法律法规及技术规范组织编制山体保护专项规划草案，并依法向社会公示，公示时间不得少于三十日；
（二）市人民政府自然资源和规划行政主管部门应当采取论证会、听证会或者其他方式征求专家和公众的意见；
（三）山体保护专项规划草案经市规划委员会审议后，报市人民政府讨论通过；
（四）讨论通过后的山体保护专项规划，由市人民政府提请市人民代表大会常务委员会审议批准；
（五）批准后的山体保护专项规划，由市人民政府向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_351d3dfb8959_13 := floorMet 30
theorem rule_351d3dfb8959_13 (actual : Nat) : check_351d3dfb8959_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_351d3dfb8959_13 29, check_351d3dfb8959_13 30, check_351d3dfb8959_13 31) = (false, true, true) := by decide

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第三十九条　违反本条例第二十二条第二款规定，损毁、擅自移动界桩或者其他保护标识的，由市人民政府自然资源和规划行政主管部门责令恢复原状，给予警告；逾期未恢复的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_351d3dfb8959_39 := ceilingMet 20000
theorem rule_351d3dfb8959_39 (actual : Nat) : check_351d3dfb8959_39 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_351d3dfb8959_39 19999, check_351d3dfb8959_39 20000, check_351d3dfb8959_39 20001) = (true, true, false) := by decide

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第四十条　违反本条例规定擅自施工造成山体破损，修复治理的责任人不修复治理或者修复治理未达到修复治理方案和技术要求的，由市人民政府自然资源和规划行政主管部门责令限期治理，给予警告；期满仍达不到规定要求的，由市人民政府自然资源和规划行政主管部门代为修复治理，或者委托第三方修复治理，所需费用由责任人承担，并处以修复治理费用一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_351d3dfb8959_40 := scaledBand 1 2
theorem rule_351d3dfb8959_40 (base paid : Nat) :
    check_351d3dfb8959_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_351d3dfb8959_40 101 100, check_351d3dfb8959_40 101 101, check_351d3dfb8959_40 101 202, check_351d3dfb8959_40 101 203, check_351d3dfb8959_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第二十六条　起草地方性法规草案应当加强调查研究，通过座谈会、论证会、听证会等多种形式，广泛听取有关机关、组织、市人民代表大会代表和社会公众等各方面的意见。
起草单位应当按照有关规定，将法规草案及相关说明材料向社会公布，征求意见。征求意见的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_27c17fb32b75_26 := floorMet 30
theorem rule_27c17fb32b75_26 (actual : Nat) : check_27c17fb32b75_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_27c17fb32b75_26 29, check_27c17fb32b75_26 30, check_27c17fb32b75_26 31) = (false, true, true) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第三十九条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_27c17fb32b75_39 := moreThanHalf
theorem rule_27c17fb32b75_39 (total yes : Nat) :
    check_27c17fb32b75_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_27c17fb32b75_39 6 3, check_27c17fb32b75_39 6 4, check_27c17fb32b75_39 5 3, check_27c17fb32b75_39 5 6, check_27c17fb32b75_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第五十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_27c17fb32b75_57 := moreThanHalf
theorem rule_27c17fb32b75_57 (total yes : Nat) :
    check_27c17fb32b75_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_27c17fb32b75_57 6 3, check_27c17fb32b75_57 6 4, check_27c17fb32b75_57 5 3, check_27c17fb32b75_57 5 6, check_27c17fb32b75_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第十八条　经营者应当履行下列责任：
（一）遵守农贸市场管理制度，自觉维护经营管理秩序，诚信经营，在经营场所显著位置公示相关证照，明码标价，使用合格的计量器具；
（二）经营直接入口食品及熟食制品的，应当规范使用防尘、防蝇、防鼠等设施设备和洗涤、消毒等卫生器具，从业人员应当持有效健康合格证明并按照规范着装，遵守食品安全操作规范；
（三）建立食用农产品进货查验记录制度，如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，保存相关凭证，记录和凭证保存期限不得少于六个月；
（四）保持经营场所市容和环境卫生整洁有序，不在场内占道、搭建、扩摊、流动经营，遵守垃圾分类管理规定，及时清理经营区域内的垃圾、积水；
（五）遵守安全生产管理规定，不得损坏消防设施、视频安防监控设备等，不得私拉乱接电线或者违规经营、储存、使用易燃易爆物品等，配合开展应急培训演练、安全隐患排查处置工作；
（六）法律、法规规定的其他责任。
数量下限 · 「不得少于六个月」
-/
def check_1ad7fd2212c1_18 := floorMet 6
theorem rule_1ad7fd2212c1_18 (actual : Nat) : check_1ad7fd2212c1_18 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_1ad7fd2212c1_18 5, check_1ad7fd2212c1_18 6, check_1ad7fd2212c1_18 7) = (false, true, true) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第二十条　农贸市场因故歇业或者终止经营的，市场开办者应当提前三个月书面告知县（区）人民政府商务部门、市场监督管理部门和经营者，并向社会公布。
农贸市场因故歇业的，县（区）人民政府应当依法推动恢复经营；农贸市场终止经营的，县（区）人民政府应当依法做好农贸市场承接经营的相关工作。
提前量 · 「提前三个月」
-/
def check_1ad7fd2212c1_20 := leadDifference 3
theorem rule_1ad7fd2212c1_20 (actual : Nat) : check_1ad7fd2212c1_20 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_1ad7fd2212c1_20 2, check_1ad7fd2212c1_20 3, check_1ad7fd2212c1_20 4) = (-1, 0, 1) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第二十九条　违反本条例第十六条第一款规定，市场开办者向自产食用农产品销售者收取摊位租赁费的，由市场监督管理部门责令限期改正，退还违法所得，违法所得无法退还的，依法予以没收；逾期不改正的，处违法所得金额三倍以上五倍以下罚款，违法所得不足一百元的，处三百元罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_1ad7fd2212c1_29 := scaledBand 3 5
theorem rule_1ad7fd2212c1_29 (base paid : Nat) :
    check_1ad7fd2212c1_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_1ad7fd2212c1_29 101 302, check_1ad7fd2212c1_29 101 303, check_1ad7fd2212c1_29 101 505, check_1ad7fd2212c1_29 101 506, check_1ad7fd2212c1_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第四十条　在交通秩序方面，公民应当遵守下列规范：
（一）驾驶和乘坐摩托车、电动自行车时，按照规定佩戴安全头盔；
（二）不对摩托车、电动自行车加装遮阳伞、雨棚等妨碍安全行车的装置；
（三）驾驶机动车、非机动车时，不随意变道、加塞，不接拨手持电话，不违反规定使用远光灯和鸣笛；行经人行横道主动减速行驶，遇有行人停车礼让；
（四）驾驶非机动车时，不逆向行驶和闯红灯，不违反规定占用机动车道和人行道；
（五）驾驶和乘坐机动车时，不向车外抛洒物品；
（六）占用道路、公共区域内的免费停车泊位持续停车不超过二十日，临时停放不得妨碍其他车辆和行人正常通行；
（七）行人应当按照交通信号灯指示通行，在人行道内行走；横过道路时，应当走行人过街设施或者快速安全通过人行横道，不乱穿马路、不跨越和倚坐道路隔离设施；
（八）乘坐公共交通工具时，不干扰驾驶员安全行车，主动为老弱病残孕以及携带婴幼儿的乘客让座；
（九）其他应当遵守的交通出行规范。
数量上限 · 「不超过二十日」
-/
def check_7271edafc76c_40 := ceilingMet 20
theorem rule_7271edafc76c_40 (actual : Nat) : check_7271edafc76c_40 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_7271edafc76c_40 19, check_7271edafc76c_40 20, check_7271edafc76c_40 21) = (true, true, false) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第八条　业主大会筹备组中的业主代表人选由业主推荐或者自荐。街道办事处（乡镇人民政府）应当根据物业规模、物权份额、业主代表人选的代表性和广泛性等因素，确定业主代表名单。
街道办事处（乡镇人民政府）应当将筹备组业主代表名单在物业服务区域显著位置公示，公示期不少于七日。业主对公示内容提出异议的，街道办事处（乡镇人民政府）应当及时答复。
数量下限 · 「不少于七日」
-/
def check_a28ed77b1bf1_8 := floorMet 7
theorem rule_a28ed77b1bf1_8 (actual : Nat) : check_a28ed77b1bf1_8 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a28ed77b1bf1_8 6, check_a28ed77b1bf1_8 7, check_a28ed77b1bf1_8 8) = (false, true, true) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第十四条　业主委员会组织换届时，组建的换届小组由业主委员会推选的成员和其他业主推荐或者自荐的代表组成。换届小组人数应当为单数，其中其他业主推荐或者自荐代表的人数不低于换届小组总人数的二分之一，在街道办事处（乡镇人民政府）指导、监督下，由业主委员会按照本条例第八条规定的业主大会筹备组中业主代表产生的条件和程序确定。业主大会议事规则另有约定的除外。
换届小组成员名单由业主委员会在物业服务区域显著位置公示，公示期不少于七日。业主对公示内容提出异议的，业主委员会应当及时答复。
数量下限 · 「不少于七日」
-/
def check_a28ed77b1bf1_14 := floorMet 7
theorem rule_a28ed77b1bf1_14 (actual : Nat) : check_a28ed77b1bf1_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a28ed77b1bf1_14 6, check_a28ed77b1bf1_14 7, check_a28ed77b1bf1_14 8) = (false, true, true) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第二十一条　建设单位制定的临时管理规约、与物业服务人签订的前期物业服务合同，应当依法向县（区）人民政府住房城乡建设主管部门备案。建设单位与物业服务人签订前期物业服务合同，合同期限最长不超过二年。
业主委员会代表业主与依法选聘的物业服务人签订物业服务合同的，业主委员会应当在业主共同决定前，将物业服务选聘方案在物业服务区域内显著位置公示，公示期不少于七日。
物业服务人应当将物业服务合同送至每户业主，方便业主和业主委员会检查和监督。
数量上限 · 「不超过二年」
-/
def check_a28ed77b1bf1_21 := ceilingMet 2
theorem rule_a28ed77b1bf1_21 (actual : Nat) : check_a28ed77b1bf1_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a28ed77b1bf1_21 1, check_a28ed77b1bf1_21 2, check_a28ed77b1bf1_21 3) = (true, true, false) := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第二十条　生活垃圾集中转运设施的运营管理单位应当遵守下列规定：
（一）按照规定分类接收、规范存放、分类转运生活垃圾；
（二）厨余垃圾和其他垃圾应当密闭存放，存放时间不得超过二十四小时；
（三）按照规定配备相应的环境污染防治设施设备，规范处理生活垃圾转运过程中产生的污染物；
（四）制定应急预案并报所在地县（区）人民政府环境卫生主管部门备案；
（五）执行其他操作规程和行业规范。
数量上限 · 「不得超过二十四小时」
-/
def check_9ddc0d9a03f8_20 := ceilingMet 24
theorem rule_9ddc0d9a03f8_20 (actual : Nat) : check_9ddc0d9a03f8_20 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_9ddc0d9a03f8_20 23, check_9ddc0d9a03f8_20 24, check_9ddc0d9a03f8_20 25) = (true, true, false) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第十三条　本条例第十二条规定以外的白酒历史文化遗产及其相关人员和团体，按照下列程序进入名录：
（一）所有人、管理人或者使用人向县（区）人民政府文化主管部门提出书面申请；
（二）县（区）人民政府文化主管部门对申请进行初审后，报市人民政府文化主管部门审查；
（三）市人民政府文化主管部门对拟列入名录的遗产及其相关人员和团体，组织专家委员会进行评审；
（四）市人民政府文化主管部门应当将专家委员会推荐的拟列入名录的遗产及其相关人员和团体进行公示，公示时间不少于二十日；
（五）市人民政府文化主管部门根据评审意见和公示结果编制名录，报市人民政府批准后公布。
无申请主体的非物质白酒历史文化遗产，县（区）人民政府文化主管部门可以向市人民政府文化主管部门提出申请，经市人民政府文化主管部门审查后，按照前款第三项至第五项规定的程序列入名录。
数量下限 · 「不少于二十日」
-/
def check_98c468a8704c_13 := floorMet 20
theorem rule_98c468a8704c_13 (actual : Nat) : check_98c468a8704c_13 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_98c468a8704c_13 19, check_98c468a8704c_13 20, check_98c468a8704c_13 21) = (false, true, true) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第四十四条　违反本条例第十四条第二款规定，伪造、破坏或者擅自移动泸州市白酒历史文化遗产保护标志的，由市、县（区）人民政府文化主管部门给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_98c468a8704c_44 := ceilingMet 20000
theorem rule_98c468a8704c_44 (actual : Nat) : check_98c468a8704c_44 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_98c468a8704c_44 19999, check_98c468a8704c_44 20000, check_98c468a8704c_44 20001) = (true, true, false) := by decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文
第十三条　红色资源认定应当按照下列程序进行：
（一）市、县（区）人民政府有关部门根据申请和调查情况，按照红色资源认定标准和认定办法，提出拟列入市、县级红色资源名录的意见，提交同级红色资源保护传承工作协调机制审议，拟订红色资源名录建议名单；
（二）市、县（区）人民政府有关部门应当将名录建议名单向社会公示，公示期不少于三十日；
（三）公示期间，单位和个人有异议的，市、县（区）人民政府有关部门应当进行核查，核查情况提交同级红色资源保护传承工作协调机制审议，并将审议结果书面告知异议人；
（四）公示期满无异议或者异议不成立的，由市、县（区）人民政府核定公布。
数量下限 · 「不少于三十日」
-/
def check_4236045c0ac9_13 := floorMet 30
theorem rule_4236045c0ac9_13 (actual : Nat) : check_4236045c0ac9_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4236045c0ac9_13 29, check_4236045c0ac9_13 30, check_4236045c0ac9_13 31) = (false, true, true) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第二十四条　无法确定违法建（构）筑物的建设者、所有人、管理人的，查处机关可以在公共媒体或者违法建（构）筑物所在地显著位置发布公告，督促建设者、所有人、管理人依法接受处理，公告期限不得少于六十日。
公告期限届满仍无法确定建设者、所有人、管理人的，由查处机关报同级人民政府批准后，对违法建（构）筑物依法组织拆除。
数量下限 · 「不得少于六十日」
-/
def check_c33ddbb2cd12_24 := floorMet 60
theorem rule_c33ddbb2cd12_24 (actual : Nat) : check_c33ddbb2cd12_24 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_c33ddbb2cd12_24 59, check_c33ddbb2cd12_24 60, check_c33ddbb2cd12_24 61) = (false, true, true) := by decide

end LocalLaw.Supplement
