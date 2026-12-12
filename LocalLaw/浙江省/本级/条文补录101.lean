import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文
第十二条　各级人民政府应当坚持农业农村优先发展，建立健全下列实施“千万工程”工作的要素保障机制：
（一）人居环境提升、农村基础设施建设维护、乡村产业发展等财政投入保障机制和金融支持机制，以及土地使用权出让收入用于农业农村比例保障制度；
（二）每年安排不少于百分之五的新增建设用地指标用于保障乡村重点产业和项目用地；
（三）产业振兴带头人、农创客等现代农业发展人才梯队培育机制，青年入乡发展以及农村工作指导员、科技特派员、文化特派员等进村服务激励制度；
（四）乡村工匠培育、评价、认定体系，以及农民申报农业技术、农业工程专业技术职务任职资格的支持制度；
（五）农业农村数据资源共建共享和数字技术赋能机制；
（六）国家和省规定的其他要素保障机制。
比例下限 · 「不少于百分之五」
-/
def check_d8a1775960fc_12 := fractionMin 5 100
theorem rule_d8a1775960fc_12 (total part : Nat) :
    check_d8a1775960fc_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_d8a1775960fc_12 100 4, check_d8a1775960fc_12 100 5, check_d8a1775960fc_12 100 6, check_d8a1775960fc_12 0 0, check_d8a1775960fc_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文
第三十一条　县级以上人民政府及其有关部门应当支持科技强农、机械强农，推进智能装备应用和丘陵山区小型机械应用，推动建设数字农业工厂；推动完善农村电子商务服务体系，引导、激励专业电子商务团队下乡助农。
县级以上人民政府应当创新农业技术推广机制，加强基层农业技术推广队伍建设，建立健全县（市、区）和乡镇农业技术推广机构的专业技术推广人员联系农业生产基地和新型农业经营主体制度。县级以上农业技术推广机构的专业技术推广人员应当在入职后二年内参加不少于六个月的下乡实训。
数量下限 · 「不少于六个月」
-/
def check_d8a1775960fc_31 := floorMet 6
theorem rule_d8a1775960fc_31 (actual : Nat) : check_d8a1775960fc_31 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_d8a1775960fc_31 5, check_d8a1775960fc_31 6, check_d8a1775960fc_31 7) = (false, true, true) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第十六条　政府设立的研究开发机构、高等院校和中等职业学校等许可他人实施、转让其拥有的专利的，应当从许可、转让的净收入中提取不低于百分之六十的比例用于奖励发明人、设计人；专利作价投资的，应当从该项专利作价形成的股份或者出资比例中提取不低于百分之六十的比例用于奖励发明人、设计人。
政府设立的研究开发机构、高等院校和中等职业学校等自行实施、与他人合作实施其拥有的专利的，在该项专利技术实施转化成功投产后五年内，可以每年从实施该项专利的营业利润中提取不低于百分之十的比例，奖励发明人、设计人。
改制为企业的研究开发机构按照企业有关规定执行。
比例下限 · 「不低于百分之十」
-/
def check_22d3c53fcb99_16 := fractionMin 10 100
theorem rule_22d3c53fcb99_16 (total part : Nat) :
    check_22d3c53fcb99_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_22d3c53fcb99_16 100 9, check_22d3c53fcb99_16 100 10, check_22d3c53fcb99_16 100 11, check_22d3c53fcb99_16 0 0, check_22d3c53fcb99_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第二十六条　专利行政部门处理专利侵权纠纷，应当自受理之日起二个月内作出处理决定。专利行政部门认定侵权行为成立的，应当责令侵权人停止侵权行为；侵权行为不成立的，驳回请求人的请求，并说明理由和依据。因特殊情况需要延长的，应当报经专利行政部门负责人批准，但延长期限最长不得超过一个月。
专利行政部门处理专利侵权纠纷中的公告、鉴定、中止期间不计算在前款规定的处理期限之内。
数量上限 · 「最长不得超过一个月」
-/
def check_22d3c53fcb99_26 := ceilingMet 1
theorem rule_22d3c53fcb99_26 (actual : Nat) : check_22d3c53fcb99_26 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_22d3c53fcb99_26 0, check_22d3c53fcb99_26 1, check_22d3c53fcb99_26 2) = (true, true, false) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第四十五条　违反本条例第二十条规定，未经专利权人许可实施其专利的，由专利行政部门责令停止侵权行为，并可以责令侵权人消除、销毁直接用于专利侵权的专用工具、设备和侵权产品，当事人达成和解协议的除外。
违反本条例第二十条规定，明知或者应知对方为假冒专利，为其提供资金、场所、运输工具、生产设备等便利条件的，由专利行政部门责令限期改正，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_22d3c53fcb99_45 := ceilingMet 2000000
theorem rule_22d3c53fcb99_45 (actual : Nat) : check_22d3c53fcb99_45 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_22d3c53fcb99_45 1999999, check_22d3c53fcb99_45 2000000, check_22d3c53fcb99_45 2000001) = (true, true, false) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第四十六条　有本条例第二十二条第一款规定的重复侵权行为的，由专利行政部门责令侵权人停止侵权，没收违法所得，并可以处违法所得二倍以上四倍以下的罚款；没有违法所得的，可以处二十万元以下的罚款。
倍数罚款 · 「二倍以上四倍以下的罚款」
-/
def check_22d3c53fcb99_46 := scaledBand 2 4
theorem rule_22d3c53fcb99_46 (base paid : Nat) :
    check_22d3c53fcb99_46 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_22d3c53fcb99_46 101 201, check_22d3c53fcb99_46 101 202, check_22d3c53fcb99_46 101 404, check_22d3c53fcb99_46 101 405, check_22d3c53fcb99_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第四十八条　违反本条例第三十七条第二款规定，专利中介服务机构出具虚假报告、文件的，由所在地的专利行政部门给予警告、没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以并处五万元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_22d3c53fcb99_48 := scaledBand 1 3
theorem rule_22d3c53fcb99_48 (base paid : Nat) :
    check_22d3c53fcb99_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_22d3c53fcb99_48 101 100, check_22d3c53fcb99_48 101 101, check_22d3c53fcb99_48 101 303, check_22d3c53fcb99_48 101 304, check_22d3c53fcb99_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文
第九条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育；条件不具备的地区的儿童，可以推迟到七周岁。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，经当地乡镇人民政府或者县级人民政府教育主管部门批准。延缓入学或者休学的情形消除后，应当按规定继续接受并完成义务教育。
年满周岁 · 「年满六周岁」
-/
def check_741d521c1464_9 := floorMet 6
theorem rule_741d521c1464_9 (actual : Nat) : check_741d521c1464_9 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_741d521c1464_9 5, check_741d521c1464_9 6, check_741d521c1464_9 7) = (false, true, true) := by decide

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文
第五十二条　编制县、乡镇国土空间总体规划时，应当安排不少于百分之十的建设用地指标，重点用于保障乡村产业用地。
比例下限 · 「不少于百分之十」
-/
def check_5ed8b659626d_52 := fractionMin 10 100
theorem rule_5ed8b659626d_52 (total part : Nat) :
    check_5ed8b659626d_52 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_5ed8b659626d_52 100 9, check_5ed8b659626d_52 100 10, check_5ed8b659626d_52 100 11, check_5ed8b659626d_52 0 0, check_5ed8b659626d_52 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第八条　乡镇人民代表大会主席团（以下简称主席团）由人民代表大会举行会议时，在代表中选举产生，负责主持本次人民代表大会会议、召集下一次人民代表大会会议。
主席团成员的名额为七人至十三人，经济比较发达或者人口较多的乡镇不超过十七人。
数量上限 · 「不超过十七人」
-/
def check_9b4fa6d2f573_8 := ceilingMet 17
theorem rule_9b4fa6d2f573_8 (actual : Nat) : check_9b4fa6d2f573_8 actual = true ↔ actual - 17 = 0 :=
  ceiling_excess 17 actual
example : (check_9b4fa6d2f573_8 16, check_9b4fa6d2f573_8 17, check_9b4fa6d2f573_8 18) = (true, true, false) := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第十六条　乡镇人民代表大会会议一般每年年初和年中各举行一次。会议召开的日期由主席团决定，并予以公布。
遇有特殊情况，主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，主席团可以另行决定，并予以公布。
主席团认为必要，或者经五分之一以上代表提议，可以临时召集人民代表大会会议。
乡镇人民代表大会会议会期不少于一天，有选举事项时适当延长会期。临时举行的乡镇人民代表大会会议会期，可以少于一天。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
数量下限 · 「不少于一天」
-/
def check_9b4fa6d2f573_16 := floorMet 1
theorem rule_9b4fa6d2f573_16 (actual : Nat) : check_9b4fa6d2f573_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9b4fa6d2f573_16 0, check_9b4fa6d2f573_16 1, check_9b4fa6d2f573_16 2) = (false, true, true) := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第二十二条　乡镇人民代表大会进行选举和表决，以全体代表的过半数通过。
乡镇人民代表大会通过决议、决定，按照大会议事规则可以采取投票、电子表决系统或者举手等方式进行表决。
过半数 · 「过半数」
-/
def check_9b4fa6d2f573_22 := moreThanHalf
theorem rule_9b4fa6d2f573_22 (total yes : Nat) :
    check_9b4fa6d2f573_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b4fa6d2f573_22 6 3, check_9b4fa6d2f573_22 6 4, check_9b4fa6d2f573_22 5 3, check_9b4fa6d2f573_22 5 6, check_9b4fa6d2f573_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文
第二十二条　县级以上质量技术监督部门、工商行政管理部门查处涉嫌违反本条例规定行为时，经本机关负责人批准，对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品或者有其他严重质量问题的产品，以及直接用于生产、销售该项产品的原辅材料、包装物、生产工具，可以予以查封、扣押。
查封、扣押的期限不得超过三十日，但按规定检验的期间不计算在内。
被查封、扣押的物品易腐烂、变质的，经本机关负责人批准，可以在留存证据后，依照本条例第四十三条的规定先行作出处理。
数量上限 · 「不得超过三十日」
-/
def check_1987789056d3_22 := ceilingMet 30
theorem rule_1987789056d3_22 (actual : Nat) : check_1987789056d3_22 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_1987789056d3_22 29, check_1987789056d3_22 30, check_1987789056d3_22 31) = (true, true, false) := by decide

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文
第二十八条　县级以上人民政府建立健全独生子女家庭老年人扶助制度，在老年人福利、养老服务等方面给予必要的优先和照顾。
独生子女家庭父母一方年满六十周岁的，独生子女每年享受五天陪护父母假，陪护假期间的工资、奖金和其他福利待遇由用人单位照发。
省人民政府可以根据需要，决定延长产假、护理假、育儿假和独生子女陪护父母假的期限。
有条件的地方，可以将独生子女父母奖励费改为独生子女父母养老保障金。
年满周岁 · 「年满六十周岁」
-/
def check_d62b7261030a_28 := floorMet 60
theorem rule_d62b7261030a_28 (actual : Nat) : check_d62b7261030a_28 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_d62b7261030a_28 59, check_d62b7261030a_28 60, check_d62b7261030a_28 61) = (false, true, true) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文
第十二条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名或者以代表团名义提出。
代表联名提出建议、批评和意见的，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使参加联名的代表了解建议、批评和意见的内容。参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。
以代表团名义提出建议、批评和意见的，应当经代表团全体代表的过半数同意通过，并由代表团负责人签署。
过半数 · 「过半数」
-/
def check_79caa0aa885c_12 := moreThanHalf
theorem rule_79caa0aa885c_12 (total yes : Nat) :
    check_79caa0aa885c_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79caa0aa885c_12 6 3, check_79caa0aa885c_12 6 4, check_79caa0aa885c_12 5 3, check_79caa0aa885c_12 5 6, check_79caa0aa885c_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文
第十七条　专门委员会审议代表议案，涉及需先征求有关机关、组织意见的，应当在大会闭会之日起一个月内，将代表议案交由有关机关、组织研究。有关机关、组织应当在收到之日起三个月至迟不超过六个月提出处理意见。
数量上限 · 「不超过六个月」
-/
def check_e3cb0d9b003f_17 := ceilingMet 6
theorem rule_e3cb0d9b003f_17 (actual : Nat) : check_e3cb0d9b003f_17 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e3cb0d9b003f_17 5, check_e3cb0d9b003f_17 6, check_e3cb0d9b003f_17 7) = (true, true, false) := by decide

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文
第五条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
过半数 · 「过半数」
-/
def check_47248d851c8c_5 := moreThanHalf
theorem rule_47248d851c8c_5 (total yes : Nat) :
    check_47248d851c8c_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_47248d851c8c_5 6 3, check_47248d851c8c_5 6 4, check_47248d851c8c_5 5 3, check_47248d851c8c_5 5 6, check_47248d851c8c_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文
第四十五条　表决议案和有关报告由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_47248d851c8c_45 := moreThanHalf
theorem rule_47248d851c8c_45 (total yes : Nat) :
    check_47248d851c8c_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_47248d851c8c_45 6 3, check_47248d851c8c_45 6 4, check_47248d851c8c_45 5 3, check_47248d851c8c_45 5 6, check_47248d851c8c_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文
第六条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_c378060d1ceb_6 := fractionMin 2 3
theorem rule_c378060d1ceb_6 (total part : Nat) :
    check_c378060d1ceb_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c378060d1ceb_6 3 1, check_c378060d1ceb_6 3 2, check_c378060d1ceb_6 3 3, check_c378060d1ceb_6 0 0, check_c378060d1ceb_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文
第十二条　主席团主持省人民代表大会会议。
主席团会议有三分之二以上的主席团成员出席，始得举行；主席团的决定，由主席团全体成员的过半数赞成为通过。
过半数 · 「过半数」
-/
def check_c378060d1ceb_12 := moreThanHalf
theorem rule_c378060d1ceb_12 (total yes : Nat) :
    check_c378060d1ceb_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c378060d1ceb_12 6 3, check_c378060d1ceb_12 6 4, check_c378060d1ceb_12 5 3, check_c378060d1ceb_12 5 6, check_c378060d1ceb_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第十九条　制定依法实行定价听证的商品和服务价格以及其他实行政府指导价、政府定价的重要商品和服务价格前，价格主管部门应当开展定价成本监审。有关经营者应当如实提供相关资料，不得拒绝或者弄虚作假。
定价成本监审实行制定价格前监审和定期监审相结合。定期监审的间隔时限不得少于一年。对同一经营者的同一种商品或者服务，在同一会计年度内不得交叉或者重复实施定价成本监审。
定价成本监审实行目录管理。省价格主管部门依据本省定价目录制定本省定价成本监审目录，并向社会公布。
数量下限 · 「不得少于一年」
-/
def check_f86e7cb33047_19 := floorMet 1
theorem rule_f86e7cb33047_19 (actual : Nat) : check_f86e7cb33047_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f86e7cb33047_19 0, check_f86e7cb33047_19 1, check_f86e7cb33047_19 2) = (false, true, true) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第二十一条　列入成本监审目录的商品和服务项目，暂时无法进行定价成本监审的，定价机关可以根据权限制定试行价格。试行价格的期限不得超过两年。
数量上限 · 「不得超过两年」
-/
def check_f86e7cb33047_21 := ceilingMet 2
theorem rule_f86e7cb33047_21 (actual : Nat) : check_f86e7cb33047_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f86e7cb33047_21 1, check_f86e7cb33047_21 2, check_f86e7cb33047_21 3) = (true, true, false) := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文
第十条　职工代表大会的代表名额按下列标准确定：
职工不满一百人的企业召开职工代表大会，代表名额不得少于三十名；职工超过一百人不满一千人的企业，代表名额以四十名为基数，职工每增加一百人，代表名额增加七名；职工超过一千人不满五千人的企业，代表名额以一百名为基数，职工每增加一千人，代表名额增加二十名；职工五千人以上的企业，代表名额不得少于二百名。
在职工代表大会届期内，企业职工人数发生明显变化的，代表名额应当按照前款规定作出调整。
数量下限 · 「不得少于三十名」
-/
def check_4bce3ffa604a_10 := floorMet 30
theorem rule_4bce3ffa604a_10 (actual : Nat) : check_4bce3ffa604a_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4bce3ffa604a_10 29, check_4bce3ffa604a_10 30, check_4bce3ffa604a_10 31) = (false, true, true) := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文
第十五条　职工代表大会每年至少召开一次。经企业方、工会或者三分之一以上职工代表大会代表提议，可以临时召集职工代表大会。
设立分公司、分厂的企业，可以分级召开职工代表大会。
职工代表大会应当有三分之二以上的代表出席方可召开。通过选举和表决的事项应当采用无记名投票的方式，并经全体职工代表大会代表过半数同意始得通过。
过半数 · 「过半数」
-/
def check_4bce3ffa604a_15 := moreThanHalf
theorem rule_4bce3ffa604a_15 (total yes : Nat) :
    check_4bce3ffa604a_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4bce3ffa604a_15 6 3, check_4bce3ffa604a_15 6 4, check_4bce3ffa604a_15 5 3, check_4bce3ffa604a_15 5 6, check_4bce3ffa604a_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文
