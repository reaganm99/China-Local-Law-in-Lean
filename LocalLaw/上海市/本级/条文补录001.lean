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

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文
第二十九条　在口岸开放范围内，码头、航站楼、车站等作业区的运营单位违反本条例第十三条的规定，未办理对外开通启用手续擅自接靠国际交通运输工具，或者违反本条例第十四条的规定，未办理临时接靠手续擅自接靠国际交通运输工具的，由市口岸服务部门责令改正，没收违法所得，并处二万元以上十万元以下罚款。
在口岸开放范围外，码头、航站楼、车站等作业区的运营单位未办理口岸开放手续，擅自接靠国际交通运输工具的，由市口岸服务部门予以制止，并报国家有关部门处理。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_762eb46939fe_29 := inBand 2000000 10000000
theorem rule_762eb46939fe_29 (fen : Nat) :
    check_762eb46939fe_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_762eb46939fe_29 1999999, check_762eb46939fe_29 2000000, check_762eb46939fe_29 10000000, check_762eb46939fe_29 10000001) =
    (false, true, true, false) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文
第十六条　登记申请有下列情形之一的，不动产登记机构应当作出不予登记的决定，并书面告知申请人：
（一）不动产界址、空间界限、面积等材料与申请登记的不动产状况不一致的；
（二）有关证明材料、文件与申请登记的内容不一致的；
（三）申请登记的事项与不动产登记簿的记载有冲突的；
（四）不动产属于违法建筑的；
（五）对依法查封的不动产，申请抵押、转移登记的；
（六）存在尚未解决的权属争议、申请登记的不动产权利超过规定期限以及法律、行政法规规定不予登记的其他情形。
任一情形 · 「登记申请有下列情形之一的，不动产登记机构应当作出不予登记的决定，并书面告知申请人：」
-/
def check_bf55877ae53a_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bf55877ae53a_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bf55877ae53a_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bf55877ae53a_16, and_assoc]
example : (check_bf55877ae53a_16 false false false false false false, check_bf55877ae53a_16 false false false false false true, check_bf55877ae53a_16 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第十七条　请求市知识产权局处理专利侵权纠纷的，应当符合下列条件：
（一）请求人与专利侵权纠纷有直接的利害关系；
（二）有明确的被请求人，具体的请求事项、事实；
（三）当事人均未向人民法院提起诉讼；
（四）属于市知识产权局管辖范围的受理事项。
全部条件 · 「请求市知识产权局处理专利侵权纠纷的，应当符合下列条件：」
-/
def check_2bfa62861a85_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_2bfa62861a85_17 (x1 x2 x3 x4 : Bool) :
    check_2bfa62861a85_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_2bfa62861a85_17, and_assoc]
example : (check_2bfa62861a85_17 true true true true, check_2bfa62861a85_17 true true true false, check_2bfa62861a85_17 false true true true) =
    (true, false, false) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第二十条　市知识产权局应当自受理专利侵权纠纷后的五日内，将请求书副本发送被请求人。被请求人应当自收到请求书副本后的十五日内提交答辩书和有关证据。
被请求人未提交答辩书和有关证据的，不影响处理程序的进行。
日数余量 · 「十五日内」
-/
def check_2bfa62861a85_20 := remaining .day 15
theorem rule_2bfa62861a85_20 (used : Nat) :
    (∃ r : Int, check_2bfa62861a85_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2bfa62861a85_20 .day 14, check_2bfa62861a85_20 .day 15, check_2bfa62861a85_20 .day 16, check_2bfa62861a85_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第二十九条　违反本条例第十一条第二款规定，由有关行政部门依照法律、法规的规定予以处罚；其中，以出具虚假专利检索报告等方式牟取不正当利益的，由市知识产权局给予警告、没收违法所得，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2bfa62861a85_29 := inBand 100000 1000000
theorem rule_2bfa62861a85_29 (fen : Nat) :
    check_2bfa62861a85_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2bfa62861a85_29 99999, check_2bfa62861a85_29 100000, check_2bfa62861a85_29 1000000, check_2bfa62861a85_29 1000001) =
    (false, true, true, false) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第三十一条　违反本条例第二十五条规定，为假冒他人专利或者冒充专利提供生产经营便利的，由市知识产权局责令改正；拒不改正的，没收违法所得，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2bfa62861a85_31 := inBand 100000 1000000
theorem rule_2bfa62861a85_31 (fen : Nat) :
    check_2bfa62861a85_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2bfa62861a85_31 99999, check_2bfa62861a85_31 100000, check_2bfa62861a85_31 1000000, check_2bfa62861a85_31 1000001) =
    (false, true, true, false) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第三十三条　专利管理部门的工作人员有下列情形之一，尚不构成犯罪的，由其所在单位或者上级主管部门依法给予行政处分，有违法收入的，予以没收：
（一）包庇或者放纵假冒他人专利、冒充专利的单位或者个人的；
（二）向假冒他人专利、冒充专利的单位或者个人通风报信，帮助其逃避查处的；
（三）在专利纠纷调解过程中，偏袒一方，侵害另一方合法权益的；
（四）泄露当事人的商业秘密的；
（五）其他属于滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「专利管理部门的工作人员有下列情形之一，尚不构成犯罪的，由其所在单位或者上级主管部门依法给予行政处分，有违法收入的，予以没收：」
-/
def check_2bfa62861a85_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2bfa62861a85_33 (x1 x2 x3 x4 x5 : Bool) :
    check_2bfa62861a85_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2bfa62861a85_33, and_assoc]
example : (check_2bfa62861a85_33 false false false false false, check_2bfa62861a85_33 false false false false true, check_2bfa62861a85_33 true false false false false) =
    (false, true, true) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第三十四条　任何单位和个人有权举报产品质量问题。有关部门应当为举报人保密。
质量技术监督部门、工商行政管理部门及有关部门应当公布接受产品质量举报的联系方式；对接到的举报信息，应当及时、完整地进行记录并妥善保存。举报事项属于本部门职责的，应当受理，并客观、公正、及时地进行核实、处理、答复；不属于本部门职责的，应当在五个工作日内移交有权处理的部门，并告知举报人。
工作日数余量 · 「五个工作日内」
-/
def check_2515c7d45b79_34 := remaining .workday 5
theorem rule_2515c7d45b79_34 (used : Nat) :
    (∃ r : Int, check_2515c7d45b79_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2515c7d45b79_34 .workday 4, check_2515c7d45b79_34 .workday 5, check_2515c7d45b79_34 .workday 6, check_2515c7d45b79_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第四十五条　检验机构有下列情形之一的，由质量技术监督部门予以处罚： 
（一）违反本条例第二十八条第一款规定，伪造检验数据和检验结论的，责令改正，对单位处五万元以上十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款；有违法所得的，并处没收违法所得；情节严重的，取消其检验资格。
（二）违反本条例第二十八条第二款规定，向社会推荐生产者的产品，以监制和监销等方式参与产品经营活动，或者利用监督抽查、质量监测的检验结果开展产品推荐、评比等活动牟取不正当利益的，责令改正，消除影响，有违法所得的予以没收，可以并处违法所得一倍以下的罚款；情节严重的，取消其检验资格。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2515c7d45b79_45 := inBand 5000000 10000000
theorem rule_2515c7d45b79_45 (fen : Nat) :
    check_2515c7d45b79_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2515c7d45b79_45 4999999, check_2515c7d45b79_45 5000000, check_2515c7d45b79_45 10000000, check_2515c7d45b79_45 10000001) =
    (false, true, true, false) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第四十六条　违反本条例第三十条第一款规定，生产者、销售者未按规定清理、处理不合格产品，或者未向有关部门书面报告的，由质量技术监督部门或者工商行政管理部门按照各自职责范围处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2515c7d45b79_46 := inBand 1000000 5000000
theorem rule_2515c7d45b79_46 (fen : Nat) :
    check_2515c7d45b79_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2515c7d45b79_46 999999, check_2515c7d45b79_46 1000000, check_2515c7d45b79_46 5000000, check_2515c7d45b79_46 5000001) =
    (false, true, true, false) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第四十七条　有本条例所列违法行为，无销售收入、违法所得或者因不如实提供有关资料，致使销售收入、违法所得、货值金额难以确认的，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2515c7d45b79_47 := inBand 1000000 10000000
theorem rule_2515c7d45b79_47 (fen : Nat) :
    check_2515c7d45b79_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2515c7d45b79_47 999999, check_2515c7d45b79_47 1000000, check_2515c7d45b79_47 10000000, check_2515c7d45b79_47 10000001) =
    (false, true, true, false) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文
第四十五条　托育机构违反幼儿养育保育标准和规范的，由教育部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构违反食品安全、药品管理、房屋安全、公共卫生、消防安全等方面管理规定的，由市场监管、药品监管、房屋管理、卫生健康等部门和消防救援机构按照各自职责依法查处。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_638d23623fa4_45 := inBand 500000 5000000
theorem rule_638d23623fa4_45 (fen : Nat) :
    check_638d23623fa4_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_638d23623fa4_45 499999, check_638d23623fa4_45 500000, check_638d23623fa4_45 5000000, check_638d23623fa4_45 5000001) =
    (false, true, true, false) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文
