import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_dfa8fd5d6c45_25 := moreThanHalf
theorem rule_dfa8fd5d6c45_25 (total yes : Nat) :
    check_dfa8fd5d6c45_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dfa8fd5d6c45_25 6 3, check_dfa8fd5d6c45_25 6 4, check_dfa8fd5d6c45_25 5 3, check_dfa8fd5d6c45_25 5 6, check_dfa8fd5d6c45_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文
第四十条　法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见提出法规草案表决稿，经主任会议决定，提请常务委员会会议表决。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
提请常务委员会全体会议表决的法规草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_dfa8fd5d6c45_40 := moreThanHalf
theorem rule_dfa8fd5d6c45_40 (total yes : Nat) :
    check_dfa8fd5d6c45_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dfa8fd5d6c45_40 6 3, check_dfa8fd5d6c45_40 6 4, check_dfa8fd5d6c45_40 5 3, check_dfa8fd5d6c45_40 5 6, check_dfa8fd5d6c45_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文
第四十六条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_dfa8fd5d6c45_46 := moreThanHalf
theorem rule_dfa8fd5d6c45_46 (total yes : Nat) :
    check_dfa8fd5d6c45_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dfa8fd5d6c45_46 6 3, check_dfa8fd5d6c45_46 6 4, check_dfa8fd5d6c45_46 5 3, check_dfa8fd5d6c45_46 5 6, check_dfa8fd5d6c45_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第十五条　在梵净山内村寨规划区内进行居民住宅、乡村公共设施、公益事业等建设单位和个人应当依法取得乡村建设规划许可证。
原有居民确需新建住宅的，宅基地用地面积和建筑面积不得超过省规定的标准，房屋高度不得超过12米，建筑风格应当体现地方特色和民族特征，与周围景观和自然环境相协调。
数量上限 · 「不得超过12米」
-/
def check_8ecb6571db9f_15 := ceilingMet 12
theorem rule_8ecb6571db9f_15 (actual : Nat) : check_8ecb6571db9f_15 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_8ecb6571db9f_15 11, check_8ecb6571db9f_15 12, check_8ecb6571db9f_15 13) = (true, true, false) := by decide

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文
第十五条　下列区域除可以建设市政、交通、农业、文体、旅游等基础设施和经依法批准的农村村民符合一户一宅条件且只能在原宅基地上拆除危旧房屋重建住宅外，禁止新建、扩建建（构）筑物及其他设施：
（一）慢行绿道至河岸的区域；
（二）慢行绿道靠山一侧边缘线退让10米的区域。
前款第二项规定区域的退让距离至河岸不足50米的，退让河岸的距离不少于50米。
数量下限 · 「不少于50米」
-/
def check_fb2863c7aff1_15 := floorMet 50
theorem rule_fb2863c7aff1_15 (actual : Nat) : check_fb2863c7aff1_15 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_fb2863c7aff1_15 49, check_fb2863c7aff1_15 50, check_fb2863c7aff1_15 51) = (false, true, true) := by decide

end LocalLaw.Supplement