第二十九条　企业或者职工一方就平等协商事项提出协商要求的，另一方应当进行协商。
通过平等协商达成一致的事项，由双方首席代表签字确认。
平等协商未能达成一致的，经双方同意，可以中止协商，并商定下次协商的时间、地点、内容。中止协商期限不得超过六十日。
数量上限 · 「不得超过六十日」
-/
def check_4bce3ffa604a_29 := ceilingMet 60
theorem rule_4bce3ffa604a_29 (actual : Nat) : check_4bce3ffa604a_29 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_4bce3ffa604a_29 59, check_4bce3ffa604a_29 60, check_4bce3ffa604a_29 61) = (true, true, false) := by decide

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文
第八十二条　行政机关制定与市场主体生产经营活动密切相关的政策措施（以下统称涉企政策），应当符合下列要求：
（一）进行政策科学性、合理性、协调性、稳定性、出台时机评估；对涉及贸易、投资等相关管理活动的，评估是否符合我国参加的国际协议；
（二）进行公平竞争审查；
（三）以座谈会、论证会、听证会等多种形式，听取不同所有制、不同组织形式、不同行业、不同规模、不同区域市场主体以及协会、商会的意见；
（四）除依法需要保密外，应当向社会公开征求意见，征求意见的期限一般不少于三十日；
（五）设置不少于六十日的适应调整期，涉及国家安全和出台后确需立即执行的除外；
（六）需要制定配套规定的，明确配套规定的制定时限，时限最长不超过六个月；
（七）国家和省规定的其他要求。
鼓励跨行政区域按照规定联合发布统一监管政策及标准规范。
数量下限 · 「不少于三十日」
-/
def check_fd3f4ddfd8a6_82 := floorMet 30
theorem rule_fd3f4ddfd8a6_82 (actual : Nat) : check_fd3f4ddfd8a6_82 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fd3f4ddfd8a6_82 29, check_fd3f4ddfd8a6_82 30, check_fd3f4ddfd8a6_82 31) = (false, true, true) := by decide

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文
第十二条　新建、扩建、改建水泥生产项目，应当按照散装水泥发放能力不低于百分之九十的标准进行设计和同步建设。
预拌混凝土生产企业应当按照国家规定取得相应资质。新建预拌砂浆生产项目，其年设计生产能力应当符合省有关规定，其中，普通干混砂浆生产项目散装发放能力应当达到百分之百。
比例下限 · 「不低于百分之九十」
-/
def check_dfafabc849dc_12 := fractionMin 90 100
theorem rule_dfafabc849dc_12 (total part : Nat) :
    check_dfafabc849dc_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_dfafabc849dc_12 100 89, check_dfafabc849dc_12 100 90, check_dfafabc849dc_12 100 91, check_dfafabc849dc_12 0 0, check_dfafabc849dc_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文
第十七条　政府设立的研究开发机构、高等院校对其持有的科技成果，应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定价格；通过协议方式确定科技成果价格的，应当规定并公开异议处理程序和办法。
政府设立的研究开发机构、高等院校通过协议方式确定科技成果价格的，应当在本单位和技术交易市场公示，公示内容包括科技成果名称、内容摘要、转化方式、拟交易价格，公示时间不得少于十五日。受让方是职务科技成果完成人或者其利害关系人的，应当予以标明。
政府设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖方式进行科技成果转化的，应当合理确定挂牌交易、拍卖的基准价格。
数量下限 · 「不得少于十五日」
-/
def check_5ba7229fe39b_17 := floorMet 15
theorem rule_5ba7229fe39b_17 (actual : Nat) : check_5ba7229fe39b_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5ba7229fe39b_17 14, check_5ba7229fe39b_17 15, check_5ba7229fe39b_17 16) = (false, true, true) := by decide

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文
第三十七条　政府设立的研究开发机构、高等院校依法对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照下列规定执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例用于奖励；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例用于奖励；
（三）自行实施或者与他人合作实施职务科技成果的，在实施转化成功投产后五年内，可以每年从实施该项科技成果的营业利润中提取不低于百分之十的比例用于奖励。
政府设立的研究开发机构、高等院校对完成、转化职务科技成果的主要贡献人员获得奖励的份额不低于奖励总额的百分之七十,承担科技成果转化的技术转移机构工作人员和管理人员获得奖励的份额不低于奖励总额的百分之五。
政府设立的研究开发机构、高等院校可以在科技成果转化过程中，奖励科技成果完成人一定比例的科技成果权属份额，取得科技成果权属份额的科技成果完成人不再参与该项科技成果转化后单位所获收益的分配。科技成果完成人要求按照前两款规定获取奖励的除外。
本条第一款所称净收入是指技术合同的实际成交额扣除成本和税金支出后的余值，其中研究开发科技成果所用财政资金不列入成本。
政府设立的研究开发机构改制为企业的，对完成、转化职务科技成果做出重要贡献的人员的奖励，按照有关企业的规定执行。
本条例实施前制定的地方性法规对完成、转化职务科技成果做出重要贡献的人员的奖励规定与本条不一致的，按照本条规定执行。
比例下限 · 「不低于百分之十」
-/
def check_5ba7229fe39b_37 := fractionMin 10 100
theorem rule_5ba7229fe39b_37 (total part : Nat) :
    check_5ba7229fe39b_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_5ba7229fe39b_37 100 9, check_5ba7229fe39b_37 100 10, check_5ba7229fe39b_37 100 11, check_5ba7229fe39b_37 0 0, check_5ba7229fe39b_37 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文
第三十九条　国有企业事业单位依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励的支出计入当年本单位工资总额，但不受本单位绩效工资总额限制、不纳入本单位绩效工资总额基数。奖励情况应当在所在单位公示，公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_5ba7229fe39b_39 := floorMet 15
theorem rule_5ba7229fe39b_39 (actual : Nat) : check_5ba7229fe39b_39 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5ba7229fe39b_39 14, check_5ba7229fe39b_39 15, check_5ba7229fe39b_39 16) = (false, true, true) := by decide

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文
第十六条　公共文化设施应当根据其功能、特点，按照国家和省有关规定，向公众免费或者优惠开放，实行基本文化服务项目免费服务。
公共文化设施管理单位应当公示服务项目和开放时间。
公共文化设施因维修等原因需要暂时停止开放，应当提前七日向公众公告，因突发性原因需要暂时停止开放的除外。
公共文化设施开放时间应当与公众工作时间、学习时间适当错开。学生寒暑假期间，公共文化设施应当适当延长开放时间。
提前量 · 「提前七日」
-/
def check_32640ccc1c9a_16 := leadDifference 7
theorem rule_32640ccc1c9a_16 (actual : Nat) : check_32640ccc1c9a_16 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_32640ccc1c9a_16 6, check_32640ccc1c9a_16 7, check_32640ccc1c9a_16 8) = (-1, 0, 1) := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第二十一条　森林公园总体规划由设区的市或者县（市、区）人民政府按照规范要求组织编制，应当向社会公示并征求有关部门、专家和周边公众的意见，必要时可以进行听证。
森林公园总体规划是森林公园保护、建设和经营的依据。规划期一般不少于十年。规划期满前一年，应当根据森林公园保护、建设和经营发展情况组织修编，并重新报省林业行政主管部门审核。未经省林业行政主管部门同意，不得擅自修改森林公园总体规划。森林公园总体规划应当向社会公告。
数量下限 · 「不少于十年」
-/
def check_2aee70f4b30d_21 := floorMet 10
theorem rule_2aee70f4b30d_21 (actual : Nat) : check_2aee70f4b30d_21 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_2aee70f4b30d_21 9, check_2aee70f4b30d_21 10, check_2aee70f4b30d_21 11) = (false, true, true) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第二十条　省、设区的市交通运输主管部门应当加强对高速公路养护工作的监督检查，每年至少一次向社会公布高速公路路况水平。
高速公路连接线的养护和管理工作由连接线所在县（市、区）人民政府负责。
数量下限 · 「至少一次」
-/
def check_d18ec3078464_20 := floorMet 1
theorem rule_d18ec3078464_20 (actual : Nat) : check_d18ec3078464_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d18ec3078464_20 0, check_d18ec3078464_20 1, check_d18ec3078464_20 2) = (false, true, true) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第二十六条　国道、省道、县道、乡道建筑控制区的范围，由县级以上人民政府依法划定。
村道按照从公路用地外缘起向外不少于三米的范围确定建筑控制区，受地形、地质等自然条件限制的局部路段可以少于三米。村道建筑控制区由县（市、区）人民政府组织交通运输主管部门和当地乡（镇）人民政府划定，并向社会公告。
数量下限 · 「不少于三米」
-/
def check_d18ec3078464_26 := floorMet 3
theorem rule_d18ec3078464_26 (actual : Nat) : check_d18ec3078464_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_d18ec3078464_26 2, check_d18ec3078464_26 3, check_d18ec3078464_26 4) = (false, true, true) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十四条　货运源头的装载单位违反本条例第三十五条第一款规定，为车辆违法超限装载的，由设区的市、县（市、区）交通运输主管部门责令改正；情节严重的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_d18ec3078464_54 := ceilingMet 500000
theorem rule_d18ec3078464_54 (actual : Nat) : check_d18ec3078464_54 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_d18ec3078464_54 499999, check_d18ec3078464_54 500000, check_d18ec3078464_54 500001) = (true, true, false) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十六条　违反本条例第三十九条规定，故意采取超低速行驶、急刹车、多车辆并排、首尾紧随等方式逃避检测的，由设区的市、县（市、区）交通运输主管部门责令改正，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_d18ec3078464_56 := ceilingMet 500000
theorem rule_d18ec3078464_56 (actual : Nat) : check_d18ec3078464_56 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_d18ec3078464_56 499999, check_d18ec3078464_56 500000, check_d18ec3078464_56 500001) = (true, true, false) := by decide

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文
第二十六条　农业机械销售者进货时应当查验农业机械的产品合格证明；销售时应当如实记录所售农业机械的名称、规格、生产批号、供货者名称以及联系方式、销售流向等内容，销售记录保存期限不得少于三年。
农业机械销售者应当向购买者说明农业机械操作方法和安全使用注意事项，并依法开具销售发票。
转让在用的拖拉机、联合收割机的，转让者应当提供有效的安全技术检验合格标志或者记录。
数量下限 · 「不得少于三年」
-/
def check_a49a5e793ab8_26 := floorMet 3
theorem rule_a49a5e793ab8_26 (actual : Nat) : check_a49a5e793ab8_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_a49a5e793ab8_26 2, check_a49a5e793ab8_26 3, check_a49a5e793ab8_26 4) = (false, true, true) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第十五条　规模农产品生产者应当建立农产品生产记录，如实记载下列事项：
（一）种植、养殖农产品的名称、品种、数量；
（二）使用农业投入品的名称、来源、用法、用量，以及使用、停用日期；
（三）动物疫病、农作物病虫害的发生、防治情况；
（四）收获、屠宰、捕捞日期；
（五）农产品质量安全检测情况；
（六）销售农产品的名称、品种、数量、日期和销售去向。
农产品生产记录保存期限不得少于二年。禁止伪造、变造农产品生产记录。
数量下限 · 「不得少于二年」
-/
def check_4523d33a27a3_15 := floorMet 2
theorem rule_4523d33a27a3_15 (actual : Nat) : check_4523d33a27a3_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4523d33a27a3_15 1, check_4523d33a27a3_15 2, check_4523d33a27a3_15 3) = (false, true, true) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第十一条　因村集体经济组织合并、分立需要调整农村集体资产权属，或者因村集体经济组织终止需要处分农村集体资产的，应当尊重有关村集体经济组织及其成员的意愿，制定具体的实施方案。实施方案应当经本集体经济组织成员大会或者成员大会授权的成员代表大会应到成员三分之二以上通过。
村集体经济组织合并、分立、终止的程序依照《浙江省村经济合作社组织条例》的规定执行。村集体经济组织合并、分立或者终止时，应当依法进行清算。
调整农村集体资产权属和处分农村集体资产不得损害村集体经济组织及其成员的合法权益。
比例下限 · 「三分之二以上」
-/
def check_5d5bd3105c82_11 := fractionMin 2 3
theorem rule_5d5bd3105c82_11 (total part : Nat) :
    check_5d5bd3105c82_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5d5bd3105c82_11 3 1, check_5d5bd3105c82_11 3 2, check_5d5bd3105c82_11 3 3, check_5d5bd3105c82_11 0 0, check_5d5bd3105c82_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第十七条　农村集体资产经营管理活动中的下列事项，应当经本集体经济组织成员大会或者成员大会授权的成员代表大会应到成员三分之二以上通过：
（一）本集体经济组织年度财务预决算、收益分配和非生产性支出方案；
（二）农村集体资产经营方式、经营目标及重大经营事项的确定和变更；
（三）重大投资和工程建设项目、较大数额的举债；
（四）出借集体资金；
（五）集体土地征收征用补偿费的分配和使用；
（六）留用地和集体经济发展资金的使用；
（七）宅基地的分配；
（八）依法进行的集体经营性建设用地入市；
（九）涉及本集体经济组织全体成员利益的其他重大事项。
前款所列事项的表决过程应当由村集体经济组织监督机构全程监督。其中，第三项、第四项规定的事项在提请表决前，还应当由村集体经济组织执行机构说明可能造成的风险。
重大投资和工程建设项目、较大数额举债等具体数额标准，由村集体经济组织依照本条第一款规定的民主决策程序予以确定。
比例下限 · 「三分之二以上」
-/
def check_5d5bd3105c82_17 := fractionMin 2 3
theorem rule_5d5bd3105c82_17 (total part : Nat) :
    check_5d5bd3105c82_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5d5bd3105c82_17 3 1, check_5d5bd3105c82_17 3 2, check_5d5bd3105c82_17 3 3, check_5d5bd3105c82_17 0 0, check_5d5bd3105c82_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第二十条　调整农村集体资产权属、开展股份合作以及本条例第十七条规定事项的实施方案，依照本条例规定的民主决策程序交付表决前，应当在本集体经济组织范围内进行公示，征求本集体经济组织成员意见，征求意见时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_5d5bd3105c82_20 := floorMet 15
