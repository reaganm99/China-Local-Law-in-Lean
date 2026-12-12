import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文
第九条　任何单位和个人不得侵占公园绿地，不得擅自改变公园绿地的使用性质。
因建设或者其他特殊需要临时占用城市公园绿地的，建设单位应当经城市绿化主管部门同意，并依法办理临时用地手续。临时占用公园绿地的期限一般不得超过二年，能源、交通、水利等建设周期较长的基础设施项目占用期限不得超过四年；法律、行政法规另有规定的除外。占用期满后，应当按照规定的期限、质量要求恢复公园绿地。
在城市公园绿地配置交通设施或者供排水、电力、通信等公共设施设备，办理相关手续时应当征求城市绿化主管部门意见；属于改变公园绿地使用性质的，应当依法报城市绿化主管部门审批。
数量上限 · 「不得超过二年」
-/
def check_556298360920_9 := ceilingMet 2
theorem rule_556298360920_9 (actual : Nat) : check_556298360920_9 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_556298360920_9 1, check_556298360920_9 2, check_556298360920_9 3) = (true, true, false) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文
第三十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_39c4f781ddd1_33 := moreThanHalf
theorem rule_39c4f781ddd1_33 (total yes : Nat) :
    check_39c4f781ddd1_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_39c4f781ddd1_33 6 3, check_39c4f781ddd1_33 6 4, check_39c4f781ddd1_33 5 3, check_39c4f781ddd1_33 5 6, check_39c4f781ddd1_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文
第五十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_39c4f781ddd1_53 := moreThanHalf
theorem rule_39c4f781ddd1_53 (total yes : Nat) :
    check_39c4f781ddd1_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_39c4f781ddd1_53 6 3, check_39c4f781ddd1_53 6 4, check_39c4f781ddd1_53 5 3, check_39c4f781ddd1_53 5 6, check_39c4f781ddd1_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文
第十八条　城市生活垃圾中转站等垃圾转运设施管理单位应当遵守下列规定：
（一）保持通风、除尘、除臭设施设备完好；
（二）密闭存放垃圾，存放时间不得超过12小时；
（三）及时清理作业场地，保持生活垃圾转运设施和周边环境干净整洁；
（四）设置消毒、杀虫、杀鼠等装置，并定期消杀；
（五）设置交通指示、烟火管制指示等安全标志；
（六）法律、法规以及行业技术规范规定的其他事项。
数量上限 · 「不得超过12小时」
-/
def check_adb7afb56c52_18 := ceilingMet 12
theorem rule_adb7afb56c52_18 (actual : Nat) : check_adb7afb56c52_18 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_adb7afb56c52_18 11, check_adb7afb56c52_18 12, check_adb7afb56c52_18 13) = (true, true, false) := by decide

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文
第十三条　水产养殖生产者应当保障尾水处理设施正常运行，不得擅自闲置或者拆除；确需闲置、拆除的，应当提前十五日向所在地生态环境主管部门书面申请，经批准后方可闲置、拆除。不能正常运行的，水产养殖生产者应当按照有关规定立即停止排放污染物，经采取措施达到排放标准后方可排放，并及时向所在地生态环境主管部门报告。
县级以上人民政府渔业、生态环境主管部门探索建立水产养殖尾水治理改造和管护的长效机制。
提前量 · 「提前十五日」
-/
def check_9c88f3b46281_13 := leadDifference 15
theorem rule_9c88f3b46281_13 (actual : Nat) : check_9c88f3b46281_13 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_9c88f3b46281_13 14, check_9c88f3b46281_13 15, check_9c88f3b46281_13 16) = (-1, 0, 1) := by decide

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文
第二十二条　违反本规定第八条规定，使用含有毒有害物质的水产养殖用兽药、饲料、饵料、添加剂的，由县级以上人民政府渔业主管部门责令改正，情节严重的，可以处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_9c88f3b46281_22 := ceilingMet 3000000
theorem rule_9c88f3b46281_22 (actual : Nat) : check_9c88f3b46281_22 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_9c88f3b46281_22 2999999, check_9c88f3b46281_22 3000000, check_9c88f3b46281_22 3000001) = (true, true, false) := by decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文
第三十一条　违反本条例第十一条规定，未建设污染防治配套设施或者自行建设的配套设施不合格，也未委托第三方对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场即投入生产、使用，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以对畜禽养殖场处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_7819ce498627_31 := ceilingMet 10000000
theorem rule_7819ce498627_31 (actual : Nat) : check_7819ce498627_31 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_7819ce498627_31 9999999, check_7819ce498627_31 10000000, check_7819ce498627_31 10000001) = (true, true, false) := by decide

end LocalLaw.Supplement
