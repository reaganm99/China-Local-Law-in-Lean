import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第十六条　同一出租人在同一建筑物内，集中出租房间十间以上或者床位二十张以上的，还应当遵守以下规定：
（一）建立管理制度，配备或者指定管理人员，定期开展治安和消防安全自查；
（二）在主要出入口等公共区域安装图像采集设备及相关设施，留存视频图像信息时长不少于三十日，且不得删改或者非法挪用；
（三）在出租屋的显眼位置悬挂、张贴出租屋治安和消防安全管理的有关规定，并在出租屋内摆放相关的宣传教育资料。
以小时、日为租期的出租屋还应当确保二十四小时有专职人员管理，落实来访人员登记制度。
数量下限 · 「不少于三十日」
-/
def check_acdd724711be_16 := floorMet 30
theorem rule_acdd724711be_16 (actual : Nat) : check_acdd724711be_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_acdd724711be_16 29, check_acdd724711be_16 30, check_acdd724711be_16 31) = (false, true, true) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3fd52927ae36_35 := moreThanHalf
theorem rule_3fd52927ae36_35 (total yes : Nat) :
    check_3fd52927ae36_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3fd52927ae36_35 6 3, check_3fd52927ae36_35 6 4, check_3fd52927ae36_35 5 3, check_3fd52927ae36_35 5 6, check_3fd52927ae36_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第五十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3fd52927ae36_57 := moreThanHalf
theorem rule_3fd52927ae36_57 (total yes : Nat) :
    check_3fd52927ae36_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3fd52927ae36_57 6 3, check_3fd52927ae36_57 6 4, check_3fd52927ae36_57 5 3, check_3fd52927ae36_57 5 6, check_3fd52927ae36_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第六十九条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在全体会议上作地方性法规解释草案说明。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_3fd52927ae36_69 := moreThanHalf
theorem rule_3fd52927ae36_69 (total yes : Nat) :
    check_3fd52927ae36_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3fd52927ae36_69 6 3, check_3fd52927ae36_69 6 4, check_3fd52927ae36_69 5 3, check_3fd52927ae36_69 5 6, check_3fd52927ae36_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第十四条　在历史文化街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。新建、扩建必要的基础设施和公共服务设施的，城乡规划主管部门核发建设工程规划许可证、乡村建设规划许可证前，应当征求同级文物主管部门的意见。
