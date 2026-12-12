import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第四十二条　物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由街道办事处、镇人民政府重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_7aabbf2f887c_42 := ceilingMet 3
theorem rule_7aabbf2f887c_42 (actual : Nat) : check_7aabbf2f887c_42 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7aabbf2f887c_42 2, check_7aabbf2f887c_42 3, check_7aabbf2f887c_42 4) = (true, true, false) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第五十条　物业服务人应当在物业服务管理区域内显著位置设置公示栏，并通过市物业服务监管平台，如实公示、及时更新下列信息：
（一）物业服务人的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
（二）物业服务内容和标准、收费标准和方式等；
（三）电梯、消防等具有专业技术要求的设施设备的日常维修保养单位名称、资质、联系方式、维保方案以及应急处置方案等管理档案；
（四）上年度物业服务合同履行及物业服务项目收支情况、本年度物业服务项目收支预算；
（五）上年度公共水电热费用等分摊情况、物业费、公共收益收支与维修资金使用情况；
（六）业主进行房屋装饰装修活动的情况；
（七）物业服务管理区域内车位、车库的出售和出租情况；
（八）其他应当公示的信息。
物业服务管理法律法规、物业服务人、业主委员会信息以及收费方式和标准，应予持续公示；分摊费用、公共收益收支情况每半年公示一次；业主委员会、物业管理委员会决定事项公示期不少于十日。公示期业主对公示内容提出异议的，物业服务人应当予以答复。
数量下限 · 「不少于十日」
-/
def check_7aabbf2f887c_50 := floorMet 10
theorem rule_7aabbf2f887c_50 (actual : Nat) : check_7aabbf2f887c_50 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_7aabbf2f887c_50 9, check_7aabbf2f887c_50 10, check_7aabbf2f887c_50 11) = (false, true, true) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第五十六条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
物业服务期限届满前，业主依法共同决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同。
物业服务期限届满前，物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
提前量 · 「提前六十日」
-/
def check_7aabbf2f887c_56 := leadDifference 60
theorem rule_7aabbf2f887c_56 (actual : Nat) : check_7aabbf2f887c_56 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_7aabbf2f887c_56 59, check_7aabbf2f887c_56 60, check_7aabbf2f887c_56 61) = (-1, 0, 1) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第五十九条　物业服务管理区域突发失管状态时，街道办事处、镇人民政府应当确定应急物业服务人，提供供水、供电、供气、供暖、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处、镇人民政府应当将服务内容、服务期限、服务费用等相关内容在物业服务管理区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、镇人民政府应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_7aabbf2f887c_59 := ceilingMet 6
theorem rule_7aabbf2f887c_59 (actual : Nat) : check_7aabbf2f887c_59 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7aabbf2f887c_59 5, check_7aabbf2f887c_59 6, check_7aabbf2f887c_59 7) = (true, true, false) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文
第二十二条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_212ad163d4c3_22 := moreThanHalf
theorem rule_212ad163d4c3_22 (total yes : Nat) :
    check_212ad163d4c3_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_212ad163d4c3_22 6 3, check_212ad163d4c3_22 6 4, check_212ad163d4c3_22 5 3, check_212ad163d4c3_22 5 6, check_212ad163d4c3_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文
第三十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_212ad163d4c3_39 := moreThanHalf
theorem rule_212ad163d4c3_39 (total yes : Nat) :
    check_212ad163d4c3_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_212ad163d4c3_39 6 3, check_212ad163d4c3_39 6 4, check_212ad163d4c3_39 5 3, check_212ad163d4c3_39 5 6, check_212ad163d4c3_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文
第四十九条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_212ad163d4c3_49 := moreThanHalf
theorem rule_212ad163d4c3_49 (total yes : Nat) :
    check_212ad163d4c3_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_212ad163d4c3_49 6 3, check_212ad163d4c3_49 6 4, check_212ad163d4c3_49 5 3, check_212ad163d4c3_49 5 6, check_212ad163d4c3_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文
第三十三条　因建设或者其他特殊情况需要临时占用城市绿地的，占用者应当报绿化行政主管部门同意，并按照有关规定办理临时用地手续。
临时占用城市绿地的时间一般不得超过两年，占用期满后，由占用者恢复绿地原貌，并移交绿化管护责任人。恢复绿地原貌的费用由占用者承担。
数量上限 · 「不得超过两年」
-/
def check_8abb29f24d27_33 := ceilingMet 2
theorem rule_8abb29f24d27_33 (actual : Nat) : check_8abb29f24d27_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8abb29f24d27_33 1, check_8abb29f24d27_33 2, check_8abb29f24d27_33 3) = (true, true, false) := by decide

end LocalLaw.Supplement
