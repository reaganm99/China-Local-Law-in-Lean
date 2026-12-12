import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文
第八条　新建、改建、扩建农村公路时，建设单位应当提前三个工作日书面邀请公安机关交通管理部门参与交通安全设施的设计方案评审和竣（交）工验收。未经验收或者验收不合格的，不得交付使用。
提前量 · 「提前三个工作日」
-/
def check_80e786fd73f1_8 := leadDifference 3
theorem rule_80e786fd73f1_8 (actual : Nat) : check_80e786fd73f1_8 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_80e786fd73f1_8 2, check_80e786fd73f1_8 3, check_80e786fd73f1_8 4) = (-1, 0, 1) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文
第三十三条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2171a2ca3155_33 := moreThanHalf
theorem rule_2171a2ca3155_33 (total yes : Nat) :
    check_2171a2ca3155_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2171a2ca3155_33 6 3, check_2171a2ca3155_33 6 4, check_2171a2ca3155_33 5 3, check_2171a2ca3155_33 5 6, check_2171a2ca3155_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_2171a2ca3155_46 := moreThanHalf
theorem rule_2171a2ca3155_46 (total yes : Nat) :
    check_2171a2ca3155_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2171a2ca3155_46 6 3, check_2171a2ca3155_46 6 4, check_2171a2ca3155_46 5 3, check_2171a2ca3155_46 5 6, check_2171a2ca3155_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文
第六十二条　地方性法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2171a2ca3155_62 := moreThanHalf
theorem rule_2171a2ca3155_62 (total yes : Nat) :
    check_2171a2ca3155_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2171a2ca3155_62 6 3, check_2171a2ca3155_62 6 4, check_2171a2ca3155_62 5 3, check_2171a2ca3155_62 5 6, check_2171a2ca3155_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第十三条　城市绿地系统规划的城市绿化指标应当达到如下标准：城市建成区绿化覆盖率不低于百分之四十，绿地率不低于
百分之三十五，人均公园绿地面积不低于十一平方米。
编制绿地系统规划，应当加强公园、游园、街头绿地建设，在三百米半径内规划建设一处二千平方米以上的绿地，五百米半径内规划建设一处五千平方米以上的游园，二千米半径内规划建
设一处十万平方米以上的综合公园。
比例下限 · 「不低于百分之四十」
-/
def check_49d37d16ddd2_13 := fractionMin 40 100
theorem rule_49d37d16ddd2_13 (total part : Nat) :
    check_49d37d16ddd2_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_49d37d16ddd2_13 100 39, check_49d37d16ddd2_13 100 40, check_49d37d16ddd2_13 100 41, check_49d37d16ddd2_13 0 0, check_49d37d16ddd2_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第十四条　新建城市道路的绿地指标按照以下规定执行：
（一）园林景观路的绿地率不低于百分之四十；
（二） 红线宽度大于五十米的道路绿地率不低于百分之三十；
（三）红线宽度在四十至五十米的道路绿地率不低于百分之
二十五；
（四） 红线宽度小于四十米的道路绿地率不低于百分之二十。
比例下限 · 「不低于百分之四十」
-/
def check_49d37d16ddd2_14 := fractionMin 40 100
theorem rule_49d37d16ddd2_14 (total part : Nat) :
    check_49d37d16ddd2_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_49d37d16ddd2_14 100 39, check_49d37d16ddd2_14 100 40, check_49d37d16ddd2_14 100 41, check_49d37d16ddd2_14 0 0, check_49d37d16ddd2_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第十五条　新建建设工程项目绿地指标按照以下规定执行：
（一）居住区的绿地率不低于百分之三十；
（二）交通枢纽、商业中心的绿地率不低于百分之二十；
（三）机关团体、中小学校、医院、公共文化设施等的绿地
率不低于百分之三十五；
（四）高等院校、疗养院等的绿地率不低于百分之四十；
（五）铁路、河道等两侧的绿地宽度不少于三十米。
本条第一款第一项至四项规定属于旧城改造的，绿地率可以
降低五个百分点。
立体绿化可以按照规定折算绿地面积。
数量下限 · 「不少于三十米」
-/
def check_49d37d16ddd2_15 := floorMet 30
theorem rule_49d37d16ddd2_15 (actual : Nat) : check_49d37d16ddd2_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_49d37d16ddd2_15 29, check_49d37d16ddd2_15 30, check_49d37d16ddd2_15 31) = (false, true, true) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第三十四条　违反本条例第二十二条第三项规定，建设单位未按照附属绿化工程设计方案施工的，责令停止施工、限期改正或者采取其他补救措施；建设单位未在主体工程竣工后的第一个绿化季节内完成附属绿化工程的，责令限期完成，逾期未完成的，
处未完成绿地建设预算费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_49d37d16ddd2_34 := scaledBand 1 3
theorem rule_49d37d16ddd2_34 (base paid : Nat) :
    check_49d37d16ddd2_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_49d37d16ddd2_34 101 100, check_49d37d16ddd2_34 101 101, check_49d37d16ddd2_34 101 303, check_49d37d16ddd2_34 101 304, check_49d37d16ddd2_34 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
