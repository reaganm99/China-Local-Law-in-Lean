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

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第四十七条　有下列情形之一的，当事人可以申请不动产预告登记：
（一）商品房等不动产预售的；
（二）不动产买卖、抵押的；
（三）以预购商品房等设定抵押权的；
（四）在建房屋等建筑物、构筑物及其土地发生转让的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，当事人可以申请不动产预告登记：」
-/
def check_adf5ac18c003_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_adf5ac18c003_47 (x1 x2 x3 x4 x5 : Bool) :
    check_adf5ac18c003_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_adf5ac18c003_47, and_assoc]
example : (check_adf5ac18c003_47 false false false false false, check_adf5ac18c003_47 false false false false true, check_adf5ac18c003_47 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第五十三条　异议申请人自异议登记之日起十五日内，未向人民法院提起诉讼的，异议登记失效。
异议登记受理后，异议申请人可以申请注销异议登记；不动产权利人可以持人民法院生效的法律文书申请注销异议登记。
异议登记失效或者申请注销异议登记后，申请人就同一事项以同一理由再次申请异议登记的，登记机构不予受理。
日数余量 · 「自异议登记之日起十五日内」
-/
def check_adf5ac18c003_53 := remaining .day 15
theorem rule_adf5ac18c003_53 (used : Nat) :
    (∃ r : Int, check_adf5ac18c003_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_adf5ac18c003_53 .day 14, check_adf5ac18c003_53 .day 15, check_adf5ac18c003_53 .day 16, check_adf5ac18c003_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第六十五条　有下列情形之一的，登记机构不予查询，但应当书面告知理由：
（一）申请查询的不动产不属于登记机构管辖范围的；
（二）查询人提交的申请材料不符合规定的；
（三）申请查询的主体或者查询事项不符合规定的；
（四）申请查询的目的不合法的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，登记机构不予查询，但应当书面告知理由：」
-/
def check_adf5ac18c003_65 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_adf5ac18c003_65 (x1 x2 x3 x4 x5 : Bool) :
    check_adf5ac18c003_65 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_adf5ac18c003_65, and_assoc]
example : (check_adf5ac18c003_65 false false false false false, check_adf5ac18c003_65 false false false false true, check_adf5ac18c003_65 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第六十六条　对符合本条例规定的查询申请，登记机构应当当场提供查询，查询人要求出具查询结果证明的，登记机构应当出具。因特殊情形不能当场提供查询的，应当在五个工作日内提供查询。
工作日数余量 · 「五个工作日内」
-/
def check_adf5ac18c003_66 := remaining .workday 5
theorem rule_adf5ac18c003_66 (used : Nat) :
    (∃ r : Int, check_adf5ac18c003_66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_adf5ac18c003_66 .workday 4, check_adf5ac18c003_66 .workday 5, check_adf5ac18c003_66 .workday 6, check_adf5ac18c003_66 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文
第三十八条　违反本条例规定，有下列情形之一的，按照有关法律、法规规定处罚：
（一）县级市、区人民政府或者教育行政部门下达升学指标，以升学率对地区和学校进行排名，或者把学生学科考试成绩、升学情况作为考核、评价部门、学校、教师工作绩效主要标准的；
（二）学校收取与入学挂钩的费用的；
（三）学校拒绝接收具有接受普通教育能力的残疾适龄儿童、少年随班就读的；
（四）学校违反课程设置规定和教育教学计划的。
任一情形 · 「违反本条例规定，有下列情形之一的，按照有关法律、法规规定处罚：」
-/
def check_823bd5d3c5d8_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_823bd5d3c5d8_38 (x1 x2 x3 x4 : Bool) :
    check_823bd5d3c5d8_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_823bd5d3c5d8_38, and_assoc]
example : (check_823bd5d3c5d8_38 false false false false, check_823bd5d3c5d8_38 false false false true, check_823bd5d3c5d8_38 true false false false) =
    (false, true, true) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文
第四十一条　本条例自2014年5月1日起施行。
施行日 · 「本条例自2014年5月1日起施行。」
-/
def check_823bd5d3c5d8_41 := reached 20140501
theorem rule_823bd5d3c5d8_41 (d : Nat) (h : check_823bd5d3c5d8_41 d) (later : Nat) (le : d ≤ later) :
    check_823bd5d3c5d8_41 later := reached_later h le
example : ¬ check_823bd5d3c5d8_41 20140430 ∧ check_823bd5d3c5d8_41 20140501 := by
  unfold check_823bd5d3c5d8_41 reached
  decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文
第十四条　被检查者对监督检验结果有异议的，可以在接到检验结果通知之日起十五日内，向检验任务下达部门或者其上级主管部门提出复检申请，逾期未提出异议的，视为认可检验结果。
复检申请受理部门应当指定产品质量检验机构进行复检，并作出复检结论。
日数余量 · 「十五日内」
-/
def check_c211ec5f449d_14 := remaining .day 15
theorem rule_c211ec5f449d_14 (used : Nat) :
    (∃ r : Int, check_c211ec5f449d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c211ec5f449d_14 .day 14, check_c211ec5f449d_14 .day 15, check_c211ec5f449d_14 .day 16, check_c211ec5f449d_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文
第十六条　消费者就产品质量问题向产品的生产者、销售者查询时，生产者、销售者应当在五日内作出答复。
消费者因产品质量问题受到损害时，可以要求生产者、销售者按照法律、法规的规定或者约定，负责修理、更换、退货，并赔偿所造成的损失；也可以向产品质量监督部门、工商行政管理部门及有关部门申诉，或向人民法院提起诉讼。
日数余量 · 「五日内」
-/
def check_c211ec5f449d_16 := remaining .day 5
theorem rule_c211ec5f449d_16 (used : Nat) :
    (∃ r : Int, check_c211ec5f449d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c211ec5f449d_16 .day 4, check_c211ec5f449d_16 .day 5, check_c211ec5f449d_16 .day 6, check_c211ec5f449d_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文
第三十七条　对按照本条例第三十一条至第三十六条规定，受到行政处罚的单位的负责人和直接责任人员，可以根据情节轻重，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_c211ec5f449d_37 := inBand 50000 500000
theorem rule_c211ec5f449d_37 (fen : Nat) :
    check_c211ec5f449d_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c211ec5f449d_37 49999, check_c211ec5f449d_37 50000, check_c211ec5f449d_37 500000, check_c211ec5f449d_37 500001) =
    (false, true, true, false) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十条　职工和企业任何一方均可以提出开展工资集体协商的要求，提出方应当向另一方发出协商意向书，协商意向书应当包含协商时间、地点、内容等。
收到协商意向书的一方，应当在二十日内予以书面答复，并与提出方共同确定协商的具体时间及其他相关事项。
日数余量 · 「二十日内」
-/
def check_6678eb062d16_20 := remaining .day 20
theorem rule_6678eb062d16_20 (used : Nat) :
    (∃ r : Int, check_6678eb062d16_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6678eb062d16_20 .day 19, check_6678eb062d16_20 .day 20, check_6678eb062d16_20 .day 21, check_6678eb062d16_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十三条　工资集体协商主要采用会议形式，也可以采用书面形式。但一方要求采用会议形式进行集体协商的，应当采用会议形式。
采用会议形式进行集体协商的，会议由双方首席协商代表轮流主持，并按照双方确定的程序协商讨论。会议内容应当有书面记录并经双方首席协商代表签字确认。
采用书面形式进行集体协商的，所提交的书面意见应当经全体协商代表签字确认。
协商双方应当在工资集体协商开始之日起三十个工作日内协商完毕，并在十个工作日内订立工资协议文本草案。
工作日数余量 · 「三十个工作日内」
-/
def check_6678eb062d16_23 := remaining .workday 30
theorem rule_6678eb062d16_23 (used : Nat) :
    (∃ r : Int, check_6678eb062d16_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_6678eb062d16_23 .workday 29, check_6678eb062d16_23 .workday 30, check_6678eb062d16_23 .workday 31, check_6678eb062d16_23 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十五条　企业方应当在工资协议签订后十日内将工资协议文本以及有关资料报送当地人力资源和社会保障行政部门；人力资源和社会保障行政部门自收到工资协议文本之日起十五日内未提出异议的，工资协议即行生效。
日数余量 · 「十日内」
-/
def check_6678eb062d16_25 := remaining .day 10
theorem rule_6678eb062d16_25 (used : Nat) :
    (∃ r : Int, check_6678eb062d16_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6678eb062d16_25 .day 9, check_6678eb062d16_25 .day 10, check_6678eb062d16_25 .day 11, check_6678eb062d16_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十七条　协商双方不得有下列行为：
（一）威胁或者利诱对方协商代表；
（二）提供虚假信息；
（三）无不可抗力等法定情形拖延集体协商进程；
（四）扰乱企业正常经营和社会公共秩序等不当行为；
（五）法律、法规禁止的其他行为。
禁止行为 · 「协商双方不得有下列行为：」
-/
def check_6678eb062d16_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6678eb062d16_27 (x1 x2 x3 x4 x5 : Bool) :
    check_6678eb062d16_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6678eb062d16_27, and_assoc]
example : (check_6678eb062d16_27 false false false false false, check_6678eb062d16_27 false false false false true, check_6678eb062d16_27 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第三十条　有下列情形之一的，可以终止、解除工资协议：
（一）企业解散、破产等原因，致使工资协议无法履行的；
（二）工资协议约定的终止或者解除条件出现的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以终止、解除工资协议：」
-/
def check_6678eb062d16_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6678eb062d16_30 (x1 x2 x3 : Bool) :
    check_6678eb062d16_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6678eb062d16_30, and_assoc]
example : (check_6678eb062d16_30 false false false, check_6678eb062d16_30 false false true, check_6678eb062d16_30 true false false) =
    (false, true, true) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第三十三条　开展行业性、区域性工资集体协商达成的工资协议草案，应当提交行业、区域职工代表大会讨论通过。
尚未建立行业、区域职工代表大会的，工资协议草案应当得到行业、区域适用范围内半数以上职工的同意。
通过的工资协议由双方首席协商代表签字，也可以由职工方首席协商代表分别与各企业法定代表人或者主要负责人签字，并由企业方代表报送当地人力资源和社会保障行政部门；人力资源和社会保障行政部门自收到工资协议文本之日起十五日内未提出异议的，工资协议即行生效。
日数余量 · 「自收到工资协议文本之日起十五日内」
-/
def check_6678eb062d16_33 := remaining .day 15
theorem rule_6678eb062d16_33 (used : Nat) :
    (∃ r : Int, check_6678eb062d16_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6678eb062d16_33 .day 14, check_6678eb062d16_33 .day 15, check_6678eb062d16_33 .day 16, check_6678eb062d16_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第四十一条　工资集体协商或者签订工资协议发生争议，双方应当协商解决。经两次以上协商无法达成一致意见的，双方可分别提请本方上一级组织调解解决。协商、调解不成的，任何一方均可以向人力资源和社会保障行政部门提请协调处理。人力资源和社会保障行政部门应当会同工会、企业代表组织等单位，对双方争议事项进行协调处理。
协调与调解都应当在十日内提出并在三十日内结束。
日数余量 · 「三十日内」
-/
def check_6678eb062d16_41 := remaining .day 30
theorem rule_6678eb062d16_41 (used : Nat) :
    (∃ r : Int, check_6678eb062d16_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6678eb062d16_41 .day 29, check_6678eb062d16_41 .day 30, check_6678eb062d16_41 .day 31, check_6678eb062d16_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第四十四条　有下列行为之一的，由人力资源和社会保障行政部门责令其在十五日内改正；逾期不改的，处以一万元以上三万元以下罚款，并可以对企业法定代表人或者主要负责人以及其他直接责任人员处以一千元以上二千元以下罚款： 
（一）违反本条例第二十条规定，拒绝或者拖延答复职工方提出开展工资集体协商要求的；
（二）违反本条例第二十四条规定，协商后双方形成一致意见，职工方要求签订工资协议，企业方拒绝的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6678eb062d16_44 := inBand 1000000 3000000
theorem rule_6678eb062d16_44 (fen : Nat) :
    check_6678eb062d16_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6678eb062d16_44 999999, check_6678eb062d16_44 1000000, check_6678eb062d16_44 3000000, check_6678eb062d16_44 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第五十一条　本条例自2011年6月1日起施行。
施行日 · 「本条例自2011年6月1日起施行。」
-/
def check_6678eb062d16_51 := reached 20110601
theorem rule_6678eb062d16_51 (d : Nat) (h : check_6678eb062d16_51 d) (later : Nat) (le : d ≤ later) :
    check_6678eb062d16_51 later := reached_later h le
example : ¬ check_6678eb062d16_51 20110531 ∧ check_6678eb062d16_51 20110601 := by
  unfold check_6678eb062d16_51 reached
  decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文
第十七条　市、县级市、区人民政府应当实施更加开放便利的人才引进政策，健全人才供求信息网络，畅通人才流动渠道，鼓励市场主体引进各类高端、紧缺人才。培育促进人力资源行业发展，建设人力资源服务产业园，全面提升人才服务保障水平。
市、县级市、区人民政府及其有关部门应当支持市场主体引进外籍高层次人才，为外籍人才停留居留、往返签证、出入境通关等提供便利；通过服务专窗统一办理工作许可和居留许可的，应当在七个工作日内一次办结。
工作日数余量 · 「七个工作日内」
-/
def check_fdb5285a6d90_17 := remaining .workday 7
theorem rule_fdb5285a6d90_17 (used : Nat) :
    (∃ r : Int, check_fdb5285a6d90_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_fdb5285a6d90_17 .workday 6, check_fdb5285a6d90_17 .workday 7, check_fdb5285a6d90_17 .workday 8, check_fdb5285a6d90_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文
第五十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_87fabaf35add_54 := reached 20251001
theorem rule_87fabaf35add_54 (d : Nat) (h : check_87fabaf35add_54 d) (later : Nat) (le : d ≤ later) :
    check_87fabaf35add_54 later := reached_later h le
example : ¬ check_87fabaf35add_54 20250930 ∧ check_87fabaf35add_54 20251001 := by
  unfold check_87fabaf35add_54 reached
  decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第四条　从事体育经营活动应当具备下列条件：
（一）有与经营项目相适应的体育活动场所；
（二）有符合规定标准的体育设施、器材；
（三）有符合规定的安全、消防、卫生、环保等保障条件和措施；
（四）有按照规定必须配备的体育专业技术人员；
（五）法律、法规、规章规定的其他条件。
全部条件 · 「从事体育经营活动应当具备下列条件：」
-/
def check_5ca36d02107e_4 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_5ca36d02107e_4 (x1 x2 x3 x4 x5 : Bool) :
    check_5ca36d02107e_4 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_5ca36d02107e_4, and_assoc]
example : (check_5ca36d02107e_4 true true true true true, check_5ca36d02107e_4 true true true true false, check_5ca36d02107e_4 false true true true true) =
    (true, false, false) := by decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第二十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_5ca36d02107e_25 := reached 20260101
theorem rule_5ca36d02107e_25 (d : Nat) (h : check_5ca36d02107e_25 d) (later : Nat) (le : d ≤ later) :
    check_5ca36d02107e_25 later := reached_later h le
example : ¬ check_5ca36d02107e_25 20251231 ∧ check_5ca36d02107e_25 20260101 := by
  unfold check_5ca36d02107e_25 reached
  decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第二十八条　建设工程可能影响供水设施安全的，建设单位在办理建设工程规划许可证前，应当向供水企业或者城建档案管理机构申请查询有关情况；供水企业或者城建档案管理机构应当在接到查询申请后三个工作日内给予书面答复。
建设工程影响供水设施的，建设单位应当按照与供水企业共同商定的供水设施保护措施或者迁移、重置方案组织实施，所需费用由建设单位承担；建设单位、施工单位在施工前，应当通知供水企业派专人到现场监督、指导。
工作日数余量 · 「三个工作日内」
-/
def check_6c0c2b241c1d_28 := remaining .workday 3
theorem rule_6c0c2b241c1d_28 (used : Nat) :
    (∃ r : Int, check_6c0c2b241c1d_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6c0c2b241c1d_28 .workday 2, check_6c0c2b241c1d_28 .workday 3, check_6c0c2b241c1d_28 .workday 4, check_6c0c2b241c1d_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第五十六条　违反本条例第三十条第一项规定，在城乡供水主干管道及其相关设施保护范围内，擅自建造建筑物和构筑物、埋设线杆，或者从事挖坑取土、种植树木等危害城乡供水主干管道及其相关设施活动的，由供水行政主管部门责令改正，并处以一千元以上五千元以下的罚款；造成损失的，赔偿损失。
违反本条例第三十条第二项、第六项、第七项规定，在沉淀池、贮水池保护范围内设置排污管道或者有毒有害场所，将产生或者使用有毒有害物质的生产用水管网与城乡公共供水管网直接连接，或者擅自将自建的供水设施与城乡公共供水管网连接的，由供水行政主管部门责令改正，并处以五万元以上十万元以下的罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
违反本条例第三十条第三项规定，擅自挖掘、占压、拆移供水管道及其附属设施的，由供水行政主管部门责令改正，有违法所得的没收违法所得，并处以三千元以上三万元以下的罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
违反本条例第三十条第三项至第五项、第八项规定，擅自启闭供水管道及其附属设施或者拆改保护标志，损坏供水设施，将避雷装置和电器地线连接在供水设施上，或者将其他输送不同水质的管网或者蒸汽、热水的管网与供水设施连接的，由供水行政主管部门责令改正，并对个人处以一千元以上五千元以下的罚款，对单位处以一万元以上五万元以下的罚款；造成损失的，赔偿损失。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6c0c2b241c1d_56 := inBand 5000000 10000000
theorem rule_6c0c2b241c1d_56 (fen : Nat) :
    check_6c0c2b241c1d_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6c0c2b241c1d_56 4999999, check_6c0c2b241c1d_56 5000000, check_6c0c2b241c1d_56 10000000, check_6c0c2b241c1d_56 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第五十八条　违反本条例第四十九条第二款、第三款规定，计划用水户未定期向供水行政主管部门提供用水情况的有关资料，或者未按照规定及时报送节水月统计报表的，由供水行政主管部门责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_6c0c2b241c1d_58 := inBand 20000 100000
theorem rule_6c0c2b241c1d_58 (fen : Nat) :
    check_6c0c2b241c1d_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6c0c2b241c1d_58 19999, check_6c0c2b241c1d_58 20000, check_6c0c2b241c1d_58 100000, check_6c0c2b241c1d_58 100001) =
    (false, true, true, false) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第五十九条　违反本条例第五十条第二款规定，特种用水行业经营者未采用低耗水、循环用水等节水技术、设备或者设施的，由水行政主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6c0c2b241c1d_59 := inBand 500000 2000000
theorem rule_6c0c2b241c1d_59 (fen : Nat) :
    check_6c0c2b241c1d_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6c0c2b241c1d_59 499999, check_6c0c2b241c1d_59 500000, check_6c0c2b241c1d_59 2000000, check_6c0c2b241c1d_59 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第六十条　违反本条例第五十一条规定，使用供水的新建、改建、扩建工程项目，应当配套建设的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由供水行政主管部门责令停止使用，限期改正，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6c0c2b241c1d_60 := inBand 5000000 10000000
theorem rule_6c0c2b241c1d_60 (fen : Nat) :
    check_6c0c2b241c1d_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6c0c2b241c1d_60 4999999, check_6c0c2b241c1d_60 5000000, check_6c0c2b241c1d_60 10000000, check_6c0c2b241c1d_60 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第六十一条　违反本条例第五十二条规定，已建节水设施的产权单位或者管理单位未按照规定维护、更新、改造节水设施，或者擅自停止使用节水设施的，由供水行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6c0c2b241c1d_61 := inBand 1000000 5000000
theorem rule_6c0c2b241c1d_61 (fen : Nat) :
    check_6c0c2b241c1d_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6c0c2b241c1d_61 999999, check_6c0c2b241c1d_61 1000000, check_6c0c2b241c1d_61 5000000, check_6c0c2b241c1d_61 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第六十二条　违反本条例第五十三条规定，对未经供水行政主管部门用水计划核定的建筑施工临时用水用户，供水企业擅自接管接表供水的，由市、县级市供水行政主管部门责令改正，并处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_6c0c2b241c1d_62 := inBand 1000000 3000000
theorem rule_6c0c2b241c1d_62 (fen : Nat) :
    check_6c0c2b241c1d_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6c0c2b241c1d_62 999999, check_6c0c2b241c1d_62 1000000, check_6c0c2b241c1d_62 3000000, check_6c0c2b241c1d_62 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文
第十九条　行业协会不得有下列行为：
（一）通过制订行业规则或者其他方式垄断市场，妨碍公平竞争，损害消费者、非会员单位的合法权益或者社会公共利益；
（二）滥用权力、限制会员开展正当的经营活动或者参与其他社会活动；
（三）在会员之间实施歧视性待遇；
（四）开展与本行业经营业务相同的经营活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「行业协会不得有下列行为：」
-/
def check_67a330f6da48_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_67a330f6da48_19 (x1 x2 x3 x4 x5 : Bool) :
    check_67a330f6da48_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_67a330f6da48_19, and_assoc]
example : (check_67a330f6da48_19 false false false false false, check_67a330f6da48_19 false false false false true, check_67a330f6da48_19 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第三十三条　利用公共汽车以及相关设施设置广告的，不得有下列行为：
（一）影响车辆安全行驶的；
（二）影响公共交通设施安全的；
（三）覆盖站牌和车辆运营标识的；
（四）依法禁止的其他行为。
禁止行为 · 「利用公共汽车以及相关设施设置广告的，不得有下列行为：」
-/
def check_2d1b19d5a5cd_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2d1b19d5a5cd_33 (x1 x2 x3 x4 : Bool) :
    check_2d1b19d5a5cd_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2d1b19d5a5cd_33, and_assoc]
example : (check_2d1b19d5a5cd_33 false false false false, check_2d1b19d5a5cd_33 false false false true, check_2d1b19d5a5cd_33 true false false false) =
    (false, true, true) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十三条　交通运输行政主管部门、道路运输管理机构和公共交通经营企业，应当建立举报、投诉处理制度，公开投诉电话，接受社会监督和乘客投诉。
交通运输行政主管部门、道路运输管理机构和公共交通经营企业接到举报、投诉后，应当及时核实，并于接到举报、投诉之日起十五日内答复举报人、投诉人。
日数余量 · 「十五日内」
-/
def check_2d1b19d5a5cd_53 := remaining .day 15
theorem rule_2d1b19d5a5cd_53 (used : Nat) :
    (∃ r : Int, check_2d1b19d5a5cd_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2d1b19d5a5cd_53 .day 14, check_2d1b19d5a5cd_53 .day 15, check_2d1b19d5a5cd_53 .day 16, check_2d1b19d5a5cd_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十四条　违反本条例第十九条第四项和第六项、第二十三条、第二十六条第二款规定，公共汽车经营企业有下列行为之一的，由道路运输管理机构责令改正，处以一千元以上三千元以下罚款：
（一）未对从业人员进行职业素质培训的；
（二）未及时提供信息和数据的；
（三）未按照规定的线路走向、站点、时间和班次运营的；
（四）投入运营的公共汽车不符合规定要求的。
任一情形 · 「违反本条例第十九条第四项和第六项、第二十三条、第二十六条第二款规定，公共汽车经营企业有下列行为之一的，由道路运输管理机构责令改正，处以一千元以上三千元以下罚款：」
-/
def check_2d1b19d5a5cd_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2d1b19d5a5cd_54 (x1 x2 x3 x4 : Bool) :
    check_2d1b19d5a5cd_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2d1b19d5a5cd_54, and_assoc]
example : (check_2d1b19d5a5cd_54 false false false false, check_2d1b19d5a5cd_54 false false false true, check_2d1b19d5a5cd_54 true false false false) =
    (false, true, true) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十六条　违反本条例第二十一条规定，公共汽车经营企业未依法取得公共汽车线路经营权许可进行公共汽车线路经营的，由道路运输管理机构责令停止违法行为，有违法所得的，没收违法所得，处以违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足五千元的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_2d1b19d5a5cd_56 := inBand 500000 3000000
theorem rule_2d1b19d5a5cd_56 (fen : Nat) :
    check_2d1b19d5a5cd_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2d1b19d5a5cd_56 499999, check_2d1b19d5a5cd_56 500000, check_2d1b19d5a5cd_56 3000000, check_2d1b19d5a5cd_56 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十七条　违反本条例第二十五条、第二十六条第一款规定，公共汽车经营企业擅自终止线路运营或者将没有道路运输证的车辆投入运营的，由道路运输管理机构责令改正，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_2d1b19d5a5cd_57 := inBand 300000 1000000
theorem rule_2d1b19d5a5cd_57 (fen : Nat) :
    check_2d1b19d5a5cd_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_2d1b19d5a5cd_57 299999, check_2d1b19d5a5cd_57 300000, check_2d1b19d5a5cd_57 1000000, check_2d1b19d5a5cd_57 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十九条　违反本条例第二十九条规定，公共汽车经营企业或者公共汽车设施建设单位未按照公共汽车线路经营权许可决定设置站点、站牌的，由道路运输管理机构责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2d1b19d5a5cd_59 := inBand 100000 300000
theorem rule_2d1b19d5a5cd_59 (fen : Nat) :
    check_2d1b19d5a5cd_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2d1b19d5a5cd_59 99999, check_2d1b19d5a5cd_59 100000, check_2d1b19d5a5cd_59 300000, check_2d1b19d5a5cd_59 300001) =
    (false, true, true, false) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第六十条　违反本条例第三十四条第一款规定，公共交通卡经营企业未及时向道路运输管理机构以及相关部门提供所需的信息和数据的，由道路运输管理机构责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2d1b19d5a5cd_60 := inBand 100000 300000
theorem rule_2d1b19d5a5cd_60 (fen : Nat) :
    check_2d1b19d5a5cd_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2d1b19d5a5cd_60 99999, check_2d1b19d5a5cd_60 100000, check_2d1b19d5a5cd_60 300000, check_2d1b19d5a5cd_60 300001) =
    (false, true, true, false) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第六十一条　违反本条例规定，有下列情形之一，属于建设、城乡规划、国土、工商、城市管理等部门职责的，由相关部门依照有关法律、法规予以处罚：
（一）擅自占用公共交通设施用地或者改变用途的；
（二）擅自拆除、迁移、占用公共交通设施的；
（三）利用公共汽车以及相关设施设置广告，影响车辆安全行驶、影响公共交通设施安全或者覆盖站牌和车辆运营标识的。
任一情形 · 「违反本条例规定，有下列情形之一，属于建设、城乡规划、国土、工商、城市管理等部门职责的，由相关部门依照有关法律、法规予以处罚：」
-/
def check_2d1b19d5a5cd_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2d1b19d5a5cd_61 (x1 x2 x3 : Bool) :
    check_2d1b19d5a5cd_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2d1b19d5a5cd_61, and_assoc]
example : (check_2d1b19d5a5cd_61 false false false, check_2d1b19d5a5cd_61 false false true, check_2d1b19d5a5cd_61 true false false) =
    (false, true, true) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第六十三条　违反本条例第五十四条第一款规定，货物装载源头单位未按照规定装载配载货物，或者未如实登记车辆证件信息、计重、开票、签发货运运单的，由相关行业监管部门责令改正，可以处一万元以上三万元以下罚款。
违反本条例第五十四条第三款规定，重点货物装载源头单位未安装称重监控设施或者未确保正常使用的，由相关行业监管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_583625fa1c80_63 := inBand 1000000 3000000
theorem rule_583625fa1c80_63 (fen : Nat) :
    check_583625fa1c80_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_583625fa1c80_63 999999, check_583625fa1c80_63 1000000, check_583625fa1c80_63 3000000, check_583625fa1c80_63 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第十条　单位养犬应当符合下列条件：
（一）属于国家级文物保护、危险物品存放、重要仓储、动物表演等单位，因工作特殊需要养犬，并有单位及其法定代表人的合法证明；
（二）有经过专业培训的管理人员负责训养管理；
（三）设有安全、牢固的犬笼、犬舍等设施。
全部条件 · 「单位养犬应当符合下列条件：」
-/
def check_5109e43796b2_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_5109e43796b2_10 (x1 x2 x3 : Bool) :
    check_5109e43796b2_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_5109e43796b2_10, and_assoc]
example : (check_5109e43796b2_10 true true true, check_5109e43796b2_10 true true false, check_5109e43796b2_10 false true true) =
    (true, false, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第十一条　个人养犬应当符合下列条件：
（一）具有本市常住户口或者暂住本市的合法证明；
（二）具有完全民事行为能力；
（三）具有固定住所且系独户居住。
全部条件 · 「个人养犬应当符合下列条件：」
-/
def check_5109e43796b2_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_5109e43796b2_11 (x1 x2 x3 : Bool) :
    check_5109e43796b2_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_5109e43796b2_11, and_assoc]
example : (check_5109e43796b2_11 true true true, check_5109e43796b2_11 true true false, check_5109e43796b2_11 false true true) =
    (true, false, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第二十条　单位和个人从事犬只养殖、训练活动的，应当符合下列条件：
（一）有距离居民住宅区五百米以上的场所；
（二）有安全、牢固的犬笼或者犬舍等设施，养殖场外墙高度不低于三米；
（三）配有专职或者兼职的兽医人员。
全部条件 · 「单位和个人从事犬只养殖、训练活动的，应当符合下列条件：」
-/
def check_5109e43796b2_20 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_5109e43796b2_20 (x1 x2 x3 : Bool) :
    check_5109e43796b2_20 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_5109e43796b2_20, and_assoc]
example : (check_5109e43796b2_20 true true true, check_5109e43796b2_20 true true false, check_5109e43796b2_20 false true true) =
    (true, false, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第二十八条　市、不设区的市农林部门应当设立犬只留检所,配备无害化处理设施。
犬只留检所负责收容伤人犬、疑似患有狂犬病犬、无主犬、遗弃犬、被收缴的犬只，接收多余犬、死亡犬，并依法进行检疫、防疫和无害化处理。犬只留检所收容的犬只，自收容之日起七日内可以被认领、领养；对无人认领、领养的，由农林部门负责处理。
鼓励有条件的单位和个人依法设立犬只收留场所，收留无主犬、遗弃犬、多余犬。犬只收留场所的具体管理办法，由市人民政府另行制定。
认领、领养犬只的，按照省物价部门核定的标准交纳饲养费。
日数余量 · 「自收容之日起七日内」
-/
def check_5109e43796b2_28 := remaining .day 7
theorem rule_5109e43796b2_28 (used : Nat) :
    (∃ r : Int, check_5109e43796b2_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5109e43796b2_28 .day 6, check_5109e43796b2_28 .day 7, check_5109e43796b2_28 .day 8, check_5109e43796b2_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第三十七条　有下列情形之一的，由公安部门按照下列规定给予处罚：
（一）违反本条例第八条规定，在养犬重点管理区个人养烈性犬和大型犬或者养犬超过限养数量的，以及单位和个人在禁养区域养犬的，责令限期整改；逾期未整改的，收缴其犬只，并可以对单位处以一千元以上五千元以下罚款，对个人处以五百元以上二千元以下罚款。
（二）违反本条例第十二条第一款规定，未经登记养犬的，责令限期补办手续；逾期未补办登记手续的，收缴其犬只，并可以对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。
（三）违反本条例第十四条、第十五条规定，养犬人不按期办理养犬登记延期手续和变更、注销、补办手续的，责令限期办理相关手续；逾期未办理相关手续的，收缴其犬只，并可以对养犬人处以二百元以上一千元以下罚款，吊销养犬登记证、收回犬牌。
（四）违反本条例第二十一条第一款规定，未向公安部门备案的，责令限期整改。
（五）违反本条例第二十二条规定，不如实记录犬只的品种、数量、流向的，责令限期整改；逾期未整改的，处以五百元以上二千元以下罚款。
（六）违反本条例第二十三条第一款第（五）项规定，养犬重点管理区内的单位对烈性犬、大型犬未栓养、圈养的或者外出遛犬的，责令整改，并可以处以一千元以上五千元以下罚款；情节严重的，收缴其犬只，吊销养犬登记证、收回犬牌。
（七）违反本条例第二十三条第一款第（六）项规定，在住宅小区的公用部位养犬的，责令限期整改；逾期未整改的，处以二百元以上一千元以下罚款，并可以收缴其犬只，吊销养犬登记证、收回犬牌。
（八）违反本条例第二十七条第一款规定，养犬人不配合公安部门将伤人犬或者疑似患有狂犬病的犬只送交犬只留检所的，对单位处以一千元以上一万元以下罚款，对个人处以二百元以上一千元以下罚款；情节严重的，收缴其犬只，吊销养犬登记证、收回犬牌。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_5109e43796b2_37 := inBand 100000 1000000
theorem rule_5109e43796b2_37 (fen : Nat) :
    check_5109e43796b2_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_5109e43796b2_37 99999, check_5109e43796b2_37 100000, check_5109e43796b2_37 1000000, check_5109e43796b2_37 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第三十九条　有下列情形之一的，由城市管理行政执法部门责令改正，并可以对单位处以五百元以上二千元以下罚款，对个人处以五十元以上五百元以下罚款；情节严重的，收缴其犬只，并由公安部门吊销养犬登记证、收回犬牌：
（一）违反本条例第二十三条第一款第（一）项规定，携犬进入公共场所的；
（二）违反本条例第二十三条第一款第（二）项规定，携犬外出不采取相应措施的；
（三）违反本条例第二十三条第一款第（三）项规定，携犬乘坐公共交通工具的；
（四）违反本条例第二十三条第一款第（四）项规定，在禁止遛犬区域和时间段遛犬的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_5109e43796b2_39 := inBand 50000 200000
theorem rule_5109e43796b2_39 (fen : Nat) :
    check_5109e43796b2_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5109e43796b2_39 49999, check_5109e43796b2_39 50000, check_5109e43796b2_39 200000, check_5109e43796b2_39 200001) =
    (false, true, true, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第四十条　违反本条例第二十三条第一款第（七）项规定，携犬人不清除其犬只在公共场所排泄的粪便，污染市容环境的，由城市管理行政执法部门责令改正，并可以处以二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_5109e43796b2_40 := inBand 2000 20000
theorem rule_5109e43796b2_40 (fen : Nat) :
    check_5109e43796b2_40 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_5109e43796b2_40 1999, check_5109e43796b2_40 2000, check_5109e43796b2_40 20000, check_5109e43796b2_40 20001) =
    (false, true, true, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第四十二条　有下列情形之一的，由工商行政管理部门依照工商管理法律、法规的规定进行处罚：
（一）违反本条例第二十一条第一款规定，违法从事犬只经营活动的；
（二）违反本条例第二十一条第二款规定，在住宅小区、写字楼内设立犬只经营场所的。
任一情形 · 「有下列情形之一的，由工商行政管理部门依照工商管理法律、法规的规定进行处罚：」
-/
def check_5109e43796b2_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5109e43796b2_42 (x1 x2 : Bool) :
    check_5109e43796b2_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5109e43796b2_42]
example : (check_5109e43796b2_42 false false, check_5109e43796b2_42 false true, check_5109e43796b2_42 true false) =
    (false, true, true) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第十一条　从事客运、货运出租汽车经营的个体工商户，应当具备下列条件：
（一）经营和管理方式符合行业有关规定；
（二）用于运营业务的车辆等级达到一级车况；
（三）车辆及配套设施、设备、标志符合国家标准、行业标准和市人民政府的有关规定；
（四）有符合规定的资金；
（五）有固定的停车场所；
（六）有独立承担民事责任的能力。
全部条件 · 「从事客运、货运出租汽车经营的个体工商户，应当具备下列条件：」
-/
def check_75b813b18933_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_75b813b18933_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_75b813b18933_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_75b813b18933_11, and_assoc]
example : (check_75b813b18933_11 true true true true true true, check_75b813b18933_11 true true true true true false, check_75b813b18933_11 false true true true true true) =
    (true, false, false) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第十四条　运输管理机构应当在受理申请之日起二十日内进行审查，作出许可或者不予许可的决定。不予许可的，书面说明理由。
申请人领取出租汽车经营资格证和出租汽车车辆运营证后，方可向所在地有关部门办理营业执照、税务登记、专用车辆号牌等手续。
运输管理机构应当给从事运营的客运、货运出租汽车驾驶员统一配发上岗服务卡，以便社会对驾驶员的服务进行监督。
日数余量 · 「二十日内」
-/
def check_75b813b18933_14 := remaining .day 20
theorem rule_75b813b18933_14 (used : Nat) :
    (∃ r : Int, check_75b813b18933_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_75b813b18933_14 .day 19, check_75b813b18933_14 .day 20, check_75b813b18933_14 .day 21, check_75b813b18933_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第二十一条　乘客、用户有下列情形之一的，出租汽车驾驶员可以拒绝提供服务：
（一）携带易燃、易爆等违禁物品的；
（二）无人陪同、监护的醉酒者、精神病患者要求乘车的；
（三）不愿承担依法收费的设施、路段通行费用的；
（四）出市境或者夜间出市区、去偏僻地区时，不按照规定随出租汽车驾驶员到就近的治安查报站点办理登记手续的；
（五）提出违反本条例或者交通管理、治安管理规定要求的。
任一情形 · 「乘客、用户有下列情形之一的，出租汽车驾驶员可以拒绝提供服务：」
-/
def check_75b813b18933_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75b813b18933_21 (x1 x2 x3 x4 x5 : Bool) :
    check_75b813b18933_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75b813b18933_21, and_assoc]
example : (check_75b813b18933_21 false false false false false, check_75b813b18933_21 false false false false true, check_75b813b18933_21 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第二十二条　出租汽车驾驶员无正当理由，不得拒绝乘客、用户的运送要求。有下列行为之一的，属于拒载：
（一）所驾驶车辆开启空车标志后，在停车候客站点或者准停路段停车候客时拒绝乘客、用户运送要求的；
（二）所驾驶车辆开启空车标志后，遇乘客、用户招手，停车后不提供运送服务的；
（三）运营中无正当理由中断运送服务的；
（四）已确认出租汽车调度台调度业务，无正当理由不提供运送服务的。
任一情形 · 「有下列行为之一的，属于拒载：」
-/
def check_75b813b18933_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_75b813b18933_22 (x1 x2 x3 x4 : Bool) :
    check_75b813b18933_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_75b813b18933_22, and_assoc]
example : (check_75b813b18933_22 false false false false, check_75b813b18933_22 false false false true, check_75b813b18933_22 true false false false) =
    (false, true, true) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第二十三条　出租汽车驾驶员应当按照物价部门核定的标准计价收费。有下列行为之一的，属于多收费：
（一）出具的车费发票金额超过收费标准的；
（二）超过计价器显示金额收费的；
（三）索要小费或者不找零钱的。
任一情形 · 「有下列行为之一的，属于多收费：」
-/
def check_75b813b18933_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_75b813b18933_23 (x1 x2 x3 : Bool) :
    check_75b813b18933_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_75b813b18933_23, and_assoc]
example : (check_75b813b18933_23 false false false, check_75b813b18933_23 false false true, check_75b813b18933_23 true false false) =
    (false, true, true) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第三十二条　运输管理机构或者出租汽车经营企业接到乘客、用户的投诉后，应当及时调查处理，并在十日内作出答复。
日数余量 · 「十日内」
-/
def check_75b813b18933_32 := remaining .day 10
theorem rule_75b813b18933_32 (used : Nat) :
    (∃ r : Int, check_75b813b18933_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_75b813b18933_32 .day 9, check_75b813b18933_32 .day 10, check_75b813b18933_32 .day 11, check_75b813b18933_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第三十八条　违反本条例第十五条第一款规定，无出租汽车经营资格证及出租汽车车辆运营证从事出租汽车经营活动的，由运输管理机构责令停止经营；有违法所得的，没收违法所得，处以违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处以三万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
有出租汽车经营资格证，但无出租汽车车辆运营证从事出租汽车经营活动的，责令改正，每辆车处以一千元以上五千元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_75b813b18933_38 := inBand 3000000 10000000
theorem rule_75b813b18933_38 (fen : Nat) :
    check_75b813b18933_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_75b813b18933_38 2999999, check_75b813b18933_38 3000000, check_75b813b18933_38 10000000, check_75b813b18933_38 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第三十九条　违反本条例第十五条第二款规定，涂改、伪造、租借、买卖出租汽车经营资格证、出租汽车车辆运营证或者出租汽车驾驶员资格证的，由运输管理机构收缴有关证件，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_75b813b18933_39 := inBand 200000 1000000
theorem rule_75b813b18933_39 (fen : Nat) :
    check_75b813b18933_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_75b813b18933_39 199999, check_75b813b18933_39 200000, check_75b813b18933_39 1000000, check_75b813b18933_39 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第四十一条　出租汽车经营者有下列行为之一的，由运输管理机构责令改正，按照下列规定给予处罚：
（一）违反本条例第十六条、第二十六条第（一）项规定，超出批准的经营范围和核定的区域从事经营活动的，处以一千元以上三千元以下罚款；情节严重的，吊销出租汽车经营资格证；
（二）违反本条例第十七条第（四）项、第二十七条规定，不定期维护、检测出租车辆的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_75b813b18933_41 := inBand 100000 300000
theorem rule_75b813b18933_41 (fen : Nat) :
    check_75b813b18933_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_75b813b18933_41 99999, check_75b813b18933_41 100000, check_75b813b18933_41 300000, check_75b813b18933_41 300001) =
    (false, true, true, false) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第四十二条　出租汽车驾驶员有下列行为之一的，由运输管理机构责令改正，按照下列规定给予处罚：
（一）违反本条例第十九条第（一）项、第（三）项规定，未携带运营证件，未按照规定放置服务卡，或者未按照规定要求显示空车标志的，处以五十元以上二百元以下罚款；
（二）违反本条例第十九条第（五）项、第（七）项、第二十二条规定，不按照合理线路或者乘客、用户要求的线路行驶，不按照规定使用计价器或者拒载的，处以一百元以上一千元以下罚款；
（三）违反条例第十九条第（九）项规定，不遵守停车候客站点管理规定，扰乱正常运营秩序的，处以五百元以上二千元以下罚款；
（四）违反本条例第二十三条规定，有多收费行为的，处以一千元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_75b813b18933_42 := inBand 5000 20000
theorem rule_75b813b18933_42 (fen : Nat) :
    check_75b813b18933_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_75b813b18933_42 4999, check_75b813b18933_42 5000, check_75b813b18933_42 20000, check_75b813b18933_42 20001) =
    (false, true, true, false) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第四十三条　出租汽车经营者或者出租汽车驾驶员违反本条例第二十条、第二十九条第一款规定，将出租汽车交给无出租汽车驾驶员资格证和服务卡的人员驾驶运营，或者不接受运输管理机构检查的，由运输管理机构责令改正，处以一千元以上二千元以下罚款；情节严重的，可以责令暂停运营五天以上十五天以下。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_75b813b18933_43 := inBand 100000 200000
theorem rule_75b813b18933_43 (fen : Nat) :
    check_75b813b18933_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_75b813b18933_43 99999, check_75b813b18933_43 100000, check_75b813b18933_43 200000, check_75b813b18933_43 200001) =
    (false, true, true, false) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第十二条　常务委员会应当在每届第一年度制定立法规划和本年度立法计划；根据立法规划，结合实际需要，在每年十二月三十一日前制定下一年度的立法计划。
常务委员会法制工作机构负责编制立法规划草案和立法计划草案。立法规划、立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过，印发常务委员会会议，并向社会公布。
常务委员会法制工作机构编制立法规划草案和立法计划草案应当广泛征求意见，会同有关专门委员会和常务委员会工作机构，组织市人民政府法制机构以及有关部门和单位开展立法必要性、可行性研究论证。
立法规划、立法计划应当在通过前征求江苏省人民代表大会常务委员会的意见。立法规划应当在每届第一年度，年度立法计划应当在上一年十二月三十一日前，专项立法计划应当在通过之日起十日内书面报送江苏省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_277a9dd402aa_12 := remaining .day 10
theorem rule_277a9dd402aa_12 (used : Nat) :
    (∃ r : Int, check_277a9dd402aa_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_277a9dd402aa_12 .day 9, check_277a9dd402aa_12 .day 10, check_277a9dd402aa_12 .day 11, check_277a9dd402aa_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第四十九条　地方性法规经市人民代表大会或者常务委员会会议通过后，由常务委员会在通过之日起十五日内将报请批准的地方性法规的书面报告、文本、说明和有关资料报送江苏省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_277a9dd402aa_49 := remaining .day 15
theorem rule_277a9dd402aa_49 (used : Nat) :
    (∃ r : Int, check_277a9dd402aa_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_277a9dd402aa_49 .day 14, check_277a9dd402aa_49 .day 15, check_277a9dd402aa_49 .day 16, check_277a9dd402aa_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第五十二条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和专门委员会以及县级市、区人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
常务委员会法制工作机构会同有关部门研究拟订地方性法规解释草案，由主任会议决定是否提请常务委员会会议审议。
地方性法规解释草案经常务委员会审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，及时在《无锡市人民代表大会常务委员会公报》、无锡人大网和《无锡日报》上刊载，并在公布之日起三十日内报江苏省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_277a9dd402aa_52 := remaining .day 30
theorem rule_277a9dd402aa_52 (used : Nat) :
    (∃ r : Int, check_277a9dd402aa_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_277a9dd402aa_52 .day 29, check_277a9dd402aa_52 .day 30, check_277a9dd402aa_52 .day 31, check_277a9dd402aa_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文
第十九条　发展改革部门收到需要衔接审查的规划草案后，应当在二十个工作日内出具衔接审查意见，作为规划草案提请批准或者决定的必备要件；情况复杂的，可以延长二十个工作日。
工作日数余量 · 「二十个工作日内」
-/
def check_f20523b276f8_19 := remaining .workday 20
theorem rule_f20523b276f8_19 (used : Nat) :
    (∃ r : Int, check_f20523b276f8_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_f20523b276f8_19 .workday 19, check_f20523b276f8_19 .workday 20, check_f20523b276f8_19 .workday 21, check_f20523b276f8_19 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文
第三十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f20523b276f8_39 := reached 20260101
theorem rule_f20523b276f8_39 (d : Nat) (h : check_f20523b276f8_39 d) (later : Nat) (le : d ≤ later) :
    check_f20523b276f8_39 later := reached_later h le
example : ¬ check_f20523b276f8_39 20251231 ∧ check_f20523b276f8_39 20260101 := by
  unfold check_f20523b276f8_39 reached
  decide

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文
第二十四条　本条例自１９９９年８月１日起施行。
施行日 · 「本条例自１９９９年８月１日起施行。」
-/
def check_1a3fe46da0c2_24 := reached 19990801
theorem rule_1a3fe46da0c2_24 (d : Nat) (h : check_1a3fe46da0c2_24 d) (later : Nat) (le : d ≤ later) :
    check_1a3fe46da0c2_24 later := reached_later h le
example : ¬ check_1a3fe46da0c2_24 19990731 ∧ check_1a3fe46da0c2_24 19990801 := by
  unfold check_1a3fe46da0c2_24 reached
  decide

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文
第六十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_11cef00b7965_67 := reached 20240501
theorem rule_11cef00b7965_67 (d : Nat) (h : check_11cef00b7965_67 d) (later : Nat) (le : d ≤ later) :
    check_11cef00b7965_67 later := reached_later h le
example : ¬ check_11cef00b7965_67 20240430 ∧ check_11cef00b7965_67 20240501 := by
  unfold check_11cef00b7965_67 reached
  decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第二十四条　市、县级市人民政府和有关部门对符合地名命名规定和规范的地名，应当在三十日内予以批准。不予批准的，应当书面说明理由。
日数余量 · 「三十日内」
-/
def check_38bfce2b8504_24 := remaining .day 30
theorem rule_38bfce2b8504_24 (used : Nat) :
    (∃ r : Int, check_38bfce2b8504_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_38bfce2b8504_24 .day 29, check_38bfce2b8504_24 .day 30, check_38bfce2b8504_24 .day 31, check_38bfce2b8504_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第二十七条　地名更名依照地名命名程序申请与办理。
有下列情形之一的，应当更名：
（一）行政区划、区域调整需要变更县级市、区、镇（街道）、建制村、社区等名称的；
（二）道路发生变化需要变更道路名称的；
（三）道路更名需要变更门牌号的；
（四）社会公众普遍要求更名的；
（五）法律、法规规定的其他应当更名的情形。
任一情形 · 「有下列情形之一的，应当更名：」
-/
def check_38bfce2b8504_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38bfce2b8504_27 (x1 x2 x3 x4 x5 : Bool) :
    check_38bfce2b8504_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38bfce2b8504_27, and_assoc]
example : (check_38bfce2b8504_27 false false false false false, check_38bfce2b8504_27 false false false false true, check_38bfce2b8504_27 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第四十五条　地名标志有下列情形之一的，地名主管部门应当通知地名标志设置、管理责任人在三十日内进行修复、更换或者调整：
（一）破损、缺失或者字迹不清、残缺不全的；
（二）未使用标准地名的；
（三）样式、规格不符合国家标准的；
（四）设置位置不规范的；
（五）地名已经更名但地名标志未更改的；
（六）法律、法规规定的其他应当修复、更换或者调整的情形。
任一情形 · 「地名标志有下列情形之一的，地名主管部门应当通知地名标志设置、管理责任人在三十日内进行修复、更换或者调整：」
-/
def check_38bfce2b8504_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_38bfce2b8504_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_38bfce2b8504_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_38bfce2b8504_45, and_assoc]
example : (check_38bfce2b8504_45 false false false false false false, check_38bfce2b8504_45 false false false false false true, check_38bfce2b8504_45 true false false false false false) =
    (false, true, true) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第五十四条　违反本条例第二十九条规定的，按照下列规定予以处罚：
（一）擅自进行地名命名、更名的，由有审批权的行政机关责令限期改正；逾期不改正的，予以取缔，并对违法单位通报批评。
（二）擅自编排门牌号的，由公安机关责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_38bfce2b8504_54 := inBand 100000 500000
theorem rule_38bfce2b8504_54 (fen : Nat) :
    check_38bfce2b8504_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_38bfce2b8504_54 99999, check_38bfce2b8504_54 100000, check_38bfce2b8504_54 500000, check_38bfce2b8504_54 500001) =
    (false, true, true, false) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第五十六条　违反本条例第四十六条第一款规定，擅自设置、拆除、移动、涂改、遮挡、损毁地名标志的，由地名标志设置、维护和管理部门责令改正并对责任人员处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_38bfce2b8504_56 := inBand 100000 500000
theorem rule_38bfce2b8504_56 (fen : Nat) :
    check_38bfce2b8504_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_38bfce2b8504_56 99999, check_38bfce2b8504_56 100000, check_38bfce2b8504_56 500000, check_38bfce2b8504_56 500001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第二十八条　禁止下列损害或者影响城市照明设施正常、安全运行的行为：
（一）擅自迁移、拆除、改动、利用、停用城市照明设施；
（二）擅自在城市照明设施上架设线缆、设置指示牌、宣传品等；
（三）擅自接用城市照明电源；
（四）在城市照明设施周边擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（五）在城市照明设施上刻划、涂污；
（六）其他可能损害或者影响城市照明设施正常、安全运行的行为。
禁止行为 · 「禁止下列损害或者影响城市照明设施正常、安全运行的行为：」
-/
def check_40e31bcb6950_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_40e31bcb6950_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_40e31bcb6950_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_40e31bcb6950_28, and_assoc]
example : (check_40e31bcb6950_28 false false false false false false, check_40e31bcb6950_28 false false false false false true, check_40e31bcb6950_28 true false false false false false) =
    (false, true, true) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十二条　违反本条例第十条规定，未在城市道路、居住区内道路、广场、公园绿地、风景名胜区设置功能照明设施的，由城市照明行政主管部门责令建设单位限期改正，并可以处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_40e31bcb6950_42 := inBand 1000000 5000000
theorem rule_40e31bcb6950_42 (fen : Nat) :
    check_40e31bcb6950_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_40e31bcb6950_42 999999, check_40e31bcb6950_42 1000000, check_40e31bcb6950_42 5000000, check_40e31bcb6950_42 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十三条　违反本条例第十一条规定，未按规定在相关区域和重要建筑物、构筑物设置景观照明设施的，由城市照明行政主管部门责令建设单位限期改正；逾期不改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_40e31bcb6950_43 := inBand 500000 2000000
theorem rule_40e31bcb6950_43 (fen : Nat) :
    check_40e31bcb6950_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_40e31bcb6950_43 499999, check_40e31bcb6950_43 500000, check_40e31bcb6950_43 2000000, check_40e31bcb6950_43 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十四条　违反本条例第十九条规定，城市照明工程未经验收或者验收不合格交付使用的，由城市照明行政主管部门责令改正；逾期不改正的，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_40e31bcb6950_44 := inBand 2000000 10000000
theorem rule_40e31bcb6950_44 (fen : Nat) :
    check_40e31bcb6950_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_40e31bcb6950_44 1999999, check_40e31bcb6950_44 2000000, check_40e31bcb6950_44 10000000, check_40e31bcb6950_44 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十六条　违反本条例第二十四条规定，城市照明设施破损、照明质量或者照明效果不能满足要求或者存在安全隐患的，由城市照明行政主管部门责令改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_40e31bcb6950_46 := inBand 1000000 5000000
theorem rule_40e31bcb6950_46 (fen : Nat) :
    check_40e31bcb6950_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_40e31bcb6950_46 999999, check_40e31bcb6950_46 1000000, check_40e31bcb6950_46 5000000, check_40e31bcb6950_46 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十七条　违反本条例第二十六条规定，未按照规定设置临时照明设施或者未采取相应保护措施的，由城市照明行政主管部门责令改正，并处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_40e31bcb6950_47 := inBand 2000000 10000000
theorem rule_40e31bcb6950_47 (fen : Nat) :
    check_40e31bcb6950_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_40e31bcb6950_47 1999999, check_40e31bcb6950_47 2000000, check_40e31bcb6950_47 10000000, check_40e31bcb6950_47 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十八条　违反本条例第二十八条规定，有下列损害或者影响城市照明设施正常、安全运行的行为之一的，由城市照明行政主管部门责令改正，并按照下列规定予以处罚：
（一）擅自迁移、拆除、改动、利用、停用城市照明设施的，或者擅自在城市照明设施上架设线缆、设置指示牌、宣传品等的，对个人处以二百元以上一千元以下罚款，对单位处以一万元以上五万元以下罚款；
（二）擅自接用城市照明电源的，责令停止违法行为，并处以实际查明电量电费额二倍以上五倍以下的罚款；
（三）在城市照明设施周边擅自植树、挖坑取土的，对个人处以二百元以上一千元以下罚款，对单位处以五千元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_40e31bcb6950_48 := inBand 1000000 5000000
theorem rule_40e31bcb6950_48 (fen : Nat) :
    check_40e31bcb6950_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_40e31bcb6950_48 999999, check_40e31bcb6950_48 1000000, check_40e31bcb6950_48 5000000, check_40e31bcb6950_48 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第五十一条　本条例自2014年10月1日起施行。
施行日 · 「本条例自2014年10月1日起施行。」
-/
def check_40e31bcb6950_51 := reached 20141001
theorem rule_40e31bcb6950_51 (d : Nat) (h : check_40e31bcb6950_51 d) (later : Nat) (le : d ≤ later) :
    check_40e31bcb6950_51 later := reached_later h le
example : ¬ check_40e31bcb6950_51 20140930 ∧ check_40e31bcb6950_51 20141001 := by
  unfold check_40e31bcb6950_51 reached
  decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第二十七条　城市各类新建管线应当避让现有树木。确实无法避让的，在设计或者施工前，有关部门应当会同城市绿化行政主管部门确定并采取保护措施。
为保证管线的安全使用需要修剪树木的，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪，承担修剪费用的办法，由市人民政府规定。
因不可抗力致使树木倾斜危及管线安全时，管线管理单位可以先行扶正或者砍伐树木，但应当在三个工作日内报告城市绿化行政主管部门和绿地管理单位。
工作日数余量 · 「三个工作日内」
-/
def check_de93a6ce8d7a_27 := remaining .workday 3
theorem rule_de93a6ce8d7a_27 (used : Nat) :
    (∃ r : Int, check_de93a6ce8d7a_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_de93a6ce8d7a_27 .workday 2, check_de93a6ce8d7a_27 .workday 3, check_de93a6ce8d7a_27 .workday 4, check_de93a6ce8d7a_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第三十四条　有下列行为之一的，各级人民政府或者城市绿化行政主管部门应当给予表扬或者奖励：
（一）实施城市绿化规划、改善城市绿化面貌，成绩显著的；
（二）对绿化规划、建设、管理和保护提出合理化建议，被采纳的；
（三）检举或者制止破坏绿化行为，效果显著的；
（四）举报城市绿化工作人员滥用职权、徇私舞弊的行为，经查实的；
（五）其他应当给予表扬或者奖励的行为。
任一情形 · 「有下列行为之一的，各级人民政府或者城市绿化行政主管部门应当给予表扬或者奖励：」
-/
def check_de93a6ce8d7a_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de93a6ce8d7a_34 (x1 x2 x3 x4 x5 : Bool) :
    check_de93a6ce8d7a_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de93a6ce8d7a_34, and_assoc]
example : (check_de93a6ce8d7a_34 false false false false false, check_de93a6ce8d7a_34 false false false false true, check_de93a6ce8d7a_34 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第二十二条　城市道路范围内禁止下列行为：
（一）烧、砸、轧、刮和污损城市道路；
（二）偷盗、挪动、毁损城市道路附属设施；
（三）机动车在桥面上停放或者试刹车；
（四）利用桥梁、隧道设施进行牵拉、吊装等作业；
（五）法律、法规禁止的其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_c208b48f7dc5_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c208b48f7dc5_22 (x1 x2 x3 x4 x5 : Bool) :
    check_c208b48f7dc5_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c208b48f7dc5_22, and_assoc]
example : (check_c208b48f7dc5_22 false false false false false, check_c208b48f7dc5_22 false false false false true, check_c208b48f7dc5_22 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第三十九条　违反本条例第十七条规定，有关产权单位发现检查井（含井盖）、箱盖或者城市道路附属设施破损、移位、沉降、缺失等影响交通和安全，未立即设立警示标志或者未及时予以更换、正位、修复、补缺的，由市政行政主管部门或者其他有关部门责令限期改正，逾期不改正的，处以二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c208b48f7dc5_39 := inBand 200000 2000000
theorem rule_c208b48f7dc5_39 (fen : Nat) :
    check_c208b48f7dc5_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c208b48f7dc5_39 199999, check_c208b48f7dc5_39 200000, check_c208b48f7dc5_39 2000000, check_c208b48f7dc5_39 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第四十条　违反本条例规定，有下列行为之一的，由市政行政主管部门责令改正，处以五千元以上二万元以下罚款；造成城市道路损坏的，应当修复或者给予赔偿：
（一）违反第二十二条第一项规定，烧、砸、轧、刮、污损城市道路的；
（二）违反第二十二条第四项规定，利用桥梁、隧道设施进行牵拉、吊装等作业的；
（三）违反第三十六条规定，擅自在城市桥梁、隧道安全保护区域内从事河道疏浚、河道挖掘、建筑打桩、地下管道顶进、爆破、基坑开挖等作业影响桥梁、隧道功能和安全活动的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c208b48f7dc5_40 := inBand 500000 2000000
theorem rule_c208b48f7dc5_40 (fen : Nat) :
    check_c208b48f7dc5_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c208b48f7dc5_40 499999, check_c208b48f7dc5_40 500000, check_c208b48f7dc5_40 2000000, check_c208b48f7dc5_40 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第四十一条　违反本条例第二十九条第三款、第三十四条第四项规定，有下列行为之一的，由市政行政主管部门责令改正，并处以五千元以上二万元以下的罚款：
（一）擅自改变占用用途或者转让的；
（二）擅自移动、拆除城市道路附属设施的。
任一情形 · 「违反本条例第二十九条第三款、第三十四条第四项规定，有下列行为之一的，由市政行政主管部门责令改正，并处以五千元以上二万元以下的罚款：」
-/
def check_c208b48f7dc5_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c208b48f7dc5_41 (x1 x2 : Bool) :
    check_c208b48f7dc5_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c208b48f7dc5_41]
example : (check_c208b48f7dc5_41 false false, check_c208b48f7dc5_41 false true, check_c208b48f7dc5_41 true false) =
    (false, true, true) := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第二十四条　违反本规定，配售凉菜、改刀熟食、色拉和生食水产品的，没收违法所得和违法经营的食品，并可以没收用于违法经营的工具、设备、原料等物品；违法经营的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4d530027a2df_24 := inBand 5000000 10000000
theorem rule_4d530027a2df_24 (fen : Nat) :
    check_4d530027a2df_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4d530027a2df_24 4999999, check_4d530027a2df_24 5000000, check_4d530027a2df_24 10000000, check_4d530027a2df_24 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文
第三十二条　滨水公共空间内禁止下列行为：
（一）游泳，擅自捕捞，擅自放生外来物种；
（二）非机动车进入漫步道、跑步道；
（三）擅自设置临时停车泊位；
（四）擅自摆摊设点；
（五）擅自占用城市绿化用地；
（六）擅自在绿地内举办展览、宣传、演出、影视剧拍摄、商业摄影活动；
（七）在树木、地面、建（构）筑物或者其他设施上刻画、涂写、喷涂；
（八）擅自悬挂张贴宣传品或者违反规定设置户外广告设施；
（九）损坏安全标识和指示标识、水上救助器材、公共艺术品设施；
（十）违反规定停泊船舶；
（十一）非机动车未按照指定地点停放，影响市容；
（十二）法律、法规规定的其他禁止行为。
禁止行为 · 「滨水公共空间内禁止下列行为：」
-/
def check_411d801f030f_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_411d801f030f_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_411d801f030f_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_411d801f030f_32, and_assoc]
example : (check_411d801f030f_32 false false false false false false false false false false false false, check_411d801f030f_32 false false false false false false false false false false false true, check_411d801f030f_32 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文
第十三条　符合本条例规定，行为人有下列行为之一且表现突出的，应当确认为见义勇为人员：
（一）同危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的；
（二）同侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为作斗争的；
（三）协助追捕犯罪嫌疑人、被告人、罪犯或者协助侦破重大刑事案件的；
（四）抢险、救灾、救人的；
（五）其他属于见义勇为的行为。
任一情形 · 「符合本条例规定，行为人有下列行为之一且表现突出的，应当确认为见义勇为人员：」
-/
def check_58f8394d5e5b_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_58f8394d5e5b_13 (x1 x2 x3 x4 x5 : Bool) :
    check_58f8394d5e5b_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_58f8394d5e5b_13, and_assoc]
example : (check_58f8394d5e5b_13 false false false false false, check_58f8394d5e5b_13 false false false false true, check_58f8394d5e5b_13 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第三十二条　生产经营单位及其有关负责人或者其他人员不得有下列行为：
（一）违反操作规程或者违反安全管理规定从事爆破、吊装、高处作业、有限（受限）空间作业、临近油气输送管道作业、临近高压输电线路作业、建筑物和构筑物拆除、大型检修以及涉及危险物品的场所动火和临时用电等危险作业；
（二）超过核定的生产能力、强度或者定员进行生产；
（三）违规在实验室研发阶段批量生产危险化学品；
（四）伪造、故意使用虚假工艺文件、化学品安全技术说明书、安全管理台账等严重影响安全生产的资料；
（五）使用报废或者应当报废的设施、设备、产品；
（六）将生产、经营、储存、使用危险物品的车间、商店、仓库与员工宿舍设在同一座建筑物内；
（七）关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息；
（八）法律、法规禁止的其他行为。
禁止行为 · 「生产经营单位及其有关负责人或者其他人员不得有下列行为：」
-/
def check_3f1138a69e6d_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3f1138a69e6d_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3f1138a69e6d_32 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3f1138a69e6d_32, and_assoc]
example : (check_3f1138a69e6d_32 false false false false false false false false, check_3f1138a69e6d_32 false false false false false false false true, check_3f1138a69e6d_32 true false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第七十九条　违反本条例第十五条第二款规定，生产经营单位未按照规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，处以一万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处以十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处以二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3f1138a69e6d_79 := inBand 1000000 10000000
theorem rule_3f1138a69e6d_79 (fen : Nat) :
    check_3f1138a69e6d_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3f1138a69e6d_79 999999, check_3f1138a69e6d_79 1000000, check_3f1138a69e6d_79 10000000, check_3f1138a69e6d_79 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第八十条　违反本条例第二十五条规定，生产经营单位雇佣他人提供劳务或者接受其他单位委托培训人员从事作业活动，未对其进行岗位安全操作规程和安全操作技能教育和培训的，责令限期改正，处以一万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处以十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处以二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3f1138a69e6d_80 := inBand 1000000 10000000
theorem rule_3f1138a69e6d_80 (fen : Nat) :
    check_3f1138a69e6d_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3f1138a69e6d_80 999999, check_3f1138a69e6d_80 1000000, check_3f1138a69e6d_80 10000000, check_3f1138a69e6d_80 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第八十一条　违反本条例第二十六条规定，相关作业在本单位进行，生产经营单位未与受托方书面明确安全生产责任，或者未告知危险因素，或者未纳入本单位统一管理的，责令限期改正，处以二万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处以十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处以二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3f1138a69e6d_81 := inBand 2000000 10000000
theorem rule_3f1138a69e6d_81 (fen : Nat) :
    check_3f1138a69e6d_81 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3f1138a69e6d_81 1999999, check_3f1138a69e6d_81 2000000, check_3f1138a69e6d_81 10000000, check_3f1138a69e6d_81 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第八十四条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_3f1138a69e6d_84 := reached 20230701
theorem rule_3f1138a69e6d_84 (d : Nat) (h : check_3f1138a69e6d_84 d) (later : Nat) (le : d ≤ later) :
    check_3f1138a69e6d_84 later := reached_later h le
example : ¬ check_3f1138a69e6d_84 20230630 ∧ check_3f1138a69e6d_84 20230701 := by
  unfold check_3f1138a69e6d_84 reached
  decide

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文
第二十四条　宜兴紫砂生产经营主体不得有下列行为：
（一）以假充真，以次充好；
（二）侵犯他人著作权、专利权和商标权；
（三）擅自使用或者伪造宜兴紫砂地理标志专用标志；
（四）擅自使用他人有一定影响的名称（包括简称、字号等）、姓名（包括笔名、艺名、网名、译名等）；
（五）对职称、荣誉称号以及作品获奖信息等作虚假或者引人误解的商业宣传，欺骗、误导消费者；
（六）其他违反法律、法规的行为。
禁止行为 · 「宜兴紫砂生产经营主体不得有下列行为：」
-/
def check_922c826c40d6_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_922c826c40d6_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_922c826c40d6_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_922c826c40d6_24, and_assoc]
example : (check_922c826c40d6_24 false false false false false false, check_922c826c40d6_24 false false false false false true, check_922c826c40d6_24 true false false false false false) =
    (false, true, true) := by decide

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文
第三十条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_922c826c40d6_30 := reached 20261001
theorem rule_922c826c40d6_30 (d : Nat) (h : check_922c826c40d6_30 d) (later : Nat) (le : d ≤ later) :
    check_922c826c40d6_30 later := reached_later h le
example : ¬ check_922c826c40d6_30 20260930 ∧ check_922c826c40d6_30 20261001 := by
  unfold check_922c826c40d6_30 reached
  decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文
第十条　申请举行的集会、游行、示威有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威有下列情形之一的，不予许可：」
-/
def check_f5dd9a29fb18_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f5dd9a29fb18_10 (x1 x2 x3 x4 : Bool) :
    check_f5dd9a29fb18_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f5dd9a29fb18_10, and_assoc]