theorem rule_5d5bd3105c82_20 (actual : Nat) : check_5d5bd3105c82_20 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5d5bd3105c82_20 14, check_5d5bd3105c82_20 15, check_5d5bd3105c82_20 16) = (false, true, true) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第三十七条　农村集体资产评估应当委托具有资质的资产评估机构进行。
评估机构的确定应当经村集体经济组织成员大会或者成员大会授权的成员代表大会应到成员三分之二以上通过。
农村集体资产评估结果应当向本集体经济组织成员公示，公示时间不少于十五日。
经村集体经济组织成员大会或者成员大会授权的成员代表大会应到成员三分之二以上通过，村集体经济组织可以对农村集体资产设定保留价，并可以确定评估结果低于保留价的，暂停本条例第三十六条所列事项的实施。
数量下限 · 「不少于十五日」
-/
def check_5d5bd3105c82_37 := floorMet 15
theorem rule_5d5bd3105c82_37 (actual : Nat) : check_5d5bd3105c82_37 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5d5bd3105c82_37 14, check_5d5bd3105c82_37 15, check_5d5bd3105c82_37 16) = (false, true, true) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文
第十四条　合作社社员（代表）大会是合作社的权力机构，依照本条例和章程规定行使职权。社员代表由社员民主选举产生。
理事会是社员（代表）大会的执行机构，由社员（代表）大会选举产生，对社员（代表）大会负责。理事会成员不得少于三人，理事长为合作社法定代表人。
监事会是合作社的监督机构。社员人数较少的合作社，可以只设一至二名监事。监事会（监事）由社员（代表）大会选举产生，对社员（代表）大会负责。
数量下限 · 「不得少于三人」
-/
def check_8f538e7242cf_14 := floorMet 3
theorem rule_8f538e7242cf_14 (actual : Nat) : check_8f538e7242cf_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8f538e7242cf_14 2, check_8f538e7242cf_14 3, check_8f538e7242cf_14 4) = (false, true, true) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第二十八条　仲裁庭根据当事人申请或者审理案件需要，可以依法调查收集证据，也可以根据需要委托其他劳动人事争议仲裁委员会或者其他单位调查取证。仲裁庭调查取证时，不得少于两人，并应当向被调查人出示工作证件。
仲裁庭调查收集证据时，市场监督管理部门、社会保险经办机构、社会保险费征收机构等有关单位和个人应当予以协助配合，不得收取费用。
数量下限 · 「不得少于两人」
-/
def check_ab03911eb670_28 := floorMet 2
theorem rule_ab03911eb670_28 (actual : Nat) : check_ab03911eb670_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ab03911eb670_28 1, check_ab03911eb670_28 2, check_ab03911eb670_28 3) = (false, true, true) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第十二条　人力资源社会保障主管部门依照国务院《劳动保障监察条例》第十一条规定的范围实施劳动保障监察。
人力资源社会保障主管部门对下列劳动保障违法行为应当依法查处：
（一）用人单位非法招用未满十六周岁未成年人的；
（二）用人单位在招用劳动者时收取保证金、押金等费用或者扣押劳动者证件的；
（三）用人单位不依法签订劳动合同或者违法解除劳动合同的；
（四）用人单位强迫劳动者延长工作时间的；
（五）用人单位克扣或者无故拖欠劳动者工资的；
（六）用人单位拒不支付或者不按标准支付劳动者延长工作时间的工资报酬和节假日加班工资报酬的；
（七）用人单位低于当地最低工资标准支付工资的；
（八）用人单位解除劳动合同后，不按劳动保障法律、法规、规章的规定给予劳动者经济补偿的；
（九）用人单位违反女职工、未成年工、残疾人特殊劳动保护规定的；
（十）用人单位使用应当取得而未取得国家职业资格证书的劳动者从事相应技术工种的；
（十一）用人单位不依法参加社会保险的；
（十二）职业介绍机构、职业技能培训机构和职业技能考核鉴定机构违反国家有关职业介绍、职业技能培训和职业技能考核鉴定的规定的；
（十三）其他违反劳动保障法律、法规、规章的行为。
未满周岁 · 「未满十六周岁」
-/
def check_6dd90267e2bc_12 := younger 16
theorem rule_6dd90267e2bc_12 (actual : Nat) : check_6dd90267e2bc_12 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6dd90267e2bc_12 15, check_6dd90267e2bc_12 16, check_6dd90267e2bc_12 17) = (true, false, false) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第二十条　劳动者认为用人单位侵犯其劳动保障合法权益的，有权向人力资源社会保障主管部门投诉，要求人力资源社会保障主管部门依法保护其合法权益。对因同一事由引起的集体投诉，投诉人可以推选代表投诉，推选的代表最多不超过五人。
数量上限 · 「不超过五人」
-/
def check_6dd90267e2bc_20 := ceilingMet 5
theorem rule_6dd90267e2bc_20 (actual : Nat) : check_6dd90267e2bc_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6dd90267e2bc_20 4, check_6dd90267e2bc_20 5, check_6dd90267e2bc_20 6) = (true, true, false) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第二十四条　劳动保障监察员进行调查、检查时不得少于二人，并应当佩戴劳动保障监察标志，出示劳动保障监察证件。
劳动保障监察实行回避制度。劳动保障监察员的回避，由劳动保障监察机构负责人决定；劳动保障监察机构负责人的回避，由本级人力资源社会保障主管部门负责人决定。
数量下限 · 「不得少于二人」
-/
def check_6dd90267e2bc_24 := floorMet 2
theorem rule_6dd90267e2bc_24 (actual : Nat) : check_6dd90267e2bc_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6dd90267e2bc_24 1, check_6dd90267e2bc_24 2, check_6dd90267e2bc_24 3) = (false, true, true) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第十九条　保护规划报送审批前，组织编制机关应当将保护规划草案予以公告，并通过论证会等方式征求专家和公众的意见。公告时间不少于三十日。
保护规划草案涉及房屋征收、土地征用的，应当举行听证。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_40b7dda35bc5_19 := floorMet 30
theorem rule_40b7dda35bc5_19 (actual : Nat) : check_40b7dda35bc5_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_40b7dda35bc5_19 29, check_40b7dda35bc5_19 30, check_40b7dda35bc5_19 31) = (false, true, true) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第二十九条　在历史文化街区、名镇、名村保护范围内的建设活动，自然资源主管部门依法核发建设工程规划许可证或者乡村建设规划许可证前，应当将建设工程设计方案通过政府门户网站、现场公告牌等形式予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不少于二十日。必要时，可以组织专家论证。
利害关系人或者公众对建设工程设计方案提出异议的，自然资源主管部门应当研究处理，并及时回复处理结果。利害关系人要求听证的，应当在公示期间提出，自然资源主管部门应当在公示期满后及时举行听证。
数量下限 · 「不少于二十日」
-/
def check_40b7dda35bc5_29 := floorMet 20
theorem rule_40b7dda35bc5_29 (actual : Nat) : check_40b7dda35bc5_29 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_40b7dda35bc5_29 19, check_40b7dda35bc5_29 20, check_40b7dda35bc5_29 21) = (false, true, true) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第十五条　县、乡两级人民代表大会代表的名额，按以下规定确定：
（一）不设区的市、市辖区、县、自治县的代表名额基数为一百四十名，每五千人可以增加一名代表；
（二）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的乡、民族乡、镇的代表总名额可以少于四十五名。
聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过一百六十名」
-/
def check_9ec180083ac7_15 := ceilingMet 160
theorem rule_9ec180083ac7_15 (actual : Nat) : check_9ec180083ac7_15 actual = true ↔ actual - 160 = 0 :=
  ceiling_excess 160 actual
example : (check_9ec180083ac7_15 159, check_9ec180083ac7_15 160, check_9ec180083ac7_15 161) = (true, true, false) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第二十五条　凡年满十八周岁具备选民资格的中华人民共和国公民，都应当按选区进行选民登记。年龄计算以当地选举日为准。
年满周岁 · 「年满十八周岁」
-/
def check_9ec180083ac7_25 := floorMet 18
theorem rule_9ec180083ac7_25 (actual : Nat) : check_9ec180083ac7_25 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_9ec180083ac7_25 17, check_9ec180083ac7_25 18, check_9ec180083ac7_25 19) = (false, true, true) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第四十三条　选民应当亲自填写选票，参加投票选举。
选民如果是文盲或者因病残不能填写选票的，可以委托他信任的人代写。
因病残不能参加投票的选民，可以委托有选举权的亲属或者其他选民代为投票，也可以在流动票箱投票。
投票期间外出不能回选区参加投票的选民，经选举委员会同意，可以通过信函、传真或其他可查核的方式委托有选举权的亲属或者其他选民代为投票，选举委员会可以在选举日以前公示委托人和受委托人名单。
每一选民接受的委托不得超过三人。
数量上限 · 「不得超过三人」
-/
def check_9ec180083ac7_43 := ceilingMet 3
theorem rule_9ec180083ac7_43 (actual : Nat) : check_9ec180083ac7_43 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9ec180083ac7_43 2, check_9ec180083ac7_43 3, check_9ec180083ac7_43 4) = (true, true, false) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第四十八条　选区全体选民的过半数参加投票，选举有效。
每次选举所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。
每一选票所选的人数，多于规定应选代表人数的作废，等于或者少于规定应选代表人数的有效。
过半数 · 「过半数」
-/
def check_9ec180083ac7_48 := moreThanHalf
theorem rule_9ec180083ac7_48 (total yes : Nat) :
    check_9ec180083ac7_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9ec180083ac7_48 6 3, check_9ec180083ac7_48 6 4, check_9ec180083ac7_48 5 3, check_9ec180083ac7_48 5 6, check_9ec180083ac7_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第五十六条　罢免县、乡两级人民代表大会的代表，须经原选区过半数的选民通过。
罢免代表采用无记名的表决方式。
过半数 · 「过半数」
-/
def check_9ec180083ac7_56 := moreThanHalf
theorem rule_9ec180083ac7_56 (total yes : Nat) :
    check_9ec180083ac7_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9ec180083ac7_56 6 3, check_9ec180083ac7_56 6 4, check_9ec180083ac7_56 5 3, check_9ec180083ac7_56 5 6, check_9ec180083ac7_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第五十九条　补选县、乡两级人民代表大会代表时，分别由县级人民代表大会常务委员会、乡级人民代表大会主席团主持，并派人到选区具体组织补选事宜。从公布选民名单到选举日的期限，可以少于本细则第三十三条规定的期限，但不得少于十二日。补选的代表候选人情况，应当向选民介绍，并根据较多数选民的意见，确定补选代表候选人名单，在选举日的七日以前公布。
补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。补选一律采用无记名投票的方式。
对补选产生的代表，依照本细则第五十二条的规定进行代表资格审查。
数量下限 · 「不得少于十二日」
-/
def check_9ec180083ac7_59 := floorMet 12
theorem rule_9ec180083ac7_59 (actual : Nat) : check_9ec180083ac7_59 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_9ec180083ac7_59 11, check_9ec180083ac7_59 12, check_9ec180083ac7_59 13) = (false, true, true) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第八条　单位或者个人经营进口货物，应当索要或者复制进口货物的合法来源证明，建立凭证档案以及进货、销售记录制度。进口货物的合法来源证明保存期限不得少于两年。
本规定所称的进口货物合法来源证明，包括进口货物报关单、进口关税及进口环节海关代征税纳税凭证、商业单证、运输单证、依法拍卖成交确认书或者其他可以证明合法来源的材料。
数量下限 · 「不得少于两年」
-/
def check_c5e39e511937_8 := floorMet 2
theorem rule_c5e39e511937_8 (actual : Nat) : check_c5e39e511937_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c5e39e511937_8 1, check_c5e39e511937_8 2, check_c5e39e511937_8 3) = (false, true, true) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第四十三条　未经依法登记的机构和人员非法从事司法鉴定业务的，由省、设区的市司法行政部门责令其停止违法活动；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e4ea9ff0f7c0_43 := scaledBand 1 3
theorem rule_e4ea9ff0f7c0_43 (base paid : Nat) :
    check_e4ea9ff0f7c0_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e4ea9ff0f7c0_43 101 100, check_e4ea9ff0f7c0_43 101 101, check_e4ea9ff0f7c0_43 101 303, check_e4ea9ff0f7c0_43 101 304, check_e4ea9ff0f7c0_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第四十五条　司法鉴定机构有下列情形之一的，由省、设区的市司法行政部门给予警告，并责令改正；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款：
（一）未经登记擅自设立分支机构或者超出登记业务范围从事司法鉴定业务的；
（二）未依法办理变更登记手续的；
（三）违反司法鉴定业务档案管理规定，导致司法鉴定档案损毁、丢失或者造成其他后果的；
（四）组织未取得《司法鉴定人执业证》的人员从事司法鉴定业务的；
（五）以不正当手段招揽鉴定业务的；
（六）违反司法鉴定程序规定，造成后果的；
（七）拒绝接受司法行政部门监督、检查或者提供虚假材料的；
（八）法律、法规规定的其他情形。
违反前款规定，情节严重的，由省司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e4ea9ff0f7c0_45 := scaledBand 1 3
theorem rule_e4ea9ff0f7c0_45 (base paid : Nat) :
    check_e4ea9ff0f7c0_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e4ea9ff0f7c0_45 101 100, check_e4ea9ff0f7c0_45 101 101, check_e4ea9ff0f7c0_45 101 303, check_e4ea9ff0f7c0_45 101 304, check_e4ea9ff0f7c0_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第四十七条　司法鉴定人有下列情形之一的，由省、设区的市司法行政部门给予警告，并责令改正；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款：
（一）超出登记的执业类别从事司法鉴定业务的；
（二）未依法办理变更登记手续的；
（三）私自接受鉴定委托、收取鉴定费用的；
（四）不履行保密、回避义务的；
（五）违反司法鉴定程序规定和技术规范，造成后果的；
（六）无正当理由不参加教育培训的；
（七）拒绝接受司法行政部门监督、检查或者提供虚假材料的；
（八）收受与鉴定有关的单位或者人员财物的；
（九）法律、法规规定的其他情形。
违反前款规定，情节严重的，由省司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e4ea9ff0f7c0_47 := scaledBand 1 3
theorem rule_e4ea9ff0f7c0_47 (base paid : Nat) :
    check_e4ea9ff0f7c0_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e4ea9ff0f7c0_47 101 100, check_e4ea9ff0f7c0_47 101 101, check_e4ea9ff0f7c0_47 101 303, check_e4ea9ff0f7c0_47 101 304, check_e4ea9ff0f7c0_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第五十九条　建设单位或者个人取得建设工程规划许可证、乡村建设规划许可证一年内未取得施工许可证，或者依法不需要取得施工许可证但一年内未开工建设的，可以在期限届满前三十日内向原许可机关申请办理延期手续；申请延续的次数不得超过两次，每次延续期限不得超过一年；逾期未申请延续或者延续申请未获批准的，相应的建设工程规划许可证、乡村建设规划许可证失效。
