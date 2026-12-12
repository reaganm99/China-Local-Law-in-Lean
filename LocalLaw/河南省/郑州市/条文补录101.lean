import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文
第十一条　基本养老保险费不得减免。
用人单位有下列情形之一的，可以向当地社会保险行政部门申请办理基本养老保险费缓缴手续，核定缓缴期限：
（一）人民法院已受理破产申请，进入法定重整期间的；
（二）严重亏损、资不抵债，经县级以上人民政府批准实行关停整顿的；
（三）生产经营连续三年发生严重亏损，连续六个月以上无力支付职工最低生活费的；
（四）全面停工、停业十二个月以上，且无其他经营性收入，或者虽有其他经营性收入但连续六个月以上无力支付职工最低生活费的；
（五）因不可抗力造成严重损失，无法正常生产经营的；
（六）法律、法规规定的其他情形。
基本养老保险费缓缴期限最长不超过六个月。缓缴期内免收滞纳金。法律、法规另有规定的，从其规定。
用人单位经批准缓缴基本养老保险费的，应当与社会保险经办机构签订缓缴协议，并提供担保。
数量上限 · 「不超过六个月」
-/
def check_4f0a86bc985c_11 := ceilingMet 6
theorem rule_4f0a86bc985c_11 (actual : Nat) : check_4f0a86bc985c_11 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_4f0a86bc985c_11 5, check_4f0a86bc985c_11 6, check_4f0a86bc985c_11 7) = (true, true, false) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第二十二条　通过互联网信息平台发布房源信息的，互联网信息平台经营者应当要求信息发布者提交身份、地址、联系方式以及房源核验情况等信息；信息发布者为住房租赁企业、房地产经纪机构的，还应当要求其提交企业开业信息及从业人员信息。
互联网信息平台不得为未报送开业信息、开业信息异常或者被依法列入严重失信名单的住房租赁企业、房地产经纪机构及其从业人员提供服务。
互联网信息平台经营者应当对信息发布者提交的材料进行核实，并建立档案，留存不少于三年。
数量下限 · 「不少于三年」
-/
def check_607d4feb01b4_22 := floorMet 3
theorem rule_607d4feb01b4_22 (actual : Nat) : check_607d4feb01b4_22 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_607d4feb01b4_22 2, check_607d4feb01b4_22 3, check_607d4feb01b4_22 4) = (false, true, true) := by decide

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文
第二十二条　在公路两侧修建永久性工程设施，其靠公路一侧的边缘与公路边沟（坡脚护坡道、坡顶截水沟，下同）外缘的控制间距为公路两侧建筑红线，其间距：国道不少于二十米，省道不少于十五米，县道不少于十米，乡道不少于五米。公路弯道内侧及平交道口附近还须满足公路长远发展规划标准的行车视距或改作立体交叉的要求。
数量下限 · 「不少于二十米」
-/
def check_af0f8ff53a8a_22 := floorMet 20
theorem rule_af0f8ff53a8a_22 (actual : Nat) : check_af0f8ff53a8a_22 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_af0f8ff53a8a_22 19, check_af0f8ff53a8a_22 20, check_af0f8ff53a8a_22 21) = (false, true, true) := by decide

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文
第十条　市、县（市、区）财政每年对农业投资的增长幅度应当高于同级财政经常性收入的增长幅度。
市本级和各区技术研究与开发费用用于农业的部分，应当不低于百分之二十；县（市）技术研究与开发费用用于农业的部分，应当不低于百分之三十。
应对特大自然灾害所需资金，由财政根据实际需要另行安排。
比例下限 · 「不低于百分之二十」
-/
def check_d4abce5eb44e_10 := fractionMin 20 100
theorem rule_d4abce5eb44e_10 (total part : Nat) :
    check_d4abce5eb44e_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_d4abce5eb44e_10 100 19, check_d4abce5eb44e_10 100 20, check_d4abce5eb44e_10 100 21, check_d4abce5eb44e_10 0 0, check_d4abce5eb44e_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第九条　人力资源中介服务组织不得有下列行为：
