import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十六条　违反本条例第二十一条第二款规定，由环境保护主管部门责令改正，对个人并处二百元以下的罚款，对单位并处一千元以下的罚款；造成界碑、界桩、警示标志、隔离防护设施和视频监控设备损毁的，还应当依法承担赔偿责任。
罚款上限 · 「二百元以下的罚款」
-/
def check_2b5c4e9dd3b9_36 := ceilingMet 20000
theorem rule_2b5c4e9dd3b9_36 (actual : Nat) : check_2b5c4e9dd3b9_36 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_2b5c4e9dd3b9_36 19999, check_2b5c4e9dd3b9_36 20000, check_2b5c4e9dd3b9_36 20001) = (true, true, false) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文
第十五条　单户农村村民住房建设层数不得超过三层，房屋檐口高度不得超过十一米，建筑面积不得超过三百五十平方米。
数量上限 · 「不得超过十一米」
-/
def check_62e80ebdc2cd_15 := ceilingMet 11
theorem rule_62e80ebdc2cd_15 (actual : Nat) : check_62e80ebdc2cd_15 actual = true ↔ actual - 11 = 0 :=
  ceiling_excess 11 actual
example : (check_62e80ebdc2cd_15 10, check_62e80ebdc2cd_15 11, check_62e80ebdc2cd_15 12) = (true, true, false) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_f74f5f7998ea_39 := floorMet 30
theorem rule_f74f5f7998ea_39 (actual : Nat) : check_f74f5f7998ea_39 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f74f5f7998ea_39 29, check_f74f5f7998ea_39 30, check_f74f5f7998ea_39 31) = (false, true, true) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文
第四十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出修改意见的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f74f5f7998ea_43 := moreThanHalf
theorem rule_f74f5f7998ea_43 (total yes : Nat) :
    check_f74f5f7998ea_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f74f5f7998ea_43 6 3, check_f74f5f7998ea_43 6 4, check_f74f5f7998ea_43 5 3, check_f74f5f7998ea_43 5 6, check_f74f5f7998ea_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文
第五十三条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f74f5f7998ea_53 := moreThanHalf
theorem rule_f74f5f7998ea_53 (total yes : Nat) :
    check_f74f5f7998ea_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f74f5f7998ea_53 6 3, check_f74f5f7998ea_53 6 4, check_f74f5f7998ea_53 5 3, check_f74f5f7998ea_53 5 6, check_f74f5f7998ea_53 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
