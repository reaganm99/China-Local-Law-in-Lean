import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文
第十四条　违反本规定第七条第一项至第四项规定，造成损害尚不严重的，由公安机关或者大上清宫遗址保护管理机构给予警告，可以并处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_af2cd6381c2d_14 := ceilingMet 20000
theorem rule_af2cd6381c2d_14 (actual : Nat) : check_af2cd6381c2d_14 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_af2cd6381c2d_14 19999, check_af2cd6381c2d_14 20000, check_af2cd6381c2d_14 20001) = (true, true, false) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文
第二十九条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ac889c8e4b5b_29 := moreThanHalf
theorem rule_ac889c8e4b5b_29 (total yes : Nat) :
    check_ac889c8e4b5b_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ac889c8e4b5b_29 6 3, check_ac889c8e4b5b_29 6 4, check_ac889c8e4b5b_29 5 3, check_ac889c8e4b5b_29 5 6, check_ac889c8e4b5b_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文
第四十条　列入常务委员会会议议程的法规案，除了不宜公开的以外，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_ac889c8e4b5b_40 := floorMet 30
theorem rule_ac889c8e4b5b_40 (actual : Nat) : check_ac889c8e4b5b_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ac889c8e4b5b_40 29, check_ac889c8e4b5b_40 30, check_ac889c8e4b5b_40 31) = (false, true, true) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文
第四十七条　常务委员会会议表决法规案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ac889c8e4b5b_47 := moreThanHalf
theorem rule_ac889c8e4b5b_47 (total yes : Nat) :
    check_ac889c8e4b5b_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ac889c8e4b5b_47 6 3, check_ac889c8e4b5b_47 6 4, check_ac889c8e4b5b_47 5 3, check_ac889c8e4b5b_47 5 6, check_ac889c8e4b5b_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文
第五十七条　法规解释草案表决稿由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_ac889c8e4b5b_57 := moreThanHalf
theorem rule_ac889c8e4b5b_57 (total yes : Nat) :
    check_ac889c8e4b5b_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ac889c8e4b5b_57 6 3, check_ac889c8e4b5b_57 6 4, check_ac889c8e4b5b_57 5 3, check_ac889c8e4b5b_57 5 6, check_ac889c8e4b5b_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文
第十九条　违反本办法第十条第一款规定，从事畜禽规模养殖未及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物的，由生态环境主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_b9c1d544fdb0_19 := ceilingMet 10000000
theorem rule_b9c1d544fdb0_19 (actual : Nat) : check_b9c1d544fdb0_19 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_b9c1d544fdb0_19 9999999, check_b9c1d544fdb0_19 10000000, check_b9c1d544fdb0_19 10000001) = (true, true, false) := by decide

end LocalLaw.Supplement