（一）超出许可的业务范围经营；
（二）提供虚假就业信息；
（三）为无合法证照的用人单位提供人力资源中介服务；
（四）为无合法身份证件的劳动者提供人力资源中介服务；
（五）违反规定为未满十六周岁的未成年人介绍就业；
（六）介绍劳动者从事法律、法规禁止的职业；
（七）扣押劳动者的居民身份证或者其他证件；
（八）向劳动者收取押金、保证金等担保性质的费用；
（九）以暴力、胁迫、欺诈等方式进行人力资源中介服务活动;
（十）其他违反法律、法规规定的行为。
未满周岁 · 「未满十六周岁」
-/
def check_2dff372d98cb_9 := younger 16
theorem rule_2dff372d98cb_9 (actual : Nat) : check_2dff372d98cb_9 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_2dff372d98cb_9 15, check_2dff372d98cb_9 16, check_2dff372d98cb_9 17) = (true, false, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第十条　用人单位不得有下列行为：
（一）发布含有虚假或者歧视性内容的招聘信息；
（二）扣押劳动者的居民身份证或者其他证件；
（三）在国家规定应持证上岗的工种岗位使用未取得相应职业资格证书人员；
（四）违反规定使用年满十六周岁未满十八周岁的未成年工；
（五）以暴力、威胁或者非法限制人身自由的手段强迫劳动者劳动；
（六）违章指挥或者强令冒险作业危及劳动者人身安全；
（七）侮辱、体罚、殴打、非法搜查或者拘禁劳动者；
（八）劳动条件恶劣、环境污染严重，给劳动者身心健康造成损害；
（九）其他违反法律、法规规定的行为。
禁止用人单位招用未满十六周岁的未成年人。法律、法规另有规定的，从其规定。
年满周岁 · 「年满十六周岁」
-/
def check_2dff372d98cb_10 := floorMet 16
theorem rule_2dff372d98cb_10 (actual : Nat) : check_2dff372d98cb_10 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_2dff372d98cb_10 15, check_2dff372d98cb_10 16, check_2dff372d98cb_10 17) = (false, true, true) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第二十二条　用人单位实行劳动者每日工作时间不超过八小时、每周工作时间不超过四十小时的工时制度。
用人单位根据本单位生产经营特点，实行不定时工作制或综合计算工时工作制的，应当报经市、县（市）、区人力资源社会保障行政部门批准。
数量上限 · 「不超过八小时」
-/
def check_2dff372d98cb_22 := ceilingMet 8
theorem rule_2dff372d98cb_22 (actual : Nat) : check_2dff372d98cb_22 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_2dff372d98cb_22 7, check_2dff372d98cb_22 8, check_2dff372d98cb_22 9) = (true, true, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第二十三条　对于实行不定时工作制和综合计算工时工作制的劳动者，用人单位应当采用集中工作、集中休息、轮休调休、弹性工作时间等适当方式，确保劳动者休息休假的权利和生产、工作任务的完成。
实行综合计算工时工作制的，综合计算周期内的正常工作时间应当与法定标准工作时间相同，超出部分视为延长工作时间。每月延长工作时间不得超过三十六小时。
数量上限 · 「不得超过三十六小时」
-/
def check_2dff372d98cb_23 := ceilingMet 36
theorem rule_2dff372d98cb_23 (actual : Nat) : check_2dff372d98cb_23 actual = true ↔ actual - 36 = 0 :=
  ceiling_excess 36 actual
example : (check_2dff372d98cb_23 35, check_2dff372d98cb_23 36, check_2dff372d98cb_23 37) = (true, true, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第四十四条　违反本条例规定，有下列行为之一的，按照下列规定处罚：
（一）违反第七条第二款规定，未取得人力资源中介服务许可证从事人力资源中介服务活动的，由人力资源社会保障行政部门依法予以取缔；有违法所得的，没收违法所得，并处以一万元以上五万元以下罚款；
（二）违反第七条第三款、第九条第（二）项、第九条第（三）项规定的，由人力资源社会保障行政部门或者其他主管部门责令改正；有违法所得的，没收违法所得，并处以一万元以上五万元以下罚款；情节严重的，吊销人力资源中介服务许可证；
（三）违反第九条第（一）项、第（四）项、第（六）项、第（九）项规定的，由人力资源社会保障行政部门责令改正；没有违法所得的，可处以一万元以下罚款；有违法所得的，可处以不超过违法所得三倍的罚款，但最高不得超过三万元；情节严重的，提请工商行政管理部门依法吊销营业执照；对当事人造成损害的，依法承担赔偿责任；
（四）违反第九条第（五）项规定，介绍未满十六周岁的未成年人就业的，由人力资源社会保障行政部门按照每介绍一人处五千元罚款的标准给予处罚，并吊销其人力资源中介服务许可证；
（五）违反第九条第（七）项、第十条第一款第（二）项规定，扣押劳动者身份证或者其他证件的，由人力资源社会保障行政部门责令限期退还劳动者，并由相关部门依法予以处罚；
（六）违反第九条第（八）项规定，向劳动者收取押金、保证金等担保性质费用的，由人力资源社会保障行政部门责令限期退还劳动者，并按照每人五百元以上二千元以下的标准予以处罚；
（七）违反第十条第一款第（一）项、第十四条第一款、第十六条第二款规定的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，可处以一千元以下罚款；
（八）违反第十条第一款第（三）项规定，在国家规定应持证上岗的工种岗位使用未取得相应职业资格证书人员的，由人力资源社会保障行政部门给予警告，责令用人单位限期对有关人员进行相关培训，取得职业资格证书后再上岗，并可处以一千元以下罚款；
（九）违反第十条第一款第（五）项、第（六）项、第（七）项、第（八）项规定的，依法给予行政处罚；构成犯罪的，依法追究刑事责任；给劳动者造成损害的，应当承担赔偿责任；
（十）违反第十条第二款规定，非法招用未满十六周岁的未成年人的，由人力资源社会保障行政部门按照每使用一人每月处五千元罚款的标准予以处罚。
罚款上限 · 「一万元以下罚款」
-/
def check_2dff372d98cb_44 := ceilingMet 1000000
theorem rule_2dff372d98cb_44 (actual : Nat) : check_2dff372d98cb_44 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2dff372d98cb_44 999999, check_2dff372d98cb_44 1000000, check_2dff372d98cb_44 1000001) = (true, true, false) := by decide

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文
第八条　医疗卫生设施布局专项规划报送审批前，组织编制部门应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
组织编制部门应当充分考虑专家和公众的意见，报送审批时应当附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_2313719bf8cc_8 := floorMet 30
theorem rule_2313719bf8cc_8 (actual : Nat) : check_2313719bf8cc_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2313719bf8cc_8 29, check_2313719bf8cc_8 30, check_2313719bf8cc_8 31) = (false, true, true) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第三十条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c00845561029_30 := moreThanHalf
theorem rule_c00845561029_30 (total yes : Nat) :
    check_c00845561029_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00845561029_30 6 3, check_c00845561029_30 6 4, check_c00845561029_30 5 3, check_c00845561029_30 5 6, check_c00845561029_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_c00845561029_41 := floorMet 30