example : (check_f5dd9a29fb18_10 false false false false, check_f5dd9a29fb18_10 false false false true, check_f5dd9a29fb18_10 true false false false) =
    (false, true, true) := by decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文
第十八条　依法举行的集会、游行、示威，任何人不得扰乱、冲击和破坏。
遇有下列情形之一，人民警察应当予以制止：
（一）以暴力、威胁手段扰乱集会、游行、示威的；
（二）聚众冲击集会、游行、示威队伍的；
（三）以其他方法干扰、破坏集会、游行、示威正常进行的。
任一情形 · 「遇有下列情形之一，人民警察应当予以制止：」
-/
def check_f5dd9a29fb18_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f5dd9a29fb18_18 (x1 x2 x3 : Bool) :
    check_f5dd9a29fb18_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f5dd9a29fb18_18, and_assoc]
example : (check_f5dd9a29fb18_18 false false false, check_f5dd9a29fb18_18 false false true, check_f5dd9a29fb18_18 true false false) =
    (false, true, true) := by decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文
第二十条　集会、游行、示威在进行中遇有下列情形之一的，人民警察现场负责人有权改变集会地点、行进路线或者采取其他必要措施：
（一）发生重大交通事故或者交通堵塞的；
（二）发生火灾事故的；
（三）发生严重治安、刑事案件的；
（四）遇有其他不可预料情况的。
任一情形 · 「集会、游行、示威在进行中遇有下列情形之一的，人民警察现场负责人有权改变集会地点、行进路线或者采取其他必要措施：」
-/
def check_f5dd9a29fb18_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f5dd9a29fb18_20 (x1 x2 x3 x4 : Bool) :
    check_f5dd9a29fb18_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f5dd9a29fb18_20, and_assoc]
