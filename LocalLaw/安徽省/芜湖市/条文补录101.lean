import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_abaac634bcf3_15 := moreThanHalf
theorem rule_abaac634bcf3_15 (total yes : Nat) :
    check_abaac634bcf3_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abaac634bcf3_15 6 3, check_abaac634bcf3_15 6 4, check_abaac634bcf3_15 5 3, check_abaac634bcf3_15 5 6, check_abaac634bcf3_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，听取或者印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应当根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_abaac634bcf3_18 := moreThanHalf
theorem rule_abaac634bcf3_18 (total yes : Nat) :
    check_abaac634bcf3_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abaac634bcf3_18 6 3, check_abaac634bcf3_18 6 4, check_abaac634bcf3_18 5 3, check_abaac634bcf3_18 5 6, check_abaac634bcf3_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_abaac634bcf3_29 := moreThanHalf
theorem rule_abaac634bcf3_29 (total yes : Nat) :
    check_abaac634bcf3_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abaac634bcf3_29 6 3, check_abaac634bcf3_29 6 4, check_abaac634bcf3_29 5 3, check_abaac634bcf3_29 5 6, check_abaac634bcf3_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
原文
第十三条　物业服务企业、宾馆、酒店等单位违反本条例第六条第二款规定，对服务区域内违法燃放烟花爆竹的行为未及时予以劝阻或者劝阻不成后未向公安机关报告的，由公安机关责令改正，可以给予警告或者处以五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_20cef27b6b12_13 := ceilingMet 50000
theorem rule_20cef27b6b12_13 (actual : Nat) : check_20cef27b6b12_13 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_20cef27b6b12_13 49999, check_20cef27b6b12_13 50000, check_20cef27b6b12_13 50001) = (true, true, false) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第三十条　瓶装燃气用户违反本条例第十八条第一项规定，安装、使用不符合气源要求的燃气燃烧器具的，由城市管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「十万元以下罚款」
-/
def check_ad0bf28ba75d_30 := ceilingMet 10000000
theorem rule_ad0bf28ba75d_30 (actual : Nat) : check_ad0bf28ba75d_30 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ad0bf28ba75d_30 9999999, check_ad0bf28ba75d_30 10000000, check_ad0bf28ba75d_30 10000001) = (true, true, false) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第十八条　电梯维护保养单位应当履行下列义务：
（一）制定维护保养计划与方案；
（二）在维护保养期间采取围蔽、警示等安全防护措施；
（三）发现电梯存在事故隐患，及时告知电梯使用单位；
（四）发现电梯存在严重事故隐患，及时向电梯所在地负责特种设备安全监督管理的部门报告；
（五）真实、准确地记录维护保养情况；
（六）对维护保养作业人员进行安全教育与培训；
（七）法律、法规、规章及安全技术规范规定的其他义务。
电梯维护保养的频次和项目由电梯维护保养单位与电梯使用单位协商确定，但不得违反安全技术规范及相关标准中的强制性规定，且两次维护保养之间的最长间隔时间不得超过十五日。
数量上限 · 「不得超过十五日」
-/
def check_6ff06faa899d_18 := ceilingMet 15
theorem rule_6ff06faa899d_18 (actual : Nat) : check_6ff06faa899d_18 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_6ff06faa899d_18 14, check_6ff06faa899d_18 15, check_6ff06faa899d_18 16) = (true, true, false) := by decide

end LocalLaw.Supplement
