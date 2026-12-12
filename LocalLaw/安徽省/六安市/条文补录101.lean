import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文
第十四条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_db41dffc243e_14 := moreThanHalf
theorem rule_db41dffc243e_14 (total yes : Nat) :
    check_db41dffc243e_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_db41dffc243e_14 6 3, check_db41dffc243e_14 6 4, check_db41dffc243e_14 5 3, check_db41dffc243e_14 5 6, check_db41dffc243e_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文
第十七条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应当根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_db41dffc243e_17 := moreThanHalf
theorem rule_db41dffc243e_17 (total yes : Nat) :
    check_db41dffc243e_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_db41dffc243e_17 6 3, check_db41dffc243e_17 6 4, check_db41dffc243e_17 5 3, check_db41dffc243e_17 5 6, check_db41dffc243e_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文
第二十八条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_db41dffc243e_28 := moreThanHalf
theorem rule_db41dffc243e_28 (total yes : Nat) :
    check_db41dffc243e_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_db41dffc243e_28 6 3, check_db41dffc243e_28 6 4, check_db41dffc243e_28 5 3, check_db41dffc243e_28 5 6, check_db41dffc243e_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第三十二条　物业服务企业退出物业项目时，业主大会仍未选聘到物业服务企业的，经业主委员会申请，街道办事处、乡镇人民政府应当进行应急管理。居（村）民委员会可以在街道办事处、乡镇人民政府指导和监督下，根据应急管理的需要负责组织不超过六个月的基本保洁、秩序维护等服务，物业管理费用由业主承担。超过六个月仍未选聘到物业服务企业的，经业主委员会申请，由街道办事处、乡镇人民政府组织业主聘请物业服务企业实施物业管理或者组织业主自行管理。
数量上限 · 「不超过六个月」
-/
def check_f884e4c798b8_32 := ceilingMet 6
theorem rule_f884e4c798b8_32 (actual : Nat) : check_f884e4c798b8_32 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f884e4c798b8_32 5, check_f884e4c798b8_32 6, check_f884e4c798b8_32 7) = (true, true, false) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第三十五条　物业服务企业应当将收取的物业公共服务费按照不低于百分之十的比例独立建账，专项用于物业共用部位、共用设施设备日常维修养护，每年公布一次收支使用情况，接受业主、业主委员会监督。物业服务企业撤出后，将剩余部分按照规定一并移交。
物业服务企业按照物业服务合同约定负责物业管理区域内共用部位、共用设施设备日常维修养护，费用从前款规定的专项费用中列支。
比例下限 · 「不低于百分之十」
-/
def check_f884e4c798b8_35 := fractionMin 10 100
theorem rule_f884e4c798b8_35 (total part : Nat) :
    check_f884e4c798b8_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_f884e4c798b8_35 100 9, check_f884e4c798b8_35 100 10, check_f884e4c798b8_35 100 11, check_f884e4c798b8_35 0 0, check_f884e4c798b8_35 100 101) =
    (false, true, true, false, false) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第四十条　物业管理区域内规划用于停放汽车的车位、车库，应当首先满足本区域内业主需要，其归属由当事人通过出售、附赠或者出租的方式约定。车位、车库数量低于物业管理区域内的房屋套数时，原则上每户业主只能购买或者租用一个车位、车库。
建设单位未出售或者未附赠的车位、车库，应当公开；业主要求承租的，建设单位不得拒绝。
在首先满足本物业管理区域内业主的购买和承租需要后还有多余车位、车库的，建设单位可以出租给本物业管理区域外的使用人，但租赁期限不得超过六个月。
物业管理区域内依法配建的人民防空工程平时用作停车位的，应当向全体业主开放，建设单位不得将停车位出售、附赠；人民防空工程平时用作停车位收取的停车费、租金，应当保障该人民防空工程的维护管理和停车管理的必要支出。
业主委员会或者物业服务企业应当将停车位的出售、出租情况在物业管理区域显著位置公示，接受业主监督。
车主对车辆停放有保管要求的，应当与物业服务企业另行签订保管服务合同。
数量上限 · 「不得超过六个月」
-/
def check_f884e4c798b8_40 := ceilingMet 6
theorem rule_f884e4c798b8_40 (actual : Nat) : check_f884e4c798b8_40 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f884e4c798b8_40 5, check_f884e4c798b8_40 6, check_f884e4c798b8_40 7) = (true, true, false) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十一条　电梯维护保养单位应当严格执行安全技术规范，对其维护保养电梯的安全性能负责，履行下列义务：
（一）根据电梯安全技术规范相关要求，制定维护保养计划与方案；
（二）在维护保养期间采取围蔽、警示等安全防护措施；
（三）发现电梯存在事故隐患，及时告知电梯使用单位，并提出整改意见，存在严重事故隐患的，立即向所在地市场监督管理部门以及街道办事处或者乡镇人民政府报告；
（四）建立日常维护保养和故障处置记录，在电梯显著位置公示，并实时传输至电梯安全信息化监管系统；
（五）由本单位人员开展维护保养作业，至少一人持证；
（六）按照规定对维护保养作业人员进行安全教育和技能培训；
（七）公布应急救援电话，制定电梯应急措施和救援预案并组织演练；
（八）实行二十四小时值班制度，接到电梯故障或者事故报告后，及时予以排除，发生电梯困人故障的，在规定时间内抵达现场，并实施救援；
（九）法律、法规和安全技术规范规定的其他义务。
电梯维护保养单位不得采用更改软件程序、变动硬件设施等方式设置技术障碍，或者将不符合电梯安全技术规范的零部件用于电梯维护保养。
数量下限 · 「至少一人」
-/
def check_20a50979c7ae_11 := floorMet 1
theorem rule_20a50979c7ae_11 (actual : Nat) : check_20a50979c7ae_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_20a50979c7ae_11 0, check_20a50979c7ae_11 1, check_20a50979c7ae_11 2) = (false, true, true) := by decide

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文
第十八条　乡镇人民政府、街道办事处设立的人民调解委员会应当选聘不少于两名专职人民调解员。
鼓励和支持公道正派、热心调解、群众认可的社会人士、专业人员和有法律工作经历的退休人员等参与调解。
数量下限 · 「不少于两名」
-/
def check_9f4c4a6d8c16_18 := floorMet 2
theorem rule_9f4c4a6d8c16_18 (actual : Nat) : check_9f4c4a6d8c16_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9f4c4a6d8c16_18 1, check_9f4c4a6d8c16_18 2, check_9f4c4a6d8c16_18 3) = (false, true, true) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文
第二十九条　违反本条例第十三条第三款规定，刻划、涂污、损毁或者擅自设置、移动、拆除革命遗址遗迹保护标识的，由文化和旅游部门责令改正，恢复原状，并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_11cf1ac2f1c6_29 := ceilingMet 20000
theorem rule_11cf1ac2f1c6_29 (actual : Nat) : check_11cf1ac2f1c6_29 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_11cf1ac2f1c6_29 19999, check_11cf1ac2f1c6_29 20000, check_11cf1ac2f1c6_29 20001) = (true, true, false) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文
第三十条　违反本条例第十八条第一款规定，刻划、涂污革命遗址遗迹，由文化和旅游部门责令改正，恢复原状，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_11cf1ac2f1c6_30 := ceilingMet 20000
theorem rule_11cf1ac2f1c6_30 (actual : Nat) : check_11cf1ac2f1c6_30 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_11cf1ac2f1c6_30 19999, check_11cf1ac2f1c6_30 20000, check_11cf1ac2f1c6_30 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
