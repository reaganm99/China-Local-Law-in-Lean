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

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第四十七条　违反本条例规定，明知对方假冒专利，仍为其提供资金、场所、生产设备以及运输、销售、广告等便利条件的，由负责专利执法的部门责令改正，没收违法所得，并处1万元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_732d5ae21aba_47 := inBand 1000000 5000000
theorem rule_732d5ae21aba_47 (fen : Nat) :
    check_732d5ae21aba_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_732d5ae21aba_47 999999, check_732d5ae21aba_47 1000000, check_732d5ae21aba_47 5000000, check_732d5ae21aba_47 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第四十八条　违反本条例规定，在专利侵权纠纷行政裁决或者人民法院专利侵权纠纷判决生效后，侵权行为人再次侵犯同一专利权，扰乱专利管理秩序的，由负责专利执法的部门责令改正，处1万元以上10万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_732d5ae21aba_48 := inBand 1000000 10000000
theorem rule_732d5ae21aba_48 (fen : Nat) :
    check_732d5ae21aba_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_732d5ae21aba_48 999999, check_732d5ae21aba_48 1000000, check_732d5ae21aba_48 10000000, check_732d5ae21aba_48 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第四十九条　违反本条例规定，展会举办者未履行查验义务或者允许不能提供有效证明的专利产品、专利技术参展的，由负责专利执法的部门责令改正，处3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_732d5ae21aba_49 := inBand 300000 3000000
theorem rule_732d5ae21aba_49 (fen : Nat) :
    check_732d5ae21aba_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_732d5ae21aba_49 299999, check_732d5ae21aba_49 300000, check_732d5ae21aba_49 3000000, check_732d5ae21aba_49 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第五十条　违反本条例规定，展会举办者对被投诉人在规定时间内未提交书面声明或者不能有效举证但未要求其撤展或者采取遮盖措施的，由负责专利执法的部门责令改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_732d5ae21aba_50 := inBand 1000000 5000000
theorem rule_732d5ae21aba_50 (fen : Nat) :
    check_732d5ae21aba_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_732d5ae21aba_50 999999, check_732d5ae21aba_50 1000000, check_732d5ae21aba_50 5000000, check_732d5ae21aba_50 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第五十二条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_732d5ae21aba_52 := reached 20231201
theorem rule_732d5ae21aba_52 (d : Nat) (h : check_732d5ae21aba_52 d) (later : Nat) (le : d ≤ later) :
    check_732d5ae21aba_52 later := reached_later h le
example : ¬ check_732d5ae21aba_52 20231130 ∧ check_732d5ae21aba_52 20231201 := by
  unfold check_732d5ae21aba_52 reached
  decide

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文
第三十五条　违反本条例规定，煤炭矿业权人未实施矿权范围内着火点灭火工作的，由乌海市及周边地区人民政府确定的监督管理部门责令改正，并处1万元以上10万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_53686dbd0bf8_35 := inBand 1000000 10000000
theorem rule_53686dbd0bf8_35 (fen : Nat) :
    check_53686dbd0bf8_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_53686dbd0bf8_35 999999, check_53686dbd0bf8_35 1000000, check_53686dbd0bf8_35 10000000, check_53686dbd0bf8_35 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文
第三十六条　违反本条例规定，有下列行为之一的，由乌海市及周边地区人民政府确定的监督管理部门责令改正，并处1万元以上10万元以下的罚款；拒不改正的，责令停产整治：
（一）矿山企业进行爆破、土方剥离、装卸车等作业时未采取洒水、喷淋等抑尘措施的；
（二）矿山企业排土场未按要求及时固化或者覆土绿化的。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_53686dbd0bf8_36 := inBand 1000000 10000000
theorem rule_53686dbd0bf8_36 (fen : Nat) :
    check_53686dbd0bf8_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_53686dbd0bf8_36 999999, check_53686dbd0bf8_36 1000000, check_53686dbd0bf8_36 10000000, check_53686dbd0bf8_36 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文
第三十七条　违反本条例规定，有下列行为之一的，由乌海市及周边地区人民政府生态环境主管部门责令改正，并处2万元以上20万元以下的罚款；拒不改正的，责令停产整治：
（一）焦化企业化工物料罐、槽的排放气体未返回系统或者收集处理的，熄焦废水未经处理、未达到排放标准，用于熄焦的；
（二）钢铁企业烧结、球团竖炉、炼钢、轧钢等主要生产车间、高炉出铁场、钢渣处理设施未密闭的，铁沟、渣沟未加盖封闭的。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_53686dbd0bf8_37 := inBand 2000000 20000000
theorem rule_53686dbd0bf8_37 (fen : Nat) :
    check_53686dbd0bf8_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_53686dbd0bf8_37 1999999, check_53686dbd0bf8_37 2000000, check_53686dbd0bf8_37 20000000, check_53686dbd0bf8_37 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文
第六十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1ae0a7d47f2d_69 := reached 20240101
theorem rule_1ae0a7d47f2d_69 (d : Nat) (h : check_1ae0a7d47f2d_69 d) (later : Nat) (le : d ≤ later) :
    check_1ae0a7d47f2d_69 later := reached_later h le
example : ¬ check_1ae0a7d47f2d_69 20231231 ∧ check_1ae0a7d47f2d_69 20240101 := by
  unfold check_1ae0a7d47f2d_69 reached
  decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文
第五条　代表议案应当符合下列条件：
（一）由自治区人民代表大会一个代表团或者十人以上的代表联名向自治区人民代表大会提出；
（二）内容属于自治区人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入自治区人民代表大会及其常务委员会会议议程进行审议的事项。
全部条件 · 「代表议案应当符合下列条件：」
-/
def check_6e1a6b7767d7_5 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_6e1a6b7767d7_5 (x1 x2 x3 : Bool) :
    check_6e1a6b7767d7_5 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_6e1a6b7767d7_5, and_assoc]
