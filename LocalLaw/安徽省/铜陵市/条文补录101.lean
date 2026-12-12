import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_18a350655311_15 := moreThanHalf
theorem rule_18a350655311_15 (total yes : Nat) :
    check_18a350655311_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18a350655311_15 6 3, check_18a350655311_15 6 4, check_18a350655311_15 5 3, check_18a350655311_15 5 6, check_18a350655311_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会会议两次审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审议意见或者审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_18a350655311_18 := moreThanHalf
theorem rule_18a350655311_18 (total yes : Nat) :
    check_18a350655311_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18a350655311_18 6 3, check_18a350655311_18 6 4, check_18a350655311_18 5 3, check_18a350655311_18 5 6, check_18a350655311_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_18a350655311_29 := moreThanHalf
theorem rule_18a350655311_29 (total yes : Nat) :
    check_18a350655311_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18a350655311_29 6 3, check_18a350655311_29 6 4, check_18a350655311_29 5 3, check_18a350655311_29 5 6, check_18a350655311_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十一条　违反本条例第九条第一款规定，排水户未取得排水许可证向城市生活污水排放设施排放生活污水的，由城市生活污水排放主管部门责令停止违法行为，限期采取治理措施，补办排水许可证，城市管理行政执法部门可以处五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五十万元以下罚款」
-/
def check_0ab94f3eed60_21 := ceilingMet 50000000
theorem rule_0ab94f3eed60_21 (actual : Nat) : check_0ab94f3eed60_21 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_0ab94f3eed60_21 49999999, check_0ab94f3eed60_21 50000000, check_0ab94f3eed60_21 50000001) = (true, true, false) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文
第十二条　建设项目应当按照规划安排绿化用地，其绿地率应达到下列标准：
（一）新建居住区不得低于百分之三十五；
（二）新建城市道路绿地率应符合下列规定：红线宽度大于五十米的道路绿地率不得低于百分之三十；红线宽度在四十至五十米的道路绿地率不得低于百分之二十五；红线宽度小于四十米的道路绿地率不得低于百分之二十；
（三）机关团体、文化娱乐、教育体育、卫生、科研院所等不得低于百分之三十五；
（四）商业、金融、交通枢纽、市政公用设施等不得低于百分之二十；
（五）新建工业项目应当不低于百分之十；有大气、噪声等污染的应当不低于百分之十五。
属于旧城改造项目的，前款规定的绿地率可以降低五个百分点。
商住建筑等混合功能建设项目，其绿地率按照所含类别的最高比例确定。
城市绿化规划建设标准等国家标准作出调整的，市人民政府应当作相应的调整。
比例下限 · 「不得低于百分之二十五」
-/
def check_118ab32d3244_12 := fractionMin 25 100
theorem rule_118ab32d3244_12 (total part : Nat) :
    check_118ab32d3244_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_118ab32d3244_12 100 24, check_118ab32d3244_12 100 25, check_118ab32d3244_12 100 26, check_118ab32d3244_12 0 0, check_118ab32d3244_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文
第十六条　城市道路应当栽植行道树。行道树应当选择适宜的树种，主干道行道树胸径不得小于十二厘米，其他道路行道树胸径不得小于八厘米。人行道的乔木覆盖率不得低于百分之七十。
行道树栽植应当符合行车视线、行车净空和行人通行的要求。
道路红线外两侧零星空地，由道路建设单位同步实施绿化。
比例下限 · 「不得低于百分之七十」
-/
def check_118ab32d3244_16 := fractionMin 70 100
theorem rule_118ab32d3244_16 (total part : Nat) :
    check_118ab32d3244_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_118ab32d3244_16 100 69, check_118ab32d3244_16 100 70, check_118ab32d3244_16 100 71, check_118ab32d3244_16 0 0, check_118ab32d3244_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文
第二十一条　城市绿化行政主管部门应当跟踪监督城市绿化工程的工程质量。
城市绿化工程开工前，建设单位应当到城市绿化行政主管部门办理质量监督手续。
前款规定的项目完工后，建设单位应当通知城市绿化行政主管部门，城市绿化行政主管部门或者其委托的质量安全监督机构应当按照有关规定监督工程竣工验收，出具工程质量监督报告，并纳入城市绿化市场主体信用记录。
城市绿化工程施工合同应当约定施工保修养护期，一般不少于一年。保修养护期满，城市绿化行政主管部门应当监督做好工程移交，及时进行工程质量综合评价，评价结果应纳入城市绿化市场主体信用记录。
数量下限 · 「不少于一年」
-/
def check_118ab32d3244_21 := floorMet 1
theorem rule_118ab32d3244_21 (actual : Nat) : check_118ab32d3244_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_118ab32d3244_21 0, check_118ab32d3244_21 1, check_118ab32d3244_21 2) = (false, true, true) := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第二十二条　违反本条例第十一条规定，销售不符合标准的机动车和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由市场监督管理部门责令改正，没收产品和违法所得，并处货值金额一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_d9ed3b481b33_22 := scaledBand 1 5
theorem rule_d9ed3b481b33_22 (base paid : Nat) :
    check_d9ed3b481b33_22 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d9ed3b481b33_22 101 100, check_d9ed3b481b33_22 101 101, check_d9ed3b481b33_22 101 505, check_d9ed3b481b33_22 101 506, check_d9ed3b481b33_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第十三条　餐厨垃圾的收集、运输、处置企业不得擅自停业、歇业；确需停业、歇业的，应当提前六个月向城市管理部门书面报告，并提交收集、运输、处置应急处理方案，经同意后方可停业、歇业。
提前量 · 「提前六个月」
-/
def check_0a50ec50996c_13 := leadDifference 6
theorem rule_0a50ec50996c_13 (actual : Nat) : check_0a50ec50996c_13 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_0a50ec50996c_13 5, check_0a50ec50996c_13 6, check_0a50ec50996c_13 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