第十二条　代表建议、批评和意见，在市人民代表大会会议期间，由大会秘书处负责受理和交办；在市人民代表大会闭会期间，由市人民代表大会常务委员会代表工作委员会负责受理，并在收到之日起七个工作日内交办。
代表建议、批评和意见，由大会秘书处或者市人民代表大会常务委员会代表工作委员会通过“上海市人大代表建议、批评和意见网上处理系统”交办。
代表对本市行政机关、监察机关、审判机关、检察机关工作提出的建议、批评和意见，分别交市人民政府、市监察委员会、市高级人民法院、市人民检察院办理。市人民政府办公厅负责对行政机关办理的建议、批评和意见进行分办协调。
代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，交市人民代表大会有关专门委员会、市人民代表大会及其常务委员会的办事机构或者工作机构负责办理。
代表对本市其他机关、组织的工作提出的建议、批评和意见，交本市有关机关、组织负责办理。
工作日数余量 · 「七个工作日内」
-/
def check_51bcb0cf8e0a_12 := remaining .workday 7
theorem rule_51bcb0cf8e0a_12 (used : Nat) :
    (∃ r : Int, check_51bcb0cf8e0a_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_51bcb0cf8e0a_12 .workday 6, check_51bcb0cf8e0a_12 .workday 7, check_51bcb0cf8e0a_12 .workday 8, check_51bcb0cf8e0a_12 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文
第十条　市人民代表大会闭会期间提出的代表议案，送交市人民代表大会常务委员会代表工作委员会，做好登记、分类工作，对不符合本规定第五条的代表议案，可以建议代表修改、完善后重新提出，或者改作建议、批评和意见提出。
市人民代表大会常务委员会代表工作委员会在收到代表议案之日起十五日内送市人民代表大会有关专门委员会研究。市人民代表大会专门委员会应当充分听取提出议案的代表的意见，并在收到议案后的三十日内书面提出代表议案处理意见，交市人民代表大会常务委员会代表工作委员会。
市人民代表大会下一次会议举行时，市人民代表大会常务委员会代表工作委员会应当将闭会期间提出的代表议案和市人民代表大会有关专门委员会提出的代表议案处理意见，同时送交大会秘书处，与会议期间提出的代表议案一并处理。
日数余量 · 「十五日内」
-/
def check_8b14ba6289a5_10 := remaining .day 15
theorem rule_8b14ba6289a5_10 (used : Nat) :
    (∃ r : Int, check_8b14ba6289a5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8b14ba6289a5_10 .day 14, check_8b14ba6289a5_10 .day 15, check_8b14ba6289a5_10 .day 16, check_8b14ba6289a5_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第十二条　常委会办公厅自收到备案文件之日起五个工作日内进行审核，对符合法定范围和程序、备案文件齐全、符合格式标准和要求的，予以接收登记后转送法工委；对不符合法定范围和程序、备案文件不齐全或者不符合格式标准和要求的，应当要求报备单位补充或予以退回重新进行报备并说明理由。补充报备材料或重新报送备案，应当自收到通知之日起十个工作日内完成。
法工委对报送备案的文件进行审查研究，根据职责分工送有关委员会审查研究。
常委会工作机构对制定机关报送规范性文件备案工作进行督促检查，并对瞒报、迟报、漏报等情况适时予以通报。
工作日数余量 · 「自收到备案文件之日起五个工作日内」
-/
def check_5b5b877011dc_12 := remaining .workday 5
theorem rule_5b5b877011dc_12 (used : Nat) :
    (∃ r : Int, check_5b5b877011dc_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5b5b877011dc_12 .workday 4, check_5b5b877011dc_12 .workday 5, check_5b5b877011dc_12 .workday 6, check_5b5b877011dc_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第十五条　有关委员会、法工委对报送备案的规范性文件依职权主动进行审查。健全主动审查工作机制和方式，围绕贯彻落实国家和本市重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量。
有关委员会应当自收到分送的报备文件之日起三十日内提出书面审查研究意见，送法工委综合研究；但需要函告制定机关作出说明的除外。
日数余量 · 「自收到分送的报备文件之日起三十日内」
-/
def check_5b5b877011dc_15 := remaining .day 30
theorem rule_5b5b877011dc_15 (used : Nat) :
    (∃ r : Int, check_5b5b877011dc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5b5b877011dc_15 .day 29, check_5b5b877011dc_15 .day 30, check_5b5b877011dc_15 .day 31, check_5b5b877011dc_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第十八条　经初步研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的规范性文件的相关规定已经修改或者废止；
（二）此前已就建议审查的规范性文件的相关规定与制定机关作过沟通，制定机关明确表示同意修改或者废止；
（三）此前对建议审查的规范性文件的同一规定进行过审查，已有审查结论；
（四）建议审查的理由不明确或者明显不成立；
（五）其他不宜启动审查程序的情形。
任一情形 · 「经初步研究，审查建议有下列情形之一的，可以不启动审查程序：」
-/
def check_5b5b877011dc_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b5b877011dc_18 (x1 x2 x3 x4 x5 : Bool) :
    check_5b5b877011dc_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b5b877011dc_18, and_assoc]
example : (check_5b5b877011dc_18 false false false false false, check_5b5b877011dc_18 false false false false true, check_5b5b877011dc_18 true false false false false) =
    (false, true, true) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第三十条　对规范性文件进行审查，发现规范性文件违背法律、法规的规定，有下列情形之一的，应当提出意见：
（一）违反《中华人民共和国立法法》第十一条规定，对只能制定法律的事项作出规定；
（二）超越权限，违法设定公民、法人和其他组织的权利和义务，或者违法设定国家机关的权力和责任；
（三）违法设定行政许可、行政处罚、行政强制，或者对法律、法规设定的行政许可、行政处罚、行政强制违法作出调整和改变；
（四）与法律、法规的规定明显不一致，或者与法律、法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律、法规的规定；
（五）违反授权决定，超出授权范围；
（六）违背法定程序；
（七）其他违背法律、法规规定的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件违背法律、法规的规定，有下列情形之一的，应当提出意见：」
-/
def check_5b5b877011dc_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5b5b877011dc_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5b5b877011dc_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5b5b877011dc_30, and_assoc]
example : (check_5b5b877011dc_30 false false false false false false false, check_5b5b877011dc_30 false false false false false false true, check_5b5b877011dc_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第三十一条　对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）对公民、法人或者其他组织的权利和义务的规定明显不合理；
（三）采取的措施与其目的不符合比例原则；
（四）因现实情况发生重大变化而不宜继续施行；
（五）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_5b5b877011dc_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b5b877011dc_31 (x1 x2 x3 x4 x5 : Bool) :
    check_5b5b877011dc_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b5b877011dc_31, and_assoc]
example : (check_5b5b877011dc_31 false false false false false, check_5b5b877011dc_31 false false false false true, check_5b5b877011dc_31 true false false false false) =
    (false, true, true) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第三十三条　本市推行企业开办全流程“一表申请、一窗领取”。申请人可以通过本市企业登记网上服务平台申办营业执照、印章、发票、基本社会保险等业务。材料齐全、符合法定形式的，政府有关部门应当当场办结；不能当场办结的，应当在一个工作日内办结。
申请企业等经营主体设立、变更登记事项，申请人承诺所提交的章程、协议、决议和任职资格证明等材料真实、合法、有效的，市场监管部门应当对申请材料进行形式审查，对申请材料齐全、符合法定形式的予以确认并当场登记，但法律、法规另有规定的除外。当事人提供虚假材料申请登记的，应当依法承担责任。
企业可以在政务服务大厅开办企业综合窗口一次领取从事一般性经营活动所需的营业执照、印章和发票。
经营主体设立试行名称申报承诺制和企业住所自主申报制，推广实施经营主体设立、变更、注销全程电子化登记。多个经营主体可以根据本市有关规定，使用同一地址作为登记住所。
本市登记的经营主体可以在登记住所以外开展经营活动，无需向市场监管部门申请办理经营主体登记备案手续；法律、行政法规另有规定的，从其规定。企业需要办理增加经营场所备案的，可以向原办理登记的市场监管部门申请办理。
区人民政府或者其有关部门可以结合城乡社区服务体系建设，提供个体工商户登记地，供社区内从事居民服务业的个体工商户登记。
工作日数余量 · 「一个工作日内」
-/
def check_9f983cac7d49_33 := remaining .workday 1
theorem rule_9f983cac7d49_33 (used : Nat) :
    (∃ r : Int, check_9f983cac7d49_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_9f983cac7d49_33 .workday 0, check_9f983cac7d49_33 .workday 1, check_9f983cac7d49_33 .workday 2, check_9f983cac7d49_33 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第四十四条　本市深化人才发展体制机制改革，充分发挥用人主体在培养、引进、用好人才中的作用，营造人才成长发展的良好生态，集聚海内外优秀人才，鼓励科技领军人才创新创业，加快建设成为高水平人才高地。
本市依托市、区两级人才服务中心，提供人才引进、落户、交流、评价、咨询等便利化专业服务。
本市为外籍高层次人才出入境、停居留和工作学习生活提供便利。推进建立移民事务服务中心、上海国际服务门户网站，为常住外国人提供政策咨询、居留旅行、法律援助、语言文化等社会融入服务。推广外国人永久居留身份证的应用。通过“外国人工作、居留单一窗口”办理工作许可和居留许可的，应当在七个工作日内一次办结。
工作日数余量 · 「七个工作日内」
-/
def check_9f983cac7d49_44 := remaining .workday 7
theorem rule_9f983cac7d49_44 (used : Nat) :
    (∃ r : Int, check_9f983cac7d49_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9f983cac7d49_44 .workday 6, check_9f983cac7d49_44 .workday 7, check_9f983cac7d49_44 .workday 8, check_9f983cac7d49_44 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第六十一条　本市加快推进公共法律服务体系建设，整合律师、公证、司法鉴定等公共法律服务资源，以公共法律服务中心、公共法律服务热线等为载体，提升公共法律服务质量和水平。
鼓励律师创新法律服务模式，通过专业化的法律服务，帮助中小企业有效防范法律风险，及时高效地解决各类纠纷。
持续优化公证服务，实现简易公证事项和公证信息查询的“自助办、网上办、一次办”。
鼓励鉴定机构优化鉴定流程，提高鉴定效率。与委托人有约定时限的，在约定的时限内完成鉴定；没有约定的，一般应当在三十个工作日内完成鉴定，但重大复杂或者法律、法规、部门规章有专门规定的除外。
工作日数余量 · 「三十个工作日内」
-/
def check_9f983cac7d49_61 := remaining .workday 30
theorem rule_9f983cac7d49_61 (used : Nat) :
    (∃ r : Int, check_9f983cac7d49_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_9f983cac7d49_61 .workday 29, check_9f983cac7d49_61 .workday 30, check_9f983cac7d49_61 .workday 31, check_9f983cac7d49_61 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第六十九条　本市建立健全公共信用信息修复机制，实施公共信用信息分级分类修复制度，明确失信信息修复的条件、标准、流程等要素，优化“信用中国（上海）”网站与“国家企业信用信息公示系统（上海）”等部门网站以及信用服务机构之间公共信用信息修复结论的共享和互认机制。
符合条件的经营主体可以在行政处罚信息最短公示期届满后，按照规定申请修复，提前终止公示。一般行政处罚信息的最短公示期为三个月；涉及食品、药品、特种设备、安全生产、消防领域的行政处罚信息的最短公示期为一年。按照简易程序作出的行政处罚和仅被处以警告、通报批评处罚的信息不予公示。严重失信主体名单的修复，由认定失信行为的单位依法开展。
失信信息由“信用中国（上海）”等信用平台网站负责修复的，应当在三个工作日内将修复结论共享至有关部门和系统；认定失信行为的单位负责修复的，应当及时将修复结论共享至“信用中国（上海）”等信用平台。各部门应当在申请人的信用信息修复后同步删除相关网站上的公示信息。信用信息修复结果应当及时告知申请人。采集、使用失信信息的信用服务机构应当及时在系统查询界面中删除相关信息。
法律、法规和国家另有规定的，从其规定。
工作日数余量 · 「三个工作日内」
-/
def check_9f983cac7d49_69 := remaining .workday 3
theorem rule_9f983cac7d49_69 (used : Nat) :
    (∃ r : Int, check_9f983cac7d49_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9f983cac7d49_69 .workday 2, check_9f983cac7d49_69 .workday 3, check_9f983cac7d49_69 .workday 4, check_9f983cac7d49_69 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第九条　区房屋行政管理部门负责核定物业管理区域。
建设单位在申请办理住宅建设工程规划许可证的同时，应当向区房屋行政管理部门提出划分物业管理区域的申请，区房屋行政管理部门应当在五日内核定物业管理区域。
建设单位在房屋销售时，应当将区房屋行政管理部门核定的物业管理区域范围，通过合同约定方式向物业买受人明示。
日数余量 · 「五日内」
-/
def check_8951bc663b8b_9 := remaining .day 5
theorem rule_8951bc663b8b_9 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8951bc663b8b_9 .day 4, check_8951bc663b8b_9 .day 5, check_8951bc663b8b_9 .day 6, check_8951bc663b8b_9 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第十四条　物业管理区域符合本规定第十三条第二款所列应当成立业主大会条件之一的，建设单位应当在三十日内向物业所在地的乡、镇人民政府或者街道办事处提出成立业主大会的书面报告，并提供下列资料：
（一）物业管理区域核定意见；
（二）物业管理用房配置证明；
（三）业主清册和物业建筑面积；
（四）物业出售并交付使用时间；
（五）已筹集的专项维修资金清册。
建设单位未及时提出书面报告的，业主可以向乡、镇人民政府或者街道办事处提出成立业主大会的书面要求。
日数余量 · 「三十日内」
-/
def check_8951bc663b8b_14 := remaining .day 30
theorem rule_8951bc663b8b_14 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8951bc663b8b_14 .day 29, check_8951bc663b8b_14 .day 30, check_8951bc663b8b_14 .day 31, check_8951bc663b8b_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第十五条　乡、镇人民政府或者街道办事处应当在接到建设单位书面报告或者业主书面要求后的六十日内组建筹备组。筹备组应当自成立之日起七日内，将成员名单在物业管理区域内公告。
筹备组由业主代表，建设单位代表，乡、镇人民政府或者街道办事处代表，物业所在地居民委员会或者村民委员会代表组成。筹备组人数应当为单数，其中业主代表应当符合本规定第二十条第二款的规定，人数所占比例应当不低于筹备组总人数的二分之一。筹备组组长由乡、镇人民政府或者街道办事处代表担任。
筹备组中的业主代表，由乡、镇人民政府或者街道办事处组织业主推荐产生。
业主对筹备组成员有异议的，由乡、镇人民政府或者街道办事处协调解决。
乡、镇人民政府或者街道办事处应当在筹备组开展筹备工作前，组织筹备组成员进行培训。
日数余量 · 「六十日内」
-/
def check_8951bc663b8b_15 := remaining .day 60
theorem rule_8951bc663b8b_15 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8951bc663b8b_15 .day 59, check_8951bc663b8b_15 .day 60, check_8951bc663b8b_15 .day 61, check_8951bc663b8b_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第十六条　筹备组应当做好以下筹备工作：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）确定首次业主大会会议表决规则；
（五）制定业主委员会委员候选人产生办法，确定业主委员会委员候选人名单；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款内容应当在首次业主大会会议召开十五日前在物业管理区域内公告。业主对公告内容有异议的，筹备组应当记录并作出答复。
筹备组应当自成立之日起九十日内，组织召开首次业主大会会议。
筹备组在业主委员会依法成立后自行解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_8951bc663b8b_16 := remaining .day 90
theorem rule_8951bc663b8b_16 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_8951bc663b8b_16 .day 89, check_8951bc663b8b_16 .day 90, check_8951bc663b8b_16 .day 91, check_8951bc663b8b_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十一条　业主委员会委员候选人由筹备组通过直接听取业主意见、召开座谈会、发放推荐表等方式产生。筹备组应当审查候选人资格，提出候选人名单，并报送乡、镇人民政府或者街道办事处。候选人的基本信息，由筹备组在物业管理区域内公告。
业主委员会委员由业主大会会议选举产生。业主委员会主任、副主任在业主委员会委员中推选产生。筹备组应当自选举完成之日起三日内，在物业管理区域内公告业主委员会主任、副主任和其他委员的名单。
业主委员会主任负责主持业主委员会日常工作，并履行以下职责：
（一）召集和主持业主委员会会议；
（二）提出业主委员会会议议题；
（三）按照业主大会会议的决定，签署有关文书。
业主委员会主任因故不能履行职责时，由副主任履行。
日数余量 · 「自选举完成之日起三日内」
-/
def check_8951bc663b8b_21 := remaining .day 3
theorem rule_8951bc663b8b_21 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8951bc663b8b_21 .day 2, check_8951bc663b8b_21 .day 3, check_8951bc663b8b_21 .day 4, check_8951bc663b8b_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十三条　业主委员会自选举产生之日起三十日内，持下列文件向乡、镇人民政府或者街道办事处备案：
（一）业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）专项维修资金管理规约；
（五）业主委员会委员的名单、基本情况和书面承诺；
（六）业主委员会委员的培训记录。
乡、镇人民政府或者街道办事处对依法选举产生的业主委员会出具业主大会、业主委员会备案证明和印章刻制证明。备案证明应当载明业主大会名称，业主委员会名称、届别、任期、负责人和办公地址。
业主委员会应当依法刻制和使用印章。印章印文中应当包含业主委员会名称以及届别。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_8951bc663b8b_23 := remaining .day 30
theorem rule_8951bc663b8b_23 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8951bc663b8b_23 .day 29, check_8951bc663b8b_23 .day 30, check_8951bc663b8b_23 .day 31, check_8951bc663b8b_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十六条　业主委员会会议分为定期会议和临时会议。业主委员会定期会议应当按照业主大会议事规则的规定召开，至少每两个月召开一次。经三分之一以上业主委员会委员提议，应当及时召开业主委员会临时会议。
业主委员会会议应当有全体委员过半数出席，并邀请物业所在地居民委员会或者村民委员会派员列席，也可以邀请业主旁听。业主委员会委员不得委托他人出席业主委员会会议。
业主委员会作出决定应当经全体委员过半数签字同意，在作出决定之日起三日内将会议情况以及决定事项在物业管理区域内公告，并告知物业所在地居民委员会或者村民委员会。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，乡、镇人民政府或者街道办事处应业主书面要求可以指定一名其他委员召集和主持。
日数余量 · 「三日内」
-/
def check_8951bc663b8b_26 := remaining .day 3
theorem rule_8951bc663b8b_26 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8951bc663b8b_26 .day 2, check_8951bc663b8b_26 .day 3, check_8951bc663b8b_26 .day 4, check_8951bc663b8b_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十八条　业主委员会任期届满的五个月前，应当书面报告乡、镇人民政府或者街道办事处。乡、镇人民政府或者街道办事处应当在收到书面报告之日起六十日内组建换届改选小组，并在业主委员会任期届满前，由换届改选小组组织召开业主大会会议选举产生新一届业主委员会。
业主委员会未按照前款规定报告的，乡、镇人民政府或者街道办事处可以应业主书面要求组建换届改选小组，由换届改选小组组织召开业主大会会议选举产生新一届业主委员会。
换届改选小组由业主代表，乡、镇人民政府或者街道办事处代表，物业所在地居民委员会或者村民委员会代表组成。换届改选小组人数应当为单数，其中业主代表应当符合本规定第二十条第二款的规定，人数所占比例应当不低于换届改选小组总人数的二分之一。换届改选小组组长由乡、镇人民政府或者街道办事处代表担任。
自换届改选小组产生至新一届业主委员会选举产生期间，业主委员会不得组织召开业主大会会议对下列事项作出决定：
（一）选聘、解聘物业服务企业；
（二）调整物业收费标准；
（三）除管理规约规定情形之外的物业维修、更新、改造等重大事项；
（四）其他重大事项。
日数余量 · 「六十日内」
-/
def check_8951bc663b8b_28 := remaining .day 60
theorem rule_8951bc663b8b_28 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8951bc663b8b_28 .day 59, check_8951bc663b8b_28 .day 60, check_8951bc663b8b_28 .day 61, check_8951bc663b8b_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十九条　业主委员会应当自换届改选小组成立之日起十日内，将其保管的有关财务凭证、业主清册、会议纪要等档案资料、印章及其他属于业主大会所有的财物移交物业所在地房管机构保管。业主大会、业主委员会依法需要使用上述物品的，物业所在地房管机构应当及时提供。
新一届业主委员会选举产生后，应当在三十日内向乡、镇人民政府或者街道办事处办理换届备案手续，并由物业所在地房管机构在备案后十日内，将其保管的前款所述物品移交新一届业主委员会。
拒不移交第一款所述物品的，新一届业主委员会可以请求物业所在地乡、镇人民政府或者街道办事处督促移交，物业所在地公安机关应当予以协助。
日数余量 · 「自换届改选小组成立之日起十日内」
-/
def check_8951bc663b8b_29 := remaining .day 10
theorem rule_8951bc663b8b_29 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8951bc663b8b_29 .day 9, check_8951bc663b8b_29 .day 10, check_8951bc663b8b_29 .day 11, check_8951bc663b8b_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第三十条　不再担任业主委员会委员的，应当在十日内将其保管的本规定第二十九条第一款所述物品移交业主委员会；拒不移交的，业主委员会可以按照本规定第二十九条第三款规定处理。
日数余量 · 「十日内」
-/
def check_8951bc663b8b_30 := remaining .day 10
theorem rule_8951bc663b8b_30 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8951bc663b8b_30 .day 9, check_8951bc663b8b_30 .day 10, check_8951bc663b8b_30 .day 11, check_8951bc663b8b_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第三十四条　按照本规定第二十三条、第二十九条、第三十三条规定，乡、镇人民政府或者街道办事处受理业主委员会备案后，应当在二十日内完成备案手续，并将备案资料抄送区房屋行政管理部门。
日数余量 · 「二十日内」
-/
def check_8951bc663b8b_34 := remaining .day 20
theorem rule_8951bc663b8b_34 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8951bc663b8b_34 .day 19, check_8951bc663b8b_34 .day 20, check_8951bc663b8b_34 .day 21, check_8951bc663b8b_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第四十二条　建设单位应当在物业管理区域地面上配置独用成套的物业管理用房，其中物业服务企业用房按照物业管理区域房屋总建筑面积的千分之二配置，但不得低于一百平方米；业主委员会用房按照不低于三十平方米配置。在物业交付时，物业管理用房由建设单位交付物业服务企业代管，并在业主大会成立后三十日内无偿移交给业主大会。
规划资源行政管理部门在核发建设工程规划许可证时，应当在许可证附图上注明物业管理用房的具体部位。
区房屋行政管理部门在核发房屋预售许可证和办理房屋所有权首次登记时，应当注明物业管理用房室号。
物业管理用房不得擅自变更位置，也不得分割、转让、抵押。
日数余量 · 「三十日内」
-/
def check_8951bc663b8b_42 := remaining .day 30
theorem rule_8951bc663b8b_42 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8951bc663b8b_42 .day 29, check_8951bc663b8b_42 .day 30, check_8951bc663b8b_42 .day 31, check_8951bc663b8b_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第四十四条　物业服务企业应当按照物业服务合同的约定，提供相应的服务。物业服务合同可以约定下列服务事项：
（一）物业共用部位、共用设施设备的使用管理和维护；
（二）共有绿化的维护；
（三）共有区域的保洁；
（四）共有区域的秩序维护；
（五）车辆的停放管理；
（六）物业使用中对禁止性行为的管理措施；
（七）物业维修、更新、改造和养护费用的账务管理；
（八）物业档案资料的保管；
（九）业主大会或者业主委托的其他物业服务事项。
物业服务企业将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。物业服务企业不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人。
物业服务企业应当在签订物业服务合同之日起三十日内，将物业服务合同报房管机构备案。
日数余量 · 「三十日内」
-/
def check_8951bc663b8b_44 := remaining .day 30
theorem rule_8951bc663b8b_44 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8951bc663b8b_44 .day 29, check_8951bc663b8b_44 .day 30, check_8951bc663b8b_44 .day 31, check_8951bc663b8b_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第五十四条　建设单位在申请物业交付使用前，应当与物业服务企业共同对物业管理区域内的物业共用部分进行查验，共同确认现场查验的结果，签订物业承接查验协议，并向业主公开查验的结果。物业承接查验可以邀请业主代表以及物业所在地的房管机构参加。
承接查验协议应当对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。对于承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托物业服务企业整改。
物业承接查验协议应当作为前期物业服务合同的补充协议。
物业承接查验的费用由建设单位承担，但另有约定的除外。
日数余量 · 「三十日内」
-/
def check_8951bc663b8b_54 := remaining .day 30
theorem rule_8951bc663b8b_54 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8951bc663b8b_54 .day 29, check_8951bc663b8b_54 .day 30, check_8951bc663b8b_54 .day 31, check_8951bc663b8b_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第五十六条　业主、使用人应当遵守国家和本市的规定以及临时管理规约、管理规约，按照房屋安全使用规定使用物业。
禁止下列损害公共利益及他人利益的行为：
（一）损坏房屋主体和承重结构；
（二）违法搭建建筑物、构筑物；
（三）破坏房屋外貌；
（四）擅自改建、占用物业共用部分；
（五）损坏或者擅自占用、移装共用设施设备；
（六）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，或者存放、铺设超负荷物品；
（七）排放有毒、有害物质；
（八）发出超过规定标准的噪声；
（九）法律、法规和规章禁止的其他行为。
禁止行为 · 「禁止下列损害公共利益及他人利益的行为：」
-/
def check_8951bc663b8b_56 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8951bc663b8b_56 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8951bc663b8b_56 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8951bc663b8b_56, and_assoc]
example : (check_8951bc663b8b_56 false false false false false false false false false, check_8951bc663b8b_56 false false false false false false false false true, check_8951bc663b8b_56 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第六十五条　未建立首期专项维修资金或者专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照国家和本市的相关规定、专项维修资金管理规约和业主大会的决定，及时补建或者再次筹集专项维修资金。
专项维修资金补建或者再次筹集的方式分为分期交纳和一次性交纳，具体方式及筹集金额、期限、程序、资金入账等事项应当由业主大会作出决定。
专项维修资金管理规约未就补建或者再次筹集专项维修资金进行约定，且业主大会在本条第一款规定的情形发生之日起九十日内未作出决定的，业主委员会应当书面通知专项维修资金开户银行向需要交纳专项维修资金的业主发出交款通知，通知其应交金额和交纳时间。业主应当自收到交款通知之日起九十日内，一次性将专项维修资金账户余额补至首期筹集金额的百分之五十。
乡、镇人民政府和街道办事处应当指导、协调专项维修资金补建或者再次筹集工作。
业主申请不动产转移登记或者抵押登记时，应当同时向不动产登记机构提供已足额交纳专项维修资金的相关凭证。
业主经催告后仍不交纳专项维修资金的，经业主大会决定，业主委员会可以依法向人民法院提起诉讼。
日数余量 · 「自收到交款通知之日起九十日内」
-/
def check_8951bc663b8b_65 := remaining .day 90
theorem rule_8951bc663b8b_65 (used : Nat) :
    (∃ r : Int, check_8951bc663b8b_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_8951bc663b8b_65 .day 89, check_8951bc663b8b_65 .day 90, check_8951bc663b8b_65 .day 91, check_8951bc663b8b_65 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十条　建设单位违反本规定第十四条第一款规定，未将物业管理区域符合业主大会成立条件的情况书面报告物业所在地乡、镇人民政府或者街道办事处，或者未按照规定提供有关资料的，由区房屋行政管理部门责令限期改正，可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8951bc663b8b_80 := inBand 1000000 10000000
theorem rule_8951bc663b8b_80 (fen : Nat) :
    check_8951bc663b8b_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8951bc663b8b_80 999999, check_8951bc663b8b_80 1000000, check_8951bc663b8b_80 10000000, check_8951bc663b8b_80 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十一条　违反本规定第五十条规定，物业服务企业不移交有关资料或者财物的，由区房屋行政管理部门责令限期改正；逾期不改正的，对物业服务企业予以通报，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8951bc663b8b_81 := inBand 1000000 10000000
theorem rule_8951bc663b8b_81 (fen : Nat) :
    check_8951bc663b8b_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8951bc663b8b_81 999999, check_8951bc663b8b_81 1000000, check_8951bc663b8b_81 10000000, check_8951bc663b8b_81 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十三条　违反本规定第五十六条第二款第一项规定，损坏房屋主体和承重结构的，由区房屋行政管理部门责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8951bc663b8b_83 := inBand 5000000 10000000
theorem rule_8951bc663b8b_83 (fen : Nat) :
    check_8951bc663b8b_83 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8951bc663b8b_83 4999999, check_8951bc663b8b_83 5000000, check_8951bc663b8b_83 10000000, check_8951bc663b8b_83 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十四条　违反本规定第五十六条第二款第二项规定，违法搭建建筑物、构筑物的，由城管执法或者规划资源行政管理部门根据职责分工，依照《上海市拆除违法建筑若干规定》的相关规定予以拆除，可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8951bc663b8b_84 := inBand 1000000 10000000
theorem rule_8951bc663b8b_84 (fen : Nat) :
    check_8951bc663b8b_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8951bc663b8b_84 999999, check_8951bc663b8b_84 1000000, check_8951bc663b8b_84 10000000, check_8951bc663b8b_84 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十五条　违反本规定第五十六条第二款第三项、第四项、第五项规定，破坏房屋外貌，擅自改建、占用物业共用部分，损坏或者擅自占用、移装共用设施设备的，由区房屋行政管理部门责令改正，恢复原状，可处一千元以上一万元以下的罚款；情节严重的，可处一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8951bc663b8b_85 := inBand 100000 1000000
theorem rule_8951bc663b8b_85 (fen : Nat) :
    check_8951bc663b8b_85 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8951bc663b8b_85 99999, check_8951bc663b8b_85 100000, check_8951bc663b8b_85 1000000, check_8951bc663b8b_85 1000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十六条　业主、使用人违反本规定第五十八条规定，擅自改变物业使用性质的，由区房屋行政管理部门责令限期改正，恢复原状，可处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8951bc663b8b_86 := inBand 1000000 5000000
theorem rule_8951bc663b8b_86 (fen : Nat) :
    check_8951bc663b8b_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8951bc663b8b_86 999999, check_8951bc663b8b_86 1000000, check_8951bc663b8b_86 5000000, check_8951bc663b8b_86 5000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十七条　物业服务企业违反本规定第五十九条规定，对业主、使用人的违法行为未予以劝阻、制止或者未在规定时间内报告有关行政管理部门的，由区房屋行政管理部门责令改正，可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8951bc663b8b_87 := inBand 100000 1000000
theorem rule_8951bc663b8b_87 (fen : Nat) :
    check_8951bc663b8b_87 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8951bc663b8b_87 99999, check_8951bc663b8b_87 100000, check_8951bc663b8b_87 1000000, check_8951bc663b8b_87 1000001) =
    (false, true, true, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第八十八条　建设单位违反本规定第六十二条第一款规定，不将机动车停车位提供给本物业管理区域内业主、使用人使用的，由区房屋行政管理部门责令立即改正，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8951bc663b8b_88 := inBand 1000000 10000000
theorem rule_8951bc663b8b_88 (fen : Nat) :
    check_8951bc663b8b_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8951bc663b8b_88 999999, check_8951bc663b8b_88 1000000, check_8951bc663b8b_88 10000000, check_8951bc663b8b_88 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第六条　职工与原单位终止劳动关系后即被新单位录用的，原单位应当自劳动关系终止之日起三十日内，将职工住房公积金账户转移到新单位。
职工与原单位终止劳动关系后尚未被新单位录用的，原单位应当自劳动关系终止之日起三十日内，将职工住房公积金账户转入市公积金管理中心封存管理；职工被新单位录用后，新单位应当自录用之日起三十日内，为职工办理住房公积金账户启封和转移手续。
单位不为职工办理住房公积金账户转移、封存、启封等手续，职工可以凭有效证明材料向市公积金管理中心申请督促办理，经督促单位在十日内仍不办理的，市公积金管理中心应当在二十日内予以办理。
日数余量 · 「自录用之日起三十日内」
-/
def check_0ef1299d72aa_6 := remaining .day 30
theorem rule_0ef1299d72aa_6 (used : Nat) :
    (∃ r : Int, check_0ef1299d72aa_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ef1299d72aa_6 .day 29, check_0ef1299d72aa_6 .day 30, check_0ef1299d72aa_6 .day 31, check_0ef1299d72aa_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第八条　申请提取住房公积金账户内存储余额的职工，应当向市公积金管理中心提交所在单位出具的提取证明和其他相关证明材料。
市公积金管理中心应当自受理提取住房公积金申请之日起三个工作日内，作出准予提取或者不准提取的决定，并书面通知申请人。准予提取的，由受委托办理住房公积金金融业务的银行（以下简称受托银行）办理支付手续；不准提取的，市公积金管理中心应当说明理由。
工作日数余量 · 「自受理提取住房公积金申请之日起三个工作日内」
-/
def check_0ef1299d72aa_8 := remaining .workday 3
theorem rule_0ef1299d72aa_8 (used : Nat) :
    (∃ r : Int, check_0ef1299d72aa_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0ef1299d72aa_8 .workday 2, check_0ef1299d72aa_8 .workday 3, check_0ef1299d72aa_8 .workday 4, check_0ef1299d72aa_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第十六条　对违反住房公积金管理规定的行为，任何单位和个人都可以向市公积金管理中心投诉、举报。市公积金管理中心应当在接到投诉、举报后三十日内提出处理意见，并书面告知投诉、举报人。
日数余量 · 「三十日内」
-/
def check_0ef1299d72aa_16 := remaining .day 30
theorem rule_0ef1299d72aa_16 (used : Nat) :
    (∃ r : Int, check_0ef1299d72aa_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ef1299d72aa_16 .day 29, check_0ef1299d72aa_16 .day 30, check_0ef1299d72aa_16 .day 31, check_0ef1299d72aa_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十三条　违反本条例第十五条第一款第三项、第三款规定，将不符合最小出租单位规定的住房用于出租，或者将违法建筑、擅自改变使用性质的房屋以及其他依法不得出租的房屋用于出租的，由区房屋管理部门责令限期改正，处一万元以上五万元以下罚款；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c9246deba8e8_53 := inBand 1000000 5000000
theorem rule_c9246deba8e8_53 (fen : Nat) :
    check_c9246deba8e8_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c9246deba8e8_53 999999, check_c9246deba8e8_53 1000000, check_c9246deba8e8_53 5000000, check_c9246deba8e8_53 5000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十四条　违反本条例第十七条第一款规定出租短租住房的，由区房屋管理部门责令限期改正，可以处五千元以上二万元以下罚款；逾期不改正的，处二万元以上五万元以下罚款。
违反本条例第十七条第二款规定，出租人未对承租人以及共同居住人员的身份信息进行核对、登记的，由公安部门责令改正，处五百元以上一千元以下罚款；情节较轻的，处警告或者五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c9246deba8e8_54 := inBand 500000 2000000
theorem rule_c9246deba8e8_54 (fen : Nat) :
    check_c9246deba8e8_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c9246deba8e8_54 499999, check_c9246deba8e8_54 500000, check_c9246deba8e8_54 2000000, check_c9246deba8e8_54 2000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十五条　违反本条例第十八条第三款、第三十六条第一款第一项、第三十六条第二款规定，提交虚假材料或者出具虚假证明材料的，由区房屋管理部门责令限期改正，处五千元以上二万元以下罚款，并可以对住房租赁企业、房地产经纪机构暂停网上签约服务；对已经承租保障性租赁住房的，责令其限期腾退住房，按照市场价格补缴租金，并处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c9246deba8e8_55 := inBand 500000 2000000
theorem rule_c9246deba8e8_55 (fen : Nat) :
    check_c9246deba8e8_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c9246deba8e8_55 499999, check_c9246deba8e8_55 500000, check_c9246deba8e8_55 2000000, check_c9246deba8e8_55 2000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十六条　违反本条例第二十六条第一款规定，网络信息平台经营者未要求信息发布者提交房源核验信息的，由区房屋管理部门责令限期改正，处一千元以上五千元以下罚款；逾期不改正的，处五千元以上二万元以下罚款。情节严重的，网信部门可以采取暂停相关业务、停业整顿等措施。
违反本条例第二十六条第二款、第二十七条第二款规定，网络信息平台经营者未建立、留存档案，或者未采取限制信息发布等措施的，由房屋管理部门按照《中华人民共和国电子商务法》的相关规定处理。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c9246deba8e8_56 := inBand 100000 500000
theorem rule_c9246deba8e8_56 (fen : Nat) :
    check_c9246deba8e8_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c9246deba8e8_56 99999, check_c9246deba8e8_56 100000, check_c9246deba8e8_56 500000, check_c9246deba8e8_56 500001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十七条　违反本条例第三十一条第一款第五项、第二款规定，侵占、挪用住房租赁交易资金或者为禁止出租、转租的住房提供经纪服务的，由区房屋管理部门责令限期改正，给予警告，处二万元以上十万元以下罚款；拒不改正的，责令停业整顿。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c9246deba8e8_57 := inBand 2000000 10000000
theorem rule_c9246deba8e8_57 (fen : Nat) :
    check_c9246deba8e8_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c9246deba8e8_57 1999999, check_c9246deba8e8_57 2000000, check_c9246deba8e8_57 10000000, check_c9246deba8e8_57 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第五十九条　违反本条例第三十七条第一款规定，出租保障性租赁住房不符合要求的，由区房屋管理部门责令限期改正，处二万元以上十万元以下罚款；逾期不改正的，处十万元以上五十万元以下罚款。
违反本条例第三十七条第二款规定，销售或者变相销售保障性租赁住房的，由区房屋管理部门责令限期改正，处十万元以上五十万元以下罚款；逾期不改正的，处五十万元以上一百万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c9246deba8e8_59 := inBand 2000000 10000000
theorem rule_c9246deba8e8_59 (fen : Nat) :
    check_c9246deba8e8_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c9246deba8e8_59 1999999, check_c9246deba8e8_59 2000000, check_c9246deba8e8_59 10000000, check_c9246deba8e8_59 10000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第六十条　违反本条例第三十八条第一款规定，未按照要求办理租赁价格备案的，由区房屋管理部门责令限期改正，处一万元以上五万元以下罚款；逾期不改正的，处五万元以上二十万元以下罚款。
违反本条例第三十八条第二款规定，收取的租金或者押金不符合要求的，由区房屋管理部门责令限期改正，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c9246deba8e8_60 := inBand 1000000 5000000
theorem rule_c9246deba8e8_60 (fen : Nat) :
    check_c9246deba8e8_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c9246deba8e8_60 999999, check_c9246deba8e8_60 1000000, check_c9246deba8e8_60 5000000, check_c9246deba8e8_60 5000001) =
    (false, true, true, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第六十一条　违反本条例第四十八条规定，出租人未履行相关安全管理责任的，由公安部门责令限期改正，可以处一万元以上三万元以下罚款；造成严重后果的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c9246deba8e8_61 := inBand 1000000 3000000
theorem rule_c9246deba8e8_61 (fen : Nat) :
    check_c9246deba8e8_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c9246deba8e8_61 999999, check_c9246deba8e8_61 1000000, check_c9246deba8e8_61 3000000, check_c9246deba8e8_61 3000001) =
    (false, true, true, false) := by decide

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文
第六十条　开展高危险性体育项目，应当按照国家和本市规定配备保障安全的设施设备和体育指导人员、救助人员。
经营高危险性体育项目的，应当依法向所在地的区体育部门申请许可。其他开展高危险性体育项目的，应当在提供服务后十个工作日内向所在地的区体育部门办理备案，具体办法由市体育部门另行制定。
体育部门应当将高危险性体育项目经营许可和场所备案信息向社会公开，并会同文化旅游、教育、公安、市场监管、卫生健康等部门和消防救援机构建立高危险性体育项目监管协调机制，加强对高危险性体育项目的监督管理。
工作日数余量 · 「十个工作日内」
-/
def check_5ebc768aea75_60 := remaining .workday 10
theorem rule_5ebc768aea75_60 (used : Nat) :
    (∃ r : Int, check_5ebc768aea75_60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_5ebc768aea75_60 .workday 9, check_5ebc768aea75_60 .workday 10, check_5ebc768aea75_60 .workday 11, check_5ebc768aea75_60 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文
第六十七条　违反本条例第六十二条第一款规定，体育健身行业经营者未按照要求履行书面告知义务的，由体育部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
违反本条例第六十三条第一款规定，体育健身行业经营者未按照规定设定预收金额和可兑付的服务期限、次数的，由体育部门责令限期改正；逾期不改正的，责令停止预付费经营活动。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5ebc768aea75_67 := inBand 500000 5000000
theorem rule_5ebc768aea75_67 (fen : Nat) :
    check_5ebc768aea75_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5ebc768aea75_67 499999, check_5ebc768aea75_67 500000, check_5ebc768aea75_67 5000000, check_5ebc768aea75_67 5000001) =
    (false, true, true, false) := by decide

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文
第六十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5ebc768aea75_69 := reached 20240101
theorem rule_5ebc768aea75_69 (d : Nat) (h : check_5ebc768aea75_69 d) (later : Nat) (le : d ≤ later) :
    check_5ebc768aea75_69 later := reached_later h le
example : ¬ check_5ebc768aea75_69 20231231 ∧ check_5ebc768aea75_69 20240101 := by
  unfold check_5ebc768aea75_69 reached
  decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第十二条　严格保护地下水源。
用于人工回灌地下的自来水水质，应当符合国家规定的生活饮用水卫生标准。
有下列情形之一的，不予批准取用地下水：
（一）可以利用地表水供水的；
（二）在地下水超采区域内的；
（三）在建筑物或者构筑物安全保护区内的；
（四）易造成地下水污染的。
任一情形 · 「有下列情形之一的，不予批准取用地下水：」
-/
def check_40a5d7374c2c_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_40a5d7374c2c_12 (x1 x2 x3 x4 : Bool) :
    check_40a5d7374c2c_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_40a5d7374c2c_12, and_assoc]
example : (check_40a5d7374c2c_12 false false false false, check_40a5d7374c2c_12 false false false true, check_40a5d7374c2c_12 true false false false) =
    (false, true, true) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第三十一条　用户应当按时缴纳水费。
禁止用户下列行为：
（一）在供水输配管网上直接装泵抽水或者采用其他方式盗用供水；
（二）擅自向其他单位或者个人转供公共供水。
禁止行为 · 「禁止用户下列行为：」
-/
def check_40a5d7374c2c_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_40a5d7374c2c_31 (x1 x2 : Bool) :
    check_40a5d7374c2c_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_40a5d7374c2c_31]
example : (check_40a5d7374c2c_31 false false, check_40a5d7374c2c_31 false true, check_40a5d7374c2c_31 true false) =
    (false, true, true) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第三十七条　违反本条例规定，有下列行为之一的，由市水务局或者区供水行政主管部门予以处罚：
（一）供水水质或者用于人工回灌地下的自来水水质不符合国家规定标准的，责令其限期改正，并处以二万元以上二十万元以下的罚款；
（二）供水水压不符合规定标准的，责令其限期改正，并可处以二千元以上二万元以下的罚款；
（三）未按照规定对供水设施进行检修、清洗、消毒或者在供水设施发生故障后未在规定时间内组织抢修的，责令其限期改正，并处以一千元以上一万元以下的罚款；
（四）未按照规定履行临时停止供水或者降低供水水压的通知义务的，责令其限期改正，并处以三千元以上三万元以下的罚款；
（五）擅自停止供水或者未按照规定采取应急供水措施的，责令其限期改正，并处以三千元以上三万元以下的罚款；
（六）未按照规定装表计量或者抄表的，责令其限期改正，并可处以五百元以上五千元以下的罚款。
有前款所列行为之一，情节严重的，经市或者区人民政府批准，可以责令其停业整顿；造成损失的，由责任方依法赔偿损失；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_40a5d7374c2c_37 := inBand 2000000 20000000
theorem rule_40a5d7374c2c_37 (fen : Nat) :
    check_40a5d7374c2c_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_40a5d7374c2c_37 1999999, check_40a5d7374c2c_37 2000000, check_40a5d7374c2c_37 20000000, check_40a5d7374c2c_37 20000001) =
    (false, true, true, false) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第四十条　违反本条例规定，有下列行为之一的，由市水务执法总队或者区供水行政主管部门责令其限期改正，并处以五千元以上五万元以下的罚款；造成损失的，由责任方依法赔偿损失；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予处分：
（一）损坏供水设施或者危害供水设施安全的；
（二）涉及供水设施的建设工程施工时，未按照规定的技术标准和规范施工或者未按照规定采取相应的保护或者补救措施的；
（三）使用不符合标准的供水设备、供水管材和用水器具的；
（四）擅自改装、迁移、拆除供水设施或者经批准但未采取相应补救措施的；
（五）将产生或者使用有毒、有害物质单位的生产用水管网系统与公共供水管网系统直接连接的。
有前款第（四）、（五）项所列行为之一，情节严重的，经市或者区人民政府批准，可以在一定时间内对其停止供水。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_40a5d7374c2c_40 := inBand 500000 5000000
theorem rule_40a5d7374c2c_40 (fen : Nat) :
    check_40a5d7374c2c_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_40a5d7374c2c_40 499999, check_40a5d7374c2c_40 500000, check_40a5d7374c2c_40 5000000, check_40a5d7374c2c_40 5000001) =
    (false, true, true, false) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第四十一条　违反本条例规定，有下列行为之一的，由市水务执法总队或者区供水行政主管部门予以处罚：
（一）盗用供水的，责令其限期改正，向供水企业补缴供水水费，并处以补缴供水水费五倍以上十倍以下的罚款；
（二）擅自转供公共供水的，责令其限期改正，并处以转供水水费五倍以上十倍以下的罚款；
（三）阻挠或者干扰供水设施抢修工作的，责令其改正，并处以五百元以上五千元以下的罚款。
有前款第（一）、（二）项所列行为之一，情节严重的，经市或者区人民政府批准，可以在一定时间内对其停止供水。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_40a5d7374c2c_41 := inBand 50000 500000
theorem rule_40a5d7374c2c_41 (fen : Nat) :
    check_40a5d7374c2c_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_40a5d7374c2c_41 49999, check_40a5d7374c2c_41 50000, check_40a5d7374c2c_41 500000, check_40a5d7374c2c_41 500001) =
    (false, true, true, false) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第二十五条　电力用户对供电企业中止供电有异议的，可以向供电企业查询或者向市电力运行主管部门投诉。
供电企业收到异议后，应当尽快核实，并在三个工作日内答复电力用户。异议成立的，应当立即恢复供电。逾期不答复或者电力用户对答复有异议的，电力用户可以向市电力运行主管部门投诉。
市电力运行主管部门应当按照职责依法处理投诉。
工作日数余量 · 「三个工作日内」
-/
def check_bcdf40d25b74_25 := remaining .workday 3
theorem rule_bcdf40d25b74_25 (used : Nat) :
    (∃ r : Int, check_bcdf40d25b74_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bcdf40d25b74_25 .workday 2, check_bcdf40d25b74_25 .workday 3, check_bcdf40d25b74_25 .workday 4, check_bcdf40d25b74_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第二十七条　电力用户对电费收取有异议的，可以向供电企业查询。
供电企业收到异议后，应当尽快核实，并在五个工作日内答复电力用户。异议成立的，供电企业应当及时返还多收的电费。逾期不答复或者电力用户对答复有异议的，电力用户可以向价格管理部门投诉。
价格管理部门应当按照职责依法处理投诉。
工作日数余量 · 「五个工作日内」
-/
def check_bcdf40d25b74_27 := remaining .workday 5
theorem rule_bcdf40d25b74_27 (used : Nat) :
    (∃ r : Int, check_bcdf40d25b74_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bcdf40d25b74_27 .workday 4, check_bcdf40d25b74_27 .workday 5, check_bcdf40d25b74_27 .workday 6, check_bcdf40d25b74_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第三十七条　供电企业违反本条例第十三条的规定，无正当理由未在规定时限内到达现场抢修的，或者违反本条例第十五条的规定，未按照要求进行停电公告的，由市电力运行主管部门责令改正，处以一万元以上十万元以下的罚款。
供电企业违反本条例第十四条的规定，未按照规定序位限电、停电的，由市电力运行主管部门责令改正，处以十万元以上一百万元以下的罚款；造成电力用户损失的，依法承担赔偿责任。
供电企业违反本条例第十七条第一、二、三项的规定，实施损害电力用户权益的行为，由国家有关机构依法处理；造成电力用户损失的，依法承担赔偿责任。
供电企业违反本条例第十七条第四项的规定，未按照国家和本市制定的电价标准计收电费的，由价格管理部门依法处理。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bcdf40d25b74_37 := inBand 1000000 10000000
theorem rule_bcdf40d25b74_37 (fen : Nat) :
    check_bcdf40d25b74_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bcdf40d25b74_37 999999, check_bcdf40d25b74_37 1000000, check_bcdf40d25b74_37 10000000, check_bcdf40d25b74_37 10000001) =
    (false, true, true, false) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第三十八条　重要电力用户违反本条例第十九条第一款的规定，应当配备多路电源、自备应急电源而未配备，或者应当采取其他应急保安措施而未采取，可能造成公共秩序混乱或者他人人身伤害的，由市电力运行主管部门责令改正；逾期未改正的，处以五万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_bcdf40d25b74_38 := inBand 5000000 30000000
theorem rule_bcdf40d25b74_38 (fen : Nat) :
    check_bcdf40d25b74_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_bcdf40d25b74_38 4999999, check_bcdf40d25b74_38 5000000, check_bcdf40d25b74_38 30000000, check_bcdf40d25b74_38 30000001) =
    (false, true, true, false) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第四十条　违反本条例第三十五条的规定，实施危害供电设施建设行为的，由市电力运行主管部门责令改正，处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上三十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bcdf40d25b74_40 := inBand 1000000 5000000
theorem rule_bcdf40d25b74_40 (fen : Nat) :
    check_bcdf40d25b74_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bcdf40d25b74_40 999999, check_bcdf40d25b74_40 1000000, check_bcdf40d25b74_40 5000000, check_bcdf40d25b74_40 5000001) =
    (false, true, true, false) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第四十一条　违反本条例的规定，市电力运行等行政管理部门工作人员有下列行为之一的，由上级机关或者监察机关按照《中华人民共和国监察法》、《中华人民共和国公务员法》、《行政机关公务员处分条例》等相关法律、法规给予处分：
（一）未按照规定实施监督管理的；
（二）违法实施行政处罚的；
（三）不依法履行职责，导致发生可以避免的供电事故的；
（四）其他玩忽职守、贻误工作的行为。
任一情形 · 「违反本条例的规定，市电力运行等行政管理部门工作人员有下列行为之一的，由上级机关或者监察机关按照《中华人民共和国监察法》、《中华人民共和国公务员法》、《行政机关公务员处分条例》等相关法律、法规给予处分：」
-/
def check_bcdf40d25b74_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bcdf40d25b74_41 (x1 x2 x3 x4 : Bool) :
    check_bcdf40d25b74_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bcdf40d25b74_41, and_assoc]
example : (check_bcdf40d25b74_41 false false false false, check_bcdf40d25b74_41 false false false true, check_bcdf40d25b74_41 true false false false) =
    (false, true, true) := by decide

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文
第三十三条　本规定自2021年12月1日起施行。
施行日 · 「本规定自2021年12月1日起施行。」
-/
def check_3530722c2e52_33 := reached 20211201
theorem rule_3530722c2e52_33 (d : Nat) (h : check_3530722c2e52_33 d) (later : Nat) (le : d ≤ later) :
    check_3530722c2e52_33 later := reached_later h le
example : ¬ check_3530722c2e52_33 20211130 ∧ check_3530722c2e52_33 20211201 := by
  unfold check_3530722c2e52_33 reached
  decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第十条　禁止下列危害发电、变电设施的行为：
（一）擅自进入发电厂、变电站内扰乱生产和工作秩序；
（二）擅自移动或者损害发电、变电设施以及相关标志物；
（三）危及输水、输油、供热、排灰等专用输送管道的安全运行；
（四）影响专用铁路、桥梁、码头的使用；
（五）法律、法规规定的其他危害发电、变电设施的行为。
禁止行为 · 「禁止下列危害发电、变电设施的行为：」
-/
def check_6db54d7417f6_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6db54d7417f6_10 (x1 x2 x3 x4 x5 : Bool) :
    check_6db54d7417f6_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6db54d7417f6_10, and_assoc]
example : (check_6db54d7417f6_10 false false false false false, check_6db54d7417f6_10 false false false false true, check_6db54d7417f6_10 true false false false false) =
    (false, true, true) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第十二条　在依法划定的电力线路设施保护区内，禁止下列行为：
（一）擅自修建建筑物、构筑物；
（二）堆放垃圾、矿渣、易燃物、易爆物、有害化学物品或者其他影响安全供电的物品；
（三）种植可能危及电力设施安全的植物；
（四）在架空电力线路保护区内燃放烟花爆竹，施放气球等空中飘浮物体。
禁止行为 · 「在依法划定的电力线路设施保护区内，禁止下列行为：」
-/
def check_6db54d7417f6_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6db54d7417f6_12 (x1 x2 x3 x4 : Bool) :
    check_6db54d7417f6_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6db54d7417f6_12, and_assoc]
