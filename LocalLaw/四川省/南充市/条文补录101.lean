import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文
第三十八条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d463517bf8b4_38 := moreThanHalf
theorem rule_d463517bf8b4_38 (total yes : Nat) :
    check_d463517bf8b4_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d463517bf8b4_38 6 3, check_d463517bf8b4_38 6 4, check_d463517bf8b4_38 5 3, check_d463517bf8b4_38 5 6, check_d463517bf8b4_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文
第五十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d463517bf8b4_57 := moreThanHalf
theorem rule_d463517bf8b4_57 (total yes : Nat) :
    check_d463517bf8b4_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d463517bf8b4_57 6 3, check_d463517bf8b4_57 6 4, check_d463517bf8b4_57 5 3, check_d463517bf8b4_57 5 6, check_d463517bf8b4_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十三条　任何单位和个人不得擅自占用城市绿地，因建设或者其他特殊情况需要临时占用城市绿地的，应当经城市园林绿化主管部门同意。
临时占用城市绿地期限不得超过一年，占用期满后应当恢复原状。
数量上限 · 「不得超过一年」
-/
def check_76e0923632b9_23 := ceilingMet 1
theorem rule_76e0923632b9_23 (actual : Nat) : check_76e0923632b9_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_76e0923632b9_23 0, check_76e0923632b9_23 1, check_76e0923632b9_23 2) = (true, true, false) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十七条　违反本条例第十五条第一款规定，建设单位未按照规定期限完成绿化工程建设的，责令限期完成；逾期未完成的，处以未完成绿化工程预算费用一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_76e0923632b9_27 := scaledBand 1 2
theorem rule_76e0923632b9_27 (base paid : Nat) :
    check_76e0923632b9_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_76e0923632b9_27 101 100, check_76e0923632b9_27 101 101, check_76e0923632b9_27 101 202, check_76e0923632b9_27 101 203, check_76e0923632b9_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第二十八条　按照规划设置的车位（库），应当首先满足本物业服务区域内业主的购买和承租需要。
建设单位应当公开未出售或者未附赠的车位（库）信息，业主要求承租的，建设单位不得拒绝。车位（库）有空余的，经公示后，可以出租给业主以外的单位或者个人，每次租期不得超过十二个月。
数量上限 · 「不得超过十二个月」
-/
def check_9f4dbcbcf9e2_28 := ceilingMet 12
theorem rule_9f4dbcbcf9e2_28 (actual : Nat) : check_9f4dbcbcf9e2_28 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_9f4dbcbcf9e2_28 11, check_9f4dbcbcf9e2_28 12, check_9f4dbcbcf9e2_28 13) = (true, true, false) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第二十九条　建设单位、物业服务人确需调整车位（库）出租和车辆停放服务费标准的，应当提前三个月与业主委员会或者业主代表协商价格调整方案，合理确定价格涨跌幅，不得超过同一地区、同一期间、同一档次、同种商品或者服务的市场平均价格的合理幅度。价格调整方案应当经业主大会共同决定。
提前量 · 「提前三个月」
-/
def check_9f4dbcbcf9e2_29 := leadDifference 3
theorem rule_9f4dbcbcf9e2_29 (actual : Nat) : check_9f4dbcbcf9e2_29 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_9f4dbcbcf9e2_29 2, check_9f4dbcbcf9e2_29 3, check_9f4dbcbcf9e2_29 4) = (-1, 0, 1) := by decide

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文
第十条　红色资源的认定应当按照下列程序进行：
（一）市、县（市、区）有关部门按照各自职责向同级红色资源保护传承联席会议提交拟列入红色资源名录的综合意见和资料；
（二）红色资源保护传承联席会议应当遵循公开、公平、公正的原则，组织红色资源保护传承专家委员会按照红色资源认定标准和认定办法进行评审，拟订红色资源名录的建议名单并向社会公示，公示时间不得少于三十日；
（三）公示期满后，红色资源保护传承联席会议提出红色资源建议名录，由本级人民政府核定后公布。
数量下限 · 「不得少于三十日」
-/
def check_fc50e20508c1_10 := floorMet 30
theorem rule_fc50e20508c1_10 (actual : Nat) : check_fc50e20508c1_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fc50e20508c1_10 29, check_fc50e20508c1_10 30, check_fc50e20508c1_10 31) = (false, true, true) := by decide

end LocalLaw.Supplement
