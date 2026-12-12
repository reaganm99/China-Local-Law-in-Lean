import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文
第三十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，经主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a4c7a87c16d3_31 := moreThanHalf
theorem rule_a4c7a87c16d3_31 (total yes : Nat) :
    check_a4c7a87c16d3_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4c7a87c16d3_31 6 3, check_a4c7a87c16d3_31 6 4, check_a4c7a87c16d3_31 5 3, check_a4c7a87c16d3_31 5 6, check_a4c7a87c16d3_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文
第五十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出修改情况的汇报或者审议结果报告和法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_a4c7a87c16d3_54 := moreThanHalf
theorem rule_a4c7a87c16d3_54 (total yes : Nat) :
    check_a4c7a87c16d3_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4c7a87c16d3_54 6 3, check_a4c7a87c16d3_54 6 4, check_a4c7a87c16d3_54 5 3, check_a4c7a87c16d3_54 5 6, check_a4c7a87c16d3_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文
第二十二条　供热单位应当履行下列义务：
（一）10月15日前完成共用供热设施的年度检查、维护、更新改造和燃料储备等工作，确保具备供热条件；
（二）供热前进行供热系统充水、试压、排气、试运行等工作，并提前七日在供热范围内公告；
（三）供热期内对共用供热设施进行定期检查、维护、维修，向热用户提供安全、稳定、连续供热；
（四）建立热用户室温检测制度，定期检测；
（五）制定事故抢修抢险和应急处理预案，并公布抢修抢险电话；
（六）向社会公示服务内容、服务标准、收费标准、办事程序和办事时限；
（七）供热期内实行二十四小时值班制度，及时处理热用户反映的问题；
（八）法律法规规定的其他义务。
提前量 · 「提前七日」
-/
def check_61d3247671f5_22 := leadDifference 7
theorem rule_61d3247671f5_22 (actual : Nat) : check_61d3247671f5_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_61d3247671f5_22 6, check_61d3247671f5_22 7, check_61d3247671f5_22 8) = (-1, 0, 1) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第二十七条　举办大型活动或者其他特殊情况需要对道路停车泊位进行临时调整的，相关停车管理部门应当提前三日将调整情况向社会公告。遇有重大活动或者突发事件时，道路停车泊位的管理者应当按照相关停车管理部门的要求，暂停道路停车泊位的使用或者提供免费停车服务。
提前量 · 「提前三日」
-/
def check_5464e99e9e12_27 := leadDifference 3
theorem rule_5464e99e9e12_27 (actual : Nat) : check_5464e99e9e12_27 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_5464e99e9e12_27 2, check_5464e99e9e12_27 3, check_5464e99e9e12_27 4) = (-1, 0, 1) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文
第三十条　违反本条例规定，扰乱、阻碍矿山生态修复工作，侵占、损坏、损毁矿山地质环境监测设施或者矿山地质环境保护与治理恢复设施的，由市、县人民政府自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_727bdd820ceb_30 := ceilingMet 3000000
theorem rule_727bdd820ceb_30 (actual : Nat) : check_727bdd820ceb_30 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_727bdd820ceb_30 2999999, check_727bdd820ceb_30 3000000, check_727bdd820ceb_30 3000001) = (true, true, false) := by decide

end LocalLaw.Supplement
