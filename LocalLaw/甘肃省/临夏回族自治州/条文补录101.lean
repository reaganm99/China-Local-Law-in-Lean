import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文
第三十二条　法规案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规案表决稿，由大会主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_33bf3bc0a0e0_32 := moreThanHalf
theorem rule_33bf3bc0a0e0_32 (total yes : Nat) :
    check_33bf3bc0a0e0_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_33bf3bc0a0e0_32 6 3, check_33bf3bc0a0e0_32 6 4, check_33bf3bc0a0e0_32 5 3, check_33bf3bc0a0e0_32 5 6, check_33bf3bc0a0e0_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十一条　业主委员会是业主大会的执行机构，由业主大会会议选举产生，执行业主大会决定的事项，履行法律法规规定的职责，接受业主的监督。
业主委员会由五人以上的单数组成。业主委员会委员每届任期不超过五年，可连选连任。业主委员会主任、副主任在业主委员会委员中推选产生。业主委员会会议应当有三分之二以上委员出席，业主委员会会议依法在职责范围内作出的决定应当经全体委员过半数以上同意。
业主委员会会议作出的决定，应当在物业管理区域内显著位置公示不少于十五天。
数量上限 · 「不超过五年」
-/
def check_964f80f2700f_11 := ceilingMet 5
theorem rule_964f80f2700f_11 (actual : Nat) : check_964f80f2700f_11 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_964f80f2700f_11 4, check_964f80f2700f_11 5, check_964f80f2700f_11 6) = (true, true, false) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十四条　首次业主大会工作经费按照国家有关规定执行。工作经费的收支情况，应当每半年以书面形式在物业显著区域内公示一次，公示期限不得少于七天，接受业主监督。
数量下限 · 「不得少于七天」
-/
def check_964f80f2700f_14 := floorMet 7
theorem rule_964f80f2700f_14 (actual : Nat) : check_964f80f2700f_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_964f80f2700f_14 6, check_964f80f2700f_14 7, check_964f80f2700f_14 8) = (false, true, true) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第三十六条　物业服务期限届满前，业主依法共同决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同。
物业服务期限届满前，物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。
当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
在交接工作未办结或者没有进行明确约定之前，原物业服务人不得擅自撤离物业管理区域、停止物业服务。新选聘的物业服务人也不得强行进驻物业管理区域，开展物业服务。
提前量 · 「提前六十日」
-/
def check_964f80f2700f_36 := leadDifference 60
theorem rule_964f80f2700f_36 (actual : Nat) : check_964f80f2700f_36 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_964f80f2700f_36 59, check_964f80f2700f_36 60, check_964f80f2700f_36 61) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