theorem rule_c00845561029_41 (actual : Nat) : check_c00845561029_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c00845561029_41 29, check_c00845561029_41 30, check_c00845561029_41 31) = (false, true, true) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_c00845561029_46 := moreThanHalf
theorem rule_c00845561029_46 (total yes : Nat) :
    check_c00845561029_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00845561029_46 6 3, check_c00845561029_46 6 4, check_c00845561029_46 5 3, check_c00845561029_46 5 6, check_c00845561029_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第四十七条　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者作部分修改，且各方面的意见比较一致的，以及废止法规的地方性法规案或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议后即交付表决。
经一次常务委员会会议审议即交付表决的地方性法规案，由提案人在常务委员会全体会议上作说明，有关专门委员会的审议意见印发常务委员会会议。经常务委员会分组会议审议后，法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c00845561029_47 := moreThanHalf
theorem rule_c00845561029_47 (total yes : Nat) :
    check_c00845561029_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00845561029_47 6 3, check_c00845561029_47 6 4, check_c00845561029_47 5 3, check_c00845561029_47 5 6, check_c00845561029_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第五十一条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c00845561029_51 := moreThanHalf
theorem rule_c00845561029_51 (total yes : Nat) :
    check_c00845561029_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00845561029_51 6 3, check_c00845561029_51 6 4, check_c00845561029_51 5 3, check_c00845561029_51 5 6, check_c00845561029_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第十九条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众意见。公示时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_61601bbe5521_19 := floorMet 30
