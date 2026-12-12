import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文
第二十八条　法规草案修改稿经市人民代表大会各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由大会主席团提请市人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fe4c05c628f2_28 := moreThanHalf
theorem rule_fe4c05c628f2_28 (total yes : Nat) :
    check_fe4c05c628f2_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fe4c05c628f2_28 6 3, check_fe4c05c628f2_28 6 4, check_fe4c05c628f2_28 5 3, check_fe4c05c628f2_28 5 6, check_fe4c05c628f2_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文
第四十七条　法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由市人民代表大会常务委员会主任会议提请市人民代表大会常务委员会全体会议表决，由市人民代表大会常务委员会全体组成人员的过半数通过。
法规草案表决稿经市人民代表大会常务委员会会议审议，在表决前，市人民代表大会常务委员会主任会议根据审议情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会单独表决。
单独表决的条款经市人民代表大会常务委员会会议表决后，市人民代表大会常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交市人民代表大会法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_fe4c05c628f2_47 := moreThanHalf
theorem rule_fe4c05c628f2_47 (total yes : Nat) :
    check_fe4c05c628f2_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fe4c05c628f2_47 6 3, check_fe4c05c628f2_47 6 4, check_fe4c05c628f2_47 5 3, check_fe4c05c628f2_47 5 6, check_fe4c05c628f2_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文
第五十二条　地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fe4c05c628f2_52 := moreThanHalf
theorem rule_fe4c05c628f2_52 (total yes : Nat) :
    check_fe4c05c628f2_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fe4c05c628f2_52 6 3, check_fe4c05c628f2_52 6 4, check_fe4c05c628f2_52 5 3, check_fe4c05c628f2_52 5 6, check_fe4c05c628f2_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文
第二十二条　用热分户计量装置或者入户端口以外供热设施的运行、养护、维修、更新责任，由供热经营企业承担。供热经营企业对供热设施应当在非供热期内进行年度检修。
热用户自有供热设施的运行、养护、维修、更新责任，由热用户承担。
物业服务人应当对管理范围内的供热设施定期进行巡检，发现问题及时告知供热经营企业进行维修。
供热经营企业在对供热设施维修、养护时，应当提前两日通知热用户，热用户应当予以配合。因供热设施维护、改造给热用户造成损失的，供热经营企业应当给予赔偿。
提前量 · 「提前两日」
-/
def check_f61ebcd47d51_22 := leadDifference 2
theorem rule_f61ebcd47d51_22 (actual : Nat) : check_f61ebcd47d51_22 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_f61ebcd47d51_22 1, check_f61ebcd47d51_22 2, check_f61ebcd47d51_22 3) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
