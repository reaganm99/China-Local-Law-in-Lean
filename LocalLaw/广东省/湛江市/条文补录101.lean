import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第十七条　电力外线工程建设项目，新建、扩建获得用水接入外线工程建设项目，中低压天然气外线工程建设项目在工程建设项目管理系统统一收件、统一出件、资料共享、并联审批，审批办理时限不超过五个工作日。
数量上限 · 「不超过五个工作日」
-/
def check_5f37970b3d5d_17 := ceilingMet 5
theorem rule_5f37970b3d5d_17 (actual : Nat) : check_5f37970b3d5d_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_5f37970b3d5d_17 4, check_5f37970b3d5d_17 5, check_5f37970b3d5d_17 6) = (true, true, false) := by decide

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第四十三条　市、县（市、区）人民政府应当建立涉企政策清单制度，及时公布并定期开展清理。
制定涉企政策应当按照规定进行公平竞争审查和合法性审核，采取实地调研、座谈会、论证会、听证会等形式，充分听取、合理采纳市场主体和行业协会、商会的意见和建议。除依法需要保密外，应当通过报纸、网络等方式向社会公开征求意见，并建立健全意见采纳情况反馈机制，征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_5f37970b3d5d_43 := floorMet 30
theorem rule_5f37970b3d5d_43 (actual : Nat) : check_5f37970b3d5d_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5f37970b3d5d_43 29, check_5f37970b3d5d_43 30, check_5f37970b3d5d_43 31) = (false, true, true) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第十二条　市人民代表大会常务委员会编制立法规划和立法计划，应当向公众、市人民代表大会代表、在湛的全国和省人民代表大会代表，各县（市、区）人民代表大会常务委员会、有关单位和基层立法联系点征集立法建议项目。征集立法建议项目的时间应当不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_8f14e4ea4198_12 := floorMet 30
theorem rule_8f14e4ea4198_12 (actual : Nat) : check_8f14e4ea4198_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8f14e4ea4198_12 29, check_8f14e4ea4198_12 30, check_8f14e4ea4198_12 31) = (false, true, true) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第十八条　市人民代表大会常务委员会法制工作机构应当认真研究代表议案、建议、有关方面意见和论证情况，根据经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域立法的要求，拟订每届的立法规划草案；以立法规划为基础，拟订每年的立法计划草案。
立法规划草案和立法计划草案应当向市人民代表大会代表、在湛的全国和省人民代表大会代表征求意见。立法规划草案和立法计划草案征求人民代表大会代表意见的时间应当不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_8f14e4ea4198_18 := floorMet 15
theorem rule_8f14e4ea4198_18 (actual : Nat) : check_8f14e4ea4198_18 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_8f14e4ea4198_18 14, check_8f14e4ea4198_18 15, check_8f14e4ea4198_18 16) = (false, true, true) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第四十一条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8f14e4ea4198_41 := moreThanHalf
theorem rule_8f14e4ea4198_41 (total yes : Nat) :
    check_8f14e4ea4198_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f14e4ea4198_41 6 3, check_8f14e4ea4198_41 6 4, check_8f14e4ea4198_41 5 3, check_8f14e4ea4198_41 5 6, check_8f14e4ea4198_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第六十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8f14e4ea4198_65 := moreThanHalf
theorem rule_8f14e4ea4198_65 (total yes : Nat) :
    check_8f14e4ea4198_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f14e4ea4198_65 6 3, check_8f14e4ea4198_65 6 4, check_8f14e4ea4198_65 5 3, check_8f14e4ea4198_65 5 6, check_8f14e4ea4198_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第七十九条　法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_8f14e4ea4198_79 := moreThanHalf
theorem rule_8f14e4ea4198_79 (total yes : Nat) :
    check_8f14e4ea4198_79 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f14e4ea4198_79 6 3, check_8f14e4ea4198_79 6 4, check_8f14e4ea4198_79 5 3, check_8f14e4ea4198_79 5 6, check_8f14e4ea4198_79 0 0) =
    (false, true, true, false, false) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第十三条　市、县（市）人民政府认为具有保护价值而尚未纳入历史建筑保护名录的建筑物、构筑物，可以确定为预先保护对象。预先保护期限自预先保护通知发出之日起不超过十二个月。