theorem rule_61601bbe5521_19 (actual : Nat) : check_61601bbe5521_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_61601bbe5521_19 29, check_61601bbe5521_19 30, check_61601bbe5521_19 31) = (false, true, true) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第三十条　选址意见书自取得之日起满一年，经建设单位申请，建设工程未获得有关部门批准或者核准的，选址意见书自行失效。确需延期的，应当在期限届满三十日前向城乡规划主管部门提出申请，经批准可延期一次。延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_61601bbe5521_30 := ceilingMet 6
theorem rule_61601bbe5521_30 (actual : Nat) : check_61601bbe5521_30 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_61601bbe5521_30 5, check_61601bbe5521_30 6, check_61601bbe5521_30 7) = (true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第三十五条　建设用地规划许可证自核发之日起满一年，建设单位未申请办理建设用地使用手续的，建设用地规划许可证自行失效；确需延期的，应当在期限届满三十日前向城乡规划主管部门提出申请，经批准可延期一次。延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_61601bbe5521_35 := ceilingMet 6
theorem rule_61601bbe5521_35 (actual : Nat) : check_61601bbe5521_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_61601bbe5521_35 5, check_61601bbe5521_35 6, check_61601bbe5521_35 7) = (true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十六条　经批准的临时建设工程不得转让、抵押，不得改变使用性质，房管部门不得对其确权发证。
临时建设工程的使用期限不得超过二年。使用期满后确需延期使用的，应当在期限届满三十日前向城乡规划主管部门提出申请，经批准可延期一次。延期期限不得超过一年。使用期满，建设单位或者个人应当自行拆除，并清理场地。
在使用期内，因城乡规划建设需要拆除时，建设单位或者个人必须服从城乡规划，依法予以拆除。
数量上限 · 「不得超过二年」
-/
def check_61601bbe5521_46 := ceilingMet 2
theorem rule_61601bbe5521_46 (actual : Nat) : check_61601bbe5521_46 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_61601bbe5521_46 1, check_61601bbe5521_46 2, check_61601bbe5521_46 3) = (true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十八条　建设单位或者个人自取得建设工程规划许可证之日起满一年，建设工程未依法办理相关开工手续的，建设工程规划许可证自行失效。确需延期的，应当在期限届满三十日前向城乡规划主管部门提出申请，经批准可延期一次。延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_61601bbe5521_48 := ceilingMet 6
theorem rule_61601bbe5521_48 (actual : Nat) : check_61601bbe5521_48 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_61601bbe5521_48 5, check_61601bbe5521_48 6, check_61601bbe5521_48 7) = (true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第五十二条　依照国家、省有关规定应当公示的建设工程，城乡规划主管部门核发建设工程规划许可证前，应当将总平面图、主要立面图或者效果图、各项经济技术指标、建筑后退道路红线和用地地界以及与周边建筑的距离等内容向社会公示。其中，建筑类建设工程应当在建设现场醒目位置公示。公示期不少于十日。
数量下限 · 「不少于十日」
-/
def check_61601bbe5521_52 := floorMet 10
theorem rule_61601bbe5521_52 (actual : Nat) : check_61601bbe5521_52 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_61601bbe5521_52 9, check_61601bbe5521_52 10, check_61601bbe5521_52 11) = (false, true, true) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第六十条　建设单位或者个人自取得乡村建设规划许可证之日起满一年未申请办理用地审批手续的，乡村建设规划许可证自行失效。确需延期的，应当在期限届满三十日前向原发证机关提出申请，经批准可延期一次，延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_61601bbe5521_60 := ceilingMet 6
theorem rule_61601bbe5521_60 (actual : Nat) : check_61601bbe5521_60 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_61601bbe5521_60 5, check_61601bbe5521_60 6, check_61601bbe5521_60 7) = (true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第七十四条　未按照规划要求进行配套设施建设的，责令限期补建，在限定期限内仍未补建或者无法补建的，由城乡规划主管部门处以应建配套设施工程造价一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_61601bbe5521_74 := scaledBand 1 5
theorem rule_61601bbe5521_74 (base paid : Nat) :
    check_61601bbe5521_74 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_61601bbe5521_74 101 100, check_61601bbe5521_74 101 101, check_61601bbe5521_74 101 505, check_61601bbe5521_74 101 506, check_61601bbe5521_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第八十条　对于无法确定建设单位或者个人的违法建筑物、构筑物，城乡规划主管部门应当通过公共媒体或者在违法建筑物、构筑物所在地发布公告的形式，督促建设单位或者个人依法接受处理，公告期限不得少于三十日。公告期届满，仍无法确定建设单位或者个人的，报市、县（市）、上街区人民政府组织强制拆除或者没收。
对于没收的违法建筑物、构筑物交由财政部门登记处理。
数量下限 · 「不得少于三十日」
-/
def check_61601bbe5521_80 := floorMet 30
theorem rule_61601bbe5521_80 (actual : Nat) : check_61601bbe5521_80 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_61601bbe5521_80 29, check_61601bbe5521_80 30, check_61601bbe5521_80 31) = (false, true, true) := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文
第十条　中小学校、幼儿园规划用地，任何单位和个人不得侵占或擅自改作他用。
任何单位和个人不得在中小学校、幼儿园规划用地上建设与教育无关的永久性建筑物、构筑物和其他设施。确需临时使用中小学校、幼儿园规划用地的，应当征得教育行政主管部门的同意，并依法办理有关手续。中小学校、幼儿园建设需要用地时，临时建筑物、构筑物和其他设施必须限期拆除。
临时使用中小学校、幼儿园规划用地一般不得超过二年。
数量上限 · 「不得超过二年」
-/
def check_8967444abba4_10 := ceilingMet 2
theorem rule_8967444abba4_10 (actual : Nat) : check_8967444abba4_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8967444abba4_10 1, check_8967444abba4_10 2, check_8967444abba4_10 3) = (true, true, false) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第二十九条　因对城市公共供水设施进行计划性施工、维修、检查，需降压供水或暂停供水的，应当提前十二小时在受影响区域公告。
因紧急抢修故障需降压供水或暂停供水的，应当及时在受影响区域公告。
因紧急抢修故障，城市公共供水企业可以先抢修再补办有关手续。抢修时必须拆除相关妨碍物的，城市公共供水企业应当及时通知产权人，抢修后应当恢复原状或者依法给予相应补偿。
提前量 · 「提前十二小时」
-/
def check_9ce0e58db64b_29 := leadDifference 12
theorem rule_9ce0e58db64b_29 (actual : Nat) : check_9ce0e58db64b_29 actual = 0 ↔ actual = 12 :=
  lead_exact 12 actual
