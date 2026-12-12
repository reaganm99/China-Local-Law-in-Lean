import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十二条　业主委员会应当及时向业主公示下列信息：
（一）业主委员会成员姓名、职责分工和联系方式；
（二）业主大会议事规则、管理规约和物业服务合同；
（三）业主大会和业主委员会决定；
（四）经业主大会决定占用业主共有的道路或者其他场地设置的机动车停车位及其处分情况；
（五）建筑物及其附属设施的维修资金的筹集、使用情况；
（六）物业共用部位、共用设施设备的经营收益及其分配与使用详细情况；
（七）业主大会、业主委员会的工作经费和业主委员会成员工作补贴详细情况；
（八）其他应当向业主公开的情况和资料。
前款第一项至第四项规定的事项应当持续公示；第五项至第七项规定的事项，业主委员会应当于每年三月底前公布上一年度的信息，公示期限不少于十五日。
业主、物业使用人有权查询、复制本条第一款规定的信息及相关原始资料，有权就涉及自身利益的事项向业主委员会提出询问，业主委员会、物业服务企业等应当配合，并予以解释、答复。
业主委员会未按照本条规定进行公示的，街道办事处、乡镇人民政府应当责令业主委员会限期公示，并通告全体业主。
数量下限 · 「不少于十五日」
-/
def check_a557d4ea7abe_22 := floorMet 15
theorem rule_a557d4ea7abe_22 (actual : Nat) : check_a557d4ea7abe_22 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a557d4ea7abe_22 14, check_a557d4ea7abe_22 15, check_a557d4ea7abe_22 16) = (false, true, true) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十八条　在业主、业主大会选聘物业服务企业之前，建设单位应当依照法律、法规规定的方式选聘前期物业服务企业，签订书面前期物业服务合同，实施前期物业管理服务。前期物业服务合同期限由建设单位和物业服务企业约定，一般不超过三年。
前期物业服务合同中应当载明下列内容：
（一）物业服务事项、标准、收费价格和委托代收费事项；
（二）各分项服务的标准（含人员配置）和费用分项测算；
（三）调整物业服务收费的约定；
（四）物业服务质量的评估方式；
（五）物业服务用房的面积和位置；
（六）共用设施设备清册；
（七）利用共用部位、共用设施设备开展经营活动的主体、所得收益的核算及分配办法；
（八）违约责任及合同解除的条件；
（九）合同期限；
（十）与前期物业服务有关的其他事项。
前期物业服务合同期限届满后，建设单位未续聘或者另聘物业服务企业，物业服务企业按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知另一方当事人和物业所在地县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府，并在物业服务区域内显著位置公告。
数量上限 · 「不超过三年」
-/
def check_a557d4ea7abe_28 := ceilingMet 3
theorem rule_a557d4ea7abe_28 (actual : Nat) : check_a557d4ea7abe_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a557d4ea7abe_28 2, check_a557d4ea7abe_28 3, check_a557d4ea7abe_28 4) = (true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第三十三条　在办理物业承接查验手续时，建设单位应当在物业所在地县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府的监督下，向物业服务企业移交下列资料，并将复印件或者电子文档交物业所在地县（市、区）人民政府物业管理主管部门存档：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、综合管网工程竣工图等竣工验收资料；
（二）共用设施设备清单和买卖合同复印件以及安装、使用和维护保养等技术资料、出厂资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）房屋测绘报告；
（六）园林绿化施工图纸及树种清单；
（七）物业管理所需要的其他资料。
未能移交前款所列资料的，建设单位应当列出未移交资料的详细清单，书面承诺补交的具体时限，最长不超过十日。
数量上限 · 「不超过十日」
-/
def check_a557d4ea7abe_33 := ceilingMet 10
theorem rule_a557d4ea7abe_33 (actual : Nat) : check_a557d4ea7abe_33 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_a557d4ea7abe_33 9, check_a557d4ea7abe_33 10, check_a557d4ea7abe_33 11) = (true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第四十六条　物业服务企业应当将下列信息予以公示，并及时更新：
（一）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（二）物业服务企业项目负责人基本情况、联系方式、物业服务投诉电话等；
（三）电梯、消防、监控等专项设施设备的日常维修保养单位的名称、资质、联系方式和应急处置方案等；
（四）业主支付物业服务费用和公共水电费用每月分摊情况以及物业共用部位和共用设施设备经营收益和使用情况；
（五）房屋修缮、装饰装修及使用过程中的结构变动等安全事项；
（六）其他应当公示的信息。
前款第一项至第三项规定的事项应当持续公示；第四项、第五项规定的事项，物业服务企业每半年公示一次，公示期限不少于十五日。
业主、物业使用人对公示内容有异议的，物业服务企业应当予以答复，并根据业主、物业使用人要求提供合同、账务、票据等资料查询。
数量下限 · 「不少于十五日」
-/
def check_a557d4ea7abe_46 := floorMet 15
theorem rule_a557d4ea7abe_46 (actual : Nat) : check_a557d4ea7abe_46 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a557d4ea7abe_46 14, check_a557d4ea7abe_46 15, check_a557d4ea7abe_46 16) = (false, true, true) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第五十三条　出租规划用于停放机动车的车位、车库的，应当首先出租给本物业服务区域业主、物业使用人。业主、物业使用人需要承租尚未处置且空置的规划用于停放机动车的车位、车库的，建设单位不得以只售不租为由拒绝出租。
在满足本物业服务区域内业主的购买和承租需要后还有多余规划车位、车库出租给其他人的，其租赁合同期限不得超过六个月。
物业服务区域内，在符合法律、法规的情况下，可以利用共用部位或者场地划定共有车位、停放车辆并收取合理费用。自然资源、消防救援、公安机关交通管理等部门应当对消防通道划定、警示标志设置等予以指导。
物业服务区域内行驶、停放车辆等行为，应当遵守管理规约或者相关管理规定，不得占用、堵塞、封闭消防通道、公共出入口等，不得影响其他车辆和行人的正常通行。物业服务企业应当加强巡查，及时督促违反规定停放的车辆驶离；督促无效的，应当及时报告有关部门；属于公安机关交通管理部门执法范围的，公安机关交通管理部门应当依法及时处理。
数量上限 · 「不得超过六个月」
-/
def check_a557d4ea7abe_53 := ceilingMet 6
theorem rule_a557d4ea7abe_53 (actual : Nat) : check_a557d4ea7abe_53 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a557d4ea7abe_53 5, check_a557d4ea7abe_53 6, check_a557d4ea7abe_53 7) = (true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第五十五条　物业服务区域内依法配建的人民防空工程，平时用作停车位的，应当向本物业服务区域内的业主、物业使用人开放，不得将停车位出售、附赠，每次出租的租赁期限不得超过五年。
人民防空工程平时用作停车位收取的停车费、租金，应当按照有关规定，保障人民防空工程的日常维护管理和停车管理的必要支出。
物业服务区域内人民防空工程平时可以委托物业服务企业维护管理，受委托单位应当按照相关维护管理规定，确保人民防空工程处于良好状态。
人民防空主管部门应当加强日常监督管理，依法监督检查人民防空工程的平时使用和维护管理情况。
数量上限 · 「不得超过五年」
-/
def check_a557d4ea7abe_55 := ceilingMet 5
theorem rule_a557d4ea7abe_55 (actual : Nat) : check_a557d4ea7abe_55 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_a557d4ea7abe_55 4, check_a557d4ea7abe_55 5, check_a557d4ea7abe_55 6) = (true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第五十八条　利用物业服务区域内的公共道路、公共场地等共用部位和共用设施设备收取的停车费、租赁费、广告费等经营所得收益扣除成本和约定的报酬后属于公共收益，归全体业主共有。公共收益应当专户存储，单独列账，不得擅自挪用。
前期物业服务期间，利用物业共用部位、共用设施设备进行经营的，公共收益的使用管理由建设单位和物业服务企业按照规定在前期物业服务合同或者临时管理规约中约定。业主大会成立后，利用物业共用部位、共用设施设备进行经营的，业主委员会应当制定本物业服务区域公共收益具体使用管理办法并经业主大会表决通过。
经业主大会决定，公共收益可以由物业服务企业代管或者业主委员会自行管理。业主委员会委托物业服务企业代为管理经营的，应当签订委托合同，支付管理报酬。
在前期物业服务期间，物业服务企业应当每半年公示物业共用部位、共用设施设备使用、收益情况。前期物业结束时，物业服务企业应当对公共收益收支情况进行审计，并将审计结果予以公示，公示期限不少于十五天。
数量下限 · 「不少于十五天」
-/
def check_a557d4ea7abe_58 := floorMet 15
theorem rule_a557d4ea7abe_58 (actual : Nat) : check_a557d4ea7abe_58 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a557d4ea7abe_58 14, check_a557d4ea7abe_58 15, check_a557d4ea7abe_58 16) = (false, true, true) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第十七条　产生工业固体废物的单位应当按照国家有关规定建设工业固体废物贮存设施、场所，安全分类存放，或者采取无害化处置措施。
从事收集、贮存、利用、处置工业危险废物经营活动的单位，贮存工业危险废物不得超过一年；确需延长期限的，应当报经颁发许可证的生态环境主管部门批准；法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_eae65785ef36_17 := ceilingMet 1
theorem rule_eae65785ef36_17 (actual : Nat) : check_eae65785ef36_17 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_eae65785ef36_17 0, check_eae65785ef36_17 1, check_eae65785ef36_17 2) = (true, true, false) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第二十一条　纳入危险废物环境重点监管的单位，涉及工业危险废物贮存的，应当采用电子地磅、电子标签、电子管理台账等技术手段对贮存过程进行信息化管理，确保数据完整、真实、准确。
采用视频监控的，应当确保监控画面清晰，视频记录保存时间不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_eae65785ef36_21 := floorMet 3
theorem rule_eae65785ef36_21 (actual : Nat) : check_eae65785ef36_21 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_eae65785ef36_21 2, check_eae65785ef36_21 3, check_eae65785ef36_21 4) = (false, true, true) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第三十条　违反本条例规定，工业危险废物产生者未按照规定处置其产生的工业危险废物被责令改正而拒不改正的，由生态环境主管部门组织代为处置，处置费用由工业危险废物产生者承担；拒不承担代为处置费用的，处代为处置费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_eae65785ef36_30 := scaledBand 1 3
theorem rule_eae65785ef36_30 (base paid : Nat) :
    check_eae65785ef36_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_eae65785ef36_30 101 100, check_eae65785ef36_30 101 101, check_eae65785ef36_30 101 303, check_eae65785ef36_30 101 304, check_eae65785ef36_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第三十一条　市、县（市、区）、乡镇人民政府和街道办事处应当采取有效措施推动丧葬习俗改革，持续推进殡葬移风易俗。
