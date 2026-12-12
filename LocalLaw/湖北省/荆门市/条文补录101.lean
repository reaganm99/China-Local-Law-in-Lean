import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第二十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，经市人民代表大会全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fcaf3647d60e_27 := moreThanHalf
theorem rule_fcaf3647d60e_27 (total yes : Nat) :
    check_fcaf3647d60e_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fcaf3647d60e_27 6 3, check_fcaf3647d60e_27 6 4, check_fcaf3647d60e_27 5 3, check_fcaf3647d60e_27 5 6, check_fcaf3647d60e_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当将地方性法规草案发送县级人民代表大会常务委员会、相关领域的人民代表大会代表以及有关机关、团体、组织、基层立法联系点和专家等征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_fcaf3647d60e_39 := floorMet 30
theorem rule_fcaf3647d60e_39 (actual : Nat) : check_fcaf3647d60e_39 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fcaf3647d60e_39 29, check_fcaf3647d60e_39 30, check_fcaf3647d60e_39 31) = (false, true, true) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于地方性法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_fcaf3647d60e_46 := moreThanHalf
theorem rule_fcaf3647d60e_46 (total yes : Nat) :
    check_fcaf3647d60e_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fcaf3647d60e_46 6 3, check_fcaf3647d60e_46 6 4, check_fcaf3647d60e_46 5 3, check_fcaf3647d60e_46 5 6, check_fcaf3647d60e_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第十四条　未经县级以上人民政府同意，建筑垃圾处理场不得关闭或者拒绝受纳本行政区域的建筑垃圾。
达到设计容量或者因其他原因无法继续受纳建筑垃圾的，应当提前三个月报告所在地县级城市管理主管部门，由县级城市管理主管部门会同生态环境主管部门现场勘查确认，报县级以上人民政府同意后向社会公布。
经同意关闭的建筑垃圾处理场，应当按照相关技术规范封场平整、复垦或者绿化。
提前量 · 「提前三个月」
-/
def check_7d02ce5c07da_14 := leadDifference 3
theorem rule_7d02ce5c07da_14 (actual : Nat) : check_7d02ce5c07da_14 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7d02ce5c07da_14 2, check_7d02ce5c07da_14 3, check_7d02ce5c07da_14 4) = (-1, 0, 1) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第二十条　城市管理主管部门负责户外广告的设置规划和监督管理工作。市场监督管理部门负责户外广告内容的监督管理工作。
户外广告的设置应当符合专项规划、技术规范和国家城市容貌标准，使用的文字准确，商标、图案内容合法，符合公共道德规范。户外广告内容中公益宣传内容所占面积或者时间比例，不得低于百分之五。
任何单位和个人未经批准不得设置大型户外广告。禁止设置移动式灯箱广告牌、悬挂影响城市容貌或者公共安全的横幅、条幅。
比例下限 · 「不得低于百分之五」
-/
def check_0369012b6af4_20 := fractionMin 5 100
theorem rule_0369012b6af4_20 (total part : Nat) :
    check_0369012b6af4_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_0369012b6af4_20 100 4, check_0369012b6af4_20 100 5, check_0369012b6af4_20 100 6, check_0369012b6af4_20 0 0, check_0369012b6af4_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十一条　违反本条例第二十三条第二款规定，农贸市场开办者不按照规定划行归市、不履行环境卫生责任以及市场内部出现占道经营、超出摊位和门店范围经营、车辆乱停乱放的，由农贸市场管理主管部门责令改正，可以处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_0369012b6af4_61 := ceilingMet 2000000
theorem rule_0369012b6af4_61 (actual : Nat) : check_0369012b6af4_61 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0369012b6af4_61 1999999, check_0369012b6af4_61 2000000, check_0369012b6af4_61 2000001) = (true, true, false) := by decide

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文
第十五条　经加装主体提出，所在地村民委员会或者居民委员会应当在拟加装电梯的住宅单元楼道口、小区公示栏等显著位置，公示既有住宅加装电梯设计方案、业主同意加装电梯的证明材料等资料。公示期不少于七个工作日。
公示期间，村民委员会或者居民委员会应当收集利害关系人的意见；公示期满，无异议、异议不成立或者异议成立但经调解达成共识的，由村民委员会或者居民委员会出具公示意见单，连同前款规定的公示资料，提交至县级人民政府住房主管部门。
数量下限 · 「不少于七个工作日」
-/
def check_4f107cc1857d_15 := floorMet 7
theorem rule_4f107cc1857d_15 (actual : Nat) : check_4f107cc1857d_15 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_4f107cc1857d_15 6, check_4f107cc1857d_15 7, check_4f107cc1857d_15 8) = (false, true, true) := by decide

end LocalLaw.Supplement