example : (check_f5dd9a29fb18_20 false false false false, check_f5dd9a29fb18_20 false false false true, check_f5dd9a29fb18_20 true false false false) =
    (false, true, true) := by decide

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文
第五十四条　违反本条例第十六条第一款规定，侵占社区居家养老服务设施或者擅自改变用途的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处三万元以上十万元以下罚款。
违反本条例第十六条第一款规定，擅自拆除社区居家养老服务设施的，由民政部门责令限期改正；逾期不改正的，责令退还建设补贴和有关费用，处五万元以上五十万元以下罚款，情节严重的处五十万元以上一百万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_61d4f2868fa2_54 := inBand 3000000 10000000
theorem rule_61d4f2868fa2_54 (fen : Nat) :
    check_61d4f2868fa2_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_61d4f2868fa2_54 2999999, check_61d4f2868fa2_54 3000000, check_61d4f2868fa2_54 10000000, check_61d4f2868fa2_54 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文
第五十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_61d4f2868fa2_58 := reached 20240501
theorem rule_61d4f2868fa2_58 (d : Nat) (h : check_61d4f2868fa2_58 d) (later : Nat) (le : d ≤ later) :
    check_61d4f2868fa2_58 later := reached_later h le
example : ¬ check_61d4f2868fa2_58 20240430 ∧ check_61d4f2868fa2_58 20240501 := by
  unfold check_61d4f2868fa2_58 reached
  decide

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文
第二十七条　本条例自2007年1月1日起施行。
施行日 · 「本条例自2007年1月1日起施行。」
-/
def check_1537a836cdbf_27 := reached 20070101
theorem rule_1537a836cdbf_27 (d : Nat) (h : check_1537a836cdbf_27 d) (later : Nat) (le : d ≤ later) :
    check_1537a836cdbf_27 later := reached_later h le