建设项目批准、核准文件被依法撤销、撤回、吊销，或者土地使用权被依法收回的，许可机关核发的相应规划许可证失效。
规划许可证失效的，许可机关应当注销相应的规划许可证。
数量上限 · 「不得超过两次」
-/
def check_60cad60d0f0b_59 := ceilingMet 2
theorem rule_60cad60d0f0b_59 (actual : Nat) : check_60cad60d0f0b_59 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_60cad60d0f0b_59 1, check_60cad60d0f0b_59 2, check_60cad60d0f0b_59 3) = (true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第六十条　土地使用权人在城镇建设用地范围内进行临时建设的，应当取得设区的市、县（市）自然资源主管部门核发的临时建设工程规划许可证，但建设项目用地范围内因施工需要进行的临时建设除外。
临时建设影响国土空间规划实施或者不符合交通、市容、安全等要求的，设区的市、县（市）自然资源主管部门不得批准。
临时建设工程规划许可证的有效期不得超过两年。有效期届满确需延续的，可以在有效期届满前三十日内向原核发机关申请办理延续手续，每次延续期限不得超过一年，延续次数不得超过两次。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除。
临时建筑不得改变临时建设工程规划许可证确定的用途。
数量上限 · 「不得超过两年」
-/
def check_60cad60d0f0b_60 := ceilingMet 2
theorem rule_60cad60d0f0b_60 (actual : Nat) : check_60cad60d0f0b_60 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_60cad60d0f0b_60 1, check_60cad60d0f0b_60 2, check_60cad60d0f0b_60 3) = (true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第六十三条　房屋所有权人、房屋使用权人应当按照建设工程规划许可证确定的用途使用房屋。确需临时改变房屋用途的，应当依法经设区的市、县（市）自然资源主管部门批准，并按照规定缴纳土地收益金。
临时改变房屋用途不得影响国土空间规划实施，不得违反国家有关消防、通风、采光、日照、隔声等强制性标准，并依法办理房屋结构安全、消防安全、环境保护等相关审批、备案手续。
申请临时改变房屋用途的，应当征求相关利害关系人的意见；其中，将住宅改为经营性用房的，应当经有利害关系的业主一致同意。
临时改变房屋用途首次申请的期限不超过五年。期限届满确需延续的，可以在期限届满前六十日内向原许可机关申请办理延续手续，每次延续期限不得超过两年。
数量上限 · 「不超过五年」
-/
def check_60cad60d0f0b_63 := ceilingMet 5
theorem rule_60cad60d0f0b_63 (actual : Nat) : check_60cad60d0f0b_63 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_60cad60d0f0b_63 4, check_60cad60d0f0b_63 5, check_60cad60d0f0b_63 6) = (true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第七十九条　对无法确定建设单位或者个人的违法建设项目，设区的市、县（市、区）自然资源主管部门应当在报纸等公共媒体和违法建设项目现场予以公告，告知建设单位或者个人依法接受处理，公告期限不少于三十日。公告期限届满仍无法确定建设单位或者个人的，设区的市、县（市、区）人民政府可以责成有关部门依法予以拆除或者没收。
无法确定建设单位或者个人的违法建设项目，不及时拆除影响安全、交通等的，可以在向公证机关办理证据保全手续后直接予以拆除。
数量下限 · 「不少于三十日」
-/
def check_60cad60d0f0b_79 := floorMet 30
theorem rule_60cad60d0f0b_79 (actual : Nat) : check_60cad60d0f0b_79 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_60cad60d0f0b_79 29, check_60cad60d0f0b_79 30, check_60cad60d0f0b_79 31) = (false, true, true) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第十一条　设区的市、县（市、区）人民政府应当组织有关部门对征收补偿方案进行论证并予以公布，征求公众意见。征求意见期限不少于三十日。
因旧城区改建需要征收房屋，半数以上被征收人提出征收补偿方案不符合国务院房屋征收补偿条例和本条例规定的，设区的市、县（市、区）人民政府应当组织由被征收人代表和公众代表参加的听证会。听证工作由设区的市、县（市、区）人民政府确定的部门或者机构具体负责。
报名参加听证会的被征收人为十人以上的，被征收人代表由报名参加听证会的被征收人通过推举或者抽签等方式确定，确定的被征收人代表不少于十人；报名参加听证会的被征收人不足十人的，均作为被征收人代表。公众代表由人大代表、政协委员、专家以及其他公民担任。
设区的市、县（市、区）人民政府确定的部门或者机构应当提前七日将听证会的时间、地点通知被征收人代表和公众代表，必要时予以公告。听证会应当公开举行。
设区的市、县（市、区）人民政府应当将征求意见情况、听证情况和根据公众、被征收人意见修改的情况及时公布。
数量下限 · 「不少于三十日」
-/
def check_384a6841e707_11 := floorMet 30
theorem rule_384a6841e707_11 (actual : Nat) : check_384a6841e707_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_384a6841e707_11 29, check_384a6841e707_11 30, check_384a6841e707_11 31) = (false, true, true) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第三十一条　房屋征收部门与被征收人依照国务院房屋征收补偿条例和本条例的规定，就补偿方式、补偿金额和支付期限、用于产权调换房屋的地点和面积、搬迁费、临时安置费或者周转用房、过渡期限、停产停业损失、搬迁期限等事项，签订补偿协议。
因旧城区改建需要征收房屋的，房屋征收部门应当与被征收人签订附生效条件的补偿协议。在征收补偿方案确定的签约期限内达到规定签约比例的，补偿协议生效；未达到规定签约比例的，补偿协议不生效，房屋征收决定效力终止。房屋征收决定效力终止的，设区的市、县（市、区）人民政府应当予以公告，并书面告知被征收人。
前款规定的签约比例由设区的市、县（市、区）人民政府规定，但不低于百分之八十。
比例下限 · 「不低于百分之八十」
-/
def check_384a6841e707_31 := fractionMin 80 100
theorem rule_384a6841e707_31 (total part : Nat) :
    check_384a6841e707_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_384a6841e707_31 100 79, check_384a6841e707_31 100 80, check_384a6841e707_31 100 81, check_384a6841e707_31 0 0, check_384a6841e707_31 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文
第十五条　土地整治项目，应当符合土地整治规划和年度计划以及水土保持、生态环境保护、历史文化名城名镇名村保护等有关规定。
土地整治涉及国有土地的，应当征得土地使用权人的同意；涉及集体所有土地的，应当征求土地承包经营权人的意见，经村经济合作社社员（代表）大会或者村民（代表）会议三分之二以上成员同意。
土地整治涉及合法建筑物搬迁或者拆除的，应当征得建筑物所有权人的同意。
比例下限 · 「三分之二以上」
-/
def check_0c33a0f57465_15 := fractionMin 2 3
theorem rule_0c33a0f57465_15 (total part : Nat) :
    check_0c33a0f57465_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0c33a0f57465_15 3 1, check_0c33a0f57465_15 3 2, check_0c33a0f57465_15 3 3, check_0c33a0f57465_15 0 0, check_0c33a0f57465_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文
第二十三条　土地整治项目验收合格的，由项目组织实施单位负责后续管护工作。项目组织实施单位应当监督村经济合作社、村民委员会、耕地承包方等单位和个人落实后续管护措施。
土地整治项目的后续管护期限不得少于三年。县级以上人民政府农业主管部门应当依照耕地质量法律、法规、规章的规定，加强对耕地种植和地力提升的指导和支持。
土地整治后形成的耕地应当用于农业生产，未依法办理农用地转用手续，不得转为非农业生产用地。
数量下限 · 「不得少于三年」
-/
def check_0c33a0f57465_23 := floorMet 3
theorem rule_0c33a0f57465_23 (actual : Nat) : check_0c33a0f57465_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_0c33a0f57465_23 2, check_0c33a0f57465_23 3, check_0c33a0f57465_23 4) = (false, true, true) := by decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文
第二十八条　土地监察人员依法执行职务时，应佩戴统一标志，并出示《土地监察证》。土地监察人员在调查取证时不得少于两人。
不按前款规定行使职权的，被监察人有权拒绝接受监察。
数量下限 · 「不得少于两人」
-/
def check_148161758c79_28 := floorMet 2
theorem rule_148161758c79_28 (actual : Nat) : check_148161758c79_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_148161758c79_28 1, check_148161758c79_28 2, check_148161758c79_28 3) = (false, true, true) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文
第四十五条　本条例规定的征收土地预公告、土地现状调查和社会稳定风险评估、征地补偿安置公告、征地补偿登记和征地补偿安置协议签订等前期工作完成后，设区的市、县（市、区）人民政府方可提出土地征收申请，报有批准权的人民政府批准。
征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当依法发布征收土地公告，公告时间不得少于十个工作日。对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当作出征地补偿安置决定。
征收土地预公告、征地补偿安置公告的时限和内容以及征收土地公告的内容等，依照法律、行政法规的规定执行。
数量下限 · 「不得少于十个工作日」
-/
def check_e17812b3f9ad_45 := floorMet 10
theorem rule_e17812b3f9ad_45 (actual : Nat) : check_e17812b3f9ad_45 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_e17812b3f9ad_45 9, check_e17812b3f9ad_45 10, check_e17812b3f9ad_45 11) = (false, true, true) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文
第五十八条　农村村民因地质灾害避让搬迁、水库移民搬迁、土地整治、危房改造等确需使用本村以外的农民集体所有土地建造住宅的，经安置所在地的农村集体经济组织有表决权的全体成员或者全体成员代表三分之二以上同意，可以依法申请使用安置所在地村宅基地。
比例下限 · 「三分之二以上」
-/
def check_e17812b3f9ad_58 := fractionMin 2 3
theorem rule_e17812b3f9ad_58 (total part : Nat) :
    check_e17812b3f9ad_58 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e17812b3f9ad_58 3 1, check_e17812b3f9ad_58 3 2, check_e17812b3f9ad_58 3 3, check_e17812b3f9ad_58 0 0, check_e17812b3f9ad_58 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第二十六条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c36d7bfedabb_26 := moreThanHalf
theorem rule_c36d7bfedabb_26 (total yes : Nat) :
    check_c36d7bfedabb_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c36d7bfedabb_26 6 3, check_c36d7bfedabb_26 6 4, check_c36d7bfedabb_26 5 3, check_c36d7bfedabb_26 5 6, check_c36d7bfedabb_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第四十条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当及时将地方性法规草案及其说明等通过立法数字化应用等途径发送省人民代表大会代表，各市、县、区人民代表大会常务委员会，有关机关、组织、基层立法联系点、代表联络站和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明等通过浙江人大网、地方立法网向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在全省范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_c36d7bfedabb_40 := floorMet 20
theorem rule_c36d7bfedabb_40 (actual : Nat) : check_c36d7bfedabb_40 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c36d7bfedabb_40 19, check_c36d7bfedabb_40 20, check_c36d7bfedabb_40 21) = (false, true, true) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第四十五条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_c36d7bfedabb_45 := moreThanHalf
theorem rule_c36d7bfedabb_45 (total yes : Nat) :
    check_c36d7bfedabb_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c36d7bfedabb_45 6 3, check_c36d7bfedabb_45 6 4, check_c36d7bfedabb_45 5 3, check_c36d7bfedabb_45 5 6, check_c36d7bfedabb_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第七十六条　表决省人民代表大会常务委员会关于批准或者不予批准地方性法规的决定草案，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c36d7bfedabb_76 := moreThanHalf
theorem rule_c36d7bfedabb_76 (total yes : Nat) :
    check_c36d7bfedabb_76 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c36d7bfedabb_76 6 3, check_c36d7bfedabb_76 6 4, check_c36d7bfedabb_76 5 3, check_c36d7bfedabb_76 5 6, check_c36d7bfedabb_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第九十一条　省的地方性法规解释草案表决稿由省人民代表大会常务委员会全体组成人员的过半数通过。
省人民代表大会常务委员会应当及时公布省的地方性法规解释，并在浙江省人民代表大会常务委员会公报和浙江人大网以及《浙江日报》上刊载。
过半数 · 「过半数」
-/
def check_c36d7bfedabb_91 := moreThanHalf
theorem rule_c36d7bfedabb_91 (total yes : Nat) :
    check_c36d7bfedabb_91 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c36d7bfedabb_91 6 3, check_c36d7bfedabb_91 6 4, check_c36d7bfedabb_91 5 3, check_c36d7bfedabb_91 5 6, check_c36d7bfedabb_91 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文
第十六条　项目实施主体应当将项目实施方案报送县（市、区）住房城乡建设主管部门。县（市、区）住房城乡建设主管部门应当将项目实施方案在项目现场进行公示，公示期限不少于十日。
县（市、区）住房城乡建设主管部门应当会同发展改革、财政、自然资源等部门，对项目实施方案进行联合审查和认定。其中，危险房屋实施拆除重建的项目实施方案还应当报设区的市、县（市）人民政府批准；设区的市人民政府可以将项目实施方案授权区人民政府批准。危险房屋实施拆除重建的项目实施方案在报设区的市、县（市）人民政府批准前，应当经全体业主依法表决通过。
数量下限 · 「不少于十日」
-/
def check_a369c3f6ba6e_16 := floorMet 10
theorem rule_a369c3f6ba6e_16 (actual : Nat) : check_a369c3f6ba6e_16 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a369c3f6ba6e_16 9, check_a369c3f6ba6e_16 10, check_a369c3f6ba6e_16 11) = (false, true, true) := by decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文
第十八条　违反本条例第十四条规定，毁坏耕地种植条件的，由县级以上土地行政主管部门责令限期恢复种植条件，逾期不恢复的，处以所毁耕地开垦费一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_f3076c6bc4a3_18 := scaledBand 1 2
theorem rule_f3076c6bc4a3_18 (base paid : Nat) :
    check_f3076c6bc4a3_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f3076c6bc4a3_18 101 100, check_f3076c6bc4a3_18 101 101, check_f3076c6bc4a3_18 101 202, check_f3076c6bc4a3_18 101 203, check_f3076c6bc4a3_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第十七条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对其排放的工业废气和有毒有害大气污染物进行监测，并保存原始监测记录。其中，实行排污许可重点管理的企业事业单位和其他生产经营者应当按照国家和省有关规定安装、使用大气污染物排放自动监测设备，并与生态环境主管部门的监控设备联网。监测数据的保存时间不得少于五年。
不具备监测能力的排污单位，应当委托有资质的监测机构进行监测。监测机构发现监测数据超过国家和省规定的大气污染物排放标准的，应当及时报告所在地生态环境主管部门。
排污单位和监测机构对监测数据的真实性、准确性和完整性负责。生态环境主管部门应当加强对大气污染物排放监测活动的监督和管理。
数量下限 · 「不得少于五年」
-/
def check_54f0da2e9810_17 := floorMet 5
theorem rule_54f0da2e9810_17 (actual : Nat) : check_54f0da2e9810_17 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_54f0da2e9810_17 4, check_54f0da2e9810_17 5, check_54f0da2e9810_17 6) = (false, true, true) := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第二十三条　失业人员领取失业保险金的期限，根据本人及其失业前所在单位累计缴纳失业保险费的时间确定：
（一）累计缴费时间不满一年的，不领取失业保险金；
（二）累计缴费时间一年以上不足五年的，每满六个月领取一个月失业保险金，余数满三个月不满六个月的，按照六个月计算；
（三）累计缴费时间五年以上的部分，每满八个月领取一个月失业保险金，余数满四个月不满八个月的，按照八个月计算；但是,领取失业保险金的期限最长不超过二十四个月。
数量上限 · 「不超过二十四个月」
-/
def check_42b2993ab379_23 := ceilingMet 24
theorem rule_42b2993ab379_23 (actual : Nat) : check_42b2993ab379_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_42b2993ab379_23 23, check_42b2993ab379_23 24, check_42b2993ab379_23 25) = (true, true, false) := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第四十一条　不符合享受条件而享受的失业保险待遇，由经办机构责令退还。
以欺诈、伪造证明材料或者其他手段骗取失业保险待遇的，由人力资源社会保障部门责令退回骗取的失业保险待遇，处骗取失业保险金二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_42b2993ab379_41 := scaledBand 2 5
theorem rule_42b2993ab379_41 (base paid : Nat) :
    check_42b2993ab379_41 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_42b2993ab379_41 101 201, check_42b2993ab379_41 101 202, check_42b2993ab379_41 101 505, check_42b2993ab379_41 101 506, check_42b2993ab379_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文
第十条　地方各级人民代表大会的代表选举中，妇女候选人的比例一般不低于百分之三十，并采取措施逐步提高妇女代表的比例。县级以上人民代表大会常务委员会组成人员的选举中，应当有适当数量的妇女候选人。
比例下限 · 「不低于百分之三十」
-/
def check_a5c2b52a8d2a_10 := fractionMin 30 100
theorem rule_a5c2b52a8d2a_10 (total part : Nat) :
    check_a5c2b52a8d2a_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_a5c2b52a8d2a_10 100 29, check_a5c2b52a8d2a_10 100 30, check_a5c2b52a8d2a_10 100 31, check_a5c2b52a8d2a_10 0 0, check_a5c2b52a8d2a_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第二条　本条例所称学前教育，是指幼儿园对三周岁以上学龄前儿童实施的保育和教育。
对不满三周岁婴幼儿开展早期教育，以及对幼儿园以外其他学前教育机构的管理，按照国家和省有关规定执行。
未满周岁 · 「不满三周岁」
-/
def check_0c1cdcfae74b_2 := younger 3
theorem rule_0c1cdcfae74b_2 (actual : Nat) : check_0c1cdcfae74b_2 actual = true ↔ 0 < 3 - actual :=
  younger_gap 3 actual
example : (check_0c1cdcfae74b_2 2, check_0c1cdcfae74b_2 3, check_0c1cdcfae74b_2 4) = (true, false, false) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第三十九条　县级以上人民政府应当保障学前教育经费，将学前教育经费纳入财政预算，新增教育经费应当向学前教育倾斜。县级财政性学前教育经费占同级财政性教育经费的比例不低于百分之五。
县（市、区）人民政府应当制定幼儿园生均经费标准、生均公用经费标准、公办幼儿园生均财政拨款标准。残疾学龄前儿童生均经费标准应当高于幼儿园生均经费标准。幼儿园生均经费、生均公用经费和公办幼儿园生均财政拨款的最低标准，由省财政部门会同省教育行政部门制定。
比例下限 · 「不低于百分之五」
-/
def check_0c1cdcfae74b_39 := fractionMin 5 100
theorem rule_0c1cdcfae74b_39 (total part : Nat) :
    check_0c1cdcfae74b_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_0c1cdcfae74b_39 100 4, check_0c1cdcfae74b_39 100 5, check_0c1cdcfae74b_39 100 6, check_0c1cdcfae74b_39 0 0, check_0c1cdcfae74b_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第十五条　宗教活动场所应当在有关宗教团体的指导下成立管理组织，实行民主管理。管理组织由宗教活动场所宗教教职人员或者符合该宗教规定的主持宗教活动的其他人员和所在地信仰宗教的公民代表等组成。
宗教活动场所管理组织成员，由该场所的宗教教职人员和信仰宗教的公民民主协商推选产生，并报该场所的登记管理机关备案。宗教活动场所管理组织每届任期不超过五年。管理组织成员未按规定履行职责，造成不良后果的，应当按照规定程序进行调整。
管理组织应当根据国家和省有关规定建立健全管理制度，处理宗教活动场所日常事务，加强财产和财务管理，维护宗教活动场所正常秩序和安全。
数量上限 · 「不超过五年」
-/
def check_438661073c0e_15 := ceilingMet 5
theorem rule_438661073c0e_15 (actual : Nat) : check_438661073c0e_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_438661073c0e_15 4, check_438661073c0e_15 5, check_438661073c0e_15 6) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文
第三十一条　违反本办法第十七条规定，兼顾人民防空需要的地下工程竣工后未将验收文件报人民防空主管部门备案的，由县级以上人民防空主管部门责令限期改正，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_c32c259efb03_31 := ceilingMet 500000
theorem rule_c32c259efb03_31 (actual : Nat) : check_c32c259efb03_31 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_c32c259efb03_31 499999, check_c32c259efb03_31 500000, check_c32c259efb03_31 500001) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文
第十七条　任何单位和个人不得侵占、破坏公共体育设施，不得擅自改变公共体育设施的使用性质。
因举办公益性活动或者文化活动等特殊情况需要临时占用公共体育设施的，应当与公共体育设施的管理单位协商一致，并签订租赁合同。占用时间一般不得超过十日，期满后应当及时恢复活动场地的原有功能。所获收入专项用于公共体育设施的维护和管理。
因实施城市规划确需改变公共体育设施使用性质或者拆除公共体育设施的，应当按照国家和省有关规定，以不低于原有规模和标准，先行择地新建偿还，原则上应当在同类地段安置。
数量上限 · 「不得超过十日」
-/
def check_f0cabe18ee21_17 := ceilingMet 10
theorem rule_f0cabe18ee21_17 (actual : Nat) : check_f0cabe18ee21_17 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_f0cabe18ee21_17 9, check_f0cabe18ee21_17 10, check_f0cabe18ee21_17 11) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文
第十九条　代表中心组、代表小组应当推选召集人，负责主持和协调代表开展活动。
代表中心组活动一般每年不少于两次，代表小组活动一般每年不少于三次。
县级以上的地方各级人民代表大会代表，可以参加下级人民代表大会的代表中心组、代表小组活动。
数量下限 · 「不少于两次」
-/
def check_476f77a6b93b_19 := floorMet 2
theorem rule_476f77a6b93b_19 (actual : Nat) : check_476f77a6b93b_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_476f77a6b93b_19 1, check_476f77a6b93b_19 2, check_476f77a6b93b_19 3) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文
第三十五条　代表参加由人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会主席团安排的代表活动，代表所在单位应当给予时间保障，并提供便利条件。在本级人民代表大会闭会期间，代表执行代表职务所占用的工作时间，县级以上的地方各级人民代表大会代表一般每年不少于十五日，乡、民族乡、镇的人民代表大会代表一般每年不少于七日。
代表按照前款规定执行代表职务，其所在单位应当按照正常出勤对待，享受所在单位的工资和其他待遇。
无固定工资收入的代表执行代表职务，根据实际情况由本级财政给予适当补贴。
数量下限 · 「不少于十五日」
-/
def check_476f77a6b93b_35 := floorMet 15
theorem rule_476f77a6b93b_35 (actual : Nat) : check_476f77a6b93b_35 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_476f77a6b93b_35 14, check_476f77a6b93b_35 15, check_476f77a6b93b_35 16) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第十三条　采取招标、拍卖、公开协商等方式承包农村土地的，发包方应当拟订承包方案，并在本集体经济组织内公示，公示时间不得少于十五日。承包方案应当明确承包土地的名称、坐落、面积、用途、承包形式、承包期限以及其他应当注明的事项。招标、拍卖程序参照有关法律、法规规定执行。
以公开协商方式承包农村土地的，其承包底价及支付方式应当经本集体经济组织成员会议（村民会议）或者成员代表会议（村民代表会议）三分之二以上成员同意。
采取招标、拍卖、公开协商等方式承包农村土地的，在同等条件下，本集体经济组织成员享有优先承包权。
数量下限 · 「不得少于十五日」
-/
def check_368ae3638870_13 := floorMet 15
theorem rule_368ae3638870_13 (actual : Nat) : check_368ae3638870_13 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_368ae3638870_13 14, check_368ae3638870_13 15, check_368ae3638870_13 16) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第十七条　承包期内，发包方不得调整承包地。
承包期内，因自然灾害严重毁损承包地，国家和省重点建设项目征收、征用村集体土地面积较大，落实国家移民政策等特殊情形对个别农户之间承包的耕地需要适当调整的，必须经本集体经济组织成员会议（村民会议）或者成员代表会议（村民代表会议）三分之二以上成员同意，并报乡（镇）人民政府和县级人民政府农业行政主管部门批准。
比例下限 · 「三分之二以上」
-/
def check_368ae3638870_17 := fractionMin 2 3
theorem rule_368ae3638870_17 (total part : Nat) :
    check_368ae3638870_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_368ae3638870_17 3 1, check_368ae3638870_17 3 2, check_368ae3638870_17 3 3, check_368ae3638870_17 0 0, check_368ae3638870_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第二十三条　土地承包经营权采取转包、出租、互换、转让或者其他方式流转的，当事人应当依法签订书面合同。承包方将土地交由他人代耕不超过一年的，可以不签订书面合同。
土地承包经营权流转的期限不得超过承包期的剩余期限。
数量上限 · 「不超过一年」
-/
def check_368ae3638870_23 := ceilingMet 1
theorem rule_368ae3638870_23 (actual : Nat) : check_368ae3638870_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_368ae3638870_23 0, check_368ae3638870_23 1, check_368ae3638870_23 2) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文
第三十三条　基层工会兼职主席、副主席、委员占用生产或者工作时间从事工会工作，每月不超过三个工作日，可以累计使用；如遇特殊情况，需要增加工作日的，应当事先与单位协商，单位应当予以支持。工会的劳动保障法律监督员、劳动保护监督检查员、劳动争议调解员、平等协商代表依法履行职责时，经工会与单位协商，可以不受三个工作日的限制。
上述人员依法履行职责期间，工资照发，其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_685ed0246023_33 := ceilingMet 3
theorem rule_685ed0246023_33 (actual : Nat) : check_685ed0246023_33 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_685ed0246023_33 2, check_685ed0246023_33 3, check_685ed0246023_33 4) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文
第十八条　慈善组织开展慈善活动，应当依照法律、法规、规章和章程的规定，按照募捐方案或者捐赠协议使用捐赠财产。
慈善组织确需变更募捐方案规定的捐赠财产用途的，应当在变更用途决定作出后、捐赠财产使用前报办理其登记的民政部门备案。
慈善组织确需变更捐赠协议约定的捐赠财产用途的，应当事先征得捐赠人的同意；确实无法联系到捐赠人的，应当将确需改变捐赠财产用途等信息予以公告，公告时间不得少于六十日，公告期限届满仍无法联系到的，视为捐赠人同意。
数量下限 · 「不得少于六十日」
-/
def check_1d33ab4920b9_18 := floorMet 60
theorem rule_1d33ab4920b9_18 (actual : Nat) : check_1d33ab4920b9_18 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_1d33ab4920b9_18 59, check_1d33ab4920b9_18 60, check_1d33ab4920b9_18 61) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第十二条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民，需要讨论决定的事项应当同时公开征求村民的意见。
提前量 · 「提前十日」
-/
def check_d911870738d1_12 := leadDifference 10
theorem rule_d911870738d1_12 (actual : Nat) : check_d911870738d1_12 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_d911870738d1_12 9, check_d911870738d1_12 10, check_d911870738d1_12 11) = (-1, 0, 1) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第十三条　召开村民会议，应当有本村十八周岁以上村民的过半数或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，根据需要可以邀请村法律顾问以及驻本村的企业、事业单位和群众组织派代表列席。
比例下限 · 「三分之二以上」
-/
def check_d911870738d1_13 := fractionMin 2 3
theorem rule_d911870738d1_13 (total part : Nat) :
    check_d911870738d1_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_d911870738d1_13 3 1, check_d911870738d1_13 3 2, check_d911870738d1_13 3 3, check_d911870738d1_13 0 0, check_d911870738d1_13 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第十八条　人数在三百人以上或者居住分散的村，可以设立村民代表会议，讨论决定村民会议授权的事项。
村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
人数不足五百人的村，村民代表人数不少于三十人；人数在五百人以上不足一千人的村，村民代表人数不少于四十人；人数在一千人以上的村，村民代表人数不少于五十人。
数量下限 · 「不少于三十人」
-/
def check_d911870738d1_18 := floorMet 30
theorem rule_d911870738d1_18 (actual : Nat) : check_d911870738d1_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d911870738d1_18 29, check_d911870738d1_18 30, check_d911870738d1_18 31) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第二十条　村民代表按若干户推选一人，或者由各村民小组推选若干人。推选村民代表应当由推选单位有选举权的半数以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生。同户不得产生二名以上村民代表。
推选村民代表应当通过单列名额等形式保障妇女村民代表的当选。
村民代表的任期与村民委员会的任期相同。村民代表可以连选连任。
比例下限 · 「半数以上」
-/
def check_d911870738d1_20 := fractionMin 1 2
theorem rule_d911870738d1_20 (total part : Nat) :
    check_d911870738d1_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_d911870738d1_20 2 0, check_d911870738d1_20 2 1, check_d911870738d1_20 2 2, check_d911870738d1_20 0 0, check_d911870738d1_20 2 3) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第二十二条　村民代表丧失行为能力或者被判处刑罚的，其职务自行终止。
村民代表严重违反村民自治章程、村规民约，或者连续三次无正当理由不参加村民代表会议的，可以由原推选单位终止其资格。
村民代表书面向村民委员会提出不再担任村民代表要求的，经原推选单位同意，可以不再担任村民代表。
原推选单位三分之一以上有选举权的村民或者户的代表书面联名，可以向村民委员会提出取消本推选单位产生的村民代表的资格。村民委员会在接到提出取消资格要求的三十日内，应当召集原推选单位有选举权的半数以上村民或者三分之二以上的户的代表进行表决。表决应当经到会人数的过半数通过。
村民代表出缺的，由原推选单位决定是否进行补选。
村民代表的变动情况由村民委员会于五日内向村民公告。
比例下限 · 「半数以上」
-/
def check_d911870738d1_22 := fractionMin 1 2
theorem rule_d911870738d1_22 (total part : Nat) :
    check_d911870738d1_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_d911870738d1_22 2 0, check_d911870738d1_22 2 1, check_d911870738d1_22 2 2, check_d911870738d1_22 0 0, check_d911870738d1_22 2 3) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第二十三条　村民代表会议由村民委员会召集。村民代表会议每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。村民委员会可以根据需要召集村民代表会议。
召开村民代表会议，村民委员会应当提前三日将需要讨论的事项告知村民代表会议组成人员，重要事项应当提供相关材料，并征询村法律顾问意见。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意，且不得与村民会议所作的决定相抵触。
提前量 · 「提前三日」
-/
def check_d911870738d1_23 := leadDifference 3
theorem rule_d911870738d1_23 (actual : Nat) : check_d911870738d1_23 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d911870738d1_23 2, check_d911870738d1_23 3, check_d911870738d1_23 4) = (-1, 0, 1) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第二十五条　村民委员会可以根据村民居住状况、集体土地权属关系等分设若干村民小组。
村民小组组长由村民小组会议在本小组村民代表中推选产生。村民小组组长任期与村民委员会任期相同，可以连选连任。
村民小组会议由本村民小组十八周岁以上的村民或者户的代表组成。
村民小组组长的更换由村民委员会主持，经本村民小组会议过半数通过。
过半数 · 「过半数」
-/
def check_d911870738d1_25 := moreThanHalf
theorem rule_d911870738d1_25 (total yes : Nat) :
    check_d911870738d1_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d911870738d1_25 6 3, check_d911870738d1_25 6 4, check_d911870738d1_25 5 3, check_d911870738d1_25 5 6, check_d911870738d1_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第二十六条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_d911870738d1_26 := moreThanHalf
theorem rule_d911870738d1_26 (total yes : Nat) :
    check_d911870738d1_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d911870738d1_26 6 3, check_d911870738d1_26 6 4, check_d911870738d1_26 5 3, check_d911870738d1_26 5 6, check_d911870738d1_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第十五条　修理、加工业经营者应当事先告知消费者修理、加工所需要的零部件、材料、期限、费用等真实情况，经消费者同意后，再进行修理、加工，并保证修理、加工质量。
