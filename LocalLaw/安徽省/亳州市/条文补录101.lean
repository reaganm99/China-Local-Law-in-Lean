import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e7a6107746f6_15 := moreThanHalf
theorem rule_e7a6107746f6_15 (total yes : Nat) :
    check_e7a6107746f6_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7a6107746f6_15 6 3, check_e7a6107746f6_15 6 4, check_e7a6107746f6_15 5 3, check_e7a6107746f6_15 5 6, check_e7a6107746f6_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，听取或者印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应当根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_e7a6107746f6_18 := moreThanHalf
theorem rule_e7a6107746f6_18 (total yes : Nat) :
    check_e7a6107746f6_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7a6107746f6_18 6 3, check_e7a6107746f6_18 6 4, check_e7a6107746f6_18 5 3, check_e7a6107746f6_18 5 6, check_e7a6107746f6_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文
第二十八条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_e7a6107746f6_28 := moreThanHalf
theorem rule_e7a6107746f6_28 (total yes : Nat) :
    check_e7a6107746f6_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7a6107746f6_28 6 3, check_e7a6107746f6_28 6 4, check_e7a6107746f6_28 5 3, check_e7a6107746f6_28 5 6, check_e7a6107746f6_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第十一条　业主委员会成员候选人由业主、社区（村）党组织、居（村）民委员会推荐或者业主自荐，经业主大会会议选举产生。业主委员会一般由五至十一人的单数成员组成，每届任期一般不超过五年，成员可以连选连任。
鼓励业主中符合条件的中国共产党党员、人大代表、政协委员、公职人员和社区工作者等参选业主委员会成员。
筹备组应当审查候选人资格，提出候选人名单，向全体业主公示，并报街道办事处（乡镇人民政府）。
数量上限 · 「不超过五年」
-/
def check_fc821af5943a_11 := ceilingMet 5
theorem rule_fc821af5943a_11 (actual : Nat) : check_fc821af5943a_11 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_fc821af5943a_11 4, check_fc821af5943a_11 5, check_fc821af5943a_11 6) = (true, true, false) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第十四条　不具备成立业主大会条件，或者具备成立条件但确有困难未成立业主大会的住宅小区，经街道办事处（乡镇人民政府）指导后仍不能成立的，可以组建物业管理委员会。
物业管理委员会可以由街道办事处（乡镇人民政府）、居（村）民委员会、公安机关、建设单位、业主等七至十一人单数组成，其中业主不少于二分之一。物业管理委员会负责人由街道办事处（乡镇人民政府）确定。物业管理委员会成员名单应当在住宅小区物业管理区域内显著位置和智慧物业管理公共服务平台公示。
物业管理委员会临时组织业主决定物业管理事项，推动业主大会、业主委员会成立。业主委员会选举产生后，物业管理委员会自行解散。
物业管理委员会任期一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_fc821af5943a_14 := ceilingMet 3
theorem rule_fc821af5943a_14 (actual : Nat) : check_fc821af5943a_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_fc821af5943a_14 2, check_fc821af5943a_14 3, check_fc821af5943a_14 4) = (true, true, false) := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文
第十一条　建设项目应当配套规划绿化用地，其绿地率应当达到下列标准：
（一）新建居住区不低于百分之三十五；
（二）城市园林景观道路不低于百分之四十；道路红线宽度超过五十米的，不低于百分之三十；道路红线宽度在四十米至五十米的，不低于百分之二十五；道路红线宽度小于四十米的，不低于百分之二十；
（三）机关团体、文化娱乐、教育体育、卫生、科研院所等单位一般不低于百分之三十五；
（四）商业区、金融服务、交通枢纽、市政公用设施等一般不低于百分之二十；
（五）产生有毒有害气体等污染的工厂不低于百分之三十，并根据国家标准设立不少于五十米的防护林带。
属于旧城改造项目，前款规定的绿地率可以适当降低，但是降幅不得超过五个百分点。
历史文化街区不得减少原有绿地面积。
数量下限 · 「不少于五十米」
-/
def check_cf94f0279985_11 := floorMet 50
theorem rule_cf94f0279985_11 (actual : Nat) : check_cf94f0279985_11 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_cf94f0279985_11 49, check_cf94f0279985_11 50, check_cf94f0279985_11 51) = (false, true, true) := by decide

end LocalLaw.Supplement
