import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第十五条　制定法规应当充分发扬民主，通过各种形式向社会各界广泛征求意见，保障各族人民通过各种途径参与立法活动。
经主任会议决定不公布的除外，向社会公布征求意见的时间一般不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_820c4fada633_15 := floorMet 15
theorem rule_820c4fada633_15 (actual : Nat) : check_820c4fada633_15 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_820c4fada633_15 14, check_820c4fada633_15 15, check_820c4fada633_15 16) = (false, true, true) := by decide

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第三十四条　代表大会或者常务委员会会议通过法规的决定，应当采取表决器或者其他方式表决。
自治条例须由全体代表的三分之二以上的多数通过，单行条例须由全体代表的过半数通过。
地方性法规须由代表大会全体代表或者常务委员会全体组成人员的过半数通过。
比例下限 · 「三分之二以上」
-/
def check_820c4fada633_34 := fractionMin 2 3
theorem rule_820c4fada633_34 (total part : Nat) :
    check_820c4fada633_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_820c4fada633_34 3 1, check_820c4fada633_34 3 2, check_820c4fada633_34 3 3, check_820c4fada633_34 0 0, check_820c4fada633_34 3 4) =
    (false, true, true, false, false) := by decide

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第四十条　法规解释草案经常务委员会会议审议，全体组成人员的过半数通过，由常务委员会以公告形式公布，并报省人大常委会备案。
法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_820c4fada633_40 := moreThanHalf
theorem rule_820c4fada633_40 (total yes : Nat) :
    check_820c4fada633_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_820c4fada633_40 6 3, check_820c4fada633_40 6 4, check_820c4fada633_40 5 3, check_820c4fada633_40 5 6, check_820c4fada633_40 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
