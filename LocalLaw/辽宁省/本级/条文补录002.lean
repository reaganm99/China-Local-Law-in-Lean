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

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文
第十二条　公民、法人或者其他组织成立技术贸易单位或者技术贸易服务单位应当具备下列条件：
（一）有明确的技术业务范围和与其相对应的专用名称；
（二）有与经营和服务范围、规模相适应的专业技术人员及管理人员，专职人员中
应当具有一定数量的中级职称以上的专业技术人员；
（三）有固定的经营场所和与经营规模、服务范围相适应的资金、设施；
（四）法律、法规规定的其他条件。
全部条件 · 「公民、法人或者其他组织成立技术贸易单位或者技术贸易服务单位应当具备下列条件：」
-/
def check_7edd109c8392_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_7edd109c8392_12 (x1 x2 x3 x4 : Bool) :
    check_7edd109c8392_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_7edd109c8392_12, and_assoc]
example : (check_7edd109c8392_12 true true true true, check_7edd109c8392_12 true true true false, check_7edd109c8392_12 false true true true) =
    (true, false, false) := by decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文
第二十二条　有下列行为之一的，分别由有关部门按照相关法律、法规规定给予处罚：
（一）违反有关规定接纳中、小学生和其他不满18周岁未成年人的；
（二）超出批准的项目或者规定的营业时间开展经营活动的；
（三）变更法定代表人或者负责人，经营项目或者经营地点，改建、扩建、合并或者分立文化经营场所，未依法向有关行政部门办理相关手续的；
（四）经营设施和条件不符合国家规定的；
（五）违反法律、法规的其他行为。
任一情形 · 「有下列行为之一的，分别由有关部门按照相关法律、法规规定给予处罚：」
-/
def check_808fd3eea8c1_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_808fd3eea8c1_22 (x1 x2 x3 x4 x5 : Bool) :
    check_808fd3eea8c1_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_808fd3eea8c1_22, and_assoc]
example : (check_808fd3eea8c1_22 false false false false false, check_808fd3eea8c1_22 false false false false true, check_808fd3eea8c1_22 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文
第四十一条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_20b8f0a91543_41 := reached 20240501
theorem rule_20b8f0a91543_41 (d : Nat) (h : check_20b8f0a91543_41 d) (later : Nat) (le : d ≤ later) :
    check_20b8f0a91543_41 later := reached_later h le
example : ¬ check_20b8f0a91543_41 20240430 ∧ check_20b8f0a91543_41 20240501 := by
  unfold check_20b8f0a91543_41 reached
  decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文
第五十四条　旅游主管部门和其他有关部门工作人员违反本条例规定，有下列情形之一的，尚不构成犯罪的，由其所在单位依法给予行政处分：
（一）对违反旅游法律、法规的行为不依法查处；
（二）对旅游者的投诉举报未及时受理或者不按规定处理；
（三）实施旅游行业、地区垄断或者为旅游行业、地区垄断行为提供保护；
（四）对旅游突发事件未及时报告，造成不良后果；
（五）向旅游经营者摊派各种费用，或者参与旅游经营活动，收受旅游经营者财物；
（六）干涉旅游经营者自主经营活动；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「旅游主管部门和其他有关部门工作人员违反本条例规定，有下列情形之一的，尚不构成犯罪的，由其所在单位依法给予行政处分：」
-/
def check_590508e1bd80_54 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_590508e1bd80_54 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_590508e1bd80_54 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_590508e1bd80_54, and_assoc]
example : (check_590508e1bd80_54 false false false false false false false, check_590508e1bd80_54 false false false false false false true, check_590508e1bd80_54 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文
第三十条　违反本条例规定，未取得计量认证从事机动车排放检验的，由市场监督管理部门依法予以处罚。
违反本条例规定，机动车排放检验机构伪造排放检验结果或者出具虚假排放检验报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0d77b392756f_30 := inBand 10000000 50000000
theorem rule_0d77b392756f_30 (fen : Nat) :
    check_0d77b392756f_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0d77b392756f_30 9999999, check_0d77b392756f_30 10000000, check_0d77b392756f_30 50000000, check_0d77b392756f_30 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第三十四条　上一届村民委员会应当在新一届村民委员会产生之日向新一届村民委员会移交印章，并于十日内将村民委员会办公场所、办公用具、财务账册、固定资产、工作档案、债权债务等移交完毕。工作移交由村民选举委员会主持，由乡级人民政府监督。
日数余量 · 「十日内」
-/
def check_444f7ceef8f3_34 := remaining .day 10
theorem rule_444f7ceef8f3_34 (used : Nat) :
    (∃ r : Int, check_444f7ceef8f3_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_444f7ceef8f3_34 .day 9, check_444f7ceef8f3_34 .day 10, check_444f7ceef8f3_34 .day 11, check_444f7ceef8f3_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第三十五条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面形式向村民委员会提出罢免村民委员会成员的要求，并报乡级人民政府。罢免要求应当说明罢免理由。村民委员会应当在接到罢免要求之日起三十日内召开村民会议进行无记名投票表决。提出罢免村民委员会主任、多数成员的，或者村民委员会拒不召开村民会议表决罢免要求的，由乡人民政府督促村民委员会依法组织村民投票表决。
村民会议在表决罢免要求时，被要求罢免的村民委员会成员有权出席会议提出申辩意见。
罢免村民委员会成员，有过半数选民投票，表决有效；投票的选民过半数同意，始得罢免。罢免结果应当予以公告。
日数余量 · 「三十日内」
-/
def check_444f7ceef8f3_35 := remaining .day 30
theorem rule_444f7ceef8f3_35 (used : Nat) :
    (∃ r : Int, check_444f7ceef8f3_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_444f7ceef8f3_35 .day 29, check_444f7ceef8f3_35 .day 30, check_444f7ceef8f3_35 .day 31, check_444f7ceef8f3_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第四十一条　村民对选举程序或者选举结果有异议的，可以向乡人民代表大会和乡人民政府提出书面申诉，乡人民代表大会和乡人民政府应当调查核实，并在接到申诉后的三十日内作出书面处理决定。当事人对处理决定不服的，可以向县人民代表大会常务委员会和县人民政府及其主管部门提出申诉。
日数余量 · 「三十日内」
-/
def check_444f7ceef8f3_41 := remaining .day 30
theorem rule_444f7ceef8f3_41 (used : Nat) :
    (∃ r : Int, check_444f7ceef8f3_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_444f7ceef8f3_41 .day 29, check_444f7ceef8f3_41 .day 30, check_444f7ceef8f3_41 .day 31, check_444f7ceef8f3_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第四十二条　有下列情形之一的，由所在单位或者其上级机关予以制止，并对有关责任人给予行政处分：
（一）违反法定程序调整村民委员会成员候选人的；
（二）指定、委派或者违反法定程序撤换村民委员会成员的。
任一情形 · 「有下列情形之一的，由所在单位或者其上级机关予以制止，并对有关责任人给予行政处分：」
-/
def check_444f7ceef8f3_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_444f7ceef8f3_42 (x1 x2 : Bool) :
    check_444f7ceef8f3_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_444f7ceef8f3_42]
example : (check_444f7ceef8f3_42 false false, check_444f7ceef8f3_42 false true, check_444f7ceef8f3_42 true false) =
    (false, true, true) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第四十四条　林业主管部门和其他有关部门工作人员违反本条例规定，有下列行为之一的，依法给予处分：
（一）未依法履行林业有害生物防治职责，造成严重后果的；
（二）瞒报、谎报、缓报、漏报，授意他人瞒报、谎报、缓报，或者阻碍他人报告林业有害生物发生情况的；
（三）未按照规定向社会发布林业有害生物预警预报信息和灾情信息的；
（四）未按照规定检疫或者违反规定核发产地检疫合格证、植物检疫证书的；
（五）其他徇私舞弊、滥用职权、玩忽职守的行为。
任一情形 · 「林业主管部门和其他有关部门工作人员违反本条例规定，有下列行为之一的，依法给予处分：」
-/
def check_a57b32c2d1d4_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a57b32c2d1d4_44 (x1 x2 x3 x4 x5 : Bool) :
    check_a57b32c2d1d4_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a57b32c2d1d4_44, and_assoc]
example : (check_a57b32c2d1d4_44 false false false false false, check_a57b32c2d1d4_44 false false false false true, check_a57b32c2d1d4_44 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第四十五条　违反本条例规定，编造、散布虚假林业有害生物预警预报信息和灾情信息的，由林业主管部门给予警告；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a57b32c2d1d4_45 := inBand 500000 5000000
theorem rule_a57b32c2d1d4_45 (fen : Nat) :
    check_a57b32c2d1d4_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a57b32c2d1d4_45 499999, check_a57b32c2d1d4_45 500000, check_a57b32c2d1d4_45 5000000, check_a57b32c2d1d4_45 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第四十六条　违反本条例规定，有下列行为之一的，由林业主管部门责令改正，有违法所得的，没收违法所得，可以并处一千元以上五千元以下罚款；情节严重的，并处一万元以上五万元以下罚款：
（一）采取欺骗手段办理植物检疫证书的；
（二）伪造、涂改、买卖、转让植物检疫单证的；
（三）调运应施检疫而未经检疫的林业植物及其产品的；
（四）从境外引进林木种子、苗木和其他繁殖材料后，未按照规定进行隔离试种的；
（五）对无植物检疫证书或者货证不符，受理运输、邮寄业务的；
（六）擅自从松材线虫病疫区调运松科植物及其制品的；
（七）电力、广播电视、通信、公路、铁路、矿业、水利及其他工程建设单位，未建立木质包装材料调进、使用管理台账的。
对违反规定调运的林业植物及其产品，应当予以封存、没收、销毁或者责令改变用途。销毁所需费用由责任人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a57b32c2d1d4_46 := inBand 100000 500000
theorem rule_a57b32c2d1d4_46 (fen : Nat) :
    check_a57b32c2d1d4_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a57b32c2d1d4_46 99999, check_a57b32c2d1d4_46 100000, check_a57b32c2d1d4_46 500000, check_a57b32c2d1d4_46 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第四十八条　违反本条例规定，擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物的，由林业主管部门对疫木及其剩余物予以没收、销毁。其中，擅自捡拾、挖掘、采伐疫木及其剩余物的，并处一千元以上五千元以下罚款；擅自出售、收购、存放、处理、加工和利用疫木及其剩余物的，并处一万元以上五万元以下罚款，情节严重的，并处五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a57b32c2d1d4_48 := inBand 100000 500000
theorem rule_a57b32c2d1d4_48 (fen : Nat) :
    check_a57b32c2d1d4_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a57b32c2d1d4_48 99999, check_a57b32c2d1d4_48 100000, check_a57b32c2d1d4_48 500000, check_a57b32c2d1d4_48 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第五十二条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_a57b32c2d1d4_52 := reached 20221001
theorem rule_a57b32c2d1d4_52 (d : Nat) (h : check_a57b32c2d1d4_52 d) (later : Nat) (le : d ≤ later) :
    check_a57b32c2d1d4_52 later := reached_later h le
example : ¬ check_a57b32c2d1d4_52 20220930 ∧ check_a57b32c2d1d4_52 20221001 := by
  unfold check_a57b32c2d1d4_52 reached
  decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文
第十三条　申请省级审定的单位和个人，应当向省林木品种审定委员会提出申请，并提交国务院林业行政主管部门规定的材料。
省林木品种审定委员会应当自收到申请之日起7个工作日内，作出受理或者不予受理的决定；决定受理的，应当自决定受理之日起1年内审定完毕；审定通过的，发给林木良种审定证书。不予受理或者审定未通过的，应当书面通知申请人。
申请人对审定结果有异议的，可以自接到书面通知之日起30个工作日内向原审定委员会或者上一级审定委员会申请复审；受理复审的委员会应当自接到复审申请之日起1年内作出复审结论，并书面通知复审申请人。
工作日数余量 · 「自收到申请之日起7个工作日内」
-/
def check_ad0f5e45c51b_13 := remaining .workday 7
theorem rule_ad0f5e45c51b_13 (used : Nat) :
    (∃ r : Int, check_ad0f5e45c51b_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ad0f5e45c51b_13 .workday 6, check_ad0f5e45c51b_13 .workday 7, check_ad0f5e45c51b_13 .workday 8, check_ad0f5e45c51b_13 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文
第十六条　申请主要林木种子生产许可证按照下列程序核发：
（一）申请主要林木良种生产许可证的，由生产所在地县林业行政主管部门自受理之日起10个工作日内审核完毕并上报省林业行政主管部门，省林业行政主管部门自收到审核材料之日起 7个工作日内核发；
（二）申请其他主要林木种子生产许可证的，由生产所在地县级以上林业行政主管部门自受理之日起10个工作日内核发。
林业行政主管部门对不予核发生产许可证的，应当作出不予核发的决定，并书面说明理由，通知申请人。
工作日数余量 · 「自收到审核材料之日起7个工作日内」
-/
def check_ad0f5e45c51b_16 := remaining .workday 7
theorem rule_ad0f5e45c51b_16 (used : Nat) :
    (∃ r : Int, check_ad0f5e45c51b_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ad0f5e45c51b_16 .workday 6, check_ad0f5e45c51b_16 .workday 7, check_ad0f5e45c51b_16 .workday 8, check_ad0f5e45c51b_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文
第二十一条　申请林木种子经营许可证按照下列程序核发：
（一）申请林木种子经营许可证的，由经营者所在地县林业行政主管部门自受理之日起10个工作日内核发；
（二）申请主要林木良种经营许可证的，由经营者所在地县林业行政主管部门自受理之日起 10个工作日内审核完毕并上报省林业行政主管部门，省林业行政主管部门自收到审核材料之日起7个工作日内核发；
（三）申请由国务院林业行政主管部门负责核发林木种子经营许可证的，由省林业行政主管部门自受理之日起10个工作日内审核完毕，报国务院林业行政主管部门。
林业行政主管部门对不予核发经营许可证的，应当作出不予核发的决定，并书面说明理由，通知申请人。
工作日数余量 · 「自收到审核材料之日起7个工作日内」
-/
def check_ad0f5e45c51b_21 := remaining .workday 7
theorem rule_ad0f5e45c51b_21 (used : Nat) :
    (∃ r : Int, check_ad0f5e45c51b_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ad0f5e45c51b_21 .workday 6, check_ad0f5e45c51b_21 .workday 7, check_ad0f5e45c51b_21 .workday 8, check_ad0f5e45c51b_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文
第四十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_d721387f8041_40 := reached 20250101
theorem rule_d721387f8041_40 (d : Nat) (h : check_d721387f8041_40 d) (later : Nat) (le : d ≤ later) :
    check_d721387f8041_40 later := reached_later h le
example : ¬ check_d721387f8041_40 20241231 ∧ check_d721387f8041_40 20250101 := by
  unfold check_d721387f8041_40 reached
  decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文
第十二条　经婚前医学检查论断，有下列情形之一不宜生育的，应当采取长效避孕措施或者施行结扎手术：
（一）患医学上认为不宜生育的严重遗传性疾病；
（二）双方为遗传性中度智力障碍或者一方为遗传性重度智力障碍；
（三）双方或者女方患有地方性克汀病。
任一情形 · 「经婚前医学检查论断，有下列情形之一不宜生育的，应当采取长效避孕措施或者施行结扎手术：」
-/
def check_e4c371b8f299_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4c371b8f299_12 (x1 x2 x3 : Bool) :
    check_e4c371b8f299_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4c371b8f299_12, and_assoc]
example : (check_e4c371b8f299_12 false false false, check_e4c371b8f299_12 false false true, check_e4c371b8f299_12 true false false) =
    (false, true, true) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文
第三十九条　违反《母婴保健法》和本条例规定，有下列行为之一的单位或者个人，由县以上卫生行政部门责令改正，可并处500元至5000元罚款：
（一）增加或者减少婚前医学检查项目的；
（二）未按规定报告孕产妇死亡、婴儿死亡以及新生儿出生缺陷情况的；
（三）未按规定实行有关疾病首诊报告的。
任一情形 · 「违反《母婴保健法》和本条例规定，有下列行为之一的单位或者个人，由县以上卫生行政部门责令改正，可并处500元至5000元罚款：」
-/
def check_e4c371b8f299_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4c371b8f299_39 (x1 x2 x3 : Bool) :
    check_e4c371b8f299_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4c371b8f299_39, and_assoc]
example : (check_e4c371b8f299_39 false false false, check_e4c371b8f299_39 false false true, check_e4c371b8f299_39 true false false) =
    (false, true, true) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文
第八条　设立民办学校应当按照法定条件报有关行政机关审批：
（一）普通高等本、专科学校的设立，按照国家规定的权限审批；高等职业学校的设立，报省人民政府审批，并报国务院教育行政部门备案；师范、医药类高等职业学校的设立和调整按照国家规定报国务院教育行政部门审批；
（二）设立非学历高等教育学校报市、县教育行政部门审批；
（三）实施中等及其以下学历教育学校和学前教育学校的设立，按照同级同类公办学校的审批规定执行，中等学历教育学校报省教育行政部门备案；
（四）设立各类文化教育培训学校，根据层次和规模报市、县教育行政部门审批；
（五）设立以职业技能为主的职业资格培训、职业技能培训的民办学校，报市、县人力资源社会保障部门审批，人力资源社会保障部门应当在批准后30日内将批准文件抄送同级教育行政部门备案。
对涉及多个办学层次的设立申请，由高层级的审批机关统一受理。
日数余量 · 「30日内」
-/
def check_91b213a26f54_8 := remaining .day 30
theorem rule_91b213a26f54_8 (used : Nat) :
    (∃ r : Int, check_91b213a26f54_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_91b213a26f54_8 .day 29, check_91b213a26f54_8 .day 30, check_91b213a26f54_8 .day 31, check_91b213a26f54_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文
第十条　对批准正式设立的民办学校，学校审批机关应当颁发办学许可证，并在20日内将批准正式设立的民办学校及其章程向社会公告。
日数余量 · 「20日内」
-/
def check_91b213a26f54_10 := remaining .day 20
theorem rule_91b213a26f54_10 (used : Nat) :
    (∃ r : Int, check_91b213a26f54_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_91b213a26f54_10 .day 19, check_91b213a26f54_10 .day 20, check_91b213a26f54_10 .day 21, check_91b213a26f54_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文
第二十二条　民办学校侵犯受教育者的合法权益，受教育者及其亲属有权向教育行政部门和其他有关部门申诉，有关部门应当在接到申诉后30日内予以处理。不属于本机关管理权限的，应当及时告知受教育者向有关部门提出申诉。
日数余量 · 「30日内」
-/
def check_91b213a26f54_22 := remaining .day 30
theorem rule_91b213a26f54_22 (used : Nat) :
    (∃ r : Int, check_91b213a26f54_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_91b213a26f54_22 .day 29, check_91b213a26f54_22 .day 30, check_91b213a26f54_22 .day 31, check_91b213a26f54_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文
第三十条　民办学校变更名称、层次、类别、地址，由学校理事会、董事会或者其他形式的决策机构报学校审批机关批准，并应当自学校审批机关批准之日起30日内，向民政部门申请变更登记。
民办学校调整举办者之间的出资比例，必须经学校理事会、董事会或者其他形式的决策机构同意，学校审批机关核准。
教育行政部门审批的民办学校增加职业资格、职业技能培训项目，应当经同级人力资源社会保障部门审批；人力资源社会保障部门审批的民办学校增加非学历文化教育培训项目，应当经同级教育行政部门审批。
日数余量 · 「自学校审批机关批准之日起30日内」
-/
def check_91b213a26f54_30 := remaining .day 30
theorem rule_91b213a26f54_30 (used : Nat) :
    (∃ r : Int, check_91b213a26f54_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_91b213a26f54_30 .day 29, check_91b213a26f54_30 .day 30, check_91b213a26f54_30 .day 31, check_91b213a26f54_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文
第三十四条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_bb2b6795256d_34 := reached 20181001
theorem rule_bb2b6795256d_34 (d : Nat) (h : check_bb2b6795256d_34 d) (later : Nat) (le : d ≤ later) :
    check_bb2b6795256d_34 later := reached_later h le
example : ¬ check_bb2b6795256d_34 20180930 ∧ check_bb2b6795256d_34 20181001 := by
  unfold check_bb2b6795256d_34 reached
  decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文
第十四条　申请水产苗种生产许可的单位和个人应当具备下列条件：
（一）生产场地符合规划要求，水质符合国家渔业水质标准；
（二）用于繁殖的亲本质量符合种质标准；
（三）生产设施符合水产苗种生产技术操作规程的要求；
（四）具有相应的水产苗种生产和检验技术人员。
全部条件 · 「申请水产苗种生产许可的单位和个人应当具备下列条件：」
-/
def check_24cfc3f36006_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_24cfc3f36006_14 (x1 x2 x3 x4 : Bool) :
    check_24cfc3f36006_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_24cfc3f36006_14, and_assoc]
example : (check_24cfc3f36006_14 true true true true, check_24cfc3f36006_14 true true true false, check_24cfc3f36006_14 false true true true) =
    (true, false, false) := by decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文
第二十三条　违反本条例规定，有下列情形之一的，责令改正，没收苗种和违法所得，并处以5万元以下罚款：
（一）未经审定推广、经营从省外引进的新的水产品种或者推广、经营人工杂交培育新个体的；
（二）用于杂交生产商品水产苗种的亲本不是纯系群体，对可育的水产杂交种用作亲本繁育，或者将可育的水产杂交个体和通过生物工程等技术改变遗传性状的个体及其后代投放自然水域或者造成逃逸的；
（三）未取得水产苗种生产许可证或者伪造、变造、买卖、租借水产苗种生产许可证从事生产的。
任一情形 · 「违反本条例规定，有下列情形之一的，责令改正，没收苗种和违法所得，并处以5万元以下罚款：」
-/
def check_24cfc3f36006_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_24cfc3f36006_23 (x1 x2 x3 : Bool) :
    check_24cfc3f36006_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_24cfc3f36006_23, and_assoc]
example : (check_24cfc3f36006_23 false false false, check_24cfc3f36006_23 false false true, check_24cfc3f36006_23 true false false) =
    (false, true, true) := by decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文
第二十四条　违反本条例规定，有下列情形之一的，给予以下处罚：
（一）在水产苗种生产中使用药物和饵料未执行国家和行业相关安全规定，或者未建立用药记录的，责令改正，并处以1万元以上5万元以下罚款；
（二）生产、经营假、劣水产苗种的，责令停止生产、经营，没收苗种及违法所得，有违法所得的，并处以违法所得5倍以上10倍以下罚款；没有违法所得的，并处以2000元以上5万元以下罚款；情节严重的，由原审批机关吊销水产苗种生产许可证；
（三）经营没有检疫证明水产苗种的，责令停止经营，没收违法所得；对未售出的水产苗种依法补检，经补检不合格的，责令经营者在水产苗种执法人员监督下做无害化处理；无法作无害化处理的，予以销毁。
任一情形 · 「违反本条例规定，有下列情形之一的，给予以下处罚：」
-/
def check_24cfc3f36006_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_24cfc3f36006_24 (x1 x2 x3 : Bool) :
    check_24cfc3f36006_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_24cfc3f36006_24, and_assoc]
example : (check_24cfc3f36006_24 false false false, check_24cfc3f36006_24 false false true, check_24cfc3f36006_24 true false false) =
    (false, true, true) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第四十条　违反本条例规定，在水利工程保护范围内从事影响工程运行和危害工程安全的爆破、打井、采石、取土、挖砂、开矿、堆积大宗物料的，由水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9e757a629462_40 := inBand 1000000 3000000
theorem rule_9e757a629462_40 (fen : Nat) :
    check_9e757a629462_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9e757a629462_40 999999, check_9e757a629462_40 1000000, check_9e757a629462_40 3000000, check_9e757a629462_40 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第四十一条　违反本条例规定，在水利工程管理范围内从事下列活动的，由水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定处罚：
（一）爆破、打井、采石、取土、挖砂、开矿、堆积大宗物料的，处三万元以上五万元以下罚款；
（二）倾倒土、石、矿渣等废弃物，堆放杂物或者掩埋污染水体的，处一万元以上三万元以下罚款；
（三）兴建影响水利工程安全与正常运行的建筑物、构筑物的，处五万元以上十万元以下罚款；
（四）开垦造地、修建池塘的，处一万元以上二万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_9e757a629462_41 := inBand 3000000 5000000
theorem rule_9e757a629462_41 (fen : Nat) :
    check_9e757a629462_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_9e757a629462_41 2999999, check_9e757a629462_41 3000000, check_9e757a629462_41 5000000, check_9e757a629462_41 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第四十二条　违反本条例规定，有下列情形之一的，由水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定处罚：
（一）侵占、拆除、损毁水利工程设施的，处一万元以上三万元以下罚款；
（二）擅自蓄水、引水、放水、截流、堵塞的，处一万元以上三万元以下罚款；
（三）移动、覆盖、涂改、损毁界桩、标识牌等保护标志和安全警示标志的，处二千元罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定处罚：」
-/
def check_9e757a629462_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9e757a629462_42 (x1 x2 x3 : Bool) :
    check_9e757a629462_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9e757a629462_42, and_assoc]
example : (check_9e757a629462_42 false false false, check_9e757a629462_42 false false true, check_9e757a629462_42 true false false) =
    (false, true, true) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第四十五条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_9e757a629462_45 := reached 20210801
theorem rule_9e757a629462_45 (d : Nat) (h : check_9e757a629462_45 d) (later : Nat) (le : d ≤ later) :
    check_9e757a629462_45 later := reached_later h le
example : ¬ check_9e757a629462_45 20210731 ∧ check_9e757a629462_45 20210801 := by
  unfold check_9e757a629462_45 reached
  decide

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文
第四十四条　水行政主管部门和其他有关部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）未依法作出行政许可决定的；
（二）未按规定进行水土流失治理，造成严重后果的；
（三）截留、挤占、挪用水土保持补偿费的；
（四）未依法及时处理举报、投诉的；
（五）违法行为不予及时查处或者查处不力，造成严重后果的；
（六）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「水行政主管部门和其他有关部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_f7223c0aa50d_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f7223c0aa50d_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f7223c0aa50d_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f7223c0aa50d_44, and_assoc]
example : (check_f7223c0aa50d_44 false false false false false false, check_f7223c0aa50d_44 false false false false false true, check_f7223c0aa50d_44 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文
第二十八条　违反本条例规定，在水文监测环境保护范围内有下列行为之一的，由水行政主管部门依照管理权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以按照下列规定处以罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）种植高秆作物、堆放物料、修建建筑物、停靠船只的，处一千元以上五千元以下罚款；
（二）取土、挖砂、采石、淘金、爆破和倾倒废弃物的，处二千元以上一万元以下罚款；
（三）在监测断面取水、排污或者在过河设备、气象观测场、监测断面的上空架设线路的，处三千元以上一万元以下罚款；
（四）埋设管线、设置障碍物或者渔具、锚锭、锚链以及在水尺（桩）上拴系牲畜的，处一千元以上二千元以下罚款;
（五）网箱养殖、水生植物种植、烧荒、烧窑、熏肥的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5448d1d67fce_28 := inBand 100000 500000
theorem rule_5448d1d67fce_28 (fen : Nat) :
    check_5448d1d67fce_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5448d1d67fce_28 99999, check_5448d1d67fce_28 100000, check_5448d1d67fce_28 500000, check_5448d1d67fce_28 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十三条　省、市、县人民政府及其负有水污染防治监督管理职责部门在水污染防治工作中，有下列情形之一的，由其所在单位、上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）不依法履行职责，造成重大水环境污染事故的；
（二）接到水污染防治设施因异常情况影响处理效果或者停止运行可能导致出水水质超标的报告，未及时核查处理的；
（三）应当暂停审批新增重点水污染物排放总量建设项目的环境影响评价文件而未暂停审批的；
（四）城镇排水和污水集中处理设施、配套的污水管网建成后不组织运行，造成未完成排污总量削减任务或者超出本地排污总量控制指标的；
（五）未按照规定制定水污染事故应急预案，或者未按照应急预案的要求采取措施的；
（六）其他不依法履行职责的行为。
任一情形 · 「省、市、县人民政府及其负有水污染防治监督管理职责部门在水污染防治工作中，有下列情形之一的，由其所在单位、上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_759fe2726129_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_759fe2726129_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_759fe2726129_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_759fe2726129_43, and_assoc]
example : (check_759fe2726129_43 false false false false false false, check_759fe2726129_43 false false false false false true, check_759fe2726129_43 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治：
（一）未按照规定对所排放的水污染物自行监测，未建立监测数据台账，或者原始监测记录未按期限保存的；
（二）未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控系统联网，或者未保证监测设备正常运行并保证数据完整有效的；
（三）未按照规定对有毒有害水污染物的排污口和周边环境进行定期监测，或者未公开有毒有害水污染物信息的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_759fe2726129_44 := inBand 2000000 20000000
theorem rule_759fe2726129_44 (fen : Nat) :
    check_759fe2726129_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_759fe2726129_44 1999999, check_759fe2726129_44 2000000, check_759fe2726129_44 20000000, check_759fe2726129_44 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十五条　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）将部分或者全部污水不经过水污染防治设施处理而直接排入环境的；
（二）将未处理达标的污水从水污染防治设施的中间工序引出直接排入环境的；
（三）无正当理由将部分或者全部水污染防治设施停止运行的；
（四）违反操作规程使用水污染防治设施，或者不按照规程进行检查和维修，致使水污染防治设施不能正常运行的；
（五）其他不正常运行水污染防治设施排放水污染物的行为。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_759fe2726129_45 := inBand 10000000 100000000
theorem rule_759fe2726129_45 (fen : Nat) :
    check_759fe2726129_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_759fe2726129_45 9999999, check_759fe2726129_45 10000000, check_759fe2726129_45 100000000, check_759fe2726129_45 100000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十六条　违反本条例规定，企业、学校、科研院所、医疗机构、检验检疫机构等单位的实验室、检验室、化验室等产生的酸液、碱液及其他有毒有害废液，未按照有关规定进行处理达标排放或者单独收集、安全处置，直接排入城镇污水收集管网或者外环境的，由生态环境主管部门责令停止违法行为，限期采取治理措施消除污染，处十万元以上五十万元以下的罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_759fe2726129_46 := inBand 10000000 50000000
theorem rule_759fe2726129_46 (fen : Nat) :
    check_759fe2726129_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_759fe2726129_46 9999999, check_759fe2726129_46 10000000, check_759fe2726129_46 50000000, check_759fe2726129_46 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十七条　违反本条例规定，畜禽养殖专业户直接向环境排放未经处理的畜禽养殖废弃物，或者未采取有效措施导致畜禽养殖废弃物渗出、泄漏的，由生态环境主管部门责令停止违法行为，限期采取有效措施消除污染，可以处三百元以上三千元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_759fe2726129_47 := inBand 30000 300000
theorem rule_759fe2726129_47 (fen : Nat) :
    check_759fe2726129_47 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_759fe2726129_47 29999, check_759fe2726129_47 30000, check_759fe2726129_47 300000, check_759fe2726129_47 300001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十九条　违反本条例规定，损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施的，由生态环境主管部门责令限期改正、恢复原状，对单位处五千元以上二万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_759fe2726129_49 := inBand 500000 2000000
theorem rule_759fe2726129_49 (fen : Nat) :
    check_759fe2726129_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_759fe2726129_49 499999, check_759fe2726129_49 500000, check_759fe2726129_49 2000000, check_759fe2726129_49 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第五十条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在二级保护区内新建、改建、扩建排放污染物的建设项目；处理处置城镇生活垃圾；设置易溶性、有毒有害废弃物暂存或者转运站以及化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所；生活垃圾转运站未采取防渗漏措施；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量；设置易溶性、有毒有害废弃物暂存和转运站；破坏水源涵养林、护岸林等与水源保护相关植被的活动。
在饮用水水源一级保护区内从事畜禽养殖、网箱养殖、新增农业种植和经济林，组织进行旅游、游泳、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_759fe2726129_50 := inBand 10000000 50000000
theorem rule_759fe2726129_50 (fen : Nat) :
    check_759fe2726129_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_759fe2726129_50 9999999, check_759fe2726129_50 10000000, check_759fe2726129_50 50000000, check_759fe2726129_50 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文
第三十七条　违反本条例规定，未按照河道采砂许可证规定的要求采砂的，由水行政主管部门责令改正；拒不改正的，没收直接用于违法开采的工具、设备以及违法采出的砂石，并处违法采出的砂石市场价值一倍以上三倍以下的罚款；情节严重或者在禁采区、禁采期采砂的，没收直接用于违法开采的工具、设备以及违法采出的砂石，吊销河道采砂许可证，并处违法采出的砂石市场价值一倍以上三倍以下罚款，没有采出砂石或者违法采出的砂石市场价值不足十万元的，处十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5f86fcfe0080_37 := inBand 10000000 50000000
theorem rule_5f86fcfe0080_37 (fen : Nat) :
    check_5f86fcfe0080_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5f86fcfe0080_37 9999999, check_5f86fcfe0080_37 10000000, check_5f86fcfe0080_37 50000000, check_5f86fcfe0080_37 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文
第四十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_5f86fcfe0080_41 := reached 20251001
theorem rule_5f86fcfe0080_41 (d : Nat) (h : check_5f86fcfe0080_41 d) (later : Nat) (le : d ≤ later) :
    check_5f86fcfe0080_41 later := reached_later h le
example : ¬ check_5f86fcfe0080_41 20250930 ∧ check_5f86fcfe0080_41 20251001 := by
  unfold check_5f86fcfe0080_41 reached
  decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第二十五条　省、市、县人民政府有关部门、河长制办公室以及乡镇人民政府、街道办事处有下列行为之一的，对其直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予相应处分：
（一）未履行或者未按照要求履行河湖管理、保护和治理职责的；
（二）未按照总河长、河长要求依法履行处理或者查处职责的；
（三）未对约谈提出的问题进行整改的。
任一情形 · 「省、市、县人民政府有关部门、河长制办公室以及乡镇人民政府、街道办事处有下列行为之一的，对其直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予相应处分：」
-/
def check_a4039624d036_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a4039624d036_25 (x1 x2 x3 : Bool) :
    check_a4039624d036_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a4039624d036_25, and_assoc]
example : (check_a4039624d036_25 false false false, check_a4039624d036_25 false false true, check_a4039624d036_25 true false false) =
    (false, true, true) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十条　犯罪嫌疑人、被告人有下列情形之一，没有委托辩护人的，不受经济困难条件限制，本人及其近亲属可以申请法律援助：
（一）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的；
（二）共同犯罪案件中，其他犯罪嫌疑人、被告人已委托辩护人的；
（三）人民检察院抗诉的；
（四）案件具有重大社会影响的。
任一情形 · 「犯罪嫌疑人、被告人有下列情形之一，没有委托辩护人的，不受经济困难条件限制，本人及其近亲属可以申请法律援助：」
-/
def check_0d78b7c20544_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0d78b7c20544_10 (x1 x2 x3 x4 : Bool) :
    check_0d78b7c20544_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0d78b7c20544_10, and_assoc]
example : (check_0d78b7c20544_10 false false false false, check_0d78b7c20544_10 false false false true, check_0d78b7c20544_10 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十一条　犯罪嫌疑人、被告人符合下列情形之一，没有委托辩护人的，公安机关、人民检察院、人民法院应当自知悉该情形之日起三日内，书面通知所在地同级司法行政机关所属法律援助机构指派律师为其提供辩护：
（一）未成年人；
（二）盲、聋、哑人；
（三）尚未完全丧失辨认或者控制自己行为能力的精神病人；
（四）可能被判处无期徒刑、死刑的犯罪嫌疑人、被告人。
省高级人民法院复核死刑案件，被告人没有委托辩护人的，应当书面通知省法律援助机构提供法律援助。
强制医疗案件中的被申请人或者被告人没有委托诉讼代理人的，人民法院应当按照有关规定通知所在地同级司法行政机关所属法律援助机构提供法律援助。
日数余量 · 「自知悉该情形之日起三日内」
-/
def check_0d78b7c20544_11 := remaining .day 3
theorem rule_0d78b7c20544_11 (used : Nat) :
    (∃ r : Int, check_0d78b7c20544_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0d78b7c20544_11 .day 2, check_0d78b7c20544_11 .day 3, check_0d78b7c20544_11 .day 4, check_0d78b7c20544_11 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十四条　符合法律援助申请条件的公民可以采取书面(含纸质和电子文本)或者口头形式，向法律援助机构提出法律援助申请。口头申请的，法律援助机构工作人员应当记录在案。
申请人有特殊情况的，按照下列规定由他人代为申请：
（一）申请人为无民事行为能力人或者限制民事行为能力人的，由其法定代理人代为申请；
（二）无民事行为能力人或者限制民事行为能力人与其法定代理人之间发生纠纷的，由与该争议事项无利害关系的其他法定代理人代为申请；
（三）被羁押的犯罪嫌疑人、被告人、服刑人员和强制隔离戒毒人员，可以通过办理案件的公安机关、人民检察院、人民法院或者所在的监狱、看守所、强制隔离戒毒所转交申请，也可以由其法定代理人、近亲属代为申请。
公安机关、人民检察院、人民法院或者监狱、看守所和强制隔离戒毒所收到被羁押人员提交的法律援助申请后，应当在二十四小时内转交当地同级司法行政机关所属法律援助机构，并在三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助向法律援助机构提供有关证明等相关材料；无法通知的，应当在转交申请时一并告知法律援助机构。
日数余量 · 「三日内」
-/
def check_0d78b7c20544_14 := remaining .day 3
theorem rule_0d78b7c20544_14 (used : Nat) :
    (∃ r : Int, check_0d78b7c20544_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0d78b7c20544_14 .day 2, check_0d78b7c20544_14 .day 3, check_0d78b7c20544_14 .day 4, check_0d78b7c20544_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十六条　有下列情形之一的，无需提交符合经济困难条件的证明：
（一）持有民政部门核准的给予社会福利、社会救助或者享受优抚待遇证件的；
（二）农村进城务工人员追索劳动报酬或者劳务费、工伤赔偿及在履行劳务合同中造成的人身损害赔偿的；
（三）未成年人受到其监护人侵害请求保护其合法权益，或者主张义务教育权利的；
（四）老年人请求给付赡养费的；
（五）家庭暴力受害人请求保护其合法权益的；
（六）主张因见义勇为行为产生的民事权益的；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，无需提交符合经济困难条件的证明：」
-/
def check_0d78b7c20544_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0d78b7c20544_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0d78b7c20544_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0d78b7c20544_16, and_assoc]
example : (check_0d78b7c20544_16 false false false false false false false, check_0d78b7c20544_16 false false false false false false true, check_0d78b7c20544_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十八条　法律援助申请一般由申请人住所地或者经常居住地的县级司法行政机关所属的法律援助机构受理。但有特殊情形的，按照下列规定受理：
（一）申请事项涉及案件办理机关（机构）的，由该案件办理机关（机构）所在地的同级司法行政机关所属法律援助机构受理；
（二）申请事项涉及义务机关、义务人、被请求人的，由该义务机关、义务人、被请求人住所地或者法律事务发生地的县级司法行政机关所属的法律援助机构受理；
（三）申请事项在本地区有较大影响，引起社会关注，或者县级司法行政机关所属的法律援助机构同期受理的法律援助案件超过当地承办能力的，由上级司法行政机关所属的法律援助机构受理。
法律援助机构之间因管辖发生争议的，有关法律援助机构应当及时向其共同的上一级司法行政部门请求指定管辖，上一级司法行政部门应当在接到请求后三个工作日内作出决定。
对于不属于本机构受理的，应当告知申请人向有受理权的法律援助机构申请。申请人有特殊困难的，已接收申请的法律援助机构应当将申请送达有受理权的法律援助机构。
工作日数余量 · 「三个工作日内」
-/
def check_0d78b7c20544_18 := remaining .workday 3
theorem rule_0d78b7c20544_18 (used : Nat) :
    (∃ r : Int, check_0d78b7c20544_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0d78b7c20544_18 .workday 2, check_0d78b7c20544_18 .workday 3, check_0d78b7c20544_18 .workday 4, check_0d78b7c20544_18 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第十九条　有下列情形之一的，法律援助机构不予受理申请：
（一）申请事项超出规定范围的；
（二）申请人不符合规定条件的；
（三）法律援助事项已办结或者处理完毕，申请人以同一事实和理由再次申请法律援助的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，法律援助机构不予受理申请：」
-/
def check_0d78b7c20544_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0d78b7c20544_19 (x1 x2 x3 x4 : Bool) :
    check_0d78b7c20544_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0d78b7c20544_19, and_assoc]
example : (check_0d78b7c20544_19 false false false false, check_0d78b7c20544_19 false false false true, check_0d78b7c20544_19 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第二十三条　法律援助机构指派法律援助人员，应当考虑其资格条件或者专业特长与法律援助事项相适应。
有下列情形之一的，法律援助机构应当指派符合条件的律师承办：
（一）可能被判处无期徒刑、死刑的案件，应当指派具有三年以上刑事辩护执业经历的律师承办；
（二）未成年人刑事案件，应当指派熟悉未成年人身心特点的律师承办；
（三）复杂案件或者在本地区有较大影响的案件，应当指派具有中高级职称的律师承办。
任一情形 · 「有下列情形之一的，法律援助机构应当指派符合条件的律师承办：」
-/
def check_0d78b7c20544_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0d78b7c20544_23 (x1 x2 x3 : Bool) :
    check_0d78b7c20544_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0d78b7c20544_23, and_assoc]
example : (check_0d78b7c20544_23 false false false, check_0d78b7c20544_23 false false true, check_0d78b7c20544_23 true false false) =
    (false, true, true) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第二十五条　法律援助人员应当在法律援助事项办结之日起三十日内，向法律援助机构提交结案卷宗。
法律援助机构收到结案材料后，应当向受指派办理法律援助案件的律师或者接受安排办理法律援助案件的社会组织人员支付办案补贴。法律援助机构不得无故拖延支付或者擅自扣减、拒绝支付和侵占、截留、挪用办案补贴。
省司法行政部门应当制定法律援助办案质量标准，并会同省财政部门制定法律援助办案补贴标准，并可以根据需要调整。
日数余量 · 「三十日内」
-/
def check_0d78b7c20544_25 := remaining .day 30
theorem rule_0d78b7c20544_25 (used : Nat) :
    (∃ r : Int, check_0d78b7c20544_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d78b7c20544_25 .day 29, check_0d78b7c20544_25 .day 30, check_0d78b7c20544_25 .day 31, check_0d78b7c20544_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第二十五条　违反本条例第八条规定，危害海洋渔业船舶安全的，责令改正，并处五千元以上二万元以下的罚款；正在作业的，责令立即停止作业。对未按照渔业船网工具指标核定的内容制造、改造渔业船舶的，依照《中华人民共和国渔业法》有关规定予以处罚。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5b40b9fb44f8_25 := inBand 500000 2000000
theorem rule_5b40b9fb44f8_25 (fen : Nat) :
    check_5b40b9fb44f8_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5b40b9fb44f8_25 499999, check_5b40b9fb44f8_25 500000, check_5b40b9fb44f8_25 2000000, check_5b40b9fb44f8_25 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第二十六条　违反本条例第十条规定，未安装安全设施设备或者设施设备未处于良好运行状态，篡改、隐瞒、销毁安全通信导航信息数据的，责令改正，并处五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5b40b9fb44f8_26 := inBand 5000000 20000000
theorem rule_5b40b9fb44f8_26 (fen : Nat) :
    check_5b40b9fb44f8_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5b40b9fb44f8_26 4999999, check_5b40b9fb44f8_26 5000000, check_5b40b9fb44f8_26 20000000, check_5b40b9fb44f8_26 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第二十七条　违反本条例第十二条规定，海洋渔业船舶所有者或者经营者未依法办理安全生产责任保险的，责令限期改正，并处五万元以上十万元以下的罚款；逾期未改正的，处十万元以上二十万元以下的罚款。未按照标准配备安全设施设备的，责令限期改正，处五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款；情节严重的，责令停产停业整顿。未履行其他安全生产职责的，责令限期改正，并处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_5b40b9fb44f8_27 := inBand 5000000 10000000
theorem rule_5b40b9fb44f8_27 (fen : Nat) :
    check_5b40b9fb44f8_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5b40b9fb44f8_27 4999999, check_5b40b9fb44f8_27 5000000, check_5b40b9fb44f8_27 10000000, check_5b40b9fb44f8_27 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第二十九条　违反本条例第十六条规定，未按照捕捞许可证有关规定进行捕捞的，没收渔获物和违法所得，并处十万元以下的罚款，可以暂扣捕捞许可证六个月以下；情节严重的，处十万元以上一百万元以下的罚款，可以没收渔具、吊销捕捞许可证。
无渔业船舶证书、无船籍港且无船名船号的船舶从事捕捞作业的，没收渔获物、违法所得、渔具和船舶，可以并处船舶价值二倍以下的罚款。明知是无渔业船舶证书、无船籍港且无船名船号从事捕捞作业的船舶，仍向其提供供油、供水、供冰等服务，或者代冻、转载、运输、收购、加工、销售其非法捕捞的渔获物的，没收渔获物、违法所得和渔具，并处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_5b40b9fb44f8_29 := inBand 10000000 100000000
theorem rule_5b40b9fb44f8_29 (fen : Nat) :
    check_5b40b9fb44f8_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_5b40b9fb44f8_29 9999999, check_5b40b9fb44f8_29 10000000, check_5b40b9fb44f8_29 100000000, check_5b40b9fb44f8_29 100000001) =
    (false, true, true, false) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第三十条　违反本条例第十七条第二款规定，未执行紧急避险指令的，责令改正，可以并处警告、二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5b40b9fb44f8_30 := inBand 200000 2000000
theorem rule_5b40b9fb44f8_30 (fen : Nat) :
    check_5b40b9fb44f8_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5b40b9fb44f8_30 199999, check_5b40b9fb44f8_30 200000, check_5b40b9fb44f8_30 2000000, check_5b40b9fb44f8_30 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第三十二条　渔业渔政主管部门等有关单位及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：
（一）不符合海洋渔业船舶检验标准签发检验证书；
（二）参与海洋渔业生产经营活动；
（三）未及时处理船舶安全生产事故；
（四）弄虚作假、隐瞒船舶安全生产事故；
（五）发现违法行为或者接到举报不依法查处；
（六）擅自处分扣押、查封、冻结的财物；
（七）利用职务之便，索取、收受他人财物或者谋取其他不正当利益；
（八）不符合行政许可条件，准予行政许可；
（九）对遇险渔业船舶及人员不及时组织施救；
（十）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「渔业渔政主管部门等有关单位及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_5b40b9fb44f8_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5b40b9fb44f8_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5b40b9fb44f8_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5b40b9fb44f8_32, and_assoc]
example : (check_5b40b9fb44f8_32 false false false false false false false false false false, check_5b40b9fb44f8_32 false false false false false false false false false true, check_5b40b9fb44f8_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第十八条　经营者采用网络、电视、电话、邮购、上门推销等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由。经营者应当于三日内对消费者的退货要求予以确认并办理退货手续，但法律、法规规定以及其他根据商品性质并经消费者在购买时确认不宜退货的商品，不适用无理由退货。对不适用无理由退货的商品，经营者应当事先通过显著方式告知消费者，并设置提示程序，供消费者在购买结算前确认。
消费者退货的商品应当完好。消费者为检查、试用商品而拆封且商品本身不污不损的，属于商品完好。
经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款，消费者应当同时返还该次消费获得的奖品、赠品或者等值价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，按照约定履行。
日数余量 · 「自收到商品之日起七日内」
-/
def check_7a9adcfda7c8_18 := remaining .day 7
theorem rule_7a9adcfda7c8_18 (used : Nat) :
    (∃ r : Int, check_7a9adcfda7c8_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7a9adcfda7c8_18 .day 6, check_7a9adcfda7c8_18 .day 7, check_7a9adcfda7c8_18 .day 8, check_7a9adcfda7c8_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第二十一条　经营者提供商品或者服务不得有下列行为：
（一）生产、销售的商品或者提供的服务不符合保障人身、财产安全要求；
（二）销售失效、变质的商品；
（三）生产、销售伪造产地、伪造或者冒用他人的厂名、厂址、篡改生产日期的商品；
（四）生产、销售伪造或者冒用认证标志等质量标志的商品；
（五）侵犯他人注册商标专用权、外观设计专利权等知识产权；
（六）生产、销售伪造或者冒用知名商品特有的名称、包装、装潢的商品；
（七）在生产、销售的商品中掺杂、掺假，以假充真，以次充好，以不合格商品冒充合格商品；
（八）生产、销售国家明令淘汰并停止销售的商品；
（九）采用不正当手段使商品数量、重量短缺；
（十）收取消费者价款或者费用而不提供或者不按照约定提供商品或者服务；
（十一）法律、法规规定的其他禁止行为。
禁止行为 · 「经营者提供商品或者服务不得有下列行为：」
-/
def check_7a9adcfda7c8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_7a9adcfda7c8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_7a9adcfda7c8_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_7a9adcfda7c8_21, and_assoc]
example : (check_7a9adcfda7c8_21 false false false false false false false false false false false, check_7a9adcfda7c8_21 false false false false false false false false false false true, check_7a9adcfda7c8_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第二十三条　经营者提供商品或者服务，应当依照法律、法规规定或者当事人的约定，承担修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等民事责任，不得故意拖延或者无理拒绝消费者的合法要求。经营者有下列情形之一的，视为故意拖延或者无理拒绝：
（一）对于适用无理由退货的商品，自收到消费者退货要求之日起三日内未予以确认并办理退货手续的；
（二）未经消费者确认，以自行规定该商品不适用无理由退货为由拒绝退货的；
（三）以消费者已拆封、查验影响商品完好为由拒绝退货的；
（四）经有关行政管理部门依法认定为不合格商品，自消费者提出退货要求之日起三日内未退货的；
（五）自国家规定、当事人约定期满之日起或者不符合质量要求的自消费者提出合法要求之日起，十五日内拒不履行修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等义务的；
（六）其他故意拖延或者无理拒绝的情形。
任一情形 · 「经营者有下列情形之一的，视为故意拖延或者无理拒绝：」
-/
def check_7a9adcfda7c8_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7a9adcfda7c8_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7a9adcfda7c8_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7a9adcfda7c8_23, and_assoc]
example : (check_7a9adcfda7c8_23 false false false false false false, check_7a9adcfda7c8_23 false false false false false true, check_7a9adcfda7c8_23 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第二十九条　教育培训服务机构应当如实告知受教育者培养目标、教育项目、课程设置、师资状况、办学与教学地址、学习时限、收费项目和标准等情况。有下列行为之一的，经营者依法承担赔偿责任：
(一)以虚假招生简章或者广告欺骗受教育者；
(二)擅自提高收费标准或者增加收费项目；
(三)擅自降低教学标准，使用不合格的教学人员从事教学活动，或者不提供相应的教学设备和设施；
(四)以不正当理由使受教育者提前终止或者延迟学业；
(五)法律、法规规定的其他侵害受教育者合法权益的行为。
任一情形 · 「有下列行为之一的，经营者依法承担赔偿责任：」
-/
def check_7a9adcfda7c8_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7a9adcfda7c8_29 (x1 x2 x3 x4 x5 : Bool) :
    check_7a9adcfda7c8_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7a9adcfda7c8_29, and_assoc]
example : (check_7a9adcfda7c8_29 false false false false false, check_7a9adcfda7c8_29 false false false false true, check_7a9adcfda7c8_29 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第四十六条　消费者协会自收到消费者调解请求之日起五个工作日内作出是否受理的决定。决定受理的，应当在三十日内进行调查、调解；投诉事项紧急的，应当立即进行调查、调解。不予受理或者受理后调解不成的，应当说明理由，并告知消费者可以选择的其他解决途径。
消费者协会发现经营者有损害消费者合法权益的违法经营行为的，可以书面告知有关行政管理部门。有关行政管理部门应当及时处理，并将处理结果书面告知消费者协会。
工作日数余量 · 「自收到消费者调解请求之日起五个工作日内」
-/
def check_7a9adcfda7c8_46 := remaining .workday 5
theorem rule_7a9adcfda7c8_46 (used : Nat) :
    (∃ r : Int, check_7a9adcfda7c8_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7a9adcfda7c8_46 .workday 4, check_7a9adcfda7c8_46 .workday 5, check_7a9adcfda7c8_46 .workday 6, check_7a9adcfda7c8_46 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第四十七条　有关行政管理部门应当自收到消费者投诉之日起五个工作日内作出是否受理的决定。决定予以受理且争议双方同意调解的，应当组织调解，告知调解的时间、地点、调解人员等事项；决定不予受理的，应当告知消费者不予受理的理由。
工作日数余量 · 「自收到消费者投诉之日起五个工作日内」
-/
def check_7a9adcfda7c8_47 := remaining .workday 5
theorem rule_7a9adcfda7c8_47 (used : Nat) :
    (∃ r : Int, check_7a9adcfda7c8_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7a9adcfda7c8_47 .workday 4, check_7a9adcfda7c8_47 .workday 5, check_7a9adcfda7c8_47 .workday 6, check_7a9adcfda7c8_47 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第四十八条　受理投诉的有关行政管理部门应当在决定受理消费者投诉之日起六十日内终结调解。未能达成调解协议的，应当终止调解；达成调解协议的，应当制作调解书，当事人应当按照调解协议履行。
当事人认为无需制作调解书的，经当事人同意，调解协议可以采取口头形式，调解人员应当予以记录备查。
日数余量 · 「六十日内」
-/
def check_7a9adcfda7c8_48 := remaining .day 60
theorem rule_7a9adcfda7c8_48 (used : Nat) :
    (∃ r : Int, check_7a9adcfda7c8_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7a9adcfda7c8_48 .day 59, check_7a9adcfda7c8_48 .day 60, check_7a9adcfda7c8_48 .day 61, check_7a9adcfda7c8_48 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第二十四条　在高层民用建筑外墙外保温系统建设、管理、使用、维修中禁止下列行为：
（一）使用易燃、可燃材料作为高层民用建筑外墙外保温材料；
（二）在高层民用建筑内及周边禁放区域燃放烟花爆竹；
（三）在高层民用建筑外墙周围堆放可燃物；
（四）对于使用难燃外墙外保温材料或者采用与基层墙体、装饰层之间有空腔的外墙外保温系统的高层民用建筑，在其外墙动火用电。
禁止行为 · 「在高层民用建筑外墙外保温系统建设、管理、使用、维修中禁止下列行为：」
-/
def check_7de84bb45287_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7de84bb45287_24 (x1 x2 x3 x4 : Bool) :
    check_7de84bb45287_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7de84bb45287_24, and_assoc]
example : (check_7de84bb45287_24 false false false false, check_7de84bb45287_24 false false false true, check_7de84bb45287_24 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第五十四条　消防救援机构、住房和城乡建设部门接到对消防安全违法行为和公共消防设施不能正常使用等情形的举报投诉，应当及时登记、受理，并按照下列时限进行实地核查：
（一）对举报投诉占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散行为，以及毁坏、擅自拆除或者停用消防设施的，应当在二十四小时内进行核查；
（二）对第一项以外的举报投诉，应当在三个工作日内进行核查。
核查后，应当依法处理，并将处理情况及时告知投诉人或者举报人。对不属于消防救援机构、住房和城乡建设部门职责的，应当告知举报人或者投诉人向有权处理的部门举报投诉。
工作日数余量 · 「三个工作日内」
-/
def check_7de84bb45287_54 := remaining .workday 3
theorem rule_7de84bb45287_54 (used : Nat) :
    (∃ r : Int, check_7de84bb45287_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7de84bb45287_54 .workday 2, check_7de84bb45287_54 .workday 3, check_7de84bb45287_54 .workday 4, check_7de84bb45287_54 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第六十一条　单位违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）施工现场未按照消防技术标准设置消防给水设施和消防车通道，未配备相应种类、数量的消防器材的；
（二）施工现场搭建的员工宿舍未采用不燃或者难燃材料，不符合消防安全要求的。
任一情形 · 「单位违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：」
-/
def check_7de84bb45287_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7de84bb45287_61 (x1 x2 : Bool) :
    check_7de84bb45287_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7de84bb45287_61]
example : (check_7de84bb45287_61 false false, check_7de84bb45287_61 false true, check_7de84bb45287_61 true false) =
    (false, true, true) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第六十二条　违反本条例规定，有下列行为之一的，由住房和城乡建设部门责令改正或者停止施工，并处一万元以上十万元以下罚款：
（一）民用建筑外墙外保温系统及外墙装饰防火设计、使用材料及施工，不符合国家有关消防安全管理的规定和工程建设标准的；
（二）建设单位或者监理单位未核查民用建筑外墙外保温材料质量证明文件或者无质量证明文件同意使用，降低消防施工质量的。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房和城乡建设部门责令改正或者停止施工，并处一万元以上十万元以下罚款：」
-/
def check_7de84bb45287_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7de84bb45287_62 (x1 x2 : Bool) :
    check_7de84bb45287_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7de84bb45287_62]
example : (check_7de84bb45287_62 false false, check_7de84bb45287_62 false true, check_7de84bb45287_62 true false) =
    (false, true, true) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第六十三条　违反本条例规定，有下列行为之一的，由消防救援机构责令改正，并处五百元以上一万元以下罚款：
（一）建筑物的外墙装修装饰、建筑屋面使用以及广告牌、电子显示屏、空调外机等外挂设备的设置，影响逃生或者灭火救援的；
（二）未落实消防控制室值班制度，或者安排不具备相应资格的人员值班的。
任一情形 · 「违反本条例规定，有下列行为之一的，由消防救援机构责令改正，并处五百元以上一万元以下罚款：」
-/
def check_7de84bb45287_63 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7de84bb45287_63 (x1 x2 : Bool) :
    check_7de84bb45287_63 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7de84bb45287_63]
example : (check_7de84bb45287_63 false false, check_7de84bb45287_63 false true, check_7de84bb45287_63 true false) =
    (false, true, true) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第六十四条　违反本条例规定，高层建筑的宾馆客房内未按规定配备逃生器材的，由消防救援机构责令改正；逾期不改正的，处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_7de84bb45287_64 := inBand 500000 2000000
theorem rule_7de84bb45287_64 (fen : Nat) :
    check_7de84bb45287_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7de84bb45287_64 499999, check_7de84bb45287_64 500000, check_7de84bb45287_64 2000000, check_7de84bb45287_64 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第六十七条　本条例自2022年11月9日起施行。
施行日 · 「本条例自2022年11月9日起施行。」
-/
def check_7de84bb45287_67 := reached 20221109
theorem rule_7de84bb45287_67 (d : Nat) (h : check_7de84bb45287_67 d) (later : Nat) (le : d ≤ later) :
    check_7de84bb45287_67 later := reached_later h le
example : ¬ check_7de84bb45287_67 20221108 ∧ check_7de84bb45287_67 20221109 := by
  unfold check_7de84bb45287_67 reached
  decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文
第十二条　委托人对《估价鉴定结论书》有异议的，可以在接到《估价鉴定结论书》之日起5日内向受托的估价机构提出复核申请。估价机构应当自接到复核申请书之日起7日内作出复核结论，并制作《估价复核结论书》；委托人对复核结论仍有异议的，可以委托受托估价机构的上一级估价机构重新复核。上一级估价机构应当自接到委托复核书之日起15日内作出复核结论，并制作《估价复核决定书》。
日数余量 · 「自接到复核申请书之日起7日内」
-/
def check_a171c15d6162_12 := remaining .day 7
theorem rule_a171c15d6162_12 (used : Nat) :
    (∃ r : Int, check_a171c15d6162_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a171c15d6162_12 .day 6, check_a171c15d6162_12 .day 7, check_a171c15d6162_12 .day 8, check_a171c15d6162_12 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第六条　从事清真食品生产经营的，除具备《中华人民共和国食品安全法》及其实施条例规定的条件外，还应当具备下列条件：
（一）单位负责人、主要管理人员中有具有清真饮食习惯的少数民族人员，个体工商户业主应当是具有清真饮食习惯的少数民族人员；
（二）原料采购、制作（烹饪）、保管、销售等主要岗位的人员中有具有清真饮食习惯的少数民族人员；
（三）清真屠宰厂（场）配备符合清真屠宰要求的清真屠宰师，并配备符合清真习俗的设施。
全部条件 · 「从事清真食品生产经营的，除具备《中华人民共和国食品安全法》及其实施条例规定的条件外，还应当具备下列条件：」
-/
def check_1fad915e71b0_6 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_1fad915e71b0_6 (x1 x2 x3 : Bool) :
    check_1fad915e71b0_6 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_1fad915e71b0_6, and_assoc]
example : (check_1fad915e71b0_6 true true true, check_1fad915e71b0_6 true true false, check_1fad915e71b0_6 false true true) =
    (true, false, false) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第二十条　违反本条例，有下列行为之一的，由县以上民族事务行政主管部门没收违法所得和违法生产经营的食品；违法所得不足3万元的，并处3000元以上3万元以下罚款；违法所得3万元以上的，并处违法所得一倍以上三倍以下的罚款：
（一）无《清真食品生产经营许可证》和统一清真标志生产经营清真食品的；
（二）清真食品生产经营单位和个人生产、经营清真肉类产品未附清真标识的；
（三）清真食品生产经营单位和个人生产经营民族禁忌食品、调料的；
（四）向清真食品生产经营单位提供非清真屠宰厂（场）生产的肉类产品及其衍生品的；
（五）清真食品生产经营单位名称、字号和清真食品的名称、标志、包装、广告，含有民族禁忌的文字和图像的；
（六）清真屠宰厂（场）屠宰畜禽不符合清真习俗的；
（七）生产、加工、储运、计量、包装、销售清真食品与非清真食品混用器具、车辆、库房的。
情节严重的，由民族事务行政主管部门依法吊销《清真食品生产经营许可证》。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_1fad915e71b0_20 := inBand 300000 3000000
theorem rule_1fad915e71b0_20 (fen : Nat) :
    check_1fad915e71b0_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1fad915e71b0_20 299999, check_1fad915e71b0_20 300000, check_1fad915e71b0_20 3000000, check_1fad915e71b0_20 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第二十一条　违反本条例，伪造、涂改、出租、出借、倒卖《清真食品生产经营许可证》或统一清真标志的，由县以上民族事务行政主管部门没收违法所得；没有违法所得或者违法所得不足5000元的，并处500元以上5000元以下罚款；违法所得5000元以上的，并处违法所得一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_1fad915e71b0_21 := inBand 50000 500000
theorem rule_1fad915e71b0_21 (fen : Nat) :
    check_1fad915e71b0_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1fad915e71b0_21 49999, check_1fad915e71b0_21 50000, check_1fad915e71b0_21 500000, check_1fad915e71b0_21 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第二十二条　违反本条例，有下列行为之一的，由县以上民族事务行政主管部门责令限期改正，逾期不改正的，可以处300元以上3000元以下罚款：
（一）不具备本条例第六条所规定的清真食品生产经营条件的单位和个人从事清真食品生产经营的；
（二）变更单位名称、生产经营范围、场所、负责人或者终止生产经营，未办理《清真食品生产经营许可证》变更、注销手续的；
（三）在生产、经营场所未悬挂《清真食品生产经营许可证》、统一清真标志的；
（四）有民族身份要求的岗位配置人员不符合条件或者冒充民族身份从事清真食品
生产经营的；
（五）生产清真食品所需肉类原料未到清真屠宰场或者清真柜台、摊点采购的；
（六）从业人员和清真屠宰师未按规定培训上岗的；
（七）无《清真食品生产经营许可证》发布清真食品广告或者为没有取得《清真食品生产经营许可证》生产经营者制作清真食品广告、承印含有清真标志或者其他象征清真意义标志的清真食品包装物的；
（八）无产地清真食品有效证明，从省外进入本省和向外省销售清真食品的。
任一情形 · 「违反本条例，有下列行为之一的，由县以上民族事务行政主管部门责令限期改正，逾期不改正的，可以处300元以上3000元以下罚款：」
-/
def check_1fad915e71b0_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1fad915e71b0_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1fad915e71b0_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1fad915e71b0_22, and_assoc]
example : (check_1fad915e71b0_22 false false false false false false false false, check_1fad915e71b0_22 false false false false false false false true, check_1fad915e71b0_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第二十三条　违反本条例，将民族禁忌的物品带入清真食品生产经营场所且不听劝阻的，由县以上民族事务行政主管部门没收禁忌物品，情节严重的可以并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_1fad915e71b0_23 := inBand 20000 100000
theorem rule_1fad915e71b0_23 (fen : Nat) :
    check_1fad915e71b0_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1fad915e71b0_23 19999, check_1fad915e71b0_23 20000, check_1fad915e71b0_23 100000, check_1fad915e71b0_23 100001) =
    (false, true, true, false) := by decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文
第七条　有下列情形的单位和个人，应当按照下列规定申报渔业船舶检验：
（一）建造（含更新、改造，下同）渔业船舶的，自开工之日前20日申报初次检验；
（二）从国外（含境外）引进渔业船舶的，自报关之日起10日内申报初次检验；
（三）已取得渔业船舶检验证书的渔业船舶，在检验证书签署的年检期限之前申报年度或期间检验；检验证书有效期届满的，在届满之日前15日申报换证检验。
申报初次检验的单位和个人，应当持渔业行政主管部门核发的准造（购）批准文件和有关法律法规规定的资料。
日数余量 · 「自报关之日起10日内」
-/
def check_31a9e93aeb2b_7 := remaining .day 10
theorem rule_31a9e93aeb2b_7 (used : Nat) :
    (∃ r : Int, check_31a9e93aeb2b_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_31a9e93aeb2b_7 .day 9, check_31a9e93aeb2b_7 .day 10, check_31a9e93aeb2b_7 .day 11, check_31a9e93aeb2b_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文
第八条　有下列情形的单位和个人，应当申报渔业船舶临时检验：
（一）因发生安全事故影响渔业船舶适航性能的，自事故发生之日起5日内报检；
（二）变更渔业船舶检验证书限定的用途、航区和船名、船号、船舶所有人、船籍港的，在变更之日前5日内报检。
日数余量 · 「自事故发生之日起5日内」
-/
def check_31a9e93aeb2b_8 := remaining .day 5
theorem rule_31a9e93aeb2b_8 (used : Nat) :
    (∃ r : Int, check_31a9e93aeb2b_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_31a9e93aeb2b_8 .day 4, check_31a9e93aeb2b_8 .day 5, check_31a9e93aeb2b_8 .day 6, check_31a9e93aeb2b_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文
第十九条　有下列行为之一的，由渔业行政主管部门所属的渔业船舶检验机构按照下列规定给予处罚：
（一）未按期申报渔业船舶检验或者未取得渔业船舶检验证书下水作业的，没收该渔业船舶；
（二）伪造渔业船舶检验证书的，没收其证书，构成犯罪的，依法追究刑事责任；
（三）擅自变更载重线的，责令立即改正，处2000元以上2万元以下的罚款；正在作业的，责令立即停止作业；拒不改正或者拒不停止作业的，强制拆除非法使用的重要设备、部件和材料或者暂扣渔业船舶检验证书；构成犯罪的，依法追究刑事责任。
任一情形 · 「有下列行为之一的，由渔业行政主管部门所属的渔业船舶检验机构按照下列规定给予处罚：」
-/
def check_31a9e93aeb2b_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_31a9e93aeb2b_19 (x1 x2 x3 : Bool) :
    check_31a9e93aeb2b_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_31a9e93aeb2b_19, and_assoc]
example : (check_31a9e93aeb2b_19 false false false, check_31a9e93aeb2b_19 false false true, check_31a9e93aeb2b_19 true false false) =
    (false, true, true) := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文
第二十条　渔港及渔港水域内的船舶、设施有下列情形之一的，渔港监督机构可以采取禁止船舶离港或责令其停航、改航、停止作业等强制措施：
（一）违反有关法律、法规或规章的；
（二）处于不适航或者不适拖状态的；
（三）发生交通事故，手续未清的；
（四）未按规定缴纳各项费用，也未提供适当担保的；
（五）渔港监督机构认为有其他妨害或者可能妨害海上交通安全的。
任一情形 · 「渔港及渔港水域内的船舶、设施有下列情形之一的，渔港监督机构可以采取禁止船舶离港或责令其停航、改航、停止作业等强制措施：」
-/
def check_6749f98a0a72_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6749f98a0a72_20 (x1 x2 x3 x4 x5 : Bool) :
    check_6749f98a0a72_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6749f98a0a72_20, and_assoc]
example : (check_6749f98a0a72_20 false false false false false, check_6749f98a0a72_20 false false false false true, check_6749f98a0a72_20 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文
第二十一条　违反本条例有关规定，有下列行为之一的，渔港监督机构可以采取相应措施，并予以处罚：
（一）违反本条例第八条第二款规定，责令其限期改正，并处以5000---20000元罚款；
（二）违反本条例第九条规定，责令其立即停止作业、限期拆除、恢复原貌，并处
以10000---30000元罚款；
（三）违反本条例第十一条规定，处以50---2000元罚款；
（四）违反本条例第十三条规定，处以5000---10000元罚款；
（五）违反本条例第十四条规定，处以100000元以下罚款；
（六）违反本条例第十五条规定，处以500---5000元罚款；
（七）违反本条例第十八条规定，处以400---1000元罚款。
任一情形 · 「违反本条例有关规定，有下列行为之一的，渔港监督机构可以采取相应措施，并予以处罚：」
-/
def check_6749f98a0a72_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6749f98a0a72_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6749f98a0a72_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6749f98a0a72_21, and_assoc]
example : (check_6749f98a0a72_21 false false false false false false false, check_6749f98a0a72_21 false false false false false false true, check_6749f98a0a72_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文
第十八条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_bf7631348d3d_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf7631348d3d_18 (x1 x2 x3 x4 x5 : Bool) :
    check_bf7631348d3d_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf7631348d3d_18, and_assoc]
example : (check_bf7631348d3d_18 false false false false false, check_bf7631348d3d_18 false false false false true, check_bf7631348d3d_18 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文
第四十二条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_bf7631348d3d_42 := reached 20260201
theorem rule_bf7631348d3d_42 (d : Nat) (h : check_bf7631348d3d_42 d) (later : Nat) (le : d ≤ later) :
    check_bf7631348d3d_42 later := reached_later h le
example : ¬ check_bf7631348d3d_42 20260131 ∧ check_bf7631348d3d_42 20260201 := by
  unfold check_bf7631348d3d_42 reached
  decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第三十二条　违反本条例第九条第一款、第十条第二款、第三款规定，有下列行为之一的，由煤矿安全生产监督管理部门责令限期改正，可以处五万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款：
（一）未依法设置安全生产管理机构或者配备专职安全生产管理人员的；
（二）煤矿企业主要负责人和安全生产管理人员未按照规定考核合格；
（三）煤矿企业特种作业人员未按照国家有关规定经专门的安全作业培训并取得相应资格，上岗作业的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_80cae21d12f7_32 := inBand 5000000 10000000
theorem rule_80cae21d12f7_32 (fen : Nat) :
    check_80cae21d12f7_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_80cae21d12f7_32 4999999, check_80cae21d12f7_32 5000000, check_80cae21d12f7_32 10000000, check_80cae21d12f7_32 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第三十三条　违反本条例第十一条规定，未遵守开采规定进行开采的，由煤矿安全生产监督管理部门责令改正，可以处五千元以上两万元以下的罚款。
违反本条例第十二条规定，煤矿通风、瓦斯治理、防火、安全监控、防治水、防尘、防毒、防冲击地压、机电运输、爆破等安全设施和条件，不符合国家安全标准、行业安全标准、煤矿安全规程和行业技术规范要求的，由煤矿安全生产监督管理部门责令限期达到要求，逾期仍达不到要求的，责令停产整顿；经停产整顿仍不具备安全生产条件的，依法吊销采矿许可证。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def check_80cae21d12f7_33 := inBand 500000 2000000
theorem rule_80cae21d12f7_33 (fen : Nat) :
    check_80cae21d12f7_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80cae21d12f7_33 499999, check_80cae21d12f7_33 500000, check_80cae21d12f7_33 2000000, check_80cae21d12f7_33 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第三十四条　违反本条例第十六条规定，有下列行为之一的，由煤矿安全生产监督管理部门按照下列规定予以处罚：
（一）未按照国家或者省有关规定提取和使用安全费用的，责令改正，可以并处一万元以上五万元以下的罚款；情节严重的，责令停产整顿；对直接负责的主管人员和其他直接责任人员由其所在单位或者上级主管部门依法给予行政处分；
（二）未为职工无偿提供符合国家标准或者行业标准的劳动防护用品，以货币或者其他物品代替劳动防护用品，使用无安全标志的特种劳动防护用品的，责令限期改正，可以处五千元以上五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿。
任一情形 · 「违反本条例第十六条规定，有下列行为之一的，由煤矿安全生产监督管理部门按照下列规定予以处罚：」
-/
def check_80cae21d12f7_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_80cae21d12f7_34 (x1 x2 : Bool) :
    check_80cae21d12f7_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_80cae21d12f7_34]
example : (check_80cae21d12f7_34 false false, check_80cae21d12f7_34 false true, check_80cae21d12f7_34 true false) =
    (false, true, true) := by decide

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文
第二十三条　有下列行为之一的，由县以上卫生行政部门或者本级人民政府确定的承担爱卫会日常工作的其他部门予以处罚：
（一）单位室内外卫生、专业卫生和规定范围内的环境卫生不能达到国家和省爱卫会规定的卫生标准的，给予警告；对环境和人体健康造成影响和危害的，处50元以上500元以下罚款，其中情节特别严重的，处1000元以上5000元以下罚款；拒不改正的，责令停产停业。
（二）单位杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物工作达不到国家和省爱卫会规定管理标准的，对单位给予警告；对环境和人体健康造成影响和危害的，处100元以上
3000元以下罚款。
（三）违反本条例第十八条第一款或者第二款规定的，给予警告；经教育不改的，处5元以上50元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_e67428e3329d_23 := inBand 5000 50000
theorem rule_e67428e3329d_23 (fen : Nat) :
    check_e67428e3329d_23 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e67428e3329d_23 4999, check_e67428e3329d_23 5000, check_e67428e3329d_23 50000, check_e67428e3329d_23 50001) =
    (false, true, true, false) := by decide

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文
第二十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0d324779ffc9_21 := reached 20260101
theorem rule_0d324779ffc9_21 (d : Nat) (h : check_0d324779ffc9_21 d) (later : Nat) (le : d ≤ later) :
    check_0d324779ffc9_21 later := reached_later h le
example : ¬ check_0d324779ffc9_21 20251231 ∧ check_0d324779ffc9_21 20260101 := by
  unfold check_0d324779ffc9_21 reached
  decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第十九条　建设单位应当将物业管理内房屋交付情况定期报送县物业行政主管部门，并抄送街道办事处或者乡镇人民政府。
符合成立首次业主大会会议筹备组、召开首次业主大会会议条件的，县物业行政主管部门应当及时书面通知街道办事处或者乡镇人民政府，也可以由建设单位、居（村）民委员会或者十人以上业主联名向街道办事处或者乡镇人民政府提出成立申请；街道办事处或者乡镇人民政府应当在收到通知或者申请后六十日内，组建首次业主大会会议筹备组，并书面通知建设单位或者委托的物业服务企业向其及时报送物业管理区域划分资料、房屋等建筑物面积清册、业主名册、建筑规划总平面图等筹备首次业主大会会议必要的资料。
日数余量 · 「六十日内」
-/
def check_c717c743a0b1_19 := remaining .day 60
theorem rule_c717c743a0b1_19 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c717c743a0b1_19 .day 59, check_c717c743a0b1_19 .day 60, check_c717c743a0b1_19 .day 61, check_c717c743a0b1_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第二十一条　首次业主大会会议筹备组由业主代表、建设单位代表、街道办事处或者乡镇人民政府代表、居（村）民委员会代表组成，人数为七人以上至十五人以下单数，其中业主代表由街道办事处或者乡镇人民政府征求业主意见后确定，所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处或者乡镇人民政府的代表担任。
筹备组应当自成立之日起七日内，将其成员名单和工作职责在物业管理区域内显著位置进行不少于七日的公告。百分之二十以上业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调更换。
筹备组正式工作前，县物业行政主管部门、街道办事处或者乡镇人民政府应当对筹备组成员进行物业管理相关知识的培训。
日数余量 · 「自成立之日起七日内」
-/
def check_c717c743a0b1_21 := remaining .day 7
theorem rule_c717c743a0b1_21 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c717c743a0b1_21 .day 6, check_c717c743a0b1_21 .day 7, check_c717c743a0b1_21 .day 8, check_c717c743a0b1_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第二十三条　首次业主大会会议筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；
（三）确认业主身份，确定业主人数、所拥有的专有部分面积，以及业主在首次业主大会会议上的投票权数；
（四）制定首届业主委员会委员、候补委员选举办法，确定候选人名单；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业管理区域内显著位置进行不少于七日的公告。业主对业主身份、投票权数和管理规约、业主大会议事规则草案等提出异议的，业主大会筹备组应当予以复核或者修改，并告知异议人。
筹备组应当自组成之日起六十日内组织召开首次业主大会会议。业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则，并选举产生业主委员会之日起成立。筹备组在业主大会成立后自行解散。
日数余量 · 「自组成之日起六十日内」
-/
def check_c717c743a0b1_23 := remaining .day 60
theorem rule_c717c743a0b1_23 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c717c743a0b1_23 .day 59, check_c717c743a0b1_23 .day 60, check_c717c743a0b1_23 .day 61, check_c717c743a0b1_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第三十一条　业主委员会由业主大会会议选举产生，委员候选人由居（村）民委员会、业主推荐和业主自荐，经业主大会会议选举产生。业主委员会由五至十一名委员单数组成，每届任期不超过五年，可以连选连任。业主委员会应当自选举产生之日起七日内召开首次业主委员会会议，推选产生业主委员会主任一人，副主任一至二人，并在物业管理区域内显著位置进行不少于七日的公告。
业主委员会委员应当是物业管理区域内的业主，并符合下列条件：
（一）具有完全民事行为能力；
（二）遵守国家有关法律、法规以及管理规约、业主大会议事规则，履行业主义务；
（三）热心公益事业，责任心强，公正廉洁；
（四）具有一定的组织能力和文化水平；
（五）具备与履行职责相适应的时间；
（六）本人、配偶及其亲属未在为本物业管理区域提供服务的物业服务企业任职。
业主大会在选举业主委员会委员的同时，可以选举出业主委员会候补委员。候补委员列席业主委员会会议，不具有表决权。在个别业主委员会委员资格终止时，经业主委员会决定，从候补委员中按照得票多少依次递补，并在物业管理区域内显著位置进行不少于七日的公示。
日数余量 · 「自选举产生之日起七日内」
-/
def check_c717c743a0b1_31 := remaining .day 7
theorem rule_c717c743a0b1_31 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c717c743a0b1_31 .day 6, check_c717c743a0b1_31 .day 7, check_c717c743a0b1_31 .day 8, check_c717c743a0b1_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第三十二条　业主委员会应当自选举产生之日起三十日内，持下列资料到县物业行政主管部门办理备案：
（一）业主大会成立和业主委员会选举决议；
（二）管理规约；
（三）业主大会议事规则；
（四）业主委员会主任、副主任及其他成员名单；
（五）业主大会决定的其他重大事项。
符合备案条件的，县物业行政主管部门自收到备案资料后十日内予以备案并出具备案证明。
业主委员会任期内，备案内容发生变更的，业主委员会应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_c717c743a0b1_32 := remaining .day 30
theorem rule_c717c743a0b1_32 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c717c743a0b1_32 .day 29, check_c717c743a0b1_32 .day 30, check_c717c743a0b1_32 .day 31, check_c717c743a0b1_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第四十条　业主委员会任期届满六十日前，应当召开业主大会会议，完成换届选举；逾期未完成的，街道办事处或者乡镇人民政府应当组织完成。
业主委员会应当自新一届业主委员会履职之日起十日内，将其保管的档案资料、印章及业主共有的其他财物予以移交。拒不移交的，新一届业主委员会可以请求街道办事处或者乡镇人民政府督促其移交；必要时，由公安机关依法给予协助。
业主委员会委员任期内资格终止的，应当自终止之日起三日内移交其保管的前款规定的财物。
日数余量 · 「自新一届业主委员会履职之日起十日内」
-/
def check_c717c743a0b1_40 := remaining .day 10
theorem rule_c717c743a0b1_40 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c717c743a0b1_40 .day 9, check_c717c743a0b1_40 .day 10, check_c717c743a0b1_40 .day 11, check_c717c743a0b1_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第四十六条　物业服务企业应当自新建物业交接后三十日内，持下列文件向县物业行政主管部门办理备案：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的文件。
物业服务企业应当在备案后十五日内将备案情况，在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_c717c743a0b1_46 := remaining .day 30
theorem rule_c717c743a0b1_46 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c717c743a0b1_46 .day 29, check_c717c743a0b1_46 .day 30, check_c717c743a0b1_46 .day 31, check_c717c743a0b1_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第六十条　市、县物业行政主管部门应当建立物业管理服务投诉受理制度，公布投诉方式，接受业主、业主委员会、物业使用人的投诉，及时答复处理结果。经核查属实的，县物业行政主管部门应当向物业服务企业发出整改通知，责令其限期整改。
县城市综合执法、公安、市场监管、生态环境、卫生健康、发展改革、住房城乡建设等部门，应当加强物业管理区域内公共秩序、治安消防、物业服务收费、环境卫生、房屋使用、小区绿化等方面的监督管理，建立违法行为投诉登记制度，并在物业管理区域内显著位置公布联系方式，依法处理违法行为；有关部门应当自收到投诉之日起十五日内进行调查、处理，并答复投诉人。
日数余量 · 「自收到投诉之日起十五日内」
-/
def check_c717c743a0b1_60 := remaining .day 15
theorem rule_c717c743a0b1_60 (used : Nat) :
    (∃ r : Int, check_c717c743a0b1_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c717c743a0b1_60 .day 14, check_c717c743a0b1_60 .day 15, check_c717c743a0b1_60 .day 16, check_c717c743a0b1_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第八十四条　违反本条例规定的，按照下列规定处罚：
（一）违反本条例第十五条规定，物业管理区域内相关管线和设施设备验收合格后，专业经营单位未接收的，由物业行政主管部门责令限期改正，造成业主损失的，应当依法承担赔偿责任；
（二）违反本条例第十九条第二款规定，建设单位或者委托的物业服务企业未按照通知要求，向街道办事处或者乡镇人民政府报送筹备成立首次业主大会会议必要的资料的，由物业行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（三）违反本条例第二十条规定，建设单位拒不承担首次业主大会会议筹备经费的，由物业行政主管部门责令限期改正；逾期不改正的，处五万元以上十五万元以下罚款；
（四）违反本条例第五十三条、第五十四条规定，原物业服务企业未按期移交资料、财物或者擅自撤离的，由物业行政主管部门责令限期改正；逾期不改正的，由物业行政主管部门处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_c717c743a0b1_84 := inBand 5000000 15000000
theorem rule_c717c743a0b1_84 (fen : Nat) :
    check_c717c743a0b1_84 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_c717c743a0b1_84 4999999, check_c717c743a0b1_84 5000000, check_c717c743a0b1_84 15000000, check_c717c743a0b1_84 15000001) =
    (false, true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第八十五条　违反本条例第七十一条规定的，由物业行政主管部门或者其他依法行使监督管理权的部门按照下列规定予以处罚：
（一）违反第一款第一项规定，装修过程中擅自变动房屋建筑主体和承重结构的，责令限期改正，恢复原状，处以五万元以上十万元以下罚款。给他人造成损失的，责任人应当依法予以赔偿；
（二）违反第一款第二项规定，侵占、损坏物业共用部位、共用设施设备的，责令限期改正、恢复原状，并对个人处以二千元以上一万元以下罚款；对单位处以五万元以上十五万元以下罚款；
（三）违反第一款第四项规定，擅自改变建筑物及其附属设施用途，由业主委员会根据管理规约约定进行协调、处理；协调处理不成的，责令限期改正、恢复原状；情节严重的，可处以五千元以上二万元以下罚款；
（四）违反第一款第三项、第五项至十二项规定的，依照相关法律、法规实施行政处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c717c743a0b1_85 := inBand 5000000 10000000
theorem rule_c717c743a0b1_85 (fen : Nat) :
    check_c717c743a0b1_85 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c717c743a0b1_85 4999999, check_c717c743a0b1_85 5000000, check_c717c743a0b1_85 10000000, check_c717c743a0b1_85 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第八十六条　违反本条例规定，物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门及其工作人员有下列情形之一，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未按照规定履行监督管理职责，造成严重社会不良影响的；
（二）未按照规定及时组织成立首次业主大会会议筹备组、召开首次业主大会会议，造成不良后果的；
（三）未按照规定在物业管理区域内显著位置公布联系方式或者对物业服务活动中的投诉，不及时受理、依法处理的；
（四）发现违法行为或者接到举报后不及时查处的；
（五）截留、挪用、侵占或者未按时审核拨付住宅专项维修资金的；
（六）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「违反本条例规定，物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门及其工作人员有下列情形之一，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_c717c743a0b1_86 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c717c743a0b1_86 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c717c743a0b1_86 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c717c743a0b1_86, and_assoc]
example : (check_c717c743a0b1_86 false false false false false false, check_c717c743a0b1_86 false false false false false true, check_c717c743a0b1_86 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第三十三条　违反本条例规定，有下列情形之一的，由卫生计生行政主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）供水单位未按规定对其管辖范围内的供水设施、设备采取相应的卫生防护措施的；
（二）供水单位未建立卫生管理制度，或者未配备专、兼职生活饮用水卫生管理人员的；
（三）供水单位未按规定进行水质检测和公示的；
（四）供水单位、未按规定向卫生计生行政主管部门报送水质检验结果的；
（五）供水单位未按规定进行供水设施清洗消毒的；
（六）涉水产品生产单位未建立卫生安全管理制度，无原材料进货查验和产品销售记录，或者未按规定配备卫生管理人员的；
（七）涉水产品经营单位无进货查验记录和索证索票制度，或者无产品进货台账和销售台账的；
（八）涉水产品标签、说明书、检验项目不符合国家卫生标准的；
（九）从事生活饮用水供应、卫生管理、供水设备清洗、消毒、净水、取样、化验的人员和涉水产品生产单位中从事水质处理器、水处理材料生产的人员未取得健康证明的；
（十）现制现售饮用水生产经营者未按照规定进行水质检测的；
（十一）现制现售饮用水生产经营者未按规定向所在地卫生计生行政主管部门报送检测结果的；
（十二）拒绝、阻碍卫生执法人员实施监督检查或者监督抽检的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_cbdfd8f27e8b_33 := inBand 500000 1000000
theorem rule_cbdfd8f27e8b_33 (fen : Nat) :
    check_cbdfd8f27e8b_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cbdfd8f27e8b_33 499999, check_cbdfd8f27e8b_33 500000, check_cbdfd8f27e8b_33 1000000, check_cbdfd8f27e8b_33 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第三十四条　 违反本条例规定，有下列情形之一的，由卫生计生行政主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，并处三万元以上五万元以下罚款：
（一）供水单位供应的生活饮用水不符合国家卫生标准的；
（二）供水单位未配备满足净水工艺要求的水质净化处理设施、设备和必要的水质消毒设施，或者配备的设施、设备不能正常运转的；
（三）供水单位未取得卫生许可擅自供水的；
（四）供水单位的生活饮用水管网与非生活饮用水管网连接的；
（五）生产、经营未取得卫生许可的涉水产品，或者生产、经营的涉水产品不符合国家卫生标准的；
（六）涉水产品生产经营单位伪造、变造或者冒用卫生许可、标签、标识、说明书、检验报告的；
（七）涉水产品生产单位未按卫生许可文件批准的生产工艺要求组织生产的；
（八）使用不符合国家相关规定要求的原料，或者国家禁用的有毒、有害原料和回收废旧料生产涉水产品的；
（九）为公众提供生活饮用水或者相关设施的建设、施工单位以及机场、车站、医院、学校、宾馆、餐饮娱乐场所等公共场所和居民小区，采购、使用未取得卫生许可和不符合国家卫生标准的涉水产品的。
（十）生产经营现制现售饮用水的水质，不符合国家生活饮用水卫生标准的，
（十一）现制现售饮用水设备的选址、设计、水源选择不符合国家和省有关规定的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cbdfd8f27e8b_34 := inBand 1000000 3000000
theorem rule_cbdfd8f27e8b_34 (fen : Nat) :
    check_cbdfd8f27e8b_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbdfd8f27e8b_34 999999, check_cbdfd8f27e8b_34 1000000, check_cbdfd8f27e8b_34 3000000, check_cbdfd8f27e8b_34 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第四十一条　 本条例自2018年2月1日起施行。
施行日 · 「本条例自2018年2月1日起施行。」
-/
def check_cbdfd8f27e8b_41 := reached 20180201
theorem rule_cbdfd8f27e8b_41 (d : Nat) (h : check_cbdfd8f27e8b_41 d) (later : Nat) (le : d ≤ later) :
    check_cbdfd8f27e8b_41 later := reached_later h le
example : ¬ check_cbdfd8f27e8b_41 20180131 ∧ check_cbdfd8f27e8b_41 20180201 := by
  unfold check_cbdfd8f27e8b_41 reached
  decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第六条　经营增值电信业务，应当具备下列条件：
（一）经营者为依法设立的公司；
（二）有与从事经营活动相适应的场地和资金；
（三）有与开办经营活动相适应的专业技术人员；
（四）有可行性研究报告；
（五）有技术组网方案；
（六）有为用户提供长期服务的信誉及承诺；
（七）国家规定的其他条件。
全部条件 · 「经营增值电信业务，应当具备下列条件：」
-/
def check_d7c453eee350_6 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_d7c453eee350_6 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d7c453eee350_6 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_d7c453eee350_6, and_assoc]
example : (check_d7c453eee350_6 true true true true true true true, check_d7c453eee350_6 true true true true true true false, check_d7c453eee350_6 false true true true true true true) =
    (true, false, false) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第十三条　电信业务经营者应当执行国家规定的电信服务标准，简化资费结构，提高资费透明度，提升网络质量水平，推进网络提速降费。电信业务经营者提供服务的种类、范围、资费标准和时限，应当及时向社会公布。
电信业务经营者应当及时受理用户的投诉，对用户的投诉应当在十五日内予以答复。
用户对电信业务经营者的处理结果不满意，可以向省电信管理机构提出申诉。受理机构应当在收到申诉后三十日内将处理情况告知申诉人。
代办电信业务单位（个人）的服务质量，由委托的电信业务经营者对用户负责。
日数余量 · 「十五日内」
-/
def check_d7c453eee350_13 := remaining .day 15
theorem rule_d7c453eee350_13 (used : Nat) :
    (∃ r : Int, check_d7c453eee350_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d7c453eee350_13 .day 14, check_d7c453eee350_13 .day 15, check_d7c453eee350_13 .day 16, check_d7c453eee350_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第十七条　电信业务经营者在电信服务中不得有下列行为：
（一）以任何方式限定电信用户使用其指定的业务；
（二）限定电信用户购买其指定的电信终端设备或者拒绝电信用户使用自备的已经取得进网许可的电信终端设备；
（三）无正当理由拒绝、拖延或者中止对电信用户的服务；
（四）不履行对电信用户的承诺或者做容易引起误解的虚假宣传；
（五）对电信用户的合理要求进行刁难或者对投诉的电信用户进行打击报复；
（六）其他损害电信用户合法权益的行为。
禁止行为 · 「电信业务经营者在电信服务中不得有下列行为：」
-/
def check_d7c453eee350_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7c453eee350_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7c453eee350_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7c453eee350_17, and_assoc]
example : (check_d7c453eee350_17 false false false false false false, check_d7c453eee350_17 false false false false false true, check_d7c453eee350_17 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第三十六条　禁止下列危及电信设施安全和电信网络、信息安全的行为：
（一）向公用电话亭、分线盒等电信设施投掷杂物；
（二）在电杆、拉线、标桩等电信设施上拴牲畜、堆放物品；
（三）在距电杆、拉线5米内挖沙、取土、推土，在架空线路两侧各2米、天线区域周围2米内地面上建房搭棚；
（四）在埋有地下管道、电（光）缆的地面两侧各1米内建房搭棚，各3米内挖沙、取土、挖沟、掘井、钻井、设置化粪池、沼气池、牲畜圈；
（五）在埋有地下管道、电（光）缆的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（六）在危及电信设施安全的范围内点火烧荒、烧窑、爆破、堆放或者停放易燃易爆物品；
（七）在设有水底、海底电（光）缆的水域抛锚、拖网、挖沙、爆破以及从事其他危及电（光）缆安全的作业；
（八）侵占、哄抢、破坏、盗窃电信设施或者擅自拆除电信设施；
（九）阻碍电信业务经营者及电信设施建设单位对电信设施的正常建设和维护；
（十）利用相关技术手段、设备或者平台，对电信设施的正常运行进行干扰、侵害或者破坏；
（十一）其他危及电信设施安全和电信网络、信息安全的行为。
禁止行为 · 「禁止下列危及电信设施安全和电信网络、信息安全的行为：」
-/
def check_d7c453eee350_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d7c453eee350_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d7c453eee350_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d7c453eee350_36, and_assoc]
example : (check_d7c453eee350_36 false false false false false false false false false false false, check_d7c453eee350_36 false false false false false false false false false false true, check_d7c453eee350_36 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第四十三条　违反本条例第十八条第一款规定，未在其网站主页上标明其经营许可证编号或者备案编号的，由省电信管理机构责令改正，处五千元以上五万元以下的罚款。
违反本条例第十八条第二款规定，应当记录内容没有记录，或者没有按规定时间保存记录备份的，由省电信管理机构责令改正；情节严重的，责令停业整顿或者暂时关闭网站。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d7c453eee350_43 := inBand 500000 5000000
theorem rule_d7c453eee350_43 (fen : Nat) :
    check_d7c453eee350_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d7c453eee350_43 499999, check_d7c453eee350_43 500000, check_d7c453eee350_43 5000000, check_d7c453eee350_43 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第二十五条　任何单位和个人不得擅自从事下列作业或者活动；确需从事的，应当经市电力管理部门批准，并采取安全措施后方可进行：
（一）在架空电力线路保护区内进行农田水利、公路等基本建设工程及打桩、钻探、挖掘等作业；
（二）起重机械的任何部位进入架空电力线路保护区施工；
（三）机械及装载物小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；
（四）在电力电缆线路保护区内作业。
电力管理部门应当在收到申请之日起十日内，征求相关部门和电力设施所有权人的意见，并作出是否批准的决定。
日数余量 · 「十日内」
-/
def check_28c7987d7db7_25 := remaining .day 10
theorem rule_28c7987d7db7_25 (used : Nat) :
    (∃ r : Int, check_28c7987d7db7_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_28c7987d7db7_25 .day 9, check_28c7987d7db7_25 .day 10, check_28c7987d7db7_25 .day 11, check_28c7987d7db7_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第三十一条　有下列情形之一的，电力设施所有权人可以先行对树木采取修剪、砍伐或者其他处理措施，事后十五日内书面通知树木所有权人，并将砍伐树木的情况报所在地县以上林业草原行政主管部门：
（一）生产作业、交通事故等外力因素致使树木倾斜或者倒伏，危及电力设施安全的；
（二）因不可抗力造成树木危及电力设施安全的；
（三）自然生长树木已经造成放电、碰线、电力供应中断或者森林火灾的；
（四）处置电力设施突发事件，需要采取相应应急措施的；
（五）其他严重危害电力设施安全的情形。
任一情形 · 「有下列情形之一的，电力设施所有权人可以先行对树木采取修剪、砍伐或者其他处理措施，事后十五日内书面通知树木所有权人，并将砍伐树木的情况报所在地县以上林业草原行政主管部门：」
-/
def check_28c7987d7db7_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_28c7987d7db7_31 (x1 x2 x3 x4 x5 : Bool) :
    check_28c7987d7db7_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_28c7987d7db7_31, and_assoc]
example : (check_28c7987d7db7_31 false false false false false, check_28c7987d7db7_31 false false false false true, check_28c7987d7db7_31 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第二十一条　乘客乘用电梯应当文明有序，按照安全注意事项和警示标志正确使用电梯，不得有下列行为：
（一）拆除、毁坏安全警示标志、紧急报警装置或者电梯零部件；
（二）采用非安全手段开启电梯层门、轿门；
（三）超过电梯额定载荷运载货物；
（四）在自动扶梯、自动人行道及出入口逆行、嬉戏打闹、滞留；
（五）其他危及电梯安全运行或者他人乘坐安全的行为。
禁止行为 · 「乘客乘用电梯应当文明有序，按照安全注意事项和警示标志正确使用电梯，不得有下列行为：」
-/
def check_e5f1bc90fe6c_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5f1bc90fe6c_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e5f1bc90fe6c_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5f1bc90fe6c_21, and_assoc]
example : (check_e5f1bc90fe6c_21 false false false false false, check_e5f1bc90fe6c_21 false false false false true, check_e5f1bc90fe6c_21 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第二十二条　移装电梯应当符合法律、法规、安全技术规范和国家相关标准，并进行安全评估。
电梯有下列情形之一的，不得移装：
（一）整机使用年限十五年以上且未经重大修理的；
（二）技术资料不齐全的；
（三）经检验不合格的。
任一情形 · 「电梯有下列情形之一的，不得移装：」
-/
def check_e5f1bc90fe6c_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e5f1bc90fe6c_22 (x1 x2 x3 : Bool) :
    check_e5f1bc90fe6c_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e5f1bc90fe6c_22, and_assoc]
example : (check_e5f1bc90fe6c_22 false false false, check_e5f1bc90fe6c_22 false false true, check_e5f1bc90fe6c_22 true false false) =
    (false, true, true) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第二十四条　电梯拟停用一年以上的，电梯使用单位应当采取有效的保护措施，设置停用标志，并在停用后三十日内到有关部门办理停用手续；存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用单位应当按照国家有关规定及时向所在地市场监督管理部门报告，办理报废手续。
日数余量 · 「三十日内」
-/
def check_e5f1bc90fe6c_24 := remaining .day 30
theorem rule_e5f1bc90fe6c_24 (used : Nat) :
    (∃ r : Int, check_e5f1bc90fe6c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5f1bc90fe6c_24 .day 29, check_e5f1bc90fe6c_24 .day 30, check_e5f1bc90fe6c_24 .day 31, check_e5f1bc90fe6c_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第三十五条　检验、检测工作完成后，检验、检测机构应当在十个工作日内出具检验、检测报告，并及时上传至电梯安全管理服务平台。
电梯使用单位应当及时公示检测结果，公示期不少于三十日；对于检测中发现的问题和隐患，应当及时采取措施予以消除，并及时将整改情况进行公示。
工作日数余量 · 「十个工作日内」
-/
def check_e5f1bc90fe6c_35 := remaining .workday 10
theorem rule_e5f1bc90fe6c_35 (used : Nat) :
    (∃ r : Int, check_e5f1bc90fe6c_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e5f1bc90fe6c_35 .workday 9, check_e5f1bc90fe6c_35 .workday 10, check_e5f1bc90fe6c_35 .workday 11, check_e5f1bc90fe6c_35 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十三条　新安装电梯、在用载人电梯未按照第十条规定安装相关设施、装置的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e5f1bc90fe6c_43 := inBand 1000000 10000000
theorem rule_e5f1bc90fe6c_43 (fen : Nat) :
    check_e5f1bc90fe6c_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e5f1bc90fe6c_43 999999, check_e5f1bc90fe6c_43 1000000, check_e5f1bc90fe6c_43 10000000, check_e5f1bc90fe6c_43 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十四条　违反本条例规定，电梯制造单位有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处两万元以上十万元以下罚款：
（一）未履行保修期限内的保修义务的；
（二）设置技术障碍，影响电梯正常运行和维护保养的。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_e5f1bc90fe6c_44 := inBand 2000000 10000000
theorem rule_e5f1bc90fe6c_44 (fen : Nat) :
    check_e5f1bc90fe6c_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e5f1bc90fe6c_44 1999999, check_e5f1bc90fe6c_44 2000000, check_e5f1bc90fe6c_44 10000000, check_e5f1bc90fe6c_44 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十五条　违反本条例规定，电梯使用单位有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上两万元以下罚款：
（一）未将安全技术档案以数据形式上传至电梯安全管理服务平台的；
（二）未保证紧急报警装置有效使用的；
（三）发生乘客被困故障时，未立即通知电梯维护保养单位，并迅速组织救援的；
（四）对检测中发现的问题和隐患，未及时采取措施予以消除，或者未及时将整改情况进行公示的。
罚款区间 · 「一万元以上两万元以下罚款」
-/
def check_e5f1bc90fe6c_45 := inBand 1000000 2000000
theorem rule_e5f1bc90fe6c_45 (fen : Nat) :
    check_e5f1bc90fe6c_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_e5f1bc90fe6c_45 999999, check_e5f1bc90fe6c_45 1000000, check_e5f1bc90fe6c_45 2000000, check_e5f1bc90fe6c_45 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十六条　违反本条例规定，电梯维护保养单位未履行维护保养责任的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e5f1bc90fe6c_46 := inBand 1000000 10000000
theorem rule_e5f1bc90fe6c_46 (fen : Nat) :
    check_e5f1bc90fe6c_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e5f1bc90fe6c_46 999999, check_e5f1bc90fe6c_46 1000000, check_e5f1bc90fe6c_46 10000000, check_e5f1bc90fe6c_46 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十七条　违反本条例规定，开展检测工作的电梯使用单位、维护保养单位和电梯检验、检测机构有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上两万元以下罚款：
（一）电梯检验、检测机构在同一市同时开展电梯检验、检测活动的；
（二）检验、检测过程未全程录像记录的；
（三）未及时将检验、检测报告上传至电梯安全管理服务平台的。
罚款区间 · 「一万元以上两万元以下罚款」
-/
def check_e5f1bc90fe6c_47 := inBand 1000000 2000000
theorem rule_e5f1bc90fe6c_47 (fen : Nat) :
    check_e5f1bc90fe6c_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_e5f1bc90fe6c_47 999999, check_e5f1bc90fe6c_47 1000000, check_e5f1bc90fe6c_47 2000000, check_e5f1bc90fe6c_47 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十八条　本条例自2021年2月1日起施行。
施行日 · 「本条例自2021年2月1日起施行。」
-/
def check_e5f1bc90fe6c_48 := reached 20210201
theorem rule_e5f1bc90fe6c_48 (d : Nat) (h : check_e5f1bc90fe6c_48 d) (later : Nat) (le : d ≤ later) :
    check_e5f1bc90fe6c_48 later := reached_later h le
example : ¬ check_e5f1bc90fe6c_48 20210131 ∧ check_e5f1bc90fe6c_48 20210201 := by
  unfold check_e5f1bc90fe6c_48 reached
  decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文
第十四条　禁止在畜禽饲养中实施下列行为：
（一）使用瘦肉精、三聚氰胺等国家规定禁止使用的药品和其他化合物；
（二）超限量使用兽药、饲料添加剂或者违反畜禽休药期用药；
（三）使用未经高温处理的餐馆、食堂的泔水饲养畜禽；
（四）在垃圾场或者使用垃圾场中的物质饲养畜禽；
（五）法律、法规和国务院畜牧兽医行政主管部门规定的危害人和畜禽健康的其他行为。
禁止行为 · 「禁止在畜禽饲养中实施下列行为：」
-/
def check_95a90ad40c50_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95a90ad40c50_14 (x1 x2 x3 x4 x5 : Bool) :
    check_95a90ad40c50_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95a90ad40c50_14, and_assoc]
example : (check_95a90ad40c50_14 false false false false false, check_95a90ad40c50_14 false false false false true, check_95a90ad40c50_14 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文
第四十三条　违反本条例规定，畜牧兽医主管部门、其他相关部门及其工作人员有下列情形之一的，由其所在单位或者上级主管部门、监察机关责令改正，对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）未按照国家规定对畜禽产品质量安全进行监督检查的；
（二）对饲养、收购、屠宰和贮运过程中的违法行为未依法制止或应给予处罚而未处罚的；
（三）对畜禽产品质量安全的举报投诉，未依法处理或者答复的；
（四）畜禽产品检疫机构及其检疫人员出具虚假检疫证明的；
（五）未依法履行职责，出现重大畜禽产品质量安全事故、造成严重社会影响的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，畜牧兽医主管部门、其他相关部门及其工作人员有下列情形之一的，由其所在单位或者上级主管部门、监察机关责令改正，对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_95a90ad40c50_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95a90ad40c50_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95a90ad40c50_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95a90ad40c50_43, and_assoc]
example : (check_95a90ad40c50_43 false false false false false false, check_95a90ad40c50_43 false false false false false true, check_95a90ad40c50_43 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第十条　畜禽定点屠宰厂应当具备下列条件：
（一）有与屠宰规模相适应，水质符合国家规定标准的水源条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间以及畜禽屠宰设备、冷藏设施和运载工具；
（三）有与屠宰规模相适应并依法取得健康证明的屠宰技术人员；
（四）有与屠宰规模相适应并经考核合格的肉品品质检验人员；
（五）有符合国家规定要求的检验设备、消毒设施和消毒药品；
（六）有符合环境保护要求的污染防治设施；
（七）有病害畜禽及畜禽产品无害化处理设施；
（八）依法取得动物防疫条件合格证。
全部条件 · 「畜禽定点屠宰厂应当具备下列条件：」
-/
def check_c7178334f4ab_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_c7178334f4ab_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c7178334f4ab_10 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_c7178334f4ab_10, and_assoc]
example : (check_c7178334f4ab_10 true true true true true true true true, check_c7178334f4ab_10 true true true true true true true false, check_c7178334f4ab_10 false true true true true true true true) =
    (true, false, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十三条　违反本条例规定，未经定点非法从事畜禽屠宰活动的，由畜牧兽医行政主管部门责令停止违法行为，没收屠宰的畜禽、畜禽产品、屠宰工具和设备以及违法所得，并处货值金额三倍以上五倍以下的罚款；货值金额难以确定的，对个人并处五千元以上一万元以下的罚款，对非法从事畜类屠宰活动的单位并处十万元以上二十万元以下的罚款，对非法从事禽类屠宰活动的单位并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十四条第二款规定，出租、出借或者转让畜禽定点屠宰标志牌或者证书的，由市人民政府取消其畜禽定点屠宰资格；有违法所得的，由畜牧兽医行政主管部门没收违法所得。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c7178334f4ab_33 := inBand 500000 1000000
theorem rule_c7178334f4ab_33 (fen : Nat) :
    check_c7178334f4ab_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c7178334f4ab_33 499999, check_c7178334f4ab_33 500000, check_c7178334f4ab_33 1000000, check_c7178334f4ab_33 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十四条　违反本条例第九条第二款规定，小型畜禽定点屠宰点屠宰的畜禽产品超出规定区域销售的，由食品药品监督管理部门没收违法所得，并处货值金额一倍以上三倍以下的罚款；货值金额难以确定的，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_c7178334f4ab_34 := inBand 100000 500000
theorem rule_c7178334f4ab_34 (fen : Nat) :
    check_c7178334f4ab_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c7178334f4ab_34 99999, check_c7178334f4ab_34 100000, check_c7178334f4ab_34 500000, check_c7178334f4ab_34 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十五条　违反本条例第十六条、第十七条、第十八条和第十九条第一款规定，畜禽定点屠宰厂、点未按规定进行畜禽屠宰和肉品品质检验的，未如实记录、保存畜禽来源和畜禽产品流向的，由畜牧兽医行政主管部门责令限期改正，处两万元以上五万元以下的罚款；逾期不改正的，责令停业整顿，对其主要负责人处五千元以上一万元以下的罚款。
罚款区间 · 「两万元以上五万元以下的罚款」
-/
def check_c7178334f4ab_35 := inBand 2000000 5000000
theorem rule_c7178334f4ab_35 (fen : Nat) :
    check_c7178334f4ab_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c7178334f4ab_35 1999999, check_c7178334f4ab_35 2000000, check_c7178334f4ab_35 5000000, check_c7178334f4ab_35 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十六条　违反本条例第十九条第二款规定，畜禽定点屠宰厂、点出厂未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由畜牧兽医行政主管部门责令停业整顿，没收畜禽产品和违法所得，并处货值金额一倍以上三倍以下的罚款，对其主要负责人处一万元以上两万元以下的罚款；货值金额难以确定的，对畜类定点屠宰厂并处五万元以上十万元以下的罚款，对禽类定点屠宰厂和小型畜禽定点屠宰点并处一万元以上五万元以下的罚款。
上述违法行为造成严重后果的，由市人民政府取消其畜禽定点屠宰资格；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def check_c7178334f4ab_36 := inBand 1000000 2000000
theorem rule_c7178334f4ab_36 (fen : Nat) :
    check_c7178334f4ab_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_c7178334f4ab_36 999999, check_c7178334f4ab_36 1000000, check_c7178334f4ab_36 2000000, check_c7178334f4ab_36 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十七条　违反本条例第二十三条第一款规定，畜禽定点屠宰厂、点以及其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由畜牧兽医行政主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得，并处货值金额三倍以上五倍以下的罚款，对畜禽定点屠宰厂或者其他单位的主要负责人处一万元以上两万元以下的罚款，构成犯罪的，依法追究刑事责任；货值金额难以确定的，按照以下规定处以罚款：
（一）对畜类、畜类产品注水或者注入其他物质的，对畜禽定点屠宰厂或者其他单位并处五万元以上十万元以下的罚款，对个人并处一万元以上两万元以下的罚款；小型畜禽定点屠宰点对畜类、畜类产品注水或者注入其他物质的，并处一万元以上五万元以下的罚款。
（二）对禽类、禽类产品注水或者注入其他物质的，对畜禽定点屠宰厂或者其他单位并处一万元以上五万元以下的罚款，对个人并处一千元以上五千元以下的罚款；小型畜禽定点屠宰点对禽类、禽类产品注水或者注入其他物质的，并处一万元以上五万元以下的罚款。
畜禽定点屠宰厂、点对畜禽、畜禽产品注水或者注入其他物质的，除依照前款的规定处罚外，还应当由畜牧兽医行政主管部门责令停业整顿；造成严重后果，或者两次以上对畜禽、畜禽产品注水或者注入其他物质的，由市人民政府取消其畜禽定点屠宰资格。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c7178334f4ab_37 := inBand 5000000 10000000
theorem rule_c7178334f4ab_37 (fen : Nat) :
    check_c7178334f4ab_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c7178334f4ab_37 4999999, check_c7178334f4ab_37 5000000, check_c7178334f4ab_37 10000000, check_c7178334f4ab_37 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十八条　违反本条例第二十三条第二款规定，畜禽定点屠宰厂、点屠宰注水或者注入其他物质的畜禽的，由畜牧兽医行政主管部门责令改正，没收注水或者注入其他物质的畜禽、畜禽产品以及违法所得，并处货值金额一倍以上三倍以下的罚款，对其主要负责人处一万元以上两万元以下的罚款；货值金额难以确定的，并处两万元以上五万元以下的罚款；拒不改正的，责令停业整顿；造成严重后果的，由市人民政府取消其畜禽定点屠宰资格。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def check_c7178334f4ab_38 := inBand 1000000 2000000
theorem rule_c7178334f4ab_38 (fen : Nat) :
    check_c7178334f4ab_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_c7178334f4ab_38 999999, check_c7178334f4ab_38 1000000, check_c7178334f4ab_38 2000000, check_c7178334f4ab_38 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第四十条　违反本条例第二十六条规定，为未经定点违法从事畜禽屠宰活动的单位或者个人提供畜禽屠宰场所或者畜禽产品储存设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位或者个人提供场所的，由畜牧兽医行政主管部门责令改正，没收违法所得，对单位并处两万元以上五万元以下的罚款，对个人并处五千元以上一万元以下的罚款。
罚款区间 · 「两万元以上五万元以下的罚款」
-/
def check_c7178334f4ab_40 := inBand 2000000 5000000
theorem rule_c7178334f4ab_40 (fen : Nat) :
    check_c7178334f4ab_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c7178334f4ab_40 1999999, check_c7178334f4ab_40 2000000, check_c7178334f4ab_40 5000000, check_c7178334f4ab_40 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第四十一条　违反本条例第二十八条第一款和第二款规定，销售、使用非畜禽定点屠宰厂、点屠宰的畜禽产品、未经肉品品质检验或者检验不合格的畜禽产品以及注水或者注入其他物质的畜禽产品的，由食品药品监督管理部门没收尚未销售、使用的畜禽产品以及违法所得，并处货值金额三倍以上五倍以下的罚款；货值金额难以确定的，按照以下规定处以罚款：
（一）非法销售、使用畜类产品的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上两万元以下的罚款；
（二）非法销售、使用禽类产品的，对单位并处一万元以上五万元以下的罚款，对个人并处一千元以上五千元以下的罚款。
违反第二十八条第四款规定加工、销售种猪和晚阉猪肉品的，由食品药品监督管理部门或者畜牧兽医行政主管部门按照各自职责分工责令停止销售，没收违法销售的肉品以及违法所得，并处货值金额一倍以上三倍以下的罚款。
上述违法行为情节严重的，由原发证（照）机关吊销有关证照；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c7178334f4ab_41 := inBand 5000000 10000000
theorem rule_c7178334f4ab_41 (fen : Nat) :
    check_c7178334f4ab_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c7178334f4ab_41 4999999, check_c7178334f4ab_41 5000000, check_c7178334f4ab_41 10000000, check_c7178334f4ab_41 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文
第五十七条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_6eb7027b236e_57 := reached 20201101
theorem rule_6eb7027b236e_57 (d : Nat) (h : check_6eb7027b236e_57 d) (later : Nat) (le : d ≤ later) :
    check_6eb7027b236e_57 later := reached_later h le
example : ¬ check_6eb7027b236e_57 20201031 ∧ check_6eb7027b236e_57 20201101 := by
  unfold check_6eb7027b236e_57 reached
  decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文
第四十六条　有下列情形之一的，省、市、县知识产权管理部门在行政执法过程中应当对侵权人从重处罚：
（一）知识产权侵权纠纷行政裁决、司法判决生效后，侵权人以相同行为再次侵犯同一知识产权的；
（二）五年内实施两次以上商标侵权行为的。
任一情形 · 「有下列情形之一的，省、市、县知识产权管理部门在行政执法过程中应当对侵权人从重处罚：」
-/
def check_250f920bf3a6_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_250f920bf3a6_46 (x1 x2 : Bool) :
    check_250f920bf3a6_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_250f920bf3a6_46]
example : (check_250f920bf3a6_46 false false, check_250f920bf3a6_46 false true, check_250f920bf3a6_46 true false) =
    (false, true, true) := by decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文
第四十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_250f920bf3a6_49 := reached 20211001
theorem rule_250f920bf3a6_49 (d : Nat) (h : check_250f920bf3a6_49 d) (later : Nat) (le : d ≤ later) :
    check_250f920bf3a6_49 later := reached_later h le
example : ¬ check_250f920bf3a6_49 20210930 ∧ check_250f920bf3a6_49 20211001 := by
  unfold check_250f920bf3a6_49 reached
  decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文
第十条　石油勘探开发单位应当采取消音、隔音、防震等措施，防止和减轻物理探测作业产生的噪声和震动污染。在城市市区范围内作业的，应当符合国家规定的环境噪声排放标准。
禁止夜间在城市市区噪声敏感建筑物集中区域和自然保护区、重要养殖区从事产生噪声污染的作业。因生产工艺要求或者物理勘探等特殊需要必须连续作业的，石油勘探开发单位应当向县级以上人民政府生态环境主管部门等有关部门提出申请，经同意方可作业，并公告附近单位和居民。上述部门接到申请后，应当在十个工作日内作出同意或者不同意的决定。
工作日数余量 · 「十个工作日内」
-/
def check_3003a132e844_10 := remaining .workday 10
theorem rule_3003a132e844_10 (used : Nat) :
    (∃ r : Int, check_3003a132e844_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3003a132e844_10 .workday 9, check_3003a132e844_10 .workday 10, check_3003a132e844_10 .workday 11, check_3003a132e844_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文
第十三条　石油勘探开发作业应当严格执行操作规范，防止或者减少落地油泥的产生。对落地的油泥应当在完成试油、修井作业后三日内清除。
日数余量 · 「三日内」
-/
def check_3003a132e844_13 := remaining .day 3
theorem rule_3003a132e844_13 (used : Nat) :
    (∃ r : Int, check_3003a132e844_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3003a132e844_13 .day 2, check_3003a132e844_13 .day 3, check_3003a132e844_13 .day 4, check_3003a132e844_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文
第二十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门依照管理权限责令改正，消除污染，并按照下列规定处以罚款；逾期不采取治理措施的，其责令改正的部门或者机构可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）落地油泥未在规定时间内清除，或者随意排放、掩埋、焚烧落地油泥和其它废弃物的，处一万元以上十万元以下的罚款；
（二）固体废物存放场及泥浆存放池不符合国家规定标准的，处一万元以上十万元以下的罚款；
（三）含有毒性化学药剂的泥浆、含油岩屑、污油、油泥或者清罐浮渣、底泥等污染物未按照危险废物管理规定进行转移、贮存和处理的，处一万元以上十万元以下的罚款；
（四）运输原油、化学药剂等的车辆渗漏、溢流或散落污染物的，处五千元以上五万元以下的罚款；
（五）对产生的废水、废液未进行回收、利用或者无害化处理，随意排放的，按照《中华人民共和国水污染防治法》相关规定处以罚款。
发生井喷、管道破裂、气井泄露等突发性环境污染事故的，按照《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》《中华人民共和国突发事件应对法》相关规定予以处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3003a132e844_23 := inBand 500000 5000000
theorem rule_3003a132e844_23 (fen : Nat) :
    check_3003a132e844_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3003a132e844_23 499999, check_3003a132e844_23 500000, check_3003a132e844_23 5000000, check_3003a132e844_23 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文
第二十五条　违反本条例规定，对石油勘探开发作业产生的气体污染物未进行回收、处理或者综合利用，违规排放的，由县级以上人民政府生态环境主管部门依照管理权限责令停止违法行为，限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3003a132e844_25 := inBand 1000000 5000000
theorem rule_3003a132e844_25 (fen : Nat) :
    check_3003a132e844_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3003a132e844_25 999999, check_3003a132e844_25 1000000, check_3003a132e844_25 5000000, check_3003a132e844_25 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文
第十六条　在勘查许可证有效期内，有下列情形之一的，向原登记部门申请办理变更登记手续：
（一）变更勘查作业区范围；
（二）变更勘查工作对象；
（三）转让探矿权；
（四）改变勘查施工单位；
（五）变更勘查工作阶段。
任一情形 · 「在勘查许可证有效期内，有下列情形之一的，向原登记部门申请办理变更登记手续：」
-/
def check_4d35f96b8c0c_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4d35f96b8c0c_16 (x1 x2 x3 x4 x5 : Bool) :
    check_4d35f96b8c0c_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4d35f96b8c0c_16, and_assoc]
example : (check_4d35f96b8c0c_16 false false false false false, check_4d35f96b8c0c_16 false false false false true, check_4d35f96b8c0c_16 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文
第四十条　破坏或者擅自移动矿区范围界桩或者地面标志的，由县以上自然资源主管部门责令限期恢复，并处200元以上1000元以下的罚款。情节严重的，处5000元以上3万元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_4d35f96b8c0c_40 := inBand 20000 100000
theorem rule_4d35f96b8c0c_40 (fen : Nat) :
    check_4d35f96b8c0c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4d35f96b8c0c_40 19999, check_4d35f96b8c0c_40 20000, check_4d35f96b8c0c_40 100000, check_4d35f96b8c0c_40 100001) =
    (false, true, true, false) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文
第十条　矿业权有下列情形之一的，不得延续：
（一）未依法提交矿山地质环境保护与土地复垦方案的；
（二）未按规定缴纳矿业权出让收益的；
（三）已有矿山不符合矿产资源规划确定的最低开采规模，未按规定整改到位的；
（四）未按照矿产资源开发利用方案开采的；
（五）未按照矿山地质环境保护与土地复垦方案完成恢复治理任务的；
（六）法律、法规规定的其他情形。
任一情形 · 「矿业权有下列情形之一的，不得延续：」
-/
def check_df5549b40c7b_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_df5549b40c7b_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_df5549b40c7b_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_df5549b40c7b_10, and_assoc]
example : (check_df5549b40c7b_10 false false false false false false, check_df5549b40c7b_10 false false false false false true, check_df5549b40c7b_10 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文
第三十五条　矿山企业有下列行为之一的，责令停止建设或者停产停业整顿，限期改正；逾期未改正的，处五十万元以上一百万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未按照规定对矿山建设项目进行安全评价的；
（二）矿山建设项目没有安全设施设计或者安全设施设计未按照规定报经有关部门审查同意的；
（三）矿山建设项目的施工单位未按照批准的安全设施设计施工的；
（四）矿山建设项目竣工投入生产或者使用前，安全设施未经验收合格的。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_df5549b40c7b_35 := inBand 50000000 100000000
theorem rule_df5549b40c7b_35 (fen : Nat) :
    check_df5549b40c7b_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_df5549b40c7b_35 49999999, check_df5549b40c7b_35 50000000, check_df5549b40c7b_35 100000000, check_df5549b40c7b_35 100000001) =
    (false, true, true, false) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文
第三十七条　矿山综合治理有关部门及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门依法给予行政处分：
（一）对不符合法定条件的矿山建设项目涉及安全生产的事项予以批准或者验收通过的；
（二）对不具备法定条件的矿山项目予以批准勘查、开采矿产资源或者延续矿业权的；
（三）对违法采矿行为或者破坏矿山地质环境的违法行为不依法予以制止、查处的；
（四）未履行尾矿库安全监督管理职责，或者未对采矿权人履行矿山地质环境保护与治理恢复义务的情况进行监督检查的；
(五)有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「矿山综合治理有关部门及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门依法给予行政处分：」
-/
def check_df5549b40c7b_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df5549b40c7b_37 (x1 x2 x3 x4 x5 : Bool) :
    check_df5549b40c7b_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df5549b40c7b_37, and_assoc]
example : (check_df5549b40c7b_37 false false false false false, check_df5549b40c7b_37 false false false false true, check_df5549b40c7b_37 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第五十三条　市场信用信息采集单位及其工作人员违反本条例规定，有下列行为之一的，由社会信用主管部门或者法律、法规规定的部门责令改正，对单位处五万元以上五十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款；有违法所得的，没收违法所得：
（一）未经信用主体同意，采集的市场信用信息涉及个人信息的；
（二）通过虚假宣传、承诺评价等级等方式承揽业务，或者对信用主体进行虚假评级评价的；
（三）未按规定对异议信息进行核查和处理的；
（四）侵害信用主体合法权益的其他行为。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_3605e77d032a_53 := inBand 5000000 50000000
theorem rule_3605e77d032a_53 (fen : Nat) :
    check_3605e77d032a_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3605e77d032a_53 4999999, check_3605e77d032a_53 5000000, check_3605e77d032a_53 50000000, check_3605e77d032a_53 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第二十八条　对符合社区戒毒、社区康复情形的人员，公安机关应当依法作出决定，责令其接受社区戒毒、社区康复。
社区戒毒、社区康复人员应当在法定期限内到执行地乡镇人民政府、街道办事处报到，无正当理由逾期不报到的，执行地乡镇人民政府、街道办事处应当在其报到时限逾期后三日内通报作出社区戒毒、社区康复决定的公安机关以及执行地公安机关。
社区戒毒、社区康复人员的家属和其就医、就业、就学所在单位，应当配合乡镇人民政府、街道办事处开展社区戒毒、社区康复工作。
日数余量 · 「三日内」
-/
def check_cb6b65fc9be5_28 := remaining .day 3
theorem rule_cb6b65fc9be5_28 (used : Nat) :
    (∃ r : Int, check_cb6b65fc9be5_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_cb6b65fc9be5_28 .day 2, check_cb6b65fc9be5_28 .day 3, check_cb6b65fc9be5_28 .day 4, check_cb6b65fc9be5_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第四十六条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_cb6b65fc9be5_46 := reached 20260201
theorem rule_cb6b65fc9be5_46 (d : Nat) (h : check_cb6b65fc9be5_46 d) (later : Nat) (le : d ≤ later) :
    check_cb6b65fc9be5_46 later := reached_later h le
example : ¬ check_cb6b65fc9be5_46 20260131 ∧ check_cb6b65fc9be5_46 20260201 := by
  unfold check_cb6b65fc9be5_46 reached
  decide

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文
第三十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_a273af02f0cb_37 := reached 20251201
theorem rule_a273af02f0cb_37 (d : Nat) (h : check_a273af02f0cb_37 d) (later : Nat) (le : d ≤ later) :
    check_a273af02f0cb_37 later := reached_later h le
example : ¬ check_a273af02f0cb_37 20251130 ∧ check_a273af02f0cb_37 20251201 := by
  unfold check_a273af02f0cb_37 reached
  decide

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文
第二十条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_d502d5820df7_20 := reached 20221001
theorem rule_d502d5820df7_20 (d : Nat) (h : check_d502d5820df7_20 d) (later : Nat) (le : d ≤ later) :
    check_d502d5820df7_20 later := reached_later h le
example : ¬ check_d502d5820df7_20 20220930 ∧ check_d502d5820df7_20 20221001 := by
  unfold check_d502d5820df7_20 reached
  decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第三十九条　违反本条例规定,政府有关部门有下列行为之一的,对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）项目可行性研究报告或者项目申请报告未包含绿色建筑等级要求，未明确工程选用绿色建筑技术以及投资、节能减排效益评价等内容，出具的建设项目批准、核准文件未载明绿色建筑等级要求的；
（二）土地出让提供的规划条件中未明确绿色建筑要求的；
（三）对使用国有资金投资或者国家融资的大型公共建筑，未按照绿色建筑标准进行建设的；
（四）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「违反本条例规定,政府有关部门有下列行为之一的,对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_bed2fa4b6c06_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bed2fa4b6c06_39 (x1 x2 x3 x4 : Bool) :
    check_bed2fa4b6c06_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bed2fa4b6c06_39, and_assoc]
example : (check_bed2fa4b6c06_39 false false false false, check_bed2fa4b6c06_39 false false false true, check_bed2fa4b6c06_39 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第四十条　违反本条例规定，有下列行为之一的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款；对信息作不实宣传的，由住房城乡建设主管部门责令改正，处五万元以上二十万元以下罚款：
（一）
建设单位未在施工现场显著位置公示绿色建筑节能、节水、节地、节材和环境保护等信息的；
（二）房地产开发企业未在售楼现场明示绿色建筑等级及主要技术指标等信息，或者未在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明节能、节水、节地、节材信息和设施设备的保修期限、保护要求的内容的。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_bed2fa4b6c06_40 := inBand 3000000 5000000
theorem rule_bed2fa4b6c06_40 (fen : Nat) :
    check_bed2fa4b6c06_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_bed2fa4b6c06_40 2999999, check_bed2fa4b6c06_40 3000000, check_bed2fa4b6c06_40 5000000, check_bed2fa4b6c06_40 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第四十一条　违反本条例规定，设计单位未按照绿色建筑标准进行设计并提供绿色建筑专篇，或者在项目中选用不符合绿色建筑要求的建筑材料、建筑构配件、设施设备的，由住房城乡建设主管部门责令改正,
处十万元以上三十万元以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的,依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_bed2fa4b6c06_41 := inBand 10000000 30000000
theorem rule_bed2fa4b6c06_41 (fen : Nat) :
    check_bed2fa4b6c06_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_bed2fa4b6c06_41 9999999, check_bed2fa4b6c06_41 10000000, check_bed2fa4b6c06_41 30000000, check_bed2fa4b6c06_41 30000001) =
    (false, true, true, false) := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第四十九条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_bed2fa4b6c06_49 := reached 20190201
theorem rule_bed2fa4b6c06_49 (d : Nat) (h : check_bed2fa4b6c06_49 d) (later : Nat) (le : d ≤ later) :
    check_bed2fa4b6c06_49 later := reached_later h le
example : ¬ check_bed2fa4b6c06_49 20190131 ∧ check_bed2fa4b6c06_49 20190201 := by
  unfold check_bed2fa4b6c06_49 reached
  decide

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文
第二十五条　职业学校、职业培训机构不得有下列行为：
（一）发布虚假招生广告、招生简章；
（二）违反国家规定向学生收取费用；
（三）骗取或者套取财政资金；
（四）违反相关规定办理学业证书、培训证书、专项职业能力证书、职业资格证书和职业技能等级证书；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「职业学校、职业培训机构不得有下列行为：」
-/
def check_b0b24fbeb586_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b0b24fbeb586_25 (x1 x2 x3 x4 x5 : Bool) :
    check_b0b24fbeb586_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b0b24fbeb586_25, and_assoc]
example : (check_b0b24fbeb586_25 false false false false false, check_b0b24fbeb586_25 false false false false true, check_b0b24fbeb586_25 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文
第三十二条　职业学校、职业培训机构和接纳实习的单位在组织安排学生实习时，不得有下列行为：
（一）安排、接收未满十六周岁的学生进行岗位实习；
（二）安排学生从事与所学专业无关的实习实训；
（三）违反相关规定通过人力资源服务机构、劳务派遣单位，或者通过非法从事人力资源服务、劳务派遣业务的单位或者个人组织、安排、管理学生实习实训；
（四）拖欠、克扣上岗实习学生的劳动报酬；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「职业学校、职业培训机构和接纳实习的单位在组织安排学生实习时，不得有下列行为：」
-/
def check_b0b24fbeb586_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b0b24fbeb586_32 (x1 x2 x3 x4 x5 : Bool) :
    check_b0b24fbeb586_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b0b24fbeb586_32, and_assoc]
example : (check_b0b24fbeb586_32 false false false false false, check_b0b24fbeb586_32 false false false false true, check_b0b24fbeb586_32 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第十条　用人单位与职工订立劳动合同，应当自订立劳动合同之日起三十日内到人力资源社会保障行政部门备案；用人单位与职工解除或者终止劳动合同，应当自解除或者终止劳动合同之日起十五日内到人力资源社会保障行政部门备案。
日数余量 · 「自订立劳动合同之日起三十日内」
-/
def check_8c9a21e0286c_10 := remaining .day 30
theorem rule_8c9a21e0286c_10 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8c9a21e0286c_10 .day 29, check_8c9a21e0286c_10 .day 30, check_8c9a21e0286c_10 .day 31, check_8c9a21e0286c_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第十一条　用人单位应当为职工建立劳动档案，如实记载与职工劳动关系相关的情况，并在用工之日起三十日内到所在地区县公共就业服务机构备案。
日数余量 · 「三十日内」
-/
def check_8c9a21e0286c_11 := remaining .day 30
theorem rule_8c9a21e0286c_11 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8c9a21e0286c_11 .day 29, check_8c9a21e0286c_11 .day 30, check_8c9a21e0286c_11 .day 31, check_8c9a21e0286c_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第十八条　工伤认定由生产经营地或者参保地的人力资源社会保障行政部门作出。
人力资源社会保障行政部门应当在受理认定工伤申请后的六十日内作出是否认定为工伤的决定，并以书面形式送达用人单位和职工或者其近亲属。
日数余量 · 「六十日内」
-/
def check_8c9a21e0286c_18 := remaining .day 60
theorem rule_8c9a21e0286c_18 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8c9a21e0286c_18 .day 59, check_8c9a21e0286c_18 .day 60, check_8c9a21e0286c_18 .day 61, check_8c9a21e0286c_18 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第十九条　用人单位应当自事故伤害发生之日或者被诊断、鉴定为职业病之日起三十日内向人力资源社会保障行政部门提出工伤认定申请，并及时安排医疗救助。遇有特殊情况，经人力资源社会保障行政部门批准，可以适当延长，但延长期不得超过三十日。
用人单位未按前款规定提出工伤认定申请的，工伤职工或者其近亲属、工会组织在事故伤害发生之日或者被诊断、鉴定为职业病之日起一年内，可以直接向人力资源社会保障行政部门提出工伤认定申请。
日数余量 · 「自事故伤害发生之日或者被诊断、鉴定为职业病之日起三十日内」
-/
def check_8c9a21e0286c_19 := remaining .day 30
theorem rule_8c9a21e0286c_19 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8c9a21e0286c_19 .day 29, check_8c9a21e0286c_19 .day 30, check_8c9a21e0286c_19 .day 31, check_8c9a21e0286c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第二十三条　职工一方依法提出集体协商要求的，用人单位应当与职工一方进行集体协商。集体协商所形成的集体合同草案应当提交职工大会或者职工代表大会讨论通过。集体合同应当自双方首席代表签字之日起十日内，由用人单位报人力资源社会保障行政部门进行审查。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_8c9a21e0286c_23 := remaining .day 10
theorem rule_8c9a21e0286c_23 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8c9a21e0286c_23 .day 9, check_8c9a21e0286c_23 .day 10, check_8c9a21e0286c_23 .day 11, check_8c9a21e0286c_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第三十七条　经调解达成协议的，应当制作调解协议书。
调解协议书由双方当事人签名或者盖章，经调解员签名并加盖调解组织印章后生效，对双方当事人具有约束力，当事人应当履行。
自劳动争议调解组织收到调解申请之日起十五日内未达成调解协议的，当事人可以依法申请仲裁。
日数余量 · 「自劳动争议调解组织收到调解申请之日起十五日内」
-/
def check_8c9a21e0286c_37 := remaining .day 15
theorem rule_8c9a21e0286c_37 (used : Nat) :
    (∃ r : Int, check_8c9a21e0286c_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8c9a21e0286c_37 .day 14, check_8c9a21e0286c_37 .day 15, check_8c9a21e0286c_37 .day 16, check_8c9a21e0286c_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第三十五条　违反本条例规定，计划用水单位和公共供水企业未报送供、用水资料的，由节约用水主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cb89febb3c18_35 := inBand 1000000 3000000
theorem rule_cb89febb3c18_35 (fen : Nat) :
    check_cb89febb3c18_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cb89febb3c18_35 999999, check_cb89febb3c18_35 1000000, check_cb89febb3c18_35 3000000, check_cb89febb3c18_35 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第三十六条　违反本条例规定，计划用水单位未开展水平衡测试或者未制定整改方案并予以实施的，由节约用水主管部门责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_cb89febb3c18_36 := inBand 5000000 20000000
theorem rule_cb89febb3c18_36 (fen : Nat) :
    check_cb89febb3c18_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_cb89febb3c18_36 4999999, check_cb89febb3c18_36 5000000, check_cb89febb3c18_36 20000000, check_cb89febb3c18_36 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第三十八条　违反本条例规定，公共供水企业或者自建供水设施的单位发现漏损或者接到漏损报告后未及时抢修的，由节约用水主管部门责令改正，处二万元以上五万元以下罚款；情节严重的，报经本级人民政府批准，可以责令停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_cb89febb3c18_38 := inBand 2000000 5000000
theorem rule_cb89febb3c18_38 (fen : Nat) :
    check_cb89febb3c18_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_cb89febb3c18_38 1999999, check_cb89febb3c18_38 2000000, check_cb89febb3c18_38 5000000, check_cb89febb3c18_38 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第三十九条　违反本条例规定，有下列情形之一的，由节约用水主管部门责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，处十万元以上五十万元以下罚款：
（一）以水为主要原料生产纯净水、矿泉水和饮料的企业，未采用节约用水工艺和技术或者未按照规定回收利用尾水的；
（二）特殊用水行业未采用低耗水、循环用水等节水技术、设备或者设施的；
（三）高耗水企业未按照国家规定使用再生水的；
（四）市政用水和观赏性景观、生态湿地等环境用水，有条件使用再生水、雨水等非传统水源而未使用的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_cb89febb3c18_39 := inBand 5000000 10000000
theorem rule_cb89febb3c18_39 (fen : Nat) :
    check_cb89febb3c18_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cb89febb3c18_39 4999999, check_cb89febb3c18_39 5000000, check_cb89febb3c18_39 10000000, check_cb89febb3c18_39 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第四十二条　本条例自2019年 2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_cb89febb3c18_42 := reached 20190201
theorem rule_cb89febb3c18_42 (d : Nat) (h : check_cb89febb3c18_42 d) (later : Nat) (le : d ≤ later) :
    check_cb89febb3c18_42 later := reached_later h le
example : ¬ check_cb89febb3c18_42 20190131 ∧ check_cb89febb3c18_42 20190201 := by
  unfold check_cb89febb3c18_42 reached
  decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文
第三十六条　能源检测单位出具虚假检测结论的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，对检测单位处5万元以上10万元以下罚款，对直接负责的主管人员和其他直接责任人员处1万元以上5万元以下罚款；情节严重的，取消检测资格。
对从事节能评估、节能产品认证等认证活动的认证机构出具虚假认证结论，或者结论严重失实的，由地方认证监督管理部门撤销批准文件，并予以公布；对直接负责的主管人员和负有直接责任的认证人员，撤销其执业资格；构成犯罪的，依法追究刑事责任；造成损害的，认证机构应当承担相应的赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_4aae65160395_36 := inBand 5000000 10000000
theorem rule_4aae65160395_36 (fen : Nat) :
    check_4aae65160395_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4aae65160395_36 4999999, check_4aae65160395_36 5000000, check_4aae65160395_36 10000000, check_4aae65160395_36 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第十四条　禁止行政审批部门实施下列行为：
（一）将现有或者已经取消的行政审批事项，转为委托中介服务形式开展；
（二）将申请人可以自行完成的事项强制限定为中介服务机构提供；
（三）将一项中介服务事项拆分为多个环节；
（四）法律、行政法规和国务院决定规定的其他禁止性行为。
禁止行为 · 「禁止行政审批部门实施下列行为：」
-/
def check_01a393f85d34_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_01a393f85d34_14 (x1 x2 x3 x4 : Bool) :
    check_01a393f85d34_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_01a393f85d34_14, and_assoc]
example : (check_01a393f85d34_14 false false false false, check_01a393f85d34_14 false false false true, check_01a393f85d34_14 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第三十四条　网上中介服务交易平台实行开放式动态管理，入驻的中介服务机构不受区域、行业、规模等限制。经依法登记的中介服务机构，可以自愿申请入驻网上中介服务交易平台。入驻后，有下列情形之一的，由政务服务管理部门取消其入驻资格：
（一）被司法机关列为失信被执行人的；
（二）被行政审批部门、市场监督管理部门、行业主管部门列入严重违法失信名单的；
（三）申请入驻材料造假的；
（四）利用非法手段干预网上中介服务交易平台运营、服务、监管的；
（五）违反网络平台服务协议和交易规则的；
（六）法律、法规规定的其他情形。
任一情形 · 「入驻后，有下列情形之一的，由政务服务管理部门取消其入驻资格：」
-/
def check_01a393f85d34_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_01a393f85d34_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_01a393f85d34_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_01a393f85d34_34, and_assoc]
example : (check_01a393f85d34_34 false false false false false false, check_01a393f85d34_34 false false false false false true, check_01a393f85d34_34 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第三十七条　行政审批部门、行业主管部门、市场监督管理部门和有关职能部门及其所属工作人员违反本条例规定，有下列情形之一的，由所在单位、上级行政管理部门责令改正，并依法追究直接负责的主管人员和其他直接责任人员的行政责任：
（一）在法定中介服务事项清单外，要求申请人委托中介服务机构的，并要求申请人提供相关中介服务材料的；
（二）在法定资质资格许可外，增设中介服务机构资质资格审批的，增设区域性、行业性、部门间中介服务机构执业限制的，增设限额管理控制中介服务机构数量、服务范围的；
（三）将中介服务事项清单外的服务，作为行政审批条件的；
（四）将现有或者已经取消的行政审批事项，转为委托中介服务形式开展的；
（五）将申请人可以自行完成的事项强制限定为中介服务机构提供的；
（六）将一项中介服务事项拆分为多个环节的；
（七）将政府委托中介服务费用转嫁给中介服务机构或者申请人的；
（八）政府委托中介服务未依法采用竞争方式选定中介服务机构，划定区域、指定中介服务机构或者附加不合理条件的；
（九）未依法核实情况导致中介服务机构未入驻网上中介服务交易平台的；
（十）委托与自身职能、人员、财务等有利益关系或者委托被列入异常经营名录、严重违法失信名单、失信中介服务机构管理名单的中介服务机构开展中介服务的；
（十一）未依法签订中介服务委托合同或者擅自变更合同内容的；
（十二）有其他滥用职权、玩忽职守、徇私舞弊以及不作为行为的。
任一情形 · 「行政审批部门、行业主管部门、市场监督管理部门和有关职能部门及其所属工作人员违反本条例规定，有下列情形之一的，由所在单位、上级行政管理部门责令改正，并依法追究直接负责的主管人员和其他直接责任人员的行政责任：」
-/
def check_01a393f85d34_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_01a393f85d34_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_01a393f85d34_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_01a393f85d34_37, and_assoc]
example : (check_01a393f85d34_37 false false false false false false false false false false false false, check_01a393f85d34_37 false false false false false false false false false false false true, check_01a393f85d34_37 true false false false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