example : (check_9ce0e58db64b_29 11, check_9ce0e58db64b_29 12, check_9ce0e58db64b_29 13) = (-1, 0, 1) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第五十条　由于工程施工、设备维护检修等原因需要降压供水或暂停供水的，二次供水管理单位应当提前二十四小时通知用户；因设备故障或紧急抢修不能提前通知的，应当在抢修同时通知用户。
停水超过二十四小时的，二次供水管理单位应当采取应急供水措施，保证居民基本生活用水需求。
提前量 · 「提前二十四小时」
-/
def check_9ce0e58db64b_50 := leadDifference 24
theorem rule_9ce0e58db64b_50 (actual : Nat) : check_9ce0e58db64b_50 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_9ce0e58db64b_50 23, check_9ce0e58db64b_50 24, check_9ce0e58db64b_50 25) = (-1, 0, 1) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第二十六条　因城市基础设施施工或者其他原因影响城市公共汽车客运运营安全及畅通，确需临时变更线路的，施工单位应当提前十五日通知城市公共汽车客运经营者。城市公共汽车客运经营者应当及时报请城市公共交通主管部门，城市公共交通主管部门应当会同公安机关交通管理部门对线路进行变更。
城市公共汽车客运经营者应当于线路变更前五日向社会公告。公告期满后，城市公共汽车客运经营者应当按照变更后的线路运营，并及时更改原站牌。
提前量 · 「提前十五日」
-/
def check_30f08d120002_26 := leadDifference 15
theorem rule_30f08d120002_26 (actual : Nat) : check_30f08d120002_26 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_30f08d120002_26 14, check_30f08d120002_26 15, check_30f08d120002_26 16) = (-1, 0, 1) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第十一条　下列建设工程项目的绿地指标按照以下规定执行：
（一）居住区（含居住区、居住小区、居住组团）绿地率不低于百分之三十，其中集中绿地面积应当占总用地面积的百分之十以上；
（二）单位庭院绿地率不低于百分之三十，其中教育科研、医疗卫生、休（疗）养院（所）、机关团体、公共文化设施等单位不低于百分之三十五；交通枢纽、商业中心等不低于百分之二十五；
（三）快速路和红线宽度大于四十五米的道路，绿地率不低于百分之二十五；红线宽度在三十米以上四十五米以下的道路，绿地率不低于百分之二十；红线宽度在十五米以上三十米以下的道路，绿地率不低于百分之十五；
（四）铁路、河渠两侧和湖泊、水库沿岸的防护绿地宽度，不低于三十米。
前款第一项、第二项、第三项所列建设工程项目属于旧城区改造项目的，其绿地率指标可以降低，但不得超过五个百分点。
数量下限 · 「不低于三十米」
-/
def check_69f5f8104f3f_11 := floorMet 30
theorem rule_69f5f8104f3f_11 (actual : Nat) : check_69f5f8104f3f_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_69f5f8104f3f_11 29, check_69f5f8104f3f_11 30, check_69f5f8104f3f_11 31) = (false, true, true) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第二十八条　因施工等原因确需临时占用绿地的，应当经市、县（市）、上街区城市园林绿化行政主管部门批准。临时占用沿街花坛、绿篱、草坪的，应当缴纳绿地临时占用补偿费。
临时占用期限不得超过一年。占用期满，占用单位应当在规定期限内予以恢复；造成损失的，应当赔偿。
数量上限 · 「不得超过一年」
-/
def check_69f5f8104f3f_28 := ceilingMet 1
theorem rule_69f5f8104f3f_28 (actual : Nat) : check_69f5f8104f3f_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_69f5f8104f3f_28 0, check_69f5f8104f3f_28 1, check_69f5f8104f3f_28 2) = (true, true, false) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第十三条　转让共有房地产，须经全体共有人书面同意。在同等条件下，共有人享有优先受让权。
以买卖方式转让已出租的房地产，出租人应提前三个月通知承租人，在同等条件下，承租人享有优先受让权。
提前量 · 「提前三个月」
-/
def check_1f60d6f30c91_13 := leadDifference 3
theorem rule_1f60d6f30c91_13 (actual : Nat) : check_1f60d6f30c91_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_1f60d6f30c91_13 2, check_1f60d6f30c91_13 3, check_1f60d6f30c91_13 4) = (-1, 0, 1) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文
第十六条　经批准占用城市道路施工作业的，施工单位应当提前向社会公示，并遵守下列规定：
（一）在批准的路段和限定的时间内施工、完工；
（二）在距来车方向不少于五十米的地点设置反光的施工或注意危险警告标志，并在作业区周围按规定设置围挡；
（三）夜间应当在围挡设施上设置并开启照明设备，在距来车方向不少于八十米的地点设置施工或者注意危险警告标志；
（四）作业人员按照规定穿戴反光服饰；
（五）施工车辆开启黄色标志灯和危险报警闪光灯；
（六）作业完毕，及时修复损毁路面，并清除现场遗留物。
数量下限 · 「不少于五十米」
-/
def check_aa2dbb1b1725_16 := floorMet 50
theorem rule_aa2dbb1b1725_16 (actual : Nat) : check_aa2dbb1b1725_16 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_aa2dbb1b1725_16 49, check_aa2dbb1b1725_16 50, check_aa2dbb1b1725_16 51) = (false, true, true) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文
第二十二条　驾驶自行车、人力三轮车必须年满十二周岁；驾驶电动自行车和残疾人机动轮椅车必须年满十六周岁。
残疾人机动轮椅车只供残疾人单人代步使用，不得用于营运。驾驶残疾人机动轮椅车的人员，应当是下肢残疾、身体其他部位正常，并持有残疾证。
成年人驾驶自行车、电动自行车，在确保安全的前提下，在城市道路上可以载一名十二周岁以下的未成年人。电动自行车驾驶人和乘坐人员应当佩戴安全头盔。
年满周岁 · 「年满十二周岁」
-/
def check_aa2dbb1b1725_22 := floorMet 12
theorem rule_aa2dbb1b1725_22 (actual : Nat) : check_aa2dbb1b1725_22 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_aa2dbb1b1725_22 11, check_aa2dbb1b1725_22 12, check_aa2dbb1b1725_22 13) = (false, true, true) := by decide

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文
第十四条　运至殡仪馆的遗体应当在七日内火化。丧事承办人在七日内未办理火化手续的，殡仪馆应当书面通知其限期办理。因特殊情况需延期火化的，丧事承办人应当报经市、县（市）殡葬管理机构批准；延期时间不得超过三个月。
丧事承办人逾期未办理或者延期期满后未办理火化手续的，殡仪馆报经市、县（市）殡葬管理机构批准，可以火化遗体。
遗体存放费、火化费由丧事承办人承担。
数量上限 · 「不得超过三个月」
-/
def check_4793a41b5594_14 := ceilingMet 3
theorem rule_4793a41b5594_14 (actual : Nat) : check_4793a41b5594_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4793a41b5594_14 2, check_4793a41b5594_14 3, check_4793a41b5594_14 4) = (true, true, false) := by decide

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文
第三十一条　生产、经营冥币、纸扎实物等丧葬迷信用品或者棺材等土葬用品的，由民政部门会同市场监督管理部门予以没收，可以并处生产、经营金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_4793a41b5594_31 := scaledBand 1 3
theorem rule_4793a41b5594_31 (base paid : Nat) :
    check_4793a41b5594_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4793a41b5594_31 101 100, check_4793a41b5594_31 101 101, check_4793a41b5594_31 101 303, check_4793a41b5594_31 101 304, check_4793a41b5594_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第十五条　具备下列条件的湿地，可以建立市级湿地公园：