在历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经城乡规划主管部门会同同级文物主管部门批准。
审批前两款规定的建设活动，审批机关应当组织专家论证，并将审批事项予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不得少于二十日。利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于二十日」
-/
def check_0e2108622560_14 := floorMet 20
theorem rule_0e2108622560_14 (actual : Nat) : check_0e2108622560_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_0e2108622560_14 19, check_0e2108622560_14 20, check_0e2108622560_14 21) = (false, true, true) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第二十条　城乡规划主管部门应当组织同级住房城乡建设、文物主管部门开展历史建筑普查工作，调查核实历史建筑类型、数量、分布、质量和保护状况等情况；建筑所有权人、管理人或者使用人可以向城乡规划主管部门申报历史建筑；其他有关单位和个人可以向城乡规划主管部门推荐具有历史保护价值的建筑，或者提供有关保护线索。
对县（市）行政区域内符合本条例规定条件的建筑物、构筑物没有被认定为历史建筑的，市人民政府城乡规划主管部门可以会同同级住房城乡建设、文物主管部门向该建筑物、构筑物所在地县（市）人民政府提出认定建议。
城乡规划主管部门会同同级住房城乡建设、文物主管部门根据普查、申请、推荐和建议情况，拟定历史建筑保护名录。拟定的历史建筑保护名录应当通过论证会、听证会等方式征求有关部门、公众、建筑物所有权人和其他利害关系人的意见，组织专家咨询机构进行论证，并予以公告，公告时间不少于三十日。
拟定的历史建筑保护名录报本级人民政府核定后，在十五日之内向社会公布。
数量下限 · 「不少于三十日」
-/
def check_0e2108622560_20 := floorMet 30
theorem rule_0e2108622560_20 (actual : Nat) : check_0e2108622560_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e2108622560_20 29, check_0e2108622560_20 30, check_0e2108622560_20 31) = (false, true, true) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第二十五条　市、县（市）人民政府城乡规划主管部门应当在历史建筑核定公布后一年内，组织同级住房城乡建设、文物主管部门编制完成市区、县（市）行政区域内历史建筑保护规划，报本级人民政府批准实施。
保护规划编制过程中，市、县（市）人民政府城乡规划主管部门应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家、公众、建筑物所有权人和其他利害关系人的意见。公告的时间不得少于三十日。
编制保护规划，应当明确历史建筑保护的具体要求和控制指标。
城乡规划主管部门应当根据历史建筑保护规划出具历史建筑保护图则。历史建筑保护图则包括：
（一）位置、类型、风貌特色、历史价值等基本情况；
（二）消防、维护修缮要求；
（三）户外广告设施和招牌设置要求；
（四）合理利用指引；
（五）历史建筑保护规划要求的其他内容。
城乡规划主管部门应当将历史建筑保护规划、保护图则要求书面告知保护责任人，并与之签订保护协议，明确其保护权利与义务。
数量下限 · 「不得少于三十日」
-/
def check_0e2108622560_25 := floorMet 30
theorem rule_0e2108622560_25 (actual : Nat) : check_0e2108622560_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e2108622560_25 29, check_0e2108622560_25 30, check_0e2108622560_25 31) = (false, true, true) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第二十五条　独生子女父母年满六十周岁的，用人单位应当给予其子女每年五日的护理假；患病住院治疗的，给予其子女每年累计不超过十五日的护理假。
鼓励用人单位根据实际情况，在老年人患病住院治疗期间给予其非独生子女一定时间的护理假。
年满周岁 · 「年满六十周岁」
-/
def check_84d14424f208_25 := floorMet 60
theorem rule_84d14424f208_25 (actual : Nat) : check_84d14424f208_25 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_84d14424f208_25 59, check_84d14424f208_25 60, check_84d14424f208_25 61) = (false, true, true) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第三十三条　市和县（市、区）人民政府应当将本级留成用于社会福利的福利彩票公益金按照不低于百分之五十五的比例用于养老服务，重点支持居家社区养老服务，并随着老年人口的增加逐步提高投入比例。
鼓励和支持有条件的集体经济组织将集体经济收益按照一定比例用于居家社区养老服务。
鼓励和引导金融机构开发信贷、保险等金融产品，加大对居家社区养老服务工作的支持。
比例下限 · 「不低于百分之五十五」
-/
def check_84d14424f208_33 := fractionMin 55 100
theorem rule_84d14424f208_33 (total part : Nat) :
    check_84d14424f208_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_84d14424f208_33 100 54, check_84d14424f208_33 100 55, check_84d14424f208_33 100 56, check_84d14424f208_33 0 0, check_84d14424f208_33 100 101) =
    (false, true, true, false, false) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第四十二条　养老服务组织或者个人骗取补贴、奖励的，由县级以上人民政府民政部门责令退回，并处骗取补贴、奖励数额一倍以上三倍以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_84d14424f208_42 := scaledBand 1 3
theorem rule_84d14424f208_42 (base paid : Nat) :
    check_84d14424f208_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_84d14424f208_42 101 100, check_84d14424f208_42 101 101, check_84d14424f208_42 101 303, check_84d14424f208_42 101 304, check_84d14424f208_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文