example : (check_6db54d7417f6_12 false false false false, check_6db54d7417f6_12 false false false true, check_6db54d7417f6_12 true false false false) =
    (false, true, true) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第十九条　违反本规定第八条规定，未采取相应的安全作业措施，造成电力设施损坏，法律、法规以及规章有规定的，依照法律、法规以及规章的规定处理；法律、法规以及规章没有规定的，由市或者区县电力行政管理部门处以一万元以上十万元以下的罚款。
违反本规定第十条、第十一条、第十二条规定的，由市或者区县电力行政管理部门责令改正；拒不改正的，处以二百元以上二千元以下的罚款；拒不改正，且造成电力设施损坏的，处以二千元以上一万元以下的罚款。
违反本规定第十二条第一项规定，擅自在电力线路设施保护区内修建建筑物、构筑物的，由区、县人民政府或者相关行政管理部门依法组织拆除。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6db54d7417f6_19 := inBand 1000000 10000000
theorem rule_6db54d7417f6_19 (fen : Nat) :
    check_6db54d7417f6_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6db54d7417f6_19 999999, check_6db54d7417f6_19 1000000, check_6db54d7417f6_19 10000000, check_6db54d7417f6_19 10000001) =
    (false, true, true, false) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第二十条　单位违反本规定第十五条第一项、第二项、第三项规定，或者个人违反本规定第十五条第一项、第二项、第三项、第四项规定，扰乱用电秩序的，由市或者区县电力行政管理部门责令改正，给予警告；拒不改正的，处以一千元以上一万元以下的罚款。
