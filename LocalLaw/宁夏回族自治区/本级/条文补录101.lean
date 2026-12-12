import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第六条　自治区人民代表大会会议有三分之二以上的代表出席，始得举行。
自治区人民代表大会举行会议时，代表应当按时出席，遵守会议纪律。因病或者其他特殊原因不能出席的，应当通过所在代表团向大会秘书处书面请假，未经批准两次不出席会议的依法终止其代表资格。大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
比例下限 · 「三分之二以上」
-/
def check_86c365e18969_6 := fractionMin 2 3
theorem rule_86c365e18969_6 (total part : Nat) :
    check_86c365e18969_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_86c365e18969_6 3 1, check_86c365e18969_6 3 2, check_86c365e18969_6 3 3, check_86c365e18969_6 0 0, check_86c365e18969_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第十条　自治区人民代表大会会议举行前，代表按照选举单位组成代表团。代表团全体会议推选代表团团长、副团长。
代表团可以设若干代表分团。代表分团会议推选代表分团团长、副团长。
团长召集并主持代表团全体会议、代表分团会议，副团长协助团长工作。
会议期间，代表团审议议案和有关报告，由代表团全体会议、代表分团会议审议。
以代表团名义提出的议案、质询案等，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_86c365e18969_10 := moreThanHalf
theorem rule_86c365e18969_10 (total yes : Nat) :
    check_86c365e18969_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_86c365e18969_10 6 3, check_86c365e18969_10 6 4, check_86c365e18969_10 5 3, check_86c365e18969_10 5 6, check_86c365e18969_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第十一条　自治区人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和关于会议其他准备事项的决定。
预备会议由自治区人民代表大会常务委员会主持。每届自治区人民代表大会第一次会议的预备会议，由上届自治区人民代表大会常务委员会主持。
预备会议选举和决定事项，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_86c365e18969_11 := moreThanHalf
theorem rule_86c365e18969_11 (total yes : Nat) :
    check_86c365e18969_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_86c365e18969_11 6 3, check_86c365e18969_11 6 4, check_86c365e18969_11 5 3, check_86c365e18969_11 5 6, check_86c365e18969_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第十二条　主席团主持自治区人民代表大会会议。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_86c365e18969_12 := moreThanHalf
theorem rule_86c365e18969_12 (total yes : Nat) :
    check_86c365e18969_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_86c365e18969_12 6 3, check_86c365e18969_12 6 4, check_86c365e18969_12 5 3, check_86c365e18969_12 5 6, check_86c365e18969_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第四十二条　选举自治区国家机关领导人员时，主席团、代表依法联名提出的候选人，均应列入候选人名单。如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
自治区人民代表大会在选举全国人民代表大会代表时，如果所提候选人的人数符合本规则第四十一条第二款规定的差额比例，直接进行选举。如果所提候选人的人数超过本规则第四十一条第二款规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照选举办法确定的差额比例，确定正式代表候选人名单，进行选举。
自治区人民代表大会换届选举自治区国家机关领导人员和出席全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_86c365e18969_42 := floorMet 2
theorem rule_86c365e18969_42 (actual : Nat) : check_86c365e18969_42 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_86c365e18969_42 1, check_86c365e18969_42 2, check_86c365e18969_42 3) = (false, true, true) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文
第六十四条　大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_86c365e18969_64 := moreThanHalf
theorem rule_86c365e18969_64 (total yes : Nat) :
    check_86c365e18969_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_86c365e18969_64 6 3, check_86c365e18969_64 6 4, check_86c365e18969_64 5 3, check_86c365e18969_64 5 6, check_86c365e18969_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文
第十八条　对下列宁夏户籍的未成年人、老年人、残疾人给予特困人员供养：
（一）无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人；
（二）无劳动能力、无生活来源且其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的。
前款规定中的未成年人年满十八周岁后，仍在接受义务教育、普通高中教育、中等职业教育、高等职业教育，以及在普通高校接受全日制专科、本科教育的，可以继续享有特困人员供养待遇。
年满周岁 · 「年满十八周岁」
-/
def check_719fa6e5c2d3_18 := floorMet 18
theorem rule_719fa6e5c2d3_18 (actual : Nat) : check_719fa6e5c2d3_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_719fa6e5c2d3_18 17, check_719fa6e5c2d3_18 18, check_719fa6e5c2d3_18 19) = (false, true, true) := by decide

end LocalLaw.Supplement