example : ¬ check_1537a836cdbf_27 20061231 ∧ check_1537a836cdbf_27 20070101 := by
  unfold check_1537a836cdbf_27 reached
  decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文
第三十七条　公共场所禁止下列行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟头、口香糖、饮料罐、塑料袋等；
（三）乱倒污水、粪便，乱弃动物尸体；
（四）翻捡垃圾影响环境卫生；
（五）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「公共场所禁止下列行为：」
-/
def check_c19bf90261c5_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c19bf90261c5_37 (x1 x2 x3 x4 x5 : Bool) :
    check_c19bf90261c5_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c19bf90261c5_37, and_assoc]
example : (check_c19bf90261c5_37 false false false false false, check_c19bf90261c5_37 false false false false true, check_c19bf90261c5_37 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文
第四十八条　违反本条例第十八条规定，擅自占用城市道路设置机动车停车泊位的，由城市管理部门责令限期改正；拒不改正的，处五百元罚款。
违反本条例第十八条规定，擅自占用其他公共场地设置机动车临时停车设施的，由城市管理部门责令限期改正；逾期不改正的，对单位处五千元以上五万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c19bf90261c5_48 := inBand 500000 5000000
theorem rule_c19bf90261c5_48 (fen : Nat) :
    check_c19bf90261c5_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c19bf90261c5_48 499999, check_c19bf90261c5_48 500000, check_c19bf90261c5_48 5000000, check_c19bf90261c5_48 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文
第四十九条　违反本条例第二十一条第一款规定，设置公共停车设施，未按照国家、省相关标准和规范配备信息化管理设施，未接入机动车停车管理服务信息平台，或者未实时、准确上传和更新停车数据的，由城市管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_c19bf90261c5_49 := inBand 200000 1000000
theorem rule_c19bf90261c5_49 (fen : Nat) :
    check_c19bf90261c5_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c19bf90261c5_49 199999, check_c19bf90261c5_49 200000, check_c19bf90261c5_49 1000000, check_c19bf90261c5_49 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文
第五十条　违反本条例第二十四条第一款规定，未经许可擅自设置户外广告设施的，由城市管理部门责令限期改正或者拆除，可以处一万元以上五万元以下罚款；拒不拆除的，依法强制拆除或者申请人民法院强制拆除。未按照批准的位置、规格、结构、功能等内容设置户外广告设施的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
违反本条例第二十四条第二款规定，设置户外招牌设施不符合国家、省相关标准和规范的，由城市管理部门责令限期改正或者拆除，依照有关法律、法规的规定进行处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c19bf90261c5_50 := inBand 1000000 5000000
theorem rule_c19bf90261c5_50 (fen : Nat) :
    check_c19bf90261c5_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c19bf90261c5_50 999999, check_c19bf90261c5_50 1000000, check_c19bf90261c5_50 5000000, check_c19bf90261c5_50 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文
第五十一条　违反本条例第二十八条第三项、第六项规定，施工单位有下列行为之一的，由住房城乡建设部门或者有关部门责令限期改正；逾期未改正的，处以五千元以上一万元以下的罚款：
（一）在主出入口显著位置未设置施工平面布置图、安全生产、文明施工、消防保卫、重大危险源告知、应急预案措施等公示牌的；
（二）材料、设备堆放未做到安全有序或者落地脚手架底部、模板支撑底部地面未作硬化处理的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_ba9e1a2068c9_51 := inBand 500000 1000000
theorem rule_ba9e1a2068c9_51 (fen : Nat) :
    check_ba9e1a2068c9_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ba9e1a2068c9_51 499999, check_ba9e1a2068c9_51 500000, check_ba9e1a2068c9_51 1000000, check_ba9e1a2068c9_51 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文
第六十七条　违反本条例第三十四条第二款规定，建设单位或者其委托的监理单位对取样、封样、送样过程未进行见证，见证过程未留有影像记录或者检测部位未做好标识、标记的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_baea46f1855e_67 := inBand 1000000 3000000
theorem rule_baea46f1855e_67 (fen : Nat) :
    check_baea46f1855e_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_baea46f1855e_67 999999, check_baea46f1855e_67 1000000, check_baea46f1855e_67 3000000, check_baea46f1855e_67 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文
第六十八条　违反本条例第三十五条规定，建设工程质量检测机构有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以一万元以上三万元以下罚款：
（一）未按照相关技术标准编制检测方案和实施的；
（二）检测成果、结论不能真实反映工程实体和试块、试件以及有关建筑材料、建筑构配件质量的；
（三）未按照规定将委托信息、检测数据、检测报告等内容同步上传至全市统一的建设工程质量信息化管理平台的。
任一情形 · 「违反本条例第三十五条规定，建设工程质量检测机构有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以一万元以上三万元以下罚款：」
-/
def check_baea46f1855e_68 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_baea46f1855e_68 (x1 x2 x3 : Bool) :
    check_baea46f1855e_68 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_baea46f1855e_68, and_assoc]