（一）公园规模在六公顷以上，湿地面积所占比例不低于百分之五十，湿地生态系统完整，周围风貌完好；
（二）湿地生态系统具有典型性或者湿地主体功能具有示范性；
（三）湿地生物多样性丰富或者生物物种独特，具有重要或者特殊科学研究、宣传教育价值。
比例下限 · 「不低于百分之五十」
-/
def check_2f7b9219ebfa_15 := fractionMin 50 100
theorem rule_2f7b9219ebfa_15 (total part : Nat) :
    check_2f7b9219ebfa_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_2f7b9219ebfa_15 100 49, check_2f7b9219ebfa_15 100 50, check_2f7b9219ebfa_15 100 51, check_2f7b9219ebfa_15 0 0, check_2f7b9219ebfa_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第三十八条　因建设工程施工需要临时占用湿地的，建设单位应当制定湿地保护和恢复方案，向县（市、区）湿地保护管理部门提出申请，由县（市、区）湿地保护管理部门提出审查意见，经自然资源和规划、林业等有关部门依法批准后方可临时占用。
临时占用湿地不得超过二年。临时占用期限届满后，建设单位应当按照湿地保护和恢复方案及时恢复湿地。
数量上限 · 「不得超过二年」
-/
def check_2f7b9219ebfa_38 := ceilingMet 2
theorem rule_2f7b9219ebfa_38 (actual : Nat) : check_2f7b9219ebfa_38 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2f7b9219ebfa_38 1, check_2f7b9219ebfa_38 2, check_2f7b9219ebfa_38 3) = (true, true, false) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第十七条　燃气企业供应的燃气气质和压力应当符合国家规定标准，保证正常安全供气。
燃气企业中止经营活动的，应当提前九十个工作日向市或者县（市、区）燃气行政主管部门报告，经批准方可停业、歇业。
提前量 · 「提前九十个工作日」
-/
def check_c436ee3d9097_17 := leadDifference 90
theorem rule_c436ee3d9097_17 (actual : Nat) : check_c436ee3d9097_17 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_c436ee3d9097_17 89, check_c436ee3d9097_17 90, check_c436ee3d9097_17 91) = (-1, 0, 1) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第二十条　管道燃气企业因施工、检修等原因降压供气或者停止供气，应当提前四十八小时通知用户；施工、检修应在二十时至次日七时之间进行；停止供气二十四小时以上的，应当向市、县（市、区）人民政府报告。
对居民恢复供气时，管道燃气企业应当在恢复供气之日六时至二十时之间择定恢复供气时间。
提前量 · 「提前四十八小时」
-/
def check_c436ee3d9097_20 := leadDifference 48
theorem rule_c436ee3d9097_20 (actual : Nat) : check_c436ee3d9097_20 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_c436ee3d9097_20 47, check_c436ee3d9097_20 48, check_c436ee3d9097_20 49) = (-1, 0, 1) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第十九条　业主委员会是业主大会的执行机构，执行业主大会的决定事项，履行法律、法规规定和业主大会赋予的职责，向业主大会报告工作，接受业主大会和业主的监督。
业主委员会成员候选人可以通过社区党组织推荐、居（村）民委员会推荐、业主联名推荐或者自荐产生，由街道办事处、乡镇人民政府予以公示，公示期不少于七日。
业主委员会经业主大会会议依法选举产生，由主任、副主任及委员组成，每届任期不超过五年，可以连选连任。具体人数、任期由业主大会议事规则确定。
业主大会或者业主委员会的决定，对全体业主具有法律约束力。
数量下限 · 「不少于七日」
-/
def check_b41c2e8766ba_19 := floorMet 7
theorem rule_b41c2e8766ba_19 (actual : Nat) : check_b41c2e8766ba_19 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_b41c2e8766ba_19 6, check_b41c2e8766ba_19 7, check_b41c2e8766ba_19 8) = (false, true, true) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第四十二条　业主应当按照合同约定支付物业费。物业费可以按月、季度预收，但是预收期限最长不得超过一年。
业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务人可以提起诉讼或者申请仲裁。
物业服务人不得采取停止或者限制供电、供水、供热、供气等方式催交物业费，也不得采取限制或者变相限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费。
数量上限 · 「最长不得超过一年」
-/
def check_b41c2e8766ba_42 := ceilingMet 1
theorem rule_b41c2e8766ba_42 (actual : Nat) : check_b41c2e8766ba_42 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b41c2e8766ba_42 0, check_b41c2e8766ba_42 1, check_b41c2e8766ba_42 2) = (true, true, false) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第六十二条　物业服务区域出现失管弃管状态时，街道办事处、乡镇人民政府应当确定应急物业服务人，提供垃圾清运、电梯运行等应急服务，维持业主基本生活需求。
提供应急物业服务的，街道办事处、乡镇人民政府应当将服务事项、服务期限、服务费用等相关内容在物业服务区域内显著位置公示。应急物业服务期限不超过一年，服务费用由全体业主共同承担。
应急物业服务期间，街道办事处、乡镇人民政府应当指导业主共同决定物业管理方式；选聘新物业服务人的，应当协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过一年」
-/
def check_b41c2e8766ba_62 := ceilingMet 1
theorem rule_b41c2e8766ba_62 (actual : Nat) : check_b41c2e8766ba_62 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b41c2e8766ba_62 0, check_b41c2e8766ba_62 1, check_b41c2e8766ba_62 2) = (true, true, false) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第十九条　紧急医疗救援机构受理呼救信息后，应当在一分钟内发出调度指令；急救医疗中心（站）应当在接到紧急医疗救援机构调度指令后四分钟内派出急救医疗车辆和急救人员。
紧急医疗救援机构应当保存受理的急救信息资料，保存时间不少于两年。有关单位和个人有权依法查询、复制。
数量下限 · 「不少于两年」
-/
def check_1fed1a9eb02e_19 := floorMet 2
theorem rule_1fed1a9eb02e_19 (actual : Nat) : check_1fed1a9eb02e_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1fed1a9eb02e_19 1, check_1fed1a9eb02e_19 2, check_1fed1a9eb02e_19 3) = (false, true, true) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第二十三条　社会举办大型群众性活动需要急救医疗服务的，举办单位应当提前三日将活动时间、地点、规模、参加人数等有关事项书面告知当地紧急医疗救援机构。
提前量 · 「提前三日」
-/
def check_1fed1a9eb02e_23 := leadDifference 3
theorem rule_1fed1a9eb02e_23 (actual : Nat) : check_1fed1a9eb02e_23 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_1fed1a9eb02e_23 2, check_1fed1a9eb02e_23 3, check_1fed1a9eb02e_23 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