经营者不得偷换零部件或者更换不需要更换的零部件，不得使用不符合质量标准或者与约定不相符的零部件或者材料，不得偷工减料或者谎报用工用料。
经营者对修理的部位应当予以包修，包修期不得少于三十日，自商品修复后交付消费者之日起计算。
数量下限 · 「不得少于三十日」
-/
def check_6e24f15f4f76_15 := floorMet 30
theorem rule_6e24f15f4f76_15 (actual : Nat) : check_6e24f15f4f76_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e24f15f4f76_15 29, check_6e24f15f4f76_15 30, check_6e24f15f4f76_15 31) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第十九条　商品房因勘察、设计、施工原因，在设计使用期限内发生地基下沉、房屋倾斜、承重的柱墙梁板等构件结构开裂变形等问题,超出工程建设强制性标准规定的安全限值，无法维修或者一次维修后仍超出安全限值的，消费者有权要求退房，并要求依法赔偿损失。
商品房的屋面防水工程、有防水要求的厨房、卫生间、地下室和外墙面的防渗漏保修期限不得低于八年，保修期限自商品房交付消费者之日起计算。商品房因勘察、设计、施工原因，在保修期限内发生渗漏的，经营者应当自与消费者就维修方案达成一致之日起六个月内予以修复，并依法赔偿损失；同一区位的渗漏，经营者自与消费者就维修方案达成一致之日起六个月内未予修复的，消费者有权要求退房或者自行委托维修单位进行维修，维修费用由经营者承担。保修期限内的维修费用（包括公共部位的维修费用）由经营者承担。
根据本条第一款、第二款规定退房的，遇价格下降时，按原价格退还房款；遇价格上涨时，按同类地段同类商品房标准的新价格退还房款。
数量下限 · 「不得低于八年」
-/
def check_6e24f15f4f76_19 := floorMet 8
theorem rule_6e24f15f4f76_19 (actual : Nat) : check_6e24f15f4f76_19 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_6e24f15f4f76_19 7, check_6e24f15f4f76_19 8, check_6e24f15f4f76_19 9) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第二十条　房地产经营者销售全装修商品房的，应当在合同中明确所用主要装修材料的名称、品牌、规格、型号、等级和施工质量标准等内容；提供室内设施设备的，应当明确提供的设施设备的名称、品牌、规格、型号、等级和安装标准等内容。
全装修商品房交付时，经营者应当提供项目竣工验收时委托第三方专业检测机构出具的空气质量检测合格报告、电气网络管线和给排水管道等隐蔽工程的设计施工资料。埋设在墙体、地面内的电气网络管线和给排水管道等隐蔽工程的保修期限不得低于八年，自全装修商品房交付消费者之日起计算。
房地产经营者预售全装修商品房的，应当提供交付样板房。交付样板房的保留时间，自全装修商品房交付消费者之日起不少于六个月，或者自建设项目竣工验收合格之日起不少于两年。全装修商品房的展示样板房、模型、展示板以及广告对于合同订立有重大影响的，应当作为房屋装修质量的交付标准。
数量下限 · 「不得低于八年」
-/
def check_6e24f15f4f76_20 := floorMet 8
theorem rule_6e24f15f4f76_20 (actual : Nat) : check_6e24f15f4f76_20 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_6e24f15f4f76_20 7, check_6e24f15f4f76_20 8, check_6e24f15f4f76_20 9) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第二十一条　住宅装修经营者应当与消费者订立书面合同，明确施工期限、施工质量、施工费用、质量保证方式、违约责任等内容；由经营者提供装修材料的，应当书面约定材料的名称、品牌、规格、型号、等级和价格等。
埋设在墙体、地面内的电气网络管线和给排水管道等隐蔽工程的保修期限不得低于八年，其他装修部位的保修期限不得低于两年，自装修工程竣工验收合格之日起计算。
数量下限 · 「不得低于八年」
-/
def check_6e24f15f4f76_21 := floorMet 8
theorem rule_6e24f15f4f76_21 (actual : Nat) : check_6e24f15f4f76_21 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_6e24f15f4f76_21 7, check_6e24f15f4f76_21 8, check_6e24f15f4f76_21 9) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第九条　机动车有下列情形之一的，机动车所有人可以向当地公安机关交通管理部门申领临时行驶车号牌：
（一）因办理注册登记需要临时上道路行驶的；
（二）因办理转移登记需要临时上道路行驶的；
（三）补领机动车号牌期间需要上道路行驶的。
按前款第（一）项规定申领临时行驶车号牌的，应当提供机动车所有人身份证明、车辆来历证明、整车出厂合格证明或者进口机动车进口凭证、第三者责任强制保险凭证。
核发临时行驶车号牌时应当载明机动车所有人、机动车厂牌型号、车辆识别代号（车架号码）、发动机号码、行驶区域、发证机关、发牌日期和有效期等内容，临时行驶车号牌有效期最长不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_8466f6c8c5a3_9 := ceilingMet 30
theorem rule_8466f6c8c5a3_9 (actual : Nat) : check_8466f6c8c5a3_9 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_8466f6c8c5a3_9 29, check_8466f6c8c5a3_9 30, check_8466f6c8c5a3_9 31) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第十条　机动车销售前确需临时上道路行驶的，机动车所有人可以向当地公安机关交通管理部门申领临时移动证。持临时移动证上道路行驶的机动车，不得载货或者载客。
申领临时移动证应当提供机动车所有人身份证明、整车出厂合格证明或者进口机动车进口凭证。
核发临时移动证时应当载明机动车所有人、机动车厂牌型号、车辆识别代号（车架号码）、发动机号码、行驶路线、发证机关、发证日期和有效期等内容，临时移动证有效期最长不超过三日。
数量上限 · 「不超过三日」
-/
def check_8466f6c8c5a3_10 := ceilingMet 3
theorem rule_8466f6c8c5a3_10 (actual : Nat) : check_8466f6c8c5a3_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8466f6c8c5a3_10 2, check_8466f6c8c5a3_10 3, check_8466f6c8c5a3_10 4) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第五十条　非机动车驾驶人应当遵守下列规定：
（一）保持非机动车的制动器、车铃和夜间反光装置完好；
（二）电动自行车、残疾人机动轮椅车转弯时，应当提前开启转向灯；
（三）不得牵引动物；
（四）驾驶自行车、电动自行车时不得以手持方式使用电话；
（五）驾驶自行车、电动自行车遇行人横过道路时，应当减速避让；
（六）自行车、电动自行车限载一名十二周岁以下未成年人，十二周岁以上十六周岁以下的未成年人驾驶自行车不得载人；
（七）人力客运三轮车载人不得超过两人，但允许增载一名十二周岁以下未成年人，人力货运三轮车不得载人；
（八）残疾人机动轮椅车不得载人，但二级以上残疾人驾驶残疾人机动轮椅车可以搭乘一名陪护人员；残疾人机动轮椅车附载货物时，质量不得超过二十千克。
数量上限 · 「不得超过两人」
-/
def check_8466f6c8c5a3_50 := ceilingMet 2
theorem rule_8466f6c8c5a3_50 (actual : Nat) : check_8466f6c8c5a3_50 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8466f6c8c5a3_50 1, check_8466f6c8c5a3_50 2, check_8466f6c8c5a3_50 3) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第五十八条　因交通事故当事人处于抢救或者昏迷状态等特殊原因，无法收集当事人证据且无其他证据证明交通事故事实时，经上一级公安机关交通管理部门批准，交通事故认定的时限可中止计算，但中止的时间最长不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_8466f6c8c5a3_58 := ceilingMet 30
theorem rule_8466f6c8c5a3_58 (actual : Nat) : check_8466f6c8c5a3_58 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_8466f6c8c5a3_58 29, check_8466f6c8c5a3_58 30, check_8466f6c8c5a3_58 31) = (true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第五十九条　本省依法实行机动车第三者责任强制保险制度。
机动车发生交通事故造成人身伤亡、财产损失的，由保险公司在相应的第三者责任强制保险责任限额范围内先行赔偿；机动车未参加第三者责任强制保险的，由机动车所有人或者管理人在相当于相应的强制保险责任限额范围内予以赔偿。
机动车发生交通事故造成人身伤亡、财产损失，超过第三者强制保险责任限额部分，属于机动车与机动车之间发生交通事故的，按照各自过错的比例承担赔偿责任；属于机动车与非机动车、行人之间发生交通事故，非机动车驾驶人、行人没有过错的，由机动车一方承担赔偿责任；有证据证明非机动车驾驶人、行人有过错的，根据过错程度适当减轻机动车一方的赔偿责任；机动车一方没有过错的，承担不超过百分之十的赔偿责任。
非机动车驾驶人、行人与处于静止状态的机动车发生交通事故造成损失、机动车一方无事故责任，或者非机动车驾驶人、行人故意碰撞机动车的，机动车一方不承担赔偿责任。
比例上限 · 「不超过百分之十」
-/
def check_8466f6c8c5a3_59 := fractionMax 10 100
theorem rule_8466f6c8c5a3_59 (total part : Nat) :
    check_8466f6c8c5a3_59 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_8466f6c8c5a3_59 100 9, check_8466f6c8c5a3_59 100 10, check_8466f6c8c5a3_59 100 11, check_8466f6c8c5a3_59 0 0, check_8466f6c8c5a3_59 100 101) =
    (true, true, false, false, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第六十八条　公安机关交通管理部门及其交通警察应当依照规定程序执法执勤。调查交通事故或者适用一般程序处理道路交通安全违法行为时，交通警察不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_8466f6c8c5a3_68 := floorMet 2
theorem rule_8466f6c8c5a3_68 (actual : Nat) : check_8466f6c8c5a3_68 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8466f6c8c5a3_68 1, check_8466f6c8c5a3_68 2, check_8466f6c8c5a3_68 3) = (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第六十九条　公安机关交通管理部门依法实施罚款的行政处罚，应当依据有关法律、法规的规定，实行罚款决定与罚款收缴分离。有下列情形之一的，可以当场收缴罚款：
（一）被处五十元以下罚款，被处罚人对罚款无异议的；
（二）在边远、水上等交通不便地区，被处罚人向指定银行缴纳罚款确有困难，经被处罚人提出的；
（三）被处罚人在当地没有固定住所，不当场收缴事后难以执行的。
本省注册登记的机动车辆，其驾驶人可以在违法行为地或者机动车号牌核发地的指定地点缴纳罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_8466f6c8c5a3_69 := ceilingMet 5000
theorem rule_8466f6c8c5a3_69 (actual : Nat) : check_8466f6c8c5a3_69 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_8466f6c8c5a3_69 4999, check_8466f6c8c5a3_69 5000, check_8466f6c8c5a3_69 5001) = (true, true, false) := by decide

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文
第五十四条　法定劳动年龄内的家庭成员均处于失业状况的家庭，可以向公共就业服务机构提出就业援助申请，经确认属实的，公共就业服务机构应当为该家庭中具有就业意愿和就业能力的至少一名成员提供适当的就业岗位。
数量下限 · 「至少一名」
-/
def check_14fe127ce9b8_54 := floorMet 1
theorem rule_14fe127ce9b8_54 (actual : Nat) : check_14fe127ce9b8_54 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_14fe127ce9b8_54 0, check_14fe127ce9b8_54 1, check_14fe127ce9b8_54 2) = (false, true, true) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文
第三十五条　未参加工伤保险的因工死亡职工，其供养亲属按照规定应当享受的工伤保险待遇，由用人单位按月或者一次性支付。
一次性支付工伤保险待遇的，以初次核定的供养亲属抚恤金为基数，按照下列期限核发：供养亲属未满十八周岁的，计算到十八周岁；供养亲属无劳动能力又无其他生活来源的按照二十周年计算，但超过六十周岁的，年龄每增加一周岁减少一年，七十五周岁以上的按照五年计算。
因工死亡职工供养亲属按月领取工伤保险待遇后，要求变更为一次性领取的，其待遇额度为一次性待遇总额扣除已经领取的供养亲属抚恤金后的余额。
未满周岁 · 「未满十八周岁」
-/
def check_01e6c2befb13_35 := younger 18
theorem rule_01e6c2befb13_35 (actual : Nat) : check_01e6c2befb13_35 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_01e6c2befb13_35 17, check_01e6c2befb13_35 18, check_01e6c2befb13_35 19) = (true, false, false) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第十六条　广告经营者、广告发布者应当就每单广告业务的广告样稿、广告证明文件、广告合同、发票等建立档案，保存期限不得少于两年。广告业务档案保存期限的起算时间按照下列方式确定：
（一）广告设计、制作或者代理设计、制作业务档案的保存期限，自广告交付委托方之日起算；
（二）广告发布或者代理发布业务档案的保存期限，自广告发布结束之日起算。
数量下限 · 「不得少于两年」
-/
def check_f88a3c505d39_16 := floorMet 2
theorem rule_f88a3c505d39_16 (actual : Nat) : check_f88a3c505d39_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f88a3c505d39_16 1, check_f88a3c505d39_16 2, check_f88a3c505d39_16 3) = (false, true, true) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第三十七条　违反本条例第二十一条第三款规定，互联网广告发布者明知或者应知所发布广告的链接页面存在违法广告，未采取措施予以制止的，由市场监督管理部门责令改正，没收违法所得，并处十万元以下罚款；情节严重的，暂停其广告发布业务。
罚款上限 · 「十万元以下罚款」
-/
def check_f88a3c505d39_37 := ceilingMet 10000000
theorem rule_f88a3c505d39_37 (actual : Nat) : check_f88a3c505d39_37 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f88a3c505d39_37 9999999, check_f88a3c505d39_37 10000000, check_f88a3c505d39_37 10000001) = (true, true, false) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第三十九条　违反本条例第二十三条规定，以公益广告名义变相发布商业广告的，由市场监督管理部门责令改正，对广告发布者处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_f88a3c505d39_39 := ceilingMet 10000000
theorem rule_f88a3c505d39_39 (actual : Nat) : check_f88a3c505d39_39 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f88a3c505d39_39 9999999, check_f88a3c505d39_39 10000000, check_f88a3c505d39_39 10000001) = (true, true, false) := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第三十七条　违反本条例第十一条第二款、第三款、第四款规定的，由县级以上人民政府广播电视主管部门予以取缔，没收违法所得，没收其播映设备，并处以投资总额一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_572cf33c114c_37 := scaledBand 1 2
theorem rule_572cf33c114c_37 (base paid : Nat) :
    check_572cf33c114c_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_572cf33c114c_37 101 100, check_572cf33c114c_37 101 101, check_572cf33c114c_37 101 202, check_572cf33c114c_37 101 203, check_572cf33c114c_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第三十九条　违反本条例第二十一条第一款规定的，由县级以上人民政府广播电视主管部门责令其改正，并可以予以通报批评，处以二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_572cf33c114c_39 := ceilingMet 2000000
theorem rule_572cf33c114c_39 (actual : Nat) : check_572cf33c114c_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_572cf33c114c_39 1999999, check_572cf33c114c_39 2000000, check_572cf33c114c_39 2000001) = (true, true, false) := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文
第四十二条　有下列行为之一的，由县级以上建设行政主管部门责令限期改正，没收违法所得，可以并处该项业务收费总额一倍以上二倍以下的罚款；情节严重的，可以按管理权限降低其资质等级或吊销其资质证书：
（一）无资质证书从事建筑业中介服务业务的；
（二）建筑业中介服务机构超越批准的资质等级从事中介服务业务的；
（三）建筑业中介服务机构转让资质证书的；
（四）建筑业中介服务机构出具虚假报告的。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_f1f575bc8621_42 := scaledBand 1 2
theorem rule_f1f575bc8621_42 (base paid : Nat) :
    check_f1f575bc8621_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f1f575bc8621_42 101 100, check_f1f575bc8621_42 101 101, check_f1f575bc8621_42 101 202, check_f1f575bc8621_42 101 203, check_f1f575bc8621_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第二十四条　违反本条例第六条第二款规定，无资质证书或者超越核准的资质等级承接监理业务的，由县级以上建设行政主管部门或者会同有关部门责令限期改正，没收违法所得，可以并处该项监理业务收费总额一倍以上二倍以下的罚款；情节严重的，由有关部门按照规定权限责令停业整顿、降低资质等级或者吊销资质证书。
