import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文
第三十八条　各级人民政府及有关部门应当完善企业参与涉企政策制定和评价机制，制定与市场主体生产经营活动密切相关的规章、行政规范性文件和政策措施过程中，应当向社会公开征求意见。
各级人民政府及有关部门应当保持涉企政策措施的连续性和相对稳定性，对因形势变化或者公共利益需要调整，且影响市场主体正常生产经营的，应当设置不少于三十日的政策调整适应期，涉及影响国家安全和损害公共利益的除外。
数量下限 · 「不少于三十日」
-/
def check_1135e221887c_38 := floorMet 30
theorem rule_1135e221887c_38 (actual : Nat) : check_1135e221887c_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1135e221887c_38 29, check_1135e221887c_38 30, check_1135e221887c_38 31) = (false, true, true) := by decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_314279e63fed_15 := moreThanHalf
theorem rule_314279e63fed_15 (total yes : Nat) :
    check_314279e63fed_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_314279e63fed_15 6 3, check_314279e63fed_15 6 4, check_314279e63fed_15 5 3, check_314279e63fed_15 5 6, check_314279e63fed_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，听取或者印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_314279e63fed_18 := moreThanHalf
theorem rule_314279e63fed_18 (total yes : Nat) :
    check_314279e63fed_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_314279e63fed_18 6 3, check_314279e63fed_18 6 4, check_314279e63fed_18 5 3, check_314279e63fed_18 5 6, check_314279e63fed_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_314279e63fed_29 := moreThanHalf
theorem rule_314279e63fed_29 (total yes : Nat) :
    check_314279e63fed_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_314279e63fed_29 6 3, check_314279e63fed_29 6 4, check_314279e63fed_29 5 3, check_314279e63fed_29 5 6, check_314279e63fed_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文
第十一条　健康影响评估应当在经济社会发展规划编制过程中、行政规范性文件起草阶段、重大工程项目决策前进行。需要进行生态环境影响评价的重大工程项目，其健康影响评估可以与生态环境影响评价同步进行。
健康影响评估时限一般不超过十五个工作日；情况复杂的，经本部门负责人批准，可以延长至三十个工作日。
数量上限 · 「不超过十五个工作日」
-/
def check_7ec458a6a509_11 := ceilingMet 15
theorem rule_7ec458a6a509_11 (actual : Nat) : check_7ec458a6a509_11 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_7ec458a6a509_11 14, check_7ec458a6a509_11 15, check_7ec458a6a509_11 16) = (true, true, false) := by decide

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文
第三十九条　市、县（区）人民政府应当将本级用于社会福利事业的彩票公益金中不低于百分之六十的资金用于支持发展养老服务。
比例下限 · 「不低于百分之六十」
-/
def check_9fdd23174186_39 := fractionMin 60 100
theorem rule_9fdd23174186_39 (total part : Nat) :
    check_9fdd23174186_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9fdd23174186_39 100 59, check_9fdd23174186_39 100 60, check_9fdd23174186_39 100 61, check_9fdd23174186_39 0 0, check_9fdd23174186_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第十二条　电梯销售单位应当建立并执行进货检查验收制度，验明电梯制造许可证、产品质量合格证等证明文件，禁止销售未取得许可生产的电梯、未经检验和检验不合格的电梯或者国家明令淘汰和已经报废的电梯。
电梯销售单位应当与建设单位或者电梯使用单位签订电梯销售合同，明确售后服务内容和质量保证期限。质量保证期限不得少于二年。在质量保证期内，对正常使用的电梯部件、安全附件、安全保护装置、电气元器件，电梯销售单位应当负责免费修理或者更换。
数量下限 · 「不得少于二年」
-/
def check_65c545c4f346_12 := floorMet 2
theorem rule_65c545c4f346_12 (actual : Nat) : check_65c545c4f346_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_65c545c4f346_12 1, check_65c545c4f346_12 2, check_65c545c4f346_12 3) = (false, true, true) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第二十二条　电梯维护保养单位应当遵守下列安全管理规定：
（一）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定维护保养计划；
（二）建立电梯维护保养档案，真实记录维护保养情况，推进无纸化维保，档案保存期限不少于四年；
（三）定期组织对本单位作业人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
（四）对电梯的维护保养质量进行不定期检查，对作业人员的职责履行情况进行监督，并予以记录，对公众聚集场所、高强度使用的电梯，应当增加维护保养频次和维护保养项目；
（五）电梯进行维护保养时，现场持证维护保养人员不得少于一人，并落实安全防护措施，保证作业安全；
（六）建立二十四小时值班制度，发现故障或者接到故障通知后，及时排除故障。故障暂时难以排除的，将解决方案书面告知电梯使用单位，并告知电梯使用单位在故障排除前停用电梯；
（七）法律、法规和安全技术规范的其他规定。
数量下限 · 「不少于四年」
-/
def check_65c545c4f346_22 := floorMet 4
theorem rule_65c545c4f346_22 (actual : Nat) : check_65c545c4f346_22 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_65c545c4f346_22 3, check_65c545c4f346_22 4, check_65c545c4f346_22 5) = (false, true, true) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第二十四条　电梯有下列情形之一的，使用单位应当按照安全技术规范的要求通过检验或者安全评估，并办理使用登记证书变更，允许继续使用的，应当采取加强检验检测和维护保养等措施，确保使用安全：
（一）整机使用年限超过十五年或者主要零部件达到设计使用年限的；
（二）因故障导致人员死亡或者严重人身伤害的；
（三）故障频率高影响正常使用的；
（四）曾遭受水浸、火灾、雷击、地震等灾害影响的；
（五）其他情形需要安全评估的。
电梯使用单位应当将评估结果在该电梯显著位置公示不少于五日。
数量下限 · 「不少于五日」
-/
def check_65c545c4f346_24 := floorMet 5
theorem rule_65c545c4f346_24 (actual : Nat) : check_65c545c4f346_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_65c545c4f346_24 4, check_65c545c4f346_24 5, check_65c545c4f346_24 6) = (false, true, true) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十一条　违反本条例第十条规定，市紧急救援中心、急救网络医院将急救站出租、承包给单位或者个人的，由卫生健康管理部门责令限期改正，没收违法所得，并处违法所得二倍以上十倍以下罚款；违法所得不足一万元的，按一万元计算。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_c13008f716c7_31 := scaledBand 2 10
theorem rule_c13008f716c7_31 (base paid : Nat) :
    check_c13008f716c7_31 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_c13008f716c7_31 101 201, check_c13008f716c7_31 101 202, check_c13008f716c7_31 101 1010, check_c13008f716c7_31 101 1011, check_c13008f716c7_31 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
