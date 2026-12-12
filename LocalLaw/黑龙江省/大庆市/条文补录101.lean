import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第四十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出地方性法规草案表决稿。
过半数 · 「过半数」
-/
def check_11d725c005da_44 := moreThanHalf
theorem rule_11d725c005da_44 (total yes : Nat) :
    check_11d725c005da_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11d725c005da_44 6 3, check_11d725c005da_44 6 4, check_11d725c005da_44 5 3, check_11d725c005da_44 5 6, check_11d725c005da_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第七十一条　地方性法规草案表决稿由主任会议提请常务委员会会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_11d725c005da_71 := moreThanHalf
theorem rule_11d725c005da_71 (total yes : Nat) :
    check_11d725c005da_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11d725c005da_71 6 3, check_11d725c005da_71 6 4, check_11d725c005da_71 5 3, check_11d725c005da_71 5 6, check_11d725c005da_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第八十六条　地方性法规解释草案表决稿由主任会议提请常务委员会会议表决，经常务委员会全体组成人员的过半数通过。
地方性法规解释报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_11d725c005da_86 := moreThanHalf
theorem rule_11d725c005da_86 (total yes : Nat) :
    check_11d725c005da_86 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11d725c005da_86 6 3, check_11d725c005da_86 6 4, check_11d725c005da_86 5 3, check_11d725c005da_86 5 6, check_11d725c005da_86 0 0) =
    (false, true, true, false, false) := by decide

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文
第十四条　对因残疾人就业、创业，家庭人均收入超过当地最低生活保障标准，但低于务工地最低工资标准，且家庭财产符合最低生活保障边缘家庭认定条件的最低生活保障家庭，给予不超过12个月的最低生活保障渐退期，渐退期间最低生活保障金按原金额发放。
数量上限 · 「不超过12个月」
-/
def check_4df25df5a7c3_14 := ceilingMet 12
theorem rule_4df25df5a7c3_14 (actual : Nat) : check_4df25df5a7c3_14 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_4df25df5a7c3_14 11, check_4df25df5a7c3_14 12, check_4df25df5a7c3_14 13) = (true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第十六条　筹备组应当履行下列职责：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）确定首次业主大会会议表决规则；
（五）制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款规定的内容应当在首次业主大会会议召开十五日前，在物业管理区域内的显著位置公示。业主对公示内容有异议的，筹备组应当记录并作出答复。
筹备组决定重大事项，应当召开筹备组会议进行研究，并经全体成员的过半数通过。筹备组成员不得委托代理人参加筹备组会议。
筹备组作出的决定违反法律、法规的，街道办事处或者乡镇人民政府应当责令限期改正或者撤销其决定，并通告全体业主。
过半数 · 「过半数」
-/
def check_cbae8a51b995_16 := moreThanHalf
theorem rule_cbae8a51b995_16 (total yes : Nat) :
    check_cbae8a51b995_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cbae8a51b995_16 6 3, check_cbae8a51b995_16 6 4, check_cbae8a51b995_16 5 3, check_cbae8a51b995_16 5 6, check_cbae8a51b995_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二十三条　业主委员会由业主大会依法选举产生。
业主委员会由五至十五人的单数成员组成，每届任期一般不超过五年，成员可以连选连任。一个物业管理区域分期建设或者尚有部分物业未交付使用的，应当预留成员名额，待交付使用后陆续补充。业主委员会主任、副主任在业主委员会成员中推选产生。
鼓励、支持中国共产党党员、人大代表、政协委员、居（村）民委员会成员依法参选业主委员会成员。
数量上限 · 「不超过五年」
-/
def check_cbae8a51b995_23 := ceilingMet 5
theorem rule_cbae8a51b995_23 (actual : Nat) : check_cbae8a51b995_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_cbae8a51b995_23 4, check_cbae8a51b995_23 5, check_cbae8a51b995_23 6) = (true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二十八条　业主大会和业主委员会作出的决定，应当在物业管理区域内的显著位置公告，公告期限不少于十日。
数量下限 · 「不少于十日」
-/
def check_cbae8a51b995_28 := floorMet 10
theorem rule_cbae8a51b995_28 (actual : Nat) : check_cbae8a51b995_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_cbae8a51b995_28 9, check_cbae8a51b995_28 10, check_cbae8a51b995_28 11) = (false, true, true) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第三十二条　业主大会应当建立财务管理制度，按照财务要求将物业共用部位和共用设施设备经营收益、业主大会和业主委员会工作经费、业主委员会成员工作补贴、聘用专职人员薪酬等财务收支情况建账、入账。业主委员会应当妥善保管财务原始凭证以及相关会计资料。
业主委员会应当将物业共用部位和共用设施设备经营收益情况，以及工作经费和工作补贴的筹集、使用、管理情况在物业管理区域内的显著位置公示，每年不少于两次，每次公示期不少于十日。公示期满后，业主可以在业主委员会办公场所随时查阅。
数量下限 · 「不少于两次」
-/
def check_cbae8a51b995_32 := floorMet 2
theorem rule_cbae8a51b995_32 (actual : Nat) : check_cbae8a51b995_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cbae8a51b995_32 1, check_cbae8a51b995_32 2, check_cbae8a51b995_32 3) = (false, true, true) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第三十三条　业主对业主大会有关财务收支情况有异议的，可以要求查阅财务原始凭证以及相关会计资料。
经五分之一以上的业主提议，对业主大会有关财务收支情况进行审计的，业主委员会应当及时组织召开业主大会会议，决定是否委托有资质的中介机构进行审计。业主大会决定委托进行审计的，业主委员会应当将审计结果在物业管理区域内的显著位置公示，公示时间不少于十日，并将审计结果告知物业所在地街道办事处或者乡镇人民政府。
对任期和离任的业主委员会成员是否进行经济责任审计，可以在管理规约和业主大会议事规则中约定。
数量下限 · 「不少于十日」
-/
def check_cbae8a51b995_33 := floorMet 10
theorem rule_cbae8a51b995_33 (actual : Nat) : check_cbae8a51b995_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_cbae8a51b995_33 9, check_cbae8a51b995_33 10, check_cbae8a51b995_33 11) = (false, true, true) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第三十七条　有下列情形之一的，街道办事处、乡镇人民政府负责组建物业管理委员会，但经业主依法共同决定不成立业主大会，由业主共同履行业主大会、业主委员会职责的除外：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因各种原因未成立的；
（三）业主大会会议召开后，未能依法选举产生业主委员会的；
（四）需要重新选举业主委员会，但经物业所在地街道办事处或者乡镇人民政府指导、协助后仍不能依法选举产生业主委员会的。
物业管理委员会作为临时机构，依法承担业主委员会相关职责，组织业主依法共同决定物业管理事项。在征求业主意见的基础上，组织业主选聘、解聘物业服务人，代表业主与物业服务人订立期限一般不超过三年的书面物业服务合同，并推动符合条件的物业管理区域成立业主大会、依法选举产生业主委员会。
物业管理委员会自业主大会依法选举产生业主委员会之日起停止履行职责，并在与业主委员会办理移交手续后解散。
数量上限 · 「不超过三年」
-/
def check_cbae8a51b995_37 := ceilingMet 3
theorem rule_cbae8a51b995_37 (actual : Nat) : check_cbae8a51b995_37 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_cbae8a51b995_37 2, check_cbae8a51b995_37 3, check_cbae8a51b995_37 4) = (true, true, false) := by decide

end LocalLaw.Supplement
