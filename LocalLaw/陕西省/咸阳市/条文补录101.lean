import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第十四条　住建和有关管理部门可以在校园周边道路设置永久或临时性人行道，结合人行道建设情况，在具备条件的校园出入口两侧不少于30米的人行道范围内，校园可以设置有隔离护栏或其他分隔设施的全封闭护学通道。
数量下限 · 「不少于30米」
-/
def check_c9327c69fa52_14 := floorMet 30
theorem rule_c9327c69fa52_14 (actual : Nat) : check_c9327c69fa52_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c9327c69fa52_14 29, check_c9327c69fa52_14 30, check_c9327c69fa52_14 31) = (false, true, true) := by decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文
第二十二条　备案审查机构收到规范性文件以及对规范性文件提出的审查要求或者审查建议后，应当在三个月内提出审查意见。情况特殊的，可以适当延长审查期限，但一般不得超过六个月。
有关委员会对分送的规范性文件一般应当在一个月内提出书面审查意见；有特殊情况可以延长，延长期限一般不得超过一个月。
数量上限 · 「不得超过六个月」
-/
def check_3d27038124b3_22 := ceilingMet 6
theorem rule_3d27038124b3_22 (actual : Nat) : check_3d27038124b3_22 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_3d27038124b3_22 5, check_3d27038124b3_22 6, check_3d27038124b3_22 7) = (true, true, false) := by decide

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文
第三十四条　市、县（市、区）人民政府建立促进科技成果转化的财政资金预算工作机制，引导社会资金投入，推动科技成果转化资金投入的多元化。
市、县（市、区）人民政府应当逐步提高科学技术投入的总体水平，确保财政科技投入高于本级财政经常性收入的增长幅度。市、县（市、区）财政科技预算用于科技成果转化的部分不低于百分之五十。
比例下限 · 「不低于百分之五十」
-/
def check_736701d5a470_34 := fractionMin 50 100
theorem rule_736701d5a470_34 (total part : Nat) :
    check_736701d5a470_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_736701d5a470_34 100 49, check_736701d5a470_34 100 50, check_736701d5a470_34 100 51, check_736701d5a470_34 0 0, check_736701d5a470_34 100 101) =
    (false, true, true, false, false) := by decide

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文
第四十九条　科技成果转化专业服务机构及其从业人员违反本条例规定，故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由政府有关部门依照管理职责责令改正，处以十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，由市场监督管理部门依法吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
科技成果转化专业服务机构及其从业人员违反本条例规定泄露国家秘密或者当事人的商业秘密的，依照有关法律、行政法规的规定承担相应的法律责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_736701d5a470_49 := scaledBand 1 3
theorem rule_736701d5a470_49 (base paid : Nat) :
    check_736701d5a470_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_736701d5a470_49 101 100, check_736701d5a470_49 101 101, check_736701d5a470_49 101 303, check_736701d5a470_49 101 304, check_736701d5a470_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6cb0dcf265d9_21 := moreThanHalf
theorem rule_6cb0dcf265d9_21 (total yes : Nat) :
    check_6cb0dcf265d9_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6cb0dcf265d9_21 6 3, check_6cb0dcf265d9_21 6 4, check_6cb0dcf265d9_21 5 3, check_6cb0dcf265d9_21 5 6, check_6cb0dcf265d9_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第三十七条　法规草案审议稿经常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_6cb0dcf265d9_37 := moreThanHalf
theorem rule_6cb0dcf265d9_37 (total yes : Nat) :
    check_6cb0dcf265d9_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6cb0dcf265d9_37 6 3, check_6cb0dcf265d9_37 6 4, check_6cb0dcf265d9_37 5 3, check_6cb0dcf265d9_37 5 6, check_6cb0dcf265d9_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第四十九条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_6cb0dcf265d9_49 := moreThanHalf
theorem rule_6cb0dcf265d9_49 (total yes : Nat) :
    check_6cb0dcf265d9_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6cb0dcf265d9_49 6 3, check_6cb0dcf265d9_49 6 4, check_6cb0dcf265d9_49 5 3, check_6cb0dcf265d9_49 5 6, check_6cb0dcf265d9_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第五十八条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_6cb0dcf265d9_58 := floorMet 3
theorem rule_6cb0dcf265d9_58 (actual : Nat) : check_6cb0dcf265d9_58 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_6cb0dcf265d9_58 2, check_6cb0dcf265d9_58 3, check_6cb0dcf265d9_58 4) = (false, true, true) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第七十五条　依照本条例第七十四条第二款规定，提请市人民代表大会常务委员会裁决的，由市人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6cb0dcf265d9_75 := moreThanHalf
theorem rule_6cb0dcf265d9_75 (total yes : Nat) :
    check_6cb0dcf265d9_75 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6cb0dcf265d9_75 6 3, check_6cb0dcf265d9_75 6 4, check_6cb0dcf265d9_75 5 3, check_6cb0dcf265d9_75 5 6, check_6cb0dcf265d9_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第二十六条　养犬人携犬出户时应当遵守下列规定：
