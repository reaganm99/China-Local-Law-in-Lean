import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文
第二十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7ec086671e9d_27 := moreThanHalf
theorem rule_7ec086671e9d_27 (total yes : Nat) :
    check_7ec086671e9d_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7ec086671e9d_27 6 3, check_7ec086671e9d_27 6 4, check_7ec086671e9d_27 5 3, check_7ec086671e9d_27 5 6, check_7ec086671e9d_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文
第四十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付表决前，主任会议可以决定将个别意见分歧较大的重要条款提请单独表决，并根据单独表决的情况，决定将法规草案表决稿交付表决，或者决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_7ec086671e9d_41 := moreThanHalf
theorem rule_7ec086671e9d_41 (total yes : Nat) :
    check_7ec086671e9d_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7ec086671e9d_41 6 3, check_7ec086671e9d_41 6 4, check_7ec086671e9d_41 5 3, check_7ec086671e9d_41 5 6, check_7ec086671e9d_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第十三条　县级人民政府可以对普查中发现的具有保护价值且尚未列入历史文化名城保护名录的街区、建筑物、构筑物实施预先保护。
任何单位和个人发现具有保护价值的街区、建筑物、构筑物，可以向城乡规划主管部门报告。城乡规划主管部门应当在接到报告后十个工作日内，会同同级文物主管部门征求有关建筑物、构筑物所有权人、使用权人或者代管人的意见，并组织勘验；经勘验并组织专家论证后认为确有保护价值的，应当列为预先保护对象，启动历史文化街区、不可移动文物或者历史建筑申报程序，并报告县级人民政府。
县级人民政府应当在预先保护对象确定后十个工作日内，向其所在地乡镇人民政府、街道办事处和所有权人、使用权人或者代管人发出预先保护通知，并在当地居民委员会、村民委员会公示栏上发布公告。任何单位和个人不得损坏、拆除预先保护对象。
预先保护期限为县级人民政府发出预先保护通知之日起最长不超过十二个月，逾期未纳入保护名录的，预先保护自动失效。因预先保护对有关单位或者个人造成损失的，应当予以补偿。
数量上限 · 「不超过十二个月」
-/
def check_635bac02ae35_13 := ceilingMet 12
theorem rule_635bac02ae35_13 (actual : Nat) : check_635bac02ae35_13 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_635bac02ae35_13 11, check_635bac02ae35_13 12, check_635bac02ae35_13 13) = (true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第十一条　惠州西湖风景名胜区建设项目的高度、布局、体量、造型、风格和色调等应当符合风景名胜区规划和城市规划、设计的要求，突出西湖景观特色，并与风景名胜区景观和环境相协调。
惠州西湖风景名胜区应当依照风景名胜区规划要求控制建筑高度。除风景园林中的塔、阁等标志性建筑物外，风景名胜区内建筑物、构筑物的高度不得超过三层，檐口高度不得超过12米。
数量上限 · 「不得超过12米」
-/
def check_ac2da1bd71ad_11 := ceilingMet 12
theorem rule_ac2da1bd71ad_11 (actual : Nat) : check_ac2da1bd71ad_11 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_ac2da1bd71ad_11 11, check_ac2da1bd71ad_11 12, check_ac2da1bd71ad_11 13) = (true, true, false) := by decide

end LocalLaw.Supplement
