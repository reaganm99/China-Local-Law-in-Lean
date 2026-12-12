import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_eda75d09a9c1_28 := moreThanHalf
theorem rule_eda75d09a9c1_28 (total yes : Nat) :
    check_eda75d09a9c1_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eda75d09a9c1_28 6 3, check_eda75d09a9c1_28 6 4, check_eda75d09a9c1_28 5 3, check_eda75d09a9c1_28 5 6, check_eda75d09a9c1_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第四十二条　法规草案修改稿经常务委员会会议审议，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_eda75d09a9c1_42 := moreThanHalf
theorem rule_eda75d09a9c1_42 (total yes : Nat) :
    check_eda75d09a9c1_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eda75d09a9c1_42 6 3, check_eda75d09a9c1_42 6 4, check_eda75d09a9c1_42 5 3, check_eda75d09a9c1_42 5 6, check_eda75d09a9c1_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第五十一条　列入常务委员会会议议程的法规解释草案，经常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会提出法规解释草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，经常务委员会组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_eda75d09a9c1_51 := moreThanHalf
theorem rule_eda75d09a9c1_51 (total yes : Nat) :
    check_eda75d09a9c1_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eda75d09a9c1_51 6 3, check_eda75d09a9c1_51 6 4, check_eda75d09a9c1_51 5 3, check_eda75d09a9c1_51 5 6, check_eda75d09a9c1_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文
第五十七条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要的实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_eda75d09a9c1_57 := floorMet 3
theorem rule_eda75d09a9c1_57 (actual : Nat) : check_eda75d09a9c1_57 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_eda75d09a9c1_57 2, check_eda75d09a9c1_57 3, check_eda75d09a9c1_57 4) = (false, true, true) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二十六条　供热企业应当履行下列义务：
（一）供热期前完成供热设施检修、调试，并提前五日在供热区域内公告供热系统注水、试压、排气、试运行等事项；
（二）供热期内对供热设施进行定期检查、维护、维修，及时消除隐患；
（三）建立用户室内温度检测制度，定期检测；
（四）建立供热服务承诺制度，向社会公示服务内容、服务标准、办事程序、收费标准、服务电话和投诉电话，并实行二十四小时值班；
（五）制定供热事故应急预案，组建应急抢险队伍；
（六）及时处理用户反映的问题，为用户提供规范服务；
（七）接受集中供热行政主管部门对其经营活动、服务情况以及设施安全的监督检查；
（八）法律法规规定的其他义务。
提前量 · 「提前五日」
-/
def check_670cafe70ca9_26 := leadDifference 5
theorem rule_670cafe70ca9_26 (actual : Nat) : check_670cafe70ca9_26 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_670cafe70ca9_26 4, check_670cafe70ca9_26 5, check_670cafe70ca9_26 6) = (-1, 0, 1) := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十一条　市、县级非物质文化遗产代表性项目的评审工作由同级非物质文化遗产保护工作联席会议办公室组织实施。
市、县级非物质文化遗产代表性项目评审工作每三年开展一次。同级文化主管部门应当组织专家评审委员会，对推荐或者建议列入本级非物质文化遗产代表性名录的项目进行审议，并提出审议意见。拟列入非物质文化遗产代表性名录的项目，应当经专家评审委员会成员过半数通过。
评审工作应当遵循公开、公平、公正的原则。
过半数 · 「过半数」
-/
def check_1a8d9de1585a_11 := moreThanHalf
theorem rule_1a8d9de1585a_11 (total yes : Nat) :
    check_1a8d9de1585a_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1a8d9de1585a_11 6 3, check_1a8d9de1585a_11 6 4, check_1a8d9de1585a_11 5 3, check_1a8d9de1585a_11 5 6, check_1a8d9de1585a_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十二条　市、县（市、区）文化主管部门应当将拟列入本级非物质文化遗产代表性名录的项目推荐名单予以公示，征求公众意见，公示时间不得少于二十日。公民、法人和其他组织提出书面异议的，同级文化主管部门应当及时调查，并将调查结果书面告知异议提出人；需要重新评审的，应当按照规定程序重新评审。
数量下限 · 「不得少于二十日」
-/
def check_1a8d9de1585a_12 := floorMet 20
theorem rule_1a8d9de1585a_12 (actual : Nat) : check_1a8d9de1585a_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_1a8d9de1585a_12 19, check_1a8d9de1585a_12 20, check_1a8d9de1585a_12 21) = (false, true, true) := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第二十七条　市、县（市、区）文化主管部门应当会同有关部门依法编制本级非物质文化遗产保护规划，经本级人民政府批准后实施，并报本级人民代表大会常务委员会备案。非物质文化遗产保护规划应当包括非物质文化遗产的基本现状、保护原则、保护范围和目标、规划期限、保护措施、经费保障等内容。保护规划应当予以公示，征求公众意见，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_1a8d9de1585a_27 := floorMet 30
theorem rule_1a8d9de1585a_27 (actual : Nat) : check_1a8d9de1585a_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1a8d9de1585a_27 29, check_1a8d9de1585a_27 30, check_1a8d9de1585a_27 31) = (false, true, true) := by decide

end LocalLaw.Supplement
