import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文
第七十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_908c937e56f6_72 := reached 20220501
theorem rule_908c937e56f6_72 (d : Nat) (h : check_908c937e56f6_72 d) (later : Nat) (le : d ≤ later) :
    check_908c937e56f6_72 later := reached_later h le
example : ¬ check_908c937e56f6_72 20220430 ∧ check_908c937e56f6_72 20220501 := by
  unfold check_908c937e56f6_72 reached
  decide

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文
第三十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f257573178d3_37 := reached 20200101
theorem rule_f257573178d3_37 (d : Nat) (h : check_f257573178d3_37 d) (later : Nat) (le : d ≤ later) :
    check_f257573178d3_37 later := reached_later h le
example : ¬ check_f257573178d3_37 20191231 ∧ check_f257573178d3_37 20200101 := by
  unfold check_f257573178d3_37 reached
  decide

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文
第五十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_d8a1775960fc_58 := reached 20250101
theorem rule_d8a1775960fc_58 (d : Nat) (h : check_d8a1775960fc_58 d) (later : Nat) (le : d ≤ later) :
    check_d8a1775960fc_58 later := reached_later h le
example : ¬ check_d8a1775960fc_58 20241231 ∧ check_d8a1775960fc_58 20250101 := by
  unfold check_d8a1775960fc_58 reached
  decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第三十四条　专利权人或者利害关系人认为在网络、电视等交易平台上销售的商品、技术或者提供的服务侵犯其专利权或者假冒专利的，可以向网络、电视等交易平台提供者投诉，并提供专利权证书等有效证明；涉及实用新型专利或者外观设计专利的，网络、电视等交易平台提供者可以要求专利权人或者利害关系人提供专利权评价报告。网络、电视等交易平台提供者接到投诉后，应当在三个工作日内告知被投诉人并要求其在指定期限内提交申辩材料，及时处理专利侵权投诉。
被投诉人拒不提交申辩材料或者有证据证明是专利侵权、假冒专利的，网络、电视等交易平台提供者应当采取删除、屏蔽、断开链接、关闭网店等必要措施；未及时采取必要措施的，对损害的扩大部分与经营者承担连带责任。
网络、电视等交易平台提供者应当定期将专利侵权、假冒专利的投诉处理情况报告专利行政部门。专利行政部门和知识产权维权援助机构应当对交易平台提供者处理疑难、复杂的专利侵权、假冒专利的投诉给予指导和帮助。
工作日数余量 · 「三个工作日内」
-/
def check_22d3c53fcb99_34 := remaining .workday 3
theorem rule_22d3c53fcb99_34 (used : Nat) :
    (∃ r : Int, check_22d3c53fcb99_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_22d3c53fcb99_34 .workday 2, check_22d3c53fcb99_34 .workday 3, check_22d3c53fcb99_34 .workday 4, check_22d3c53fcb99_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第四十七条　违反本条例第三十三条、第三十四条规定，网络、电视等交易平台提供者未履行规定义务的，由专利行政部门责令改正，给予警告，可以并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_22d3c53fcb99_47 := inBand 5000000 20000000
theorem rule_22d3c53fcb99_47 (fen : Nat) :
    check_22d3c53fcb99_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_22d3c53fcb99_47 4999999, check_22d3c53fcb99_47 5000000, check_22d3c53fcb99_47 20000000, check_22d3c53fcb99_47 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文
第五十八条　各级人民政府及其有关部门有下列情形之一的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按规定保障农村无房户、住房困难户住宅建设用地规划空间和指标落实的；
（二）未按规定指导、监督村规民约制定和落实的；
（三）未按规定统计、上报村民住宅建设用地指标需求的；
（四）其他不依法履行乡村振兴促进职责的情形。
任一情形 · 「各级人民政府及其有关部门有下列情形之一的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5ed8b659626d_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ed8b659626d_58 (x1 x2 x3 x4 : Bool) :
    check_5ed8b659626d_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ed8b659626d_58, and_assoc]
example : (check_5ed8b659626d_58 false false false false, check_5ed8b659626d_58 false false false true, check_5ed8b659626d_58 true false false false) =
    (false, true, true) := by decide

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文
第六十条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_5ed8b659626d_60 := reached 20210901
theorem rule_5ed8b659626d_60 (d : Nat) (h : check_5ed8b659626d_60 d) (later : Nat) (le : d ≤ later) :
    check_5ed8b659626d_60 later := reached_later h le
example : ¬ check_5ed8b659626d_60 20210831 ∧ check_5ed8b659626d_60 20210901 := by
  unfold check_5ed8b659626d_60 reached
  decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文
第三十三条　从业单位违反本条例规定，有下列情形之一的，由交通运输主管部门责令限期改正，给予警告，可以并处二万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款：
（一）从业单位未按本条例第七条第二款规定填报责任登记表或者办理变更登记的；
（二）施工单位违反本条例第十一条第一款规定与非依法设立的劳务派遣单位实施劳务合作的；
（三）建设单位未按本条例第十二条第一款规定在工程现场设置质量管理机构、配备具有相应管理能力的管理人员的；
（四）施工、监理单位违反本条例第十二条第二款规定在合同工期内擅自调整主要管理人员，或者调整后主要管理人员的资格条件不符合合同约定的；
（五）施工单位违反本条例第二十一条规定设置施工现场办公区、生活区或者作业区的；
（六）施工、监理单位设立试验检测机构或者工地临时试验室，未按本条例第二十三条第一款规定配备专业人员、仪器设备，未按该款规定开展仪器设备检定、校准或者检测能力验证、比对，或者违反规范开展试验检测、超越核定的专业或者项目参数范围开展试验检测的；
（七）
向社会提供服务的试验检测单位违反本条例第二十三条第二款规定，同时接受建设、监理、施工等两个以上单位对同一工程内容的试验检测委托的；
（八）
特许经营项目的建设管理人员违反本条例第二十五条第三款规定承担勘察、设计或者施工管理岗位职责的。
施工、监理单位主要管理人员未按本条例第十二条第二款规定在岗履职，或者违反该款规定在其他工程项目兼职的，给予警告，可以并处二千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a0174035763a_33 := inBand 2000000 10000000
theorem rule_a0174035763a_33 (fen : Nat) :
    check_a0174035763a_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a0174035763a_33 1999999, check_a0174035763a_33 2000000, check_a0174035763a_33 10000000, check_a0174035763a_33 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文
第三十五条　从业单位有下列情形之一的，由交通运输主管部门责令改正，给予警告，可以并处二万元以上十五万元以下罚款；情节严重的，处十五万元以上五十万元以下罚款，并由原发证机关降低其资质等级或者吊销其资质证书：
（一）建设单位违反本条例第十六条第一款规定，未按要求开展施工安全总体风险评估、安全生产条件检查或者日常检查，或者发现工程质量问题和生产安全事故隐患未及时组织整改的；
（二）勘察单位有违反本条例第十八条规定情形之一的；
（三）设计单位有违反本条例第十九条规定情形之一的；
（四）施工单位有违反本条例第二十条规定情形之一的；
（五）监理单位有违反本条例第二十二条规定情形之一的。
罚款区间 · 「二万元以上十五万元以下罚款」
-/
def check_a0174035763a_35 := inBand 2000000 15000000
theorem rule_a0174035763a_35 (fen : Nat) :
    check_a0174035763a_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 13000000 :=
  offset_iff 2000000 15000000 fen (by decide)
example : (check_a0174035763a_35 1999999, check_a0174035763a_35 2000000, check_a0174035763a_35 15000000, check_a0174035763a_35 15000001) =
    (false, true, true, false) := by decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文
第三十七条　交通运输主管部门及其工作人员违反本条例规定，有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：
（一）违法实施行政许可或者备案审查的；
（二）违法实施监督检查或者行政处罚的；
（三）发现违法行为或者接到对违法行为的举报、投诉后不依法处理的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「交通运输主管部门及其工作人员违反本条例规定，有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：」
-/
def check_a0174035763a_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a0174035763a_37 (x1 x2 x3 x4 : Bool) :
    check_a0174035763a_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a0174035763a_37, and_assoc]
example : (check_a0174035763a_37 false false false false, check_a0174035763a_37 false false false true, check_a0174035763a_37 true false false false) =
    (false, true, true) := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文
第三十七条　违反本条例第十三条规定的，没收违法承印的物品，可以并处五千元以上五万元以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_1987789056d3_37 := inBand 500000 5000000
theorem rule_1987789056d3_37 (fen : Nat) :
    check_1987789056d3_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1987789056d3_37 499999, check_1987789056d3_37 500000, check_1987789056d3_37 5000000, check_1987789056d3_37 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文
第十九条　代表在省人民代表大会会议期间提出的建议、批评和意见，大会秘书处应当提出拟办意见，会后及时予以交办。
代表在闭会期间提出的建议、批评和意见，省人民代表大会常务委员会代表工作机构应当自收到之日起五个工作日内交办。
工作日数余量 · 「自收到之日起五个工作日内」
-/
def check_79caa0aa885c_19 := remaining .workday 5
theorem rule_79caa0aa885c_19 (used : Nat) :
    (∃ r : Int, check_79caa0aa885c_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_79caa0aa885c_19 .workday 4, check_79caa0aa885c_19 .workday 5, check_79caa0aa885c_19 .workday 6, check_79caa0aa885c_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文
第二十一条　承办单位对代表建议、批评和意见应当及时研究。对不属于本单位职责范围的代表建议、批评和意见，承办单位应当自收到之日起五个工作日内，向交办的单位说明情况，由其重新确定承办单位并转办，承办单位不得滞留、延误和自行转办。
对省人民政府及其部门主办的代表建议、批评和意见，由省人民政府办公厅负责做好转办协调工作。其他代表建议、批评和意见，由省人民代表大会常务委员会代表工作机构会同有关方面做好转办协调工作。
对拟交付办理的承办单位，应当事先征询代表意见。代表对承办单位有不同意见的，应当及时向省人民代表大会常务委员会代表工作机构提出，由省人民代表大会常务委员会代表工作机构商有关方面做好协调工作。
工作日数余量 · 「自收到之日起五个工作日内」
-/
def check_79caa0aa885c_21 := remaining .workday 5
theorem rule_79caa0aa885c_21 (used : Nat) :
    (∃ r : Int, check_79caa0aa885c_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_79caa0aa885c_21 .workday 4, check_79caa0aa885c_21 .workday 5, check_79caa0aa885c_21 .workday 6, check_79caa0aa885c_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文
第四十四条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_79caa0aa885c_44 := reached 20240101
theorem rule_79caa0aa885c_44 (d : Nat) (h : check_79caa0aa885c_44 d) (later : Nat) (le : d ≤ later) :
    check_79caa0aa885c_44 later := reached_later h le
example : ¬ check_79caa0aa885c_44 20231231 ∧ check_79caa0aa885c_44 20240101 := by
  unfold check_79caa0aa885c_44 reached
  decide

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文
第四条　代表议案应当符合下列条件：
（一）由十名以上代表联名向省人民代表大会提出；
（二）内容属于省人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入省人民代表大会及其常务委员会会议议程进行审议的事项。
全部条件 · 「代表议案应当符合下列条件：」
-/
def check_e3cb0d9b003f_4 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_e3cb0d9b003f_4 (x1 x2 x3 : Bool) :
    check_e3cb0d9b003f_4 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_e3cb0d9b003f_4, and_assoc]
example : (check_e3cb0d9b003f_4 true true true, check_e3cb0d9b003f_4 true true false, check_e3cb0d9b003f_4 false true true) =
    (true, false, false) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第八条　经营者有下列行为之一的，应当认定为价格欺诈行为：
（一）标价签、价目表等所标示的商品价格、计价单位或者服务项目、收费标准等有关内容与实际不符，诱导他人购买的；
（二）同一交易场所的同一商品或者服务，同时使用两种以上标价签、价目表，以低价格招徕顾客、高价格结算的；
（三）使用欺骗性或者误导性的语言、文字、图片、计量单位等标价，诱导他人与其交易的；
（四）标示的出厂价、批发价、特价、极品价、清仓价等价格表示无依据或者无从比较的；
（五）采取价外馈赠方式销售商品或者提供服务时，不如实标示馈赠物品的品名、数量或者馈赠物品为假冒伪劣商品的；
（六）收购、销售商品或者提供服务带有价格附加条件而不标示或者含糊标示附加条件的；
（七）虚构原价、虚假优惠折价，诱导他人购买的；
（八）不履行或者不完全履行收购、销售商品或者提供服务前的价格承诺的；
（九）对实行市场调节价的商品和服务价格，谎称是政府定价、政府指导价的；
（十）虚报服务项目、服务时间收取费用的；
（十一）法律、法规、规章规定的其他价格欺诈行为。
任一情形 · 「经营者有下列行为之一的，应当认定为价格欺诈行为：」
-/
def check_f86e7cb33047_8 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_f86e7cb33047_8 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_f86e7cb33047_8 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_f86e7cb33047_8, and_assoc]
example : (check_f86e7cb33047_8 false false false false false false false false false false false, check_f86e7cb33047_8 false false false false false false false false false false true, check_f86e7cb33047_8 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第十三条　行业组织不得有下列行为：
（一）制定排除或者限制价格竞争的规则、决定、通知等；
（二）组织经营者达成法律、法规、规章禁止的价格垄断协议。
禁止行为 · 「行业组织不得有下列行为：」
-/
def check_f86e7cb33047_13 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f86e7cb33047_13 (x1 x2 : Bool) :
    check_f86e7cb33047_13 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f86e7cb33047_13]
example : (check_f86e7cb33047_13 false false, check_f86e7cb33047_13 false true, check_f86e7cb33047_13 true false) =
    (false, true, true) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第三十五条　相对封闭区域内的业主或者管理单位违反本条例第十四条第一款规定，不向社会发布有关价格信息的，由价格主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f86e7cb33047_35 := inBand 200000 1000000
theorem rule_f86e7cb33047_35 (fen : Nat) :
    check_f86e7cb33047_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f86e7cb33047_35 199999, check_f86e7cb33047_35 200000, check_f86e7cb33047_35 1000000, check_f86e7cb33047_35 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第三十七条　县级以上人民政府和价格等有关部门及其工作人员，有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）超越政府定价权限擅自制定、调整价格的；