监理单位转让、出借资质证书或者以其他方式允许他人以本单位的名义承接监理业务的，按照有关规定予以处理。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_7de2d199d388_24 := scaledBand 1 2
theorem rule_7de2d199d388_24 (base paid : Nat) :
    check_7de2d199d388_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_7de2d199d388_24 101 100, check_7de2d199d388_24 101 101, check_7de2d199d388_24 101 202, check_7de2d199d388_24 101 203, check_7de2d199d388_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第三十条　违反本条例第十七条规定的，由县级以上建设行政主管部门或者会同有关部门责令监理单位限期改正；情节严重的，可以并处该项监理业务收费总额一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_7de2d199d388_30 := scaledBand 1 2
theorem rule_7de2d199d388_30 (base paid : Nat) :
    check_7de2d199d388_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_7de2d199d388_30 101 100, check_7de2d199d388_30 101 101, check_7de2d199d388_30 101 202, check_7de2d199d388_30 101 203, check_7de2d199d388_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第十二条　快递专用电动三轮车应当由快递经营企业向公安机关交通管理部门申请登记，并由列入国家公告管理的三轮摩托车生产企业生产。
选择生产快递专用电动三轮车的企业，应当事先制定快递专用电动三轮车的企业标准并依法向社会公开，其企业标准应当明确承诺符合下列规定条件：
（一）采用统一规范的封闭厢体，整车总长度不超过三米，总宽度不超过一米，从地面起总高度不超过一点六米；
（二）设计最高时速不超过二十公里，车辆电机驱动系统配备差速装置；
（三）整车整备质量不超过三百五十公斤，载货质量不超过两百公斤；
（四）喷刷快递专用电动三轮车通用标识，并安装可以与信息管理系统关联的实时定位监控装置；
（五）符合快递专用电动三轮车行业标准其他事项的规定。
数量上限 · 「不超过三米」
-/
def check_8621638f3179_12 := ceilingMet 3
theorem rule_8621638f3179_12 (actual : Nat) : check_8621638f3179_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8621638f3179_12 2, check_8621638f3179_12 3, check_8621638f3179_12 4) = (true, true, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第三十三条　收件人所在物业管理区域禁止上门投递，并且快件收派人员和收件人无法达成以其他方式送达的约定的，快递经营企业可以根据寄件人的要求对快件予以处理。
收件人不在约定的收件地址，快件收派人员通过电话方式无法联系收件人，向收件人发送间隔时间不少于八小时的两次派件信息，并且自第二次发送派件信息后二十四小时内未得到回复的，快递经营企业可以根据寄件人的要求对快件予以处理。
快件收派人员不得将快件放置在无人保管的地方；确应收件人或者寄件人要求，将快件放置在无人保管地方后遗失或者损毁的，快件收派人员不承担赔偿责任。
数量下限 · 「不少于八小时」
-/
def check_8621638f3179_33 := floorMet 8
theorem rule_8621638f3179_33 (actual : Nat) : check_8621638f3179_33 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_8621638f3179_33 7, check_8621638f3179_33 8, check_8621638f3179_33 9) = (false, true, true) := by decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文
第二十五条　在技术交易活动中，提供虚假技术和技术信息的，由市场监督管理部门没收违法所得，并可处以违法所得一倍以上五倍以下的罚款，给当事人造成损失的，依法承担民事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_ab5d506e1e08_25 := scaledBand 1 5
theorem rule_ab5d506e1e08_25 (base paid : Nat) :
    check_ab5d506e1e08_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ab5d506e1e08_25 101 100, check_ab5d506e1e08_25 101 101, check_ab5d506e1e08_25 101 505, check_ab5d506e1e08_25 101 506, check_ab5d506e1e08_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第四十七条　利用文物保护单位进行电影、电视和其他音像制品拍摄的，拍摄单位应当按照下列权限划分，提前十日向有审批权的文物行政部门提出申请，经依法批准后方可拍摄：
（一）利用全国重点文物保护单位、省级文物保护单位进行拍摄的，由省文物行政部门审批；
（二）利用市级文物保护单位进行拍摄的，由设区的市人民政府文物行政部门审批；
（三）利用县级文物保护单位进行拍摄的，由县级人民政府文物行政部门审批。
拍摄馆藏珍贵文物的，应当按照国家有关规定报经批准。
拍摄单位应当采取必要的措施确保文物安全，并按照国家有关规定支付相关费用。
提前量 · 「提前十日」
-/
def check_50e39c7537f2_47 := leadDifference 10
theorem rule_50e39c7537f2_47 (actual : Nat) : check_50e39c7537f2_47 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_50e39c7537f2_47 9, check_50e39c7537f2_47 10, check_50e39c7537f2_47 11) = (-1, 0, 1) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第二条　本条例适用于绍兴市行政区域内曹娥江流域水环境保护工作。
本条例所称曹娥江流域，是指曹娥江干流和支流汇集、流经的新昌县、嵊州市、上虞区、柯桥区和越城区范围内的区域。
镜岭大桥以下的澄潭江及其堤岸每侧一般不少于五十米、嵊州市南津桥到曹娥江大闸的曹娥江干流及其堤岸每侧一般不少于一百米的区域，为曹娥江流域水环境重点保护区。具体范围由绍兴市人民政府划定，并向社会公布。
数量下限 · 「不少于五十米」
-/
def check_cd402b52b1fa_2 := floorMet 50
theorem rule_cd402b52b1fa_2 (actual : Nat) : check_cd402b52b1fa_2 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_cd402b52b1fa_2 49, check_cd402b52b1fa_2 50, check_cd402b52b1fa_2 51) = (false, true, true) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第二条　保护未成年人工作坚持中国共产党的领导，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
保护未成年人应当坚持最有利于未成年人的原则，按照未成年人特殊保护、优先保护，尊重未成年人人格尊严，保护未成年人隐私权和个人信息，适应未成年人身心健康发展规律和特点，听取未成年人意见，保护与教育相结合等要求，处理涉及未成年人的事项。
鼓励未成年人增强自我保护和主动寻求救助的意识和能力，依法维护自身合法权益。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_ccccba7c81f0_2 := younger 18
theorem rule_ccccba7c81f0_2 (actual : Nat) : check_ccccba7c81f0_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_ccccba7c81f0_2 17, check_ccccba7c81f0_2 18, check_ccccba7c81f0_2 19) = (true, false, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第二十五条　学校、幼儿园应当建立健全卫生保健制度，协助卫生健康部门做好疾病预防和控制工作，并采取措施保障未成年人在校期间的卫生安全。
学校、幼儿园应当采取措施防范未成年人出现营养不良、近视、肥胖、龋齿、脊柱侧弯等体质问题，建立未成年人体质监测制度，定期开展体检；对体质监测、体检发现的问题，应当进行必要的干预，督促、指导其父母或者其他监护人及时采取健康保护措施。
学校应当保障未成年学生在校期间每天体育锻炼活动时间不少于一小时，并通过体育兴趣小组、体育社团等引导学生养成体育运动的习惯和爱好。
数量下限 · 「不少于一小时」
-/
def check_ccccba7c81f0_25 := floorMet 1
theorem rule_ccccba7c81f0_25 (actual : Nat) : check_ccccba7c81f0_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ccccba7c81f0_25 0, check_ccccba7c81f0_25 1, check_ccccba7c81f0_25 2) = (false, true, true) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第三十四条　违反本条例第十九条规定，营运车辆综合性能检验机构在规定检验期限内对营运机动车污染物排放状况重复进行检测并收取费用的，由交通运输主管部门责令退还违法收取的费用，可以处违法收取费用一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_77ad534b25e0_34 := scaledBand 1 5
theorem rule_77ad534b25e0_34 (base paid : Nat) :
    check_77ad534b25e0_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_77ad534b25e0_34 101 100, check_77ad534b25e0_34 101 101, check_77ad534b25e0_34 101 505, check_77ad534b25e0_34 101 506, check_77ad534b25e0_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三条　村民委员会主任、副主任和委员，由登记参加选举的村民（以下简称选民）以无记名投票的方式直接选举产生。
村民委员会每届任期五年，其成员可以连选连任。村民委员会任期届满，应当及时举行换届选举。遇特殊情况需要提前或者延期的，由乡、镇人民政府报县级人民政府批准，提前或者延期一般不得超过一年。
任何组织和个人不得指定、委派或者撤换村民委员会成员。
数量上限 · 「不得超过一年」
-/
def check_0a37f9b61e1a_3 := ceilingMet 1
theorem rule_0a37f9b61e1a_3 (actual : Nat) : check_0a37f9b61e1a_3 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0a37f9b61e1a_3 0, check_0a37f9b61e1a_3 1, check_0a37f9b61e1a_3 2) = (true, true, false) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第十二条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
选民的年龄计算时间，以本村选举日为准。选民出生日期以居民身份证为准；无居民身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_0a37f9b61e1a_12 := floorMet 18
theorem rule_0a37f9b61e1a_12 (actual : Nat) : check_0a37f9b61e1a_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0a37f9b61e1a_12 17, check_0a37f9b61e1a_12 18, check_0a37f9b61e1a_12 19) = (false, true, true) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第二十三条　选民在投票期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。候选人不得接受委托投票。
委托投票应当在选举日的三日前向村民选举委员会提出并指明受委托人。每一位受委托人接受委托投票不得超过三人。受委托人不得再委托其他选民代为投票。村民选举委员会应当在选举日前对委托投票情况进行审核并公布，未经审核公布的委托无效。
受委托人不得违背选民本人的意愿，不得向他人泄露选民的意愿。
数量上限 · 「不得超过三人」
-/
def check_0a37f9b61e1a_23 := ceilingMet 3
theorem rule_0a37f9b61e1a_23 (actual : Nat) : check_0a37f9b61e1a_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0a37f9b61e1a_23 2, check_0a37f9b61e1a_23 3, check_0a37f9b61e1a_23 4) = (true, true, false) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三十六条　村民委员会成员出缺的，可以由村民会议或者村民代表会议进行补选。补选由村民委员会主持。
由村民会议进行补选的，应当有过半数的村民会议成员参加投票。由村民代表会议补选的，应当有三分之二以上的组成人员参加投票。
补选的村民委员会成员，其任期至本届村民委员会任期届满止。
过半数 · 「过半数」
-/
def check_0a37f9b61e1a_36 := moreThanHalf
theorem rule_0a37f9b61e1a_36 (total yes : Nat) :
    check_0a37f9b61e1a_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0a37f9b61e1a_36 6 3, check_0a37f9b61e1a_36 6 4, check_0a37f9b61e1a_36 5 3, check_0a37f9b61e1a_36 5 6, check_0a37f9b61e1a_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第十一条　设立村经济合作社应当召开设立大会。设立大会应当有十八周岁以上具有选举权的社员过半数参加或者有三分之二以上户代表参加。所作决定须经应到社员或者户代表的过半数通过。
设立大会通过本社章程，选举产生村经济合作社管理委员会（以下简称社管会）成员、村经济合作社监督委员会（以下简称社监会）成员，审议其他重大事项。
比例下限 · 「三分之二以上」
-/
def check_edb23f184acc_11 := fractionMin 2 3
theorem rule_edb23f184acc_11 (total part : Nat) :
    check_edb23f184acc_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_edb23f184acc_11 3 1, check_edb23f184acc_11 3 2, check_edb23f184acc_11 3 3, check_edb23f184acc_11 0 0, check_edb23f184acc_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第十六条　村经济合作社合并、分立、终止的，应当经社员大会应到社员三分之二以上表决通过，报乡镇人民政府核准，并报县级人民政府农业农村主管部门备案。
村经济合作社合并、分立或者终止时，应当依法清理债权债务，并办理相关的变更、注销手续。
比例下限 · 「三分之二以上」
-/
def check_edb23f184acc_16 := fractionMin 2 3
theorem rule_edb23f184acc_16 (total part : Nat) :
    check_edb23f184acc_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_edb23f184acc_16 3 1, check_edb23f184acc_16 3 2, check_edb23f184acc_16 3 3, check_edb23f184acc_16 0 0, check_edb23f184acc_16 3 4) =
    (false, true, true, false, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第二十条　县级以上林业行政主管部门对涉嫌违法收购、加工、运输、销售、存放、使用的松科植物及其制品，可以予以扣押，扣押期限不得超过十五日。经查实对具有违法情形的松科植物及其制品，应当在扣押期限内依法作出处理；对不具有违法情形的松科植物及其制品，应当立即予以返还；法律、行政法规另有规定的除外。
数量上限 · 「不得超过十五日」
-/
def check_8c7969bfd8c5_20 := ceilingMet 15
theorem rule_8c7969bfd8c5_20 (actual : Nat) : check_8c7969bfd8c5_20 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_8c7969bfd8c5_20 14, check_8c7969bfd8c5_20 15, check_8c7969bfd8c5_20 16) = (true, true, false) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第十四条　起草地方标准，应当对相关事项进行调查分析、论证或者实验。有关技术要求需要进行试验验证的，应当委托具有相应能力的技术单位开展。
起草地方标准，应当征求有关行政机关、社会团体、企业事业单位、消费者代表等方面意见，并向社会公开征求意见。向社会公开征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_93dc882ded32_14 := floorMet 30
theorem rule_93dc882ded32_14 (actual : Nat) : check_93dc882ded32_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_93dc882ded32_14 29, check_93dc882ded32_14 30, check_93dc882ded32_14 31) = (false, true, true) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第十六条　承担地方标准立项评估审查、送审文本技术审查的人员，应当具有广泛代表性、独立性和专业性，一般不少于九人。承担地方标准起草工作的人员不得参与其起草的地方标准的技术审查工作。
立项评估审查、送审文本技术审查应当采取会议表决方式，审查结论应当以到会参加投票人员三分之二以上赞成且四分之一以下反对，方可通过。立项评估审查、送审文本技术审查的审查内容、审查意见、审查结论应当书面记录，经审查人员签名后存档备查。
数量下限 · 「不少于九人」
-/
def check_93dc882ded32_16 := floorMet 9
theorem rule_93dc882ded32_16 (actual : Nat) : check_93dc882ded32_16 actual = true ↔ 9 - actual = 0 :=
  floor_gap 9 actual
