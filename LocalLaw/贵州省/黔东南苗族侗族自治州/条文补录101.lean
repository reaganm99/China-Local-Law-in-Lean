import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第十七条　自治条例、单行条例、地方性法规的草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决。
自治条例由全体代表的三分之二以上通过，单行条例和地方性法规由全体代表过半数通过。
过半数 · 「过半数」
-/
def check_0e5a96aecc88_17 := moreThanHalf
theorem rule_0e5a96aecc88_17 (total yes : Nat) :
    check_0e5a96aecc88_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e5a96aecc88_17 6 3, check_0e5a96aecc88_17 6 4, check_0e5a96aecc88_17 5 3, check_0e5a96aecc88_17 5 6, check_0e5a96aecc88_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第二十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案及其说明等向社会公布、征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_0e5a96aecc88_26 := floorMet 30
theorem rule_0e5a96aecc88_26 (actual : Nat) : check_0e5a96aecc88_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e5a96aecc88_26 29, check_0e5a96aecc88_26 30, check_0e5a96aecc88_26 31) = (false, true, true) := by decide

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第三十二条　地方性法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见提出地方性法规草案表决稿，由主任会议决定，提请常务委员会全体会议表决。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会全体会议单独表决。
单独表决的条款经常务委员会全体会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
提请常务委员会全体会议表决的地方性法规草案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0e5a96aecc88_32 := moreThanHalf
theorem rule_0e5a96aecc88_32 (total yes : Nat) :
    check_0e5a96aecc88_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e5a96aecc88_32 6 3, check_0e5a96aecc88_32 6 4, check_0e5a96aecc88_32 5 3, check_0e5a96aecc88_32 5 6, check_0e5a96aecc88_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第四十五条　自治州制定的自治条例、单行条例、地方性法规，需要进一步明确具体含义或者自治条例、单行条例、地方性法规制定后出现新的情况，需要明确适用依据的，由常务委员会负责解释。
法制委员会会同有关专门委员会根据具体情况，研究拟订自治条例、单行条例、地方性法规解释草案，由主任会议决定列入常务委员会会议议程。经过会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出解释草案表决稿。解释草案表决稿由常务委员会全体组成人员的过半数通过，并报省人民代表大会常务委员会批准。
常务委员会的法规解释同自治条例、单行条例、地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_0e5a96aecc88_45 := moreThanHalf
theorem rule_0e5a96aecc88_45 (total yes : Nat) :
    check_0e5a96aecc88_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e5a96aecc88_45 6 3, check_0e5a96aecc88_45 6 4, check_0e5a96aecc88_45 5 3, check_0e5a96aecc88_45 5 6, check_0e5a96aecc88_45 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
