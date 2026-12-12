import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文
第二十七条　自治州各级教育行政主管部门对涉毒家庭未成年学生实行寄宿制教育。
因不满十六周岁不予刑事处罚的涉毒未成年人，责令其父母或者监护人加以管教。
未满周岁 · 「不满十六周岁」
-/
def check_baacb5e44359_27 := younger 16
theorem rule_baacb5e44359_27 (actual : Nat) : check_baacb5e44359_27 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_baacb5e44359_27 15, check_baacb5e44359_27 16, check_baacb5e44359_27 17) = (true, false, false) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文
第二十三条　法规草案修改稿经各代表团审议后，由大会主席团提请代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c870e5fa9ef4_23 := moreThanHalf
theorem rule_c870e5fa9ef4_23 (total yes : Nat) :
    check_c870e5fa9ef4_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c870e5fa9ef4_23 6 3, check_c870e5fa9ef4_23 6 4, check_c870e5fa9ef4_23 5 3, check_c870e5fa9ef4_23 5 6, check_c870e5fa9ef4_23 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
