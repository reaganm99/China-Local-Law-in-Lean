import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第三十九条　列入市人民代表大会会议议程的法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a7ab5fc4ae73_39 := moreThanHalf
theorem rule_a7ab5fc4ae73_39 (total yes : Nat) :
    check_a7ab5fc4ae73_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a7ab5fc4ae73_39 6 3, check_a7ab5fc4ae73_39 6 4, check_a7ab5fc4ae73_39 5 3, check_a7ab5fc4ae73_39 5 6, check_a7ab5fc4ae73_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第四十条　列入市人民代表大会常务委员会会议议程的法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a7ab5fc4ae73_40 := moreThanHalf
theorem rule_a7ab5fc4ae73_40 (total yes : Nat) :
    check_a7ab5fc4ae73_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a7ab5fc4ae73_40 6 3, check_a7ab5fc4ae73_40 6 4, check_a7ab5fc4ae73_40 5 3, check_a7ab5fc4ae73_40 5 6, check_a7ab5fc4ae73_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第二十五条　携犬外出时，在严格管理区应当遵守下列规定：
（一）不得由未成年人单独携带犬只；
（二）应当用犬绳牵引犬只，小型犬犬绳长度不得超过两米，大中型犬犬绳长度不得超过一米；
（三）在楼道、电梯及其他拥挤场合，应当采取怀抱或者收紧犬绳等措施，预防犬只伤人；
（四）注意避让行人，尤其是老年人、残疾人、孕妇和儿童；
（五）不得乘坐除出租汽车以外的公共交通工具；乘坐出租汽车的，应当征得驾驶人同意；
（六）即时清理犬只粪便；
（七）有效制止犬只持续吠叫、追咬等攻击行人的行为；
（八）单位饲养的犬只应当拴养或者圈养，因免疫、诊疗等原因需要离开饲养场所的，应当做好安全防范措施。
数量上限 · 「不得超过两米」
-/
def check_2f4a81e183ee_25 := ceilingMet 2
theorem rule_2f4a81e183ee_25 (actual : Nat) : check_2f4a81e183ee_25 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2f4a81e183ee_25 1, check_2f4a81e183ee_25 2, check_2f4a81e183ee_25 3) = (true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第四十七条　违反本条例第十九条第二款规定的，由县（区）人民政府市容环境卫生行政主管部门责令限期改正；拒不改正的，处二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_70b5883bd33c_47 := ceilingMet 2000000
theorem rule_70b5883bd33c_47 (actual : Nat) : check_70b5883bd33c_47 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_70b5883bd33c_47 1999999, check_70b5883bd33c_47 2000000, check_70b5883bd33c_47 2000001) = (true, true, false) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十八条　物业管理委员会可以由村（居）民委员会、业主、物业使用人代表等七人以上单数组成，其中业主代表不少于物业管理委员会委员人数的二分之一。物业管理委员会成员名单应当在物业管理区域内显著位置进行不少于七日的公示。
物业管理委员会会议由主任或者主任委托的副主任召集和主持。三分之一以上的委员提议召开物业管理委员会会议的，应当组织召开会议。
数量下限 · 「不少于七日」
-/
def check_376494846322_28 := floorMet 7
theorem rule_376494846322_28 (actual : Nat) : check_376494846322_28 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_376494846322_28 6, check_376494846322_28 7, check_376494846322_28 8) = (false, true, true) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十九条　物业管理委员会的任期不得超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由乡（镇）人民政府或者街道办事处重新组建物业管理委员会。
数量上限 · 「不得超过三年」
-/
def check_376494846322_29 := ceilingMet 3
theorem rule_376494846322_29 (actual : Nat) : check_376494846322_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_376494846322_29 2, check_376494846322_29 3, check_376494846322_29 4) = (true, true, false) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第四十八条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
物业服务期限届满前，业主依法共同决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同。
物业服务期限届满前，物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
提前量 · 「提前六十日」
-/
def check_376494846322_48 := leadDifference 60
theorem rule_376494846322_48 (actual : Nat) : check_376494846322_48 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_376494846322_48 59, check_376494846322_48 60, check_376494846322_48 61) = (-1, 0, 1) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第五十一条　物业服务人退出物业项目时，新物业服务人尚未进入且未成立业主大会、业主委员会或者物业管理委员会的，乡（镇）人民政府或者街道办事处应当确定临时物业服务人，由临时物业服务人提供保安、保洁、共用设施设备运行等基本物业服务。
提供临时物业服务的，乡（镇）人民政府、街道办事处应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。临时物业服务期限一般不超过六个月，费用由全体业主承担。
临时物业服务期间，乡（镇）人民政府或者街道办事处应当组织业主共同决定后续物业管理方式。
数量上限 · 「不超过六个月」
-/
def check_376494846322_51 := ceilingMet 6
theorem rule_376494846322_51 (actual : Nat) : check_376494846322_51 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_376494846322_51 5, check_376494846322_51 6, check_376494846322_51 7) = (true, true, false) := by decide

end LocalLaw.Supplement
