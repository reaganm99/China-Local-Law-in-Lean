import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文
第二十七条　  法规草案经各代表团审议后，由自治州人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由大会主席团提请自治州人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_73c48b1aaf1b_27 := moreThanHalf
theorem rule_73c48b1aaf1b_27 (total yes : Nat) :
    check_73c48b1aaf1b_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_73c48b1aaf1b_27 6 3, check_73c48b1aaf1b_27 6 4, check_73c48b1aaf1b_27 5 3, check_73c48b1aaf1b_27 5 6, check_73c48b1aaf1b_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文
第三十九条　法规案经常务委员会会议审议后，应当将法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_73c48b1aaf1b_39 := floorMet 30
theorem rule_73c48b1aaf1b_39 (actual : Nat) : check_73c48b1aaf1b_39 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_73c48b1aaf1b_39 29, check_73c48b1aaf1b_39 30, check_73c48b1aaf1b_39 31) = (false, true, true) := by decide

end LocalLaw.Supplement
