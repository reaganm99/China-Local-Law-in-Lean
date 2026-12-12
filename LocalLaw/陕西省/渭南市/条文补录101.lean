import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第十三条　县（市、区）人民政府编制传统村落保护规划时，组织编制机关应当将规划草案公示，广泛征求有关部门、专家和公众的意见，公示时间不少于三十日；必要时，可以举行听证。
保护规划报送审批文件中应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_6bd8705c5241_13 := floorMet 30
theorem rule_6bd8705c5241_13 (actual : Nat) : check_6bd8705c5241_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6bd8705c5241_13 29, check_6bd8705c5241_13 30, check_6bd8705c5241_13 31) = (false, true, true) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c2820e8b8453_20 := moreThanHalf
theorem rule_c2820e8b8453_20 (total yes : Nat) :
    check_c2820e8b8453_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2820e8b8453_20 6 3, check_c2820e8b8453_20 6 4, check_c2820e8b8453_20 5 3, check_c2820e8b8453_20 5 6, check_c2820e8b8453_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第三十六条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_c2820e8b8453_36 := moreThanHalf
theorem rule_c2820e8b8453_36 (total yes : Nat) :
    check_c2820e8b8453_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2820e8b8453_36 6 3, check_c2820e8b8453_36 6 4, check_c2820e8b8453_36 5 3, check_c2820e8b8453_36 5 6, check_c2820e8b8453_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第四十六条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_c2820e8b8453_46 := moreThanHalf
theorem rule_c2820e8b8453_46 (total yes : Nat) :
    check_c2820e8b8453_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2820e8b8453_46 6 3, check_c2820e8b8453_46 6 4, check_c2820e8b8453_46 5 3, check_c2820e8b8453_46 5 6, check_c2820e8b8453_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第五十五条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要的实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_c2820e8b8453_55 := floorMet 3
theorem rule_c2820e8b8453_55 (actual : Nat) : check_c2820e8b8453_55 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c2820e8b8453_55 2, check_c2820e8b8453_55 3, check_c2820e8b8453_55 4) = (false, true, true) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第十八条　二次供水设施因施工、设备维修等确需停止供水的，应当经供水行政主管部门批准并提前24小时通知用户做好储水准备；因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时通知用户，尽快恢复正常供水，并报告供水行政主管部门。超过24小时不能恢复供水的，应当采取应急供水措施，保障居民基本生活用水。
提前量 · 「提前24小时」
-/
def check_ce0b0a05f96d_18 := leadDifference 24
theorem rule_ce0b0a05f96d_18 (actual : Nat) : check_ce0b0a05f96d_18 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_ce0b0a05f96d_18 23, check_ce0b0a05f96d_18 24, check_ce0b0a05f96d_18 25) = (-1, 0, 1) := by decide

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文
第二十二条　违反本条例第九条第七项规定，盗伐林木的，由大荔县林业行政主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款；滥伐林木的，由大荔县林业行政主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。盗伐滥伐林木构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_00025105e10a_22 := scaledBand 5 10
theorem rule_00025105e10a_22 (base paid : Nat) :
    check_00025105e10a_22 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_00025105e10a_22 101 504, check_00025105e10a_22 101 505, check_00025105e10a_22 101 1010, check_00025105e10a_22 101 1011, check_00025105e10a_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文
第十七条　建设项目确需临时占用湿地的，用地单位或者个人应当依据土地管理法、水法、森林法、草原法等有关法律法规的规定办理，并向有关行政主管部门提交湿地临时占用方案，明确湿地占用范围、期限、用途、相应的修复措施等。
临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_fa2fa2b150d9_17 := ceilingMet 2
theorem rule_fa2fa2b150d9_17 (actual : Nat) : check_fa2fa2b150d9_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_fa2fa2b150d9_17 1, check_fa2fa2b150d9_17 2, check_fa2fa2b150d9_17 3) = (true, true, false) := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第十四条　韩城古城保护规划和保护方案报送审批前，应当将相关草案公示，广泛征求有关部门、专家和公众的意见，公示时间不少于三十日，必要时，可以举行听证。保护规划和保护方案报送审批文件中应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_8710586137b1_14 := floorMet 30
theorem rule_8710586137b1_14 (actual : Nat) : check_8710586137b1_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8710586137b1_14 29, check_8710586137b1_14 30, check_8710586137b1_14 31) = (false, true, true) := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第二十三条　审批本条例第二十二条规定的建设活动时，应当组织专家论证，并将审批事项予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不得少于二十日。
利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于二十日」
-/
def check_8710586137b1_23 := floorMet 20
theorem rule_8710586137b1_23 (actual : Nat) : check_8710586137b1_23 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8710586137b1_23 19, check_8710586137b1_23 20, check_8710586137b1_23 21) = (false, true, true) := by decide

end LocalLaw.Supplement