example : (check_6e1a6b7767d7_5 true true true, check_6e1a6b7767d7_5 true true false, check_6e1a6b7767d7_5 false true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第七十九条　自治区人民代表大会及其常务委员会制定的地方性法规和常务委员会批准的地方性法规、自治条例和单行条例应当在公布后三十日内，由自治区人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。自治条例、单行条例报送备案时应当说明对法律、行政法规、地方性法规作出变通的情况。
日数余量 · 「三十日内」
-/
def check_da16ed88b4cb_79 := remaining .day 30
theorem rule_da16ed88b4cb_79 (used : Nat) :
    (∃ r : Int, check_da16ed88b4cb_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da16ed88b4cb_79 .day 29, check_da16ed88b4cb_79 .day 30, check_da16ed88b4cb_79 .day 31, check_da16ed88b4cb_79 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文
第八条　有下列情形之一的，价格主管部门可以对相关经营者、行业组织等价格管理相对人，实施价格监督检查警示告诫措施：
(一)重要商品和服务价格显著上涨或者有可能显著上涨的；
(二)出现社会集中反映强烈的价格问题的；
(三)价格政策出台或者变动的；
(四)节假日或者重大活动期间可能发生价格异常波动的；
(五)价格诚信记录不良的；
(六)价格违法行为轻微，依法不予行政处罚的；
(七)价格主管部门认为有必要警示告诫的其他情形。
任一情形 · 「有下列情形之一的，价格主管部门可以对相关经营者、行业组织等价格管理相对人，实施价格监督检查警示告诫措施：」
-/
def check_b691a735d832_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b691a735d832_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b691a735d832_8 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b691a735d832_8, and_assoc]
example : (check_b691a735d832_8 false false false false false false false, check_b691a735d832_8 false false false false false false true, check_b691a735d832_8 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第二十四条　职工和企业任何一方都可以以书面形式提出工资集体协商要约，应约方应当自接到协商要约书之日起十五日内书面答复，无正当理由不得拒绝协商。同意协商的，双方应当约定协商开始的日期。
工会可以代表职工一方向企业提出工资集体协商要约或者应约；未建立工会的，可以由上级工会代表或者组织职工向企业提出工资集体协商要约或者应约。
工会代表职工一方向企业提出工资集体协商要约前，应当在广泛征求职工意见的基础上，提出要约方案。
日数余量 · 「自接到协商要约书之日起十五日内」
-/
def check_4a1dbb6d9782_24 := remaining .day 15
theorem rule_4a1dbb6d9782_24 (used : Nat) :
    (∃ r : Int, check_4a1dbb6d9782_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4a1dbb6d9782_24 .day 14, check_4a1dbb6d9782_24 .day 15, check_4a1dbb6d9782_24 .day 16, check_4a1dbb6d9782_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第二十八条　企业应当在工资集体合同签字后七日内，将工资集体合同文本及相关材料报送旗县级以上人民政府人力资源社会保障行政部门审查。职工一方同时将工资集体合同文本及相关材料报送上级工会备案。
日数余量 · 「七日内」
-/
def check_4a1dbb6d9782_28 := remaining .day 7
theorem rule_4a1dbb6d9782_28 (used : Nat) :
    (∃ r : Int, check_4a1dbb6d9782_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4a1dbb6d9782_28 .day 6, check_4a1dbb6d9782_28 .day 7, check_4a1dbb6d9782_28 .day 8, check_4a1dbb6d9782_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第二十九条　旗县级以上人民政府人力资源社会保障行政部门应当自收到工资集体合同文本之日起十五日内，依法进行审查。逾期未提出异议的，该工资集体合同即行生效。提出异议的，双方应当对工资集体合同进行修改，并重新提交审查。
企业应当在工资集体合同生效后十日内向全体职工公布。
日数余量 · 「自收到工资集体合同文本之日起十五日内」
-/
def check_4a1dbb6d9782_29 := remaining .day 15
theorem rule_4a1dbb6d9782_29 (used : Nat) :
    (∃ r : Int, check_4a1dbb6d9782_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4a1dbb6d9782_29 .day 14, check_4a1dbb6d9782_29 .day 15, check_4a1dbb6d9782_29 .day 16, check_4a1dbb6d9782_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第三十一条　有下列情形之一的，可以变更或者解除工资集体合同：
（一）企业因解散、破产等原因，致使工资集体合同无法履行的；
（二）因不可抗力等原因致使工资集体合同无法履行或者部分无法履行的；
（三）出现工资集体合同约定的变更或者解除条件的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以变更或者解除工资集体合同：」
-/
def check_4a1dbb6d9782_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4a1dbb6d9782_31 (x1 x2 x3 x4 : Bool) :
    check_4a1dbb6d9782_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4a1dbb6d9782_31, and_assoc]
example : (check_4a1dbb6d9782_31 false false false false, check_4a1dbb6d9782_31 false false false true, check_4a1dbb6d9782_31 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第三十八条　违反本条例规定有下列行为之一的，由人力资源社会保障行政部门责令改正：
（一）应约方无正当理由拒绝工资集体协商或者逾期不答复的；
（二）不提供与工资集体协商有关的真实信息和资料的；
（三）企业不为职工协商代表开展工资集体协商提供必要的工作条件和工作时间的；
（四）阻碍开展工资集体协商的。
任一情形 · 「违反本条例规定有下列行为之一的，由人力资源社会保障行政部门责令改正：」
-/
def check_4a1dbb6d9782_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4a1dbb6d9782_38 (x1 x2 x3 x4 : Bool) :
    check_4a1dbb6d9782_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4a1dbb6d9782_38, and_assoc]
example : (check_4a1dbb6d9782_38 false false false false, check_4a1dbb6d9782_38 false false false true, check_4a1dbb6d9782_38 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第二十四条　企业工会或者上级工会对企业侵犯职工民主管理权利的行为，可以发出《工会劳动法律监督提示函》。
经《工会劳动法律监督提示函》提示或者协商无效的，由企业工会或者上级工会向用人单位发出《工会劳动法律监督意见书》。企业应当在收到《工会劳动法律监督意见书》之日起三十个工作日内，向发出《工会劳动法律监督意见书》的工会作出书面答复，说明情况并提出整改措施。
工作日数余量 · 「三十个工作日内」
-/
def check_29dc5e47fe27_24 := remaining .workday 30
theorem rule_29dc5e47fe27_24 (used : Nat) :
    (∃ r : Int, check_29dc5e47fe27_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_29dc5e47fe27_24 .workday 29, check_29dc5e47fe27_24 .workday 30, check_29dc5e47fe27_24 .workday 31, check_29dc5e47fe27_24 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十条　职工或者企业一方书面提出签订集体合同要求的，双方应当在十五日内就签订集体合同的有关事项进行协商。
日数余量 · 「十五日内」
-/
def check_71cb23cbecdd_10 := remaining .day 15
theorem rule_71cb23cbecdd_10 (used : Nat) :
    (∃ r : Int, check_71cb23cbecdd_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71cb23cbecdd_10 .day 14, check_71cb23cbecdd_10 .day 15, check_71cb23cbecdd_10 .day 16, check_71cb23cbecdd_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十七条　企业应当在集体合同签字后七日内，将集体合同文本及相关材料报送旗县级以上人民政府人力资源社会保障行政部门审查。职工一方同时将集体合同文本及相关材料报送上一级工会。
前款规定的集体合同文本及相关报送材料包括：
（一）要约书、答复书；
（二）集体合同文本；
（三）企业营业执照复印件；
（四）双方协商代表名单以及代表资格证明；
（五）职工代表大会或者职工大会审议通过的决议；
（六）其他需要报送的材料。
日数余量 · 「七日内」
-/
def check_71cb23cbecdd_17 := remaining .day 7
theorem rule_71cb23cbecdd_17 (used : Nat) :
    (∃ r : Int, check_71cb23cbecdd_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_71cb23cbecdd_17 .day 6, check_71cb23cbecdd_17 .day 7, check_71cb23cbecdd_17 .day 8, check_71cb23cbecdd_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十八条　旗县级以上人民政府人力资源社会保障行政部门应当自收到集体合同文本之日起十五日内，依法进行审查。未提出异议的，该合同即行生效；提出异议的，双方应当对集体合同进行修改，重新报送。
审查集体合同时，不得收取手续费。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_71cb23cbecdd_18 := remaining .day 15
theorem rule_71cb23cbecdd_18 (used : Nat) :
    (∃ r : Int, check_71cb23cbecdd_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71cb23cbecdd_18 .day 14, check_71cb23cbecdd_18 .day 15, check_71cb23cbecdd_18 .day 16, check_71cb23cbecdd_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十九条　依法生效的集体合同，应当在十日内向全体职工公布。
日数余量 · 「十日内」
-/
def check_71cb23cbecdd_19 := remaining .day 10
theorem rule_71cb23cbecdd_19 (used : Nat) :
    (∃ r : Int, check_71cb23cbecdd_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_71cb23cbecdd_19 .day 9, check_71cb23cbecdd_19 .day 10, check_71cb23cbecdd_19 .day 11, check_71cb23cbecdd_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第二十一条　集体合同一方提出变更或者解除集体合同要求的，应当提前一个月通知对方，同时提供相关证据材料并说明理由。
有下列情形之一的，可以变更或者解除集体合同：
（一）双方协商一致的；
（二）因不可抗力致使集体合同部分或者全部不能履行的；
（三）企业破产、兼并、解散，致使集体合同无法履行的；
（四）法律、法规规定可以变更或者解除的其他情形。
任一情形 · 「有下列情形之一的，可以变更或者解除集体合同：」
-/
def check_71cb23cbecdd_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_71cb23cbecdd_21 (x1 x2 x3 x4 : Bool) :
    check_71cb23cbecdd_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_71cb23cbecdd_21, and_assoc]
example : (check_71cb23cbecdd_21 false false false false, check_71cb23cbecdd_21 false false false true, check_71cb23cbecdd_21 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第二十八条　职工一方与企业因签订集体合同发生争议，应当协商解决。协商解决不成的，由旗县级以上人民政府人力资源社会保障行政部门、工会组织和代表企业方面的组织协调处理。
因履行集体合同发生争议，经双方协商不能解决的，向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
日数余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def check_71cb23cbecdd_28 := remaining .day 15
theorem rule_71cb23cbecdd_28 (used : Nat) :
    (∃ r : Int, check_71cb23cbecdd_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71cb23cbecdd_28 .day 14, check_71cb23cbecdd_28 .day 15, check_71cb23cbecdd_28 .day 16, check_71cb23cbecdd_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第三十二条　违反本条例规定，有下列情形之一的，由旗县级以上人民政府人力资源社会保障行政部门责令限期改正：
（一）一方提出签订集体合同的要求，另一方未按本条例规定作出回应的；
（二）在签订和履行集体合同过程中，不提供或者不如实提供所需资料的；
（三）企业不当变更或者解除协商代表的劳动合同的；
（四）企业制定的规章制度与集体合同相抵触的；
（五）职工个人与企业签订的劳动合同中有关劳动条件和劳动报酬等标准低于集体合同规定的；
（六）企业违反集体合同中有关裁减人员规定的。
任一情形 · 「违反本条例规定，有下列情形之一的，由旗县级以上人民政府人力资源社会保障行政部门责令限期改正：」
-/
def check_71cb23cbecdd_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_71cb23cbecdd_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_71cb23cbecdd_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_71cb23cbecdd_32, and_assoc]
example : (check_71cb23cbecdd_32 false false false false false false, check_71cb23cbecdd_32 false false false false false true, check_71cb23cbecdd_32 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文
第九条　从事体育市场活动的经营者，应当具备下列条件：
（一）与所经营的体育活动相适应的名称和场所；
（二）必要的资金和符合国家标准的场地、设备；
（三）与经营项目相适应的职业社会体育指导人员；
（四）符合要求的安全、卫生和技术条件；
（五）法律法规规定的其他条件。
全部条件 · 「从事体育市场活动的经营者，应当具备下列条件：」
-/
def check_89fee36667d9_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_89fee36667d9_9 (x1 x2 x3 x4 x5 : Bool) :
    check_89fee36667d9_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_89fee36667d9_9, and_assoc]
example : (check_89fee36667d9_9 true true true true true, check_89fee36667d9_9 true true true true false, check_89fee36667d9_9 false true true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文
第三十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_a4a016223cd9_35 := reached 20251001
theorem rule_a4a016223cd9_35 (d : Nat) (h : check_a4a016223cd9_35 d) (later : Nat) (le : d ≤ later) :
    check_a4a016223cd9_35 later := reached_later h le
example : ¬ check_a4a016223cd9_35 20250930 ∧ check_a4a016223cd9_35 20251001 := by
  unfold check_a4a016223cd9_35 reached
  decide

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文
第七十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_03e33d7493e5_73 := reached 20240101
theorem rule_03e33d7493e5_73 (d : Nat) (h : check_03e33d7493e5_73 d) (later : Nat) (le : d ≤ later) :
    check_03e33d7493e5_73 later := reached_later h le
example : ¬ check_03e33d7493e5_73 20231231 ∧ check_03e33d7493e5_73 20240101 := by
  unfold check_03e33d7493e5_73 reached
  decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第十六条　施工总承包单位应当自工程施工合同签订之日起三十日内，在工程建设项目所在地开设农民工工资专用账户，专项用于支付农民工工资，并与建设单位、开户银行签订资金管理三方协议，约定账户用途、资金拨付及其日常管理等内容。
工程建设项目实行人工费用预拨制，建设单位应当自项目开工之日起，按照人工费用所占工程款的比例及工程进度于每月初及时将人工费用拨付至施工总承包单位开设的农民工工资专用账户。实际施工产生人工费用的剩余部分在核算后按月足额拨付，人工费用拨付周期不得超过一个月。
日数余量 · 「自工程施工合同签订之日起三十日内」
-/
def check_fc13c1e6f29c_16 := remaining .day 30
theorem rule_fc13c1e6f29c_16 (used : Nat) :
    (∃ r : Int, check_fc13c1e6f29c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc13c1e6f29c_16 .day 29, check_fc13c1e6f29c_16 .day 30, check_fc13c1e6f29c_16 .day 31, check_fc13c1e6f29c_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第十八条　施工总承包单位应当自工程取得施工许可或者开工报告批准之日起二十日内，在项目工程所在地依法存储工资保证金，专项用于支付为所承包工程提供劳动的农民工被拖欠的工资。工资保证金可以用金融机构保函或者保险公司保单等形式替代，保函、保单的性质为不可撤销见索即付。
依法不需要办理施工许可或者批准开工报告的工程，施工总承包单位应当自签订工程施工合同之日起二十日内，按照前款规定执行。
日数余量 · 「自工程取得施工许可或者开工报告批准之日起二十日内」
-/
def check_fc13c1e6f29c_18 := remaining .day 20
theorem rule_fc13c1e6f29c_18 (used : Nat) :
    (∃ r : Int, check_fc13c1e6f29c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fc13c1e6f29c_18 .day 19, check_fc13c1e6f29c_18 .day 20, check_fc13c1e6f29c_18 .day 21, check_fc13c1e6f29c_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第二十五条　建设单位、施工总承包单位、分包单位等相关单位应当将农民工工资支付相关信息及时上传至农民工工资支付监控预警平台。
住房和城乡建设、交通运输、水行政、自然资源、能源、农牧、林业和草原等行业工程项目以及市政建设、居民住宅小区改造和经济开发园区等重点领域工程项目应当自开工之日起三十日内纳入农民工工资支付监控预警平台监管。
日数余量 · 「自开工之日起三十日内」
-/
def check_fc13c1e6f29c_25 := remaining .day 30
theorem rule_fc13c1e6f29c_25 (used : Nat) :
    (∃ r : Int, check_fc13c1e6f29c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc13c1e6f29c_25 .day 29, check_fc13c1e6f29c_25 .day 30, check_fc13c1e6f29c_25 .day 31, check_fc13c1e6f29c_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第三十七条　旗县级以上人民政府人力资源社会保障等有关部门对拖欠农民工工资失信行为依法开展失信名单认定、列入、公开、推送等信用管理工作，强化对恶意欠薪违法行为的信用约束。
人力资源社会保障行政部门认定用人单位拖欠农民工工资属于失信行为的，应当在五个工作日内作出将该用人单位及其法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员列入拖欠农民工工资失信联合惩戒对象名单的决定；自决定生效之日起七个工作日内将失信用人单位和失信人员信息共享至同级发展改革部门，并推送至同级或者自治区社会信用信息平台。
工作日数余量 · 「五个工作日内」
-/
def check_fc13c1e6f29c_37 := remaining .workday 5
theorem rule_fc13c1e6f29c_37 (used : Nat) :
    (∃ r : Int, check_fc13c1e6f29c_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_fc13c1e6f29c_37 .workday 4, check_fc13c1e6f29c_37 .workday 5, check_fc13c1e6f29c_37 .workday 6, check_fc13c1e6f29c_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第三十八条　旗县级以上人民政府发展改革部门应当在收到失信联合惩戒对象名单后七个工作日内将失信联合惩戒对象名单共享至相关部门，督促相关部门对拖欠农民工工资失信联合惩戒对象依法予以限制和惩戒。
发展改革、财政、工业和信息化、农牧、林业和草原等部门在政府资金支持，财政、住房和城乡建设、交通运输、水行政、能源等部门在政府采购和政府投资项目招投标，金融机构在融资贷款，市场监督管理等部门在市场准入，税务等部门在税收优惠，人力资源社会保障、工会等有关部门在评优评先，铁路、民航等部门在交通出行等方面按照职责依法依规对失信用人单位和失信人员予以限制。
工作日数余量 · 「七个工作日内」
-/
def check_fc13c1e6f29c_38 := remaining .workday 7
theorem rule_fc13c1e6f29c_38 (used : Nat) :
    (∃ r : Int, check_fc13c1e6f29c_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_fc13c1e6f29c_38 .workday 6, check_fc13c1e6f29c_38 .workday 7, check_fc13c1e6f29c_38 .workday 8, check_fc13c1e6f29c_38 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第四十八条　违反本条例规定，用人单位伪造、编造、隐瞒、藏匿工资支付台账或者不依法提供相关工作台账的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，处2万元以上5万元以下罚款，对法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员处1万元以上3万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_fc13c1e6f29c_48 := inBand 2000000 5000000
theorem rule_fc13c1e6f29c_48 (fen : Nat) :
    check_fc13c1e6f29c_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fc13c1e6f29c_48 1999999, check_fc13c1e6f29c_48 2000000, check_fc13c1e6f29c_48 5000000, check_fc13c1e6f29c_48 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第四十九条　违反本条例规定，工程建设领域施工总承包单位未通过农民工工资支付监控预警平台上传工资支付表或者未及时处置农民工工资支付监控预警平台预警信息的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_fc13c1e6f29c_49 := inBand 5000000 10000000
theorem rule_fc13c1e6f29c_49 (fen : Nat) :
    check_fc13c1e6f29c_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fc13c1e6f29c_49 4999999, check_fc13c1e6f29c_49 5000000, check_fc13c1e6f29c_49 10000000, check_fc13c1e6f29c_49 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第五十条　违反本条例规定，建设单位、施工总承包单位未按时将在建项目纳入农民工工资支付监控预警平台监管的，施工总承包单位、分包单位未及时将参建单位信息、工程施工许可、工程款支付担保、用工管理、工资发放等信息上传至农民工工资支付监控预警平台的，未通过实名制考勤设备如实记录并上传所招用农民工信息化实名制考勤情况的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_fc13c1e6f29c_50 := inBand 5000000 10000000
theorem rule_fc13c1e6f29c_50 (fen : Nat) :
    check_fc13c1e6f29c_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fc13c1e6f29c_50 4999999, check_fc13c1e6f29c_50 5000000, check_fc13c1e6f29c_50 10000000, check_fc13c1e6f29c_50 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第五十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_fc13c1e6f29c_54 := reached 20250701
theorem rule_fc13c1e6f29c_54 (d : Nat) (h : check_fc13c1e6f29c_54 d) (later : Nat) (le : d ≤ later) :
    check_fc13c1e6f29c_54 later := reached_later h le
example : ¬ check_fc13c1e6f29c_54 20250630 ∧ check_fc13c1e6f29c_54 20250701 := by
  unfold check_fc13c1e6f29c_54 reached
  decide

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文
第二十三条　在元上都遗址保护范围和建设控制地带内，禁止下列行为：
（一）擅自移动、拆除或者污损破坏标志说明、界桩等保护设施；
（二）擅自进行采矿、采土、采砂、采石等活动；
（三）从事产生工业粉尘、废气、废渣、废水、噪声等环境污染的生产活动；
（四）砍伐或者损坏树木、挖掘药材及采集动植物标本等活动；
（五）围堵填塞河道、填埋排干湿地以及其他可能损害地质地貌的行为；
（六）其他破坏、损坏文物和危害遗址的行为。
禁止行为 · 「在元上都遗址保护范围和建设控制地带内，禁止下列行为：」
-/
def check_853764cc5acd_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_853764cc5acd_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_853764cc5acd_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_853764cc5acd_23, and_assoc]
example : (check_853764cc5acd_23 false false false false false false, check_853764cc5acd_23 false false false false false true, check_853764cc5acd_23 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文
第六十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_930d1af38599_66 := reached 20230901
theorem rule_930d1af38599_66 (d : Nat) (h : check_930d1af38599_66 d) (later : Nat) (le : d ≤ later) :
    check_930d1af38599_66 later := reached_later h le
example : ¬ check_930d1af38599_66 20230831 ∧ check_930d1af38599_66 20230901 := by
  unfold check_930d1af38599_66 reached
  decide

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文
第五十七条　体育行政部门和其他有关行政主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）批准不符合法定条件的健身场所的；
（二）擅自侵占公共体育健身设施或者将其挪作他用的；
（三）在社会体育指导员的培训和考核中弄虚作假的；
（四）克扣、挪用体育彩票、福利彩票公益金的；
（五）不依法履行监督管理职责的其他行为。
任一情形 · 「体育行政部门和其他有关行政主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_1ed447b22618_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ed447b22618_57 (x1 x2 x3 x4 x5 : Bool) :
    check_1ed447b22618_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ed447b22618_57, and_assoc]
example : (check_1ed447b22618_57 false false false false false, check_1ed447b22618_57 false false false false true, check_1ed447b22618_57 true false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第九条　公共信用信息提供单位应当建立健全公共信用信息审核机制，按照公共信用信息目录要求，及时、完整地向公共信用信息工作机构提供履行职责过程中形成的公共信用信息，并对其提供信息的合法性、真实性、准确性负责。
公共信用信息提供单位变更或者撤销公共信用信息的，应当书面告知公共信用信息工作机构，公共信用信息工作机构应当自收到书面告知之日起五日内予以变更或者撤销。
日数余量 · 「自收到书面告知之日起五日内」
-/
def check_d3c87271b1e8_9 := remaining .day 5
theorem rule_d3c87271b1e8_9 (used : Nat) :
    (∃ r : Int, check_d3c87271b1e8_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d3c87271b1e8_9 .day 4, check_d3c87271b1e8_9 .day 5, check_d3c87271b1e8_9 .day 6, check_d3c87271b1e8_9 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第三十六条　据以认定信息主体失信的具体行政行为被依法确认无效或者撤销的，公共信用信息提供单位应当自该具体行政行为被确认无效或者撤销之日起五日内书面告知公共信用信息工作机构，公共信用信息工作机构应当在收到书面告知之日起三日内删除相关信息。
日数余量 · 「自该具体行政行为被确认无效或者撤销之日起五日内」
-/
def check_d3c87271b1e8_36 := remaining .day 5
theorem rule_d3c87271b1e8_36 (used : Nat) :
    (∃ r : Int, check_d3c87271b1e8_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d3c87271b1e8_36 .day 4, check_d3c87271b1e8_36 .day 5, check_d3c87271b1e8_36 .day 6, check_d3c87271b1e8_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第三十七条　信息主体认为公共信用信息工作机构披露或者记载的公共信用信息存在下列情形之一的，可以向公共信用信息工作机构提出异议申请：
（一）与事实不符、存在错误或者有遗漏情况的；
（二）侵犯其商业秘密、个人隐私或者其他合法权益的；
（三）超过公示期限仍然公示的；
（四）法律、法规规定的其他不得披露的信息。
公共信用信息工作机构收到异议申请后，应当与信息提供单位进行核查处理，并在五日内将核查处理结果告知申请人。情况复杂的，经单位负责人批准，可以适当延长期限，延长期限累计不得超过二十日。核查处理需要检验、检测、检疫、鉴定或者专家评审的，所需时间不计入规定期限。核查处理期间，异议信息暂停披露。对无法核实的异议信息，应当及时予以删除并记录删除原因。
信息主体对异议处理结果不服的，可以向公共信用信息主管部门申请复核。
日数余量 · 「五日内」
-/
def check_d3c87271b1e8_37 := remaining .day 5
theorem rule_d3c87271b1e8_37 (used : Nat) :
    (∃ r : Int, check_d3c87271b1e8_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d3c87271b1e8_37 .day 4, check_d3c87271b1e8_37 .day 5, check_d3c87271b1e8_37 .day 6, check_d3c87271b1e8_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第三十八条　在公共信用信息公示期限内，失信信息主体主动纠正失信行为并消除不利影响的，可以向公共信用信息工作机构提出信用修复申请。符合国家有关信用修复规定并具备修复条件的，公共信用信息工作机构应当自收到修复申请之日起十日内更新相关信息。不符合修复条件的，应当书面告知理由。
日数余量 · 「自收到修复申请之日起十日内」
-/
def check_d3c87271b1e8_38 := remaining .day 10
theorem rule_d3c87271b1e8_38 (used : Nat) :
    (∃ r : Int, check_d3c87271b1e8_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d3c87271b1e8_38 .day 9, check_d3c87271b1e8_38 .day 10, check_d3c87271b1e8_38 .day 11, check_d3c87271b1e8_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第四十二条　违反本条例规定，任何组织和个人非法应用、加工、传输或者擅自公开公共信用信息的，由旗县级以上人民政府公共信用信息主管部门没收违法所得，对单位处2万元以上20万元以下罚款，对个人处1万元以上5万元以下罚款；给信息主体造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_d3c87271b1e8_42 := inBand 2000000 20000000
theorem rule_d3c87271b1e8_42 (fen : Nat) :
    check_d3c87271b1e8_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d3c87271b1e8_42 1999999, check_d3c87271b1e8_42 2000000, check_d3c87271b1e8_42 20000000, check_d3c87271b1e8_42 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第十九条　任何单位和个人不得有下列行为：
(一)破坏技防系统的运行程序和记录；
(二)擅自改变技防系统的主要用途和范围；
(三)泄露技防系统的秘密；
(四)非法使用、传播、复制技防系统的记录资料；
(五)伪造、变造、涂改技防产品或者技防系统的有关证书；
(六)影响技防系统使用的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_6747831494dc_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6747831494dc_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6747831494dc_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6747831494dc_19, and_assoc]
example : (check_6747831494dc_19 false false false false false false, check_6747831494dc_19 false false false false false true, check_6747831494dc_19 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第二十三条　违反本条例第八条规定，应当安装技防产品或者技防系统而未安装的，由旗县级以上公安机关责令限期改正；逾期不改正的，对单位处5000元以上l万元以下罚款；造成严重后果的，对单位处1万元以上3万元以下罚款，对单位负责的主管人员和其他直接责任人员由有关部门依法给予处分。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_6747831494dc_23 := inBand 1000000 3000000
theorem rule_6747831494dc_23 (fen : Nat) :
    check_6747831494dc_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6747831494dc_23 999999, check_6747831494dc_23 1000000, check_6747831494dc_23 3000000, check_6747831494dc_23 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第二十五条　违反本条例第十三条第五款规定，技防系统未经验收或者验收不合格而投入使用的，由旗县级以上公安机关责令改正，并对建设单位处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_6747831494dc_25 := inBand 500000 1000000
theorem rule_6747831494dc_25 (fen : Nat) :
    check_6747831494dc_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6747831494dc_25 499999, check_6747831494dc_25 500000, check_6747831494dc_25 1000000, check_6747831494dc_25 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第二十七条　违反本条例第十九条规定的，由旗县级以上公安机关对单位处5000元以上2万元以下罚款，对个人处1000元以上5000元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_6747831494dc_27 := inBand 500000 2000000
theorem rule_6747831494dc_27 (fen : Nat) :
    check_6747831494dc_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6747831494dc_27 499999, check_6747831494dc_27 500000, check_6747831494dc_27 2000000, check_6747831494dc_27 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第十条　职工董事、职工监事有下列情形之一，应当罢免：
（一）不如实反映职工代表大会决议、决定，不代表职工利益行使权利，损害职工合法权益的；
（二）未就公司劳动关系重大问题及时向董事会、监事会、职工代表大会反映，直接造成职工队伍不稳定、劳动关系不和谐的；
（三）职工代表大会民主评议结果为不称职，或者其他因履职不力造成严重后果、失去职工信任的；
（四）法律、法规明确的其他情形。
任一情形 · 「职工董事、职工监事有下列情形之一，应当罢免：」
-/
def check_71d722be9832_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_71d722be9832_10 (x1 x2 x3 x4 : Bool) :
    check_71d722be9832_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_71d722be9832_10, and_assoc]
example : (check_71d722be9832_10 false false false false, check_71d722be9832_10 false false false true, check_71d722be9832_10 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文
第二十三条　有下列情形之一的，不得招聘为辅警：
（一）参加非法组织、邪教组织或者从事其他危害国家安全活动的；
（二）编造、散布有损国家声誉的言论或者信息，反对党的理论和路线方针政策，违反国家法律法规的；
（三）因犯罪受过刑事处罚或者涉嫌犯罪尚未结案的；
（四）曾被行政拘留、司法拘留的；
（五）被开除公职、开除军籍或者因违纪违规被辞退解聘的；
（六）曾从事警务辅助工作合同期未满擅自离职的；
（七）被依法列为失信联合惩戒对象的；
（八）不适合从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_44d81e1be872_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_44d81e1be872_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_44d81e1be872_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_44d81e1be872_23, and_assoc]
example : (check_44d81e1be872_23 false false false false false false false false, check_44d81e1be872_23 false false false false false false false true, check_44d81e1be872_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文
第四十七条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_44d81e1be872_47 := reached 20240901
theorem rule_44d81e1be872_47 (d : Nat) (h : check_44d81e1be872_47 d) (later : Nat) (le : d ≤ later) :
    check_44d81e1be872_47 later := reached_later h le
example : ¬ check_44d81e1be872_47 20240831 ∧ check_44d81e1be872_47 20240901 := by
  unfold check_44d81e1be872_47 reached
  decide

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文
第十二条　公证机构应当依法履行职责，不得有下列行为：
（一）为不真实、不合法的事项出具公证书；
（二）毁损、篡改公证文书；
（三）在出具公证书后或者作出不予办理公证、终止公证的决定后，未建立公证档案或者毁损、篡改公证档案；
（四）以诋毁其他公证机构、公证员或者支付回扣、佣金等不正当手段争揽公证业务；
（五）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私；
（六）违反规定的收费标准收取公证费；
（七）违反规定程序进行公证；
（八）侵吞、挪用提存款物；
（九）法律、法规规定禁止的其他行为。
禁止行为 · 「公证机构应当依法履行职责，不得有下列行为：」
-/
def check_72f411ea4910_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_72f411ea4910_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_72f411ea4910_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_72f411ea4910_12, and_assoc]
example : (check_72f411ea4910_12 false false false false false false false false false, check_72f411ea4910_12 false false false false false false false false true, check_72f411ea4910_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文
第四十七条　违反本条例第十八条规定，建设单位逾期未整改或者整改不合格的，由旗县级以上人民政府交通运输主管部门责令停工整顿，并按照下列规定予以处罚：
（一）未造成质量事故的，处10万元以上20万元以下罚款；
（二）造成一般质量事故的，处20万元以上30万元以下罚款；
（三）造成较大质量事故的，处30万元以上50万元以下罚款；
（四）造成重大及以上质量事故的，处50万元以上100万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_a1c634755d37_47 := inBand 10000000 20000000
theorem rule_a1c634755d37_47 (fen : Nat) :
    check_a1c634755d37_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a1c634755d37_47 9999999, check_a1c634755d37_47 10000000, check_a1c634755d37_47 20000000, check_a1c634755d37_47 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文
第四十八条　违反本条例第二十一条、第二十三条规定的，由旗县级以上人民政府交通运输主管部门责令限期改正；逾期未改正的，按照下列规定予以处罚：
（一）未造成质量事故的，处l万元以上5万元以下罚款；
（二）造成一般质量事故的，处5万元以上10万元以下罚款；
（三）造成较大质量事故的，处10万元以上20万元以下罚款；
（四）造成重大及以上质量事故的，处20万元以上30万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_a1c634755d37_48 := inBand 5000000 10000000
theorem rule_a1c634755d37_48 (fen : Nat) :
    check_a1c634755d37_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a1c634755d37_48 4999999, check_a1c634755d37_48 5000000, check_a1c634755d37_48 10000000, check_a1c634755d37_48 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文
第四十九条　违反本条例第二十五条规定，设计单位在交工验收前未出具符合性评价意见的，由旗县级以上人民政府交通运输主管部门责令限期改正；逾期未改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_a1c634755d37_49 := inBand 1000000 5000000
theorem rule_a1c634755d37_49 (fen : Nat) :
    check_a1c634755d37_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a1c634755d37_49 999999, check_a1c634755d37_49 1000000, check_a1c634755d37_49 5000000, check_a1c634755d37_49 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文
第五十一条　违反本条例第三十三条、第三十五条、第三十六条规定的，由旗县级以上人民政府交通运输主管部门责令监理单位限期改正；逾期未改正的，处5万元以上20万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_a1c634755d37_51 := inBand 5000000 20000000
theorem rule_a1c634755d37_51 (fen : Nat) :
    check_a1c634755d37_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a1c634755d37_51 4999999, check_a1c634755d37_51 5000000, check_a1c634755d37_51 20000000, check_a1c634755d37_51 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文
第五十条　养老服务从业人员不得有下列行为：
（一）谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）违反法律、法规、公序良俗和职业道德的其他行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_91f81fe3da07_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_91f81fe3da07_50 (x1 x2 x3 x4 : Bool) :
    check_91f81fe3da07_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_91f81fe3da07_50, and_assoc]
example : (check_91f81fe3da07_50 false false false false, check_91f81fe3da07_50 false false false true, check_91f81fe3da07_50 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文
第七十六条　违反本条例第十五条规定，擅自改变养老服务设施使用性质，侵占、损害或者擅自拆除养老服务设施的，由旗县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处5万元以上10万元以下的罚款；情节严重的，处10万元以上30万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_91f81fe3da07_76 := inBand 5000000 10000000
theorem rule_91f81fe3da07_76 (fen : Nat) :
    check_91f81fe3da07_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_91f81fe3da07_76 4999999, check_91f81fe3da07_76 5000000, check_91f81fe3da07_76 10000000, check_91f81fe3da07_76 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文
第四十二条　违反本条例第二十二条规定，生产经营假种子的，由旗县级以上人民政府农牧主管部门责令停止生产经营，没收违法所得和种子，吊销种子生产经营许可证；违法生产经营的货值金额不足2万元的，并处2万元以上20万元以下罚款；货值金额2万元以上的，并处货值金额十倍以上二十倍以下罚款。
违反本条例第二十二条规定，生产经营劣种子的，由旗县级以上人民政府农牧主管部门责令停止生产经营，没收违法所得和种子；违法生产经营的货值金额不足2万元的，并处1万元以上10万元以下罚款；货值金额2万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销种子生产经营许可证。
因生产经营假、劣种子犯罪被判处有期徒刑以上刑罚的，种子企业或者其他单位的法定代表人、直接负责的主管人员自刑罚执行完毕之日起五年内不得担任种子企业的法定代表人、高级管理人员。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_f5708e579131_42 := inBand 2000000 20000000
theorem rule_f5708e579131_42 (fen : Nat) :
    check_f5708e579131_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f5708e579131_42 1999999, check_f5708e579131_42 2000000, check_f5708e579131_42 20000000, check_f5708e579131_42 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文
第五十八条　违反本条例第三十五条第一款规定，有下列情形之一的，由旗县级人民政府交通运输主管部门予以处罚，造成村道及其附属设施损坏的，依法承担赔偿责任：
（一）设置加水站、加油站、停车场、洗车场、修车厂和广告牌等设施的，责令改正，可以处2000元以下的罚款；
（二）在村道的公路用地外缘起向外50米范围内挖砂、采矿、采石、取土、倾倒废弃物，进行爆破作业和其他危害公路安全活动的，责令停止违法行为，可以处3万元以下的罚款。
任一情形 · 「违反本条例第三十五条第一款规定，有下列情形之一的，由旗县级人民政府交通运输主管部门予以处罚，造成村道及其附属设施损坏的，依法承担赔偿责任：」
-/
def check_96b796410faf_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_96b796410faf_58 (x1 x2 : Bool) :
    check_96b796410faf_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_96b796410faf_58]
example : (check_96b796410faf_58 false false, check_96b796410faf_58 false true, check_96b796410faf_58 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文
第四十六条　违反本条例第十二条第一款规定，未取得农牧业机械驾驶培训许可资格从事拖拉机驾驶培训活动的，由旗县级以上人民政府农牧业机械化主管部门责令停止培训业务。有违法所得的，处违法所得三倍以下罚款；没有违法所得的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_f030eb92fbd2_46 := inBand 200000 1000000
theorem rule_f030eb92fbd2_46 (fen : Nat) :
    check_f030eb92fbd2_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f030eb92fbd2_46 199999, check_f030eb92fbd2_46 200000, check_f030eb92fbd2_46 1000000, check_f030eb92fbd2_46 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文
第四十八条　违反本条例第三十九条第一款、第四十二条第一项规定，实行登记管理的农牧业机械未悬挂号牌，未放置检验合格标志，或者未随车携带行驶证、驾驶证的，由农机监理机构责令当事人提供相应的牌证、标志或者补办相应手续；拒不提供或者补办的，处20元以上100元以下罚款。
罚款区间 · 「20元以上100元以下罚款」
-/
def check_f030eb92fbd2_48 := inBand 2000 10000
theorem rule_f030eb92fbd2_48 (fen : Nat) :
    check_f030eb92fbd2_48 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_f030eb92fbd2_48 1999, check_f030eb92fbd2_48 2000, check_f030eb92fbd2_48 10000, check_f030eb92fbd2_48 10001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文
第四十九条　违反本条例第四十条第三项、第四十二条第五项规定，伪造、变造或者使用伪造、变造的农牧业机械号牌、行驶证、检验合格标志的，或者酒后驾驶农牧业机械的，由农机监理机构责令改正，并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_f030eb92fbd2_49 := inBand 20000 100000
theorem rule_f030eb92fbd2_49 (fen : Nat) :
    check_f030eb92fbd2_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f030eb92fbd2_49 19999, check_f030eb92fbd2_49 20000, check_f030eb92fbd2_49 100000, check_f030eb92fbd2_49 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文
第五十条　违反本条例第四十一条、第四十二条第二项规定，未取得农牧业机械驾驶证、农牧业机械驾驶证被吊销、暂扣或者超过有效期驾驶农牧业机械的，或者将实行登记管理的农牧业机械转交不具备相应驾驶资格的人员驾驶的，由农机监理机构处100元以上200元以下罚款。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_f030eb92fbd2_50 := inBand 10000 20000
theorem rule_f030eb92fbd2_50 (fen : Nat) :
    check_f030eb92fbd2_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_f030eb92fbd2_50 9999, check_f030eb92fbd2_50 10000, check_f030eb92fbd2_50 20000, check_f030eb92fbd2_50 20001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文
第二十七条　违反本条例规定，地膜使用者未按照规定回收非全生物降解废旧地膜的，由旗县级以上人民政府农牧主管部门责令改正，处1万元以上10万元以下的罚款；地膜使用者为个人的，可以处200元以上2000元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_9d63519564a1_27 := inBand 1000000 10000000
theorem rule_9d63519564a1_27 (fen : Nat) :
    check_9d63519564a1_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9d63519564a1_27 999999, check_9d63519564a1_27 1000000, check_9d63519564a1_27 10000000, check_9d63519564a1_27 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_196bc935b676_32 := reached 20250101
theorem rule_196bc935b676_32 (d : Nat) (h : check_196bc935b676_32 d) (later : Nat) (le : d ≤ later) :
    check_196bc935b676_32 later := reached_later h le
example : ¬ check_196bc935b676_32 20241231 ∧ check_196bc935b676_32 20250101 := by
  unfold check_196bc935b676_32 reached
  decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文
第三十六条　动物诊疗机构不得有下列行为：
（一）聘用未取得执业兽医资格证书或者未办理备案手续的人员从事动物诊疗活动；
（二）随意抛弃病死动物、动物病理组织或者医疗废弃物等；
（三）排放未经无害化处理或者处理不达标的诊疗废水；
（四）使用假、劣兽药和国家禁用的药品以及其他化合物；
（五）经营或者违反国家规定使用兽用生物制品；
（六）无诊疗和用药记录；
（七）其他违反国家法律、法规的行为。
禁止行为 · 「动物诊疗机构不得有下列行为：」
-/
def check_5ece0de69ede_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5ece0de69ede_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5ece0de69ede_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5ece0de69ede_36, and_assoc]
example : (check_5ece0de69ede_36 false false false false false false false, check_5ece0de69ede_36 false false false false false false true, check_5ece0de69ede_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文
第五十四条　违反本条例规定，未经指定通道动物卫生监督检查站检查、消毒或者接收未经指定通道动物卫生监督检查站检查输入自治区境内的动物、动物产品的，由旗县级以上人民政府农牧主管部门处5000元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_5ece0de69ede_54 := inBand 500000 1000000
theorem rule_5ece0de69ede_54 (fen : Nat) :
    check_5ece0de69ede_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5ece0de69ede_54 499999, check_5ece0de69ede_54 500000, check_5ece0de69ede_54 1000000, check_5ece0de69ede_54 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第十四条　劳动保障行政部门应当受理符合下列条件的投诉并于接到投诉之日起五个工作日内立案查处：
(一)有明确的被投诉单位；
(二)属于劳动保障监察的事项并由受理投诉的劳动保障行政部门管辖；
(三)违法行为自发生之日起未满两年。
前款第（三）项规定的期限，自违反劳动保障法律、法规或者国家其他有关规定的行为发生之日起计算；违反劳动保障法律、法规或者国家其他有关规定的行为有连续或者继续状态的，自行为终了之日起计算。
对应当通过劳动争议处理程序解决的事项或者已经按照劳动争议处理程序申请调解、仲裁或者已经提起诉讼的事项，劳动保障行政部门应当告知投诉人依照劳动争议处理或者诉讼的程序办理。
工作日数余量 · 「五个工作日内」
-/
def check_84d842b52e57_14 := remaining .workday 5
theorem rule_84d842b52e57_14 (used : Nat) :
    (∃ r : Int, check_84d842b52e57_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_84d842b52e57_14 .workday 4, check_84d842b52e57_14 .workday 5, check_84d842b52e57_14 .workday 6, check_84d842b52e57_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第十六条　劳动保障行政部门对违反劳动保障法律、法规或者国家其他有关规定的行为的调查，应当自立案之日起六十个工作日内完成；对情况复杂的，经劳动保障行政部门负责人批准，可以延长三十个工作日。
工作日数余量 · 「自立案之日起六十个工作日内」
-/
def check_84d842b52e57_16 := remaining .workday 60
theorem rule_84d842b52e57_16 (used : Nat) :
    (∃ r : Int, check_84d842b52e57_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_84d842b52e57_16 .workday 59, check_84d842b52e57_16 .workday 60, check_84d842b52e57_16 .workday 61, check_84d842b52e57_16 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第十八条　延长调查期限和中止调查的案件有投诉人的，劳动保障行政部门应当自批准延长调查期限或者中止调查之日起三个工作日内书面告知投诉人。
工作日数余量 · 「自批准延长调查期限或者中止调查之日起三个工作日内」
-/
def check_84d842b52e57_18 := remaining .workday 3
theorem rule_84d842b52e57_18 (used : Nat) :
    (∃ r : Int, check_84d842b52e57_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_84d842b52e57_18 .workday 2, check_84d842b52e57_18 .workday 3, check_84d842b52e57_18 .workday 4, check_84d842b52e57_18 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第十四条　有下列情形之一的，不得申请司法鉴定人登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政机关撤销司法鉴定人登记的；
（四）所在的司法鉴定机构受到停业处罚，处罚期未满的；
（五）无民事行为能力或者限制民事行为能力的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得申请司法鉴定人登记：」
-/
def check_0db48b5bed72_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0db48b5bed72_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0db48b5bed72_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0db48b5bed72_14, and_assoc]
example : (check_0db48b5bed72_14 false false false false false false, check_0db48b5bed72_14 false false false false false true, check_0db48b5bed72_14 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第十六条　申请登记从事司法鉴定业务，应当向盟行政公署、设区的市人民政府司法行政部门提交申请材料；个人申请登记从事司法鉴定业务的材料，由拟申请执业的司法鉴定机构提交。盟行政公署、设区的市人民政府司法行政部门按照规定对申请材料进行核实，在十个工作日内报自治区人民政府司法行政部门。
自治区人民政府司法行政部门应当自受理之日起十五个工作日内完成审核。对符合条件的，准予登记，并颁发司法鉴定许可证、司法鉴定人执业证；对不符合条件的，不予登记并书面说明理由。
自治区人民政府司法行政部门应当组织专家对拟执业机构的执业场所、检测实验室、仪器、设备等进行评审，对拟执业人员掌握司法鉴定法律法规知识、鉴定技术知识和具备鉴定实际操作能力等进行评审，也可以与相关行政管理部门进行联合评审。评审时间不计入审核时限。
工作日数余量 · 「自治区人民政府司法行政部门应当自受理之日起十五个工作日内」
-/
def check_0db48b5bed72_16 := remaining .workday 15
theorem rule_0db48b5bed72_16 (used : Nat) :
    (∃ r : Int, check_0db48b5bed72_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0db48b5bed72_16 .workday 14, check_0db48b5bed72_16 .workday 15, check_0db48b5bed72_16 .workday 16, check_0db48b5bed72_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第二十六条　有下列情形之一的，司法鉴定机构不得受理委托：
（一）委托鉴定事项超出本机构业务范围的；
（二）鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背公序良俗的；
（四）鉴定要求不符合司法鉴定执业规则或者技术规范的；
（五）违反委托鉴定程序的；
（六）鉴定要求超出本机构技术条件或者鉴定能力的；
（七）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（八）鉴定机构与委托鉴定事项存在利害关系，可能影响客观、公正鉴定的；
（九）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，司法鉴定机构不得受理委托：」
-/
def check_0db48b5bed72_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_0db48b5bed72_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_0db48b5bed72_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_0db48b5bed72_26, and_assoc]
example : (check_0db48b5bed72_26 false false false false false false false false false, check_0db48b5bed72_26 false false false false false false false false true, check_0db48b5bed72_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第二十七条　司法鉴定机构应当统一受理司法鉴定委托，不得以任何形式转委托其他机构承办。司法鉴定人不得私自接受委托。
司法鉴定机构应当自收到委托之日起七个工作日内作出是否受理的决定。对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商决定受理的时间。
司法鉴定机构受理委托的，与委托人签订司法鉴定委托书；不受理委托的，向委托人书面说明理由，退还鉴定材料。
工作日数余量 · 「自收到委托之日起七个工作日内」
-/
def check_0db48b5bed72_27 := remaining .workday 7
theorem rule_0db48b5bed72_27 (used : Nat) :
    (∃ r : Int, check_0db48b5bed72_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0db48b5bed72_27 .workday 6, check_0db48b5bed72_27 .workday 7, check_0db48b5bed72_27 .workday 8, check_0db48b5bed72_27 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第三十三条　司法鉴定应当在司法鉴定委托书约定的时限内完成，未约定时限的应当自司法鉴定委托书签订之日起三十个工作日内完成。
司法鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经本机构负责人批准，完成鉴定的时限可以延长，延长时限一般不得超过三十个工作日。鉴定时限延长的，应当自批准之日起三日内书面告知委托人。
工作日数余量 · 「自司法鉴定委托书签订之日起三十个工作日内」
-/
def check_0db48b5bed72_33 := remaining .workday 30
theorem rule_0db48b5bed72_33 (used : Nat) :
    (∃ r : Int, check_0db48b5bed72_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_0db48b5bed72_33 .workday 29, check_0db48b5bed72_33 .workday 30, check_0db48b5bed72_33 .workday 31, check_0db48b5bed72_33 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第五十三条　违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门责令改正，给予警告；情节严重的，并处5万元以上50万元以下罚款；有违法所得的，没收违法所得：
（一）登记事项发生变化未按照规定办理变更登记的；
（二）登记事项发生变化不符合登记条件，未补足之前继续开展执业活动的；
（三）涂改、转让、出租、出借司法鉴定许可证的；
（四）将鉴定事项转委托其他机构承办的；
（五）未对鉴定过程或者鉴定材料提取、接收、保管、使用、销毁、退回过程进行记录，或者记录不真实、记录存在重大遗漏的；
（六）超标准收费、擅自扩大收费范围、分解收费项目、重复收费的；
（七）违反鉴定材料管理规定，导致鉴定材料损毁、丢失或者造成其他后果的；
（八）未按照规定保管鉴定档案导致损毁或者遗失的；
（九）拒绝接受司法行政部门监督、检查，或者向其提供虚假材料、作出虚假陈述的。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_0db48b5bed72_53 := inBand 5000000 50000000
theorem rule_0db48b5bed72_53 (fen : Nat) :
    check_0db48b5bed72_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0db48b5bed72_53 4999999, check_0db48b5bed72_53 5000000, check_0db48b5bed72_53 50000000, check_0db48b5bed72_53 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第五十四条　违反本条例规定，司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门责令改正，给予警告；情节严重的，并处5000元以上5万元以下罚款；有违法所得的，没收违法所得：
（一）同时在两个以上司法鉴定机构执业的；
（二）登记事项发生变化未按照规定办理变更登记的；
（三）涂改、转让、出租、出借司法鉴定人执业证的；
（四）未按照鉴定程序、技术标准、技术规范进行鉴定的；
（五）违反回避规定的；
（六）违反规定收受鉴定案件当事人、利害关系人财物的；
（七）违反鉴定材料管理规定，导致鉴定材料损毁、丢失或者造成其他后果的；
（八）授意或者放任他人在司法鉴定意见书上冒充司法鉴定人签名的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0db48b5bed72_54 := inBand 500000 5000000
theorem rule_0db48b5bed72_54 (fen : Nat) :
    check_0db48b5bed72_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0db48b5bed72_54 499999, check_0db48b5bed72_54 500000, check_0db48b5bed72_54 5000000, check_0db48b5bed72_54 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第六十一条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_0db48b5bed72_61 := reached 20250501
theorem rule_0db48b5bed72_61 (d : Nat) (h : check_0db48b5bed72_61 d) (later : Nat) (le : d ≤ later) :
    check_0db48b5bed72_61 later := reached_later h le
example : ¬ check_0db48b5bed72_61 20250430 ∧ check_0db48b5bed72_61 20250501 := by
  unfold check_0db48b5bed72_61 reached
  decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第十四条　制定机关应当自规范性文件公布之日起三十日内报送备案。
规范性文件报送备案材料包括：备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
各级人民政府行政规范性文件报送备案材料还应当包括合法性审核意见。
制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自规范性文件公布之日起三十日内」
-/
def check_db7642a8880c_14 := remaining .day 30
theorem rule_db7642a8880c_14 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db7642a8880c_14 .day 29, check_db7642a8880c_14 .day 30, check_db7642a8880c_14 .day 31, check_db7642a8880c_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第十五条　旗县级以上人民代表大会常务委员会确定的机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈。
对不属于本条例规定的备案范围的规范性文件，应当以电子指令形式予以退回并说明理由。对不符合备案材料格式标准和其他备案要求的，暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起十日内补充报送备案材料或者重新报送备案。
旗县级以上人民代表大会常务委员会确定的机构应当对报送机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_db7642a8880c_15 := remaining .day 10
theorem rule_db7642a8880c_15 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db7642a8880c_15 .day 9, check_db7642a8880c_15 .day 10, check_db7642a8880c_15 .day 11, check_db7642a8880c_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十条　有关国家机关发现规范性文件可能存在本条例第二十四条所列情形之一，移送本级人民代表大会常务委员会进行处理的，或者其他备案审查机关移送应当由人民代表大会常务委员会审查处理的审查要求和审查建议的，由备案审查工作机构审查处理。
旗县级以上人民代表大会常务委员会收到对本级人民政府工作部门制定的规范性文件提出的审查要求和审查建议的，可以开展审查，或者移送本级人民政府审查。
对不属于本级人民代表大会常务委员会审查范围的审查要求和审查建议，备案审查工作机构、相关机构应当自收到之日起十日内移送有关备案审查机关处理；相关机构移送的，应当同时书面告知备案审查工作机构。移送时，可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_db7642a8880c_20 := remaining .day 10
theorem rule_db7642a8880c_20 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db7642a8880c_20 .day 9, check_db7642a8880c_20 .day 10, check_db7642a8880c_20 .day 11, check_db7642a8880c_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十一条　有下列情形之一的，旗县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）发现特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，旗县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_db7642a8880c_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db7642a8880c_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db7642a8880c_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db7642a8880c_21, and_assoc]
example : (check_db7642a8880c_21 false false false false false false, check_db7642a8880c_21 false false false false false true, check_db7642a8880c_21 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十六条　备案审查工作机构对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关机构对分送的规范性文件一般应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关机构负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关机构审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_db7642a8880c_26 := remaining .day 30
theorem rule_db7642a8880c_26 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db7642a8880c_26 .day 29, check_db7642a8880c_26 .day 30, check_db7642a8880c_26 .day 31, check_db7642a8880c_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十七条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。对属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构应当及时组织研究处理，提出意见。
审查要求、审查建议的内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整；对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_db7642a8880c_27 := remaining .workday 5
theorem rule_db7642a8880c_27 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_db7642a8880c_27 .workday 4, check_db7642a8880c_27 .workday 5, check_db7642a8880c_27 .workday 6, check_db7642a8880c_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十八条　审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）对建议审查的同一事项进行过审查，已有审查结论的；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_db7642a8880c_28 := remaining .day 10
theorem rule_db7642a8880c_28 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db7642a8880c_28 .day 9, check_db7642a8880c_28 .day 10, check_db7642a8880c_28 .day 11, check_db7642a8880c_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第三十六条　制定机关根据备案审查工作机构的书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人民代表大会常务委员会书面报告有关情况。
制定机关应当依照本条例的有关规定，将修改后的规范性文件、修改或者废止规范性文件的决定报送人民代表大会常务委员会备案。
日数余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def check_db7642a8880c_36 := remaining .day 30
theorem rule_db7642a8880c_36 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db7642a8880c_36 .day 29, check_db7642a8880c_36 .day 30, check_db7642a8880c_36 .day 31, check_db7642a8880c_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第三十八条　规范性文件经常务委员会会议审议，被认为存在本条例第二十四条所列情形之一，予以撤销的，人民代表大会常务委员会作出的撤销决定，应当向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_db7642a8880c_38 := remaining .day 30
theorem rule_db7642a8880c_38 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db7642a8880c_38 .day 29, check_db7642a8880c_38 .day 30, check_db7642a8880c_38 .day 31, check_db7642a8880c_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第四十八条　备案审查工作机构应当于每年第一季度向本级人民代表大会常务委员会报告备案审查工作情况，由常务委员会会议审议。
备案审查工作报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况等内容。
备案审查工作报告根据常务委员会组成人员的审议意见修改后在本级人民代表大会常务委员会公报和门户网站上公开。规范性文件备案审查的典型案例应当一并向社会公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_db7642a8880c_48 := remaining .day 30
theorem rule_db7642a8880c_48 (used : Nat) :
    (∃ r : Int, check_db7642a8880c_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db7642a8880c_48 .day 29, check_db7642a8880c_48 .day 30, check_db7642a8880c_48 .day 31, check_db7642a8880c_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第五十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_db7642a8880c_55 := reached 20240701
theorem rule_db7642a8880c_55 (d : Nat) (h : check_db7642a8880c_55 d) (later : Nat) (le : d ≤ later) :
    check_db7642a8880c_55 later := reached_later h le
example : ¬ check_db7642a8880c_55 20240630 ∧ check_db7642a8880c_55 20240701 := by
  unfold check_db7642a8880c_55 reached
  decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文
第十六条　自治区各级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法的规定重新确定。
依照前款规定重新确定代表名额的，自治区人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_7af522fa468a_16 := remaining .day 30
theorem rule_7af522fa468a_16 (used : Nat) :
    (∃ r : Int, check_7af522fa468a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7af522fa468a_16 .day 29, check_7af522fa468a_16 .day 30, check_7af522fa468a_16 .day 31, check_7af522fa468a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文
第四十一条　违反本条例规定，建设单位、施工单位有下列行为之一，由工程所在地旗县级以上人民政府住房城乡建设主管部门或者旗县级以上人民政府指定的部门责令改正，处1万元以上10万元以下罚款；拒不改正的，可以责令暂停施工：
（一）超过噪声排放标准排放建筑施工噪声的；
（二）未按照规定取得证明，于二十二时至次日六时在噪声敏感建筑物集中区域进行产生噪声的建筑施工作业的。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_66d365ca3cf3_41 := inBand 1000000 10000000
theorem rule_66d365ca3cf3_41 (fen : Nat) :
    check_66d365ca3cf3_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_66d365ca3cf3_41 999999, check_66d365ca3cf3_41 1000000, check_66d365ca3cf3_41 10000000, check_66d365ca3cf3_41 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文
第四十二条　违反本条例规定，有下列行为之一，由工程所在地旗县级以上人民政府住房城乡建设主管部门或者旗县级以上人民政府指定的部门责令改正，处5000元以上5万元以下罚款；拒不改正的，处5万元以上20万元以下罚款：
（一）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声的；
（二）建设单位未监督施工单位落实噪声污染防治实施方案的；
（三）建设单位、施工单位依法取得连续施工作业证明但未按照规定公告附近居民的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_66d365ca3cf3_42 := inBand 500000 5000000
theorem rule_66d365ca3cf3_42 (fen : Nat) :
    check_66d365ca3cf3_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_66d365ca3cf3_42 499999, check_66d365ca3cf3_42 500000, check_66d365ca3cf3_42 5000000, check_66d365ca3cf3_42 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文
第四十三条　违反本条例规定，有下列行为之一，由旗县级以上人民政府住房城乡建设主管部门或者旗县级以上人民政府指定的部门责令改正，处5000元以上5万元以下罚款；拒不改正的，处5万元以上20万元以下罚款：
（一）居民住宅区安装共用设施设备，设置不合理或者未采取减少振动、降低噪声的措施，不符合民用建筑隔声设计相关标准要求的；
（二）对已建成使用的居民住宅区共用设施设备，未进行维护管理，不符合民用建筑隔声设计标准要求的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_66d365ca3cf3_43 := inBand 500000 5000000
theorem rule_66d365ca3cf3_43 (fen : Nat) :
    check_66d365ca3cf3_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_66d365ca3cf3_43 499999, check_66d365ca3cf3_43 500000, check_66d365ca3cf3_43 5000000, check_66d365ca3cf3_43 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第十八条　设区的市人民政府、旗县级人民政府作出房屋征收决定后，应当在三日内予以公告。公告应当载明征收补偿方案和行政复议、行政诉讼权利等事项。
房屋被依法征收的，国有土地使用权同时收回。
日数余量 · 「三日内」
-/
def check_ffa789dfe62e_18 := remaining .day 3
theorem rule_ffa789dfe62e_18 (used : Nat) :
    (∃ r : Int, check_ffa789dfe62e_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ffa789dfe62e_18 .day 2, check_ffa789dfe62e_18 .day 3, check_ffa789dfe62e_18 .day 4, check_ffa789dfe62e_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第二十四条　被征收人或者房屋征收部门对评估确定的被征收房屋价值有异议的，可以在收到评估报告十日内向房地产价格评估机构申请复核评估，评估机构应当自收到复核申请之日起十日内无偿予以复核评估；对复核结果有异议的，可以在收到复核结果十日内向盟行政公署、设区的市房地产价格评估专家委员会申请鉴定，房地产价格评估专家委员会应当在十日内出具鉴定意见;对房地产价格评估专家委员会的鉴定意见仍有异议的，按照本条例第三十七条规定处理。
被征收房屋评估费用由委托人承担，鉴定费用由申请人承担。鉴定改变原评估结果的，鉴定费用由原房地产价格评估机构承担。
房地产价格评估专家委员会由房地产估价师以及价格、房产、土地、城乡规划、法律、会计等方面的专家组成。
日数余量 · 「自收到复核申请之日起十日内」
-/
def check_ffa789dfe62e_24 := remaining .day 10
theorem rule_ffa789dfe62e_24 (used : Nat) :
    (∃ r : Int, check_ffa789dfe62e_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ffa789dfe62e_24 .day 9, check_ffa789dfe62e_24 .day 10, check_ffa789dfe62e_24 .day 11, check_ffa789dfe62e_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第四十六条　房地产价格评估机构或者房地产估价师出具虚假或者有重大差错的评估报告的，由发证机关责令限期改正，给予警告，对房地产价格评估机构并处5万元以上20万元以下罚款，对房地产估价师并处1万元以上3万元以下罚款，并记入信用档案；情节严重的，吊销资质证书、注册证书；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_ffa789dfe62e_46 := inBand 5000000 20000000
theorem rule_ffa789dfe62e_46 (fen : Nat) :
    check_ffa789dfe62e_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ffa789dfe62e_46 4999999, check_ffa789dfe62e_46 5000000, check_ffa789dfe62e_46 20000000, check_ffa789dfe62e_46 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文
第四十四条　企业事业单位违反本条例规定，有下列行为之一的，由旗县级以上人民政府责令限期改正；逾期不改的，强制其履行义务，并处以2万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的；
（二）未按照转产、扩大生产军品和维修保障任务的要求进行军品科研、生产和维修保障能力储备的；
（三）拒绝、拖延执行专业保障任务的；
（四）拒绝或者故意延误军事订货的；
（五）拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造的；
（六）阻挠公民履行征召、担负国防勤务义务的。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_12c85ed2d521_44 := inBand 2000000 10000000
theorem rule_12c85ed2d521_44 (fen : Nat) :
    check_12c85ed2d521_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_12c85ed2d521_44 1999999, check_12c85ed2d521_44 2000000, check_12c85ed2d521_44 10000000, check_12c85ed2d521_44 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文
第十条　取用地下水的单位和个人，应当申请领取取水许可证，有下列情形的除外：
（一）为家庭生活和零星散养、圈养畜禽饮用年取水1000立方米以下的；
（二）为保障矿井等地下工程施工安全和生产安全必须进行临时应急取（排）水的；
（三）为消除对公共安全或者公共利益的危害临时应急取用水的；
（四）为农牧业抗旱和维护生态与环境必须临时应急取水的；
（五）法律、法规规定不需要申请领取取水许可证的其他情形。
前款第二项、第三项规定的取水，应当于应急取（排）水结束后五个工作日内，向有管理权限的旗县级以上人民政府水行政主管部门备案。第四项规定的取水应当经有管理权限的旗县级以上人民政府水行政主管部门同意。应急情形消除后，取水单位或者个人应当立即停止取用地下水，并封停应急取水设施。
工作日数余量 · 「五个工作日内」
-/
def check_68fb8c479f28_10 := remaining .workday 5
theorem rule_68fb8c479f28_10 (used : Nat) :
    (∃ r : Int, check_68fb8c479f28_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_68fb8c479f28_10 .workday 4, check_68fb8c479f28_10 .workday 5, check_68fb8c479f28_10 .workday 6, check_68fb8c479f28_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文
第十六条　除不需要申请领取取水许可证的情形外，取水申请经审批机关批准后，申请人方可兴建地下水取水工程或者设施。
有下列情形之一的，不得新建、改建、扩建地下水取水工程或者设施：
（一）不符合管理单元地下水取用水总量和水位控制指标要求的；
（二）因地下水开采可能引起严重地质灾害、地下水污染或者对生态系统产生重大负面影响的；
（三）公共供水可以满足需要或者利用地表水、再生水等其他水源可以满足用水需要的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得新建、改建、扩建地下水取水工程或者设施：」
-/
def check_68fb8c479f28_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_68fb8c479f28_16 (x1 x2 x3 x4 : Bool) :
    check_68fb8c479f28_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_68fb8c479f28_16, and_assoc]
example : (check_68fb8c479f28_16 false false false false, check_68fb8c479f28_16 false false false true, check_68fb8c479f28_16 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文
第二十九条　禁止下列污染或者可能污染地下水的行为：
（一）利用渗井、渗坑、裂隙、溶洞以及私设暗管等逃避监管的方式排放水污染物；
（二）利用岩层孔隙、裂隙、溶洞、废弃矿坑等贮存石化原料及产品、农药、危险废物、城镇污水处理设施产生的污泥和处理后的污泥或者其他有毒有害物质；
（三）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒污染物的废水、含病原体的污水和其他废弃物；
（四）法律、法规禁止的其他污染或者可能污染地下水的行为。
禁止行为 · 「禁止下列污染或者可能污染地下水的行为：」
-/
def check_68fb8c479f28_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_68fb8c479f28_29 (x1 x2 x3 x4 : Bool) :
    check_68fb8c479f28_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_68fb8c479f28_29, and_assoc]
example : (check_68fb8c479f28_29 false false false false, check_68fb8c479f28_29 false false false true, check_68fb8c479f28_29 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十三条　违反本条例第十条规定，未经许可或者未取得试点资格擅自设立地方金融组织的，由自治区人民政府地方金融监督管理部门责令停业，没收违法所得，处50万元以上100万元以下罚款。
地方金融组织未经许可或者未取得试点资格擅自合并、分立，扩大经营范围、区域，减少注册资本金的，由自治区人民政府地方金融监督管理部门责令限期改正，没收违法所得，处10万元以上50万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，吊销相关许可证件或者取消试点资格。
未经许可或者未取得试点资格擅自在名称或者经营范围中使用与地方金融相关字样的，由自治区人民政府地方金融监督管理部门责令限期改正，没收违法所得，处5万元以上10万元以下罚款；逾期不改正或者情节严重的，责令停业整顿。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_a9879d8c88d0_43 := inBand 50000000 100000000
theorem rule_a9879d8c88d0_43 (fen : Nat) :
    check_a9879d8c88d0_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_a9879d8c88d0_43 49999999, check_a9879d8c88d0_43 50000000, check_a9879d8c88d0_43 100000000, check_a9879d8c88d0_43 100000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十四条　违反本条例第十一条规定，地方金融组织未按照规定对相关事项进行备案的，由自治区人民政府地方金融监督管理部门责令限期改正；逾期不改正的，处5万元以上10万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_a9879d8c88d0_44 := inBand 5000000 10000000
theorem rule_a9879d8c88d0_44 (fen : Nat) :
    check_a9879d8c88d0_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a9879d8c88d0_44 4999999, check_a9879d8c88d0_44 5000000, check_a9879d8c88d0_44 10000000, check_a9879d8c88d0_44 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十五条　违反本条例第十三条规定，地方金融组织未按照规定从事金融活动的，由自治区人民政府地方金融监督管理部门责令限期改正，处5万元以上20万元以下罚款；情节严重的，吊销相关许可证件或者取消试点资格。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_a9879d8c88d0_45 := inBand 5000000 20000000
theorem rule_a9879d8c88d0_45 (fen : Nat) :
    check_a9879d8c88d0_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a9879d8c88d0_45 4999999, check_a9879d8c88d0_45 5000000, check_a9879d8c88d0_45 20000000, check_a9879d8c88d0_45 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十六条　违反本条例第十四条规定，地方金融组织从事非法经营活动的，由自治区人民政府地方金融监督管理部门责令限期改正，没收违法所得，处20万元以上50万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，吊销相关许可证件或者取消试点资格。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_a9879d8c88d0_46 := inBand 20000000 50000000
theorem rule_a9879d8c88d0_46 (fen : Nat) :
    check_a9879d8c88d0_46 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a9879d8c88d0_46 19999999, check_a9879d8c88d0_46 20000000, check_a9879d8c88d0_46 50000000, check_a9879d8c88d0_46 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十七条　违反本条例第十五条规定，地方金融组织未按照规定报送相关信息资料的，由自治区人民政府地方金融监督管理部门责令限期改正，处5万元以上20万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，吊销相关许可证件或者取消试点资格。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_a9879d8c88d0_47 := inBand 5000000 20000000
theorem rule_a9879d8c88d0_47 (fen : Nat) :
    check_a9879d8c88d0_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a9879d8c88d0_47 4999999, check_a9879d8c88d0_47 5000000, check_a9879d8c88d0_47 20000000, check_a9879d8c88d0_47 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十八条　违反本条例第二十八条规定，地方金融组织未采取相应措施或者未按照规定报告的，由自治区人民政府地方金融监督管理部门责令限期改正，处10万元以上20万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，吊销相关许可证件或者取消试点资格。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_a9879d8c88d0_48 := inBand 10000000 20000000
theorem rule_a9879d8c88d0_48 (fen : Nat) :
    check_a9879d8c88d0_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a9879d8c88d0_48 9999999, check_a9879d8c88d0_48 10000000, check_a9879d8c88d0_48 20000000, check_a9879d8c88d0_48 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第四十九条　违反本条例规定，地方金融组织拒绝、阻碍自治区人民政府地方金融监督管理部门、地方金融工作机构依法实施监督检查或者拒绝执行相关监督管理以及风险防范与处置措施的，由自治区人民政府地方金融监督管理部门责令限期改正，可以并处2万元以上10万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，吊销相关许可证件或者取消试点资格。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_a9879d8c88d0_49 := inBand 2000000 10000000
theorem rule_a9879d8c88d0_49 (fen : Nat) :
    check_a9879d8c88d0_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a9879d8c88d0_49 1999999, check_a9879d8c88d0_49 2000000, check_a9879d8c88d0_49 10000000, check_a9879d8c88d0_49 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第四十条　生活垃圾管理部门应当加强对生活垃圾分类投放、分类收集、分类运输、分类处理等情况的监督检查，发现违反本条例及其他相关法律法规的行为，应当依法查处；发现违法行为涉及其他行政主管部门职责的，应当及时通报相关行政主管部门进行处理。收到通报的部门应当及时进行核实并于15个工作日内向通报部门反馈查处情况。
工作日数余量 · 「15个工作日内」
-/
def check_e14b1fca1121_40 := remaining .workday 15
theorem rule_e14b1fca1121_40 (used : Nat) :
    (∃ r : Int, check_e14b1fca1121_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e14b1fca1121_40 .workday 14, check_e14b1fca1121_40 .workday 15, check_e14b1fca1121_40 .workday 16, check_e14b1fca1121_40 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第四十七条　违反本条例第二十五条规定，生活垃圾分类投放管理责任人未履行责任的，由旗县级以上人民政府生活垃圾管理部门责令改正，可以处500元以上5000元以下的罚款；情节严重的，处5000元以上3万元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_e14b1fca1121_47 := inBand 50000 500000
theorem rule_e14b1fca1121_47 (fen : Nat) :
    check_e14b1fca1121_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e14b1fca1121_47 49999, check_e14b1fca1121_47 50000, check_e14b1fca1121_47 500000, check_e14b1fca1121_47 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第四十八条　违反本条例第二十六条第一款规定，未在指定的地点分类投放生活垃圾的，由旗县级以上人民政府生活垃圾管理部门责令改正；情节严重的，对单位处5万元以上50万元以下的罚款，对个人处100元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_e14b1fca1121_48 := inBand 5000000 50000000
theorem rule_e14b1fca1121_48 (fen : Nat) :
    check_e14b1fca1121_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e14b1fca1121_48 4999999, check_e14b1fca1121_48 5000000, check_e14b1fca1121_48 50000000, check_e14b1fca1121_48 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第四十九条　违反本条例第二十八条第二项、第五项规定，生活垃圾收集、运输单位未按时收集、运输生活垃圾至规定地点，或者将已分类的生活垃圾混合收集、混合运输的，由旗县级以上人民政府生活垃圾管理部门责令改正，处5000元以上5万元以下的罚款；情节严重的，处5万元以上50万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_e14b1fca1121_49 := inBand 500000 5000000
theorem rule_e14b1fca1121_49 (fen : Nat) :
    check_e14b1fca1121_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e14b1fca1121_49 499999, check_e14b1fca1121_49 500000, check_e14b1fca1121_49 5000000, check_e14b1fca1121_49 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第五十一条　违反本条例第三十条第三项规定，生活垃圾处理单位未按照技术规范、操作规程处理生活垃圾的，由旗县级以上人民政府生活垃圾管理部门责令改正，处1000元以上1万元以下的罚款；情节严重的，处1万元以上10万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_e14b1fca1121_51 := inBand 100000 1000000
theorem rule_e14b1fca1121_51 (fen : Nat) :
    check_e14b1fca1121_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e14b1fca1121_51 99999, check_e14b1fca1121_51 100000, check_e14b1fca1121_51 1000000, check_e14b1fca1121_51 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第五十二条　有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：
（一）因总体规划修改对城镇布局和功能产生重大影响的；
（二）规划实施中经论证认为确需修改并经原审批机关审查同意的；
（三）因实施国家、自治区、盟市重点工程项目涉及公共利益需要修改的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：」
-/
def check_cb61adabdd67_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cb61adabdd67_52 (x1 x2 x3 x4 : Bool) :
    check_cb61adabdd67_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cb61adabdd67_52, and_assoc]
example : (check_cb61adabdd67_52 false false false false, check_cb61adabdd67_52 false false false true, check_cb61adabdd67_52 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第十三条　房地产开发企业在项目建设过程中应当将主要事项记录在项目手册中，在获得开发建设项目之日起十五日内，完成首次填报并及时更新。住房和城乡建设主管部门实施动态监管。
日数余量 · 「十五日内」
-/
def check_d7887108c40f_13 := remaining .day 15
theorem rule_d7887108c40f_13 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d7887108c40f_13 .day 14, check_d7887108c40f_13 .day 15, check_d7887108c40f_13 .day 16, check_d7887108c40f_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第十六条　房地产开发企业在项目开工前，应当按照土地使用权出让合同或者土地使用权划拨批准文件以及经批准的建设工程规划条件，制定开发建设总体方案，载明项目性质、规模、开发期数、开工时间、竣工时间、开发进度，明确应建配套设施的种类、内容、规模、交付使用时间等，并报旗县级人民政府住房和城乡建设主管部门备案。分期开发的项目应当报送各期开发建设方案。
调整开发建设方案的，房地产开发企业应当在方案调整后十日内将调整后的方案报旗县级人民政府住房和城乡建设主管部门备案。
日数余量 · 「十日内」
-/
def check_d7887108c40f_16 := remaining .day 10
theorem rule_d7887108c40f_16 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d7887108c40f_16 .day 9, check_d7887108c40f_16 .day 10, check_d7887108c40f_16 .day 11, check_d7887108c40f_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第十七条　房地产开发项目应当按照经依法审查批准的建设工程规划条件和施工图设计文件进行项目开发和施工建设。
商品房交付前，房地产开发企业应当对建设工程及其配套设施依法组织竣工验收。房地产开发企业应当自建设工程竣工验收合格之日起15日内，将建设工程竣工验收报告和自然资源、生态环境等部门出具的认可文件或者准许使用文件报住房和城乡建设主管部门或者其他有关部门备案。未经验收或者验收不合格的，不得交付。
建设工程规划条件要求配套的学校、幼儿园、养老服务设施、物业用房、垃圾转运站等公共服务设施应当与项目主体工程同步建设、同步交付使用。
商品房交付前，房地产开发企业应当按照建设工程规划条件要求和合同约定的交付标准，完成小区内绿化、道路、车位（车库）、安防等其他设施建设，不得擅自降低交付标准。
日数余量 · 「自建设工程竣工验收合格之日起15日内」
-/
def check_d7887108c40f_17 := remaining .day 15
theorem rule_d7887108c40f_17 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d7887108c40f_17 .day 14, check_d7887108c40f_17 .day 15, check_d7887108c40f_17 .day 16, check_d7887108c40f_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第二十四条　旗县级以上人民政府住房和城乡建设主管部门应当自收到商品房预售申请之日起十日内作出答复，同意预售的，应当核发商品房预售许可证；不同意预售的，应当说明理由。
日数余量 · 「自收到商品房预售申请之日起十日内」
-/
def check_d7887108c40f_24 := remaining .day 10
theorem rule_d7887108c40f_24 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d7887108c40f_24 .day 9, check_d7887108c40f_24 .day 10, check_d7887108c40f_24 .day 11, check_d7887108c40f_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第二十六条　自治区实行房屋交易合同网签备案制度。新建商品房预售时，房地产开发企业应当向购买人出示商品房预售许可证，与预购人签订商品房预售合同，并自签约之日起三十日内完成商品房买卖合同网签备案。
日数余量 · 「自签约之日起三十日内」
-/
def check_d7887108c40f_26 := remaining .day 30
theorem rule_d7887108c40f_26 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7887108c40f_26 .day 29, check_d7887108c40f_26 .day 30, check_d7887108c40f_26 .day 31, check_d7887108c40f_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第三十四条　预售商品房的购买人应当自商品房交付使用之日起九十日内，申请办理不动产权登记手续。现售商品房的购买人应当自销售合同签订之日起九十日内，申请办理不动产权登记手续。房地产开发企业应当协助商品房购买人办理不动产权证书转移登记手续，提供必要的证明文件，不得借机收取中介服务费用。
鼓励商品房交付时同步交付房屋不动产权登记证。
日数余量 · 「自商品房交付使用之日起九十日内」
-/
def check_d7887108c40f_34 := remaining .day 90
theorem rule_d7887108c40f_34 (used : Nat) :
    (∃ r : Int, check_d7887108c40f_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d7887108c40f_34 .day 89, check_d7887108c40f_34 .day 90, check_d7887108c40f_34 .day 91, check_d7887108c40f_34 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第三十六条　房地产开发企业有下列行为之一的，由住房和城乡建设主管部门或者房地产开发资质审批部门按照《中华人民共和国行政许可法》等法律、法规规定予以处理，并处1万元以上3万元以下的罚款：
（一）隐瞒真实情况、弄虚作假骗取资质证书的；
（二）涂改、出租、出借、转让、出卖资质证书的。
任一情形 · 「房地产开发企业有下列行为之一的，由住房和城乡建设主管部门或者房地产开发资质审批部门按照《中华人民共和国行政许可法》等法律、法规规定予以处理，并处1万元以上3万元以下的罚款：」
-/
def check_d7887108c40f_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d7887108c40f_36 (x1 x2 : Bool) :
    check_d7887108c40f_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d7887108c40f_36]
example : (check_d7887108c40f_36 false false, check_d7887108c40f_36 false true, check_d7887108c40f_36 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第三十七条　房地产开发企业在商品住宅销售中不按规定发放《住宅质量保证书》或者《住宅使用说明书》的，由旗县级以上人民政府住房和城乡建设主管部门责令限期改正，给予警告，并处1万元以上2万元以下的罚款。
罚款区间 · 「1万元以上2万元以下的罚款」
-/
def check_d7887108c40f_37 := inBand 1000000 2000000
theorem rule_d7887108c40f_37 (fen : Nat) :
    check_d7887108c40f_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_d7887108c40f_37 999999, check_d7887108c40f_37 1000000, check_d7887108c40f_37 2000000, check_d7887108c40f_37 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第十六条　从事供热经营活动的供热单位，应当依法取得供热经营许可证，取得供热经营许可证应当符合下列条件：
（一）有稳定的热源；
（二）有与供热规模相适应且符合国家标准的供热设施；
（三）有与供热规模相适应的资金；
（四）有固定的、符合安全条件的经营场所；
（五）有与供热规模相适应的专业技术人员；
（六）有与供热规模相适应的维护检修队伍及设备；
（七）有可行的经营方案、完善的管理制度和服务规范；
（八）法律、法规规定的其他条件。
全部条件 · 「从事供热经营活动的供热单位，应当依法取得供热经营许可证，取得供热经营许可证应当符合下列条件：」
-/
def check_bf8296c44935_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_bf8296c44935_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_bf8296c44935_16 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_bf8296c44935_16, and_assoc]
example : (check_bf8296c44935_16 true true true true true true true true, check_bf8296c44935_16 true true true true true true true false, check_bf8296c44935_16 false true true true true true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第十八条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向所在地旗县级以上人民政府供热行政主管部门提出申请，并对供热范围内的热用户用热作出妥善安排。供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当收回供热经营许可证；不准予停业或者歇业的，应当书面说明理由。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_bf8296c44935_18 := remaining .day 20
theorem rule_bf8296c44935_18 (used : Nat) :
    (∃ r : Int, check_bf8296c44935_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bf8296c44935_18 .day 19, check_bf8296c44935_18 .day 20, check_bf8296c44935_18 .day 21, check_bf8296c44935_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第三十四条　热用户需要停止用热的，应当在供热期开始三十日前向供热单位提出申请，并办理相关手续。
供热单位应当在接到申请后十日内给予书面答复；对不同意停止供热的，应当说明理由。
停止用热期限由供用热双方约定。停止用热后，在约定期限内热用户不得擅自恢复用热。
停止用热的热用户应当向供热单位交纳基本热费。
日数余量 · 「十日内」
-/
def check_bf8296c44935_34 := remaining .day 10
theorem rule_bf8296c44935_34 (used : Nat) :
    (∃ r : Int, check_bf8296c44935_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bf8296c44935_34 .day 9, check_bf8296c44935_34 .day 10, check_bf8296c44935_34 .day 11, check_bf8296c44935_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第三十六条　有下列情形之一的，不得停止用热：
（一）在新建建筑交付使用后第一个供热期内的；
（二）停止用热可能危害共用设施安全运行的；
（三）停止用热可能影响相邻热用户正常用热的。
任一情形 · 「有下列情形之一的，不得停止用热：」
-/
def check_bf8296c44935_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf8296c44935_36 (x1 x2 x3 : Bool) :
    check_bf8296c44935_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf8296c44935_36, and_assoc]
example : (check_bf8296c44935_36 false false false, check_bf8296c44935_36 false false true, check_bf8296c44935_36 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十一条　违反本条例规定，未取得供热经营许可证从事供热经营活动的，由供热行政主管部门责令停止违法行为，限期改正，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_bf8296c44935_51 := inBand 1000000 5000000
theorem rule_bf8296c44935_51 (fen : Nat) :
    check_bf8296c44935_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bf8296c44935_51 999999, check_bf8296c44935_51 1000000, check_bf8296c44935_51 5000000, check_bf8296c44935_51 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十二条　违反本条例规定，热源单位或者供热单位有下列行为之一的，由供热行政主管部门责令停止违法行为，限期改正，处5万元以上10万元以下的罚款；造成热用户损失的，依法承担赔偿责任：
（一）未经批准擅自停业或者歇业的；
（二）擅自停止供热的；
（三）未按照规定退还热用户热费的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_bf8296c44935_52 := inBand 5000000 10000000
theorem rule_bf8296c44935_52 (fen : Nat) :
    check_bf8296c44935_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf8296c44935_52 4999999, check_bf8296c44935_52 5000000, check_bf8296c44935_52 10000000, check_bf8296c44935_52 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十三条　违反本条例规定，供热单位发现供热事故或者接到供热事故报告后未立即组织抢险抢修的，由供热行政主管部门责令改正，处5000元以上2万元以下的罚款；造成热用户损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_bf8296c44935_53 := inBand 500000 2000000
theorem rule_bf8296c44935_53 (fen : Nat) :
    check_bf8296c44935_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bf8296c44935_53 499999, check_bf8296c44935_53 500000, check_bf8296c44935_53 2000000, check_bf8296c44935_53 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十五条　违反本条例规定，新建建筑供热系统未安装分户控制装置、温度调控装置和热计量装置的，由供热行政主管部门给予警告，责令限期改正，并处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_bf8296c44935_55 := inBand 500000 3000000
theorem rule_bf8296c44935_55 (fen : Nat) :
    check_bf8296c44935_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_bf8296c44935_55 499999, check_bf8296c44935_55 500000, check_bf8296c44935_55 3000000, check_bf8296c44935_55 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十六条　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志的，由供热行政主管部门责令停止违法行为，限期改正；逾期未改正的，对个人处500元以上5000元以下的罚款，对单位处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_bf8296c44935_56 := inBand 50000 500000
theorem rule_bf8296c44935_56 (fen : Nat) :
    check_bf8296c44935_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bf8296c44935_56 49999, check_bf8296c44935_56 50000, check_bf8296c44935_56 500000, check_bf8296c44935_56 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十七条　违反本条例规定，建设工程施工可能影响供热设施安全，施工单位未采取相应安全保护措施的，由供热行政主管部门责令限期改正，对施工单位处5000元以上1万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_bf8296c44935_57 := inBand 500000 1000000
theorem rule_bf8296c44935_57 (fen : Nat) :
    check_bf8296c44935_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bf8296c44935_57 499999, check_bf8296c44935_57 500000, check_bf8296c44935_57 1000000, check_bf8296c44935_57 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第五十条　有下列情形之一的，有关单位或者个人可以依法申请行政复议或者提起行政诉讼：
（一）用人单位认为医疗保险经办机构有不依法办理基本医疗保险登记、核定基本医疗保险费等行为的；
（二）参保人员或者其近亲属认为医疗保险经办机构有不依法办理基本医疗保险登记、核定基本医疗保险费、支付基本医疗保险待遇、办理基本医疗保险转移接续或者其他侵害基本医疗保险权益行为的；
（三）签订服务协议的定点医疗机构、定点零售药店认为医疗保险经办机构未履行有关协议或者规定的。
任一情形 · 「有下列情形之一的，有关单位或者个人可以依法申请行政复议或者提起行政诉讼：」
-/
def check_0900a18a86fb_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0900a18a86fb_50 (x1 x2 x3 : Bool) :
    check_0900a18a86fb_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0900a18a86fb_50, and_assoc]
example : (check_0900a18a86fb_50 false false false, check_0900a18a86fb_50 false false true, check_0900a18a86fb_50 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第五十五条　用人单位未为其职工参加职工基本医疗保险的，由医疗保险行政部门责令限期参保；逾期不参保的，对用人单位处应缴基本医疗保险保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处500元以上3000元以下的罚款。
罚款区间 · 「500元以上3000元以下的罚款」
-/
def check_0900a18a86fb_55 := inBand 50000 300000
theorem rule_0900a18a86fb_55 (fen : Nat) :
    check_0900a18a86fb_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_0900a18a86fb_55 49999, check_0900a18a86fb_55 50000, check_0900a18a86fb_55 300000, check_0900a18a86fb_55 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第四十条　因抢险救灾或者处置突发事件确需移植、砍伐城镇树木或者临时占用绿地的，可以先行移植、砍伐或者临时占用，并及时告知城镇绿化主管部门和树木管理单位或者绿地管理单位。在险情排除后五个工作日内，应当补办相关审批手续。
因抢险救灾或者处置突发事件等紧急情况移植、砍伐树木，造成公民、法人和其他组织财产损失的，应当按照国家有关规定给予补偿。
工作日数余量 · 「五个工作日内」
-/
def check_06852a159302_40 := remaining .workday 5
theorem rule_06852a159302_40 (used : Nat) :
    (∃ r : Int, check_06852a159302_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_06852a159302_40 .workday 4, check_06852a159302_40 .workday 5, check_06852a159302_40 .workday 6, check_06852a159302_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第四十五条　禁止下列损坏绿地及绿化设施的行为：
（一）损毁草坪树篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果；
（二）在绿地内非停车区域停车；
（三）在绿地内种植农作物、放养家禽家畜；
（四）在绿地内取土、用火、填埋物品、堆放杂物；
（五）擅自在绿地内搭建建筑物或者构筑物；
（六）在树木旁、树穴内或者绿地内倾倒、排放垃圾、渣土、水泥、沥青、污水、污油、含有融雪剂的残雪等影响植物生长的物质；
（七）损坏滴灌、微灌等绿化设施和坐凳、雕塑、护栏等绿化附属设施；
（八）未按照有关技术规范和标准截除树木主干、去除树冠；
（九）其他损坏绿地及绿化设施的行为。
禁止行为 · 「禁止下列损坏绿地及绿化设施的行为：」
-/
def check_06852a159302_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_06852a159302_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_06852a159302_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_06852a159302_45, and_assoc]
example : (check_06852a159302_45 false false false false false false false false false, check_06852a159302_45 false false false false false false false false true, check_06852a159302_45 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十二条　违反本条例规定，擅自占用城镇绿地或者经批准临时占用绿地逾期不归还的，责令限期退还、恢复原状，可以按照所占绿地面积处每平方米300元以上3000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_06852a159302_52 := inBand 30000 300000
theorem rule_06852a159302_52 (fen : Nat) :
    check_06852a159302_52 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_06852a159302_52 29999, check_06852a159302_52 30000, check_06852a159302_52 300000, check_06852a159302_52 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十五条　违反本条例规定，有下列行为之一的，责令停止侵害，可以按照下列规定处以罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）损毁草坪树篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果的，处200元以上500元以下罚款；
（二）在绿地内非停车区域停车的，处200元以上500元以下罚款；
（三）在绿地内种植农作物、放养家禽家畜的，处500元以上1000元以下罚款；
（四）在绿地内取土、用火、填埋物品、堆放杂物的，处1000元以上5000元以下罚款；
（五）擅自在绿地内搭建建筑物或者构筑物的，处1000元以上5000元以下罚款；
（六）在树木旁、树穴内或者绿地内倾倒污水、含有融雪剂的残雪等影响植物生长的物质，处1000元以上5000元以下罚款；造成树木死亡的，处树木价值五倍以上十倍以下罚款；
（七）损坏绿化设施及绿化附属设施的，处设施价值一倍以上三倍以下罚款；
（八）未按照有关技术规范和标准截除树木主干、去除树冠造成树木树形严重受损的，处树木价值一倍以上五倍以下罚款；造成树木死亡的，处树木价值五倍以上十倍以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_06852a159302_55 := inBand 50000 100000
theorem rule_06852a159302_55 (fen : Nat) :
    check_06852a159302_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_06852a159302_55 49999, check_06852a159302_55 50000, check_06852a159302_55 100000, check_06852a159302_55 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_06852a159302_59 := reached 20240501
theorem rule_06852a159302_59 (d : Nat) (h : check_06852a159302_59 d) (later : Nat) (le : d ≤ later) :
    check_06852a159302_59 later := reached_later h le
example : ¬ check_06852a159302_59 20240430 ∧ check_06852a159302_59 20240501 := by
  unfold check_06852a159302_59 reached
  decide

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文
第四十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2c16d4a8301a_49 := reached 20240101
theorem rule_2c16d4a8301a_49 (d : Nat) (h : check_2c16d4a8301a_49 d) (later : Nat) (le : d ≤ later) :
    check_2c16d4a8301a_49 later := reached_later h le
example : ¬ check_2c16d4a8301a_49 20231231 ∧ check_2c16d4a8301a_49 20240101 := by
  unfold check_2c16d4a8301a_49 reached
  decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第十三条　生产经营单位负责人及相关管理人员应当履行有关法律、法规规定的安全生产职责，不得有下列行为：
（一）指挥、强令或者放任从业人员违章、冒险作业；
（二）超过核定的生产能力、生产强度或者生产定员组织生产；
（三）违反操作规程、生产工艺、技术标准、专项安全方案或者安全管理规定组织作业；
（四）对非本单位原因造成的重大事故隐患，未向负有安全生产监督管理职责的部门报告。
禁止行为 · 「生产经营单位负责人及相关管理人员应当履行有关法律、法规规定的安全生产职责，不得有下列行为：」
-/
def check_fafc701849f9_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fafc701849f9_13 (x1 x2 x3 x4 : Bool) :
    check_fafc701849f9_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fafc701849f9_13, and_assoc]
example : (check_fafc701849f9_13 false false false false, check_fafc701849f9_13 false false false true, check_fafc701849f9_13 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第三十条　有下列情形之一的，生产经营单位应当按照有关法律、法规和标准，及时进行专项生产安全事故隐患排查：
（一）发生重大自然灾害或者极端天气的；
（二）本单位发生生产安全事故的；
（三）本单位组织机构进行调整、相关方进驻或者撤出本单位致使安全生产条件发生变化的；
（四）本单位作业条件、设施设备、工艺技术发生改变的；
（五）重大危险源风险等级发生改变的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，生产经营单位应当按照有关法律、法规和标准，及时进行专项生产安全事故隐患排查：」
-/
def check_fafc701849f9_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fafc701849f9_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fafc701849f9_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fafc701849f9_30, and_assoc]
example : (check_fafc701849f9_30 false false false false false false, check_fafc701849f9_30 false false false false false true, check_fafc701849f9_30 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第五十一条　负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员的安全生产违法行为信息；对违法行为情节严重的生产经营单位及其有关从业人员，应当及时向社会公告，并通报行业主管部门、投资主管部门、自然资源主管部门、生态环境主管部门、证券监督管理机构以及有关金融机构。
有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员依法采取加大执法检查频次、暂停项目审批、上调有关保险费率、行业或者职业禁入等联合惩戒措施，并向社会公示。
负有安全生产监督管理职责的部门应当加强对生产经营单位行政处罚信息的及时归集、共享、应用和公开，对生产经营单位作出处罚决定后七个工作日内在监督管理部门公示系统予以公开曝光，强化对违法失信生产经营单位及其有关从业人员的社会监督，提高全社会安全生产诚信水平。
工作日数余量 · 「七个工作日内」
-/
def check_fafc701849f9_51 := remaining .workday 7
theorem rule_fafc701849f9_51 (used : Nat) :
    (∃ r : Int, check_fafc701849f9_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_fafc701849f9_51 .workday 6, check_fafc701849f9_51 .workday 7, check_fafc701849f9_51 .workday 8, check_fafc701849f9_51 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第六十三条　生产经营单位负责人及相关管理人员违反本条例第十三条规定的，责令限期改正，处2万元以上5万元以下的罚款；逾期未改正的，处5万元以上10万元以下的罚款，责令生产经营单位停产停业整顿。
生产经营单位的主要负责人未履行法定安全生产管理职责，导致发生生产安全事故的，给予撤职处分；构成犯罪的，依法追究刑事责任。
生产经营单位的主要负责人依照前款规定受到刑事处罚或者撤职处分的，自刑罚执行完毕或者受撤职处分之日起，五年内不得担任任何生产经营单位的主要负责人；对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_fafc701849f9_63 := inBand 2000000 5000000
theorem rule_fafc701849f9_63 (fen : Nat) :
    check_fafc701849f9_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fafc701849f9_63 1999999, check_fafc701849f9_63 2000000, check_fafc701849f9_63 5000000, check_fafc701849f9_63 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第六十四条　生产经营单位违反本条例规定，有下列情形之一的，责令限期改正，可以处5万元以下的罚款；逾期未改正的，责令停产停业整顿，并处5万元以上10万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处1万元以上2万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未建立实施安全生产管理制度的；
（二）未开展安全生产标准化建设的；
（三）生产区域、生活区域、储存区域之间的安全距离以及与周边防护安全距离不符合国家标准或者行业标准的；
（四）未进行风险分析与防控的；
（五）属于国家规定的高危行业、领域的生产经营单位未按照规定执行单位负责人现场带班制度的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_fafc701849f9_64 := inBand 5000000 10000000
theorem rule_fafc701849f9_64 (fen : Nat) :
    check_fafc701849f9_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fafc701849f9_64 4999999, check_fafc701849f9_64 5000000, check_fafc701849f9_64 10000000, check_fafc701849f9_64 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第九条　宗教团体的成立、变更和注销，应当由申请人向当地宗教事务部门提出申请，宗教事务部门应当自受理申请之日起三十日内提出审查意见。宗教事务部门审查同意的，申请人应当按照国家社会团体管理的相关规定，到同级民政部门办理登记。
宗教团体章程应当符合国家社会团体管理的有关规定。
宗教团体按照章程开展活动，受法律保护。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_2e018201071f_9 := remaining .day 30
theorem rule_2e018201071f_9 (used : Nat) :
    (∃ r : Int, check_2e018201071f_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e018201071f_9 .day 29, check_2e018201071f_9 .day 30, check_2e018201071f_9 .day 31, check_2e018201071f_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第十七条　宗教院校聘用外籍专业人员，应当向自治区宗教团体提出申请和聘用计划。自治区宗教团体对申请和聘用计划提出意见后，报自治区人民政府宗教事务部门审核；自治区人民政府宗教事务部门应当在二十日内出具审核意见，报经国务院宗教事务部门审核同意后，由宗教院校到自治区外国人工作管理部门办理相关手续。
日数余量 · 「二十日内」
-/
def check_2e018201071f_17 := remaining .day 20
theorem rule_2e018201071f_17 (used : Nat) :
    (∃ r : Int, check_2e018201071f_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2e018201071f_17 .day 19, check_2e018201071f_17 .day 20, check_2e018201071f_17 .day 21, check_2e018201071f_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第十八条　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）开展学习时间在三个月以上的宗教教职人员宗教教育培训，应当报盟行政公署、设区的市以上人民政府宗教事务部门审批。
盟行政公署、设区的市人民政府宗教事务部门应当自收到申请之日起二十日内，作出批准或者不予批准的决定。作出批准决定的，应当自批准之日起十日内报自治区人民政府宗教事务部门备案。
宗教团体和寺观教堂开展学习时间不满三个月的宗教教职人员宗教教育培训，应当报旗县级以上人民政府宗教事务部门备案。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_2e018201071f_18 := remaining .day 20
theorem rule_2e018201071f_18 (used : Nat) :
    (∃ r : Int, check_2e018201071f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2e018201071f_18 .day 19, check_2e018201071f_18 .day 20, check_2e018201071f_18 .day 21, check_2e018201071f_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第二十二条　旗县级人民政府宗教事务部门收到筹备设立宗教活动场所的申请后，应当征求拟设立的宗教活动场所所在地苏木乡镇人民政府、街道办事处和同级自然资源等有关部门的意见，并于三十日内提出审核意见，报所在盟行政公署、设区的市人民政府宗教事务部门。
盟行政公署、设区的市人民政府宗教事务部门应当自收到申请之日起三十日内，对申请设立其他固定宗教活动处所的，作出批准或者不予批准的决定，作出批准决定的，报自治区人民政府宗教事务部门备案；对申请设立寺观教堂的，提出审核意见，报自治区人民政府宗教事务部门审批。
自治区人民政府宗教事务部门应当自收到盟行政公署、设区的市人民政府宗教事务部门报送的材料之日起三十日内，作出批准或者不予批准的决定。
宗教活动场所的设立申请获批准后，方可办理该宗教活动场所的筹建事项。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_2e018201071f_22 := remaining .day 30
theorem rule_2e018201071f_22 (used : Nat) :
    (∃ r : Int, check_2e018201071f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e018201071f_22 .day 29, check_2e018201071f_22 .day 30, check_2e018201071f_22 .day 31, check_2e018201071f_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第二十五条　宗教活动场所建设完工并竣工验收备案后，应当按照国家有关规定向所在地的旗县级人民政府宗教事务部门申请登记。未履行登记手续的，不得开展宗教活动。申请登记宗教活动场所，应填写《宗教活动场所登记申请表》，同时提交下列材料：
（一）民主协商成立管理组织的情况说明；
（二）管理组织成员的户籍和居民身份证明；
（三）主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员的户籍、居民身份和教职身份证明；
（四）有关规章制度文本；
（五）场所房屋等建筑物的有关证明；
（六）合法的经济来源的情况说明。
旗县级人民政府宗教事务部门应当自收到申请之日起三十日内完成审核，对符合条件的予以登记，发给《宗教活动场所登记证》。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_2e018201071f_25 := remaining .day 30
theorem rule_2e018201071f_25 (used : Nat) :
    (∃ r : Int, check_2e018201071f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e018201071f_25 .day 29, check_2e018201071f_25 .day 30, check_2e018201071f_25 .day 31, check_2e018201071f_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第二十八条　宗教团体、寺观教堂拟在寺观教堂内修建单体造像高度（含基座）或者长度超过10米，或者群体造像数量超过10尊，并从外部能明显看到的大型露天宗教造像，应当由自治区宗教团体向自治区人民政府宗教事务部门提出申请。
自治区人民政府宗教事务部门应当自收到申请之日起三十日内提出意见，报国务院宗教事务部门审批。
宗教团体、寺观教堂未经批准不得擅自修建大型露天宗教造像。
宗教团体、寺观教堂以外的组织以及个人不得修建大型露天宗教造像。
禁止在寺观教堂外修建大型露天宗教造像。
日数余量 · 「自治区人民政府宗教事务部门应当自收到申请之日起三十日内」
-/
def check_2e018201071f_28 := remaining .day 30
theorem rule_2e018201071f_28 (used : Nat) :
    (∃ r : Int, check_2e018201071f_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e018201071f_28 .day 29, check_2e018201071f_28 .day 30, check_2e018201071f_28 .day 31, check_2e018201071f_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第三十七条　宗教教职人员有下列情形之一的，原认定的宗教团体应当到备案的宗教事务部门办理注销备案手续，收回或者吊销其宗教教职人员证书，并予以公告：
（一）违反法律、法规、规章和教义教规，被取消宗教教职人员身份的；
（二）自愿放弃宗教教职人员身份的；
（三）因其他原因丧失宗教教职人员身份的。
任一情形 · 「宗教教职人员有下列情形之一的，原认定的宗教团体应当到备案的宗教事务部门办理注销备案手续，收回或者吊销其宗教教职人员证书，并予以公告：」
-/
def check_2e018201071f_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2e018201071f_37 (x1 x2 x3 : Bool) :
    check_2e018201071f_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2e018201071f_37, and_assoc]
example : (check_2e018201071f_37 false false false, check_2e018201071f_37 false false true, check_2e018201071f_37 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第四十二条　跨地区举行宗教活动，应当履行审批手续。
跨旗县级行政区域举行宗教活动，应当由宗教团体、寺观教堂在拟举行日的三十日前提出申请，由举办地旗县级人民政府宗教事务部门报盟行政公署、设区的市人民政府宗教事务部门审批。
跨盟市举行宗教活动，应当由宗教团体、寺观教堂在拟举行日的三十日前提出申请，由举办地旗县级人民政府宗教事务部门逐级报自治区人民政府宗教事务部门审批。
各级人民政府宗教事务部门应当自收到申请之日起十日内，作出批准或者不予批准的决定。
经批准的宗教活动，主办的宗教团体、寺观教堂应当按照批准通知书载明的要求依照宗教仪轨进行，并制定活动应急预案，采取有效措施防止意外事故的发生，保证活动安全、有序进行。
跨地区宗教活动举办地的旗县级人民政府有关部门、苏木乡镇人民政府、街道办事处应当依据各自职责实施必要的管理和指导。
日数余量 · 「自收到申请之日起十日内」
-/
def check_2e018201071f_42 := remaining .day 10
theorem rule_2e018201071f_42 (used : Nat) :
    (∃ r : Int, check_2e018201071f_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2e018201071f_42 .day 9, check_2e018201071f_42 .day 10, check_2e018201071f_42 .day 11, check_2e018201071f_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文
第六十二条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_fdeaff023468_62 := reached 20260501
theorem rule_fdeaff023468_62 (d : Nat) (h : check_fdeaff023468_62 d) (later : Nat) (le : d ≤ later) :
    check_fdeaff023468_62 later := reached_later h le
example : ¬ check_fdeaff023468_62 20260430 ∧ check_fdeaff023468_62 20260501 := by
  unfold check_fdeaff023468_62 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文
第五十四条　本办法自2025年11月1日起施行。
施行日 · 「本办法自2025年11月1日起施行。」
-/
def check_35eaa63dfc74_54 := reached 20251101
theorem rule_35eaa63dfc74_54 (d : Nat) (h : check_35eaa63dfc74_54 d) (later : Nat) (le : d ≤ later) :
    check_35eaa63dfc74_54 later := reached_later h le
example : ¬ check_35eaa63dfc74_54 20251031 ∧ check_35eaa63dfc74_54 20251101 := by
  unfold check_35eaa63dfc74_54 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第二十四条　以家庭承包方式承包农村牧区土地，承包方可以自主决定依法采取出租（转包）、入股或者其他方式流转土地经营权，当事人双方依法签订书面土地流转合同，并自合同签订之日起三十日内向发包方备案。承包方流转土地经营权的，其与发包方的承包关系不变。经承包方书面同意，并向本集体经济组织备案，受让方可以再流转土地经营权。土地经营权流转期限为五年以上的，当事人可以向登记机构申请登记。未经登记，不得对抗善意第三人。
通过招标、拍卖、公开协商等方式承包农村土地，承包方经依法登记取得权属证书的，可以依法采取出租、入股、抵押或者其他方式流转土地经营权。
任何组织和个人不得强迫或者阻碍承包方依法进行土地经营权流转。
土地经营权流转不得改变土地集体所有性质、不得改变土地农业用途、不得破坏农业综合生产能力和农业生态环境、不得损害农牧民土地承包权益、不得弃耕抛荒耕地。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_b4e427d19eb2_24 := remaining .day 30
theorem rule_b4e427d19eb2_24 (used : Nat) :
    (∃ r : Int, check_b4e427d19eb2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4e427d19eb2_24 .day 29, check_b4e427d19eb2_24 .day 30, check_b4e427d19eb2_24 .day 31, check_b4e427d19eb2_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第三十二条　有下列情形之一的，应当变更土地承包合同和土地承包经营权证：
(一)依法征收、征用致使承包方部分承包地丧失的；
(二)经依法批准对承包地进行调整致使承包地位置、面积发生变动的；
(三)承包方自愿交回部分承包地的；
(四)国家法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当变更土地承包合同和土地承包经营权证：」
-/
def check_b4e427d19eb2_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b4e427d19eb2_32 (x1 x2 x3 x4 : Bool) :
    check_b4e427d19eb2_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b4e427d19eb2_32, and_assoc]
example : (check_b4e427d19eb2_32 false false false false, check_b4e427d19eb2_32 false false false true, check_b4e427d19eb2_32 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第四十条　土地经营权人擅自改变土地的农业用途、弃耕抛荒连续两年以上、给土地造成严重损害或者严重破坏土地生态环境，发包方可以催告承包方解除土地经营权流转合同。承包方自收到催告后十五日内未解除的，发包方有权要求终止土地经营权流转合同。土地经营权人对土地和土地生态环境造成的损害应当予以赔偿。
日数余量 · 「十五日内」
-/
def check_b4e427d19eb2_40 := remaining .day 15
theorem rule_b4e427d19eb2_40 (used : Nat) :
    (∃ r : Int, check_b4e427d19eb2_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b4e427d19eb2_40 .day 14, check_b4e427d19eb2_40 .day 15, check_b4e427d19eb2_40 .day 16, check_b4e427d19eb2_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第三十一条　违反本办法第二十三条规定，二手机动车交易经营者、服务提供者未对交易双方当事人身份进行查验并如实登记交易信息，或者对身份不明、拒绝身份查验的交易双方当事人提供服务的，由旗县级以上人民政府有关主管部门责令改正；拒不改正的，处2万元以上20万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处5000元以上5万元以下罚款。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_54f2369f4c56_31 := inBand 2000000 20000000
theorem rule_54f2369f4c56_31 (fen : Nat) :
    check_54f2369f4c56_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_54f2369f4c56_31 1999999, check_54f2369f4c56_31 2000000, check_54f2369f4c56_31 20000000, check_54f2369f4c56_31 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第三十四条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_54f2369f4c56_34 := reached 20260901
theorem rule_54f2369f4c56_34 (d : Nat) (h : check_54f2369f4c56_34 d) (later : Nat) (le : d ≤ later) :
    check_54f2369f4c56_34 later := reached_later h le
example : ¬ check_54f2369f4c56_34 20260831 ∧ check_54f2369f4c56_34 20260901 := by
  unfold check_54f2369f4c56_34 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第三十二条　在征地补偿安置方案公告期内，过半数被征地的嘎查村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，旗县级以上人民政府应当在公告期满后十五日内组织听证。
虽未过半数但有部分被征地的嘎查村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定，旗县级以上人民政府认为确有必要的，可以组织召开听证会。
日数余量 · 「十五日内」
-/
def check_6e04ed47fe64_32 := remaining .day 15
theorem rule_6e04ed47fe64_32 (used : Nat) :
    (∃ r : Int, check_6e04ed47fe64_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6e04ed47fe64_32 .day 14, check_6e04ed47fe64_32 .day 15, check_6e04ed47fe64_32 .day 16, check_6e04ed47fe64_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第五十六条　有下列情形之一的，农村牧区农牧民申请宅基地不予批准：
（一）宅基地选址不符合嘎查村庄规划的；
（二）占用永久基本农田的；
（三）将原有农村牧区住宅出卖、出租、赠与或者改作生产经营用途，再申请宅基地的；
（四）申请另址新建住房，未签订退出原有宅基地协议的；
（五）结婚后单独立户男女一方已有宅基地的；
（六）在地质灾害易发区选址建房可能引发地质灾害的；
（七）法律、法规规定不予批准的其他情形。
任一情形 · 「有下列情形之一的，农村牧区农牧民申请宅基地不予批准：」
-/
def check_6e04ed47fe64_56 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6e04ed47fe64_56 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6e04ed47fe64_56 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6e04ed47fe64_56, and_assoc]
example : (check_6e04ed47fe64_56 false false false false false false false, check_6e04ed47fe64_56 false false false false false false true, check_6e04ed47fe64_56 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第七十三条　依法没收非法转让或者非法占用土地上新建的建筑物和其他设施，由作出行政处罚决定的机关在行政处罚决定生效之日起九十日内，移交不动产所在地旗县级以上人民政府或者其指定的财政、国有资产管理等部门依法管理和处置。具体管理处置规定由盟行政公署、设区的市人民政府结合当地实际情况制定。
日数余量 · 「九十日内」
-/
def check_6e04ed47fe64_73 := remaining .day 90
theorem rule_6e04ed47fe64_73 (used : Nat) :
    (∃ r : Int, check_6e04ed47fe64_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6e04ed47fe64_73 .day 89, check_6e04ed47fe64_73 .day 90, check_6e04ed47fe64_73 .day 91, check_6e04ed47fe64_73 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第七十四条　各级人民政府及有关部门工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：
（一）违反法定权限、条件和程序批准或者修改国土空间规划的；
（二）违反法定权限、条件和程序批准农用地转用、土地征收的；
（三）违反法定权限、条件和程序批准使用国有建设用地、农村牧区集体建设用地的；
（四）违法减免耕地开垦费、被征地农牧民社会保障费、土地复垦费、土地有偿使用费等费用的；
（五）拒绝、阻碍自然资源督察或者未依法全面履行土地监督检查职责、对发现的违反土地管理法律、法规行为不依法查处的；
（六）因故意或者重大过失造成土地闲置的；
（七）贪污、截留或者挪用与土地资源保护、开发、利用和土地征收有关费用的；
（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「各级人民政府及有关部门工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_6e04ed47fe64_74 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6e04ed47fe64_74 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6e04ed47fe64_74 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6e04ed47fe64_74, and_assoc]
example : (check_6e04ed47fe64_74 false false false false false false false false, check_6e04ed47fe64_74 false false false false false false false true, check_6e04ed47fe64_74 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文
第二十条　妇女的人身自由不受侵犯。禁止实施下列行为：
（一）非法拘禁和以其他非法手段剥夺或者限制妇女的人身自由；
（二）非法搜查妇女的身体；
（三）其他侵害妇女人身自由的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_f4b089e6a679_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f4b089e6a679_20 (x1 x2 x3 : Bool) :
    check_f4b089e6a679_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f4b089e6a679_20, and_assoc]
example : (check_f4b089e6a679_20 false false false, check_f4b089e6a679_20 false false true, check_f4b089e6a679_20 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文
第二十一条　妇女的生命权、身体权、健康权不受侵犯。禁止实施下列行为：
（一）虐待、遗弃、残害、买卖妇女；
（二）进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠；
（三）非法实施人类辅助生殖技术，侵害妇女身体权、健康权；
（四）其他侵害妇女生命权、身体权、健康权的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_f4b089e6a679_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f4b089e6a679_21 (x1 x2 x3 x4 : Bool) :
    check_f4b089e6a679_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f4b089e6a679_21, and_assoc]
example : (check_f4b089e6a679_21 false false false false, check_f4b089e6a679_21 false false false true, check_f4b089e6a679_21 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文
第七十条　本办法自2024年10月1日起施行。
施行日 · 「本办法自2024年10月1日起施行。」
-/
def check_f4b089e6a679_70 := reached 20241001
theorem rule_f4b089e6a679_70 (d : Nat) (h : check_f4b089e6a679_70 d) (later : Nat) (le : d ≤ later) :
    check_f4b089e6a679_70 later := reached_later h le
example : ¬ check_f4b089e6a679_70 20240930 ∧ check_f4b089e6a679_70 20241001 := by
  unfold check_f4b089e6a679_70 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文
第五十条　本办法自2024年9月1日起施行。
施行日 · 「本办法自2024年9月1日起施行。」
-/
def check_f543a1a9dfc6_50 := reached 20240901
theorem rule_f543a1a9dfc6_50 (d : Nat) (h : check_f543a1a9dfc6_50 d) (later : Nat) (le : d ≤ later) :
    check_f543a1a9dfc6_50 later := reached_later h le
example : ¬ check_f543a1a9dfc6_50 20240831 ∧ check_f543a1a9dfc6_50 20240901 := by
  unfold check_f543a1a9dfc6_50 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第二十二条　嘎查村民委员会成员候选人应当具备下列条件：
（一）遵纪守法，品行良好，能够维护嘎查村民的合法权益和民族团结；
（二）办事公道，廉洁奉公，群众拥护，热心为嘎查村民服务；
（三）有一定文化水平和工作能力，愿意带领群众共同致富；
（四）嘎查村民会议根据本嘎查村实际情况和村民意愿，在换届选举方案中规定的其他条件。
全部条件 · 「嘎查村民委员会成员候选人应当具备下列条件：」
-/
def check_701d4899eb57_22 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_701d4899eb57_22 (x1 x2 x3 x4 : Bool) :
    check_701d4899eb57_22 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_701d4899eb57_22, and_assoc]
example : (check_701d4899eb57_22 true true true true, check_701d4899eb57_22 true true true false, check_701d4899eb57_22 false true true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement
