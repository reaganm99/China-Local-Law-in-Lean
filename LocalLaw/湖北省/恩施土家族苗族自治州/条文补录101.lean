import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e974b325f56d_30 := moreThanHalf
theorem rule_e974b325f56d_30 (total yes : Nat) :
    check_e974b325f56d_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e974b325f56d_30 6 3, check_e974b325f56d_30 6 4, check_e974b325f56d_30 5 3, check_e974b325f56d_30 5 6, check_e974b325f56d_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第四十二条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_e974b325f56d_42 := floorMet 30
theorem rule_e974b325f56d_42 (actual : Nat) : check_e974b325f56d_42 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e974b325f56d_42 29, check_e974b325f56d_42 30, check_e974b325f56d_42 31) = (false, true, true) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第四十八条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_e974b325f56d_48 := moreThanHalf
theorem rule_e974b325f56d_48 (total yes : Nat) :
    check_e974b325f56d_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e974b325f56d_48 6 3, check_e974b325f56d_48 6 4, check_e974b325f56d_48 5 3, check_e974b325f56d_48 5 6, check_e974b325f56d_48 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