因预先保护对有关单位或者个人的合法权益造成损失的，当地人民政府应当给予补偿。
数量上限 · 「不超过十二个月」
-/
def check_80df0ed8ef3c_13 := ceilingMet 12
theorem rule_80df0ed8ef3c_13 (actual : Nat) : check_80df0ed8ef3c_13 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_80df0ed8ef3c_13 11, check_80df0ed8ef3c_13 12, check_80df0ed8ef3c_13 13) = (true, true, false) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十五条　业主大会筹备组应当依法履行职责，自成立之日起六个月内组织召开首次业主大会会议，不得以筹备组名义从事与业主大会筹备无关的活动。
业主大会筹备组就筹备工作作出的决定应当经筹备组成员充分讨论，并经筹备组成员过半数同意。无法达成一致意见的，由筹备组组长作出决定。业主对筹备组的决定有异议的，应当书面提出，筹备组应当在首次业主大会会议召开之前研究处理并作出答复。
业主大会筹备组未能在六个月内召开首次业主大会会议的，自动解散。期限届满十五日前，业主大会筹备组可以向辖区乡镇人民政府、街道办事处申请延长业主大会筹备组工作期限，经辖区乡镇人民政府、街道办事处同意，可以延期六十日。
过半数 · 「过半数」
-/
def check_fe565ba2ea69_15 := moreThanHalf
theorem rule_fe565ba2ea69_15 (total yes : Nat) :
    check_fe565ba2ea69_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fe565ba2ea69_15 6 3, check_fe565ba2ea69_15 6 4, check_fe565ba2ea69_15 5 3, check_fe565ba2ea69_15 5 6, check_fe565ba2ea69_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第三十二条　物业服务人应当在乡镇人民政府、街道办事处指导监督下，在物业管理区域显著位置设立物业服务信息监督公示栏，公示下列信息：
（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防、电力、二次供水等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
（四）自行招用保安员的单位备案回执、保安员花名册及持保安员证等情况；
（五）物业费收支情况、按照物业服务合同约定应当公布的物业费年度预决算情况；
（六）住宅专项维修资金的筹集、使用情况；
（七）共用场地、共用设施设备产生水电用量、单价、金额和费用分摊情况；
（八）由物业服务人经营、管理的业主共有部分的经营与收益情况，包括相关合同等；
（九）其他依照法律法规规定和物业服务合同、管理规约约定应当公布的信息。
前款第一项至第四项信息应当长期公示并及时更新；第五项至第八项信息应当每年至少公示一次，公示时间不得少于六十日。
物业服务人开展家政、养老等服务业务也应当对外公示，按双方约定价格收取服务费用。
业主有权查阅、复制本条第一款各项公示资料，物业服务人应当予以配合，复制费用由查阅人承担。业主对公示内容有异议的，物业服务人应当予以书面答复。
数量下限 · 「不得少于六十日」
-/
def check_fe565ba2ea69_32 := floorMet 60
theorem rule_fe565ba2ea69_32 (actual : Nat) : check_fe565ba2ea69_32 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_fe565ba2ea69_32 59, check_fe565ba2ea69_32 60, check_fe565ba2ea69_32 61) = (false, true, true) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第四十五条　违反本条例第十六条第一款规定的，由物业所在地县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_fe565ba2ea69_45 := ceilingMet 5000000
theorem rule_fe565ba2ea69_45 (actual : Nat) : check_fe565ba2ea69_45 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_fe565ba2ea69_45 4999999, check_fe565ba2ea69_45 5000000, check_fe565ba2ea69_45 5000001) = (true, true, false) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第二十一条　驾驶电动自行车应当遵守下列规定：
（一）年满十六周岁，且没有妨碍安全驾驶的身体缺陷和疾病；
（二）携带行驶证和悬挂号牌；
（三）在电动自行车专用道或者非机动车道内行驶；没有划设电动自行车专用道或者非机动车道的，靠车行道右侧行驶；
（四）遵守交通信号灯、交通标志、交通标线，服从交通警察的指挥；
（五）佩戴安全头盔；
（六）不得驾驶未依法登记的电动自行车；
（七）不得逆向行驶、扶身并行、互相追逐或者曲折竞驶；
（八）不得以手持方式使用通讯工具或者单手扶持行驶；
（九）不得醉酒驾驶；
（十）不得故意遮挡、污损号牌或者使用他人的号牌、行驶证；
（十一）不得使用伪造、变造的号牌、行驶证；
（十二）不得驾驶拼装、加装、改装的电动自行车；
（十三）法律法规的其他规定。
年满周岁 · 「年满十六周岁」
-/
def check_78d00f07eaef_21 := floorMet 16
theorem rule_78d00f07eaef_21 (actual : Nat) : check_78d00f07eaef_21 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_78d00f07eaef_21 15, check_78d00f07eaef_21 16, check_78d00f07eaef_21 17) = (false, true, true) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第三十七条　驾驶电机输出功率、电池额定电压、整车质量或者设计最高时速超出国家标准的电动自行车违反本条例第二十一条第一项至第十项关于道路通行规则规定的，由公安机关交通管理部门对驾驶人处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_78d00f07eaef_37 := ceilingMet 20000
theorem rule_78d00f07eaef_37 (actual : Nat) : check_78d00f07eaef_37 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_78d00f07eaef_37 19999, check_78d00f07eaef_37 20000, check_78d00f07eaef_37 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
