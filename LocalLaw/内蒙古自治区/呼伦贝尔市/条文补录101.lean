import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_84393de6381b_25 := moreThanHalf
theorem rule_84393de6381b_25 (total yes : Nat) :
    check_84393de6381b_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_84393de6381b_25 6 3, check_84393de6381b_25 6 4, check_84393de6381b_25 5 3, check_84393de6381b_25 5 6, check_84393de6381b_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文
第四十四条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_84393de6381b_44 := moreThanHalf
theorem rule_84393de6381b_44 (total yes : Nat) :
    check_84393de6381b_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_84393de6381b_44 6 3, check_84393de6381b_44 6 4, check_84393de6381b_44 5 3, check_84393de6381b_44 5 6, check_84393de6381b_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文
第五十五条　地方性法规解释草案表决稿，经常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_84393de6381b_55 := moreThanHalf
theorem rule_84393de6381b_55 (total yes : Nat) :
    check_84393de6381b_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_84393de6381b_55 6 3, check_84393de6381b_55 6 4, check_84393de6381b_55 5 3, check_84393de6381b_55 5 6, check_84393de6381b_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文
第三十四条　违反本条例规定，有下列行为之一的，由旗（市、区）人民政府负责城镇绿化监督管理工作的部门责令停止侵害，可以按照下列规定处以罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）在树木上钉栓、悬挂重物等损坏树木的，处200元以上500元以下罚款；
（二）擅自在绿地内摆摊设点、设置商业广告或者行驶车辆的，处200元以上500元以下罚款；
（三）损坏滴灌、微灌等绿化设施和坐凳、雕塑、护栏等绿化附属设施的，处设施价值一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_716b915a4f5e_34 := scaledBand 1 3
theorem rule_716b915a4f5e_34 (base paid : Nat) :
    check_716b915a4f5e_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_716b915a4f5e_34 101 100, check_716b915a4f5e_34 101 101, check_716b915a4f5e_34 101 303, check_716b915a4f5e_34 101 304, check_716b915a4f5e_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文
第十六条　违反本条例第十三条第一款规定的，由城市管理综合执法部门或者相关主管部门责令改正；拒不改正的，视情节轻重，可以处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_d0747b4b4e1d_16 := ceilingMet 100000
theorem rule_d0747b4b4e1d_16 (actual : Nat) : check_d0747b4b4e1d_16 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_d0747b4b4e1d_16 99999, check_d0747b4b4e1d_16 100000, check_d0747b4b4e1d_16 100001) = (true, true, false) := by decide

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文
第十二条　樟子松按照树龄实行分级保护，并实施定期巡查制度。树龄一百年以上的樟子松为古树，实行重点保护，至少每月巡查一次；树龄不满一百年的樟子松实行严格保护，至少三个月巡查一次；对樟子松幼苗实行特别管护，至少六个月巡查一次。在巡查中发现樟子松有异常情况或者环境状况影响樟子松生长的，应当及时采取保护和救治措施，并将巡查情况、采取措施和处理过程记入樟子松档案。
数量下限 · 「至少三个月」
-/
def check_4df1c9f4b6f0_12 := floorMet 3
theorem rule_4df1c9f4b6f0_12 (actual : Nat) : check_4df1c9f4b6f0_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_4df1c9f4b6f0_12 2, check_4df1c9f4b6f0_12 3, check_4df1c9f4b6f0_12 4) = (false, true, true) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十三条　电梯维护保养单位应当履行下列职责：
（一）与使用单位签订书面电梯维护保养合同；
（二）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定安全管理制度和维护保养计划；
（三）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于五年；
（四）在电梯轿厢内或者出入口的显著位置公示本单位名称及应急救援电话、最近一次维护保养信息，信息至少包括维护保养人员、维护保养时间和内容等；
（五）定期组织对本单位作业人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于三年；
（六）维护保养应当由具备相应资格的人员作业，并落实安全防护措施，保证作业安全；
（七）对电梯的维护保养质量进行不定期检查，对作业人员的职责履行情况进行监督，并予以记录；对公众聚集场所、高强度使用的电梯，应当增加维护保养频次和维护保养项目；
（八）至少每十五日对电梯进行一次清洁、润滑、调整和检查；
（九）储备维护保养所需的常用配件，更换的电梯零部件应当有产品质量合格证明，其安全附件以及安全保护装置应当有型式试验证明；
（十）电梯维护保养业务不得转包、分包，或者变相转包、分包；
（十一）建立二十四小时值班制度，发现故障或者接到故障通知后，应当及时排除故障；故障暂时难以排除的，应当将解决方案书面告知电梯使用单位，并告知其在故障排除前停用电梯；
（十二）法律、法规和安全技术规范规定的其他职责。
数量下限 · 「不少于五年」
-/
def check_cfd7fc1dd184_23 := floorMet 5
theorem rule_cfd7fc1dd184_23 (actual : Nat) : check_cfd7fc1dd184_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cfd7fc1dd184_23 4, check_cfd7fc1dd184_23 5, check_cfd7fc1dd184_23 6) = (false, true, true) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十五条　从事电梯检验、检测服务的机构，应当具备相应的资质，方可从事检验、检测工作，并履行下列职责：
（一）实施现场检验、检测应当由不少于二名具有相应资格的人员进行；
（二）发现不符合要求项目，应当及时提出检验、检测意见；
（三）出具检验、检测报告，并对出具的报告负责；
（四）发现电梯存在严重事故隐患时，应当立即通知使用单位停止使用电梯，采取相应措施，同时向电梯所在地旗（市、区）人民政府市场监督管理部门报告。
数量下限 · 「不少于二名」
-/
def check_cfd7fc1dd184_25 := floorMet 2
theorem rule_cfd7fc1dd184_25 (actual : Nat) : check_cfd7fc1dd184_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cfd7fc1dd184_25 1, check_cfd7fc1dd184_25 2, check_cfd7fc1dd184_25 3) = (false, true, true) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第三十七条　除不可抗力外，电梯维护保养单位接到困人故障报告或者事故通知后，城区应当在三十分钟内赶到现场实施救援解困，其他区域不得超过一小时。
维护保养单位无法完成救援解困的，应当立即向消防救援机构报警。消防救援机构在接到报警后，应当立即启动应急救援程序。
数量上限 · 「不得超过一小时」
-/
def check_cfd7fc1dd184_37 := ceilingMet 1
theorem rule_cfd7fc1dd184_37 (actual : Nat) : check_cfd7fc1dd184_37 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cfd7fc1dd184_37 0, check_cfd7fc1dd184_37 1, check_cfd7fc1dd184_37 2) = (true, true, false) := by decide

end LocalLaw.Supplement
