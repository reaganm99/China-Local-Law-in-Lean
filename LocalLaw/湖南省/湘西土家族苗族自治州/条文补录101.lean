import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_01bc652ff294_16 := moreThanHalf
theorem rule_01bc652ff294_16 (total yes : Nat) :
    check_01bc652ff294_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01bc652ff294_16 6 3, check_01bc652ff294_16 6 4, check_01bc652ff294_16 5 3, check_01bc652ff294_16 5 6, check_01bc652ff294_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第二十八条　在州人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过《团结报》、湘西州人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_01bc652ff294_28 := floorMet 30
theorem rule_01bc652ff294_28 (actual : Nat) : check_01bc652ff294_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_01bc652ff294_28 29, check_01bc652ff294_28 30, check_01bc652ff294_28 31) = (false, true, true) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第三十二条　法规草案修改稿经州人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_01bc652ff294_32 := moreThanHalf
theorem rule_01bc652ff294_32 (total yes : Nat) :
    check_01bc652ff294_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01bc652ff294_32 6 3, check_01bc652ff294_32 6 4, check_01bc652ff294_32 5 3, check_01bc652ff294_32 5 6, check_01bc652ff294_32 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