（一）在犬只颈部佩戴智能犬牌；
（二）由完全民事行为能力人使用束犬链（绳）牵领，束犬链（绳）不得超过2米，并为大型犬只佩戴犬用嘴套；
（三）避让他人；
（四）在楼道、电梯及其他拥挤场合，避开高峰时间并怀抱犬只或者收紧束犬链（绳）、贴身携带犬只；
（五）携带清洁工具，即时清理犬只便溺。
数量上限 · 「不得超过2米」
-/
def check_8c3326efec32_26 := ceilingMet 2
theorem rule_8c3326efec32_26 (actual : Nat) : check_8c3326efec32_26 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8c3326efec32_26 1, check_8c3326efec32_26 2, check_8c3326efec32_26 3) = (true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十条　犬只收容场所应当按照下列规定安置收容的犬只：
（一）能够查明养犬人的，应当通知养犬人携带有效证件在十日内认领；养犬人无正当理由逾期未认领的，视为弃养，按照无主犬安置；
（二）无法查明养犬人的，应当在有关信息平台发布不少于五日的犬只招领公告，告知养犬人在公告发布之日起十日内携带有效证件认领；逾期无人认领的，视为无主犬；
（三）弃养犬、无主犬和被没收的犬只，符合免疫要求的，可以由具备养犬条件的单位和个人领养。
养犬人领回原所养犬只的，应当承担犬只在收容场所发生的饲养、免疫、检疫、医疗等费用。
数量下限 · 「不少于五日」
-/
def check_8c3326efec32_40 := floorMet 5
theorem rule_8c3326efec32_40 (actual : Nat) : check_8c3326efec32_40 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_8c3326efec32_40 4, check_8c3326efec32_40 5, check_8c3326efec32_40 6) = (false, true, true) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第十八条　市人民政府应当根据空气质量预警级别的预测，提前24小时发布预警信息；当预测或监测空气质量预警级别发生变化时，应当及时发布预警级别升高、降低或解除预警信息；县（市、区）人民政府、市级有关部门和单位、相关企业应当立即采取相应级别的响应措施。
市人民政府在接到省人民政府及其有关部门调整或解除区域预警提示信息时，应当按照预警信息要求，及时调整或解除相应级别的响应措施。
提前量 · 「提前24小时」
-/
def check_56768805f4ca_18 := leadDifference 24
theorem rule_56768805f4ca_18 (actual : Nat) : check_56768805f4ca_18 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_56768805f4ca_18 23, check_56768805f4ca_18 24, check_56768805f4ca_18 25) = (-1, 0, 1) := by decide

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文
第二十七条　违反本条例规定，损毁大佛寺石窟保护标志的，由县级以上人民政府文物行政部门给予警告，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_09534db470f8_27 := ceilingMet 50000
theorem rule_09534db470f8_27 (actual : Nat) : check_09534db470f8_27 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_09534db470f8_27 49999, check_09534db470f8_27 50000, check_09534db470f8_27 50001) = (true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第四十九条　生活垃圾收集、运输、处理单位在约定服务期内，不得擅自停业、歇业。确需停业、歇业的，应当提前六个月书面向所在地的环境卫生主管部门报告。
提前量 · 「提前六个月」
-/
def check_ae5fe15a34b6_49 := leadDifference 6
theorem rule_ae5fe15a34b6_49 (actual : Nat) : check_ae5fe15a34b6_49 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_ae5fe15a34b6_49 5, check_ae5fe15a34b6_49 6, check_ae5fe15a34b6_49 7) = (-1, 0, 1) := by decide

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文
第九条　市、县（市、区）文化主管部门应当会同有关部门依法编制本级非物质文化遗产保护规划，经本级人民政府批准后实施，并报本级人民代表大会常务委员会备案。非物质文化遗产保护规划应当包括非物质文化遗产的基本现状、保护原则、保护范围和目标、规划期限、保护措施、经费保障等内容。保护规划应当通过报刊、网络、电视等媒体予以公示，征求公众意见，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_f014826b5d4c_9 := floorMet 30
theorem rule_f014826b5d4c_9 (actual : Nat) : check_f014826b5d4c_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f014826b5d4c_9 29, check_f014826b5d4c_9 30, check_f014826b5d4c_9 31) = (false, true, true) := by decide

end LocalLaw.Supplement