example : (check_93dc882ded32_16 8, check_93dc882ded32_16 9, check_93dc882ded32_16 10) = (false, true, true) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第十八条　地方标准自立项到报送报批文本的期限一般不超过十五个月；确有必要延期的，应当在期限届满三十日前向同级标准化主管部门提出延期申请，延期时间不超过六个月。逾期未完成的，由标准化主管部门公告终止制定程序。
省、设区的市标准化主管部门自收到报批文本到批准发布的期限一般不超过两个月。
数量上限 · 「不超过十五个月」
-/
def check_93dc882ded32_18 := ceilingMet 15
theorem rule_93dc882ded32_18 (actual : Nat) : check_93dc882ded32_18 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_93dc882ded32_18 14, check_93dc882ded32_18 15, check_93dc882ded32_18 16) = (true, true, false) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第三十二条　省、设区的市标准化主管部门应当定期组织地方标准复审，复审周期一般不超过三年。复审周期届满六个月前，省、设区的市有关主管部门应当对本部门、本行业的地方标准提出继续有效、修订或者废止的复审建议，报同级标准化主管部门确定。
有下列情形之一的，应当组织即时复审：
（一）法律、法规、规章或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准或者地方标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）应当即时复审的其他情形。
县级以上人民政府有关主管部门发现存在即时复审情形的，应当及时通报同级标准化主管部门。
数量上限 · 「不超过三年」
-/
def check_93dc882ded32_32 := ceilingMet 3
theorem rule_93dc882ded32_32 (actual : Nat) : check_93dc882ded32_32 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_93dc882ded32_32 2, check_93dc882ded32_32 3, check_93dc882ded32_32 4) = (true, true, false) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第三十六条　实施监督检验的抽样人员应当具备相应的专业知识和能力，不得少于二人。
抽样人员应当向被检验人出示抽样身份证明，受委托检验机构的抽样人员还应当出示委托抽样任务书。
抽样人员不得参与所抽样品的检验活动，但因现场抽检确需参与的除外。
数量下限 · 「不得少于二人」
-/
def check_07db8d648960_36 := floorMet 2
theorem rule_07db8d648960_36 (actual : Nat) : check_07db8d648960_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_07db8d648960_36 1, check_07db8d648960_36 2, check_07db8d648960_36 3) = (false, true, true) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第四十八条　检验机构违反本条例第十四条规定，未办理相应变更手续的，由市场监督管理部门责令限期改正；逾期不改正的，处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_07db8d648960_48 := ceilingMet 300000
theorem rule_07db8d648960_48 (actual : Nat) : check_07db8d648960_48 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_07db8d648960_48 299999, check_07db8d648960_48 300000, check_07db8d648960_48 300001) = (true, true, false) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第四十条　根据已经取得的证据，对涉嫌盗伐、滥伐林木，非法收购、运输木材或者采挖的树木的，经县级以上林业行政主管部门负责人批准，可以暂扣有关的木材和采挖的树木。
暂扣的期限不得超过七日。情况复杂的，经本机关负责人批准，可以延长到三十日。
数量上限 · 「不得超过七日」
-/
def check_1c112990b7c6_40 := ceilingMet 7
theorem rule_1c112990b7c6_40 (actual : Nat) : check_1c112990b7c6_40 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_1c112990b7c6_40 6, check_1c112990b7c6_40 7, check_1c112990b7c6_40 8) = (true, true, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第三十八条　违反本条例规定，丧主擅自将遗体运出医院，医院不予制止也不向殡葬管理机构报告的，由民政部门对该医院处以五千元以下罚款，并可以由医院或者卫生部门对责任人给予行政处分。
罚款上限 · 「五千元以下罚款」
-/
def check_a5d48e7916ba_38 := ceilingMet 500000
theorem rule_a5d48e7916ba_38 (actual : Nat) : check_a5d48e7916ba_38 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a5d48e7916ba_38 499999, check_a5d48e7916ba_38 500000, check_a5d48e7916ba_38 500001) = (true, true, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第三十九条　违反本条例规定，未经审批擅自开办公墓、乡村骨灰存放处和乡村公益性墓地的，由民政部门会同规划、土地管理部门予以取缔，责令限期迁移已存放、安葬的骨灰、遗体，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。迁移费用由公墓、乡村骨灰存放处和乡村公益性墓地的开办单位承担。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a5d48e7916ba_39 := scaledBand 1 3
theorem rule_a5d48e7916ba_39 (base paid : Nat) :
    check_a5d48e7916ba_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a5d48e7916ba_39 101 100, check_a5d48e7916ba_39 101 101, check_a5d48e7916ba_39 101 303, check_a5d48e7916ba_39 101 304, check_a5d48e7916ba_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第四十条　违反本条例规定，乡村骨灰存放处、乡村公益性墓地以营利为目的，从事经营性活动，接纳存放非本乡（镇）、村死亡人员骨灰的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a5d48e7916ba_40 := scaledBand 1 3
theorem rule_a5d48e7916ba_40 (base paid : Nat) :
    check_a5d48e7916ba_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a5d48e7916ba_40 101 100, check_a5d48e7916ba_40 101 101, check_a5d48e7916ba_40 101 303, check_a5d48e7916ba_40 101 304, check_a5d48e7916ba_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第四十一条　违反本条例规定，公墓超面积建造墓穴或者超标准树立墓碑的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a5d48e7916ba_41 := scaledBand 1 3
theorem rule_a5d48e7916ba_41 (base paid : Nat) :
    check_a5d48e7916ba_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a5d48e7916ba_41 101 100, check_a5d48e7916ba_41 101 101, check_a5d48e7916ba_41 101 303, check_a5d48e7916ba_41 101 304, check_a5d48e7916ba_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第四十二条　违反本条例规定，出售墓穴、骨灰存放格位和寿穴，倒卖墓穴和骨灰存放格位牟取非法利润的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a5d48e7916ba_42 := scaledBand 1 3
theorem rule_a5d48e7916ba_42 (base paid : Nat) :
    check_a5d48e7916ba_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a5d48e7916ba_42 101 100, check_a5d48e7916ba_42 101 101, check_a5d48e7916ba_42 101 303, check_a5d48e7916ba_42 101 304, check_a5d48e7916ba_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第四十三条　违反本条例规定，制造、销售封建迷信丧葬用品或者在逐步推行火化区以外的区域制造、销售土葬用品的，由民政部门会同工商行政管理部门没收制成品及违法所得，可以并处制造、销售金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a5d48e7916ba_43 := scaledBand 1 3
theorem rule_a5d48e7916ba_43 (base paid : Nat) :
    check_a5d48e7916ba_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a5d48e7916ba_43 101 100, check_a5d48e7916ba_43 101 101, check_a5d48e7916ba_43 101 303, check_a5d48e7916ba_43 101 304, check_a5d48e7916ba_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文
第九条　设区的市、县（市、区）、乡镇人民政府一般应当在每年第三季度启动下一年度民生实事候选项目征集工作，征求政府有关部门和机构、街道、其他国家机关、群团组织、基层群众性自治组织、人大代表等方面的意见和建议；根据本地实际情况，通过报纸、电视、广播、互联网、公告栏等发布民生实事项目征集公告，广泛征集人民群众意见。公开征集的时间不少于一个月。
设区的市、县（市、区）、乡镇人民政府根据需要，可以建立健全民生实事候选项目常态化征集机制，建立民生实事候选项目储备库。
设区的市人民政府应当建立健全本行政区域内各级民生实事项目同步征集、协调联动工作机制，加强统筹协调，体现区域特色，避免简单重复。
数量下限 · 「不少于一个月」
-/
def check_c7aa86c76a68_9 := floorMet 1
theorem rule_c7aa86c76a68_9 (actual : Nat) : check_c7aa86c76a68_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c7aa86c76a68_9 0, check_c7aa86c76a68_9 1, check_c7aa86c76a68_9 2) = (false, true, true) := by decide

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文
第十七条　人大代表对民生实事候选项目可以投赞成票，可以投反对票，也可以弃权。民生实事项目应当获得全体人大代表过半数赞成。
过半数 · 「过半数」
-/
def check_c7aa86c76a68_17 := moreThanHalf
theorem rule_c7aa86c76a68_17 (total yes : Nat) :
    check_c7aa86c76a68_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c7aa86c76a68_17 6 3, check_c7aa86c76a68_17 6 4, check_c7aa86c76a68_17 5 3, check_c7aa86c76a68_17 5 6, check_c7aa86c76a68_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第三十九条　行政机关制定涉及民营企业经济活动的政策措施（以下统称涉企政策），应当符合下列要求：
（一）进行政策科学性、合理性以及政策协调性评估；
（二）进行公平竞争审查；
（三）充分听取不同类型、不同行业、不同规模、不同区域民营企业以及协会、商会、产业集聚地方的意见；
（四）设置合理过渡期，出台后确需立即执行的除外；
（五）明确配套规定制定时限，时限最长不得超过六个月；
（六）国家和省规定的其他要求。
行政机关应当及时向社会公布涉企政策及其配套规定。
涉企政策设置过渡期的，政策实施主管部门应当根据民营企业要求，指导企业制定科学整改方案，帮助企业在过渡期届满前符合政策要求。
数量上限 · 「最长不得超过六个月」
-/
def check_e1daa62f07b2_39 := ceilingMet 6
theorem rule_e1daa62f07b2_39 (actual : Nat) : check_e1daa62f07b2_39 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e1daa62f07b2_39 5, check_e1daa62f07b2_39 6, check_e1daa62f07b2_39 7) = (true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第二十七条　县级以上人民政府应当依照本条例规定，根据水利工程所处的地质条件、工程结构、工程规模、安全需要和周边土地利用状况，对本行政区域内水利工程划定管理范围和保护范围，设置界桩和公告牌。任何单位和个人不得擅自移动、损坏界桩和公告牌。
下列水利工程的管理范围和保护范围，按照以下标准划定：
（一）水库库区的管理范围为校核洪水位或者库区移民线以下的地带；保护范围为上述管理范围以外五十米至一百米内的地带；
（二）大型水库大坝的管理范围为大坝两端以外不少于一百米的地带（或者以山头、岗地脊线为界），以及大坝背水坡脚以外一百米至三百米内的地带；保护范围为管理范围以外五十米至一百米内的地带；
（三）中型水库大坝的管理范围为大坝两端以外不少于八十米的地带（或者以山头、岗地脊线为界），以及大坝背水坡脚以外八十米至二百米内的地带；保护范围为管理范围以外三十米至八十米内的地带；
（四）小型水库大坝的管理范围为大坝两端以外不少于五十米的地带（或者以山头、岗地脊线为界），以及大坝背水坡脚以外五十米至一百米内的地带；保护范围为管理范围以外二十米至五十米内的地带；
（五）大型水闸的管理范围为水闸上、下游河道各二百米至五百米，水闸左右侧边墩翼墙外各五十米至二百米的地带；中型水闸的管理范围为水闸上、下游河道各一百米至二百五十米，水闸左右侧边墩翼墙外各二十五米至一百米的地带；保护范围为管理范围以外二十米内的地带；
（六）水电站的管理范围为电站及其配套设施建筑物周边二十米内地带；保护范围为管理范围以外一百米内的地带；
（七）一级堤防的管理范围为堤身和背水坡脚起二十米至三十米内的护堤地，二、三级堤防的管理范围为堤身和背水坡脚起十米至二十米内的护堤地，四、五级堤防的管理范围为堤身和背水坡脚起五米至十米内的护堤地（险工地段可以适当放宽）；堤防的保护范围为护堤地以外的三米至十米内的地带；
（八）大型泵站的管理范围为泵站上、下游河道各二百米至五百米，泵站左右侧边墩翼墙外各五十米至二百米的地带；中型泵站的管理范围为泵站上、下游河道各一百米至二百五十米，泵站左右侧边墩翼墙外各二十五米至一百米的地带；保护范围为管理范围以外二十米内的地带。
前款规定以外的水利工程是否划定管理范围与保护范围以及范围的具体标准，由县级以上人民政府按照国家和省有关规定，参照前款决定。
数量下限 · 「不少于一百米」
-/
def check_5235ea733c1f_27 := floorMet 100
theorem rule_5235ea733c1f_27 (actual : Nat) : check_5235ea733c1f_27 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_5235ea733c1f_27 99, check_5235ea733c1f_27 100, check_5235ea733c1f_27 101) = (false, true, true) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文
第三十七条　违反本条例规定，生产建设单位未按照水土保持方案和有关水土保持监测技术标准规定开展水土保持监测工作的，由县级以上人民政府水行政主管部门责令限期整改；逾期不改正的，处批准水土保持监测费用额度一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_db26658be02c_37 := scaledBand 1 3
theorem rule_db26658be02c_37 (base paid : Nat) :
    check_db26658be02c_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_db26658be02c_37 101 100, check_db26658be02c_37 101 101, check_db26658be02c_37 101 303, check_db26658be02c_37 101 304, check_db26658be02c_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文
第二十二条　县级人民政府一般按照下列标准划定水文监测环境保护范围，并在保护范围边界设立保护标志：
（一）水文监测河段周围环境保护范围：国家基本水文测站沿河纵向监测断面上下游各不少于五百米；专用水文测站沿河纵向监测断面上下游各不少于三百米；沿河横向监测断面以两岸水文监测设施构筑物外二十米为边界，或者根据河道管理范围确定；
（二）降水、蒸发等观测场周围环境保护范围：观测场所以外周围三十米；
（三）河口沿海水位站监测设施周围环境保护范围：监测设施以外水域一百五十米。
数量下限 · 「不少于五百米」
-/
def check_611dfddf80fa_22 := floorMet 500
theorem rule_611dfddf80fa_22 (actual : Nat) : check_611dfddf80fa_22 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_611dfddf80fa_22 499, check_611dfddf80fa_22 500, check_611dfddf80fa_22 501) = (false, true, true) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第二十条　设区的市、县（市、区）人民政府应当按照下列规定划定并公布河道、湖泊的管理范围：
（一）有堤防河道、湖泊的管理范围为堤防之间的水域以及堤防和护堤地；
（二）平原地区无堤防县级以上河道、无堤防湖泊的管理范围为临水边界线之间的水域以及临水边界线向陆域延伸部分不少于五米的区域，其中行洪排涝骨干河道，临水边界线向陆域延伸部分不少于七米；
（三）平原地区无堤防乡级河道的管理范围为临水边界线之间的水域以及临水边界线向陆域延伸部分不少于二米的区域；
（四）其他地区无堤防河道、无堤防湖泊的管理范围根据历史最高洪水位或者设计洪水位确定。
水库的管理范围依照《浙江省水利工程安全管理条例》等有关规定划定并公布。
设区的市、县（市、区）水行政主管部门应当根据划定的河湖管理范围，设置界桩和公告牌。任何单位和个人不得擅自移动、损毁界桩和公告牌。
数量下限 · 「不少于五米」
-/
def check_0f4c5c2f849f_20 := floorMet 5
theorem rule_0f4c5c2f849f_20 (actual : Nat) : check_0f4c5c2f849f_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_0f4c5c2f849f_20 4, check_0f4c5c2f849f_20 5, check_0f4c5c2f849f_20 6) = (false, true, true) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第四十七条　违反本条例第二十五条规定，建设单位未按照规定建设等效替代工程或者功能补救工程的，由水行政主管部门责令限期改正；逾期不改正的，处等效替代工程或者功能补救工程的造价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_0f4c5c2f849f_47 := scaledBand 1 2
theorem rule_0f4c5c2f849f_47 (base paid : Nat) :
    check_0f4c5c2f849f_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_0f4c5c2f849f_47 101 100, check_0f4c5c2f849f_47 101 101, check_0f4c5c2f849f_47 101 202, check_0f4c5c2f849f_47 101 203, check_0f4c5c2f849f_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第七条　年满十六周岁未持有《中华人民共和国海员证》或者《船员服务簿》的人员出海前，应当向公安边防部门申领《出海船民证》。
客船、渡船上的旅客和出海旅游、休闲的游客，免予办理《出海船民证》。经营出海旅游、休闲的企业和个人，应当在出海前通过公安边防部门信息系统将游客名单报送所在地公安边防部门。
省级以上公安机关、国家安全机关、人民检察院、人民法院依法要求限制出海的人员，公安边防部门不予办理《出海船民证》；其已申领的《出海船民证》，由公安边防部门予以注销、收缴。
年满周岁 · 「年满十六周岁」
-/
def check_2a1744aeb26f_7 := floorMet 16
theorem rule_2a1744aeb26f_7 (actual : Nat) : check_2a1744aeb26f_7 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_2a1744aeb26f_7 15, check_2a1744aeb26f_7 16, check_2a1744aeb26f_7 17) = (false, true, true) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第二十七条　法律援助人员违反本条例第二十条、第二十一条规定的，由司法行政部门依法给予警告，责令改正；情节严重的，给予一个月以上三个月以下停止执业的处罚；有违法所得的，责令退还，并可处违法所得一倍以上三倍以下的罚款。
法律服务机构拒绝法律援助机构的指派，不安排所属人员办理法律援助案件的，由司法行政部门依法予以警告、责令改正；情节严重的，给予一个月以上三个月以下停业整顿的处罚。
司法行政部门、法律援助机构、法律服务机构以及法律援助人员，违反本条例规定的行为，法律、国务院《法律援助条例》已有处罚规定的，从其规定。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_8bd008931384_27 := scaledBand 1 3
theorem rule_8bd008931384_27 (base paid : Nat) :
    check_8bd008931384_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8bd008931384_27 101 100, check_8bd008931384_27 101 101, check_8bd008931384_27 101 303, check_8bd008931384_27 101 304, check_8bd008931384_27 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
