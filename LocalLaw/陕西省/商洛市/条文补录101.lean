import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第十九条　重点限养区内，个人携犬出户应当遵守下列规定：
（一）为犬只佩戴犬只标识牌，由具有完全民事行为能力的人牵引，注意避让老年人、残疾人、孕妇、儿童和车辆；
（二）小型犬只用长度不超过2米的犬绳、犬链牵引。大型犬只用长度不超过1.5米的犬绳、犬链牵引，并为犬只戴嘴套；
（三）不得乘坐公共交通工具。携犬乘坐小型出租汽车，应当征得驾驶人同意，并为犬只戴嘴套或者将犬只装入犬袋犬笼；
（四）携犬乘用电梯应当征得其他共同乘梯人同意，并将犬只怀抱或者装入犬袋犬笼；
（五）及时清除犬只粪便。
数量上限 · 「不超过2米」
-/
def check_2c9f7054c36e_19 := ceilingMet 2
theorem rule_2c9f7054c36e_19 (actual : Nat) : check_2c9f7054c36e_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2c9f7054c36e_19 1, check_2c9f7054c36e_19 2, check_2c9f7054c36e_19 3) = (true, true, false) := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第三十四条　县（区）水质检测中心应当对集中供水工程开展定期水质检测，对水源水、出厂水、管网末梢水每年至少在丰、枯水期各检测一次。对日供水规模大于二十吨小于两百吨的集中供水工程在工程数量较多时每年分类抽检不少于百分之五十的工程。
分散式供水工程应当根据水源类型、水质及水处理情况进行分类，各类工程选择不少于两个有代表性的工程，每年至少对主要常规指标和存在风险的非常规指标进行一次检测分析。
水质化验、检测所需费用由本级财政承担，不得向供水单位收取。
比例下限 · 「不少于百分之五十」
-/
def check_fa45f9e20bd7_34 := fractionMin 50 100
theorem rule_fa45f9e20bd7_34 (total part : Nat) :
    check_fa45f9e20bd7_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_fa45f9e20bd7_34 100 49, check_fa45f9e20bd7_34 100 50, check_fa45f9e20bd7_34 100 51, check_fa45f9e20bd7_34 0 0, check_fa45f9e20bd7_34 100 101) =
    (false, true, true, false, false) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文
第十九条　法规草案审议稿经各代表团审议，由法制委员会根据各代表团的审议意见进一步修改，提出法规草案表决稿，由主席团提请大会全体会议表决，经全体代表过半数同意即获通过。
过半数 · 「过半数」
-/
def check_00137d7bc0d4_19 := moreThanHalf
theorem rule_00137d7bc0d4_19 (total yes : Nat) :
    check_00137d7bc0d4_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_00137d7bc0d4_19 6 3, check_00137d7bc0d4_19 6 4, check_00137d7bc0d4_19 5 3, check_00137d7bc0d4_19 5 6, check_00137d7bc0d4_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文
第三十六条　法规草案审议稿经常务委员会会议审议后，法制工作委员会根据常务委员会组成人员的审议意见进行修改，形成法规草案表决建议稿，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，经常务委员会全体组成人员过半数同意通过。
法规草案表决稿在交付常务委员会会议表决前，常务委员会主任会议可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。单独表决的条款经常务委员会会议表决后，常务委员会主任会议可以决定将法规草案表决稿交付表决，也可以决定对法规草案表决稿暂不付表决，交法制委员会、有关的专门委员会进一步审议修改。
对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_00137d7bc0d4_36 := moreThanHalf
theorem rule_00137d7bc0d4_36 (total yes : Nat) :
    check_00137d7bc0d4_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_00137d7bc0d4_36 6 3, check_00137d7bc0d4_36 6 4, check_00137d7bc0d4_36 5 3, check_00137d7bc0d4_36 5 6, check_00137d7bc0d4_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文
第四十六条　列入市人民代表大会常务委员会会议议程的地方性法规解释草案，经常务委员会会议分组审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出市地方性法规解释草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员过半数同意即获通过。
过半数 · 「过半数」
-/
def check_00137d7bc0d4_46 := moreThanHalf
theorem rule_00137d7bc0d4_46 (total yes : Nat) :
    check_00137d7bc0d4_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_00137d7bc0d4_46 6 3, check_00137d7bc0d4_46 6 4, check_00137d7bc0d4_46 5 3, check_00137d7bc0d4_46 5 6, check_00137d7bc0d4_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文
第六十五条　地方性法规应当明确规定施行日期。
地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要的实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_00137d7bc0d4_65 := floorMet 3
theorem rule_00137d7bc0d4_65 (actual : Nat) : check_00137d7bc0d4_65 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_00137d7bc0d4_65 2, check_00137d7bc0d4_65 3, check_00137d7bc0d4_65 4) = (false, true, true) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十七条　违反本条例规定，单位燃用不符合质量标准的煤炭或者使用不符合质量标准的石油焦的，由生态环境主管部门责令改正，处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_b5e6b62656eb_57 := scaledBand 1 5
theorem rule_b5e6b62656eb_57 (base paid : Nat) :
    check_b5e6b62656eb_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_b5e6b62656eb_57 101 100, check_b5e6b62656eb_57 101 101, check_b5e6b62656eb_57 101 505, check_b5e6b62656eb_57 101 506, check_b5e6b62656eb_57 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
