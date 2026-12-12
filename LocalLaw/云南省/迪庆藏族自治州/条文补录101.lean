import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文
第二十二条　法规草案修改稿经各代表团审议后，由法制委员会或者民宗与外侨委员会根据各代表团的审议意见进行修改，向主席团作法规草案修改情况的报告，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_301026d082de_22 := moreThanHalf
theorem rule_301026d082de_22 (total yes : Nat) :
    check_301026d082de_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_301026d082de_22 6 3, check_301026d082de_22 6 4, check_301026d082de_22 5 3, check_301026d082de_22 5 6, check_301026d082de_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文
第三十五条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_301026d082de_35 := moreThanHalf
theorem rule_301026d082de_35 (total yes : Nat) :
    check_301026d082de_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_301026d082de_35 6 3, check_301026d082de_35 6 4, check_301026d082de_35 5 3, check_301026d082de_35 5 6, check_301026d082de_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文
第四十条　常务委员会会议审议地方性法规案时，应当邀请有关的自治州人民代表大会代表列席会议。
列入常务委员会会议议程的地方性法规案，有关委员会应当听取各方面的意见。可以通过书面征求意见、座谈会、论证会、听证会等多种形式征求自治州人民代表大会代表、县（市）人民代表大会常务委员会、有关部门、组织和专家的意见。
列入常务委员会会议议程的地方性法规案，有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。
拟提请审议的地方性法规案，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
数量下限 · 「不少于30日」
-/
def check_301026d082de_40 := floorMet 30
theorem rule_301026d082de_40 (actual : Nat) : check_301026d082de_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_301026d082de_40 29, check_301026d082de_40 30, check_301026d082de_40 31) = (false, true, true) := by decide

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文
第五十条　法规标题的题注，应当载明制定机关、通过日期、批准机关、批准日期。经过修改的法规，应当载明修改机关、修改日期、批准机关、批准日期。
法规应当明确规定施行日期，涉及公民、法人和其他组织重要权益或者需要做必要的实施准备工作的，从公布到施行的时间一般不少于30日。
数量下限 · 「不少于30日」
-/
def check_301026d082de_50 := floorMet 30
theorem rule_301026d082de_50 (actual : Nat) : check_301026d082de_50 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_301026d082de_50 29, check_301026d082de_50 30, check_301026d082de_50 31) = (false, true, true) := by decide

end LocalLaw.Supplement
