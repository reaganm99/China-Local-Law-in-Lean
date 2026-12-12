import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第三十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_66e50e816a9c_33 := moreThanHalf
theorem rule_66e50e816a9c_33 (total yes : Nat) :
    check_66e50e816a9c_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_66e50e816a9c_33 6 3, check_66e50e816a9c_33 6 4, check_66e50e816a9c_33 5 3, check_66e50e816a9c_33 5 6, check_66e50e816a9c_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_66e50e816a9c_49 := floorMet 15
theorem rule_66e50e816a9c_49 (actual : Nat) : check_66e50e816a9c_49 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_66e50e816a9c_49 14, check_66e50e816a9c_49 15, check_66e50e816a9c_49 16) = (false, true, true) := by decide

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第五十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_66e50e816a9c_53 := moreThanHalf
theorem rule_66e50e816a9c_53 (total yes : Nat) :
    check_66e50e816a9c_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_66e50e816a9c_53 6 3, check_66e50e816a9c_53 6 4, check_66e50e816a9c_53 5 3, check_66e50e816a9c_53 5 6, check_66e50e816a9c_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第六十一条　常务委员会法制工作机构在征求有关的专门委员会、市人民政府相关部门的意见后，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案的表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_66e50e816a9c_61 := moreThanHalf
theorem rule_66e50e816a9c_61 (total yes : Nat) :
    check_66e50e816a9c_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_66e50e816a9c_61 6 3, check_66e50e816a9c_61 6 4, check_66e50e816a9c_61 5 3, check_66e50e816a9c_61 5 6, check_66e50e816a9c_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文
第十条　红色资源按照下列程序进行申报和认定：
（一）红色资源所在地的县（市、区）人民政府文化旅游主管部门会同本级退役军人事务、党史研究等部门和单位，经调查研究并征求红色资源所有权人、使用人、实际管理人以及其他利害关系人的意见后，拟定名录建议名单；单位和个人可以向县（市、区）人民政府文化旅游主管部门提出将红色资源列入名录的申请；
（二）县（市、区）人民政府文化旅游主管部门向本级人民政府提出申报建议，经同意后以县（市、区）人民政府的名义，向市人民政府文化旅游主管部门申报；
（三）市人民政府文化旅游主管部门对县（市、区）人民政府申报的名录建议名单，组织论证，进行审核；
（四）市人民政府文化旅游主管部门将符合本条例规定的名录建议名单向社会公示，公示时间不得少于三十日，提出异议的可以组织听证会听取意见；
（五）市人民政府文化旅游主管部门根据公示结果，编制本市红色资源名录，报市人民政府审定后，向社会公布。
本市行政区域内国家、省、市直单位管理的红色资源需要列入名录的，由管理单位向市人民政府文化旅游主管部门申报，并按照前款第三项至第五项的规定办理。
数量下限 · 「不得少于三十日」
-/
def check_5de7790272c4_10 := floorMet 30
theorem rule_5de7790272c4_10 (actual : Nat) : check_5de7790272c4_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5de7790272c4_10 29, check_5de7790272c4_10 30, check_5de7790272c4_10 31) = (false, true, true) := by decide

end LocalLaw.Supplement