example : (check_baea46f1855e_68 false false false, check_baea46f1855e_68 false false true, check_baea46f1855e_68 true false false) =
    (false, true, true) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文
第六十九条　违反本条例第三十八条规定，施工单位有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以十万元以上二十万元以下罚款：
（一）未按照规定对检验批、分项和分部工程质量进行自检和验收，质量验收文件的内容不真实、不完整的；
（二）未按照规定对工程质量问题进行整改的。
任一情形 · 「违反本条例第三十八条规定，施工单位有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以十万元以上二十万元以下罚款：」
-/
def check_baea46f1855e_69 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_baea46f1855e_69 (x1 x2 : Bool) :
    check_baea46f1855e_69 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_baea46f1855e_69]
example : (check_baea46f1855e_69 false false, check_baea46f1855e_69 false true, check_baea46f1855e_69 true false) =
    (false, true, true) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文
第七十条　违反本条例第四十条规定，监理单位有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以一万元以上三万元以下罚款：
（一）发现涉及结构安全等重大质量问题，未要求施工单位停工整改，或者施工单位拒不停工整改、不执行监理单位停工整改要求时未报告的；
（二）未对施工质量进行验收，或者验收文件内容不真实、不完整的。
任一情形 · 「违反本条例第四十条规定，监理单位有下列情形之一的，由住房城乡建设、市政园林、人民防空部门依照法定职权责令改正，处以一万元以上三万元以下罚款：」
-/
def check_baea46f1855e_70 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_baea46f1855e_70 (x1 x2 : Bool) :
    check_baea46f1855e_70 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_baea46f1855e_70]
example : (check_baea46f1855e_70 false false, check_baea46f1855e_70 false true, check_baea46f1855e_70 true false) =
    (false, true, true) := by decide

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文
第二十四条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_c940665d0840_24 := reached 20260701
theorem rule_c940665d0840_24 (d : Nat) (h : check_c940665d0840_24 d) (later : Nat) (le : d ≤ later) :
    check_c940665d0840_24 later := reached_later h le
example : ¬ check_c940665d0840_24 20260630 ∧ check_c940665d0840_24 20260701 := by
  unfold check_c940665d0840_24 reached
  decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第十五条　住宅装修禁止下列危害房屋安全的行为：
（一）拆改房屋主要承重构件或者抗震、防火设施；
（二）超过设计标准、规范增大楼面荷载；
（三）法律、法规禁止的其他行为。
禁止行为 · 「住宅装修禁止下列危害房屋安全的行为：」
-/
def check_f073d67d341c_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f073d67d341c_15 (x1 x2 x3 : Bool) :
    check_f073d67d341c_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f073d67d341c_15, and_assoc]
example : (check_f073d67d341c_15 false false false, check_f073d67d341c_15 false false true, check_f073d67d341c_15 true false false) =
    (false, true, true) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第二十四条　房屋安全鉴定单位应当按照相关标准和规范进行鉴定，在合同约定的期限内出具房屋安全鉴定报告；没有约定或者约定不明确的，应当在接受委托之日起三十日内出具房屋安全鉴定报告。
房屋安全鉴定单位及其鉴定人员对出具的鉴定报告负责，不得出具虚假的鉴定报告。
日数余量 · 「三十日内」
-/
def check_f073d67d341c_24 := remaining .day 30
theorem rule_f073d67d341c_24 (used : Nat) :
    (∃ r : Int, check_f073d67d341c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f073d67d341c_24 .day 29, check_f073d67d341c_24 .day 30, check_f073d67d341c_24 .day 31, check_f073d67d341c_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十四条　违反本条例第十一条第二款规定，白蚁防治、灭治单位未使用国家规定的药物或者未按照规定的程序和技术规范进行防治、灭治白蚁的，由县级市、区住房城乡建设部门责令限期改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f073d67d341c_44 := inBand 1000000 3000000
theorem rule_f073d67d341c_44 (fen : Nat) :
    check_f073d67d341c_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f073d67d341c_44 999999, check_f073d67d341c_44 1000000, check_f073d67d341c_44 3000000, check_f073d67d341c_44 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十五条　违反本条例第十五条第一项、第二项规定，房屋安全责任人在住宅装修中拆改房屋主要承重构件、抗震设施，或者超过设计标准、规范增大楼面荷载的，由县级市、区住房城乡建设部门责令限期改正，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f073d67d341c_45 := inBand 5000000 10000000
theorem rule_f073d67d341c_45 (fen : Nat) :
    check_f073d67d341c_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f073d67d341c_45 4999999, check_f073d67d341c_45 5000000, check_f073d67d341c_45 10000000, check_f073d67d341c_45 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十六条　违反本条例第十六条第一款规定，房屋安全责任人擅自在楼面结构层开凿、扩大洞口或者拆改楼面次梁、楼梯等次要构件的，由县级市、区住房城乡建设部门责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f073d67d341c_46 := inBand 500000 5000000
theorem rule_f073d67d341c_46 (fen : Nat) :
    check_f073d67d341c_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f073d67d341c_46 499999, check_f073d67d341c_46 500000, check_f073d67d341c_46 5000000, check_f073d67d341c_46 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十七条　违反本条例第十七条第一款规定，房屋安全责任人在住宅装修开工前未按照规定向物业服务人或者村（居）民委员会申报登记的，由县级市、区住房城乡建设部门责令限期改正；逾期不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f073d67d341c_47 := inBand 50000 100000
theorem rule_f073d67d341c_47 (fen : Nat) :
    check_f073d67d341c_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f073d67d341c_47 49999, check_f073d67d341c_47 50000, check_f073d67d341c_47 100000, check_f073d67d341c_47 100001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十八条　违反本条例第十八条规定，物业服务人未按照规定实施房屋装修登记制度的，由县级市、区住房城乡建设部门责令改正；发现危害房屋安全的行为未报告房屋所在地的县级市、区住房城乡建设部门的，由县级市、区住房城乡建设部门给予警告，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f073d67d341c_48 := inBand 500000 2000000
theorem rule_f073d67d341c_48 (fen : Nat) :
    check_f073d67d341c_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f073d67d341c_48 499999, check_f073d67d341c_48 500000, check_f073d67d341c_48 2000000, check_f073d67d341c_48 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第四十九条　违反本条例第十九条规定，住宅装修有本条例第十五条规定情形，施工方仍然施工的，由县级市、区住房城乡建设部门责令限期改正，处以五万元以上十万元以下罚款；住宅装修有本条例第十六条第一款规定情形但无设计方案，施工方仍然施工的，由县级市、区住房城乡建设部门责令限期改正，处以五千元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f073d67d341c_49 := inBand 5000000 10000000
theorem rule_f073d67d341c_49 (fen : Nat) :
    check_f073d67d341c_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f073d67d341c_49 4999999, check_f073d67d341c_49 5000000, check_f073d67d341c_49 10000000, check_f073d67d341c_49 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第五十条　违反本条例第二十四条第二款规定，房屋安全鉴定单位出具虚假鉴定报告的，由市、县级市住房城乡建设部门责令限期改正，没收违法所得，并处以五万元以上十万元以下罚款；对责任人员处以二千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f073d67d341c_50 := inBand 5000000 10000000
theorem rule_f073d67d341c_50 (fen : Nat) :
    check_f073d67d341c_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f073d67d341c_50 4999999, check_f073d67d341c_50 5000000, check_f073d67d341c_50 10000000, check_f073d67d341c_50 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文
第三十一条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_a851c0dc8868_31 := reached 20240501
theorem rule_a851c0dc8868_31 (d : Nat) (h : check_a851c0dc8868_31 d) (later : Nat) (le : d ≤ later) :
    check_a851c0dc8868_31 later := reached_later h le
example : ¬ check_a851c0dc8868_31 20240430 ∧ check_a851c0dc8868_31 20240501 := by
  unfold check_a851c0dc8868_31 reached
  decide

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文
第五十五条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_0274cc242b2c_55 := reached 20230701
theorem rule_0274cc242b2c_55 (d : Nat) (h : check_0274cc242b2c_55 d) (later : Nat) (le : d ≤ later) :
    check_0274cc242b2c_55 later := reached_later h le
example : ¬ check_0274cc242b2c_55 20230630 ∧ check_0274cc242b2c_55 20230701 := by
  unfold check_0274cc242b2c_55 reached
  decide

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文
第二十六条　数据交易应当依法进行。有下列情形之一的，不得交易：
（一）危害国家安全、公共利益，或者侵害个人隐私；
（二）未经合法权利人授权同意；
（三）法律、法规规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得交易：」
-/
def check_e2b87a45285a_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e2b87a45285a_26 (x1 x2 x3 : Bool) :
    check_e2b87a45285a_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e2b87a45285a_26, and_assoc]
example : (check_e2b87a45285a_26 false false false, check_e2b87a45285a_26 false false true, check_e2b87a45285a_26 true false false) =
    (false, true, true) := by decide

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文
第四十九条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_e2b87a45285a_49 := reached 20250801
theorem rule_e2b87a45285a_49 (d : Nat) (h : check_e2b87a45285a_49 d) (later : Nat) (le : d ≤ later) :
    check_e2b87a45285a_49 later := reached_later h le
example : ¬ check_e2b87a45285a_49 20250731 ∧ check_e2b87a45285a_49 20250801 := by
  unfold check_e2b87a45285a_49 reached
  decide

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文
第四十八条　本条例自2015年6月1日起施行。
施行日 · 「本条例自2015年6月1日起施行。」
-/
def check_f83dc4fde213_48 := reached 20150601
theorem rule_f83dc4fde213_48 (d : Nat) (h : check_f83dc4fde213_48 d) (later : Nat) (le : d ≤ later) :
    check_f83dc4fde213_48 later := reached_later h le
example : ¬ check_f83dc4fde213_48 20150531 ∧ check_f83dc4fde213_48 20150601 := by
  unfold check_f83dc4fde213_48 reached
  decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文
第九条　旅游经营者应当依法诚信经营，保证服务质量，不得有下列行为：
（一）发布虚假旅游信息，误导旅游者；
（二）利用虚假、使人误解的价格手段诱骗旅游者交易；
（三）在旅途中擅自变更行程、改变服务项目或者中止服务；
（四）无法定或者约定情形，擅自改变包价旅游合同履行价格；
（五）向旅游者索取包价旅游合同以外费用；
（六）给予或者收受回扣等不正当利益；
（七）诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目；
（八）非法泄露旅游者信息；
（九）违反法律、法规规定的其他行为。
禁止行为 · 「旅游经营者应当依法诚信经营，保证服务质量，不得有下列行为：」
-/
def check_59f5b49100cd_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_59f5b49100cd_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_59f5b49100cd_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_59f5b49100cd_9, and_assoc]
example : (check_59f5b49100cd_9 false false false false false false false false false, check_59f5b49100cd_9 false false false false false false false false true, check_59f5b49100cd_9 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文
第十八条　从事一日游经营活动的，应当依法取得旅行社业务经营许可，公开服务项目、游览线路和旅游价目表，与旅游者签订合同，并不得有下列行为：
（一）擅自在公共场所张贴、悬挂、涂写一日游广告；
（二）在车站、景区停车场和周边地区等公共场所拦截、追逐旅游者推销旅游服务；
(三) 从业人员招徕旅游者未佩戴服务标牌；
（四）未保证游览时间；
（五）违反法律、法规规定的其他行为。
禁止行为 · 「从事一日游经营活动的，应当依法取得旅行社业务经营许可，公开服务项目、游览线路和旅游价目表，与旅游者签订合同，并不得有下列行为：」
-/
def check_59f5b49100cd_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59f5b49100cd_18 (x1 x2 x3 x4 x5 : Bool) :
    check_59f5b49100cd_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59f5b49100cd_18, and_assoc]
example : (check_59f5b49100cd_18 false false false false false, check_59f5b49100cd_18 false false false false true, check_59f5b49100cd_18 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文
第三十二条　本条例自1998年10月1日起施行。
施行日 · 「本条例自1998年10月1日起施行。」
-/
def check_814abf84965b_32 := reached 19981001
theorem rule_814abf84965b_32 (d : Nat) (h : check_814abf84965b_32 d) (later : Nat) (le : d ≤ later) :
    check_814abf84965b_32 later := reached_later h le
example : ¬ check_814abf84965b_32 19980930 ∧ check_814abf84965b_32 19981001 := by
  unfold check_814abf84965b_32 reached
  decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文
第五十七条　有下列情形之一的集体或者个人，应当给予表彰、奖励：
（一）对防止残疾的发生和发展作出显著成绩的；
（二）为减轻残疾人的痛苦，有发明创造的；
（三）热心为残疾人服务，作出显著成绩的；
（四）对侵犯残疾人合法权益的行为勇于斗争，事迹突出的；
（五）残疾人自强不息，作出突出贡献的；
（六）宣传、贯彻本条例有显著成绩的。
任一情形 · 「有下列情形之一的集体或者个人，应当给予表彰、奖励：」
-/
def check_cd04728146cd_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cd04728146cd_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cd04728146cd_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cd04728146cd_57, and_assoc]
example : (check_cd04728146cd_57 false false false false false false, check_cd04728146cd_57 false false false false false true, check_cd04728146cd_57 true false false false false false) =
    (false, true, true) := by decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文