单位违反本规定第十五条第四项、第五项、第六项、第七项规定，或者个人违反本规定第十五条第五项、第六项、第七项规定，扰乱用电秩序的，由市或者区县电力行政管理部门责令改正，并处以五千元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6db54d7417f6_20 := inBand 100000 1000000
theorem rule_6db54d7417f6_20 (fen : Nat) :
    check_6db54d7417f6_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6db54d7417f6_20 99999, check_6db54d7417f6_20 100000, check_6db54d7417f6_20 1000000, check_6db54d7417f6_20 1000001) =
    (false, true, true, false) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十条　人民代表大会常务委员会信访工作机构收到信访事项的，应当予以登记，并在十五日内分别作如下处理：
（一）属于本级人民代表大会及其常务委员会职责范围的信访事项，转送人民代表大会各专门委员会、人民代表大会常务委员会各工作委员会及其他工作机构，并由人民代表大会常务委员会信访工作机构统一答复信访人；
（二）属于下一级人民代表大会及其常务委员会职责范围的信访事项，转送下一级人民代表大会常务委员会信访工作机构或者主席团；
（三）属于本级行政机关、人民法院、人民检察院职责范围的信访事项，转送有权处理的国家机关；
（四）属于下一级行政机关、人民法院、人民检察院职责范围的信访事项，转送下一级人民代表大会常务委员会信访工作机构。
日数余量 · 「十五日内」
-/
def check_aed97cad5d74_30 := remaining .day 15
theorem rule_aed97cad5d74_30 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aed97cad5d74_30 .day 14, check_aed97cad5d74_30 .day 15, check_aed97cad5d74_30 .day 16, check_aed97cad5d74_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十一条　对有下列情形之一的信访事项，人民代表大会常务委员会信访工作机构应当作交办处理：
（一）上一级人民代表大会及其常务委员会交办的信访事项；
（二）复杂、疑难或者影响较大，信访工作机构需要了解形成原因及办理结果的信访事项；
（三）其他应当交办的信访事项。
对前款所列信访事项，办理机关应当自受理之日起六十日内办结，并将办理情况书面向交办机关报告；情况复杂的，经办理机关负责人批准，可以适当延长办理期限，但延长期限不得超过三十日。法律、行政法规另有规定的，从其规定。
日数余量 · 「自受理之日起六十日内」
-/
def check_aed97cad5d74_31 := remaining .day 60
theorem rule_aed97cad5d74_31 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_aed97cad5d74_31 .day 59, check_aed97cad5d74_31 .day 60, check_aed97cad5d74_31 .day 61, check_aed97cad5d74_31 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十四条　人民政府信访工作机构收到信访事项的，应当予以登记，并在十五日内分别作如下处理：
（一）依法应当由本级人民政府或者其工作部门处理的，转送有权处理的行政机关；
（二）依法应当由下级人民政府或者其工作部门处理的，转送有权处理的行政机关；
（三）对转送并需要反馈办理结果的，有关行政机关应当在指定期限内反馈办理结果。
日数余量 · 「十五日内」
-/
def check_aed97cad5d74_34 := remaining .day 15
theorem rule_aed97cad5d74_34 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aed97cad5d74_34 .day 14, check_aed97cad5d74_34 .day 15, check_aed97cad5d74_34 .day 16, check_aed97cad5d74_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十五条　人民政府信访工作机构以外的政府工作部门收到信访事项的，分别作如下处理：
（一）人民代表大会常务委员会信访工作机构、人民政府信访工作机构、上级主管部门转送、交办的信访事项，属于本机关法定职权范围的，应当自收到转送、交办之日起十五日内决定是否受理并告知信访人，并按要求通报转送、交办机构；不属于本机关法定职权范围的，应当及时将相关材料退回转送、交办机构；
（二）信访人直接提出的信访事项，能够当场答复是否受理的，应当当场书面答复；不能当场答复的，应当自收到信访事项之日起十五日内告知。
受理或者不予受理情况应当书面告知信访人，但是信访人的姓名（名称）、住址、联系方式不清的除外。不予受理的，还应当说明理由。
日数余量 · 「自收到转送、交办之日起十五日内」
-/
def check_aed97cad5d74_35 := remaining .day 15
theorem rule_aed97cad5d74_35 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aed97cad5d74_35 .day 14, check_aed97cad5d74_35 .day 15, check_aed97cad5d74_35 .day 16, check_aed97cad5d74_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十九条　信访人对投诉请求类信访事项的处理意见不服的，可以自收到信访处理意见之日起三十日内，向信访处理机关的上一级行政机关申请复查。收到复查申请的行政机关应当自收到复查申请之日起三十日内向信访人出具书面信访复查意见。
信访复查意见应当载明复查申请人和被申请人、信访复查的具体请求、复查请求的事实认定情况、复查意见及依据、信访人不服复查意见申请复核的途径、期限和应当提交的材料。
日数余量 · 「自收到信访处理意见之日起三十日内」
-/
def check_aed97cad5d74_39 := remaining .day 30
theorem rule_aed97cad5d74_39 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aed97cad5d74_39 .day 29, check_aed97cad5d74_39 .day 30, check_aed97cad5d74_39 .day 31, check_aed97cad5d74_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第四十条　信访人对投诉请求类信访事项的复查意见不服的，可以自收到信访复查意见之日起三十日内，向复查机关的上一级行政机关申请复核。收到复核申请的行政机关应当自收到复核申请之日起三十日内出具书面信访复核意见。
信访复核意见应当载明复核申请人和被申请人、信访复核的具体请求、复核请求的事实认定情况、最终复核意见及依据。
日数余量 · 「自收到信访复查意见之日起三十日内」
-/
def check_aed97cad5d74_40 := remaining .day 30
theorem rule_aed97cad5d74_40 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aed97cad5d74_40 .day 29, check_aed97cad5d74_40 .day 30, check_aed97cad5d74_40 .day 31, check_aed97cad5d74_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第四十一条　市和区人民政府信访工作机构对下列事项实施督查，可以通报或者提出改进建议：
（一）本级人民政府各部门及下一级人民政府办理信访事项时遵守、执行法律法规和政策的情况；
（二）上一级人民政府信访工作机构和本级人民政府转送、交办信访事项的办理情况；
（三）本级和上级机关作出的信访办理意见的执行情况；
（四）其他需要督查的工作。
收到改进建议的行政机关应当在三十日内书面反馈情况；未采纳改进建议的，应当说明理由。
日数余量 · 「三十日内」
-/
def check_aed97cad5d74_41 := remaining .day 30
theorem rule_aed97cad5d74_41 (used : Nat) :
    (∃ r : Int, check_aed97cad5d74_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aed97cad5d74_41 .day 29, check_aed97cad5d74_41 .day 30, check_aed97cad5d74_41 .day 31, check_aed97cad5d74_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c502f98652d6_38 := reached 20250101
theorem rule_c502f98652d6_38 (d : Nat) (h : check_c502f98652d6_38 d) (later : Nat) (le : d ≤ later) :
    check_c502f98652d6_38 later := reached_later h le
example : ¬ check_c502f98652d6_38 20241231 ∧ check_c502f98652d6_38 20250101 := by
  unfold check_c502f98652d6_38 reached
  decide

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文
第十八条　禁止吸烟场所所在单位违反本条例第九条规定的，由本条例第十六条规定的有关部门责令限期改正，可处以两千元以上一万元以下的罚款；情节严重的，处以一万元以上三万元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_e3130a318148_18 := inBand 200000 1000000
theorem rule_e3130a318148_18 (fen : Nat) :
    check_e3130a318148_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e3130a318148_18 199999, check_e3130a318148_18 200000, check_e3130a318148_18 1000000, check_e3130a318148_18 1000001) =
    (false, true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第十三条　经营者取得线路经营权，应当具备下列条件：
（一）取得本市《企业法人营业执照》；
（二）符合线路营运要求的营运车辆或者相应的车辆购置资金；
（三）符合线路营运要求的停车场地和配套设施；
（四）具有合理、可行的线路营运方案；
（五）具有健全的客运服务、行车安全等方面的营运管理制度；
（六）具有相应的管理人员和经培训合格的驾驶员、乘务员、调度员，其中驾驶员应当有一年以上驾驶年限。
全部条件 · 「经营者取得线路经营权，应当具备下列条件：」
-/
def check_af824487afce_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_af824487afce_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_af824487afce_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_af824487afce_13, and_assoc]
example : (check_af824487afce_13 true true true true true true, check_af824487afce_13 true true true true true false, check_af824487afce_13 false true true true true true) =
    (true, false, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第二十七条　有下列情形之一的，经营者应当按照市运输管理处或者区运输管理机构的统一调度，及时组织车辆、人员进行疏运：
（一）主要客运集散点供车严重不足的；
（二）举行重大社会活动的；
（三）轨道交通发生突发事件需要应急疏散的；
（四）其他需要应急疏运的。
任一情形 · 「有下列情形之一的，经营者应当按照市运输管理处或者区运输管理机构的统一调度，及时组织车辆、人员进行疏运：」
-/
def check_af824487afce_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_af824487afce_27 (x1 x2 x3 x4 : Bool) :
    check_af824487afce_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_af824487afce_27, and_assoc]
example : (check_af824487afce_27 false false false false, check_af824487afce_27 false false false true, check_af824487afce_27 true false false false) =
    (false, true, true) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十五条　市运输管理处或者区运输管理机构可以向经营者核查投诉及投诉处理情况。市运输管理处或者区运输管理机构向经营者核查投诉及投诉处理情况的，应当向经营者发出核查通知书。经营者应当自收到核查通知书之日起十个工作日内，将有关情况或者处理意见书面回复市运输管理处或者区运输管理机构。
工作日数余量 · 「自收到核查通知书之日起十个工作日内」
-/
def check_af824487afce_45 := remaining .workday 10
theorem rule_af824487afce_45 (used : Nat) :
    (∃ r : Int, check_af824487afce_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_af824487afce_45 .workday 9, check_af824487afce_45 .workday 10, check_af824487afce_45 .workday 11, check_af824487afce_45 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十六条　违反本条例第十二条第一款规定，未取得线路经营权擅自从事公共汽车和电车营运的，由市交通执法总队或者区交通执法机构没收其非法所得，并处以五千元以上五万元以下的罚款。市、区交通行政管理部门在作出行政处罚前可以将营运车辆扣押，责令行为人在规定的期限内到指定地点接受处理。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_af824487afce_46 := inBand 500000 5000000
theorem rule_af824487afce_46 (fen : Nat) :
    check_af824487afce_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_af824487afce_46 499999, check_af824487afce_46 500000, check_af824487afce_46 5000000, check_af824487afce_46 5000001) =
    (false, true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十七条　违反本条例第十二条第二款规定，有下列行为之一的，由市或者区交通行政管理部门没收其非法所得，并可处以五千元以上五万元以下的罚款或者吊销其线路经营权证书：
（一）将线路经营权发包给其他单位或者个人经营的；
（二）擅自转让线路经营权的。
经营者违反本条例第十九条第一款规定，未执行客运服务、行车安全等营运管理制度的，由市或者区交通行政管理部门责令其限期改正，逾期不改正的，市或者区交通行政管理部门可以吊销其线路经营权证书。
有第一款、第二款行为，造成公私财产重大损失、严重社会影响或者其他严重后果的，市或者区交通行政管理部门可以吊销其部分或者全部的线路经营权证书。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_af824487afce_47 := inBand 500000 5000000
theorem rule_af824487afce_47 (fen : Nat) :
    check_af824487afce_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_af824487afce_47 499999, check_af824487afce_47 500000, check_af824487afce_47 5000000, check_af824487afce_47 5000001) =
    (false, true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十八条　驾驶员、乘务员、调度员有下列行为之一的，市交通执法总队或者区交通执法机构可处以警告或者五十元以上二百元以下的罚款：
（一）违反本条例第三十一条的第二款、第三款、第四款规定，不遵守从业人员服务规范的；
（二）违反本条例第三十二条第三款规定，未按规定组织乘客免费换乘或者退票的；
（三）违反本条例第三十八条第三款规定，不遵守站点管理制度的。
任一情形 · 「驾驶员、乘务员、调度员有下列行为之一的，市交通执法总队或者区交通执法机构可处以警告或者五十元以上二百元以下的罚款：」
-/
def check_af824487afce_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_af824487afce_48 (x1 x2 x3 : Bool) :
    check_af824487afce_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_af824487afce_48, and_assoc]
example : (check_af824487afce_48 false false false, check_af824487afce_48 false false true, check_af824487afce_48 true false false) =
    (false, true, true) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十九条　经营者有下列行为之一的，由市交通执法总队或者区交通执法机构责令改正或者限期改正，并可处以警告或者二百元以上二千元以下的罚款：
（一）违反本条例第十九条第二款规定，超过核准的车辆载客限额营运的；
（二）违反本条例第二十条第一款规定，未按备案的线路行车作业计划营运的；
（三）违反本条例第二十二条规定，装有空调设施的车辆未按照规定营运的；
（四）违反本条例第二十九条第二款规定，未按照规定标准配备监控设施的，或者未按照规定发送营运数据的；
（五）违反本条例第三十条第一款规定，发生安全事故未按照规定报告的；
（六）违反本条例第三十条第三款规定，营运车辆不符合要求的。
经营者有下列行为之一的，由市交通执法总队或者区交通执法机构责令改正或者限期改正，并可处以警告或者五百元以上五千元以下的罚款：
（一）违反本条例第二十条第一款规定，未将行车作业计划报备案的；
（二）违反本条例第二十三条规定，未在规定的站点或者核准的共用招呼站安排上下客的；
（三）违反本条例第二十八条规定，未按核准的营运收费标准收费，收费后不出具等额车票凭证的；
（四）违反本条例第三十一条规定，连续两个月内，经营者的驾驶员、乘务员、调度员违章率超过百分之二的。
经营者有下列行为之一的，由市交通执法总队或者区交通执法机构责令改正或者限期改正，并可处以一千元以上一万元以下的罚款：
（一）违反本条例第二十四条规定，擅自终止营运的；
（二）违反本条例第二十五条的第一款、第二款规定，擅自实施营运调整的；
（三）违反本条例第二十六条第一款规定，未公开告示营运调整情况的；
（四）违反本条例第二十七条规定，不服从统一调度的。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_af824487afce_49 := inBand 20000 200000
theorem rule_af824487afce_49 (fen : Nat) :
    check_af824487afce_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_af824487afce_49 19999, check_af824487afce_49 20000, check_af824487afce_49 200000, check_af824487afce_49 200001) =
    (false, true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第五十条　有下列行为之一的，由市交通执法总队或者区交通执法机构责令行为人改正或者限期改正，并可处以二千元以上二万元以下的罚款：
（一）违反本条例第三十五条第五款规定，经营者擅自将场站设施关闭或者移作他用的；
（二）违反本条例第三十六条第三款规定，经营者未按规定在线路起讫站点设置车辆调度、候车设施的；
（三）违反本条例第三十七条规定，经营者未按规定设置站牌的；
（四）违反本条例第三十八条第二款规定，站点日常管理单位未按照规定维护保养站点设施的；
（五）违反本条例第三十九条第一款规定，经营者在营运车辆上设置广告的位置、面积、色彩不符合公共汽车和电车营运管理要求的；
（六）违反本条例第三十九条第二款规定，在车厢内播放有声广告或者散发书面广告的；
（七）违反本条例第三十九条第三款规定，利用候车亭设置广告，广告总体面积超过候车亭立面的百分之四十的；
（八）违反本条例第四十条的第三款、第四款、第五款规定，危害电车供电设施安全的。行为人的违法行为造成财产损失的，还应当承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_af824487afce_50 := inBand 200000 2000000
theorem rule_af824487afce_50 (fen : Nat) :
    check_af824487afce_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_af824487afce_50 199999, check_af824487afce_50 200000, check_af824487afce_50 2000000, check_af824487afce_50 2000001) =
    (false, true, true, false) := by decide

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文
第十三条　具有下列情形之一的，不予聘用为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未查清的；
（二）受过治安管理处罚或者因其他违法行为受过行政拘留处罚的；
（三）因违纪违规被开除公职、辞退或者解聘的；
（四）被依法列为失信联合惩戒对象的；
（五）国家和本市规定不适合从事警务辅助工作的其他情形。
任一情形 · 「具有下列情形之一的，不予聘用为辅警：」
-/
def check_69c4d6e20a33_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_69c4d6e20a33_13 (x1 x2 x3 x4 x5 : Bool) :
    check_69c4d6e20a33_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_69c4d6e20a33_13, and_assoc]
example : (check_69c4d6e20a33_13 false false false false false, check_69c4d6e20a33_13 false false false false true, check_69c4d6e20a33_13 true false false false false) =
    (false, true, true) := by decide

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文
第四十四条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_69c4d6e20a33_44 := reached 20220801
theorem rule_69c4d6e20a33_44 (d : Nat) (h : check_69c4d6e20a33_44 d) (later : Nat) (le : d ≤ later) :
    check_69c4d6e20a33_44 later := reached_later h le
example : ¬ check_69c4d6e20a33_44 20220731 ∧ check_69c4d6e20a33_44 20220801 := by
  unfold check_69c4d6e20a33_44 reached
  decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十四条　违反本条例第三十条第一款规定，未按照规定从事养护作业的，由市或者区交通行政管理部门责令改正，处以一万元以上五万元以下的罚款；拒不改正的，吊销其资质证书。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a738fb39af4d_64 := inBand 1000000 5000000
theorem rule_a738fb39af4d_64 (fen : Nat) :
    check_a738fb39af4d_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a738fb39af4d_64 999999, check_a738fb39af4d_64 1000000, check_a738fb39af4d_64 5000000, check_a738fb39af4d_64 5000001) =
    (false, true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十七条　违反本条例第三十八条第一款、第三十九条第二款、第四十条第一款、第四十五条第一款、第四十九条第二款规定，有下列行为之一的，由市或者区交通行政管理部门责令其停止违法行为，可处以三万元以下的罚款：
（一）擅自占用或者挖掘公路和公路用地的；
（二）擅自在公路和公路用地范围内架设或者埋设管线的；
（三）擅自驾驶超重车辆通过公路桥梁的；
（四）除清除障碍物作业的车辆外的其他车辆在高速公路上拖拽故障车、肇事车的。
任一情形 · 「违反本条例第三十八条第一款、第三十九条第二款、第四十条第一款、第四十五条第一款、第四十九条第二款规定，有下列行为之一的，由市或者区交通行政管理部门责令其停止违法行为，可处以三万元以下的罚款：」
-/
def check_a738fb39af4d_67 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a738fb39af4d_67 (x1 x2 x3 x4 : Bool) :
    check_a738fb39af4d_67 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a738fb39af4d_67, and_assoc]
example : (check_a738fb39af4d_67 false false false false, check_a738fb39af4d_67 false false false true, check_a738fb39af4d_67 true false false false) =
    (false, true, true) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第十三条　单位因工作需要饲养犬只的，应当具备下列条件：
（一）有犬笼、犬舍和围墙等圈养设施；
（二）有看管犬只的专门人员；
（三）有健全的养犬安全管理制度；
（四）单位所在地在办公楼、居民小区以外。
全部条件 · 「单位因工作需要饲养犬只的，应当具备下列条件：」
-/
def check_bd4abe27c286_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bd4abe27c286_13 (x1 x2 x3 x4 : Bool) :
    check_bd4abe27c286_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bd4abe27c286_13, and_assoc]
example : (check_bd4abe27c286_13 true true true true, check_bd4abe27c286_13 true true true false, check_bd4abe27c286_13 false true true true) =
    (true, false, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第十五条　区、县公安部门应当自收到养犬登记申办材料之日起十个工作日内进行审核。符合条件的，准予登记，发放《养犬登记证》和犬牌；不符合条件的，不予登记并说明理由。
工作日数余量 · 「自收到养犬登记申办材料之日起十个工作日内」
-/
def check_bd4abe27c286_15 := remaining .workday 10
theorem rule_bd4abe27c286_15 (used : Nat) :
    (∃ r : Int, check_bd4abe27c286_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bd4abe27c286_15 .workday 9, check_bd4abe27c286_15 .workday 10, check_bd4abe27c286_15 .workday 11, check_bd4abe27c286_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第十六条　养犬人的居住地或者单位住所地变更的，应当自变更之日起十五日内持《养犬登记证》到现居住地或者单位住所地的区、县公安部门指定机构办理变更手续。
日数余量 · 「自变更之日起十五日内」
-/
def check_bd4abe27c286_16 := remaining .day 15
theorem rule_bd4abe27c286_16 (used : Nat) :
    (∃ r : Int, check_bd4abe27c286_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bd4abe27c286_16 .day 14, check_bd4abe27c286_16 .day 15, check_bd4abe27c286_16 .day 16, check_bd4abe27c286_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第十七条　有下列情形之一的，养犬人应当持《养犬登记证》到原办证机构办理注销手续：
（一）饲养的犬只死亡或者失踪的，应当自犬只死亡或者失踪之日起十五日内办理；
（二）放弃饲养犬只的，应当自送交他人饲养或者送交犬只收容所之日起十五日内办理。
犬只免疫有效期已满，养犬人未将犬只送至兽医主管部门指定地点接受狂犬病免疫接种的，由公安部门注销《养犬登记证》。
日数余量 · 「自犬只死亡或者失踪之日起十五日内」
-/
def check_bd4abe27c286_17 := remaining .day 15
theorem rule_bd4abe27c286_17 (used : Nat) :
    (∃ r : Int, check_bd4abe27c286_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bd4abe27c286_17 .day 14, check_bd4abe27c286_17 .day 15, check_bd4abe27c286_17 .day 16, check_bd4abe27c286_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第三十三条　经依法登记的走失犬只，犬只收容所应当自犬只被收容之日起三个工作日内通知养犬人认领。
养犬人应当自收到通知之日起五日内到犬只收容所认领。
工作日数余量 · 「自犬只被收容之日起三个工作日内」
-/
def check_bd4abe27c286_33 := remaining .workday 3
theorem rule_bd4abe27c286_33 (used : Nat) :
    (∃ r : Int, check_bd4abe27c286_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bd4abe27c286_33 .workday 2, check_bd4abe27c286_33 .workday 3, check_bd4abe27c286_33 .workday 4, check_bd4abe27c286_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第三十八条　从事犬只销售经营活动的，应当依法办理工商登记注册手续，并于领取营业执照后五日内到住所地的区、县动物卫生监督机构备案。
犬只销售前，应当凭动物防疫条件合格证、工商登记证明和相关免疫证明向动物卫生监督机构报检，经检疫合格取得检疫证明后方可销售。
犬龄满三个月但未接受狂犬病免疫接种的犬只禁止销售。
日数余量 · 「五日内」
-/
def check_bd4abe27c286_38 := remaining .day 5
theorem rule_bd4abe27c286_38 (used : Nat) :
    (∃ r : Int, check_bd4abe27c286_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_bd4abe27c286_38 .day 4, check_bd4abe27c286_38 .day 5, check_bd4abe27c286_38 .day 6, check_bd4abe27c286_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十二条　违反本条例第十一条规定，饲养未登记、年检犬只的，由公安部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款，并督促养犬人在规定的期限内进行登记、年检。逾期仍不登记、年检的，收容犬只。
违反本条例第二十六条第一款、第二十七条第一款规定，未将犬只送交其他个人、单位饲养或者犬只收容所的，由公安部门责令改正；拒不改正的收容犬只。
违反本条例第十二条第三款规定，个人饲养烈性犬只的，由公安部门收容犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bd4abe27c286_42 := inBand 100000 500000
theorem rule_bd4abe27c286_42 (fen : Nat) :
    check_bd4abe27c286_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bd4abe27c286_42 99999, check_bd4abe27c286_42 100000, check_bd4abe27c286_42 500000, check_bd4abe27c286_42 500001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十三条　违反本条例第二十二条第一、二、三项规定的，由公安部门责令改正，可以处二十元以上二百元以下罚款。
违反本条例第二十二条第四项规定的，由物业服务企业予以劝阻，居民委员会、村民委员会、业主委员会可以对其批评教育。
违反本条例第二十二条第五项规定的，由公安部门责令改正，可以处五百元以上二千元以下罚款。
违反本条例第二十二条第六项规定的，由城管执法部门责令改正；拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bd4abe27c286_43 := inBand 50000 200000
theorem rule_bd4abe27c286_43 (fen : Nat) :
    check_bd4abe27c286_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bd4abe27c286_43 49999, check_bd4abe27c286_43 50000, check_bd4abe27c286_43 200000, check_bd4abe27c286_43 200001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十四条　违反本条例第二十三条第一款规定，携带犬只进入禁止进入的场所或者公共交通工具且不听劝阻的，由公安部门责令改正，可以处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_bd4abe27c286_44 := inBand 2000 20000
theorem rule_bd4abe27c286_44 (fen : Nat) :
    check_bd4abe27c286_44 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_bd4abe27c286_44 1999, check_bd4abe27c286_44 2000, check_bd4abe27c286_44 20000, check_bd4abe27c286_44 20001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十五条　违反本条例第二十四条规定，犬吠影响他人正常生活的，由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_bd4abe27c286_45 := inBand 20000 50000
theorem rule_bd4abe27c286_45 (fen : Nat) :
    check_bd4abe27c286_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_bd4abe27c286_45 19999, check_bd4abe27c286_45 20000, check_bd4abe27c286_45 50000, check_bd4abe27c286_45 50001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十六条　违反本条例第二十五条第一款规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。养犬人驱使犬只伤害他人的，由公安部门处五日以上十日以下拘留，并处二百元以上五百元以下罚款；情节较轻的，处五日以下拘留或者五百元以下罚款；情节严重构成犯罪的，依法追究刑事责任。
违反本条例第二十五条第二款规定，不立即将被伤害人送至医疗机构诊治并先行支付医疗费用的，由公安部门吊销《养犬登记证》，收容犬只，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
犬只两次以上伤害他人或者一次伤害两人以上的，由公安部门吊销《养犬登记证》，收容犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bd4abe27c286_46 := inBand 100000 500000
theorem rule_bd4abe27c286_46 (fen : Nat) :
    check_bd4abe27c286_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bd4abe27c286_46 99999, check_bd4abe27c286_46 100000, check_bd4abe27c286_46 500000, check_bd4abe27c286_46 500001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十七条　违反本条例第二十七条第二款规定，遗弃犬只的，由公安部门处五百元以上二千元以下罚款，并吊销《养犬登记证》，收容犬只。养犬人五年内不得申请办理《养犬登记证》。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bd4abe27c286_47 := inBand 50000 200000
theorem rule_bd4abe27c286_47 (fen : Nat) :
    check_bd4abe27c286_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bd4abe27c286_47 49999, check_bd4abe27c286_47 50000, check_bd4abe27c286_47 200000, check_bd4abe27c286_47 200001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十八条　违反本条例第二十八条规定的，由动物卫生监督机构责令改正，并依法处理，所需处理费用由违法行为人承担，可以处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_bd4abe27c286_48 := inBand 30000 300000
theorem rule_bd4abe27c286_48 (fen : Nat) :
    check_bd4abe27c286_48 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_bd4abe27c286_48 29999, check_bd4abe27c286_48 30000, check_bd4abe27c286_48 300000, check_bd4abe27c286_48 300001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十九条　违反本条例第二十九条规定，未将需要无害化处理的死亡犬只送至指定的无害化处理场所进行处理的，由动物卫生监督机构责令无害化处理；拒不进行无害化处理的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以处三百元以上三千元以下罚款。
乱扔犬只尸体的，由城管执法部门责令改正，对个人处二十元以上二百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_bd4abe27c286_49 := inBand 30000 300000
theorem rule_bd4abe27c286_49 (fen : Nat) :
    check_bd4abe27c286_49 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_bd4abe27c286_49 29999, check_bd4abe27c286_49 30000, check_bd4abe27c286_49 300000, check_bd4abe27c286_49 300001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第五十条　违反本条例第三十七条规定，未取得动物防疫条件合格证开设犬只养殖场所的，由动物卫生监督机构责令改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
未取得动物诊疗许可证从事犬只诊疗活动的，由动物卫生监督机构责令停止诊疗活动，没收违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；违法所得一万元以上不足三万元的，并处一万元以上三万元以下罚款；没有违法所得或者违法所得不足一万元的，并处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bd4abe27c286_50 := inBand 100000 1000000
theorem rule_bd4abe27c286_50 (fen : Nat) :
    check_bd4abe27c286_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bd4abe27c286_50 99999, check_bd4abe27c286_50 100000, check_bd4abe27c286_50 1000000, check_bd4abe27c286_50 1000001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第五十二条　违反本条例第三十九条规定，在从事犬只寄养、美容等经营性活动中，犬只扰民的，由公安部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第三十九条规定，在从事犬只寄养、美容等经营性活动中，乱倒垃圾、污水、粪便等废弃物，破坏环境卫生的，由城管执法部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_bd4abe27c286_52 := inBand 20000 50000
theorem rule_bd4abe27c286_52 (fen : Nat) :
    check_bd4abe27c286_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_bd4abe27c286_52 19999, check_bd4abe27c286_52 20000, check_bd4abe27c286_52 50000, check_bd4abe27c286_52 50001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第五十三条　违反本条例第三十八条第一款和第四十条规定，不按照规定办理备案的，由动物卫生监督机构对单位处一千元以上三千元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_bd4abe27c286_53 := inBand 100000 300000
theorem rule_bd4abe27c286_53 (fen : Nat) :
    check_bd4abe27c286_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_bd4abe27c286_53 99999, check_bd4abe27c286_53 100000, check_bd4abe27c286_53 300000, check_bd4abe27c286_53 300001) =
    (false, true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第五十四条　违反本条例第四十条规定，参加展览、表演和比赛的犬只未附有检疫证明的，由动物卫生监督机构责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_bd4abe27c286_54 := inBand 100000 300000
theorem rule_bd4abe27c286_54 (fen : Nat) :
    check_bd4abe27c286_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_bd4abe27c286_54 99999, check_bd4abe27c286_54 100000, check_bd4abe27c286_54 300000, check_bd4abe27c286_54 300001) =
    (false, true, true, false) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第七十八条　养老服务从业人员不得有下列行为：
（一）谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_47edc0560861_78 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_47edc0560861_78 (x1 x2 x3 x4 : Bool) :
    check_47edc0560861_78 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_47edc0560861_78, and_assoc]
example : (check_47edc0560861_78 false false false false, check_47edc0560861_78 false false false true, check_47edc0560861_78 true false false false) =
    (false, true, true) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第一百零四条　违反本条例规定，养老服务机构未依法办理相关登记手续开展服务活动的，由民政、市场监管等部门依法查处。
违反本条例规定，养老服务机构有下列行为之一的，由民政部门责令改正，给予警告，并可处以二千元以上二万元以下罚款；情节严重的，处以二万元以上二十万元以下罚款：
（一）养老机构未建立入院评估制度或者未按照规定开展评估活动的；
（二）在养老服务机构内建造威胁老年人安全的建筑物和构筑物的；
（三）利用养老服务机构的场地、建筑物、设施，开展与养老服务宗旨无关活动的；
（四）配备人员的资格不符合规定的；
（五）安排未取得有效健康证明的护理员、餐饮服务人员上岗工作，或者未及时将患有影响老年人身体健康的疾病的护理员、餐饮服务人员调离岗位的；
（六）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（七）未按照有关强制性国家标准要求开展服务的；
（八）未依照规定预防和处置突发事件的；
（九）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的。
对有前款所列行为之一的养老服务机构，有关部门可以中止、取消有关扶持、优惠措施；情节严重的，追回已经减免的费用和发放的补助、补贴。养老服务机构经整改消除前款所列行为的，可以重新申请相关扶持、优惠措施。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_47edc0560861_104 := inBand 200000 2000000
theorem rule_47edc0560861_104 (fen : Nat) :
    check_47edc0560861_104 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_47edc0560861_104 199999, check_47edc0560861_104 200000, check_47edc0560861_104 2000000, check_47edc0560861_104 2000001) =
    (false, true, true, false) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第一百零六条　违反本条例规定，养老机构擅自暂停或者终止服务，未妥善安置入住老年人的，由实施备案的民政部门责令改正，并处以一万元以上十万元以下罚款；情节严重的，处以十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_47edc0560861_106 := inBand 1000000 10000000
theorem rule_47edc0560861_106 (fen : Nat) :
    check_47edc0560861_106 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_47edc0560861_106 999999, check_47edc0560861_106 1000000, check_47edc0560861_106 10000000, check_47edc0560861_106 10000001) =
    (false, true, true, false) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第一百零七条　违反本条例规定，未按照核准的规划要求配套建设社区养老服务设施，或者未经法定程序擅自改变养老服务设施建设用地用途的，由规划资源部门依法查处。
违反本条例规定，未经法定程序擅自改变养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，责令退回补贴资金和有关费用，处以一万元以上十万元以下罚款。
违反本条例规定，侵占、损坏、擅自拆除养老服务设施的，由民政部门责令限期改正；逾期不改正的，责令退回补贴资金和有关费用，处以十万元以上五十万元以下罚款；情节严重的，处以五十万元以上一百万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_47edc0560861_107 := inBand 1000000 10000000
theorem rule_47edc0560861_107 (fen : Nat) :
    check_47edc0560861_107 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_47edc0560861_107 999999, check_47edc0560861_107 1000000, check_47edc0560861_107 10000000, check_47edc0560861_107 10000001) =
    (false, true, true, false) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第七条　从事出版物批发业务的单位应当具备下列条件：
（一）已完成市场主体注册登记；
（二）市场主体注册登记的经营范围内含有出版物经营业务；
（三）有符合法律、法规规定的固定经营场所，经营场所面积合计不少于五十平方米；
（四）具备健全的管理制度并具有符合行业标准的信息管理系统。
全部条件 · 「从事出版物批发业务的单位应当具备下列条件：」
-/
def check_d51453dc2516_7 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_d51453dc2516_7 (x1 x2 x3 x4 : Bool) :
    check_d51453dc2516_7 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_d51453dc2516_7, and_assoc]
example : (check_d51453dc2516_7 true true true true, check_d51453dc2516_7 true true true false, check_d51453dc2516_7 false true true true) =
    (true, false, false) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第八条　从事出版物零售业务的单位、个人应当具备下列条件：
（一）已完成市场主体注册登记；
（二）市场主体注册登记的经营范围内含有出版物零售业务；
（三）有符合法律、法规规定的固定经营场所。
全部条件 · 「从事出版物零售业务的单位、个人应当具备下列条件：」
-/
def check_d51453dc2516_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_d51453dc2516_8 (x1 x2 x3 : Bool) :
    check_d51453dc2516_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_d51453dc2516_8, and_assoc]
example : (check_d51453dc2516_8 true true true, check_d51453dc2516_8 true true false, check_d51453dc2516_8 false true true) =
    (true, false, false) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第十二条　单位、个人从事出版物出租业务的，应当按照国家有关规定，到区负责出版管理的部门备案。
区负责出版管理的部门应当在十个工作日内向申请备案单位、个人出具备案回执。
工作日数余量 · 「十个工作日内」
-/
def check_d51453dc2516_12 := remaining .workday 10
theorem rule_d51453dc2516_12 (used : Nat) :
    (∃ r : Int, check_d51453dc2516_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d51453dc2516_12 .workday 9, check_d51453dc2516_12 .workday 10, check_d51453dc2516_12 .workday 11, check_d51453dc2516_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第十四条　出版物发行单位和个人在许可的经营范围内通过互联网开展出版物发行业务的，应当自开展网络发行业务后十五日内到原批准的市出版主管部门或者区负责出版管理的部门备案。
市出版主管部门或者区负责出版管理的部门应当在十个工作日内向备案单位、个人出具备案回执。
出版物发行单位和个人通过互联网开展出版物发行业务的，应当在网站或者网页的醒目位置标明出版物经营许可证编号、发证部门、备案编号，所经营出版物的名称、出版单位及标准书号、刊号、版号，其中属进口出版物的，还应当同时标明进口单位名称。
日数余量 · 「十五日内」
-/
def check_d51453dc2516_14 := remaining .day 15
theorem rule_d51453dc2516_14 (used : Nat) :
    (∃ r : Int, check_d51453dc2516_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d51453dc2516_14 .day 14, check_d51453dc2516_14 .day 15, check_d51453dc2516_14 .day 16, check_d51453dc2516_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第九条　从事客运服务的企业，必须符合下列条件：
（一）有符合规定要求的客运车辆和相应的资金；
（二）有符合规定要求的停车场地和经营场所；
（三）有符合规定要求的质检、安全等管理人员和驾驶员；
（四）有与经营方案相配套的经营管理制度。
全部条件 · 「从事客运服务的企业，必须符合下列条件：」
-/
def check_b73823c17155_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_b73823c17155_9 (x1 x2 x3 x4 : Bool) :
    check_b73823c17155_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_b73823c17155_9, and_assoc]
example : (check_b73823c17155_9 true true true true, check_b73823c17155_9 true true true false, check_b73823c17155_9 false true true true) =
    (true, false, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第十条　从事客运服务的个体工商户，必须符合下列条件：
（一）有符合规定要求的客运车辆和相应的资金；
（二）有符合规定要求的停车场地；
（三）有驾驶出租汽车二年以上的经历；
（四）有市交通行政管理部门等部门认可的出租汽车经营企业出具的接受委托管理的证明。
全部条件 · 「从事客运服务的个体工商户，必须符合下列条件：」
-/
def check_b73823c17155_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_b73823c17155_10 (x1 x2 x3 x4 : Bool) :
    check_b73823c17155_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_b73823c17155_10, and_assoc]
example : (check_b73823c17155_10 true true true true, check_b73823c17155_10 true true true false, check_b73823c17155_10 false true true true) =
    (true, false, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第十四条　从事客运服务的个体工商户聘用的驾驶员应当符合本条例第十一条的规定，并须自聘用之日起十日内向市运输管理处备案。
被聘用的驾驶员发生违反本条例的行为，聘用者应当承担相应的法律责任。
日数余量 · 「自聘用之日起十日内」
-/
def check_b73823c17155_14 := remaining .day 10
theorem rule_b73823c17155_14 (used : Nat) :
    (∃ r : Int, check_b73823c17155_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b73823c17155_14 .day 9, check_b73823c17155_14 .day 10, check_b73823c17155_14 .day 11, check_b73823c17155_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第二十一条　机场、火车站、客运码头、长途汽车站和其他客流集散的公共场所，以及新建居住区、经济技术开发区，应当设置出租汽车营业站及相应的停车场地。
进入出租汽车营业站营业的车辆应当服从调度和管理。
统一规划、建设的出租汽车营业站及相应的停车场地，需关闭或者改变用途的，应当经城市规划管理部门和公安部门批准，并自批准之日起十日内向市交通行政管理部门或者区交通行政管理部门备案。
日数余量 · 「自批准之日起十日内」
-/
def check_b73823c17155_21 := remaining .day 10
theorem rule_b73823c17155_21 (used : Nat) :
    (∃ r : Int, check_b73823c17155_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b73823c17155_21 .day 9, check_b73823c17155_21 .day 10, check_b73823c17155_21 .day 11, check_b73823c17155_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第二十四条　客运服务驾驶员不得拒绝乘客的运送要求，有下列行为之一的属拒绝运送乘客的行为：
（一）所驾驶的车辆开启空车标志灯后，遇乘客招手，停车后不载客的；
（二）所驾驶的车辆开启空车标志灯后，在营业站内不服从调派的；
（三）所驾驶的车辆开启空车标志灯后，在客运集散点或者道路边待租时拒绝载客的；
（四）载客营运途中无正当理由中断服务的。
任一情形 · 「客运服务驾驶员不得拒绝乘客的运送要求，有下列行为之一的属拒绝运送乘客的行为：」
-/
def check_b73823c17155_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b73823c17155_24 (x1 x2 x3 x4 : Bool) :
    check_b73823c17155_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b73823c17155_24, and_assoc]
example : (check_b73823c17155_24 false false false false, check_b73823c17155_24 false false false true, check_b73823c17155_24 true false false false) =
    (false, true, true) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第三十九条　市运输管理处或者区运输管理机构接受投诉后，应当在接受之日起一个月内处理完毕，但情况复杂的，可以在三个月内处理完毕。
经营者接受投诉后，应当在接受之日起十日内作出答复。对答复有异议的，可以向市运输管理处或者区运输管理机构投诉。
日数余量 · 「十日内」
-/
def check_b73823c17155_39 := remaining .day 10
theorem rule_b73823c17155_39 (used : Nat) :
    (∃ r : Int, check_b73823c17155_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b73823c17155_39 .day 9, check_b73823c17155_39 .day 10, check_b73823c17155_39 .day 11, check_b73823c17155_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第四十三条　对经营者违反本条例的行为，由市交通执法总队、区交通执法机构按照下列规定给予处罚：
（一）违反第九条，第十条，第十二条的，责令限期整改；
（二）违反第十六条，第十七条第二款，第二十一条第二款，第三十三条，第三十九条第二款，第四十条的，责令其改正，可处二百元以上二千元以下罚款；
（三）违反第十七条第一款，第十八条第三款的，责令其改正，可处二千元以上五千元以下罚款；
（四）违反第十九条第一款，第三十二条第（一）、（二）、（三）项的，没收其非法所得，可并处一千元以上五千元以下罚款；
（五）违反第二十一条第三款的，责令其限期改正；逾期不改正的，可处一百元以上一千元以下罚款。
经营者违反第三十条，第三十一条，第三十二条第（四）、（五）项的，按照法律、法规的有关规定给予处罚。
经营者违反本条例情节严重的，由市交通执法总队、区交通执法机构责令其部分或者全部车辆暂停营业十五天以下，或者由市交通行政管理部门、区交通行政管理部门取消其出租汽车的经营资格。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b73823c17155_43 := inBand 20000 200000
theorem rule_b73823c17155_43 (fen : Nat) :
    check_b73823c17155_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b73823c17155_43 19999, check_b73823c17155_43 20000, check_b73823c17155_43 200000, check_b73823c17155_43 200001) =
    (false, true, true, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第四十四条　对客运服务驾驶员违反本条例的行为，由市交通执法总队、区交通执法机构按照下列规定给予处罚：
（一）违反第十三条第四款的，责令其立即改正，可并处二百元罚款；
（二）违反第十九条第一款，第二十三条第（四）、（五）、（六）项的，没收其非法所得，可并处二百元以上二千元以下罚款；
（三）违反第二十一条第二款，第二十三条第（一）、（二）、（三）、（七）项的，责令其改正，可并处警告或者五十元以上二百元以下罚款；
（四）违反第二十四条的，责令其暂停营业十五天，并处二百元罚款。
驾驶员违反本条例情节严重的，由市交通执法总队、区交通执法机构责令其暂停营业十五天以下，或者取消其客运服务的营运资格。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b73823c17155_44 := inBand 20000 200000
theorem rule_b73823c17155_44 (fen : Nat) :
    check_b73823c17155_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b73823c17155_44 19999, check_b73823c17155_44 20000, check_b73823c17155_44 200000, check_b73823c17155_44 200001) =
    (false, true, true, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第四十五条　对违反第二十二条的营业站调度员，由市交通执法总队、区交通执法机构责令其改正，可并处二十元以上一百元以下罚款；情节严重的，取消其调度资格。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b73823c17155_45 := inBand 2000 10000
theorem rule_b73823c17155_45 (fen : Nat) :
    check_b73823c17155_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b73823c17155_45 1999, check_b73823c17155_45 2000, check_b73823c17155_45 10000, check_b73823c17155_45 10001) =
    (false, true, true, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第四十七条　用户违反第三十六条的，由市交通执法总队、区交通执法机构责令其改正，没收非法所得，可并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_b73823c17155_47 := inBand 100000 300000
theorem rule_b73823c17155_47 (fen : Nat) :
    check_b73823c17155_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b73823c17155_47 99999, check_b73823c17155_47 100000, check_b73823c17155_47 300000, check_b73823c17155_47 300001) =
    (false, true, true, false) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第四十八条　擅自从事出租汽车客运服务的，由市交通执法总队、区交通执法机构没收其非法所得，并处二千元以上五万元以下罚款。
有前款规定的违反行为的，市或者区交通行政管理部门可以将车辆扣押，并且出具扣押证明。扣押后按期履行行政处罚决定的，市或者区交通行政管理部门应当立即解除扣押，并归还扣押的车辆；逾期不履行行政处罚决定的，市或者区交通行政管理部门可以将扣押的车辆按照有关规定拍卖。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_b73823c17155_48 := inBand 200000 5000000
theorem rule_b73823c17155_48 (fen : Nat) :
    check_b73823c17155_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_b73823c17155_48 199999, check_b73823c17155_48 200000, check_b73823c17155_48 5000000, check_b73823c17155_48 5000001) =
    (false, true, true, false) := by decide

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文
第三十五条　违反本条例第十六条第三款规定，狂犬病免疫点未建立狂犬病免疫档案，未记录相关信息，或者未出具统一制式狂犬病免疫证明的，由区动物防疫主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_64662c6e796e_35 := inBand 300000 3000000
theorem rule_64662c6e796e_35 (fen : Nat) :
    check_64662c6e796e_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_64662c6e796e_35 299999, check_64662c6e796e_35 300000, check_64662c6e796e_35 3000000, check_64662c6e796e_35 3000001) =
    (false, true, true, false) := by decide

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文
第三十六条　违反本条例第二十五条第一款规定，未经本市指定通道运载动物产品进入本市的，由动物防疫主管部门对承运人处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
违反本条例第二十五条第一款规定，接收未经指定通道检查的动物、动物产品的，由动物防疫主管部门对接收单位或者个人予以警告，并处一万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_64662c6e796e_36 := inBand 500000 1000000
theorem rule_64662c6e796e_36 (fen : Nat) :
    check_64662c6e796e_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_64662c6e796e_36 499999, check_64662c6e796e_36 500000, check_64662c6e796e_36 1000000, check_64662c6e796e_36 1000001) =
    (false, true, true, false) := by decide

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文
第三十七条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_64662c6e796e_37 := reached 20221201
theorem rule_64662c6e796e_37 (d : Nat) (h : check_64662c6e796e_37 d) (later : Nat) (le : d ≤ later) :
    check_64662c6e796e_37 later := reached_later h le
example : ¬ check_64662c6e796e_37 20221130 ∧ check_64662c6e796e_37 20221201 := by
  unfold check_64662c6e796e_37 reached
  decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十一条　有下列情形之一的，劳动者可以随时通知用人单位解除劳动合同：
（一）在试用期内的；
（二）用人单位以暴力、威胁或者非法限制人身自由的手段强迫劳动的；
（三）用人单位未按照劳动合同约定支付劳动报酬或者提供劳动条件的。
任一情形 · 「有下列情形之一的，劳动者可以随时通知用人单位解除劳动合同：」
-/
def check_0c5515efa38c_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0c5515efa38c_31 (x1 x2 x3 : Bool) :
    check_0c5515efa38c_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0c5515efa38c_31, and_assoc]
example : (check_0c5515efa38c_31 false false false, check_0c5515efa38c_31 false false true, check_0c5515efa38c_31 true false false) =
    (false, true, true) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十三条　劳动者有下列情形之一的，用人单位可以随时解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）严重违反劳动纪律或者用人单位规章制度的；
（三）严重失职，营私舞弊，对用人单位利益造成重大损害的；
（四）被依法追究刑事责任的；
（五）法律、法规规定的其他情形。
任一情形 · 「劳动者有下列情形之一的，用人单位可以随时解除劳动合同：」
-/
def check_0c5515efa38c_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0c5515efa38c_33 (x1 x2 x3 x4 x5 : Bool) :
    check_0c5515efa38c_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0c5515efa38c_33, and_assoc]
example : (check_0c5515efa38c_33 false false false false false, check_0c5515efa38c_33 false false false false true, check_0c5515efa38c_33 true false false false false) =
    (false, true, true) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十四条　劳动者有下列情形之一的，用人单位不得依据本条例第三十二条、第三十五条的规定解除劳动合同：
（一）患职业病或者因工负伤并被确认丧失或者部分丧失劳动能力的；
（二）患病或者负伤，在规定的医疗期内的；
（三）女职工在孕期、产期、哺乳期内的；
（四）法律、法规规定的其他情形。
任一情形 · 「劳动者有下列情形之一的，用人单位不得依据本条例第三十二条、第三十五条的规定解除劳动合同：」
-/
def check_0c5515efa38c_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c5515efa38c_34 (x1 x2 x3 x4 : Bool) :
    check_0c5515efa38c_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c5515efa38c_34, and_assoc]
example : (check_0c5515efa38c_34 false false false false, check_0c5515efa38c_34 false false false true, check_0c5515efa38c_34 true false false false) =
    (false, true, true) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文
第六十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_ce5b2d44e722_66 := reached 20250301
theorem rule_ce5b2d44e722_66 (d : Nat) (h : check_ce5b2d44e722_66 d) (later : Nat) (le : d ≤ later) :
    check_ce5b2d44e722_66 later := reached_later h le
example : ¬ check_ce5b2d44e722_66 20250228 ∧ check_ce5b2d44e722_66 20250301 := by
  unfold check_ce5b2d44e722_66 reached
  decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第四十条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_99fe222c87bb_40 := reached 20260101
theorem rule_99fe222c87bb_40 (d : Nat) (h : check_99fe222c87bb_40 d) (later : Nat) (le : d ≤ later) :
    check_99fe222c87bb_40 later := reached_later h le
example : ¬ check_99fe222c87bb_40 20251231 ∧ check_99fe222c87bb_40 20260101 := by
  unfold check_99fe222c87bb_40 reached
  decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文