村（居）民委员会应当把改革丧葬习俗纳入村民自治章程、村规民约或者居民公约；建立红白理事会等群众性的丧事活动管理组织，为村（居）民提供殡葬服务。
红白理事会等群众性的丧事活动管理组织应当引导丧事承办人简化办丧流程，压缩办丧时间，推行文明节俭办丧。
提倡治丧时间不超过三日。
数量上限 · 「不超过三日」
-/
def check_2015f1aeed8e_31 := ceilingMet 3
theorem rule_2015f1aeed8e_31 (actual : Nat) : check_2015f1aeed8e_31 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2015f1aeed8e_31 2, check_2015f1aeed8e_31 3, check_2015f1aeed8e_31 4) = (true, true, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第三十四条　违反本条例第十三条第二款规定，公墓墓位占地面积和骨灰堂格位建筑面积超过规定标准的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2015f1aeed8e_34 := scaledBand 1 3
theorem rule_2015f1aeed8e_34 (base paid : Nat) :
    check_2015f1aeed8e_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2015f1aeed8e_34 101 100, check_2015f1aeed8e_34 101 101, check_2015f1aeed8e_34 101 303, check_2015f1aeed8e_34 101 304, check_2015f1aeed8e_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第三十五条　违反本条例第十六条第一项规定，未经批准兴建殡葬设施的，由民政部门会同自然资源等部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2015f1aeed8e_35 := scaledBand 1 3
theorem rule_2015f1aeed8e_35 (base paid : Nat) :
    check_2015f1aeed8e_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2015f1aeed8e_35 101 100, check_2015f1aeed8e_35 101 101, check_2015f1aeed8e_35 101 303, check_2015f1aeed8e_35 101 304, check_2015f1aeed8e_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第三十六条　违反本条例第十六条第二项、第三项规定，倒买倒卖墓位、骨灰安放格位或者未经批准将公益性公墓、骨灰堂变更为经营性公墓、骨灰堂的，由民政部门会同市场监督管理部门予以制止，没收违法所得，并处销售金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2015f1aeed8e_36 := scaledBand 1 3
theorem rule_2015f1aeed8e_36 (base paid : Nat) :
    check_2015f1aeed8e_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2015f1aeed8e_36 101 100, check_2015f1aeed8e_36 101 101, check_2015f1aeed8e_36 101 303, check_2015f1aeed8e_36 101 304, check_2015f1aeed8e_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第三十八条　违反本条例规定，殡葬服务机构提供商品或者服务有欺诈行为的，应当按照丧事承办人的要求增加赔偿其受到的损失，增加赔偿的金额为购买商品的价款或者接受服务的费用的三倍；增加赔偿的金额不足五百元的，为五百元。
殡葬服务机构对商品或者服务作虚假或者引人误解的宣传的，由市场监督管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上十倍以下的罚款，没有违法所得的，处以五十万元以下的罚款；情节严重的，责令停业整顿、吊销营业执照。
殡葬服务从业人员利用工作之便索取、收受财物的，由民政部门责令退赔；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_2015f1aeed8e_38 := scaledBand 1 10
theorem rule_2015f1aeed8e_38 (base paid : Nat) :
    check_2015f1aeed8e_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_2015f1aeed8e_38 101 100, check_2015f1aeed8e_38 101 101, check_2015f1aeed8e_38 101 1010, check_2015f1aeed8e_38 101 1011, check_2015f1aeed8e_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第四十条　违反本条例第三十三条第一款规定，制造、销售封建迷信丧葬用品，出售为土葬服务的丧葬用品的，由民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2015f1aeed8e_40 := scaledBand 1 3
theorem rule_2015f1aeed8e_40 (base paid : Nat) :
    check_2015f1aeed8e_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2015f1aeed8e_40 101 100, check_2015f1aeed8e_40 101 101, check_2015f1aeed8e_40 101 303, check_2015f1aeed8e_40 101 304, check_2015f1aeed8e_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文
第十九条　未满十四周岁的人，违反本条例规定燃放烟花爆竹的，由公安机关责令监护人加以管教。
已满十四周岁不满十八周岁的人，违反本条例规定燃放烟花爆竹的，由公安机关对其进行批评教育；情节严重的，处二百元罚款。
未满周岁 · 「未满十四周岁」
-/
def check_537b6d6201a3_19 := younger 14
theorem rule_537b6d6201a3_19 (actual : Nat) : check_537b6d6201a3_19 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_537b6d6201a3_19 13, check_537b6d6201a3_19 14, check_537b6d6201a3_19 15) = (true, false, false) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_66c67b599b06_46 := moreThanHalf
theorem rule_66c67b599b06_46 (total yes : Nat) :
    check_66c67b599b06_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_66c67b599b06_46 6 3, check_66c67b599b06_46 6 4, check_66c67b599b06_46 5 3, check_66c67b599b06_46 5 6, check_66c67b599b06_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文
第五十七条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_66c67b599b06_57 := moreThanHalf
theorem rule_66c67b599b06_57 (total yes : Nat) :
    check_66c67b599b06_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_66c67b599b06_57 6 3, check_66c67b599b06_57 6 4, check_66c67b599b06_57 5 3, check_66c67b599b06_57 5 6, check_66c67b599b06_57 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