第十一条　在市区山体保护规划编制过程中，市自然资源主管部门应当依法将规划草案及其说明等材料予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
市人民政府在批准市区山体保护规划前，应当报市人民代表大会常务委员会进行审议，并对常委会组成人员的审议意见进行研究处理。
市人民政府批准市区山体保护规划后，应当向社会公布，并报市人民代表大会常务委员会备案。
数量下限 · 「不得少于三十日」
-/
def check_9579775e6cac_11 := floorMet 30
theorem rule_9579775e6cac_11 (actual : Nat) : check_9579775e6cac_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9579775e6cac_11 29, check_9579775e6cac_11 30, check_9579775e6cac_11 31) = (false, true, true) := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第七条　新会陈皮产地保护规划报送批准前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
新会陈皮产地保护规划经批准后，应当在政府网站、新闻媒体和专门场所公告，并在政府网站长期公布。
数量下限 · 「不得少于三十日」
-/
def check_ff05701a1763_7 := floorMet 30
theorem rule_ff05701a1763_7 (actual : Nat) : check_ff05701a1763_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ff05701a1763_7 29, check_ff05701a1763_7 30, check_ff05701a1763_7 31) = (false, true, true) := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第三十四条　违反本条例第十四条第二款规定，生产经营者未如实记录、提供可供追溯相关信息的，由农业农村主管部门或者其他有关主管部门责令限期改正；逾期不改正的，可以处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_ff05701a1763_34 := ceilingMet 200000
theorem rule_ff05701a1763_34 (actual : Nat) : check_ff05701a1763_34 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_ff05701a1763_34 199999, check_ff05701a1763_34 200000, check_ff05701a1763_34 200001) = (true, true, false) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文
第四十条　违反本条例规定，雷电防护装置检测单位出具的检测报告未附有通过广东政务服务网生成的对应检测标识的，由气象主管机构责令限期改正；逾期不改正的，处三千元以下罚款。
雷电防护装置检测单位在检测中弄虚作假的，由气象主管机构按照有关法律法规予以处罚。
罚款上限 · 「三千元以下罚款」
-/
def check_253c90111840_40 := ceilingMet 300000
theorem rule_253c90111840_40 (actual : Nat) : check_253c90111840_40 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_253c90111840_40 299999, check_253c90111840_40 300000, check_253c90111840_40 300001) = (true, true, false) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第十条　对列入保护名录的海丝史迹，县级人民政府文物主管部门应当会同同级城乡规划等主管部门编制本行政区内海丝史迹保护规划。
在海丝史迹保护规划编制过程中，文物主管部门应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
海丝史迹保护规划经依法组织评审并批准后公布施行。
经批准后的保护规划，必须严格执行，不得擅自更改；确需更改的，应当报原批准机关批准。
数量下限 · 「不得少于三十日」
-/
def check_a943fb54a33d_10 := floorMet 30
theorem rule_a943fb54a33d_10 (actual : Nat) : check_a943fb54a33d_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a943fb54a33d_10 29, check_a943fb54a33d_10 30, check_a943fb54a33d_10 31) = (false, true, true) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第三十一条　违反本条例第十六条第一款规定，刻划、涂污或者损毁海丝史迹保护标志、说明牌等设施的，由公安机关责令改正，给予警告，并处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_a943fb54a33d_31 := ceilingMet 20000
theorem rule_a943fb54a33d_31 (actual : Nat) : check_a943fb54a33d_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_a943fb54a33d_31 19999, check_a943fb54a33d_31 20000, check_a943fb54a33d_31 20001) = (true, true, false) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第十五条　驾驶电动自行车上道路行驶的，应当符合下列要求：
（一）年满十六周岁。
（二）携带行驶证。
（三）驾驶人和乘坐人员规范佩戴安全头盔。
（四）按照规定悬挂号牌，保持号牌清晰、完整、无遮挡。
（五）在非机动车道内行驶；没有非机动车道的，靠车行道的右侧行驶。
（六）转弯、变更车道、靠边停车时，提前减速、注意瞭望，打转向灯或者伸手示意；转弯时让直行车辆、行人优先通行；超越前车时不得妨碍被超越车辆行驶。
（七）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；横过人行横道时，下车推行。
（八）法律法规规定的其他要求。
年满周岁 · 「年满十六周岁」
-/
def check_0ad1a04685be_15 := floorMet 16
theorem rule_0ad1a04685be_15 (actual : Nat) : check_0ad1a04685be_15 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0ad1a04685be_15 15, check_0ad1a04685be_15 16, check_0ad1a04685be_15 17) = (false, true, true) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第十六条　在道路上驾驶电动自行车，驾驶人应当遵守下列规定：
（一）不得驾驶拼装、非法加装或者改装的电动自行车。
（二）不得醉酒驾驶。
（三）不得驶入高速公路、城市快速路主干道以及其他禁止通行的区域、路段。
（四）红灯亮时，不得通行。
（五）不得超速行驶或者逆向行驶。
（六）不得实施以手持方式拨打接听电话、浏览电子设备等妨碍安全驾驶的行为。
（七）不得扶身并行、互相追逐或者曲折竞驶。
（八）在城市市区道路上不得载人，但安装有固定安全座椅的，可以附载一名身高一点二米以下儿童；在其他道路上载人不得超过一人。
（九）搭载动物需使用容器，不得牵引动物。
（十）不得从事道路客运经营活动。
（十一）法律法规规定的其他要求。
数量上限 · 「不得超过一人」
-/
def check_0ad1a04685be_16 := ceilingMet 1
theorem rule_0ad1a04685be_16 (actual : Nat) : check_0ad1a04685be_16 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0ad1a04685be_16 0, check_0ad1a04685be_16 1, check_0ad1a04685be_16 2) = (true, true, false) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第二十六条　违反本条例第二十三条规定，由公安机关责令限期改正，逾期不改正的，处以500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_27c11633c76a_26 := ceilingMet 50000
theorem rule_27c11633c76a_26 (actual : Nat) : check_27c11633c76a_26 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_27c11633c76a_26 49999, check_27c11633c76a_26 50000, check_27c11633c76a_26 50001) = (true, true, false) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第二十七条　违反本条例第二十四条规定，未及时将门楼牌恢复原状的，由公安机关责令限期改正，逾期不改正的，处以500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_27c11633c76a_27 := ceilingMet 50000
theorem rule_27c11633c76a_27 (actual : Nat) : check_27c11633c76a_27 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_27c11633c76a_27 49999, check_27c11633c76a_27 50000, check_27c11633c76a_27 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
