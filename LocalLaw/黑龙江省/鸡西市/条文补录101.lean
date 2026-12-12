import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第三十一条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出地方性法规草案表决稿。
过半数 · 「过半数」
-/
def check_e95efa563557_31 := moreThanHalf
theorem rule_e95efa563557_31 (total yes : Nat) :
    check_e95efa563557_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e95efa563557_31 6 3, check_e95efa563557_31 6 4, check_e95efa563557_31 5 3, check_e95efa563557_31 5 6, check_e95efa563557_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第四十六条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作机构应当将地方性法规草案修改稿发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织征求意见，并向社会公布，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五个工作日。
拟提请常务委员会会议审议表决的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构应当将地方性法规的修改情况及相关资料报省人大常委会法制工作委员会征求意见。
数量下限 · 「不少于十五个工作日」
-/
def check_e95efa563557_46 := floorMet 15
theorem rule_e95efa563557_46 (actual : Nat) : check_e95efa563557_46 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e95efa563557_46 14, check_e95efa563557_46 15, check_e95efa563557_46 16) = (false, true, true) := by decide

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第四十八条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关专门委员会进一步审议。
法规案经三次常务委员会会议审议后仍有重大问题需要进一步研究的，由主任会议决定，交法制委员会或者有关专门委员会进一步审议，法制委员会或者有关专门委员会应当进行研究，向主任会议提出是否继续提请常务委员会审议的意见。
对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_e95efa563557_48 := moreThanHalf
theorem rule_e95efa563557_48 (total yes : Nat) :
    check_e95efa563557_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e95efa563557_48 6 3, check_e95efa563557_48 6 4, check_e95efa563557_48 5 3, check_e95efa563557_48 5 6, check_e95efa563557_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第六十三条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e95efa563557_63 := moreThanHalf
theorem rule_e95efa563557_63 (total yes : Nat) :
    check_e95efa563557_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e95efa563557_63 6 3, check_e95efa563557_63 6 4, check_e95efa563557_63 5 3, check_e95efa563557_63 5 6, check_e95efa563557_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第三十四条　市、县（市、区）人民政府应当加快餐厨废弃物集中处理设施建设，提高餐厨废弃物处理能力，逐步实现餐厨废弃物的单独收集、运输、处置。
餐饮服务经营者和国家机关、企业、事业单位食堂等餐厨废弃物产生单位应当建立餐厨废弃物处置管理制度，按照有关规定单独收集、存放。
餐厨废弃物产生、收集、运输、处置单位应当建立并执行餐厨废弃物管理台账制度，餐厨废弃物管理记录保存期限不得少于二年。
不得将餐厨废弃物直接排入城镇排水管网；不得随意倾倒、抛撒、堆放餐厨废弃物。
数量下限 · 「不得少于二年」
-/
def check_d944cdefc289_34 := floorMet 2
theorem rule_d944cdefc289_34 (actual : Nat) : check_d944cdefc289_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d944cdefc289_34 1, check_d944cdefc289_34 2, check_d944cdefc289_34 3) = (false, true, true) := by decide

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文
第十二条　煤矸石临时堆放场（库）建设应当符合国家生态环境保护标准，禁止在水源保护区、自然保护地、永久基本农田集中区、生态保护红线和其他需要特别保护的区域内建设煤矸石堆放场（库）。
确需建设临时性堆放场（库）的，占地规模应当与煤炭生产和洗选加工能力相匹配，原则上按照不得超过三年储矸量设计，且应当有后续综合利用方案。
数量上限 · 「不得超过三年」
-/
def check_4ebd1e790f6a_12 := ceilingMet 3
theorem rule_4ebd1e790f6a_12 (actual : Nat) : check_4ebd1e790f6a_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4ebd1e790f6a_12 2, check_4ebd1e790f6a_12 3, check_4ebd1e790f6a_12 4) = (true, true, false) := by decide

end LocalLaw.Supplement