第五十八条　有下列情形之一的，应当视情节轻重，由主管部门对单位主管人员和直接责任人员进行批评教育、行政处分：
（一）拒不招收符合录取条件的残疾考生的；
（二）无正当理由辞退、除名、开除残疾职工的；
（三）残疾人康复、训练和疗养设施违反建立时的宗旨，从事其他经营活动的；
（四）挪用残疾人教育经费或者康复医疗经费尚未构成犯罪的；
（五）未对应当享受救助和补贴的残疾人给予救助与补贴的；
（六）拒绝残疾人及其陪护人员免费进入旅游景区、公共活动场所的。
任一情形 · 「有下列情形之一的，应当视情节轻重，由主管部门对单位主管人员和直接责任人员进行批评教育、行政处分：」
-/
def check_cd04728146cd_58 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cd04728146cd_58 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cd04728146cd_58 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cd04728146cd_58, and_assoc]
example : (check_cd04728146cd_58 false false false false false false, check_cd04728146cd_58 false false false false false true, check_cd04728146cd_58 true false false false false false) =
    (false, true, true) := by decide

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文
第十六条　生产建设单位未按照本规定开展水土流失监测的，由水行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款。
生产建设单位未按照本规定报告水土流失监测情况的，由水行政主管部门责令限期改正；逾期不改正的，处以二千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_75a4bf7afca4_16 := inBand 1000000 5000000
theorem rule_75a4bf7afca4_16 (fen : Nat) :
    check_75a4bf7afca4_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_75a4bf7afca4_16 999999, check_75a4bf7afca4_16 1000000, check_75a4bf7afca4_16 5000000, check_75a4bf7afca4_16 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文
第十八条　本规定自2026年3月1日起施行。
施行日 · 「本规定自2026年3月1日起施行。」
-/
def check_75a4bf7afca4_18 := reached 20260301
theorem rule_75a4bf7afca4_18 (d : Nat) (h : check_75a4bf7afca4_18 d) (later : Nat) (le : d ≤ later) :
    check_75a4bf7afca4_18 later := reached_later h le
example : ¬ check_75a4bf7afca4_18 20260228 ∧ check_75a4bf7afca4_18 20260301 := by
  unfold check_75a4bf7afca4_18 reached
  decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文