第十条　建成三十年以上，并有下列情形之一的建筑，可以确定为优秀历史建筑：
（一）建筑样式、施工工艺和工程技术具有建筑艺术特色和科学研究价值；
（二）反映上海地域建筑历史文化特点；
（三）著名建筑师的代表作品；
（四）与重要历史事件、革命运动或者著名人物有关的建筑；
（五）在我国产业发展史上具有代表性的作坊、商铺、厂房和仓库；
（六）其他具有历史文化意义的建筑。
任一情形 · 「建成三十年以上，并有下列情形之一的建筑，可以确定为优秀历史建筑：」
-/
def check_2fb566997ab1_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2fb566997ab1_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2fb566997ab1_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2fb566997ab1_10, and_assoc]
example : (check_2fb566997ab1_10 false false false false false false, check_2fb566997ab1_10 false false false false false true, check_2fb566997ab1_10 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文
第三十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_13ae36e893e8_35 := reached 20220101
theorem rule_13ae36e893e8_35 (d : Nat) (h : check_13ae36e893e8_35 d) (later : Nat) (le : d ≤ later) :
    check_13ae36e893e8_35 later := reached_later h le
example : ¬ check_13ae36e893e8_35 20211231 ∧ check_13ae36e893e8_35 20220101 := by
  unfold check_13ae36e893e8_35 reached
  decide

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文
第二十四条　发展规划草案报同级党委、人民政府审议后，由人民政府按照程序提请本级人民代表大会审查和批准，并附送草案编制说明、上一规划期发展规划实施情况总结评估报告等材料。在提请本级人民代表大会审查和批准前，发展改革部门应当按照规定将发展规划草案以及相关材料送本级人民代表大会财政经济委员会开展初步审查。
列入规划编制目录清单的专项规划、区域规划，草案报请本级人民政府批准，需要报国家有关部门批准的，按照有关规定执行。根据本条例第十七条第三款规定经备案的专项规划、区域规划，草案按照上级有关部门或者本级人民政府的要求报请批准。本市与国家有关部门联合编制的专项规划、区域规划，草案根据国家有关规定报请批准。专项规划、区域规划应当在批准后二十个工作日内向社会公布，及时开展宣传解读，法律、法规另有规定或者涉及国家秘密的除外。
工作日数余量 · 「二十个工作日内」
-/
def check_0cdb7b1f3301_24 := remaining .workday 20
theorem rule_0cdb7b1f3301_24 (used : Nat) :
    (∃ r : Int, check_0cdb7b1f3301_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_0cdb7b1f3301_24 .workday 19, check_0cdb7b1f3301_24 .workday 20, check_0cdb7b1f3301_24 .workday 21, check_0cdb7b1f3301_24 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文
第四十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_0cdb7b1f3301_40 := reached 20250701
theorem rule_0cdb7b1f3301_40 (d : Nat) (h : check_0cdb7b1f3301_40 d) (later : Nat) (le : d ≤ later) :
    check_0cdb7b1f3301_40 later := reached_later h le
example : ¬ check_0cdb7b1f3301_40 20250630 ∧ check_0cdb7b1f3301_40 20250701 := by
  unfold check_0cdb7b1f3301_40 reached
  decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文
第二十条　禁止移植一级保护的古树以及树龄在一百年以上的名木。
因城市重大基础设施建设，确需移植树龄在一百年以下的名木或者二级保护的古树的，应当向市绿化行政管理部门提出申请。市绿化行政管理部门应当自收到申请之日起十个工作日内提出审查意见，并报市人民政府批准。
因市重大工程项目或者城市基础设施建设，需要移植古树后续资源的，应当向区管理古树名木的部门提出申请。区管理古树名木的部门应当自收到申请之日起五个工作日内提出审查意见，并报市绿化行政管理部门批准。市绿化行政管理部门应当自收到审查意见之日起五个工作日内作出审批决定，并通知区管理古树名木的部门。
古树、名木和古树后续资源的移植和移植后五年内的养护，应当由专业的绿化养护单位进行。古树、名木和古树后续资源的移植费用以及移植后五年内的养护费用，由建设单位承担。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_494cf19965a3_20 := remaining .workday 10
theorem rule_494cf19965a3_20 (used : Nat) :
    (∃ r : Int, check_494cf19965a3_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_494cf19965a3_20 .workday 9, check_494cf19965a3_20 .workday 10, check_494cf19965a3_20 .workday 11, check_494cf19965a3_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文
第二十二条　禁止下列损害古树、名木和古树后续资源的行为：
（一）砍伐；
（二）剥损树皮、攀折树枝或者刻划、敲钉；
（三）借用树干做支撑物，在树上悬挂或者缠绕其他物品；
（四）损坏古树、名木和古树后续资源的支撑、围栏、避雷针、标牌或者排水沟等相关保护设施；
（五）其他影响古树、名木和古树后续资源正常生长的行为。
禁止行为 · 「禁止下列损害古树、名木和古树后续资源的行为：」
-/
def check_494cf19965a3_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_494cf19965a3_22 (x1 x2 x3 x4 x5 : Bool) :
    check_494cf19965a3_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_494cf19965a3_22, and_assoc]
example : (check_494cf19965a3_22 false false false false false, check_494cf19965a3_22 false false false false true, check_494cf19965a3_22 true false false false false) =
    (false, true, true) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文
第二十五条　违反本条例规定，有下列情形之一的，由市绿化行政管理部门或者区管理古树名木的部门或者市绿化监察大队按照下列规定予以处罚：
（一）违反本条例第十三条第一款规定，在保护区内不采取措施保持土壤的透水、透气性，或者从事损害古树、名木和古树后续资源正常生长活动的，责令其限期改正，可以并处三百元以上三千元以下的罚款；造成树木严重损伤的，处二千元以上二万元以下的罚款；造成树木死亡的，每株处五千元以上五万元以下的罚款。
（二）违反本条例第十三条第二款规定，建设单位未按照保护要求实施保护的，责令其限期改正；造成树木死亡的，每株处五千元以上五万元以下的罚款。
（三）违反本条例第十六条第二款规定，不按照养护技术标准进行养护的，责令其限期改正；逾期不改正的，处三百元以上三千元以下的罚款；造成树木死亡的，每株处三千元以上三万元以下的罚款。
（四）违反本条例第二十条第一款、第二款、第三款规定，移植一级保护的古树或者树龄在一百年以上的名木的，每株处一万元以上十万元以下的罚款；未经批准移植树龄在一百年以下的名木或者二级保护的古树的，每株处五千元以上五万元以下的罚款；未经批准移植古树后续资源的，每株处二千元以上二万元以下的罚款；未经批准进行移植并造成树木死亡的，以砍伐论处。
（五）违反本条例第二十一条规定，危害古树、名木和古树后续资源正常生长的，责令其限期改正；逾期不改正的，处五百元以上五千元以下的罚款；造成树木死亡的，每株处五千元以上五万元以下的罚款。
（六）违反本条例第二十二条第（一）项规定，砍伐一级保护的古树、名木的，每株处三万元以上三十万元以下的罚款；砍伐二级保护的古树的，每株处二万元以上二十万元以下的罚款；砍伐古树后续资源的，每株处一万元以上十万元以下的罚款。
（七）违反本条例第二十二条第（二）项、第（三）项、第（四）项、第（五）项规定，损害古树、名木和古树后续资源的，责令其限期改正，可以并处三百元以上三千元以下的罚款；造成树木死亡的，每株处五千元以上五万元以下的罚款。
（八）违反本条例第二十四条第三款规定，树木死亡未经核实注销擅自处理的，处一千元以上一万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_494cf19965a3_25 := inBand 300000 3000000
theorem rule_494cf19965a3_25 (fen : Nat) :
    check_494cf19965a3_25 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_494cf19965a3_25 299999, check_494cf19965a3_25 300000, check_494cf19965a3_25 3000000, check_494cf19965a3_25 3000001) =
    (false, true, true, false) := by decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文
第二十五条　市和区人民政府有关部门及其工作人员违反本规定，有下列行为之一的，由上级主管部门或者监察机关对直接负责的主管人员和其他责任人员，依法给予处分：
（一）未依法处理台湾同胞、台湾同胞投资企业投诉事项的；
（二）未按照本规定向台湾同胞投资信息公共服务平台提供信息数据的；
（三）违法对台湾同胞投资企业实施检查的；
（四）违法强制或者变相强制台湾同胞投资企业参加各类培训、评比、鉴定、考核活动的；
（五）违法向台湾同胞投资企业摊派或者另立收费项目、提高收费标准的；
（六）违法对台湾同胞投资者的投资或者动产、不动产实行征收、征用的。
任一情形 · 「市和区人民政府有关部门及其工作人员违反本规定，有下列行为之一的，由上级主管部门或者监察机关对直接负责的主管人员和其他责任人员，依法给予处分：」
-/
def check_be7c0a20b66a_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_be7c0a20b66a_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_be7c0a20b66a_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_be7c0a20b66a_25, and_assoc]
example : (check_be7c0a20b66a_25 false false false false false false, check_be7c0a20b66a_25 false false false false false true, check_be7c0a20b66a_25 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第十五条　司法鉴定机构在本市行政区域内设立的分支机构，应当符合本条例第十一条规定的条件，并按照本条例第十三条规定的程序，经市司法行政部门审核登记后，方可依法开展司法鉴定活动。
本市司法鉴定机构在本市行政区域外设立分支机构的，经分支机构住所地的省级司法行政部门审核登记后三十日内，向市司法行政部门备案。
日数余量 · 「三十日内」
-/
def check_48d2c42b3aa9_15 := remaining .day 30
theorem rule_48d2c42b3aa9_15 (used : Nat) :
    (∃ r : Int, check_48d2c42b3aa9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_48d2c42b3aa9_15 .day 29, check_48d2c42b3aa9_15 .day 30, check_48d2c42b3aa9_15 .day 31, check_48d2c42b3aa9_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第十六条　司法鉴定机构有下列情形之一的，应当依法办理注销登记手续：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者停止执业一年以上的；
（三）登记事项发生变化，不符合登记条件的；
（四）司法鉴定许可证有效期届满未申请延续的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，应当依法办理注销登记手续：」
-/
def check_48d2c42b3aa9_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_48d2c42b3aa9_16 (x1 x2 x3 x4 x5 : Bool) :
    check_48d2c42b3aa9_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_48d2c42b3aa9_16, and_assoc]
example : (check_48d2c42b3aa9_16 false false false false false, check_48d2c42b3aa9_16 false false false false true, check_48d2c42b3aa9_16 true false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第十七条　司法鉴定人有下列情形之一的，应当依法办理注销登记手续：
（一） 依法申请终止司法鉴定活动或者停止执业一年以上的；
（二）死亡或者丧失行为能力的；
（三）司法鉴定人执业证有效期届满未申请延续的；
（四）所在司法鉴定机构注销或者被撤销的；
（五）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（六）受到开除公职处分的；
（七）相关行业的执业资格被撤销的；
（八）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，应当依法办理注销登记手续：」
-/
def check_48d2c42b3aa9_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_48d2c42b3aa9_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_48d2c42b3aa9_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_48d2c42b3aa9_17, and_assoc]
example : (check_48d2c42b3aa9_17 false false false false false false false false, check_48d2c42b3aa9_17 false false false false false false false true, check_48d2c42b3aa9_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第二十四条　司法鉴定委托事项有下列情形之一的，司法鉴定机构不得受理：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）办案机关就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）其他不符合法律、法规规定的情形。
任一情形 · 「司法鉴定委托事项有下列情形之一的，司法鉴定机构不得受理：」
-/
def check_48d2c42b3aa9_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_48d2c42b3aa9_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_48d2c42b3aa9_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_48d2c42b3aa9_24, and_assoc]
example : (check_48d2c42b3aa9_24 false false false false false false false, check_48d2c42b3aa9_24 false false false false false false true, check_48d2c42b3aa9_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第四十五条　投诉事项有下列情形之一的，司法行政部门或者行业主管部门不予受理：
（一）投诉事项已经司法行政部门、相关行业主管部门处理，或者经行政复议、行政诉讼结案，且没有新的事实和证据的；
（二）对办案机关是否采信鉴定意见有异议的；
（三） 鉴定意见已被审判机关生效法律文书作为证据采纳的；
（四）仅对鉴定意见有异议的；
（五）对司法鉴定程序规则及司法鉴定标准、技术规范的规定有异议的；
（六）投诉事项不属于违反司法鉴定管理规定的。
任一情形 · 「投诉事项有下列情形之一的，司法行政部门或者行业主管部门不予受理：」
-/
def check_48d2c42b3aa9_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_48d2c42b3aa9_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_48d2c42b3aa9_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_48d2c42b3aa9_45, and_assoc]
example : (check_48d2c42b3aa9_45 false false false false false false, check_48d2c42b3aa9_45 false false false false false true, check_48d2c42b3aa9_45 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第四十八条　司法鉴定机构有下列情形之一的，由市司法行政部门责令改正，没收违法所得，并处以警告：
（一）超出登记的司法鉴定业务范围开展司法鉴定活动的；
（二）授意或者放任司法鉴定人违反司法鉴定程序、标准进行鉴定的；
（三）在登记执业场所外擅自开展受理、代办、采样等活动的；
（四）违反鉴定材料保管、档案管理、保密规定的；
（五）涂改、转让、出租、出借司法鉴定许可证的；
（六）有支付回扣、介绍费，进行虚假宣传等不正当行为的；
（七）法律、法规、部门规章规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，由市司法行政部门责令改正，没收违法所得，并处以警告：」
-/
def check_48d2c42b3aa9_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_48d2c42b3aa9_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_48d2c42b3aa9_48 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_48d2c42b3aa9_48, and_assoc]
example : (check_48d2c42b3aa9_48 false false false false false false false, check_48d2c42b3aa9_48 false false false false false false true, check_48d2c42b3aa9_48 true false false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第四十九条　司法鉴定人有下列情形之一的，由市司法行政部门责令改正，没收违法所得，并处以警告：
（一）超出登记的司法鉴定执业类别开展司法鉴定活动的；
（二）同时在两个以上司法鉴定机构执业的；
（三）私自接受司法鉴定委托的；
（四）违反司法鉴定程序、标准进行鉴定的；
（五）违反回避规定的；
（六）涂改、转让、出租、出借司法鉴定人执业证的；
（七）法律、法规、部门规章规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，由市司法行政部门责令改正，没收违法所得，并处以警告：」
-/
def check_48d2c42b3aa9_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_48d2c42b3aa9_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_48d2c42b3aa9_49 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_48d2c42b3aa9_49, and_assoc]
example : (check_48d2c42b3aa9_49 false false false false false false false, check_48d2c42b3aa9_49 false false false false false false true, check_48d2c42b3aa9_49 true false false false false false false) =
    (false, true, true) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第五十六条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_48d2c42b3aa9_56 := reached 20200501
theorem rule_48d2c42b3aa9_56 (d : Nat) (h : check_48d2c42b3aa9_56 d) (later : Nat) (le : d ≤ later) :
    check_48d2c42b3aa9_56 later := reached_later h le
example : ¬ check_48d2c42b3aa9_56 20200430 ∧ check_48d2c42b3aa9_56 20200501 := by
  unfold check_48d2c42b3aa9_56 reached
  decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文
第三十二条　市场经营管理者违反本条例第二十四条关于商品交易市场歇业或者终止营业的规定，以零售为主的商品交易市场未提前三个月在市场入口处张贴公示的，由区市场监督管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4f1af66b8aff_32 := inBand 100000 1000000
theorem rule_4f1af66b8aff_32 (fen : Nat) :
    check_4f1af66b8aff_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4f1af66b8aff_32 99999, check_4f1af66b8aff_32 100000, check_4f1af66b8aff_32 1000000, check_4f1af66b8aff_32 1000001) =
    (false, true, true, false) := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文
第三十三条　场内经营者违反本条例第二十八条规定，经营涉及人体健康、生命安全的商品以及重要的生产资料商品未建立购销台账或者索取供货方合格证明的，由市场监督管理部门责令改正，并可处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_4f1af66b8aff_33 := inBand 100000 500000
theorem rule_4f1af66b8aff_33 (fen : Nat) :
    check_4f1af66b8aff_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4f1af66b8aff_33 99999, check_4f1af66b8aff_33 100000, check_4f1af66b8aff_33 500000, check_4f1af66b8aff_33 500001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第四十九条　违反本条例第十九条第三款规定，加油站、储油库等的所有者或者经营者未采取有效的防渗漏措施或者未进行防渗漏监测的，由生态环境部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，由生态环境部门依法处理。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8b94bdea824c_49 := inBand 2000000 20000000
theorem rule_8b94bdea824c_49 (fen : Nat) :
    check_8b94bdea824c_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8b94bdea824c_49 1999999, check_8b94bdea824c_49 2000000, check_8b94bdea824c_49 20000000, check_8b94bdea824c_49 20000001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第五十条　违反本条例第三十二条第一款规定，受委托从事土壤污染风险管控和修复活动的单位未按照有关技术规范开展调查、评估活动的，由生态环境部门责令改正，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8b94bdea824c_50 := inBand 10000000 20000000
theorem rule_8b94bdea824c_50 (fen : Nat) :
    check_8b94bdea824c_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8b94bdea824c_50 9999999, check_8b94bdea824c_50 10000000, check_8b94bdea824c_50 20000000, check_8b94bdea824c_50 20000001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第五十一条　违反本条例第三十三条第二项规定，修复施工单位、运输单位或者接收单位未按照规定填写、运行污染土壤转运联单的，由生态环境部门责令改正，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8b94bdea824c_51 := inBand 10000000 50000000
theorem rule_8b94bdea824c_51 (fen : Nat) :
    check_8b94bdea824c_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8b94bdea824c_51 9999999, check_8b94bdea824c_51 10000000, check_8b94bdea824c_51 50000000, check_8b94bdea824c_51 50000001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第五十二条　违反本条例第三十五条第一款规定，土地使用权人未按照规定进行土壤污染状况调查的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款；依法符合代履行情形的，由生态环境部门依法处理；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8b94bdea824c_52 := inBand 2000000 20000000
theorem rule_8b94bdea824c_52 (fen : Nat) :
    check_8b94bdea824c_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8b94bdea824c_52 1999999, check_8b94bdea824c_52 2000000, check_8b94bdea824c_52 20000000, check_8b94bdea824c_52 20000001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第五十五条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_8b94bdea824c_55 := reached 20231001
theorem rule_8b94bdea824c_55 (d : Nat) (h : check_8b94bdea824c_55 d) (later : Nat) (le : d ≤ later) :
    check_8b94bdea824c_55 later := reached_later h le
example : ¬ check_8b94bdea824c_55 20230930 ∧ check_8b94bdea824c_55 20231001 := by
  unfold check_8b94bdea824c_55 reached
  decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文
第三十八条　违反本条例有关规定的，按照下列规定处理：
（一）擅自命名、更名门弄号以外的地名，或者未作如实申报的，由市或者区、县地名办责令限期改正。其中，擅自命名、更名开发区、建筑物、构筑物名称，或者未作如实申报，逾期未改正的，处以三千元以上三万元以下的罚款。
（二）擅自确定、更改门弄号的，由市或者区、县公安部门责令限期改正；逾期未改正的，处以三百元以上三千元以下的罚款。
（三）擅自移动、拆除门弄号牌，或者影响正常使用，或者造成损坏的，由市或者区、县公安部门责令限期改正；逾期未改正的，处以警告或者五十元以下的罚款。造成经济损失的，应当依法赔偿。
（四）擅自移动、拆除门弄号牌以外的地名标志，或者影响正常使用，或者造成损坏的，由市或者区、县地名办责令限期改正；逾期未改正的，处以警告或者五百元以下的罚款。造成经济损失的，应当依法赔偿。
（五）应当更名的建筑物、构筑物名称，逾期不办理更名手续的，由市或者区、县地名办处以警告或者三百元以上三千元以下的罚款。
（六）违反第二十七条、第三十三条、第三十四条、第三十五条第一款、第三十六条规定的，由市或者区、县地名办责令限期改正；逾期不改正的，可处警告或者五百元以下罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_ca0bdcdcb82c_38 := inBand 300000 3000000
theorem rule_ca0bdcdcb82c_38 (fen : Nat) :
    check_ca0bdcdcb82c_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_ca0bdcdcb82c_38 299999, check_ca0bdcdcb82c_38 300000, check_ca0bdcdcb82c_38 3000000, check_ca0bdcdcb82c_38 3000001) =
    (false, true, true, false) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第三十五条　擅自设立地方金融组织或者非法从事地方金融组织的业务活动的，由市地方金融监管部门责令停业并没收违法所得；违法所得五十万元以上的，处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五十万元的，处五十万元以上二百五十万元以下的罚款。对相关责任人处二十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上二百五十万元以下的罚款」
-/
def check_973b23b2ff80_35 := inBand 50000000 250000000
theorem rule_973b23b2ff80_35 (fen : Nat) :
    check_973b23b2ff80_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 200000000 :=
  offset_iff 50000000 250000000 fen (by decide)
example : (check_973b23b2ff80_35 49999999, check_973b23b2ff80_35 50000000, check_973b23b2ff80_35 250000000, check_973b23b2ff80_35 250000001) =
    (false, true, true, false) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第三十六条　地方金融组织违反本条例第十条第一款规定，未按照要求对相关事项进行备案的，或者违反本条例第十四条规定，未按照要求报送经营信息的，由市地方金融监管部门责令限期改正，处一万元以上五万元以下的罚款。
地方金融组织违反本条例第十五条规定，未按照要求在规定期限内报告重大风险事件的，或者违反本条例第三十二条第一款规定，在发生风险事件时未立即采取相应措施的，由市地方金融监管部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_973b23b2ff80_36 := inBand 5000000 20000000
theorem rule_973b23b2ff80_36 (fen : Nat) :
    check_973b23b2ff80_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_973b23b2ff80_36 4999999, check_973b23b2ff80_36 5000000, check_973b23b2ff80_36 20000000, check_973b23b2ff80_36 20000001) =
    (false, true, true, false) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第三十七条　地方金融组织违反本条例第十八条规定，由市地方金融监管部门责令限期改正，没收违法所得，处五十万元以上二百五十万元以下的罚款；情节严重的，依法责令停业或者吊销许可证件、取消试点资格。
罚款区间 · 「五十万元以上二百五十万元以下的罚款」
-/
def check_973b23b2ff80_37 := inBand 50000000 250000000
theorem rule_973b23b2ff80_37 (fen : Nat) :
    check_973b23b2ff80_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 200000000 :=
  offset_iff 50000000 250000000 fen (by decide)
example : (check_973b23b2ff80_37 49999999, check_973b23b2ff80_37 50000000, check_973b23b2ff80_37 250000000, check_973b23b2ff80_37 250000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