（二）违反规定实施定价成本监审的；
（三）不执行法定的价格干预措施的；
（四）泄露国家秘密、商业秘密的；
（五）违法实施监督检查或者行政处罚的；
（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府和价格等有关部门及其工作人员，有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f86e7cb33047_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f86e7cb33047_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f86e7cb33047_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f86e7cb33047_37, and_assoc]
example : (check_f86e7cb33047_37 false false false false false false, check_f86e7cb33047_37 false false false false false true, check_f86e7cb33047_37 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文
第九十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_fd3f4ddfd8a6_96 := reached 20240301
theorem rule_fd3f4ddfd8a6_96 (d : Nat) (h : check_fd3f4ddfd8a6_96 d) (later : Nat) (le : d ≤ later) :
    check_fd3f4ddfd8a6_96 later := reached_later h le
example : ¬ check_fd3f4ddfd8a6_96 20240229 ∧ check_fd3f4ddfd8a6_96 20240301 := by
  unfold check_fd3f4ddfd8a6_96 reached
  decide

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文
第十五条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_37a56fd84efd_15 := reached 20260501
theorem rule_37a56fd84efd_15 (d : Nat) (h : check_37a56fd84efd_15 d) (later : Nat) (le : d ≤ later) :
    check_37a56fd84efd_15 later := reached_later h le
example : ¬ check_37a56fd84efd_15 20260430 ∧ check_37a56fd84efd_15 20260501 := by
  unfold check_37a56fd84efd_15 reached
  decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文
第四十四条　申请人无正当理由不按照本规定第十四条、第十九条、第二十四条规定履行有关承诺的，按照法律、法规规定予以处罚；尚无法律、法规规定的，有关行政机关可以按照各自职责予以警告；造成危害后果的，处一万元以上十万元以下罚款；造成严重危害后果的，处十万元以上三十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_75335300d542_44 := inBand 1000000 10000000
theorem rule_75335300d542_44 (fen : Nat) :
    check_75335300d542_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_75335300d542_44 999999, check_75335300d542_44 1000000, check_75335300d542_44 10000000, check_75335300d542_44 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文
第四十九条　本规定自2019年1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_75335300d542_49 := reached 20190101
theorem rule_75335300d542_49 (d : Nat) (h : check_75335300d542_49 d) (later : Nat) (le : d ≤ later) :
    check_75335300d542_49 later := reached_later h le
example : ¬ check_75335300d542_49 20181231 ∧ check_75335300d542_49 20190101 := by
  unfold check_75335300d542_49 reached
  decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文
第四十二条　违反本条例第三十九条规定，未按规定配备救护人员、相应资质的职业社会体育指导员的，由县级以上人民政府体育行政部门责令改正，可处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b7d210d21da6_42 := inBand 100000 1000000
theorem rule_b7d210d21da6_42 (fen : Nat) :
    check_b7d210d21da6_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b7d210d21da6_42 99999, check_b7d210d21da6_42 100000, check_b7d210d21da6_42 1000000, check_b7d210d21da6_42 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第十三条　省级公共信用信息提供单位应当按照省公共信用信息目录及时、准确、完整地归集本行业、领域公共信用信息，并向省公共数据工作机构报送。公共信用信息提供单位对报送的公共信用信息的真实性、完整性负责。公共信用信息归集、报送的具体办法按照省政府有关公共数据和电子政务管理的规定执行。
省公共数据工作机构应当将归集的公共信用信息提供给省公共信用工作机构。
省公共信用工作机构应当在收到省公共数据工作机构提供的公共信用信息后五个工作日内，完成信息的比对、整合，形成或者更新信息主体的信用档案。
工作日数余量 · 「五个工作日内」
-/
def check_9254a041d75b_13 := remaining .workday 5
theorem rule_9254a041d75b_13 (used : Nat) :
    (∃ r : Int, check_9254a041d75b_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9254a041d75b_13 .workday 4, check_9254a041d75b_13 .workday 5, check_9254a041d75b_13 .workday 6, check_9254a041d75b_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第三十四条　省发展和改革部门，省公共信用工作机构，设区的市、县（市、区）公共信用建设综合部门以及各级公共数据工作机构、公共信用信息提供单位及其工作人员，违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照本条例规定报送、归集、披露公共信用信息以及处理信用异议，造成不良后果的；
（二）伪造、变造公共信用信息的；
（三）公开披露未经信息主体同意公开的公共信用信息的；
（四）泄露涉及国家秘密、商业秘密和个人隐私的公共信用信息的；
（五）因故意或者重大过失造成披露的公共信用信息存在错误、遗漏的；
（六）出售公共信用信息的；
（七）违反规定删除、变更公共信用信息，或者应当删除、变更公共信用信息而未予删除、变更的；
（八）违反规定对信息主体采取惩戒措施的；
（九）有其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「省发展和改革部门，省公共信用工作机构，设区的市、县（市、区）公共信用建设综合部门以及各级公共数据工作机构、公共信用信息提供单位及其工作人员，违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9254a041d75b_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9254a041d75b_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9254a041d75b_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9254a041d75b_34, and_assoc]
example : (check_9254a041d75b_34 false false false false false false false false false, check_9254a041d75b_34 false false false false false false false false true, check_9254a041d75b_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第三十五条　单位和个人违反本条例规定，有下列行为之一的，由省发展和改革部门或者设区的市、县（市、区）公共信用建设综合部门没收违法所得，对单位处一万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款：
（一）伪造、变造信息主体授权证明获取信息的；
（二）未经信息主体授权将非公开披露信息公开披露或者提供给第三方使用的；
（三）其他侵害信息主体合法权益的行为。
任一情形 · 「单位和个人违反本条例规定，有下列行为之一的，由省发展和改革部门或者设区的市、县（市、区）公共信用建设综合部门没收违法所得，对单位处一万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款：」
-/
def check_9254a041d75b_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9254a041d75b_35 (x1 x2 x3 : Bool) :
    check_9254a041d75b_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9254a041d75b_35, and_assoc]
example : (check_9254a041d75b_35 false false false, check_9254a041d75b_35 false false true, check_9254a041d75b_35 true false false) =
    (false, true, true) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第三十六条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_9254a041d75b_36 := reached 20180101
theorem rule_9254a041d75b_36 (d : Nat) (h : check_9254a041d75b_36 d) (later : Nat) (le : d ≤ later) :
    check_9254a041d75b_36 later := reached_later h le
example : ¬ check_9254a041d75b_36 20171231 ∧ check_9254a041d75b_36 20180101 := by
  unfold check_9254a041d75b_36 reached
  decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文
第十二条　县级以上人民政府应当建立使用财政资金的数字化项目管理机制，加强对数字化项目的统筹、整合和共享管理，避免重复建设。
使用本省财政资金的数字化项目有下列情形之一的，不予立项、审查验收或者不予安排运行和维护经费：
（一）未经县级以上人民政府指定的部门同意，新建业务专网或者新建、扩建、改建独立数据平台的；
（二）未经县级以上人民政府指定的部门同意，在公共数据平台外开发、升级改造应用系统的；
（三）未按照规定纳入一体化数字资源系统管理的；
（四）未按照要求共享、开放数据或者重复收集数据的；
（五）不符合密码应用和安全管理要求的。
任一情形 · 「使用本省财政资金的数字化项目有下列情形之一的，不予立项、审查验收或者不予安排运行和维护经费：」
-/
def check_45e0a4ea979f_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_45e0a4ea979f_12 (x1 x2 x3 x4 x5 : Bool) :
    check_45e0a4ea979f_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_45e0a4ea979f_12, and_assoc]
example : (check_45e0a4ea979f_12 false false false false false, check_45e0a4ea979f_12 false false false false true, check_45e0a4ea979f_12 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文
第十九条　自然人、法人或者非法人组织对涉及自身的公共数据有异议或者发现公共数据不准确、不完整的，可以向公共管理和服务机构提出校核申请。公共管理和服务机构应当自收到校核申请之日起五个工作日内校核完毕；情况复杂的，经公共管理和服务机构负责人批准，可以延长至十个工作日。公共管理和服务机构应当将校核处理结果及时告知当事人。
自然人、法人或者非法人组织对涉及自身的公共数据有异议或者发现公共数据不准确、不完整的，也可以向公共数据主管部门提出校核申请。公共数据主管部门应当自收到校核申请之日起两个工作日内转交相应公共管理和服务机构，并督促公共管理和服务机构在前款规定的期限内校核完毕。
公共数据主管部门、公共管理和服务机构发现数据不准确、不完整或者不同的公共管理和服务机构收集、提供的数据不一致的，由公共数据主管部门通知数据收集、提供单位限期校核。数据收集、提供单位应当在期限内校核完毕。
工作日数余量 · 「自收到校核申请之日起五个工作日内」
-/
def check_45e0a4ea979f_19 := remaining .workday 5
theorem rule_45e0a4ea979f_19 (used : Nat) :
    (∃ r : Int, check_45e0a4ea979f_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_45e0a4ea979f_19 .workday 4, check_45e0a4ea979f_19 .workday 5, check_45e0a4ea979f_19 .workday 6, check_45e0a4ea979f_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文
第三十四条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_32640ccc1c9a_34 := reached 20180301
theorem rule_32640ccc1c9a_34 (d : Nat) (h : check_32640ccc1c9a_34 d) (later : Nat) (le : d ≤ later) :
    check_32640ccc1c9a_34 later := reached_later h le
example : ¬ check_32640ccc1c9a_34 20180228 ∧ check_32640ccc1c9a_34 20180301 := by
  unfold check_32640ccc1c9a_34 reached
  decide

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文
第四十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_27f7e175cdb4_44 := reached 20240701
theorem rule_27f7e175cdb4_44 (d : Nat) (h : check_27f7e175cdb4_44 d) (later : Nat) (le : d ≤ later) :
    check_27f7e175cdb4_44 later := reached_later h le
example : ¬ check_27f7e175cdb4_44 20240630 ∧ check_27f7e175cdb4_44 20240701 := by
  unfold check_27f7e175cdb4_44 reached
  decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第十二条　应聘辅警应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中国共产党领导和社会主义制度；
（三）拥护中华人民共和国宪法，遵守法律、法规；
（四）年满十八周岁并且一般在四十周岁以下；
（五）具有大学专科以上文化程度；
（六）具有履行岗位职责所需的身体条件、心理素质和工作能力；
（七）国家和省规定的其他条件。
全部条件 · 「应聘辅警应当具备下列条件：」
-/
def check_27ae4f0e088d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_27ae4f0e088d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_27ae4f0e088d_12 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_27ae4f0e088d_12, and_assoc]
example : (check_27ae4f0e088d_12 true true true true true true true, check_27ae4f0e088d_12 true true true true true true false, check_27ae4f0e088d_12 false true true true true true true) =
    (true, false, false) := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第十五条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）因吸毒、赌博、卖淫嫖娼、故意伤害、寻衅滋事等行为受过行政处罚的；
（三）被开除公职的；
（四）被依法列为失信联合惩戒对象的；
（五）国家和省规定的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_27ae4f0e088d_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_27ae4f0e088d_15 (x1 x2 x3 x4 x5 : Bool) :
    check_27ae4f0e088d_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_27ae4f0e088d_15, and_assoc]
example : (check_27ae4f0e088d_15 false false false false false, check_27ae4f0e088d_15 false false false false true, check_27ae4f0e088d_15 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第二十三条　辅警应当遵守法律法规、忠于职守、服从命令、文明履职，不得有下列行为：
（一）组织或者参加非法集会、游行、示威等活动；
（二）组织或者参加非法组织；
（三）泄露国家秘密、工作秘密、商业秘密或者公民个人信息；
（四）包庇、纵容违法犯罪活动；
（五）利用工作之便为自己或者他人谋取不当利益；
（六）工作态度蛮横、行为粗暴、故意刁难；
（七）从事或者参与同履行职责相关的营利性活动；
（八）其他违法违规或者超越权限的行为。
禁止行为 · 「辅警应当遵守法律法规、忠于职守、服从命令、文明履职，不得有下列行为：」
-/
def check_27ae4f0e088d_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_27ae4f0e088d_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_27ae4f0e088d_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_27ae4f0e088d_23, and_assoc]
example : (check_27ae4f0e088d_23 false false false false false false false false, check_27ae4f0e088d_23 false false false false false false false true, check_27ae4f0e088d_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第四十一条　辅警有下列情形之一的，依法解除劳动合同：
（一）在试用期间被证明不符合聘用条件的；
（二）经过培训或者调整岗位仍不能胜任工作的；
（三）严重违反公安机关工作纪律的；
（四）严重失职或者徇私舞弊的；
（五）被依法追究刑事责任的；
（六）法律、行政法规规定以及劳动合同约定的其他情形。
任一情形 · 「辅警有下列情形之一的，依法解除劳动合同：」
-/
def check_27ae4f0e088d_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_27ae4f0e088d_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_27ae4f0e088d_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_27ae4f0e088d_41, and_assoc]
example : (check_27ae4f0e088d_41 false false false false false false, check_27ae4f0e088d_41 false false false false false true, check_27ae4f0e088d_41 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第四十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_27ae4f0e088d_46 := reached 20230101
theorem rule_27ae4f0e088d_46 (d : Nat) (h : check_27ae4f0e088d_46 d) (later : Nat) (le : d ≤ later) :
    check_27ae4f0e088d_46 later := reached_later h le
example : ¬ check_27ae4f0e088d_46 20221231 ∧ check_27ae4f0e088d_46 20230101 := by
  unfold check_27ae4f0e088d_46 reached
  decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第二十七条　公益林和森林公园的监督管理部门有下列行为之一的，对负有责任的领导人员和直接责任人员由有权机关按照管理权限给予处分：
（一）违反有关法律、法规和本条例有关规定批准采伐公益林林木的；
（二）违反法律、法规和国家有关规定批准征收、占用林地的；
（三）挪用、截留森林生态效益补偿资金的；
（四）违反本条例规定认定命名省级森林公园的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「公益林和森林公园的监督管理部门有下列行为之一的，对负有责任的领导人员和直接责任人员由有权机关按照管理权限给予处分：」
-/
def check_2aee70f4b30d_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2aee70f4b30d_27 (x1 x2 x3 x4 x5 : Bool) :
    check_2aee70f4b30d_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2aee70f4b30d_27, and_assoc]
example : (check_2aee70f4b30d_27 false false false false false, check_2aee70f4b30d_27 false false false false true, check_2aee70f4b30d_27 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第四十条　经计量检定合格的车辆超限运输检测技术监控设备，按照规范记录收集的车辆称重数据、照片、视频监控等有关资料，经确认可以作为行政处罚的证据。
通过技术监控记录资料发现货运车辆涉嫌存在违法超限运输行为的，交通运输主管部门可以通过移动互联网应用程序、手机信息、邮寄等方式告知货运车辆所有人接受处理；无法通过上述方式告知的，可以通过浙江政务服务网依法公告的方式告知。
货运车辆所有人应当自收到通知之日起或者公告期满后十五日内，到本省范围内已联网的超限运输检测站点或者交通运输主管部门指定并公布的其他地点接受处理。
货运车辆所有人或者违法行为人逾期不按照规定接受处理的，交通运输主管部门根据技术监控记录资料，可以对违法超限运输车辆所有人作出处罚。
车辆超限运输检测技术监控设备记录收集的不按照规定车道行驶等违反道路交通安全规定行为的信息及证据，由公安机关交通管理部门依法处理。
日数余量 · 「十五日内」
-/
def check_d18ec3078464_40 := remaining .day 15
theorem rule_d18ec3078464_40 (used : Nat) :
    (∃ r : Int, check_d18ec3078464_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d18ec3078464_40 .day 14, check_d18ec3078464_40 .day 15, check_d18ec3078464_40 .day 16, check_d18ec3078464_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第四十八条　车辆进入收费站应当有序通行，按照规定交纳通行费，不得有下列行为：
（一）拒绝交费强行通过；
（二）以伪造、调换通行卡、屏蔽电子标签或者通行卡、更换或者遮挡车牌等方式逃交、少交通行费；
（三）故意堵塞收费车道；
（四）拒绝或者妨碍超限运输技术检测；
（五）其他扰乱收费公路收费管理秩序的行为。
禁止行为 · 「车辆进入收费站应当有序通行，按照规定交纳通行费，不得有下列行为：」
-/
def check_d18ec3078464_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d18ec3078464_48 (x1 x2 x3 x4 x5 : Bool) :
    check_d18ec3078464_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d18ec3078464_48, and_assoc]
example : (check_d18ec3078464_48 false false false false false, check_d18ec3078464_48 false false false false true, check_d18ec3078464_48 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十二条　高速公路经营管理者违反本条例第十八条第一款规定，未按照要求将养护年度计划报送备案的，由省交通运输主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d18ec3078464_52 := inBand 2000000 5000000
theorem rule_d18ec3078464_52 (fen : Nat) :
    check_d18ec3078464_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d18ec3078464_52 1999999, check_d18ec3078464_52 2000000, check_d18ec3078464_52 5000000, check_d18ec3078464_52 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十五条　高速公路经营管理者违反本条例第三十八条第二款规定，放行违法超限运输车辆进入高速公路的，由设区的市交通运输主管部门处二万元以上十万元以下罚款。
违法超限运输车辆强行驶入、堵塞车道等行为违反治安管理规定的，由公安机关依法处理。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d18ec3078464_55 := inBand 2000000 10000000
theorem rule_d18ec3078464_55 (fen : Nat) :
    check_d18ec3078464_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d18ec3078464_55 1999999, check_d18ec3078464_55 2000000, check_d18ec3078464_55 10000000, check_d18ec3078464_55 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十七条　高速公路经营管理者违反本条例第四十三条第二款规定，不如实上传收费、监控等运行信息，或者截留、拖延、少缴通行费的，由省交通运输主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d18ec3078464_57 := inBand 1000000 5000000
theorem rule_d18ec3078464_57 (fen : Nat) :
    check_d18ec3078464_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d18ec3078464_57 999999, check_d18ec3078464_57 1000000, check_d18ec3078464_57 5000000, check_d18ec3078464_57 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十八条　高速公路经营管理者违反本条例第四十九条第一款规定，公路服务区设施及服务不符合标准的，由设区的市交通运输主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款；擅自关闭高速公路服务区的，责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d18ec3078464_58 := inBand 2000000 5000000
theorem rule_d18ec3078464_58 (fen : Nat) :
    check_d18ec3078464_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d18ec3078464_58 1999999, check_d18ec3078464_58 2000000, check_d18ec3078464_58 5000000, check_d18ec3078464_58 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文
第四十三条　各级人民政府、有关部门及其工作人员有下列情形之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法发放农业机械财政补贴资金的；
（二）截留、挪用农业机械财政补贴资金的；
（三）违反法定权限和程序实施监督检查、行政处罚的；
（四）有其他徇私舞弊、滥用职权、玩忽职守行为的。
任一情形 · 「各级人民政府、有关部门及其工作人员有下列情形之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a49a5e793ab8_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a49a5e793ab8_43 (x1 x2 x3 x4 : Bool) :
    check_a49a5e793ab8_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a49a5e793ab8_43, and_assoc]
example : (check_a49a5e793ab8_43 false false false false, check_a49a5e793ab8_43 false false false true, check_a49a5e793ab8_43 true false false false) =
    (false, true, true) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第二十八条　违反本规定第十三条第二款规定，农药经营单位未如实记录高毒农药购买者身份信息和购买时间、品种、数量、用途，或者向未出示个人身份证明、其他有效证件的购买者销售高毒农药的，由农产品质量监督管理部门责令改正，处一千元以上一万元以下罚款。
农产品质量监督管理部门、市场监督管理部门发现违法使用高毒农药的，应当及时通报公安机关。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4523d33a27a3_28 := inBand 100000 1000000
theorem rule_4523d33a27a3_28 (fen : Nat) :
    check_4523d33a27a3_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4523d33a27a3_28 99999, check_4523d33a27a3_28 100000, check_4523d33a27a3_28 1000000, check_4523d33a27a3_28 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第二十九条　违反本规定第十四条规定，农产品生产经营者超范围、超标准使用农业投入品，将人用药、原料药或者危害人体健康的物质用于农产品生产、清洗、保鲜、包装和贮存的，由农产品质量监督管理部门、市场监督管理部门责令改正，可以处二千元以上二万元以下罚款，并由生产经营者对被污染的农产品进行无害化处理，不能无害化处理的予以监督销毁。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4523d33a27a3_29 := inBand 200000 2000000
theorem rule_4523d33a27a3_29 (fen : Nat) :
    check_4523d33a27a3_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4523d33a27a3_29 199999, check_4523d33a27a3_29 200000, check_4523d33a27a3_29 2000000, check_4523d33a27a3_29 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十条　违反本规定第十五条规定，规模农产品生产者未建立或者未按规定保存农产品生产记录，或者伪造、变造农产品生产记录的，由农产品质量监督管理部门责令限期改正；逾期不改正的，对农产品生产企业、农民专业合作社处二千元以上二万元以下罚款；对规模较大的农产品生产农户处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4523d33a27a3_30 := inBand 200000 2000000
theorem rule_4523d33a27a3_30 (fen : Nat) :
    check_4523d33a27a3_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4523d33a27a3_30 199999, check_4523d33a27a3_30 200000, check_4523d33a27a3_30 2000000, check_4523d33a27a3_30 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十一条　违反本规定第十六条第一款规定，规模农产品生产者和从事农产品收购的单位、个人未按照规定对其销售的农产品进行包装或者附加标识的，由农产品质量监督管理部门、市场监督管理部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4523d33a27a3_31 := inBand 50000 200000
theorem rule_4523d33a27a3_31 (fen : Nat) :
    check_4523d33a27a3_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4523d33a27a3_31 49999, check_4523d33a27a3_31 50000, check_4523d33a27a3_31 200000, check_4523d33a27a3_31 200001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十三条　违反本规定第二十条第二款规定，农产品批发、零售市场举办者未查验进入市场销售农产品的承诺达标合格证、其他质量安全合格证明，或者允许没有承诺达标合格证、其他质量安全合格证明的农产品以及检测不符合农产品质量安全标准的农产品进入市场销售的，由市场监督管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4523d33a27a3_33 := inBand 500000 5000000
theorem rule_4523d33a27a3_33 (fen : Nat) :
    check_4523d33a27a3_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4523d33a27a3_33 499999, check_4523d33a27a3_33 500000, check_4523d33a27a3_33 5000000, check_4523d33a27a3_33 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十四条　违反本规定第二十一条规定，农产品批发、零售市场举办者、农产品销售者未按规定对不合格农产品进行无害化处理或者销毁的，由市场监督管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4523d33a27a3_34 := inBand 500000 5000000
theorem rule_4523d33a27a3_34 (fen : Nat) :
    check_4523d33a27a3_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4523d33a27a3_34 499999, check_4523d33a27a3_34 500000, check_4523d33a27a3_34 5000000, check_4523d33a27a3_34 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十五条　农产品质量监督管理、市场监督管理等有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法开展农产品质量安全监督抽查的；
（二）未依法发布农产品质量安全信息的；
（三）对投诉、举报未按规定进行核实、处理的；
（四）发现违法行为不予查处，或者违法实施行政处罚的；
（五）未履行农产品质量安全监督管理职责导致发生农产品质量安全事故，或者缓报、瞒报、谎报农产品质量安全事故的；
（六）参与、包庇农产品质量安全违法行为，或者在查处农产品质量安全违法案件时收受贿赂的；
（七）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「农产品质量监督管理、市场监督管理等有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4523d33a27a3_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4523d33a27a3_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4523d33a27a3_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4523d33a27a3_35, and_assoc]
example : (check_4523d33a27a3_35 false false false false false false false, check_4523d33a27a3_35 false false false false false false true, check_4523d33a27a3_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文
第三十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_25fcea670052_31 := reached 20240901
theorem rule_25fcea670052_31 (d : Nat) (h : check_25fcea670052_31 d) (later : Nat) (le : d ≤ later) :
    check_25fcea670052_31 later := reached_later h le
example : ¬ check_25fcea670052_31 20240831 ∧ check_25fcea670052_31 20240901 := by
  unfold check_25fcea670052_31 reached
  decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第二十八条　村集体经济组织开展股份合作，应当按照尊重历史、照顾现实、男女平等、群众认可的原则，进行清产核资、界定村集体经济组织成员身份，并设置和量化股权。
股份合作实施方案依照本条例第二十条规定征求意见后，应当报乡镇人民政府（街道办事处）进行合法性审查。乡镇人民政府（街道办事处）应当在七个工作日内完成审查工作，对不符合法律、法规规定的实施方案，应当告知村集体经济组织进行修改。
经审查认定符合法律、法规规定的实施方案，经本集体经济组织成员大会应到成员三分之二以上通过后方可实施。通过后的实施方案应当报县（市、区）农业农村主管部门和乡镇人民政府（街道办事处）备案。
工作日数余量 · 「七个工作日内」
-/
def check_5d5bd3105c82_28 := remaining .workday 7
theorem rule_5d5bd3105c82_28 (used : Nat) :
    (∃ r : Int, check_5d5bd3105c82_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5d5bd3105c82_28 .workday 6, check_5d5bd3105c82_28 .workday 7, check_5d5bd3105c82_28 .workday 8, check_5d5bd3105c82_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第三十六条　有下列情形之一的，应当进行农村集体资产评估：
（一）以入股、合资、合作等方式经营农村集体资产的；
（二）转让农村集体资产的；
（三）因村集体经济组织合并、分立需要调整农村集体资产权属的；
（四）因村集体经济组织终止需要处分农村集体资产的；
（五）法律、法规规定需要进行农村集体资产评估的其他情形。
任一情形 · 「有下列情形之一的，应当进行农村集体资产评估：」
-/
def check_5d5bd3105c82_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5d5bd3105c82_36 (x1 x2 x3 x4 x5 : Bool) :
    check_5d5bd3105c82_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5d5bd3105c82_36, and_assoc]
example : (check_5d5bd3105c82_36 false false false false false, check_5d5bd3105c82_36 false false false false true, check_5d5bd3105c82_36 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第四十六条　违反本条例第十六条第一款规定，村集体经济组织经民主决策程序，以本集体资产为其他单位和个人的债务提供担保的，由县（市、区）农业农村主管部门对村集体经济组织处五万元以上二十万元以下罚款；村集体经济组织经营管理人员未经民主决策程序，以本集体资产为其他单位和个人的债务提供担保的，由县（市、区）农业农村主管部门对相关经营管理人员处一万元以上五万元以下罚款，有违法所得的，并处没收违法所得。
违反本条例第十六条第二款规定，强制村集体经济组织捐款捐助或者向村集体经济组织摊派的，由有权机关按照管理权限责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_5d5bd3105c82_46 := inBand 5000000 20000000
theorem rule_5d5bd3105c82_46 (fen : Nat) :
    check_5d5bd3105c82_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5d5bd3105c82_46 4999999, check_5d5bd3105c82_46 5000000, check_5d5bd3105c82_46 20000000, check_5d5bd3105c82_46 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第四十七条　违反本条例第二十三条规定，未建立财务会计档案管理制度或者不移交财务会计资料、财务印章的，由乡镇人民政府（街道办事处）责令限期改正；经责令移交仍拒不移交有关财务会计资料、财务印章的，由县（市、区）农业农村主管部门对直接负责的主管人员和其他直接责任人员处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_5d5bd3105c82_47 := inBand 200000 2000000
theorem rule_5d5bd3105c82_47 (fen : Nat) :
    check_5d5bd3105c82_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5d5bd3105c82_47 199999, check_5d5bd3105c82_47 200000, check_5d5bd3105c82_47 2000000, check_5d5bd3105c82_47 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第四十八条　违反本条例第二十五条规定，村集体经济组织未按时公开财务明细账目或者未按时公布重大财务事项的，由乡镇人民政府（街道办事处）责令限期改正；逾期不改正的，由县（市、区）农业农村主管部门对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5d5bd3105c82_48 := inBand 100000 500000
theorem rule_5d5bd3105c82_48 (fen : Nat) :
    check_5d5bd3105c82_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5d5bd3105c82_48 99999, check_5d5bd3105c82_48 100000, check_5d5bd3105c82_48 500000, check_5d5bd3105c82_48 500001) =
    (false, true, true, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第四十九条　违反本条例第十一条、第十七条、第二十条、第三十七条规定，村集体经济组织经营管理人员行使相关经营管理职能时未履行民主决策程序的，由乡镇人民政府（街道办事处）责令限期改正，由县（市、区）农业农村主管部门对相关经营管理人员处一万元以上五万元以下罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5d5bd3105c82_49 := inBand 1000000 5000000
theorem rule_5d5bd3105c82_49 (fen : Nat) :
    check_5d5bd3105c82_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5d5bd3105c82_49 999999, check_5d5bd3105c82_49 1000000, check_5d5bd3105c82_49 5000000, check_5d5bd3105c82_49 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文
第六条　设立合作社，应当具备下列条件：
（一）有五名以上符合法定条件的社员；
（二）有符合章程规定的社员出资；
（三）有社员共同制定的章程；
（四）有合作社名称；
（五）有符合本条例规定的组织机构；
（六）有生产经营服务场所和必要的生产经营服务条件。
全部条件 · 「设立合作社，应当具备下列条件：」
-/
def check_8f538e7242cf_6 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8f538e7242cf_6 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8f538e7242cf_6 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8f538e7242cf_6, and_assoc]
example : (check_8f538e7242cf_6 true true true true true true, check_8f538e7242cf_6 true true true true true false, check_8f538e7242cf_6 false true true true true true) =
    (true, false, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第十三条　开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当依照《中华人民共和国动物防疫法》的规定取得动物防疫条件合格证。
前款规定的场所建设前，开办者可以就场所选址、布局等涉及动物防疫条件的事项，向县级以上人民政府农业农村主管部门书面征询意见；农业农村主管部门应当在七个工作日内将意见书面告知开办者。
工作日数余量 · 「七个工作日内」
-/
def check_9948e00ffb02_13 := remaining .workday 7
theorem rule_9948e00ffb02_13 (used : Nat) :
    (∃ r : Int, check_9948e00ffb02_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9948e00ffb02_13 .workday 6, check_9948e00ffb02_13 .workday 7, check_9948e00ffb02_13 .workday 8, check_9948e00ffb02_13 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十一条　违反本条例第六条第二款规定，经营者未按照规定将动物防疫相关信息录入省动物防疫数字系统的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9948e00ffb02_31 := inBand 100000 1000000
theorem rule_9948e00ffb02_31 (fen : Nat) :
    check_9948e00ffb02_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9948e00ffb02_31 99999, check_9948e00ffb02_31 100000, check_9948e00ffb02_31 1000000, check_9948e00ffb02_31 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十二条　违反本条例第七条第一款规定，经营者从动物疫病风险区域调入、调出特定动物、动物产品的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9948e00ffb02_32 := inBand 1000000 10000000
theorem rule_9948e00ffb02_32 (fen : Nat) :
    check_9948e00ffb02_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9948e00ffb02_32 999999, check_9948e00ffb02_32 1000000, check_9948e00ffb02_32 10000000, check_9948e00ffb02_32 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十四条　违反本条例第二十一条第一款规定，经营者未按照规定将食用动物产品检验检疫信息录入省食品安全追溯系统的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9948e00ffb02_34 := inBand 100000 1000000
theorem rule_9948e00ffb02_34 (fen : Nat) :
    check_9948e00ffb02_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9948e00ffb02_34 99999, check_9948e00ffb02_34 100000, check_9948e00ffb02_34 1000000, check_9948e00ffb02_34 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十五条　违反本条例第二十二条第一款规定，经营者从省外调入动物、动物产品未按照规定备案的，由县级以上人民政府农业农村主管部门责令改正，处三千元以上三万元以下罚款。
违反本条例第二十二条第二款规定，经营者未按照规定报告动物调入情况的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_9948e00ffb02_35 := inBand 300000 3000000
theorem rule_9948e00ffb02_35 (fen : Nat) :
    check_9948e00ffb02_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_9948e00ffb02_35 299999, check_9948e00ffb02_35 300000, check_9948e00ffb02_35 3000000, check_9948e00ffb02_35 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十六条　违反本条例第二十三条第一款规定，经营者通过公路从省外调入动物、动物产品，未向公路动物防疫检查站报验的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9948e00ffb02_36 := inBand 500000 5000000
theorem rule_9948e00ffb02_36 (fen : Nat) :
    check_9948e00ffb02_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9948e00ffb02_36 499999, check_9948e00ffb02_36 500000, check_9948e00ffb02_36 5000000, check_9948e00ffb02_36 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十七条　违反本条例第二十四条规定，动物诊疗机构有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款：
（一）未按照规定悬挂动物诊疗许可证，公示从业人员基本情况和诊疗收费标准的；
（二）未按照规定报告动物疫病诊疗情况的；
（三）在动物诊疗区域内从事动物销售、美容、寄养等其他经营活动的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9948e00ffb02_37 := inBand 100000 500000
theorem rule_9948e00ffb02_37 (fen : Nat) :
    check_9948e00ffb02_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9948e00ffb02_37 99999, check_9948e00ffb02_37 100000, check_9948e00ffb02_37 500000, check_9948e00ffb02_37 500001) =
    (false, true, true, false) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_9948e00ffb02_39 := reached 20211001
theorem rule_9948e00ffb02_39 (d : Nat) (h : check_9948e00ffb02_39 d) (later : Nat) (le : d ≤ later) :
    check_9948e00ffb02_39 later := reached_later h le
example : ¬ check_9948e00ffb02_39 20210930 ∧ check_9948e00ffb02_39 20211001 := by
  unfold check_9948e00ffb02_39 reached
  decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第二十一条　劳动人事争议仲裁委员会应当自收到当事人提交的仲裁申请后五日内作出决定。对符合法定条件的，应当登记立案；需要补充相关材料的，应当一次性书面告知需要补正的内容；决定不予受理的，应当书面通知申请人，并说明理由。
对劳动人事争议仲裁委员会不予受理或者逾期未作出决定的，申请人可以就该劳动人事争议事项向人民法院提起诉讼。
日数余量 · 「五日内」
-/
def check_ab03911eb670_21 := remaining .day 5
theorem rule_ab03911eb670_21 (used : Nat) :
    (∃ r : Int, check_ab03911eb670_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ab03911eb670_21 .day 4, check_ab03911eb670_21 .day 5, check_ab03911eb670_21 .day 6, check_ab03911eb670_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第三十九条　劳动人事争议案件符合下列情形之一的，可以适用简易程序：
（一）权利义务明确、事实清楚的；
（二）对劳动人事争议调解组织制作的调解协议，双方当事人申请仲裁审查确认的；
（三）双方当事人同意适用简易程序的。
适用简易程序的，可以由一名仲裁员独任仲裁，并可以根据案件情况灵活确定答辩期限、举证期限、开庭日期、审理方式、文书制作、送达等事项。简易程序案件应当自受理之日起三十日内结案。
审理过程中发现不宜适用简易程序的，应当转为普通程序进行审理。审理期限自受理仲裁申请之日起计算。
日数余量 · 「自受理之日起三十日内」
-/
def check_ab03911eb670_39 := remaining .day 30
theorem rule_ab03911eb670_39 (used : Nat) :
    (∃ r : Int, check_ab03911eb670_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ab03911eb670_39 .day 29, check_ab03911eb670_39 .day 30, check_ab03911eb670_39 .day 31, check_ab03911eb670_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第四十四条　仲裁参与人以及其他人员有下列行为之一的，劳动人事争议仲裁委员会可以给予批评教育、责令改正，并可以移交相关部门依法予以处理：
（一）以暴力、威胁或者其他方法阻碍仲裁工作人员履行职责的；
（二）扰乱或者教唆、煽动当事人扰乱仲裁秩序的；
（三）对仲裁工作人员、证人、鉴定人进行打击报复的。
任一情形 · 「仲裁参与人以及其他人员有下列行为之一的，劳动人事争议仲裁委员会可以给予批评教育、责令改正，并可以移交相关部门依法予以处理：」
-/
def check_ab03911eb670_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ab03911eb670_44 (x1 x2 x3 : Bool) :
    check_ab03911eb670_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ab03911eb670_44, and_assoc]
example : (check_ab03911eb670_44 false false false, check_ab03911eb670_44 false false true, check_ab03911eb670_44 true false false) =
    (false, true, true) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第四十六条　调解组织、仲裁机构的调解员、仲裁员以及其他工作人员在解决劳动人事争议案件中有下列行为之一的，劳动人事争议调解组织或者劳动人事争议仲裁委员会应当予以解聘，并可以移交所在单位或者相关部门依法予以处理：
（一）不按规定受理劳动人事争议申请，或者不按规定时限和程序处理劳动人事争议案件，情节严重的；
（二）隐瞒、伪造证据的；
（三）与当事人串通，损害国家、集体或者第三人利益的；
（四）接受当事人、代理人请客送礼或者牟取其他不正当利益的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「调解组织、仲裁机构的调解员、仲裁员以及其他工作人员在解决劳动人事争议案件中有下列行为之一的，劳动人事争议调解组织或者劳动人事争议仲裁委员会应当予以解聘，并可以移交所在单位或者相关部门依法予以处理：」
-/
def check_ab03911eb670_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ab03911eb670_46 (x1 x2 x3 x4 x5 : Bool) :
    check_ab03911eb670_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ab03911eb670_46, and_assoc]
example : (check_ab03911eb670_46 false false false false false, check_ab03911eb670_46 false false false false true, check_ab03911eb670_46 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第二十二条　投诉事项有下列情形之一的，人力资源社会保障主管部门不予受理，并及时书面告知投诉人：
（一）投诉事项不属于劳动保障监察范围的；
（二）投诉事项应当或者已经按照劳动争议处理程序申请仲裁，或者已经提起劳动争议诉讼的；
（三）投诉人不提供被投诉用人单位的名称、住所以及合法权益受侵害的事实等基本情况的。
任一情形 · 「投诉事项有下列情形之一的，人力资源社会保障主管部门不予受理，并及时书面告知投诉人：」
-/
def check_6dd90267e2bc_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6dd90267e2bc_22 (x1 x2 x3 : Bool) :
    check_6dd90267e2bc_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6dd90267e2bc_22, and_assoc]
example : (check_6dd90267e2bc_22 false false false, check_6dd90267e2bc_22 false false true, check_6dd90267e2bc_22 true false false) =
    (false, true, true) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第二十九条　人力资源社会保障主管部门在查处劳动保障违法行为时，在证据可能灭失或者事后难以取得的情况下，经本部门负责人批准，可以先行登记保存，并应当在七日内依法作出处理决定。当事人不得销毁或者转移登记保存的证据。
日数余量 · 「七日内」
-/
def check_6dd90267e2bc_29 := remaining .day 7
theorem rule_6dd90267e2bc_29 (used : Nat) :
    (∃ r : Int, check_6dd90267e2bc_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6dd90267e2bc_29 .day 6, check_6dd90267e2bc_29 .day 7, check_6dd90267e2bc_29 .day 8, check_6dd90267e2bc_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第三十条　人力资源社会保障主管部门立案查处的劳动保障违法案件，应当在六十个工作日内完成调查；情况复杂的，经人力资源社会保障主管部门负责人批准，可以延长三十个工作日。
因当事人逃匿、无法取得相关证据或者其他法定事由，致使调查无法进行的，经本级人力资源社会保障主管部门负责人批准，中止案件的调查。中止调查的情形消除后，人力资源社会保障主管部门应当恢复调查。自恢复调查之日起，调查期限继续计算。
延长调查期限和中止调查的案件有投诉人的，人力资源社会保障主管部门应当自批准延长调查期限或者中止调查之日起三日内书面告知投诉人。
工作日数余量 · 「六十个工作日内」
-/
def check_6dd90267e2bc_30 := remaining .workday 60
theorem rule_6dd90267e2bc_30 (used : Nat) :
    (∃ r : Int, check_6dd90267e2bc_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_6dd90267e2bc_30 .workday 59, check_6dd90267e2bc_30 .workday 60, check_6dd90267e2bc_30 .workday 61, check_6dd90267e2bc_30 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第三十二条　上级人力资源社会保障主管部门应当加强对下级人力资源社会保障主管部门劳动保障监察工作的监督、指导和协调。
人力资源社会保障主管部门作出行政处罚决定，应当在十个工作日内报上一级人力资源社会保障主管部门备案。涉及重大劳动保障违法行为的，应当随时报告。
本级人民政府和上级人力资源社会保障主管部门经审查发现人力资源社会保障主管部门作出的行政处理决定和行政处罚决定违法或者不当的，应当责令限期纠正；逾期不纠正的，有权予以变更或者撤销。
工作日数余量 · 「十个工作日内」
-/
def check_6dd90267e2bc_32 := remaining .workday 10
theorem rule_6dd90267e2bc_32 (used : Nat) :
    (∃ r : Int, check_6dd90267e2bc_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6dd90267e2bc_32 .workday 9, check_6dd90267e2bc_32 .workday 10, check_6dd90267e2bc_32 .workday 11, check_6dd90267e2bc_32 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第三十六条　有下列行为之一的，由人力资源社会保障主管部门责令限期改正，并处以二千元以上二万元以下的罚款：
（一）阻挠劳动保障监察员依法进入工作场所检查、调查的；
（二）销毁或者转移先行登记保存证据的；
（三）拒不执行劳动保障监察询问通知书的。
任一情形 · 「有下列行为之一的，由人力资源社会保障主管部门责令限期改正，并处以二千元以上二万元以下的罚款：」
-/
def check_6dd90267e2bc_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6dd90267e2bc_36 (x1 x2 x3 : Bool) :
    check_6dd90267e2bc_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6dd90267e2bc_36, and_assoc]
example : (check_6dd90267e2bc_36 false false false, check_6dd90267e2bc_36 false false true, check_6dd90267e2bc_36 true false false) =
    (false, true, true) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第三十七条　人力资源社会保障主管部门、劳动保障监察机构或者劳动保障监察员有下列行为之一的，对该部门或者机构直接负责的主管人员和有关责任人员或者该劳动保障监察员依法给予处分：
（一）利用职权谋取私利的；
（二）泄露被检查单位商业秘密的；
（三）泄露举报人有关情况的；
（四）不依法受理投诉或者受理投诉后不及时处理的；
（五）有其他徇私舞弊、滥用职权、玩忽职守行为的。
任一情形 · 「人力资源社会保障主管部门、劳动保障监察机构或者劳动保障监察员有下列行为之一的，对该部门或者机构直接负责的主管人员和有关责任人员或者该劳动保障监察员依法给予处分：」
-/
def check_6dd90267e2bc_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6dd90267e2bc_37 (x1 x2 x3 x4 x5 : Bool) :
    check_6dd90267e2bc_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6dd90267e2bc_37, and_assoc]
example : (check_6dd90267e2bc_37 false false false false false, check_6dd90267e2bc_37 false false false false true, check_6dd90267e2bc_37 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文
第五十九条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_52971fd3a364_59 := reached 20210701
theorem rule_52971fd3a364_59 (d : Nat) (h : check_52971fd3a364_59 d) (later : Nat) (le : d ≤ later) :
    check_52971fd3a364_59 later := reached_later h le
example : ¬ check_52971fd3a364_59 20210630 ∧ check_52971fd3a364_59 20210701 := by
  unfold check_52971fd3a364_59 reached
  decide

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文
第三十五条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_eeb3a9097f59_35 := reached 20181201
theorem rule_eeb3a9097f59_35 (d : Nat) (h : check_eeb3a9097f59_35 d) (later : Nat) (le : d ≤ later) :
    check_eeb3a9097f59_35 later := reached_later h le
example : ¬ check_eeb3a9097f59_35 20181130 ∧ check_eeb3a9097f59_35 20181201 := by
  unfold check_eeb3a9097f59_35 reached
  decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文
第二十条　有下列情形之一的单位和个人，由保护区管理机构予以表彰、奖励：
（一）从事保护区保护、建设和管理工作成绩显著的；
（二）研究贝藻类、海洋性鸟类、野生水仙花及其生态环境获得重要成果的；
（三）开展保护区宣传教育工作成绩突出的。
任一情形 · 「有下列情形之一的单位和个人，由保护区管理机构予以表彰、奖励：」
-/
def check_c28bcea0a3d9_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c28bcea0a3d9_20 (x1 x2 x3 : Bool) :
    check_c28bcea0a3d9_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c28bcea0a3d9_20, and_assoc]
example : (check_c28bcea0a3d9_20 false false false, check_c28bcea0a3d9_20 false false true, check_c28bcea0a3d9_20 true false false) =
    (false, true, true) := by decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文
第二十三条　违反本条例第十六条第三款规定，在保护区内采集野生水仙花、挖礁捡拾鸟蛋、捕捉鸟类、在野外燃烧废弃物的，由保护区管理机构责令停止违法行为，赔偿损失，没收非法所得，可并处三百元以上二千元以下罚款；情节严重的，并处二千元以上一万元以下罚款。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def check_c28bcea0a3d9_23 := inBand 30000 200000
theorem rule_c28bcea0a3d9_23 (fen : Nat) :
    check_c28bcea0a3d9_23 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (check_c28bcea0a3d9_23 29999, check_c28bcea0a3d9_23 30000, check_c28bcea0a3d9_23 200000, check_c28bcea0a3d9_23 200001) =
    (false, true, true, false) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第十六条　历史文化名城、街区、名镇、名村经批准公布后，所在地城市、县级人民政府应当自批准公布之日起三十日内通过政府门户网站、现场公告牌、新闻媒体等形式，向社会公布经依法批准的保护范围。
历史文化名城、街区、名镇、名村所在地城市、县级人民政府，应当自批准公布之日起一年内组织编制完成相应的保护规划，并报送省人民政府审批。
日数余量 · 「自批准公布之日起三十日内」
-/
def check_40b7dda35bc5_16 := remaining .day 30
theorem rule_40b7dda35bc5_16 (used : Nat) :
    (∃ r : Int, check_40b7dda35bc5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_40b7dda35bc5_16 .day 29, check_40b7dda35bc5_16 .day 30, check_40b7dda35bc5_16 .day 31, check_40b7dda35bc5_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第四十六条　违反本条例规定，在历史文化名城、街区、名镇、名村保护范围内有下列行为之一的，由城市、县人民政府城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的。
在历史文化街区、名镇、名村核心保护范围内实施前款所列行为，造成严重后果的，对单位并处七十万元以上一百万元以下的罚款，对个人并处七万元以上十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_40b7dda35bc5_46 := inBand 50000000 100000000
theorem rule_40b7dda35bc5_46 (fen : Nat) :
    check_40b7dda35bc5_46 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_40b7dda35bc5_46 49999999, check_40b7dda35bc5_46 50000000, check_40b7dda35bc5_46 100000000, check_40b7dda35bc5_46 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第四十七条　违反本条例规定，在历史建筑内堆放易燃、易爆和腐蚀性的物品，或者拆卸、转让历史建筑的构件的，由城市、县人民政府城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_40b7dda35bc5_47 := inBand 5000000 10000000
theorem rule_40b7dda35bc5_47 (fen : Nat) :
    check_40b7dda35bc5_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_40b7dda35bc5_47 4999999, check_40b7dda35bc5_47 5000000, check_40b7dda35bc5_47 10000000, check_40b7dda35bc5_47 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第五十条　违反本条例规定，县级以上人民政府及其城乡建设主管部门、文物主管部门以及其他有关部门的工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不依法履行审批职责的；
（二）发现违法行为不依法查处的；
（三）不依法履行监督管理职责的；
（四）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「违反本条例规定，县级以上人民政府及其城乡建设主管部门、文物主管部门以及其他有关部门的工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_40b7dda35bc5_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_40b7dda35bc5_50 (x1 x2 x3 x4 : Bool) :
    check_40b7dda35bc5_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_40b7dda35bc5_50, and_assoc]
example : (check_40b7dda35bc5_50 false false false false, check_40b7dda35bc5_50 false false false true, check_40b7dda35bc5_50 true false false false) =
    (false, true, true) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第三十三条　选民名单应当在选举日的二十日以前公布。实行凭选民证参加投票选举的，应当发给选民证。
对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向所在地基层人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_9ec180083ac7_33 := remaining .day 5
theorem rule_9ec180083ac7_33 (used : Nat) :
    (∃ r : Int, check_9ec180083ac7_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9ec180083ac7_33 .day 4, check_9ec180083ac7_33 .day 5, check_9ec180083ac7_33 .day 6, check_9ec180083ac7_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文
第十七条　对违法行政执法行为，司法行政部门通知限期纠正的，应当制作《行政执法监督通知书》；县级以上人民政府依法予以变更或者撤销的，应当制作《行政执法监督决定书》。
有关人民政府和工作部门应当自收到《行政执法监督通知书》或者《行政执法监督决定书》之日起三十日内书面报告落实情况。
日数余量 · 「自收到《行政执法监督通知书》或者《行政执法监督决定书》之日起三十日内」
-/
def check_2df6c33edfb3_17 := remaining .day 30
theorem rule_2df6c33edfb3_17 (used : Nat) :
    (∃ r : Int, check_2df6c33edfb3_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2df6c33edfb3_17 .day 29, check_2df6c33edfb3_17 .day 30, check_2df6c33edfb3_17 .day 31, check_2df6c33edfb3_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文
第二十条　行政执法机关违反本条例规定，有下列情形之一的，由有关人民政府给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未执行行政执法公示、执法全过程记录和重大行政执法决定法制审核制度的；
（二）指派不具备行政执法资格的人员从事行政执法活动，不予改正的；
（三）未依法组织举行听证会或者有其他违反法定程序行为的；
（四）不执行行政裁量权基准，造成严重后果的；
（五）不履行法定职责或者越权执法，造成严重后果的；
（六）未按照《行政执法监督通知书》要求及时纠错或者不执行《行政执法监督决定书》，经督促不予改正的；
（七）不执行行政执法争议协调决定，经督促不予改正的；
（八）拒绝或者阻碍行政执法监督人员依法履行监督职责的；
（九）法律、法规规定的其他情形。
任一情形 · 「行政执法机关违反本条例规定，有下列情形之一的，由有关人民政府给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_2df6c33edfb3_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2df6c33edfb3_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2df6c33edfb3_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2df6c33edfb3_20, and_assoc]
example : (check_2df6c33edfb3_20 false false false false false false false false false, check_2df6c33edfb3_20 false false false false false false false false true, check_2df6c33edfb3_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文
第二十一条　行政执法人员有下列情形之一的，由省司法行政部门或者其委托的设区的市、县（市、区）人民政府司法行政部门按照有关规定暂扣或者收缴其行政执法证件，并由有权机关依法给予处分：
（一）滥用职权或者玩忽职守的；
（二）利用职权谋取私利，或者有其他侵犯公民、法人和其他组织合法权益的行为的；
（三）对投诉、举报违法执法活动以及申请行政复议和提起行政诉讼的公民、法人或者其他组织打击报复的；
（四）有其他违法执法行为，经督促不予改正的。
任一情形 · 「行政执法人员有下列情形之一的，由省司法行政部门或者其委托的设区的市、县（市、区）人民政府司法行政部门按照有关规定暂扣或者收缴其行政执法证件，并由有权机关依法给予处分：」
-/
def check_2df6c33edfb3_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2df6c33edfb3_21 (x1 x2 x3 x4 : Bool) :
    check_2df6c33edfb3_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2df6c33edfb3_21, and_assoc]
example : (check_2df6c33edfb3_21 false false false false, check_2df6c33edfb3_21 false false false true, check_2df6c33edfb3_21 true false false false) =
    (false, true, true) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第十二条　有下列情形之一，误导消费者或者相关公众的，可以认定为引人误解的商业宣传：
（一）对商品作片面的宣传报道、声明性公告或者对比；
（二）使用第三方的数据、结论等不完全引用或者忽略必要前提条件；
（三）将科学上未定论的观点、现象作为定论的事实用于商品宣传；
（四）将特定条件下形成的结论作为普遍性结论对商品进行宣传；
（五）使用歧义性语言进行商业宣传；
（六）其他足以引人误解的商业宣传。
任一情形 · 「有下列情形之一，误导消费者或者相关公众的，可以认定为引人误解的商业宣传：」
-/
def check_72fef06329bb_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_72fef06329bb_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_72fef06329bb_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_72fef06329bb_12, and_assoc]
example : (check_72fef06329bb_12 false false false false false false, check_72fef06329bb_12 false false false false false true, check_72fef06329bb_12 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第二十七条　单位或者个人违反本条例第十条第二款规定收受贿赂，为经营者谋取交易机会或者竞争优势的，由监督检查部门没收违法所得，对单位处十万元以上三百万元以下罚款，对个人处五万元以上五十万元以下罚款。
依法履行公职的人员违反本条例第十条第二款规定收受贿赂的，由有权机关依法处理。
罚款区间 · 「十万元以上三百万元以下罚款」
-/
def check_72fef06329bb_27 := inBand 10000000 300000000
theorem rule_72fef06329bb_27 (fen : Nat) :
    check_72fef06329bb_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 290000000 :=
  offset_iff 10000000 300000000 fen (by decide)
example : (check_72fef06329bb_27 9999999, check_72fef06329bb_27 10000000, check_72fef06329bb_27 300000000, check_72fef06329bb_27 300000001) =
    (false, true, true, false) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第二十九条　经营者违反本条例第十六条规定，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉的，由监督检查部门责令停止违法行为、消除影响，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_72fef06329bb_29 := inBand 10000000 50000000
theorem rule_72fef06329bb_29 (fen : Nat) :
    check_72fef06329bb_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_72fef06329bb_29 9999999, check_72fef06329bb_29 10000000, check_72fef06329bb_29 50000000, check_72fef06329bb_29 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第三十条　经营者违反本条例第十七条规定，实施妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行行为的，由监督检查部门责令停止违法行为，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_72fef06329bb_30 := inBand 10000000 50000000
theorem rule_72fef06329bb_30 (fen : Nat) :
    check_72fef06329bb_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_72fef06329bb_30 9999999, check_72fef06329bb_30 10000000, check_72fef06329bb_30 50000000, check_72fef06329bb_30 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第三十一条　监督检查部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理：
（一）违法进行检查或者违法采取行政强制措施的；
（二）罚款不使用法定票据或者没收财物不制作没收清单的；
（三）截留、挪用、私分或者变相私分罚款、没收财物的；
（四）支持、包庇不正当竞争行为的；
（五）泄露或者非法向他人提供调查过程中知悉的个人信息和商业秘密的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「监督检查部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理：」
-/
def check_72fef06329bb_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_72fef06329bb_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_72fef06329bb_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_72fef06329bb_31, and_assoc]
example : (check_72fef06329bb_31 false false false false false false, check_72fef06329bb_31 false false false false false true, check_72fef06329bb_31 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第九条　任何单位和个人不得从事无合法来源证明进口货物经营行为。
本规定所称的无合法来源证明进口货物经营行为，是指从事经营活动的单位或者个人，在被行政执法部门检查之日起七个工作日内或者行政执法部门同意的延长期限内，对其所运输、储存、销售的进口货物不能出具合法来源证明，但无法按照走私违法犯罪查处的行为。行政执法部门同意延长的期限最长不得超过二十日。
经营单位或者个人运输、储存、销售成品油，在被检查时既不能按照前款规定出示合法来源进口证明，也不能出示出库单、运单、购买发票等境内成品油的合法有效证明，同时无法按照走私违法犯罪行为查处的，按照无合法来源证明进口成品油经营行为查处。
工作日数余量 · 「七个工作日内」
-/
def check_c5e39e511937_9 := remaining .workday 7
theorem rule_c5e39e511937_9 (used : Nat) :
    (∃ r : Int, check_c5e39e511937_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c5e39e511937_9 .workday 6, check_c5e39e511937_9 .workday 7, check_c5e39e511937_9 .workday 8, check_c5e39e511937_9 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第十九条　承担反走私综合治理职责的单位及其工作人员有下列行为之一的，由有权机关按照管理权限责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定履行反走私综合治理职责的；
（二）违法处理涉案财物的；
（三）包庇、纵容经营无合法来源证明进口货物等违法行为的；
（四）泄露举报人信息的；
（五）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「承担反走私综合治理职责的单位及其工作人员有下列行为之一的，由有权机关按照管理权限责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_c5e39e511937_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c5e39e511937_19 (x1 x2 x3 x4 x5 : Bool) :
    check_c5e39e511937_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c5e39e511937_19, and_assoc]
example : (check_c5e39e511937_19 false false false false false, check_c5e39e511937_19 false false false false true, check_c5e39e511937_19 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第二十条　本规定自2019年9月1日起施行。
施行日 · 「本规定自2019年9月1日起施行。」
-/
def check_c5e39e511937_20 := reached 20190901
theorem rule_c5e39e511937_20 (d : Nat) (h : check_c5e39e511937_20 d) (later : Nat) (le : d ≤ later) :
    check_c5e39e511937_20 later := reached_later h le
example : ¬ check_c5e39e511937_20 20190831 ∧ check_c5e39e511937_20 20190901 := by
  unfold check_c5e39e511937_20 reached
  decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文
第四十五条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_df5b44209454_45 := reached 20260601
theorem rule_df5b44209454_45 (d : Nat) (h : check_df5b44209454_45 d) (later : Nat) (le : d ≤ later) :
    check_df5b44209454_45 later := reached_later h le
example : ¬ check_df5b44209454_45 20260531 ∧ check_df5b44209454_45 20260601 := by
  unfold check_df5b44209454_45 reached
  decide

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文
第三十九条　县级以上人民政府可再生能源综合管理部门和其他有关部门及机构违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不依法实施行政许可的；
（二）不依法及时查处违法行为的；
（三）违反法定权限和程序实施监督检查、行政处罚的；
（四）违反专项资金使用和管理规定的；
（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
任一情形 · 「县级以上人民政府可再生能源综合管理部门和其他有关部门及机构违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b1a3141355f3_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b1a3141355f3_39 (x1 x2 x3 x4 x5 : Bool) :
    check_b1a3141355f3_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b1a3141355f3_39, and_assoc]
example : (check_b1a3141355f3_39 false false false false false, check_b1a3141355f3_39 false false false false true, check_b1a3141355f3_39 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第九条　法人或者其他组织申请设立司法鉴定机构的，应当具备下列条件：
（一）符合规范的名称和符合司法鉴定要求的执业场所；
（二）明确的业务范围；
（三）人民币五十万元以上的资金；
（四）在业务范围内进行鉴定所必需的仪器、设备；
（五）在业务范围内进行鉴定所必需的依法通过计量认证或者实验室认可的检测实验室；
（六）每项鉴定业务有三名以上司法鉴定人。
全部条件 · 「法人或者其他组织申请设立司法鉴定机构的，应当具备下列条件：」
-/
def check_e4ea9ff0f7c0_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_e4ea9ff0f7c0_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e4ea9ff0f7c0_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_e4ea9ff0f7c0_9, and_assoc]
example : (check_e4ea9ff0f7c0_9 true true true true true true, check_e4ea9ff0f7c0_9 true true true true true false, check_e4ea9ff0f7c0_9 false true true true true true) =
    (true, false, false) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第十一条　法人或者其他组织申请设立司法鉴定机构的，应当向所在地设区的市司法行政部门提交书面材料，由设区的市司法行政部门报省司法行政部门审核。省司法行政部门应当自收到申请材料之日起二十个工作日内作出决定，对符合条件的，予以登记，颁发《司法鉴定许可证》；对不符合条件的，作出不予登记的书面决定并说明理由。
司法鉴定机构申请设立分支机构的，分支机构应当符合本条例第九条规定的条件，并按本条前款规定的程序报省司法行政部门审核。
工作日数余量 · 「自收到申请材料之日起二十个工作日内」
-/
def check_e4ea9ff0f7c0_11 := remaining .workday 20
theorem rule_e4ea9ff0f7c0_11 (used : Nat) :
    (∃ r : Int, check_e4ea9ff0f7c0_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_e4ea9ff0f7c0_11 .workday 19, check_e4ea9ff0f7c0_11 .workday 20, check_e4ea9ff0f7c0_11 .workday 21, check_e4ea9ff0f7c0_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第十五条　司法鉴定机构和司法鉴定人有下列情形之一的，省司法行政部门应当予以注销登记：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者停止执业的；
（三）《司法鉴定许可证》、《司法鉴定人执业证》有效期届满未申请延续的；
（四）司法鉴定人执业的司法鉴定机构注销或者被撤销的；
（五）登记事项发生变化，不符合设立条件的；
（六）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构和司法鉴定人有下列情形之一的，省司法行政部门应当予以注销登记：」
-/
def check_e4ea9ff0f7c0_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e4ea9ff0f7c0_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e4ea9ff0f7c0_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e4ea9ff0f7c0_15, and_assoc]
example : (check_e4ea9ff0f7c0_15 false false false false false false, check_e4ea9ff0f7c0_15 false false false false false true, check_e4ea9ff0f7c0_15 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第三十三条　有下列情形之一的，司法鉴定机构不得受理鉴定委托：
（一）委托事项超出本机构业务范围的；
（二）鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定事项的用途不合法或者违背社会公德的；
（四）鉴定要求不符合鉴定执业规则或者相关技术规范的；
（五）鉴定要求超出本机构技术条件和鉴定能力的；
（六）其他不符合法律、法规规定情形的。
对不予受理的鉴定委托，司法鉴定机构应当在七日内书面告知委托人，说明理由并退还鉴定材料。
日数余量 · 「七日内」
-/
def check_e4ea9ff0f7c0_33 := remaining .day 7
theorem rule_e4ea9ff0f7c0_33 (used : Nat) :
    (∃ r : Int, check_e4ea9ff0f7c0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e4ea9ff0f7c0_33 .day 6, check_e4ea9ff0f7c0_33 .day 7, check_e4ea9ff0f7c0_33 .day 8, check_e4ea9ff0f7c0_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第三十五条　司法鉴定机构应当在与委托人签订司法鉴定协议书之日起三十日内完成委托事项的鉴定。
鉴定事项涉及复杂、疑难、特殊技术问题或者检验过程需要较长时间的，经本司法鉴定机构负责人批准，可以延长鉴定时间；延长时间一般不得超过三十日。
司法鉴定机构与委托人对完成鉴定的时限另有约定的，从其约定。
在鉴定过程中补充或者重新提取鉴定材料所需时间，不计入鉴定时限。
日数余量 · 「三十日内」
-/
def check_e4ea9ff0f7c0_35 := remaining .day 30
theorem rule_e4ea9ff0f7c0_35 (used : Nat) :
    (∃ r : Int, check_e4ea9ff0f7c0_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4ea9ff0f7c0_35 .day 29, check_e4ea9ff0f7c0_35 .day 30, check_e4ea9ff0f7c0_35 .day 31, check_e4ea9ff0f7c0_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第四十四条　司法鉴定机构有下列情形之一的，由省、设区的市司法行政部门给予警告，并责令改正：
（一）未按规定履行对司法鉴定人助理的管理职责，造成后果的；
（二）无正当理由，未按规定组织本机构司法鉴定人参加教育培训的；
（三）无正当理由，未按规定提交司法鉴定年度执业情况报告的。
任一情形 · 「司法鉴定机构有下列情形之一的，由省、设区的市司法行政部门给予警告，并责令改正：」
-/
def check_e4ea9ff0f7c0_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4ea9ff0f7c0_44 (x1 x2 x3 : Bool) :
    check_e4ea9ff0f7c0_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4ea9ff0f7c0_44, and_assoc]
example : (check_e4ea9ff0f7c0_44 false false false, check_e4ea9ff0f7c0_44 false false true, check_e4ea9ff0f7c0_44 true false false) =
    (false, true, true) := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文
第十四条　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会工作机构征求意见；专门委员会或者常务委员会工作机构应当在五日内将意见回复报告机关。
人民政府、监察委员会、人民法院或者人民检察院根据有关专门委员会或者常务委员会工作机构的意见，对专项工作报告进行修改后，在常务委员会举行会议的十日前送交常务委员会；未按照规定时间送交的，主任会议可以要求作出说明并决定是否列入本次常务委员会会议议程。
常务委员会办事机构应当在常务委员会举行会议的七日前，将专项工作报告发给常务委员会组成人员。
临时确定的监督议题，可以不适用本条规定的时限。
日数余量 · 「五日内」
-/
def check_7dd7269b174e_14 := remaining .day 5
theorem rule_7dd7269b174e_14 (used : Nat) :
    (∃ r : Int, check_7dd7269b174e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7dd7269b174e_14 .day 4, check_7dd7269b174e_14 .day 5, check_7dd7269b174e_14 .day 6, check_7dd7269b174e_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文
第五十七条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_7dd7269b174e_57 := reached 20250601
theorem rule_7dd7269b174e_57 (d : Nat) (h : check_7dd7269b174e_57 d) (later : Nat) (le : d ≤ later) :
    check_7dd7269b174e_57 later := reached_later h le
example : ¬ check_7dd7269b174e_57 20250531 ∧ check_7dd7269b174e_57 20250601 := by
  unfold check_7dd7269b174e_57 reached
  decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文
第八条　下列合同采用格式条款的，经营者应当在开始使用该格式条款之日起三十日内将合同样本报核发其营业执照的市场监督管理部门备案：
（一）房屋买卖、租赁及其居间、委托合同；
（二）物业管理、住宅装修装饰合同；
（三）旅游合同；
（四）供用电、水、热、气合同；
（五）有线电视、邮政、电信合同；
（六）消费贷款、人身财产保险合同；
（七）旅客运输合同；
（八）省人民政府规定应当备案的其他含有格式条款的合同。
日数余量 · 「三十日内」
-/
def check_268cbc456468_8 := remaining .day 30
theorem rule_268cbc456468_8 (used : Nat) :
    (∃ r : Int, check_268cbc456468_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_268cbc456468_8 .day 29, check_268cbc456468_8 .day 30, check_268cbc456468_8 .day 31, check_268cbc456468_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文
第二十三条　市场监督管理部门和其他有关行政主管部门的工作人员有下列行为之一的，依法给予处分：
（一）未按规定提供企业信用信息查询服务的；
（二）违法实施行政强制措施和行政处罚的；
（三）未按规定将涉嫌刑事犯罪的合同违法案件移送司法机关的；
（四）收受贿赂的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市场监督管理部门和其他有关行政主管部门的工作人员有下列行为之一的，依法给予处分：」
-/
def check_268cbc456468_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_268cbc456468_23 (x1 x2 x3 x4 x5 : Bool) :
    check_268cbc456468_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_268cbc456468_23, and_assoc]
example : (check_268cbc456468_23 false false false false false, check_268cbc456468_23 false false false false true, check_268cbc456468_23 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第二十条　转移工业固体废物、建筑垃圾、危险废物的，相关固体废物的产生、收集、贮存、运输、利用、处置单位应当通过省固体废物治理系统填写、运行电子转移联单。确因特殊原因无法填写、运行电子转移联单的，可以先使用纸质转移联单，并于转移活动完成后十个工作日内补录电子转移联单。
承运人应当核实固体废物转移联单，没有转移联单的，不得运输。采用联运方式转移固体废物的，前一承运人和后一承运人应当明确运输交接的时间和地点；后一承运人应当核实转移联单确定的移出人信息、前一承运人信息以及固体废物相关信息。
工业固体废物、建筑垃圾电子转移联单的填写、运行办法，由省生态环境、住房城乡建设主管部门分别会同有关部门制定。危险废物电子转移联单的填写、运行，按照国家有关规定执行。
工作日数余量 · 「十个工作日内」
-/
def check_309bb9be6370_20 := remaining .workday 10
theorem rule_309bb9be6370_20 (used : Nat) :
    (∃ r : Int, check_309bb9be6370_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_309bb9be6370_20 .workday 9, check_309bb9be6370_20 .workday 10, check_309bb9be6370_20 .workday 11, check_309bb9be6370_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第五十七条　违反本条例第十二条第四款规定，在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，建设固体废物集中贮存、利用、处置设施或者场所的，由生态环境主管部门责令改正，没收违法所得，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_309bb9be6370_57 := inBand 10000000 100000000
theorem rule_309bb9be6370_57 (fen : Nat) :
    check_309bb9be6370_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_309bb9be6370_57 9999999, check_309bb9be6370_57 10000000, check_309bb9be6370_57 100000000, check_309bb9be6370_57 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第五十八条　违反本条例第二十条第一款规定，转移工业固体废物或者建筑垃圾未填写、运行或者未规范填写、运行电子转移联单的，由生态环境主管部门或者环境卫生主管部门按照职责责令改正，可以处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_309bb9be6370_58 := inBand 2000000 20000000
theorem rule_309bb9be6370_58 (fen : Nat) :
    check_309bb9be6370_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_309bb9be6370_58 1999999, check_309bb9be6370_58 2000000, check_309bb9be6370_58 20000000, check_309bb9be6370_58 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第五十九条　违反本条例第二十一条第二款规定，接受未依法取得移出地省级人民政府生态环境主管部门批准跨省转入本省贮存、处置的固体废物的，由生态环境、环境卫生等部门按照职责责令改正，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十一条第二款规定，接受未依法提前报送有关信息跨省转入本省利用的固体废物的，由生态环境、环境卫生等部门按照职责责令改正，没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_309bb9be6370_59 := inBand 10000000 100000000
theorem rule_309bb9be6370_59 (fen : Nat) :
    check_309bb9be6370_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_309bb9be6370_59 9999999, check_309bb9be6370_59 10000000, check_309bb9be6370_59 100000000, check_309bb9be6370_59 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十条　违反本条例第二十八条第三款规定，将规定名录外的工业固体废物混入生活垃圾焚烧设施进行焚烧处置的，由生态环境主管部门责令改正，没收违法所得，并处五万元以上五十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_309bb9be6370_60 := inBand 5000000 50000000
theorem rule_309bb9be6370_60 (fen : Nat) :
    check_309bb9be6370_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_309bb9be6370_60 4999999, check_309bb9be6370_60 5000000, check_309bb9be6370_60 50000000, check_309bb9be6370_60 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十一条　违反本条例第三十三条第三款规定，工程施工单位未在施工现场公示建筑垃圾处理方案相关内容的，由环境卫生主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_309bb9be6370_61 := inBand 200000 2000000
theorem rule_309bb9be6370_61 (fen : Nat) :
    check_309bb9be6370_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_309bb9be6370_61 199999, check_309bb9be6370_61 200000, check_309bb9be6370_61 2000000, check_309bb9be6370_61 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十二条　违反本条例第三十六条第一款规定，未经核准擅自处置建筑垃圾的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第三十六条第二款规定，将建筑垃圾交由未取得核准的单位或者个人处置的，由环境卫生主管部门责令改正，对单位处二万元以上二十万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_309bb9be6370_62 := inBand 10000000 100000000
theorem rule_309bb9be6370_62 (fen : Nat) :
    check_309bb9be6370_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_309bb9be6370_62 9999999, check_309bb9be6370_62 10000000, check_309bb9be6370_62 100000000, check_309bb9be6370_62 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十三条　违反本条例第四十五条第一款规定，动物医疗废物产生单位未按照规定将动物医疗废物交由集中处置单位进行无害化处置的，由农业农村主管部门责令改正，处一千元以上一万元以下罚款；造成动物疫病扩散的，处一万元以上五万元以下罚款；情节严重的，吊销动物诊疗许可证、动物防疫条件合格证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_309bb9be6370_63 := inBand 100000 1000000
theorem rule_309bb9be6370_63 (fen : Nat) :
    check_309bb9be6370_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_309bb9be6370_63 99999, check_309bb9be6370_63 100000, check_309bb9be6370_63 1000000, check_309bb9be6370_63 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十五条　违反本条例第五十二条规定，危险废物产生单位贮存危险废物超过一年且未按照规定变更危险废物管理计划的，由生态环境主管部门责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_309bb9be6370_65 := inBand 2000000 10000000
theorem rule_309bb9be6370_65 (fen : Nat) :
    check_309bb9be6370_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_309bb9be6370_65 1999999, check_309bb9be6370_65 2000000, check_309bb9be6370_65 10000000, check_309bb9be6370_65 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第十条　国土空间规划报送审批前，组织编制机关应当依法将国土空间规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众的意见。公示期限不少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
经依法批准的国土空间规划应当在三十日内依法向社会公布并纳入国土空间治理数字化平台。
日数余量 · 「三十日内」
-/
def check_60cad60d0f0b_10 := remaining .day 30
theorem rule_60cad60d0f0b_10 (used : Nat) :
    (∃ r : Int, check_60cad60d0f0b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_60cad60d0f0b_10 .day 29, check_60cad60d0f0b_10 .day 30, check_60cad60d0f0b_10 .day 31, check_60cad60d0f0b_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第十六条　有下列情形之一确需修改国土空间总体规划的，应当按照国家和省规定的权限、程序进行修改：
（一）国家和省重大战略、重大政策调整；
（二）行政区划调整或者上级国土空间总体规划修改；
（三）国家和省能源、交通、水利等重大工程建设项目需要；
（四）重大国防、公共安全等建设项目需要；
（五）法律、法规规定或者省人民政府确定的其他情形。
任一情形 · 「有下列情形之一确需修改国土空间总体规划的，应当按照国家和省规定的权限、程序进行修改：」
-/
def check_60cad60d0f0b_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60cad60d0f0b_16 (x1 x2 x3 x4 x5 : Bool) :
    check_60cad60d0f0b_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60cad60d0f0b_16, and_assoc]
example : (check_60cad60d0f0b_16 false false false false false, check_60cad60d0f0b_16 false false false false true, check_60cad60d0f0b_16 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第四十三条　规划许可直接涉及申请人与他人之间重大利益关系的，规划许可机关在作出规划许可决定前，应当依法将许可内容、申请人和利害关系人享有的权利等事项在政府门户网站和建设项目现场等场所进行公示。公示期限不少于十日。
申请人、利害关系人对许可事项提出异议的，规划许可机关应当研究处理并及时回复。申请人、利害关系人在法定期限内提出听证要求的，规划许可机关应当组织听证。
除法律、法规和国家另有规定外，规划许可机关应当自作出规划许可决定之日起七个工作日内，将许可内容在政府门户网站和建设项目现场等场所向社会公布。
工作日数余量 · 「自作出规划许可决定之日起七个工作日内」
-/
def check_60cad60d0f0b_43 := remaining .workday 7
theorem rule_60cad60d0f0b_43 (used : Nat) :
    (∃ r : Int, check_60cad60d0f0b_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_60cad60d0f0b_43 .workday 6, check_60cad60d0f0b_43 .workday 7, check_60cad60d0f0b_43 .workday 8, check_60cad60d0f0b_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第五十三条　在国土空间规划确定的村庄建设用地范围（以下简称村庄建设用地范围）内使用集体所有土地进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当持农村集体经济组织的书面同意意见、使用土地的有关证明文件向设区的市、县（市）自然资源主管部门申请核发乡村建设规划许可证。
设区的市、县（市）自然资源主管部门应当自受理申请之日起五个工作日内，核定建设用地位置、允许建设的范围、基础标高、建筑高度等规划要求。
建设单位或者个人应当按照规划要求，向设区的市、县（市）自然资源主管部门提交建设工程设计方案。建设工程设计方案符合规划要求的，设区的市、县（市）自然资源主管部门应当自收到建设工程设计方案之日起十五个工作日内，依法核发乡村建设规划许可证。
工作日数余量 · 「自然资源主管部门应当自受理申请之日起五个工作日内」
-/
def check_60cad60d0f0b_53 := remaining .workday 5
theorem rule_60cad60d0f0b_53 (used : Nat) :
    (∃ r : Int, check_60cad60d0f0b_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_60cad60d0f0b_53 .workday 4, check_60cad60d0f0b_53 .workday 5, check_60cad60d0f0b_53 .workday 6, check_60cad60d0f0b_53 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第五十四条　在村庄建设用地范围内使用集体所有土地进行农村村民住宅建设的，农村村民应当持农村集体经济组织的书面同意意见、使用土地的有关证明文件、住宅设计图件向乡镇人民政府、街道办事处提出乡村建设规划许可申请。乡镇人民政府、街道办事处应当自受理申请之日起五个工作日内，报设区的市、县（市）自然资源主管部门。
设区的市、县（市）自然资源主管部门应当自收到申请之日起十五个工作日内核发乡村建设规划许可证，并在乡村建设规划许可证中明确建设用地位置、允许建设的范围、基础标高、建筑高度等规划要求。
设区的市、县（市）自然资源主管部门可以委托乡镇人民政府、街道办事处核发乡村建设规划许可证。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_60cad60d0f0b_54 := remaining .workday 5
theorem rule_60cad60d0f0b_54 (used : Nat) :
    (∃ r : Int, check_60cad60d0f0b_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_60cad60d0f0b_54 .workday 4, check_60cad60d0f0b_54 .workday 5, check_60cad60d0f0b_54 .workday 6, check_60cad60d0f0b_54 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第七十二条　各级人民政府及有关部门有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：
（一）依法应当编制国土空间规划而未组织编制，或者未按照法定程序编制、审批、修改国土空间规划；
（二）违反规定核发用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、临时建设工程规划许可证；
（三）违反规定批准变更规划条件或者规划许可内容；
（四）对未依法取得规划许可或者违反规划许可的规定进行建设的行为，不予查处或者受理举报后不依法处理；
（五）违反规定批准改变房屋用途；
（六）玩忽职守、滥用职权、徇私舞弊的其他行为。
任一情形 · 「各级人民政府及有关部门有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_60cad60d0f0b_72 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_60cad60d0f0b_72 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_60cad60d0f0b_72 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_60cad60d0f0b_72, and_assoc]
example : (check_60cad60d0f0b_72 false false false false false false, check_60cad60d0f0b_72 false false false false false true, check_60cad60d0f0b_72 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第七十六条　房屋所有权人、房屋使用权人擅自改变建设工程规划许可证确定的房屋用途的，由设区的市、县（市、区）自然资源主管部门责令限期改正，没收违法所得，对单位并处违法所得一倍以上二倍以下的罚款，没有违法所得或者违法所得不足五万元的，并处二万元以上五万元以下的罚款；对个人可以并处违法所得一倍以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_60cad60d0f0b_76 := inBand 2000000 5000000
theorem rule_60cad60d0f0b_76 (fen : Nat) :
    check_60cad60d0f0b_76 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_60cad60d0f0b_76 1999999, check_60cad60d0f0b_76 2000000, check_60cad60d0f0b_76 5000000, check_60cad60d0f0b_76 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第七十八条　建设单位或者个人未取得建设工程规划核实确认书组织建设工程竣工验收的，由设区的市、县（市、区）自然资源主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_60cad60d0f0b_78 := inBand 2000000 20000000
theorem rule_60cad60d0f0b_78 (fen : Nat) :
    check_60cad60d0f0b_78 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_60cad60d0f0b_78 1999999, check_60cad60d0f0b_78 2000000, check_60cad60d0f0b_78 20000000, check_60cad60d0f0b_78 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第十四条　设区的市、县（市、区）人民政府作出房屋征收决定后，应当在七日内予以公告。公告应当载明房屋征收范围、征收补偿方案和行政复议、行政诉讼权利等事项。
日数余量 · 「七日内」
-/
def check_384a6841e707_14 := remaining .day 7
theorem rule_384a6841e707_14 (used : Nat) :
    (∃ r : Int, check_384a6841e707_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_384a6841e707_14 .day 6, check_384a6841e707_14 .day 7, check_384a6841e707_14 .day 8, check_384a6841e707_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第十八条　房地产价格评估机构由被征收人协商选定；房屋征收决定公告后十日内仍不能协商选定的，由房屋征收部门组织被征收人按照少数服从多数的原则投票确定，或者采取摇号、抽签等方式随机确定。
参加投票确定或者随机确定的候选房地产价格评估机构不得少于三家。投票确定房地产价格评估机构的，应当有过半数的被征收人参加，投票确定的房地产价格评估机构应当获得参加投票的被征收人的过半数选票。
投票确定或者随机确定房地产价格评估机构应当由公证机构现场公证。公证费用列入房屋征收成本。
房地产价格评估机构被选定或者确定后，由房屋征收部门作为委托人与其签订房屋征收评估委托合同。
日数余量 · 「十日内」
-/
def check_384a6841e707_18 := remaining .day 10
theorem rule_384a6841e707_18 (used : Nat) :
    (∃ r : Int, check_384a6841e707_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_384a6841e707_18 .day 9, check_384a6841e707_18 .day 10, check_384a6841e707_18 .day 11, check_384a6841e707_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第二十九条　征收非住宅房屋造成停产停业损失的，应当根据房屋被征收前的效益、停产停业期限等因素给予补偿。补偿的标准不低于被征收房屋价值的百分之五，具体标准由设区的市、县（市）人民政府规定。
生产经营者认为其停产停业损失超过依照前款规定计算的补偿费的，应当向房屋征收部门提供房屋被征收前三年的效益、纳税凭证、停产停业期限等相关证明材料。房屋征收部门应当与生产经营者共同委托依法设立的评估机构对停产停业损失进行评估，并按照评估结果支付补偿费。
生产经营者或者房屋征收部门对评估结果有异议的，应当自收到评估结果之日起十日内，向房地产价格评估专家委员会申请鉴定。鉴定费用由申请人承担；鉴定撤销原评估结果的，鉴定费用由原评估机构承担。
日数余量 · 「自收到评估结果之日起十日内」
-/
def check_384a6841e707_29 := remaining .day 10
theorem rule_384a6841e707_29 (used : Nat) :
    (∃ r : Int, check_384a6841e707_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_384a6841e707_29 .day 9, check_384a6841e707_29 .day 10, check_384a6841e707_29 .day 11, check_384a6841e707_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第三十二条　除依照本条例第三十一条规定房屋征收决定效力终止以外，房屋征收部门与被征收人在征收补偿方案确定的签约期限内达不成补偿协议，或者被征收房屋所有权人不明确的，由房屋征收部门向设区的市、县（市、区）人民政府提出补偿决定方案。补偿决定方案应当包括货币补偿和房屋产权调换两种补偿方式及相应的补偿标准。
设区的市、县（市、区）人民政府应当对补偿决定方案进行审查，将补偿决定方案送达被征收人。被征收人应当自补偿决定方案送达之日起十五日内，提出意见并选择补偿方式。设区的市、县（市、区）人民政府送达补偿决定方案时应当书面告知被征收人，其逾期不选择补偿方式的，补偿方式由补偿决定确定。
日数余量 · 「自补偿决定方案送达之日起十五日内」
-/
def check_384a6841e707_32 := remaining .day 15
theorem rule_384a6841e707_32 (used : Nat) :
    (∃ r : Int, check_384a6841e707_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_384a6841e707_32 .day 14, check_384a6841e707_32 .day 15, check_384a6841e707_32 .day 16, check_384a6841e707_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文
第三十一条　有下列行为之一的，分别依照《中华人民共和国国防教育法》第三十三条至第三十七条的规定处理：
（一）拒不开展国防教育活动的；
（二）挪用、克扣国防教育经费的；
（三）侵占、破坏国防教育设施或者损毁展品的；
（四）寻衅滋事、扰乱国防教育工作和活动秩序的，或者盗用国防教育名义骗取钱财的；
（五）负责国防教育的国家工作人员，玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「有下列行为之一的，分别依照《中华人民共和国国防教育法》第三十三条至第三十七条的规定处理：」
-/
def check_f85d4123949c_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f85d4123949c_31 (x1 x2 x3 x4 x5 : Bool) :
    check_f85d4123949c_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f85d4123949c_31, and_assoc]
example : (check_f85d4123949c_31 false false false false false, check_f85d4123949c_31 false false false false true, check_f85d4123949c_31 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文
第十二条　土地整治规划报送审批前，县级以上人民政府国土资源主管部门应当将土地整治规划草案予以公告，并采取论证会、听证会等形式公开征求社会公众和有关专家的意见。公告的时间不得少于三十日。
县级以上人民政府批准土地整治规划前，应当向本级人民代表大会常务委员会报告，听取意见和建议。
经批准的土地整治规划文本和相关图件，由县级以上人民政府国土资源主管部门自规划批准之日起三十日内向社会公布。
土地整治规划期限应当与土地利用总体规划的期限相衔接，一般为十年。
日数余量 · 「自规划批准之日起三十日内」
-/
def check_0c33a0f57465_12 := remaining .day 30
theorem rule_0c33a0f57465_12 (used : Nat) :
    (∃ r : Int, check_0c33a0f57465_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c33a0f57465_12 .day 29, check_0c33a0f57465_12 .day 30, check_0c33a0f57465_12 .day 31, check_0c33a0f57465_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第五十六条　地方性法规自公布后的三十日内，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_c36d7bfedabb_56 := remaining .day 30
theorem rule_c36d7bfedabb_56 (used : Nat) :
    (∃ r : Int, check_c36d7bfedabb_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c36d7bfedabb_56 .day 29, check_c36d7bfedabb_56 .day 30, check_c36d7bfedabb_56 .day 31, check_c36d7bfedabb_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第五十八条　有下列情形之一的，省人民代表大会常务委员会应当及时进行地方性法规清理：
（一）全国人民代表大会常务委员会、国务院或者法律、行政法规要求进行清理的；
（二）国家制定、修改或者废止法律、行政法规，需要对地方性法规进行清理的；
（三）因经济社会发展，地方性法规存在明显不适应情形，需要进行清理的；
（四）其他原因需要进行清理的。
任一情形 · 「有下列情形之一的，省人民代表大会常务委员会应当及时进行地方性法规清理：」
-/
def check_c36d7bfedabb_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c36d7bfedabb_58 (x1 x2 x3 x4 : Bool) :
    check_c36d7bfedabb_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c36d7bfedabb_58, and_assoc]
example : (check_c36d7bfedabb_58 false false false false, check_c36d7bfedabb_58 false false false true, check_c36d7bfedabb_58 true false false false) =
    (false, true, true) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第七十七条　省人民代表大会常务委员会关于批准地方性法规的决定，应当及时在浙江省人民代表大会常务委员会公报和浙江人大网以及《浙江日报》上刊载。
省人民代表大会常务委员会办公厅应当自批准决定通过之日起七日内将批准决定及批准的地方性法规文本，送交设区的市人民代表大会常务委员会。
报请批准的地方性法规交付省人民代表大会常务委员会表决未获通过的，应当及时告知设区的市人民代表大会常务委员会。
日数余量 · 「自批准决定通过之日起七日内」
-/
def check_c36d7bfedabb_77 := remaining .day 7
theorem rule_c36d7bfedabb_77 (used : Nat) :
    (∃ r : Int, check_c36d7bfedabb_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c36d7bfedabb_77 .day 6, check_c36d7bfedabb_77 .day 7, check_c36d7bfedabb_77 .day 8, check_c36d7bfedabb_77 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十三条　违反本条例第九条第一款规定，从事金融业务未依照规定取得行政许可的，由省地方金融监督管理部门责令停止相关业务，没收违法所得，并处违法所得三倍以上五倍以下罚款；没有违法所得或者违法所得不足五万元的，处五万元以上二十万元以下罚款。
违反本条例第九条第一款规定，从事金融业务未依照规定办理备案的，由省地方金融监督管理部门责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_2aa226d2ee0f_43 := inBand 5000000 20000000
theorem rule_2aa226d2ee0f_43 (fen : Nat) :
    check_2aa226d2ee0f_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2aa226d2ee0f_43 4999999, check_2aa226d2ee0f_43 5000000, check_2aa226d2ee0f_43 20000000, check_2aa226d2ee0f_43 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十四条　违反本条例第九条第二款、第十八条第二款规定，民间融资服务企业、民间借贷的借款人不履行备案义务，或者提供虚假备案材料的，由设区的市地方金融工作部门责令限期改正，按照下列规定予以处罚：
（一）对民间融资服务企业处一万元以上三万元以下罚款；
（二）民间借贷的借款人为自然人的，可以处一万元以上五万元以下罚款；为企业、其他组织的，可以处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2aa226d2ee0f_44 := inBand 1000000 3000000
theorem rule_2aa226d2ee0f_44 (fen : Nat) :
    check_2aa226d2ee0f_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2aa226d2ee0f_44 999999, check_2aa226d2ee0f_44 1000000, check_2aa226d2ee0f_44 3000000, check_2aa226d2ee0f_44 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十五条　违反本条例第十一条第一款、第十六条、第十七条规定，地方金融组织有下列情形之一的，由省地方金融监督管理部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款；情节严重的，经营许可证核发机关可以吊销相关经营许可证：
（一）未执行业务合规和风险管理制度的；
（二）未按照规定提示风险的；
（三）未按照规定披露信息的；
（四）披露的信息不符合要求的；
（五）未按照规定建立投资者适当性制度的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_2aa226d2ee0f_45 := inBand 10000000 50000000
theorem rule_2aa226d2ee0f_45 (fen : Nat) :
    check_2aa226d2ee0f_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2aa226d2ee0f_45 9999999, check_2aa226d2ee0f_45 10000000, check_2aa226d2ee0f_45 50000000, check_2aa226d2ee0f_45 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十六条　违反本条例第十四条第一款规定，省外注册设立的地方金融组织未按照规定报告业务开展情况的，由省地方金融监督管理部门责令限期改正；逾期不改正的，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2aa226d2ee0f_46 := inBand 2000000 20000000
theorem rule_2aa226d2ee0f_46 (fen : Nat) :
    check_2aa226d2ee0f_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2aa226d2ee0f_46 1999999, check_2aa226d2ee0f_46 2000000, check_2aa226d2ee0f_46 20000000, check_2aa226d2ee0f_46 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十七条　违反本条例第十五条第一款规定，地方金融组织未报送相关材料或者报告相关事项的，由省地方金融监督管理部门责令限期改正；逾期不改正的，处二万元以上二十万元以下罚款；提供虚假材料或者隐瞒重要事实的，处三万元以上三十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2aa226d2ee0f_47 := inBand 2000000 20000000
theorem rule_2aa226d2ee0f_47 (fen : Nat) :
    check_2aa226d2ee0f_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2aa226d2ee0f_47 1999999, check_2aa226d2ee0f_47 2000000, check_2aa226d2ee0f_47 20000000, check_2aa226d2ee0f_47 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第四十八条　违反本条例规定，地方金融组织拒绝、阻碍监督检查或者拒绝执行相关风险处置措施的，由省地方金融监督管理部门责令限期改正，处一万元以上十万元以下罚款；构成违反治安管理规定行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2aa226d2ee0f_48 := inBand 1000000 10000000
theorem rule_2aa226d2ee0f_48 (fen : Nat) :
    check_2aa226d2ee0f_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2aa226d2ee0f_48 999999, check_2aa226d2ee0f_48 1000000, check_2aa226d2ee0f_48 10000000, check_2aa226d2ee0f_48 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第五十二条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_2aa226d2ee0f_52 := reached 20200801
theorem rule_2aa226d2ee0f_52 (d : Nat) (h : check_2aa226d2ee0f_52 d) (later : Nat) (le : d ≤ later) :
    check_2aa226d2ee0f_52 later := reached_later h le
example : ¬ check_2aa226d2ee0f_52 20200731 ∧ check_2aa226d2ee0f_52 20200801 := by
  unfold check_2aa226d2ee0f_52 reached
  decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十一条　主要街道和重点地区临街建筑物的阳台外、窗外、屋顶，不得吊挂或者堆放有碍市容、危及安全的物品。
主要街道和重点地区临街建筑物外立面安装窗栏、空调外机、遮阳篷等，应当符合有关规范要求，并保持安全、整洁、完好。
违反本条第一款或者第二款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_6d2c6d399ac6_11 := inBand 5000 50000
theorem rule_6d2c6d399ac6_11 (fen : Nat) :
    check_6d2c6d399ac6_11 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6d2c6d399ac6_11 4999, check_6d2c6d399ac6_11 5000, check_6d2c6d399ac6_11 50000, check_6d2c6d399ac6_11 50001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十二条　任何单位和个人不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建临时建筑物、构筑物或者其他设施的，应当征得市容环境卫生主管部门同意，并按照有关规定办理审批手续。
搭建的临时建筑物、构筑物或者其他设施应当保持整洁，不得遮盖路标、街牌等。
违反本条第一款或者第二款规定的，责令限期改正；逾期不改正的，对单位处五百元以上三千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_6d2c6d399ac6_12 := inBand 50000 300000
theorem rule_6d2c6d399ac6_12 (fen : Nat) :
    check_6d2c6d399ac6_12 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_6d2c6d399ac6_12 49999, check_6d2c6d399ac6_12 50000, check_6d2c6d399ac6_12 300000, check_6d2c6d399ac6_12 300001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十三条　城市道路及其附属设施的修建应当符合国家有关规定。
城市道路及其附属设施应当保持整洁、完好；出现污损、毁坏的，管理单位应当及时维修、更换或者清洗。
违反本条第二款规定的，责令限期改正；逾期不改正的，对单位处五百元以上三千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_6d2c6d399ac6_13 := inBand 50000 300000
theorem rule_6d2c6d399ac6_13 (fen : Nat) :
    check_6d2c6d399ac6_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_6d2c6d399ac6_13 49999, check_6d2c6d399ac6_13 50000, check_6d2c6d399ac6_13 300000, check_6d2c6d399ac6_13 300001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十四条　城市雕塑、街景艺术品应当保持整洁、完好；出现污损、毁坏的，设置或者管理单位应当及时整修或者拆除。
任何单位和个人不得在城市道路、公园绿地和其他公共场所的护栏、电杆、树木、路牌等公共设施上晾晒、吊挂衣物。
违反本条第一款或者第二款规定的，责令改正；其中，对违反本条第一款规定，拒不改正的，对设置或者管理单位处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_6d2c6d399ac6_14 := inBand 50000 300000
theorem rule_6d2c6d399ac6_14 (fen : Nat) :
    check_6d2c6d399ac6_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_6d2c6d399ac6_14 49999, check_6d2c6d399ac6_14 50000, check_6d2c6d399ac6_14 300000, check_6d2c6d399ac6_14 300001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十七条　沿街和广场周边的经营者不得擅自超出门、窗进行店外经营、作业或者摆放物品。
从事车辆清洗或者维修、废品收购、废弃物接纳作业的单位和个人，应当采取有效措施防止污水外流或者废弃物向外洒落，保持周围环境整洁。
违反本条第一款或者第二款规定的，责令限期改正；逾期不改正的，对违反本条第一款规定的行为，可以处一百元以上一千元以下罚款，对违反本条第二款规定的行为，处五百元以上三千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_6d2c6d399ac6_17 := inBand 10000 100000
theorem rule_6d2c6d399ac6_17 (fen : Nat) :
    check_6d2c6d399ac6_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6d2c6d399ac6_17 9999, check_6d2c6d399ac6_17 10000, check_6d2c6d399ac6_17 100000, check_6d2c6d399ac6_17 100001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第十八条　户外广告设施以及非广告的招牌、电子显示牌、灯箱、画廊、条幅、旗帜、充气装置、实物造型等户外设施（以下统称户外设施），应当符合城市容貌标准。
大型户外广告的设置应当征得市容环境卫生主管部门同意，并依法办理有关审批手续。
户外设施的设置者应当负责设施的日常维护和保养，保持其整洁、完好；图案、文字、灯光显示不全或者污浊、腐蚀、陈旧的，应当及时修复。
违反本条第一款规定设置户外设施，影响市容的，责令限期改造或者拆除；逾期不改造或者拆除的，对户外广告设施的设置者处一千元以上一万元以下罚款，对其他户外设施的设置者处二百元以上二千元以下罚款。
违反本条第二款规定，未经市容环境卫生主管部门同意，擅自设置大型户外广告，影响市容的，责令限期改正或者拆除；逾期不改正或者拆除的，处一万元以上十万元以下罚款。
违反本条第三款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6d2c6d399ac6_18 := inBand 100000 1000000
theorem rule_6d2c6d399ac6_18 (fen : Nat) :
    check_6d2c6d399ac6_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6d2c6d399ac6_18 99999, check_6d2c6d399ac6_18 100000, check_6d2c6d399ac6_18 1000000, check_6d2c6d399ac6_18 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第二十条　市容环境卫生主管部门或者镇人民政府、街道办事处应当按照规划设置公共信息栏，满足公众发布信息需要，并负责日常管理和保洁。
任何单位和个人不得在树木、地面、电杆、建筑物、构筑物或者其他设施上任意刻画、涂写、张贴。
违反本条第二款规定的，责令限期清除；逾期不清除的，处五十元以上三百元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_6d2c6d399ac6_20 := inBand 5000 30000
theorem rule_6d2c6d399ac6_20 (fen : Nat) :
    check_6d2c6d399ac6_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_6d2c6d399ac6_20 4999, check_6d2c6d399ac6_20 5000, check_6d2c6d399ac6_20 30000, check_6d2c6d399ac6_20 30001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第二十一条　互联网租赁自行车运营企业应当履行企业主体责任，遵守设区的市、县（市、区）人民政府及有关主管部门公布的允许投放范围、数量和相关管理要求，规范承租人停放车辆，加强对车辆的跟踪管理和日常养护，保持车辆有序停放，及时回收故障、破损、废弃车辆。
公民应当文明使用互联网租赁自行车，使用后有序停放。
违反本条第一款规定，影响市容和环境卫生的，责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6d2c6d399ac6_21 := inBand 200000 2000000
theorem rule_6d2c6d399ac6_21 (fen : Nat) :
    check_6d2c6d399ac6_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6d2c6d399ac6_21 199999, check_6d2c6d399ac6_21 200000, check_6d2c6d399ac6_21 2000000, check_6d2c6d399ac6_21 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第二十八条　施工单位应当按照规定及时清运、处置施工过程中产生的建筑垃圾，防止污染环境。
运输建筑垃圾的车辆和船舶应当按照规定的路线、时间运输建筑垃圾，不得沿途丢弃、遗撒、随意倾倒。
装修房屋产生的建筑垃圾应当堆放到指定的地点。
违反本条第二款规定，未按照规定的时间运输建筑垃圾的，责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6d2c6d399ac6_28 := inBand 200000 2000000
theorem rule_6d2c6d399ac6_28 (fen : Nat) :
    check_6d2c6d399ac6_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6d2c6d399ac6_28 199999, check_6d2c6d399ac6_28 200000, check_6d2c6d399ac6_28 2000000, check_6d2c6d399ac6_28 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第二十九条　建设工程的施工现场应当设置硬质密闭围挡，并采取有效措施防止尘土飞扬。
建设工程的施工现场应当设置临时厕所和生活垃圾收集容器，保持整洁、完好，并采取有效措施防止污水流溢。
建设工程竣工验收后，施工单位应当及时清除剩余建筑材料，拆除围挡、施工临时设施，平整场地。
违反本条第二款和第三款规定的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6d2c6d399ac6_29 := inBand 100000 500000
theorem rule_6d2c6d399ac6_29 (fen : Nat) :
    check_6d2c6d399ac6_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6d2c6d399ac6_29 99999, check_6d2c6d399ac6_29 100000, check_6d2c6d399ac6_29 500000, check_6d2c6d399ac6_29 500001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第三十二条　公民应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）随意倾倒、堆放、丢弃、抛撒、遗撒生活垃圾、污水；
（四）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（五）法律、法规规定的其他影响城市环境卫生的行为。
违反前款第一项或者第二项规定的，责令改正，可以处二十元以上五十元以下罚款；违反前款第三项规定的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_6d2c6d399ac6_32 := inBand 2000 5000
theorem rule_6d2c6d399ac6_32 (fen : Nat) :
    check_6d2c6d399ac6_32 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_6d2c6d399ac6_32 1999, check_6d2c6d399ac6_32 2000, check_6d2c6d399ac6_32 5000, check_6d2c6d399ac6_32 5001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第三十三条　城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽和食用鸽；因教学、科研以及其他特殊需要饲养的除外。
本条例第二条第二款规定的区域是否适用前款规定，由县级以上人民政府规定。
饲养宠物和信鸽不得污染环境，对宠物在城市道路和其他公共场地排放的粪便，饲养人应当即时清除。
违反本条第一款规定影响市容和环境卫生的，责令限期改正；逾期不改正的，没收饲养的家畜家禽和食用鸽，可以处五十元以上五百元以下罚款。
违反本条第三款规定的，责令改正，可以处二十元以上五十元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_6d2c6d399ac6_33 := inBand 5000 50000
theorem rule_6d2c6d399ac6_33 (fen : Nat) :
    check_6d2c6d399ac6_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6d2c6d399ac6_33 4999, check_6d2c6d399ac6_33 5000, check_6d2c6d399ac6_33 50000, check_6d2c6d399ac6_33 50001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第三十八条　市容环境卫生主管部门、镇人民政府应当在街道两侧按照规定标准组织设置生活垃圾分类投放、分类收集设施。
公共场所的经营管理单位，应当按照规定标准设置厕所、生活垃圾分类投放、分类收集设施以及其他配套的环境卫生设施。
各类船舶、港口应当配置与垃圾、粪便产生量相适应的收集容器，并保持正常使用。
违反本条第二款规定的，责令限期改正；逾期不改正的，可以代为设置，所需费用由违法行为人承担，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_6d2c6d399ac6_38 := inBand 50000 300000
theorem rule_6d2c6d399ac6_38 (fen : Nat) :
    check_6d2c6d399ac6_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_6d2c6d399ac6_38 49999, check_6d2c6d399ac6_38 50000, check_6d2c6d399ac6_38 300000, check_6d2c6d399ac6_38 300001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第三十九条　任何单位和个人不得侵占、损坏、拆除、关闭环境卫生设施，不得擅自改变环境卫生设施的使用性质。确需关闭、闲置、拆除环境卫生设施的，应当事先提出相应方案，报经市容环境卫生主管部门核准；其中，关闭、闲置、拆除生活垃圾处置设施、场所的，由市容环境卫生主管部门商生态环境主管部门同意后核准，并采取防止污染环境的措施。
违反前款规定的，责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款，对个人处一千元以上一万元以下罚款；拒不改正的，可以代为改正，所需费用由违法行为人承担。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6d2c6d399ac6_39 := inBand 10000000 100000000
theorem rule_6d2c6d399ac6_39 (fen : Nat) :
    check_6d2c6d399ac6_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6d2c6d399ac6_39 9999999, check_6d2c6d399ac6_39 10000000, check_6d2c6d399ac6_39 100000000, check_6d2c6d399ac6_39 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第四十四条　各级人民政府未履行本条例规定的职责，情节严重的，对直接负责的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分。
市容环境卫生主管部门和其他有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）对应当受理的事项不予受理，或者应当制止和查处的行为不予制止和查处的；
（二）违反规定收费、处罚的；
（三）殴打、辱骂当事人的；
（四）故意损坏、擅自处置或者侵占当事人财物的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市容环境卫生主管部门和其他有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_6d2c6d399ac6_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6d2c6d399ac6_44 (x1 x2 x3 x4 x5 : Bool) :
    check_6d2c6d399ac6_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6d2c6d399ac6_44, and_assoc]
example : (check_6d2c6d399ac6_44 false false false false false, check_6d2c6d399ac6_44 false false false false true, check_6d2c6d399ac6_44 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文
第二十八条　违反本条例第十六条第一款和第二款规定，新建的架空管线不符合城市容貌标准或者在城市、县人民政府确定的重要街道和重要区块的公共场所上空新建架空管线的，由市容环境卫生主管部门责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_13650b78b3d6_28 := inBand 500000 5000000
theorem rule_13650b78b3d6_28 (fen : Nat) :
    check_13650b78b3d6_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_13650b78b3d6_28 499999, check_13650b78b3d6_28 500000, check_13650b78b3d6_28 5000000, check_13650b78b3d6_28 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文
第二十九条　建设单位未依照本条例第十八条第一款和第二款规定完成公共环境艺术品配置的，由自然资源主管部门责令限期按规定配置，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_13650b78b3d6_29 := inBand 10000000 20000000
theorem rule_13650b78b3d6_29 (fen : Nat) :
    check_13650b78b3d6_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_13650b78b3d6_29 9999999, check_13650b78b3d6_29 10000000, check_13650b78b3d6_29 20000000, check_13650b78b3d6_29 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文
第三十条　建设单位未依照本条例第二十一条规定报送公共环境艺术品配置情况及有关资料的，由自然资源主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_13650b78b3d6_30 := inBand 1000000 3000000
theorem rule_13650b78b3d6_30 (fen : Nat) :
    check_13650b78b3d6_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_13650b78b3d6_30 999999, check_13650b78b3d6_30 1000000, check_13650b78b3d6_30 3000000, check_13650b78b3d6_30 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文
第三十一条　公共环境艺术品所有人或者管理人未依照本条例第二十四条第二款规定维护公共环境艺术品的，由市容环境卫生主管部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_13650b78b3d6_31 := inBand 50000 300000
theorem rule_13650b78b3d6_31 (fen : Nat) :
    check_13650b78b3d6_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_13650b78b3d6_31 49999, check_13650b78b3d6_31 50000, check_13650b78b3d6_31 300000, check_13650b78b3d6_31 300001) =
    (false, true, true, false) := by decide

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文
第四十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_a369c3f6ba6e_40 := reached 20250701
theorem rule_a369c3f6ba6e_40 (d : Nat) (h : check_a369c3f6ba6e_40 d) (later : Nat) (le : d ≤ later) :
    check_a369c3f6ba6e_40 later := reached_later h le
example : ¬ check_a369c3f6ba6e_40 20250630 ∧ check_a369c3f6ba6e_40 20250701 := by
  unfold check_a369c3f6ba6e_40 reached
  decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文
第十六条　违反本条例规定，有下列行为之一的，依照《中华人民共和国土地管理法》等有关法律、法规的规定，从重处罚：
（一）未经批准或者采取欺骗手段骗取批准，非法占用基本农田的；
（二）超过批准数量非法占用基本农田的；
（三）非法批准占用基本农田的；
（四）买卖或者以其他非法形式转让基本农田的。
任一情形 · 「违反本条例规定，有下列行为之一的，依照《中华人民共和国土地管理法》等有关法律、法规的规定，从重处罚：」
-/
def check_f3076c6bc4a3_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f3076c6bc4a3_16 (x1 x2 x3 x4 : Bool) :
    check_f3076c6bc4a3_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f3076c6bc4a3_16, and_assoc]
example : (check_f3076c6bc4a3_16 false false false false, check_f3076c6bc4a3_16 false false false true, check_f3076c6bc4a3_16 true false false false) =
    (false, true, true) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第十四条　新建、改建、扩建新增排放重点大气污染物的建设项目，生态环境主管部门应当在审批生态环境影响报告书、生态环境影响报告表时按照削减替代的原则核定其重点大气污染物排放总量控制指标。
现有排污单位排污许可证有效期届满，生态环境主管部门应当根据排污单位现有排放量、产业发展规划和清洁生产要求及本行政区域重点大气污染物排放总量控制指标，重新核定其重点大气污染物排放总量控制指标。
排污单位对核定的重点大气污染物排放总量控制指标有异议的，应当在规定期限内向生态环境主管部门提出复核申请，生态环境主管部门应当自收到申请之日起五日内予以复核并答复申请人。
日数余量 · 「自收到申请之日起五日内」
-/
def check_54f0da2e9810_14 := remaining .day 5
theorem rule_54f0da2e9810_14 (used : Nat) :
    (∃ r : Int, check_54f0da2e9810_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_54f0da2e9810_14 .day 4, check_54f0da2e9810_14 .day 5, check_54f0da2e9810_14 .day 6, check_54f0da2e9810_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第五十六条　违反本条例第十七条第二款规定，监测机构发现监测数据超过规定排放标准未报告生态环境主管部门的，由生态环境主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_54f0da2e9810_56 := inBand 2000000 10000000
theorem rule_54f0da2e9810_56 (fen : Nat) :
    check_54f0da2e9810_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_54f0da2e9810_56 1999999, check_54f0da2e9810_56 2000000, check_54f0da2e9810_56 10000000, check_54f0da2e9810_56 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第五十七条　违反本条例第三十条第二款规定，新建、扩建燃煤（燃油）锅炉、窑炉不符合国家和省有关规定，或者不符合国家和省有关规定的现有燃煤（燃油）锅炉、窑炉，未在规定的期限内拆除或者改用清洁能源的，由生态环境主管部门组织拆除燃煤（燃油）锅炉、窑炉，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_54f0da2e9810_57 := inBand 2000000 20000000
theorem rule_54f0da2e9810_57 (fen : Nat) :
    check_54f0da2e9810_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_54f0da2e9810_57 1999999, check_54f0da2e9810_57 2000000, check_54f0da2e9810_57 20000000, check_54f0da2e9810_57 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第五十八条　违反本条例第三十六条第二款规定，未报送编码登记信息的，由生态环境主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。未按照规范固定管理标牌的，由生态环境主管部门责令改正；拒不改正的，处每台非道路移动机械一百元罚款。使用未报送编码登记信息的非道路移动机械的，由生态环境等主管部门责令改正，处每台非道路移动机械一千元罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_54f0da2e9810_58 := inBand 20000 200000
theorem rule_54f0da2e9810_58 (fen : Nat) :
    check_54f0da2e9810_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_54f0da2e9810_58 19999, check_54f0da2e9810_58 20000, check_54f0da2e9810_58 200000, check_54f0da2e9810_58 200001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第五十九条　违反本条例第四十条第一款规定，施工单位未公示有关信息的，由负责监督管理扬尘污染防治的主管部门按照职责责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_54f0da2e9810_59 := inBand 200000 2000000
theorem rule_54f0da2e9810_59 (fen : Nat) :
    check_54f0da2e9810_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_54f0da2e9810_59 199999, check_54f0da2e9810_59 200000, check_54f0da2e9810_59 2000000, check_54f0da2e9810_59 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第六十条　违反本条例第四十三条第一款规定，封堵、改变专用烟道直接向大气排放油烟的，由县级以上人民政府确定的监督管理部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_54f0da2e9810_60 := inBand 200000 2000000
theorem rule_54f0da2e9810_60 (fen : Nat) :
    check_54f0da2e9810_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_54f0da2e9810_60 199999, check_54f0da2e9810_60 200000, check_54f0da2e9810_60 2000000, check_54f0da2e9810_60 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