第十条　直接从江河湖泊、水库或者地下取用水资源的单位和个人，应当按照规定向水行政主管部门或者流域管理机构申领取水许可证，并缴纳水资源税。但法律、法规规定不需要办理取水许可的情形除外。
水行政主管部门应当依照法定程序办理取水许可。属于本部门取水许可权限范围内的，应当自受理取水许可申请之日起二十个工作日内作出决定。
工作日数余量 · 「自受理取水许可申请之日起二十个工作日内」
-/
def check_27c77244cd8b_10 := remaining .workday 20
theorem rule_27c77244cd8b_10 (used : Nat) :
    (∃ r : Int, check_27c77244cd8b_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_27c77244cd8b_10 .workday 19, check_27c77244cd8b_10 .workday 20, check_27c77244cd8b_10 .workday 21, check_27c77244cd8b_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文
第三十三条　计划用水户应当于每季度结束后的十日内向水行政主管部门报送上一季度的取用水报表，每年十二月三十一日前报送下一年度用水计划申请，每年一月十日前报送上一年度的取用水情况。
日数余量 · 「十日内」
-/
def check_27c77244cd8b_33 := remaining .day 10
theorem rule_27c77244cd8b_33 (used : Nat) :
    (∃ r : Int, check_27c77244cd8b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_27c77244cd8b_33 .day 9, check_27c77244cd8b_33 .day 10, check_27c77244cd8b_33 .day 11, check_27c77244cd8b_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文
第三十六条　违反本条例第十二条第一款规定，计划用水户擅自增加取水量的，由水行政主管部门责令其停止违法行为，处以二千元以上二万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_27c77244cd8b_36 := inBand 200000 2000000
theorem rule_27c77244cd8b_36 (fen : Nat) :
    check_27c77244cd8b_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_27c77244cd8b_36 199999, check_27c77244cd8b_36 200000, check_27c77244cd8b_36 2000000, check_27c77244cd8b_36 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文
第四十七条　违反本条例第三十二条第一款规定，填堵、覆盖河道的，由水行政主管部门责令停止违法行为，限期恢复原状，处以五万元以上五十万元以下罚款；逾期未恢复原状的，由水行政主管部门代为恢复原状，所需费用由违法者承担；构成犯罪的，依法追究刑事责任。
违反本条例第三十二条第二款规定，擅自填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤或者虽经批准但未按照等效等量原则进行补偿的，由市、县级市、区人民政府责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未恢复原状或者采取其他补救措施的，由水行政主管部门代为实施，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5aba2b9d4b26_47 := inBand 5000000 50000000
theorem rule_5aba2b9d4b26_47 (fen : Nat) :
    check_5aba2b9d4b26_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5aba2b9d4b26_47 4999999, check_5aba2b9d4b26_47 5000000, check_5aba2b9d4b26_47 50000000, check_5aba2b9d4b26_47 50000001) =
    (false, true, true, false) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文
第五十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_5aba2b9d4b26_50 := reached 20241201
theorem rule_5aba2b9d4b26_50 (d : Nat) (h : check_5aba2b9d4b26_50 d) (later : Nat) (le : d ≤ later) :
    check_5aba2b9d4b26_50 later := reached_later h le
example : ¬ check_5aba2b9d4b26_50 20241130 ∧ check_5aba2b9d4b26_50 20241201 := by
  unfold check_5aba2b9d4b26_50 reached
  decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第二十二条　招标和政府采购的测绘项目，承包单位应当在测绘合同签订之日起十五个工作日内，通过省测绘地理信息行业管理与服务平台向测绘项目所在地有管辖权的测绘主管部门备案。两个以上单位共同承包的测绘项目，承包单位应当分别申请备案。
工作日数余量 · 「十五个工作日内」
-/
def check_e4502911af3b_22 := remaining .workday 15
theorem rule_e4502911af3b_22 (used : Nat) :
    (∃ r : Int, check_e4502911af3b_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e4502911af3b_22 .workday 14, check_e4502911af3b_22 .workday 15, check_e4502911af3b_22 .workday 16, check_e4502911af3b_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第三十五条　主要表现地在本市行政区域内的地图，由市测绘主管部门负责审核。
市测绘主管部门可以依法委托地图内容审查工作机构完成地图集（册）、政务服务用图和互联网公益性地图审查技术工作。
地图印刷完成后三十日内，编制单位应当将样本一式两份送市测绘主管部门存档。
日数余量 · 「三十日内」
-/
def check_e4502911af3b_35 := remaining .day 30
theorem rule_e4502911af3b_35 (used : Nat) :
    (∃ r : Int, check_e4502911af3b_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4502911af3b_35 .day 29, check_e4502911af3b_35 .day 30, check_e4502911af3b_35 .day 31, check_e4502911af3b_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第三十九条　违反本条例第十一条规定，采用未经批准的相对独立平面坐标系统进行测绘活动的，由测绘主管部门责令限期改正；拒不改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e4502911af3b_39 := inBand 1000000 10000000
theorem rule_e4502911af3b_39 (fen : Nat) :
    check_e4502911af3b_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e4502911af3b_39 999999, check_e4502911af3b_39 1000000, check_e4502911af3b_39 10000000, check_e4502911af3b_39 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第四十条　违反本条例第二十六条第二款规定，测绘单位以隐瞒真实情况、提供虚假材料或者伪造资料等形式通过测绘质量监督检验机构检测的，由测绘主管部门处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e4502911af3b_40 := inBand 500000 3000000
theorem rule_e4502911af3b_40 (fen : Nat) :
    check_e4502911af3b_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e4502911af3b_40 499999, check_e4502911af3b_40 500000, check_e4502911af3b_40 3000000, check_e4502911af3b_40 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文
第四十三条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_7af869af640b_43 := reached 20240201
theorem rule_7af869af640b_43 (d : Nat) (h : check_7af869af640b_43 d) (later : Nat) (le : d ≤ later) :
    check_7af869af640b_43 later := reached_later h le
example : ¬ check_7af869af640b_43 20240131 ∧ check_7af869af640b_43 20240201 := by
  unfold check_7af869af640b_43 reached
  decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第五十五条　违反本条例第十八条第二项、第十九条第二项规定，消防安全重点单位未每年对本单位进行消防安全检查评估或者火灾高危单位未委托具有资质的机构每年开展消防安全评估的，由消防救援机构责令改正；逾期不改正的，可以处两千元以上一万元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_93335003cc38_55 := inBand 200000 1000000
theorem rule_93335003cc38_55 (fen : Nat) :
    check_93335003cc38_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_93335003cc38_55 199999, check_93335003cc38_55 200000, check_93335003cc38_55 1000000, check_93335003cc38_55 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第五十六条　单位违反本条例第二十九条第三款规定，在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
个人违反前款规定的，处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_93335003cc38_56 := inBand 500000 5000000
theorem rule_93335003cc38_56 (fen : Nat) :
    check_93335003cc38_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_93335003cc38_56 499999, check_93335003cc38_56 500000, check_93335003cc38_56 5000000, check_93335003cc38_56 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第五十九条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_93335003cc38_59 := reached 20240901
theorem rule_93335003cc38_59 (d : Nat) (h : check_93335003cc38_59 d) (later : Nat) (le : d ≤ later) :
    check_93335003cc38_59 later := reached_later h le
example : ¬ check_93335003cc38_59 20240831 ∧ check_93335003cc38_59 20240901 := by
  unfold check_93335003cc38_59 reached
  decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第三十二条　禁止在湿地内从事下列行为： 
（一）损毁、涂改、擅自移动湿地保护设施、设备和标志；
（二）乱扔垃圾或者倾倒污水；
（三）擅自采摘花果、刻划或者折损树木；
（四）法律、法规禁止的其他行为。
禁止行为 · 「禁止在湿地内从事下列行为：」
-/
def check_11af47361a40_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_11af47361a40_32 (x1 x2 x3 x4 : Bool) :
    check_11af47361a40_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_11af47361a40_32, and_assoc]
example : (check_11af47361a40_32 false false false false, check_11af47361a40_32 false false false true, check_11af47361a40_32 true false false false) =
    (false, true, true) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第三十三条　除法律、法规有特别规定外，禁止在重要湿地内从事下列行为： 
（一）开（围）垦、填埋湿地；
（二）挖砂、取土、开矿、挖塘、烧荒；
（三）引进外来物种或者放生动物；
（四）破坏野生动物栖息地以及鱼类洄游通道；
（五）猎捕野生动物、捡拾鸟卵或者采集野生植物，采用灭绝性方式捕捞鱼类或者其他水生生物；
（六）取用或者截断湿地水源；
（七）倾倒、堆放固体废弃物、排放未经处理达标的污水以及其他有毒有害物质；
（八）其他破坏湿地及其生态功能的行为。
禁止行为 · 「除法律、法规有特别规定外，禁止在重要湿地内从事下列行为：」
-/
def check_11af47361a40_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_11af47361a40_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_11af47361a40_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_11af47361a40_33, and_assoc]
example : (check_11af47361a40_33 false false false false false false false false, check_11af47361a40_33 false false false false false false false true, check_11af47361a40_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第四十条　经依法批准的建设项目施工确需临时占用湿地的，用地单位应当提交湿地临时占用方案，明确湿地占用范围、期限、用途、相应的保护措施以及使用期满后的恢复方案等。交通运输、水利等部门在办理湿地临时占用相关手续时，应当根据湿地保护级别征求相应湿地行政主管部门意见。湿地行政主管部门应当在十个工作日内出具意见。
临时占用湿地不得超过二年。临时占用湿地期限届满后，用地单位应当按照湿地恢复方案及时恢复湿地。
因防洪抢险等突发事件需要占用湿地的，依照有关法律、法规规定执行。
工作日数余量 · 「十个工作日内」
-/
def check_11af47361a40_40 := remaining .workday 10
theorem rule_11af47361a40_40 (used : Nat) :
    (∃ r : Int, check_11af47361a40_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_11af47361a40_40 .workday 9, check_11af47361a40_40 .workday 10, check_11af47361a40_40 .workday 11, check_11af47361a40_40 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第五十条　违反本条例第三十二条第一项规定，损毁、涂改、擅自移动湿地保护设施、设备和标志的，由湿地行政主管部门处以一千元以上五千元以下罚款，并依法赔偿相应损失；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_11af47361a40_50 := inBand 100000 500000
theorem rule_11af47361a40_50 (fen : Nat) :
    check_11af47361a40_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_11af47361a40_50 99999, check_11af47361a40_50 100000, check_11af47361a40_50 500000, check_11af47361a40_50 500001) =
    (false, true, true, false) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第五十二条　违反本条例第三十三条规定，擅自进行开（围）垦湿地、挖砂、取土、开矿、烧荒、捕捞等活动的，其他法律、法规已经规定处罚的，有关部门应当依法给予处罚；其他法律、法规未规定处罚的，有关部门应当责令停止违法行为，限期恢复原状或者采取其他补救措施，可处以二千元以上五万元以下罚款；造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_11af47361a40_52 := inBand 200000 5000000
theorem rule_11af47361a40_52 (fen : Nat) :
    check_11af47361a40_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_11af47361a40_52 199999, check_11af47361a40_52 200000, check_11af47361a40_52 5000000, check_11af47361a40_52 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第五十四条　违反本条例第四十条第二款规定，临时占用湿地期限届满后，用地单位未按照湿地恢复方案及时恢复的，由湿地行政主管部门责令限期恢复；逾期未恢复的，处以未恢复湿地每平方米一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_11af47361a40_54 := inBand 10000 20000
theorem rule_11af47361a40_54 (fen : Nat) :
    check_11af47361a40_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_11af47361a40_54 9999, check_11af47361a40_54 10000, check_11af47361a40_54 20000, check_11af47361a40_54 20001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第二十一条　从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_4034f05c8b82_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_4034f05c8b82_21 (x1 x2 x3 x4 x5 : Bool) :
    check_4034f05c8b82_21 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_4034f05c8b82_21, and_assoc]
example : (check_4034f05c8b82_21 true true true true true, check_4034f05c8b82_21 true true true true false, check_4034f05c8b82_21 false true true true true) =
    (true, false, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第二十四条　瓶装燃气经营企业不得有下列行为：
（一）燃气充装、储存、供应场所与公共建筑和居民住宅建筑的安全距离不符合国家和省有关规定；
（二）在不符合安全条件的场所储存燃气；
（三）将漏气、破损等不合格气瓶以及超期限未检验气瓶与检验合格的气瓶混放，将满瓶与空瓶混放；
（四）使用非法制造、改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气，擅自为非自有气瓶充装燃气；
（五）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（六）使用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（七）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（八）向未签订供用气合同的用户提供瓶装燃气，或者向餐饮用户提供气液两相瓶装燃气；
（九）使用不符合危险货物安全运输要求的车辆运输燃气气瓶；
（十）法律、法规规定的其他行为。
禁止行为 · 「瓶装燃气经营企业不得有下列行为：」
-/
def check_4034f05c8b82_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4034f05c8b82_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4034f05c8b82_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4034f05c8b82_24, and_assoc]
example : (check_4034f05c8b82_24 false false false false false false false false false false, check_4034f05c8b82_24 false false false false false false false false false true, check_4034f05c8b82_24 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第三十四条　用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合国家标准和气源要求的燃气燃烧器具；
（四）使用国家明令淘汰的直排式燃气热水器，燃气热水器未安装烟道或者烟道未出户；
（五）擅自安装、改装、拆除户内燃气设施或者燃气计量装置；
（六）在不具备安全条件的场所使用、储存燃气；
（七）改变燃气用途或者转供燃气；
（八）加热、摔砸、倒卧、曝晒燃气气瓶或者改换、故意损坏气瓶检验标志、漆色、信息标志等；
（九）倾倒燃气残液或者用气瓶相互倒灌；
（十）盗用燃气；
（十一）法律、法规规定的其他危害燃气安全和妨害燃气管理的行为。
禁止行为 · 「用户及相关单位和个人不得有下列行为：」
-/
def check_4034f05c8b82_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4034f05c8b82_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4034f05c8b82_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4034f05c8b82_34, and_assoc]
example : (check_4034f05c8b82_34 false false false false false false false false false false false, check_4034f05c8b82_34 false false false false false false false false false false true, check_4034f05c8b82_34 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第三十九条　燃气经营企业应当按照规定定期对用户的燃气设施进行免费安全检查，做好安全检查记录，并将安全检查情况录入用户服务信息系统。
燃气经营企业实施安全检查前应当事先告知用户，用户应当予以配合。因用户原因无法完成安全检查的，燃气经营企业应当告知用户，用户应当在收到告知后十五日内与燃气经营企业约定安全检查时间。
日数余量 · 「十五日内」
-/
def check_4034f05c8b82_39 := remaining .day 15
theorem rule_4034f05c8b82_39 (used : Nat) :
    (∃ r : Int, check_4034f05c8b82_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4034f05c8b82_39 .day 14, check_4034f05c8b82_39 .day 15, check_4034f05c8b82_39 .day 16, check_4034f05c8b82_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第四十二条　建设工程开工前，建设单位应当向管道燃气经营企业或者城建档案管理机构查明地下燃气设施的相关情况。管道燃气经营企业或者城建档案管理机构应当在接到查询要求之日起三个工作日内给予书面答复。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，并采取安全保护措施。
工作日数余量 · 「三个工作日内」
-/
def check_4034f05c8b82_42 := remaining .workday 3
theorem rule_4034f05c8b82_42 (used : Nat) :
    (∃ r : Int, check_4034f05c8b82_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4034f05c8b82_42 .workday 2, check_4034f05c8b82_42 .workday 3, check_4034f05c8b82_42 .workday 4, check_4034f05c8b82_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第五十九条　任何单位和个人有权劝阻、投诉、举报危害燃气安全的行为。
燃气主管部门应当自收到投诉或者举报之日起十五日内予以处理，经查证属实的，按照有关规定给予奖励。
日数余量 · 「自收到投诉或者举报之日起十五日内」
-/
def check_4034f05c8b82_59 := remaining .day 15
theorem rule_4034f05c8b82_59 (used : Nat) :
    (∃ r : Int, check_4034f05c8b82_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4034f05c8b82_59 .day 14, check_4034f05c8b82_59 .day 15, check_4034f05c8b82_59 .day 16, check_4034f05c8b82_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第六十一条　违反本条例第二十三条第二款规定，瓶装燃气经营企业充装没有设置信息标志的气瓶的，由市场监管部门责令限期改正，可以处以一万元以上五万元以下罚款。
违反本条例第二十三条第三款规定，瓶装燃气经营企业未按照气瓶充装有关规定实施气瓶充装前后的检查、记录制度的，由市场监管部门责令改正，处以二万元以上二十万元以下罚款；情节严重的，吊销充装许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4034f05c8b82_61 := inBand 1000000 5000000
theorem rule_4034f05c8b82_61 (fen : Nat) :
    check_4034f05c8b82_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4034f05c8b82_61 999999, check_4034f05c8b82_61 1000000, check_4034f05c8b82_61 5000000, check_4034f05c8b82_61 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第六十二条　违反本条例规定，燃气经营企业有下列行为之一的，由燃气主管部门责令限期改正，处以一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）违反第二十四条第二项规定，在不符合安全条件的场所储存燃气的；
（二）违反第二十四条第三项规定，将漏气、破损等不合格气瓶以及超期限未检验气瓶与检验合格的气瓶混放，或者将满瓶与空瓶混放的；
（三）违反第二十五条、第二十六条第二款、第三十九条第一款规定，未将送瓶到户、换瓶接管、试气检漏等气瓶配送服务过程录入用户服务信息系统的，或者未将供用气合同、用户实名信息、用户用气场所情况等录入用户服务信息系统的，或者未将安全检查情况录入用户服务信息系统的；
（四）违反第二十七条规定，首次向用户供气前，未对其用气环境和燃气设施进行安全检查，或者明知用户不符合供用气合同约定的安全用气条件而为其供气的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4034f05c8b82_62 := inBand 1000000 10000000
theorem rule_4034f05c8b82_62 (fen : Nat) :
    check_4034f05c8b82_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4034f05c8b82_62 999999, check_4034f05c8b82_62 1000000, check_4034f05c8b82_62 10000000, check_4034f05c8b82_62 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第六十三条　违反本条例第三十二条第四项规定，使用燃气的生产经营单位对检查中发现的燃气安全隐患，未及时采取措施予以消除的，由燃气主管部门责令立即消除或者限期消除，处以一万元以上五万元以下罚款；拒不执行的，责令停产停业整顿，对其直接负责的主管人员和其他直接责任人员处以五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4034f05c8b82_63 := inBand 1000000 5000000
theorem rule_4034f05c8b82_63 (fen : Nat) :
    check_4034f05c8b82_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4034f05c8b82_63 999999, check_4034f05c8b82_63 1000000, check_4034f05c8b82_63 5000000, check_4034f05c8b82_63 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第六十四条　违反本条例第三十三条第一款第二项至第五项规定，未安装使用燃气泄漏安全保护装置的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处以一万元以上十万元以下罚款，对个人可以处以一百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4034f05c8b82_64 := inBand 1000000 10000000
theorem rule_4034f05c8b82_64 (fen : Nat) :
    check_4034f05c8b82_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4034f05c8b82_64 999999, check_4034f05c8b82_64 1000000, check_4034f05c8b82_64 10000000, check_4034f05c8b82_64 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第六十五条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_4034f05c8b82_65 := reached 20230901
theorem rule_4034f05c8b82_65 (d : Nat) (h : check_4034f05c8b82_65 d) (later : Nat) (le : d ≤ later) :
    check_4034f05c8b82_65 later := reached_later h le
example : ¬ check_4034f05c8b82_65 20230831 ∧ check_4034f05c8b82_65 20230901 := by
  unfold check_4034f05c8b82_65 reached
  decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第八条　符合成立业主大会条件的，街道办事处（镇人民政府）应当在收到建设单位或者十人以上的业主公开联名提出筹备业主大会书面申请后六十日内，组织成立首次业主大会筹备组。
筹备组由业主成员以及街道办事处（镇人民政府）、建设单位、公安派出所、社区居（村）民委员会等派员组成。筹备组人数应当为五至十一人的单数，其中业主成员应当不少于筹备组人数的百分之六十。筹备组组长由街道办事处（镇人民政府）指定人员担任。业主成员由街道办事处（镇人民政府）组织业主推荐产生。业主对筹备组成员有异议的，由街道办事处（镇人民政府）协调解决。
筹备组中业主成员的推荐办法应当由街道办事处（镇人民政府）征求全体业主意见后确定。
日数余量 · 「六十日内」
-/
def check_0ff0fc08b1af_8 := remaining .day 60
theorem rule_0ff0fc08b1af_8 (used : Nat) :
    (∃ r : Int, check_0ff0fc08b1af_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0ff0fc08b1af_8 .day 59, check_0ff0fc08b1af_8 .day 60, check_0ff0fc08b1af_8 .day 61, check_0ff0fc08b1af_8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第十六条　业主大会选举产生新一届业主委员会之日起十日内，上一届业主委员会应当将其保管的有关凭证、档案等资料、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会，并办理交接手续。新一届业主委员会可以请求物业所在地的街道办事处（镇人民政府）协助移交。
新一届业主委员会应当自选举产生之日起三十日内，向物业所在地的县级市、区物业管理行政主管部门和街道办事处（镇人民政府）备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_0ff0fc08b1af_16 := remaining .day 30
theorem rule_0ff0fc08b1af_16 (used : Nat) :
    (∃ r : Int, check_0ff0fc08b1af_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ff0fc08b1af_16 .day 29, check_0ff0fc08b1af_16 .day 30, check_0ff0fc08b1af_16 .day 31, check_0ff0fc08b1af_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第二十条　物业管理委员会成立之日起三十日内应当告知物业所在地的县级市、区物业管理行政主管部门。
县级市、区物业管理行政主管部门应当加强对物业管理委员会的指导和监督。
日数余量 · 「三十日内」
-/
def check_0ff0fc08b1af_20 := remaining .day 30
theorem rule_0ff0fc08b1af_20 (used : Nat) :
    (∃ r : Int, check_0ff0fc08b1af_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ff0fc08b1af_20 .day 29, check_0ff0fc08b1af_20 .day 30, check_0ff0fc08b1af_20 .day 31, check_0ff0fc08b1af_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第三十七条　业主应当根据物业服务合同约定交纳物业服务费用。
业主未按照约定交纳物业服务费用的，业主委员会、物业服务人可以通过上门催交等方式，督促其限期交纳；逾期不交纳的，物业服务人可以依法提起诉讼或者申请仲裁。
业主转让或者出租物业时，应当将管理规约内容、物业服务收费标准等事项告知受让人或者承租人。物业所有权发生转移时，转让人应当与物业服务人结清物业服务费用；受让人应当在办理权属登记后三十日内，将物业权属转移情况、物业服务费用结算情况、业主姓名、联系方式等告知物业服务人。
日数余量 · 「三十日内」
-/
def check_0ff0fc08b1af_37 := remaining .day 30
theorem rule_0ff0fc08b1af_37 (used : Nat) :
    (∃ r : Int, check_0ff0fc08b1af_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ff0fc08b1af_37 .day 29, check_0ff0fc08b1af_37 .day 30, check_0ff0fc08b1af_37 .day 31, check_0ff0fc08b1af_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第六十六条　违反本条例第二十九条第二款、第三款规定，建设单位未按照规定配置物业服务用房的，由物业管理行政主管部门责令限期改正，给予警告，没收违法所得，并处以二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_0ff0fc08b1af_66 := inBand 20000000 50000000
theorem rule_0ff0fc08b1af_66 (fen : Nat) :
    check_0ff0fc08b1af_66 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_0ff0fc08b1af_66 19999999, check_0ff0fc08b1af_66 20000000, check_0ff0fc08b1af_66 50000000, check_0ff0fc08b1af_66 50000001) =
    (false, true, true, false) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第六十七条　违反本条例第三十一条第二款规定，物业服务企业未将物业承接查验情况在物业管理区域内显著位置公告的，由县级市、区物业管理行政主管部门责令限期改正；逾期未改正的，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0ff0fc08b1af_67 := inBand 2000000 10000000
theorem rule_0ff0fc08b1af_67 (fen : Nat) :
    check_0ff0fc08b1af_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0ff0fc08b1af_67 1999999, check_0ff0fc08b1af_67 2000000, check_0ff0fc08b1af_67 10000000, check_0ff0fc08b1af_67 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第六十八条　违反本条例第四十八条第二款规定，按照下列规定给予处罚：
建设单位将未出售或者未附赠的车位、车库不优先出租给本物业管理区域内业主，或者将多余车位、车库出租给本物业区域外使用人的租赁期限超过六个月的，由县级市、区物业管理行政主管部门责令限期改正，没收违法所得；逾期未改正的，并处以五万元以上十万元以下罚款。
建设单位对业主要求承租的车位、车库只售不租的，由县级市、区物业管理行政主管部门责令限期改正；逾期未改正的，处以二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0ff0fc08b1af_68 := inBand 5000000 10000000
theorem rule_0ff0fc08b1af_68 (fen : Nat) :
    check_0ff0fc08b1af_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0ff0fc08b1af_68 4999999, check_0ff0fc08b1af_68 5000000, check_0ff0fc08b1af_68 10000000, check_0ff0fc08b1af_68 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文
第十七条　市、县级市、区财政部门应当按照规定及时下拨生态补偿资金；镇人民政府、街道办事处以及县级市、区人民政府的其他派出机构应当将拨付给集体经济组织或者村（居）民委员会的生态补偿资金在到账后十五个工作日内转拨，不得滞留、截留或者挪用。
市、县级市、区人民政府，镇人民政府、街道办事处以及县级市、区人民政府的其他派出机构，不得因生态补偿的实施，取消或者减少对获得生态补偿组织的其他财政投入。
工作日数余量 · 「十五个工作日内」
-/
def check_1699a8a9a1bc_17 := remaining .workday 15
theorem rule_1699a8a9a1bc_17 (used : Nat) :
    (∃ r : Int, check_1699a8a9a1bc_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_1699a8a9a1bc_17 .workday 14, check_1699a8a9a1bc_17 .workday 15, check_1699a8a9a1bc_17 .workday 16, check_1699a8a9a1bc_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第五十六条　违反本条例第十九条第二款规定，未按照规定要求分类投放生活垃圾的，由环境卫生行政管理部门责令改正；拒不改正的，对单位处以五万元以上五十万元以下罚款，对个人处以二十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_9e42d22ba14c_56 := inBand 5000000 50000000
theorem rule_9e42d22ba14c_56 (fen : Nat) :
    check_9e42d22ba14c_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9e42d22ba14c_56 4999999, check_9e42d22ba14c_56 5000000, check_9e42d22ba14c_56 50000000, check_9e42d22ba14c_56 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
