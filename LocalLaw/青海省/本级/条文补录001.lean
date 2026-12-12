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

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文
第二十四条　在青海湖景区内禁止进行下列行为：
（一）向河道、水体排放污水、污染物；
（二）非法猎捕国家和地方保护的野生动物；
（三）非法捕捞青海湖裸鲤；
（四）损毁游览、服务等公用设施和其他设施；
（五）其他破坏景区资源、设施的行为。
禁止行为 · 「在青海湖景区内禁止进行下列行为：」
-/
def check_ca7e241896f9_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca7e241896f9_24 (x1 x2 x3 x4 x5 : Bool) :
    check_ca7e241896f9_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca7e241896f9_24, and_assoc]
example : (check_ca7e241896f9_24 false false false false false, check_ca7e241896f9_24 false false false false true, check_ca7e241896f9_24 true false false false false) =
    (false, true, true) := by decide

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文
第三十九条　违反本条例规定，未在景区管理局指定的地点或者范围从事经营活动的，由景区管理局责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ca7e241896f9_39 := inBand 100000 500000
theorem rule_ca7e241896f9_39 (fen : Nat) :
    check_ca7e241896f9_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ca7e241896f9_39 99999, check_ca7e241896f9_39 100000, check_ca7e241896f9_39 500000, check_ca7e241896f9_39 500001) =
    (false, true, true, false) := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业草原行政管理部门责令停止违法行为，限期恢复植被，处以罚款：
1.  在生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动的，没收非法财物和违法所得，可以并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以并处五万元以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任；
2.  未经批准或者未按照规定的时间、区域和采挖方式在草原上进行采土、采砂、采石等活动的，没收非法财物和违法所得，可以并处违法所得一倍以上二倍以下的罚款；没有违法所得的，可以并处二万元以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任；
3.  经批准的建设项目和进行采土、采砂、采石等活动，未在规定的期限内恢复植被的，处以五千元以上一万元以下的罚款。
非法开垦草原的，依照《中华人民共和国草原法》的有关规定处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4ca40e61779d_33 := inBand 500000 1000000
theorem rule_4ca40e61779d_33 (fen : Nat) :
    check_4ca40e61779d_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4ca40e61779d_33 499999, check_4ca40e61779d_33 500000, check_4ca40e61779d_33 1000000, check_4ca40e61779d_33 1000001) =
    (false, true, true, false) := by decide

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文
第四十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_aeb4c8f906f4_40 := reached 20260501
theorem rule_aeb4c8f906f4_40 (d : Nat) (h : check_aeb4c8f906f4_40 d) (later : Nat) (le : d ≤ later) :
    check_aeb4c8f906f4_40 later := reached_later h le
example : ¬ check_aeb4c8f906f4_40 20260430 ∧ check_aeb4c8f906f4_40 20260501 := by
  unfold check_aeb4c8f906f4_40 reached
  decide

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文
第二十六条　有下列情形之一的，不纳入医疗机构中药制剂管理范围：
（一）根据诊疗需要，临时将中药加工成细粉，加水、酒、醋、蜜、麻油等传统基质调配、外用；
（二）鲜药榨汁；
（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的汤剂、丸剂、散剂、膏、丹、锭等制品；
（四）依法不纳入医疗机构中药制剂管理的其他情形。
任一情形 · 「有下列情形之一的，不纳入医疗机构中药制剂管理范围：」
-/
def check_2856aecad94c_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2856aecad94c_26 (x1 x2 x3 x4 : Bool) :
    check_2856aecad94c_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2856aecad94c_26, and_assoc]
example : (check_2856aecad94c_26 false false false false, check_2856aecad94c_26 false false false true, check_2856aecad94c_26 true false false false) =
    (false, true, true) := by decide

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文
第四十七条　对有下列行为之一的组织和个人，按照国家和本省有关规定给予表彰、奖励：
（一）贯彻执行与中医药相关的法律、法规、规章和方针政策，对促进中医药事业发展有重大贡献的；
（二）在中医药预防、医疗、教育、科研和管理等方面取得突出成绩的；
（三）捐献具有独特疗效的民间中医药诊疗方法和有价值的中医药文献、文物、秘方、验方的；
（四）在中医药非物质文化遗产代表性项目传承或者知名中医药专家带徒授业方面取得突出成绩的；
（五）资助中医药事业发展有突出贡献的；
（六）在发展中医药事业方面作出其他突出贡献的。
任一情形 · 「对有下列行为之一的组织和个人，按照国家和本省有关规定给予表彰、奖励：」
-/
def check_2856aecad94c_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2856aecad94c_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2856aecad94c_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2856aecad94c_47, and_assoc]
example : (check_2856aecad94c_47 false false false false false false, check_2856aecad94c_47 false false false false false true, check_2856aecad94c_47 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文
第七十六条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_442e73224606_76 := reached 20231101
theorem rule_442e73224606_76 (d : Nat) (h : check_442e73224606_76 d) (later : Nat) (le : d ≤ later) :
    check_442e73224606_76 later := reached_later h le
example : ¬ check_442e73224606_76 20231031 ∧ check_442e73224606_76 20231101 := by
  unfold check_442e73224606_76 reached
  decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第五十二条　省人民代表大会有关专门委员会和常务委员会有关工作机构应当提前介入地方性法规草案和自治条例、单行条例草案制定工作，进行协调指导，提出意见建议。
设区的市、自治州的地方性法规草案和自治州、自治县的自治条例、单行条例草案，在提请本级人民代表大会常务委员会初次审议的三十日前，应当连同说明及立法依据等资料，送省人民代表大会有关专门委员会征求意见。
省人民代表大会有关专门委员会应当在收到地方性法规草案和自治条例、单行条例草案后的十五日内，重点对其合法性、合理性、可执行性等提出修改意见，并予以反馈。
日数余量 · 「十五日内」
-/
def check_e847b4816944_52 := remaining .day 15
theorem rule_e847b4816944_52 (used : Nat) :
    (∃ r : Int, check_e847b4816944_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e847b4816944_52 .day 14, check_e847b4816944_52 .day 15, check_e847b4816944_52 .day 16, check_e847b4816944_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第二十五条　职工方和企业方均可以提出工资集体协商要约，应约方应当自接到要约之日起二十日内予以答复。应约方无正当理由不得拒绝协商。
要约和答复应当采用书面形式，明确协商时间、地点、内容、本方协商代表，并对本方主张作出说明。
日数余量 · 「自接到要约之日起二十日内」
-/
def check_2e4dd505878b_25 := remaining .day 20
theorem rule_2e4dd505878b_25 (used : Nat) :
    (∃ r : Int, check_2e4dd505878b_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2e4dd505878b_25 .day 19, check_2e4dd505878b_25 .day 20, check_2e4dd505878b_25 .day 21, check_2e4dd505878b_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第二十八条　工资集体协商双方应当在应约方收到工资集体协商要约之日起六十日内完成协商。
日数余量 · 「六十日内」
-/
def check_2e4dd505878b_28 := remaining .day 60
theorem rule_2e4dd505878b_28 (used : Nat) :
    (∃ r : Int, check_2e4dd505878b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_2e4dd505878b_28 .day 59, check_2e4dd505878b_28 .day 60, check_2e4dd505878b_28 .day 61, check_2e4dd505878b_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第三十条　工资集体合同经协商双方签字后七日内，企业方应当将合同文本及相关材料报送所在地人力资源和社会保障主管部门审查；职工方应当将合同文本及相关材料报送上一级工会或者地方总工会备案。
日数余量 · 「七日内」
-/
def check_2e4dd505878b_30 := remaining .day 7
theorem rule_2e4dd505878b_30 (used : Nat) :
    (∃ r : Int, check_2e4dd505878b_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2e4dd505878b_30 .day 6, check_2e4dd505878b_30 .day 7, check_2e4dd505878b_30 .day 8, check_2e4dd505878b_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第三十一条　县级以上人民政府人力资源和社会保障主管部门应当自收到合同文本及相关材料之日起十五日内，依法进行审查、出具意见书，并通知企业。逾期未提出异议的，合同即行生效。
人力资源和社会保障主管部门对工资集体合同提出异议的，向协商双方下达合同审查意见书，双方对异议部分再行协商并重新报送审查。
企业方应当在合同生效后五日内书面向全体职工公布。
日数余量 · 「自收到合同文本及相关材料之日起十五日内」
-/
def check_2e4dd505878b_31 := remaining .day 15
theorem rule_2e4dd505878b_31 (used : Nat) :
    (∃ r : Int, check_2e4dd505878b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e4dd505878b_31 .day 14, check_2e4dd505878b_31 .day 15, check_2e4dd505878b_31 .day 16, check_2e4dd505878b_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第三十四条　有下列情形之一的，可以变更或者解除工资集体合同：
（一）因企业兼并、重组、解散、破产等原因，无法履行合同的；
（二）因不可抗力等原因，致使合同无法履行或者部分无法履行的；
（三）出现合同约定的变更或者解除条件的；
（四）法律法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以变更或者解除工资集体合同：」
-/
def check_2e4dd505878b_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2e4dd505878b_34 (x1 x2 x3 x4 : Bool) :
    check_2e4dd505878b_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2e4dd505878b_34, and_assoc]
example : (check_2e4dd505878b_34 false false false false, check_2e4dd505878b_34 false false false true, check_2e4dd505878b_34 true false false false) =
    (false, true, true) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第三十七条　县级以上人民政府人力资源和社会保障主管部门协调处理工资集体协商争议，应当自受理之日起三十日内处理完毕。争议复杂需要延期处理的，经县级以上人民政府人力资源和社会保障主管部门负责人批准，可以延长十五日，并向争议双方书面告知延期理由。
日数余量 · 「自受理之日起三十日内」
-/
def check_2e4dd505878b_37 := remaining .day 30
theorem rule_2e4dd505878b_37 (used : Nat) :
    (∃ r : Int, check_2e4dd505878b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e4dd505878b_37 .day 29, check_2e4dd505878b_37 .day 30, check_2e4dd505878b_37 .day 31, check_2e4dd505878b_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第四十一条　企业违反本条例规定，有下列行为之一的，由县级以上人民政府人力资源和社会保障主管部门予以通报批评，责令限期改正；拒不改正的，企业及其法定代表人均不得授予荣誉称号，并记入企业劳动保障守法诚信档案，向社会公布，可以对企业处以二千元以上二万元以下罚款，对企业法定代表人和其他直接责任人员处以一千元以上五千元以下罚款：
（一）无正当理由，不开展工资集体协商工作的；
（二）无正当理由，拒绝开展或者拖延工资集体协商的；
（三）拒绝提供或者不如实提供与工资集体协商有关信息资料的；
（四）不为协商代表提供必要的协商工作条件和时间的；
（五）始终以唯一方案或者立场排斥对方合理意见，造成工资集体合同无法正常签订的；
（六）采取威胁、收买、欺骗等手段，干扰、阻碍工资集体协商，或者强迫接受工资集体协商方案的；
（七）无正当理由，擅自变更、解除或者不履行工资集体合同的；
（八）使用劳务派遣工的企业，未将劳务派遣工纳入工资集体合同签订范围的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2e4dd505878b_41 := inBand 200000 2000000
theorem rule_2e4dd505878b_41 (fen : Nat) :
    check_2e4dd505878b_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2e4dd505878b_41 199999, check_2e4dd505878b_41 200000, check_2e4dd505878b_41 2000000, check_2e4dd505878b_41 2000001) =
    (false, true, true, false) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第四十三条　在工资集体协商和签订工资集体合同期间有下列情形之一的，依照有关法律法规追究责任：
（一）破坏企业设备、工具等生产资料的；
（二）采取暴力、胁迫、阻碍或者聚众闹事等手段，影响企业正常生产经营秩序和社会稳定的；
（三）恐吓、拘禁、暴力伤害工资协商相关人员的。
任一情形 · 「在工资集体协商和签订工资集体合同期间有下列情形之一的，依照有关法律法规追究责任：」
-/
def check_2e4dd505878b_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2e4dd505878b_43 (x1 x2 x3 : Bool) :
    check_2e4dd505878b_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2e4dd505878b_43, and_assoc]
example : (check_2e4dd505878b_43 false false false, check_2e4dd505878b_43 false false true, check_2e4dd505878b_43 true false false) =
    (false, true, true) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文
第十五条　县级以上人民政府向市场主体供应的国有建设用地应当符合下列条件：
（一）土地权属清晰；
（二）安置补偿落实到位；
（三）地块位置、面积、用途、容积率等规划条件明确；
（四）国家规定的其他条件。
全部条件 · 「县级以上人民政府向市场主体供应的国有建设用地应当符合下列条件：」
-/
def check_b0874dab98fa_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_b0874dab98fa_15 (x1 x2 x3 x4 : Bool) :
    check_b0874dab98fa_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_b0874dab98fa_15, and_assoc]
example : (check_b0874dab98fa_15 true true true true, check_b0874dab98fa_15 true true true false, check_b0874dab98fa_15 false true true true) =
    (true, false, false) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文
第六十条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_b0874dab98fa_60 := reached 20211001
theorem rule_b0874dab98fa_60 (d : Nat) (h : check_b0874dab98fa_60 d) (later : Nat) (le : d ≤ later) :
    check_b0874dab98fa_60 later := reached_later h le
example : ¬ check_b0874dab98fa_60 20210930 ∧ check_b0874dab98fa_60 20211001 := by
  unfold check_b0874dab98fa_60 reached
  decide

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文
第三十六条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_6692b44af5fb_36 := reached 20190501
theorem rule_6692b44af5fb_36 (d : Nat) (h : check_6692b44af5fb_36 d) (later : Nat) (le : d ≤ later) :
    check_6692b44af5fb_36 later := reached_later h le
example : ¬ check_6692b44af5fb_36 20190430 ∧ check_6692b44af5fb_36 20190501 := by
  unfold check_6692b44af5fb_36 reached
  decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第四十七条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_ea0b539ec18d_47 := reached 20200701
theorem rule_ea0b539ec18d_47 (d : Nat) (h : check_ea0b539ec18d_47 d) (later : Nat) (le : d ≤ later) :
    check_ea0b539ec18d_47 later := reached_later h le
example : ¬ check_ea0b539ec18d_47 20200630 ∧ check_ea0b539ec18d_47 20200701 := by
  unfold check_ea0b539ec18d_47 reached
  decide

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_525242599ec7_42 := reached 20230101
theorem rule_525242599ec7_42 (d : Nat) (h : check_525242599ec7_42 d) (later : Nat) (le : d ≤ later) :
    check_525242599ec7_42 later := reached_later h le
example : ¬ check_525242599ec7_42 20221231 ∧ check_525242599ec7_42 20230101 := by
  unfold check_525242599ec7_42 reached
  decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第三十三条　公共信用信息工作机构收到异议申请后，应当在一个工作日内作出异议标注，于十个工作日内进行核实，根据核实结果作出是否更改的决定，并告知异议申请人。信息主体对决定仍有异议的，可以向发展改革部门申请复核。
工作日数余量 · 「一个工作日内」
-/
def check_5798ff94b3e4_33 := remaining .workday 1
theorem rule_5798ff94b3e4_33 (used : Nat) :
    (∃ r : Int, check_5798ff94b3e4_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_5798ff94b3e4_33 .workday 0, check_5798ff94b3e4_33 .workday 1, check_5798ff94b3e4_33 .workday 2, check_5798ff94b3e4_33 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第三十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府发展改革部门责令限期改正，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上五千元以下罚款：
（一）利用虚假的信息主体授权文书等材料获取公共信用信息的；
（二）未经信息主体授权将公共信用信息用作约定以外的用途或者提供给第三方使用的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府发展改革部门责令限期改正，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上五千元以下罚款：」
-/
def check_5798ff94b3e4_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5798ff94b3e4_37 (x1 x2 : Bool) :
    check_5798ff94b3e4_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5798ff94b3e4_37]
example : (check_5798ff94b3e4_37 false false, check_5798ff94b3e4_37 false true, check_5798ff94b3e4_37 true false) =
    (false, true, true) := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第三十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_5798ff94b3e4_38 := reached 20210501
theorem rule_5798ff94b3e4_38 (d : Nat) (h : check_5798ff94b3e4_38 d) (later : Nat) (le : d ≤ later) :
    check_5798ff94b3e4_38 later := reached_later h le
example : ¬ check_5798ff94b3e4_38 20210430 ∧ check_5798ff94b3e4_38 20210501 := by
  unfold check_5798ff94b3e4_38 reached
  decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文
第十三条　应聘辅警应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中国共产党领导，拥护社会主义制度，维护国家统一和民族团结；
（三）拥护中华人民共和国宪法，遵守法律法规，品行端正；
（四）年满十八周岁；
（五）具有高中以上文化程度和履行岗位职责所需的工作能力；
（六）具有正常履行职责所需的身体条件和心理素质；
（七）国家和本省规定的其他条件。
全部条件 · 「应聘辅警应当具备下列条件：」
-/
def check_8259e09b21f0_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_8259e09b21f0_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8259e09b21f0_13 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_8259e09b21f0_13, and_assoc]
example : (check_8259e09b21f0_13 true true true true true true true, check_8259e09b21f0_13 true true true true true true false, check_8259e09b21f0_13 false true true true true true true) =
    (true, false, false) := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文
第十五条　应聘人员有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌违法犯罪尚未查清的；
（二）编造、散布有损中国共产党的领导和社会主义制度，损害国家统一、民族团结的信息或者言论的；
（三）因吸毒、嫖娼、赌博等受过行政处罚的；
（四）曾被行政拘留、司法拘留的；
（五）因违法违纪被开除、辞退或者解除劳动合同的；
（六）被依法列为失信联合惩戒对象的；
（七）国家规定的不适合从事辅警工作的其他情形。
任一情形 · 「应聘人员有下列情形之一的，不得招聘为辅警：」
-/
def check_8259e09b21f0_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8259e09b21f0_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8259e09b21f0_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8259e09b21f0_15, and_assoc]
example : (check_8259e09b21f0_15 false false false false false false false, check_8259e09b21f0_15 false false false false false false true, check_8259e09b21f0_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文
第四十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_8259e09b21f0_45 := reached 20230101
theorem rule_8259e09b21f0_45 (d : Nat) (h : check_8259e09b21f0_45 d) (later : Nat) (le : d ≤ later) :
    check_8259e09b21f0_45 later := reached_later h le
example : ¬ check_8259e09b21f0_45 20221231 ∧ check_8259e09b21f0_45 20230101 := by
  unfold check_8259e09b21f0_45 reached
  decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文
第三十九条　交通运输综合行政执法人员执行公务时，应当规范着装，佩戴标志，持证上岗，不得有下列行为：
（一）侵占公民、法人、其他组织的财产；
（二）利用职权索贿受贿、徇私舞弊；
（三）违法审批或者违法处罚；
（四）不按规定开具罚没票据。
禁止行为 · 「交通运输综合行政执法人员执行公务时，应当规范着装，佩戴标志，持证上岗，不得有下列行为：」
-/
def check_15f3f914075c_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_15f3f914075c_39 (x1 x2 x3 x4 : Bool) :
    check_15f3f914075c_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_15f3f914075c_39, and_assoc]
example : (check_15f3f914075c_39 false false false false, check_15f3f914075c_39 false false false true, check_15f3f914075c_39 true false false false) =
    (false, true, true) := by decide

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文
第三十四条　违反本条例规定，有下列行为之一的，由农业机械安全监督管理机构责令其改正，处以五十元以上二百元以下的罚款；拒不改正的，可以暂扣或者吊销行驶证、使用证或者驾驶证、操作证：
（一）违章操作的；
（二）不按照规定进行农业机械及其驾驶、操作证检验、审验的；
（三）将实行牌证管理的农业机械交无驾驶证、操作证人员使用的；
（四）法律、法规规定的其他违法行为。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_1da674b2f354_34 := inBand 5000 20000
theorem rule_1da674b2f354_34 (fen : Nat) :
    check_1da674b2f354_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1da674b2f354_34 4999, check_1da674b2f354_34 5000, check_1da674b2f354_34 20000, check_1da674b2f354_34 20001) =
    (false, true, true, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第八条　从事出版物零售业务应当具备下列条件：
（一）已完成工商注册登记，有确定的名称和经营范围；
（二）有固定的经营场所。
全部条件 · 「从事出版物零售业务应当具备下列条件：」
-/
def check_4a241f85d914_8 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_4a241f85d914_8 (x1 x2 : Bool) :
    check_4a241f85d914_8 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_4a241f85d914_8]
example : (check_4a241f85d914_8 true true, check_4a241f85d914_8 true false, check_4a241f85d914_8 false true) =
    (true, false, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第十二条　从事出版物出租业务的，应当自领取营业执照后十五日内，持营业执照等相关材料，到所在地县级人民政府出版行政主管部门备案，并取得备案回执。
日数余量 · 「十五日内」
-/
def check_4a241f85d914_12 := remaining .day 15
theorem rule_4a241f85d914_12 (used : Nat) :
    (∃ r : Int, check_4a241f85d914_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4a241f85d914_12 .day 14, check_4a241f85d914_12 .day 15, check_4a241f85d914_12 .day 16, check_4a241f85d914_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第三十一条　出版物发行经营者有下列行为之一的，由出版行政主管部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款：
（一）未在经营场所显著位置悬挂《出版物经营许可证》的，或者未在网站主页面以及从事经营活动的网页醒目位置标明《出版物经营许可证》编号等信息或者链接标识的；
（二）未按规定保存近两年出版物发行进货、发货清单等票据或者信息网络交易平台内出版物发行交易记录的；
（三）涂改、变造《出版物经营许可证》的；
（四）未按规定备案的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4a241f85d914_31 := inBand 100000 500000
theorem rule_4a241f85d914_31 (fen : Nat) :
    check_4a241f85d914_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4a241f85d914_31 99999, check_4a241f85d914_31 100000, check_4a241f85d914_31 500000, check_4a241f85d914_31 500001) =
    (false, true, true, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第三十二条　出版物发行经营者从未取得出版物发行资格的单位进货的，由出版行政主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4a241f85d914_32 := inBand 1000000 3000000
theorem rule_4a241f85d914_32 (fen : Nat) :
    check_4a241f85d914_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4a241f85d914_32 999999, check_4a241f85d914_32 1000000, check_4a241f85d914_32 3000000, check_4a241f85d914_32 3000001) =
    (false, true, true, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第三十三条　出版物发行经营者有下列行为之一的，由出版行政主管部门责令限期改正，给予警告；逾期不改正的，责令限期停业整顿或者吊销其《出版物经营许可证》：
（一）未按规定办理《出版物经营许可证》变更手续或者超出规定范围经营的；
（二）无正当理由，拒不提交年度报告和年度登记表，经催告后三十日内仍不提交的；
（三）提交的年度报告或者年度登记表与事实不符的；
（四）违法行为经查处拒不改正的。
日数余量 · 「三十日内」
-/
def check_4a241f85d914_33 := remaining .day 30
theorem rule_4a241f85d914_33 (used : Nat) :
    (∃ r : Int, check_4a241f85d914_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4a241f85d914_33 .day 29, check_4a241f85d914_33 .day 30, check_4a241f85d914_33 .day 31, check_4a241f85d914_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第三十四条　出版行政主管部门或者其他有关部门工作人员，在出版物发行管理活动中有下列行为之一，尚不构成犯罪的，依法给予行政处分：
（一）批准不符合法定设立条件的发行单位的；
（二）不履行监督职责或者发现违法行为不予查处，造成严重后果的；
（三）其他依法不履行监督管理职责的。
任一情形 · 「出版行政主管部门或者其他有关部门工作人员，在出版物发行管理活动中有下列行为之一，尚不构成犯罪的，依法给予行政处分：」
-/
def check_4a241f85d914_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4a241f85d914_34 (x1 x2 x3 : Bool) :
    check_4a241f85d914_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4a241f85d914_34, and_assoc]
example : (check_4a241f85d914_34 false false false, check_4a241f85d914_34 false false true, check_4a241f85d914_34 true false false) =
    (false, true, true) := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文
第三十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_00325e101a4f_37 := reached 20260101
theorem rule_00325e101a4f_37 (d : Nat) (h : check_00325e101a4f_37 d) (later : Nat) (le : d ≤ later) :
    check_00325e101a4f_37 later := reached_later h le
example : ¬ check_00325e101a4f_37 20251231 ∧ check_00325e101a4f_37 20260101 := by
  unfold check_00325e101a4f_37 reached
  decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第十五条　人力资源社会保障部门对登记的举报投诉，应当在五日内，根据不同情况分别作出处理：
（一）符合立案条件的，填写劳动保障监察立案审批表，按照劳动保障监察程序调查处理；
（二）不符合立案条件的，作出不予受理决定，给投诉人送达不予受理决定书，并说明理由。
日数余量 · 「五日内」
-/
def check_8f6298c8bfef_15 := remaining .day 5
theorem rule_8f6298c8bfef_15 (used : Nat) :
    (∃ r : Int, check_8f6298c8bfef_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8f6298c8bfef_15 .day 4, check_8f6298c8bfef_15 .day 5, check_8f6298c8bfef_15 .day 6, check_8f6298c8bfef_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第二十五条　用人单位违反本条例规定，不将劳动合同文本交付劳动者的，由人力资源社会保障部门责令改正；拒不改正的，处以二千元以上一万元以下的罚款。给劳动者造成损害的，应当承担赔偿责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_8f6298c8bfef_25 := inBand 200000 1000000
theorem rule_8f6298c8bfef_25 (fen : Nat) :
    check_8f6298c8bfef_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8f6298c8bfef_25 199999, check_8f6298c8bfef_25 200000, check_8f6298c8bfef_25 1000000, check_8f6298c8bfef_25 1000001) =
    (false, true, true, false) := by decide

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文
第二十五条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_98067b9f4748_25 := reached 20230901
theorem rule_98067b9f4748_25 (d : Nat) (h : check_98067b9f4748_25 d) (later : Nat) (le : d ≤ later) :
    check_98067b9f4748_25 later := reached_later h le
example : ¬ check_98067b9f4748_25 20230831 ∧ check_98067b9f4748_25 20230901 := by
  unfold check_98067b9f4748_25 reached
  decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文
第十九条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。
有下列情形之一的，应当出具告诫书：
（一）未能取得受害人谅解的；
（二）家庭暴力受害人要求出具，公安机关认为有必要的；
（三）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者等实施家庭暴力的；
（四）因实施家庭暴力曾被公安机关或者其他相关组织批评教育，仍不改正的；
（五）在公共场合实施家庭暴力的；
（六）持械威胁、恐吓家庭暴力受害人的；
（七）其他依法应当出具告诫书的情形。
任一情形 · 「有下列情形之一的，应当出具告诫书：」
-/
def check_a22419e101fd_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a22419e101fd_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a22419e101fd_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a22419e101fd_19, and_assoc]
example : (check_a22419e101fd_19 false false false false false false false, check_a22419e101fd_19 false false false false false false true, check_a22419e101fd_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文
第十九条　在可可西里自然遗产地内，禁止下列行为：
（一）开山、采石、取土、采矿等破坏自然景观、植被和地形地貌的活动；
（二）擅自引进外来物种；
（三）非法捕杀国家重点保护野生动物；
（四）擅自移动或者破坏界桩、界碑和安全警示等标识标牌；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在可可西里自然遗产地内，禁止下列行为：」
-/
def check_a5cdea476cfb_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a5cdea476cfb_19 (x1 x2 x3 x4 x5 : Bool) :
    check_a5cdea476cfb_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a5cdea476cfb_19, and_assoc]
example : (check_a5cdea476cfb_19 false false false false false, check_a5cdea476cfb_19 false false false false true, check_a5cdea476cfb_19 true false false false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第十三条　法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理：
（一）法定代表人或者负责人受过刑事处罚或者开除公职处分的；
（二）曾被吊销司法鉴定许可证的；
（三）法律、法规规定不予受理的其他情形。
任一情形 · 「法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理：」
-/
def check_10e746c3e530_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_10e746c3e530_13 (x1 x2 x3 : Bool) :
    check_10e746c3e530_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_10e746c3e530_13, and_assoc]
example : (check_10e746c3e530_13 false false false, check_10e746c3e530_13 false false true, check_10e746c3e530_13 true false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第十五条　个人申请登记从事司法鉴定业务，有下列情形之一的，司法行政部门不予受理：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被吊销司法鉴定人执业证的；
（四）无民事行为能力或者限制行为能力的；
（五）法律、法规规定不予受理的其他情形。
任一情形 · 「个人申请登记从事司法鉴定业务，有下列情形之一的，司法行政部门不予受理：」
-/
def check_10e746c3e530_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_10e746c3e530_15 (x1 x2 x3 x4 x5 : Bool) :
    check_10e746c3e530_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_10e746c3e530_15, and_assoc]
example : (check_10e746c3e530_15 false false false false false, check_10e746c3e530_15 false false false false true, check_10e746c3e530_15 true false false false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第十七条　设区的市、自治州人民政府司法行政部门收到设立司法鉴定机构申请或者司法鉴定人执业申请后，应当自受理之日起十个工作日内进行审查，将审查意见和全部申请材料直接报送省人民政府司法行政部门。省人民政府司法行政部门应当自收到报送材料之日起二十个工作日内予以审核，作出是否准予登记的决定。准予登记的，向申请人颁发司法鉴定许可证或者司法鉴定人执业证；不准予登记的，书面通知申请人并说明理由。
省人民政府司法行政部门组织专家对申请人的仪器、设备、执业场所和检测实验室进行评审，所需时间不计入前款规定的审核期限。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_10e746c3e530_17 := remaining .workday 10
theorem rule_10e746c3e530_17 (used : Nat) :
    (∃ r : Int, check_10e746c3e530_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_10e746c3e530_17 .workday 9, check_10e746c3e530_17 .workday 10, check_10e746c3e530_17 .workday 11, check_10e746c3e530_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二十条　司法鉴定机构有下列情形之一的，省人民政府司法行政部门应当注销登记并予公告：
（一）申请终止司法鉴定业务活动的；
（二）无正当理由停业六个月以上或者自愿解散的；
（三）司法鉴定许可证有效期届满未申请延续的；
（四）登记事项发生变化，不符合设立条件的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，省人民政府司法行政部门应当注销登记并予公告：」
-/
def check_10e746c3e530_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_10e746c3e530_20 (x1 x2 x3 x4 x5 : Bool) :
    check_10e746c3e530_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_10e746c3e530_20, and_assoc]
example : (check_10e746c3e530_20 false false false false false, check_10e746c3e530_20 false false false false true, check_10e746c3e530_20 true false false false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二十一条　司法鉴定人有下列情形之一的，省人民政府司法行政部门应当注销登记并予公告：
（一）申请终止司法鉴定执业活动的；
（二）司法鉴定人死亡或者丧失行为能力的；
（三）司法鉴定人执业证有效期届满未申请延续的；
（四）所在司法鉴定机构被注销或者被撤销，个人未通过其他司法鉴定机构申请执业的；
（五）个人专业资格被有关行政主管部门撤销的；
（六）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，省人民政府司法行政部门应当注销登记并予公告：」
-/
def check_10e746c3e530_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_10e746c3e530_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_10e746c3e530_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_10e746c3e530_21, and_assoc]
example : (check_10e746c3e530_21 false false false false false false, check_10e746c3e530_21 false false false false false true, check_10e746c3e530_21 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二十二条　司法鉴定人有下列情形之一的，省人民政府司法行政部门应当依法撤销登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的。
任一情形 · 「司法鉴定人有下列情形之一的，省人民政府司法行政部门应当依法撤销登记：」
-/
def check_10e746c3e530_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_10e746c3e530_22 (x1 x2 : Bool) :
    check_10e746c3e530_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_10e746c3e530_22]
example : (check_10e746c3e530_22 false false, check_10e746c3e530_22 false true, check_10e746c3e530_22 true false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十七条　有下列情形之一的，司法鉴定机构可以根据委托人的申请补充鉴定：
（一）委托人增加新的鉴定要求的；
（二）委托人发现委托的鉴定事项有遗漏的；
（三）委托人提供或者补充新的鉴定材料的；
（四）需要补充鉴定的其他情形。
任一情形 · 「有下列情形之一的，司法鉴定机构可以根据委托人的申请补充鉴定：」
-/
def check_10e746c3e530_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_10e746c3e530_37 (x1 x2 x3 x4 : Bool) :
    check_10e746c3e530_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_10e746c3e530_37, and_assoc]
example : (check_10e746c3e530_37 false false false false, check_10e746c3e530_37 false false false true, check_10e746c3e530_37 true false false false) =
    (false, true, true) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第五十条　司法鉴定机构有下列情形之一的，由省或者设区的市、自治州人民政府司法行政部门给予警告，责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记的业务范围执业的；
（二）登记事项发生变化，未依法办理变更登记的；
（三）涂改、出借、出租、转让司法鉴定许可证的；
（四）以诋毁其他司法鉴定机构、司法鉴定人或者支付介绍费、进行虚假宣传等不正当手段招揽业务的；
（五）违反规定接受委托、收取费用的；
（六）受理委托后，无正当理由拒绝或者不按时出具司法鉴定文书的；
（七）组织未经登记的人员从事司法鉴定业务或者组织司法鉴定人超出本人登记的业务范围执业的；
（八）组织司法鉴定人违反司法鉴定程序、技术标准和操作规范进行鉴定的;
（九）拒绝履行司法鉴定援助义务的；
（十）拒绝接受司法行政部门监督检查或者采取提供虚假材料等手段弄虚作假的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_10e746c3e530_50 := inBand 500000 3000000
theorem rule_10e746c3e530_50 (fen : Nat) :
    check_10e746c3e530_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_10e746c3e530_50 499999, check_10e746c3e530_50 500000, check_10e746c3e530_50 3000000, check_10e746c3e530_50 3000001) =
    (false, true, true, false) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第五十二条　司法鉴定人有下列情形之一的，由省或者设区的市、自治州人民政府司法行政部门给予警告，责令限期改正；逾期未改正的，处一千元以上五千元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记的业务范围从事司法鉴定业务的；
（二）同时在两个以上司法鉴定机构执业的；
（三）涂改、出借、出租、转让司法鉴定人执业证的；
（四）私自接受委托、收取费用或者当事人财物的；
（五）所在司法鉴定机构停业整改期间继续从事司法鉴定业务的；
（六）违反保密和回避规定的;
（七）违反司法鉴定程序、技术标准和操作规范进行司法鉴定的;
（八）无正当理由拒绝或者不按时出具司法鉴定文书的；
（九）拒绝履行司法鉴定援助义务的；
（十）拒绝接受司法行政部门监督检查或者采取提供虚假材料等手段弄虚作假的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_10e746c3e530_52 := inBand 100000 500000
theorem rule_10e746c3e530_52 (fen : Nat) :
    check_10e746c3e530_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_10e746c3e530_52 99999, check_10e746c3e530_52 100000, check_10e746c3e530_52 500000, check_10e746c3e530_52 500001) =
    (false, true, true, false) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
规范性文件报送备案应当提供纸质文件和电子文件。纸质文件应当按照规定的格式、数量报送，电子文件应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_b29b9a103b77_13 := remaining .day 30
theorem rule_b29b9a103b77_13 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b29b9a103b77_13 .day 29, check_b29b9a103b77_13 .day 30, check_b29b9a103b77_13 .day 31, check_b29b9a103b77_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第十四条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
对不符合备案要求的，备案审查工作机构应当通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起十日内补充报送备案材料或者重新报送备案。
对不属于本条例规定的备案范围的规范性文件，备案审查工作机构以电子指令形式予以退回并说明理由。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_b29b9a103b77_14 := remaining .day 10
theorem rule_b29b9a103b77_14 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b29b9a103b77_14 .day 9, check_b29b9a103b77_14 .day 10, check_b29b9a103b77_14 .day 11, check_b29b9a103b77_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第十九条　有关国家机关发现规范性文件可能存在本条例第二十三条所列情形之一，移送本级人民代表大会常务委员会进行处理的，或者其他备案审查机关移送应当由人民代表大会常务委员会审查处理的审查要求、审查建议的，由备案审查工作机构、相关专工委审查处理。
县级以上人民代表大会常务委员会收到对本级人民政府的工作部门制定的规范性文件提出的审查要求、审查建议的，可以开展审查，或者移送本级人民政府审查。
备案审查工作机构、相关专工委对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，应当自收到之日起十日内移送有关备案审查机关处理，移送时可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_b29b9a103b77_19 := remaining .day 10
theorem rule_b29b9a103b77_19 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b29b9a103b77_19 .day 9, check_b29b9a103b77_19 .day 10, check_b29b9a103b77_19 .day 11, check_b29b9a103b77_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第二十条　有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_b29b9a103b77_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b29b9a103b77_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b29b9a103b77_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b29b9a103b77_20, and_assoc]
example : (check_b29b9a103b77_20 false false false false false false, check_b29b9a103b77_20 false false false false false true, check_b29b9a103b77_20 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第二十五条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专工委审查。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_b29b9a103b77_25 := remaining .workday 5
theorem rule_b29b9a103b77_25 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b29b9a103b77_25 .workday 4, check_b29b9a103b77_25 .workday 5, check_b29b9a103b77_25 .workday 6, check_b29b9a103b77_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第二十六条　对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关专工委对分送的规范性文件一般应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_b29b9a103b77_26 := remaining .day 30
theorem rule_b29b9a103b77_26 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b29b9a103b77_26 .day 29, check_b29b9a103b77_26 .day 30, check_b29b9a103b77_26 .day 31, check_b29b9a103b77_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第二十七条　国家机关、社会组织、企业事业单位和公民提出的审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。对属于本级人民代表大会常务委员会审查范围的，应当及时组织研究处理，提出意见。
审查要求、审查建议内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_b29b9a103b77_27 := remaining .workday 5
theorem rule_b29b9a103b77_27 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b29b9a103b77_27 .workday 4, check_b29b9a103b77_27 .workday 5, check_b29b9a103b77_27 .workday 6, check_b29b9a103b77_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第二十八条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_b29b9a103b77_28 := remaining .day 10
theorem rule_b29b9a103b77_28 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b29b9a103b77_28 .day 9, check_b29b9a103b77_28 .day 10, check_b29b9a103b77_28 .day 11, check_b29b9a103b77_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第三十六条　制定机关根据备案审查工作机构的书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人民代表大会常务委员会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送人民代表大会常务委员会备案。
日数余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def check_b29b9a103b77_36 := remaining .day 30
theorem rule_b29b9a103b77_36 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b29b9a103b77_36 .day 29, check_b29b9a103b77_36 .day 30, check_b29b9a103b77_36 .day 31, check_b29b9a103b77_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第三十九条　经人民代表大会常务委员会会议审议，认为规范性文件存在本条例第二十三条所列情形之一，予以撤销的，人民代表大会常务委员会作出的撤销决定，应当向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_b29b9a103b77_39 := remaining .day 30
theorem rule_b29b9a103b77_39 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b29b9a103b77_39 .day 29, check_b29b9a103b77_39 .day 30, check_b29b9a103b77_39 .day 31, check_b29b9a103b77_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第四十八条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作情况，由人民代表大会常务委员会会议审议。
备案审查工作报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况等内容。
备案审查工作报告根据常务委员会组成人员的审议意见修改后在本级人大常委会公报和人大门户网站上公开。规范性文件备案审查的典型案例应当一并向社会公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_b29b9a103b77_48 := remaining .day 30
theorem rule_b29b9a103b77_48 (used : Nat) :
    (∃ r : Int, check_b29b9a103b77_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b29b9a103b77_48 .day 29, check_b29b9a103b77_48 .day 30, check_b29b9a103b77_48 .day 31, check_b29b9a103b77_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第五十三条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_b29b9a103b77_53 := reached 20241001
theorem rule_b29b9a103b77_53 (d : Nat) (h : check_b29b9a103b77_53 d) (later : Nat) (le : d ≤ later) :
    check_b29b9a103b77_53 later := reached_later h le
example : ¬ check_b29b9a103b77_53 20240930 ∧ check_b29b9a103b77_53 20241001 := by
  unfold check_b29b9a103b77_53 reached
  decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第十一条　房屋征收部门应当对房屋征收范围内房屋的权属、区位、用途、建筑面积等进行调查登记，被征收人应当予以配合。因被征收人原因无法调查登记的，按照不动产登记簿的记载进行调查登记。
调查登记工作结束后，调查结果应当在房屋征收范围内公示，公示期不得少于十日。被征收人对调查结果有异议的，应当在公示期内提出书面申请，房屋征收部门应当在受理申请后十五日内予以核实，并将处理结果书面告知申请人。
日数余量 · 「十五日内」
-/
def check_4379b9a28128_11 := remaining .day 15
theorem rule_4379b9a28128_11 (used : Nat) :
    (∃ r : Int, check_4379b9a28128_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4379b9a28128_11 .day 14, check_4379b9a28128_11 .day 15, check_4379b9a28128_11 .day 16, check_4379b9a28128_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第十九条　市、县级人民政府依法作出的房屋征收决定，应当于房屋征收决定作出之日起三日内在房屋征收范围内予以公告。公告应当载明征收补偿方案和行政复议、行政诉讼权利等事项。
市、县级人民政府以及房屋征收部门应当及时做好房屋征收补偿的宣传、解释工作。
房屋被依法征收的，国有土地使用权同时收回。
日数余量 · 「三日内」
-/
def check_4379b9a28128_19 := remaining .day 3
theorem rule_4379b9a28128_19 (used : Nat) :
    (∃ r : Int, check_4379b9a28128_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4379b9a28128_19 .day 2, check_4379b9a28128_19 .day 3, check_4379b9a28128_19 .day 4, check_4379b9a28128_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第二十四条　房地产价格评估机构确定后，房屋征收部门应当在五日内与房地产价格评估机构签订房屋征收评估委托合同，并将确定的房地产价格评估机构在房屋征收范围内予以公示。
日数余量 · 「五日内」
-/
def check_4379b9a28128_24 := remaining .day 5
theorem rule_4379b9a28128_24 (used : Nat) :
    (∃ r : Int, check_4379b9a28128_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4379b9a28128_24 .day 4, check_4379b9a28128_24 .day 5, check_4379b9a28128_24 .day 6, check_4379b9a28128_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第四十一条　房屋征收部门与被征收人在征收补偿方案确定的签约期限内达不成补偿协议的，或者被征收房屋所有权人不明确的，由房屋征收部门报请作出房屋征收决定的市、县级人民政府依照征收补偿方案作出补偿决定，并在房屋征收范围内予以公告。补偿决定应当在签约期限届满后六十日内作出，且规定的搬迁期限不得少于十五日。
被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
日数余量 · 「六十日内」
-/
def check_4379b9a28128_41 := remaining .day 60
theorem rule_4379b9a28128_41 (used : Nat) :
    (∃ r : Int, check_4379b9a28128_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4379b9a28128_41 .day 59, check_4379b9a28128_41 .day 60, check_4379b9a28128_41 .day 61, check_4379b9a28128_41 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第五十三条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_4379b9a28128_53 := reached 20210801
theorem rule_4379b9a28128_53 (d : Nat) (h : check_4379b9a28128_53 d) (later : Nat) (le : d ≤ later) :
    check_4379b9a28128_53 later := reached_later h le
example : ¬ check_4379b9a28128_53 20210731 ∧ check_4379b9a28128_53 20210801 := by
  unfold check_4379b9a28128_53 reached
  decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第三十五条　征收土地前期工作完成后，设区的市、县级人民政府方可提出土地征收申请，依法报有批准权的人民政府批准。申请报批的材料应当合法、真实、准确。
设区的市、县级人民政府应当自收到征地批准文件之日起十五个工作日内，在拟征收土地所在的乡（镇）和村、村民小组范围内发布征收土地公告，并采取拍照、录像等方式留存记录，公告时间不少于十个工作日。对个别未达成征地补偿安置协议的，由设区的市、县级人民政府依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定，并依法组织实施。
工作日数余量 · 「自收到征地批准文件之日起十五个工作日内」
-/
def check_97e01ac587f5_35 := remaining .workday 15
theorem rule_97e01ac587f5_35 (used : Nat) :
    (∃ r : Int, check_97e01ac587f5_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_97e01ac587f5_35 .workday 14, check_97e01ac587f5_35 .workday 15, check_97e01ac587f5_35 .workday 16, check_97e01ac587f5_35 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第五十五条　县级以上人民政府自然资源主管部门没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当于九十日内交由本级人民政府或者其指定的部门依法管理和处置。本级人民政府或者其指定的部门应当接收并依法管理和处置。
日数余量 · 「九十日内」
-/
def check_97e01ac587f5_55 := remaining .day 90
theorem rule_97e01ac587f5_55 (used : Nat) :
    (∃ r : Int, check_97e01ac587f5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_97e01ac587f5_55 .day 89, check_97e01ac587f5_55 .day 90, check_97e01ac587f5_55 .day 91, check_97e01ac587f5_55 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第六条　设立房地产开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：
（一）有一百万元以上的注册资本；
（二）有四名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，两名以上持有资格证书的专职会计人员。
全部条件 · 「设立房地产开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：」
-/
def check_fbe7b8f32a14_6 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_fbe7b8f32a14_6 (x1 x2 : Bool) :
    check_fbe7b8f32a14_6 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_fbe7b8f32a14_6]
example : (check_fbe7b8f32a14_6 true true, check_fbe7b8f32a14_6 true false, check_fbe7b8f32a14_6 false true) =
    (true, false, false) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第七条　设立房地产开发企业，应当向县级以上市场监管部门申请登记。市场监管部门对符合条件的，应当自收到申请之日起三十日内予以登记；对不符合条件不予登记的，应当说明理由。
市场监管部门在对设立房地产开发企业申请登记进行审查时，应当征求同级房产行政主管部门的意见。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_fbe7b8f32a14_7 := remaining .day 30
theorem rule_fbe7b8f32a14_7 (used : Nat) :
    (∃ r : Int, check_fbe7b8f32a14_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fbe7b8f32a14_7 .day 29, check_fbe7b8f32a14_7 .day 30, check_fbe7b8f32a14_7 .day 31, check_fbe7b8f32a14_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第八条　房地产开发企业应当自领取营业执照之日起三十日内，持批准的文件和资料，向登记机关所在地的住房和城乡建设行政主管部门或者房产行政主管部门备案，并向省住房和城乡建设行政主管部门申办资质等级证书。
房地产开发企业应当按照核定的资质等级，承担相应的房地产开发项目。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_fbe7b8f32a14_8 := remaining .day 30
theorem rule_fbe7b8f32a14_8 (used : Nat) :
    (∃ r : Int, check_fbe7b8f32a14_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fbe7b8f32a14_8 .day 29, check_fbe7b8f32a14_8 .day 30, check_fbe7b8f32a14_8 .day 31, check_fbe7b8f32a14_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第十二条　房地产开发项目竣工，经验收合格后，方可交付使用。未经验收或者验收不合格的，不得交付使用。
房地产开发项目竣工后，由房地产开发企业向项目所在地的县级以上房产行政主管部门提出竣工验收申请。房产行政主管部门应当自收到竣工验收申请之日起三十日内，组织工程质量监督、规划、消防、人防等有关部门或者单位进行验收。
住宅小区等群体房地产开发项目竣工，应当按照国家规定进行综合验收；实行分期开发的，也可以分期进行验收。
日数余量 · 「自收到竣工验收申请之日起三十日内」
-/
def check_fbe7b8f32a14_12 := remaining .day 30
theorem rule_fbe7b8f32a14_12 (used : Nat) :
    (∃ r : Int, check_fbe7b8f32a14_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fbe7b8f32a14_12 .day 29, check_fbe7b8f32a14_12 .day 30, check_fbe7b8f32a14_12 .day 31, check_fbe7b8f32a14_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第十七条　房地产开发企业预售商品房时，应当向预购人出示商品房预售许可证明。
房地产开发企业应当自商品房预售合同签订之日起三十日内，持预售合同、房屋使用说明书和房屋质量保证书，到房产行政主管部门和自然资源管理部门登记备案。
房地产开发企业不得进行虚假广告宣传，商品房预售广告中应当载明商品房预售许可证明的文号。
日数余量 · 「自商品房预售合同签订之日起三十日内」
-/
def check_fbe7b8f32a14_17 := remaining .day 30
theorem rule_fbe7b8f32a14_17 (used : Nat) :
    (∃ r : Int, check_fbe7b8f32a14_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fbe7b8f32a14_17 .day 29, check_fbe7b8f32a14_17 .day 30, check_fbe7b8f32a14_17 .day 31, check_fbe7b8f32a14_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第二十二条　房屋租赁实行登记备案制度。
房屋租赁，出租人和承租人应当签订租赁合同，并在合同签订后三十日内向房产行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_fbe7b8f32a14_22 := remaining .day 30
theorem rule_fbe7b8f32a14_22 (used : Nat) :
    (∃ r : Int, check_fbe7b8f32a14_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fbe7b8f32a14_22 .day 29, check_fbe7b8f32a14_22 .day 30, check_fbe7b8f32a14_22 .day 31, check_fbe7b8f32a14_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十一条　有下列情形之一的，房地产权利人应向房产、土地行政主管部门申请办理变更登记：
（一）买卖、赠与、交换、转移房地产的；
（二）继承、分割、合并转移房地产的；
（三）依照人民法院判决、裁定、调解和仲裁机构裁决、调解作出的房地产转移的；
（四）房地产用途、名称、坐落地址或者面积发生变化或者改变的；
（五）房地产权利人名称或者姓名发生变化的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，房地产权利人应向房产、土地行政主管部门申请办理变更登记：」
-/
def check_fbe7b8f32a14_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fbe7b8f32a14_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fbe7b8f32a14_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fbe7b8f32a14_31, and_assoc]
example : (check_fbe7b8f32a14_31 false false false false false false, check_fbe7b8f32a14_31 false false false false false true, check_fbe7b8f32a14_31 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十三条　有下列情形之一的，经房屋权利人申请，可以准予暂缓登记：
（一）因正当理由不能按期提供证明材料的或者按照规定需要补办手续的；
（二）依照本条例在公告期限内，其他人提出异议并确有理由和证据的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，经房屋权利人申请，可以准予暂缓登记：」
-/
def check_fbe7b8f32a14_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fbe7b8f32a14_33 (x1 x2 x3 : Bool) :
    check_fbe7b8f32a14_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fbe7b8f32a14_33, and_assoc]
example : (check_fbe7b8f32a14_33 false false false, check_fbe7b8f32a14_33 false false true, check_fbe7b8f32a14_33 true false false) =
    (false, true, true) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十七条　违反本条例规定，未取得营业执照擅自从事房地产开发经营的，由县级以上市场监管部门责令停止房地产开发经营活动，没收违法所得，可以并处违法所得五倍以下的罚款；没有违法所得的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fbe7b8f32a14_37 := inBand 1000000 5000000
theorem rule_fbe7b8f32a14_37 (fen : Nat) :
    check_fbe7b8f32a14_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fbe7b8f32a14_37 999999, check_fbe7b8f32a14_37 1000000, check_fbe7b8f32a14_37 5000000, check_fbe7b8f32a14_37 5000001) =
    (false, true, true, false) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十八条　违反本条例规定，未取得资质等级证书或者超越资质等级从事房地产开发经营的，由县级以上房产行政主管部门责令限期改正，处五万元以上十万元以下的罚款；逾期不改正的，由市场监管部门吊销营业执照。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_fbe7b8f32a14_38 := inBand 5000000 10000000
theorem rule_fbe7b8f32a14_38 (fen : Nat) :
    check_fbe7b8f32a14_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fbe7b8f32a14_38 4999999, check_fbe7b8f32a14_38 5000000, check_fbe7b8f32a14_38 10000000, check_fbe7b8f32a14_38 10000001) =
    (false, true, true, false) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十九条　违反本条例规定，将未经验收的房屋交付使用的，由县级以上人民政府房产行政主管部门责令限期补办验收手续，逾期不补办验收手续的，由县级以上人民政府房产行政主管部门组织有关部门和单位进行验收，并处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_fbe7b8f32a14_39 := inBand 10000000 30000000
theorem rule_fbe7b8f32a14_39 (fen : Nat) :
    check_fbe7b8f32a14_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fbe7b8f32a14_39 9999999, check_fbe7b8f32a14_39 10000000, check_fbe7b8f32a14_39 30000000, check_fbe7b8f32a14_39 30000001) =
    (false, true, true, false) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第四十二条　违反本条例规定，未取得营业执照擅自从事房地产中介服务业务的，由县级以上市场监管部门责令停止房地产中介服务业务活动，没收违法所得，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fbe7b8f32a14_42 := inBand 1000000 5000000
theorem rule_fbe7b8f32a14_42 (fen : Nat) :
    check_fbe7b8f32a14_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fbe7b8f32a14_42 999999, check_fbe7b8f32a14_42 1000000, check_fbe7b8f32a14_42 5000000, check_fbe7b8f32a14_42 5000001) =
    (false, true, true, false) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十一条　违反本条例规定，在城镇居民生活区内新建向大气排放汞、铅、砷、氟、氯等有毒有害物质和恶臭气体的工业生产企业建设项目的，由县级以上人民政府生态环境等主管部门按照职责责令拆除，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_938f4dc14bcd_51 := inBand 1000000 10000000
theorem rule_938f4dc14bcd_51 (fen : Nat) :
    check_938f4dc14bcd_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_938f4dc14bcd_51 999999, check_938f4dc14bcd_51 1000000, check_938f4dc14bcd_51 10000000, check_938f4dc14bcd_51 10000001) =
    (false, true, true, false) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十二条　违反本条例规定，施工单位有下列行为之一的，由县级以上人民政府住房和城乡建设等主管部门按照职责责令改正，处以一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）建设工程开工前未按照标准在施工现场周边设置围墙或者硬质围挡的。
（二）在开工建设时未采取分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施的。
（三）对施工现场内主要道路和物料堆放场地未进行硬化，对其他场地未进行覆盖或者绿化的。
（四）建设工程施工现场未按照规定安装在线监控系统，出口处未设置冲洗车辆设施，施工车辆未经除泥、冲洗后驶出工地，带泥上路行驶的；车辆清洗处未配套设置排水、泥浆沉淀等设施的。
（五）建筑土方、工程渣土、建筑垃圾未及时清运或者在场地内堆存，未采用密闭式防尘网遮盖的。
违反本条例规定，空气污染黄色、橙色、红色预警时，施工单位未停止土石方作业、拆除作业及其他可能产生扬尘污染的施工作业或者未采取覆盖、洒水等降尘措施的，由县级以上人民政府确定的监督管理部门依照前款规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_938f4dc14bcd_52 := inBand 1000000 10000000
theorem rule_938f4dc14bcd_52 (fen : Nat) :
    check_938f4dc14bcd_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_938f4dc14bcd_52 999999, check_938f4dc14bcd_52 1000000, check_938f4dc14bcd_52 10000000, check_938f4dc14bcd_52 10000001) =
    (false, true, true, false) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十三条　违反本条例规定，在人口集中地区、机场周围、交通干线附近以及当地人民政府划定的区域露天焚烧秸秆、落叶等产生烟尘污染物质的，由县级以上人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_938f4dc14bcd_53 := inBand 50000 200000
theorem rule_938f4dc14bcd_53 (fen : Nat) :
    check_938f4dc14bcd_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_938f4dc14bcd_53 49999, check_938f4dc14bcd_53 50000, check_938f4dc14bcd_53 200000, check_938f4dc14bcd_53 200001) =
    (false, true, true, false) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十四条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内从事经营性的露天喷漆、喷涂、喷砂、制作玻璃钢和机动车磨擦片以及其他对大气散发污染物作业的，由县级人民政府生态环境主管部门责令改正，对单位处以一万元以上十万元以下的罚款；对个人处以五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_938f4dc14bcd_54 := inBand 1000000 10000000
theorem rule_938f4dc14bcd_54 (fen : Nat) :
    check_938f4dc14bcd_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_938f4dc14bcd_54 999999, check_938f4dc14bcd_54 1000000, check_938f4dc14bcd_54 10000000, check_938f4dc14bcd_54 10000001) =
    (false, true, true, false) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十六条　违反本条例规定，有下列行为之一的，由城市管理、交通运输主管部门按照职责责令改正，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上路行驶：
运输、装卸、贮存散发有毒有害气体或者粉尘物质和
散装物料，未采取密闭、覆盖或者喷淋等有效防护措施，防止有毒有害气体和粉尘散发、泄漏的；
（二）未使用符合国家和本省有关技术规定的密闭运输车辆，运输煤炭、水泥、垃圾、渣土、砂石、泥浆等易撒漏扬散物质的；
（三）运输煤炭、水泥、垃圾、渣土、砂石、泥浆等易撒漏扬散物质的车辆，未按照规定的时间、区域和线路行驶的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_938f4dc14bcd_56 := inBand 200000 2000000
theorem rule_938f4dc14bcd_56 (fen : Nat) :
    check_938f4dc14bcd_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_938f4dc14bcd_56 199999, check_938f4dc14bcd_56 200000, check_938f4dc14bcd_56 2000000, check_938f4dc14bcd_56 2000001) =
    (false, true, true, false) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第三十条　有下列情形之一的，生产经营单位应当按照有关法律法规和标准，进行专项安全风险研判和事故隐患排查：
（一）发生重大自然灾害或者极端天气的；
（二）作业条件、设施设备、工艺技术改变的；
（三）复工复产、发生事故或者险情的；
（四）应当进行专项安全风险研判和事故隐患排查的其他情况。
任一情形 · 「有下列情形之一的，生产经营单位应当按照有关法律法规和标准，进行专项安全风险研判和事故隐患排查：」
-/
def check_4a0c77326696_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4a0c77326696_30 (x1 x2 x3 x4 : Bool) :
    check_4a0c77326696_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4a0c77326696_30, and_assoc]
example : (check_4a0c77326696_30 false false false false, check_4a0c77326696_30 false false false true, check_4a0c77326696_30 true false false false) =
    (false, true, true) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第四十五条　有下列情形之一的，县级以上人民政府应当对本级负有安全生产监督管理职责的部门、下级人民政府和生产经营单位的主要负责人进行约谈：
（一）不履行或者未正确履行安全生产监督管理职责的；
（二）未及时排查治理重大事故隐患的；
（三）发生较大、重大或者特别重大生产安全事故的；
（四）安全生产考核不合格的；
（五）其他需要约谈的情形。
任一情形 · 「有下列情形之一的，县级以上人民政府应当对本级负有安全生产监督管理职责的部门、下级人民政府和生产经营单位的主要负责人进行约谈：」
-/
def check_4a0c77326696_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4a0c77326696_45 (x1 x2 x3 x4 x5 : Bool) :
    check_4a0c77326696_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4a0c77326696_45, and_assoc]
example : (check_4a0c77326696_45 false false false false false, check_4a0c77326696_45 false false false false true, check_4a0c77326696_45 true false false false false) =
    (false, true, true) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第六十条　违反本条例规定，生产经营单位未对有关从业人员进行安全生产教育和培训的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4a0c77326696_60 := inBand 1000000 10000000
theorem rule_4a0c77326696_60 (fen : Nat) :
    check_4a0c77326696_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4a0c77326696_60 999999, check_4a0c77326696_60 1000000, check_4a0c77326696_60 10000000, check_4a0c77326696_60 10000001) =
    (false, true, true, false) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第六十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_4a0c77326696_66 := reached 20240501
theorem rule_4a0c77326696_66 (d : Nat) (h : check_4a0c77326696_66 d) (later : Nat) (le : d ≤ later) :
    check_4a0c77326696_66 later := reached_later h le
example : ¬ check_4a0c77326696_66 20240430 ∧ check_4a0c77326696_66 20240501 := by
  unfold check_4a0c77326696_66 reached
  decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第二十一条　宗教团体、寺观教堂申请开展宗教教育培训，应当符合下列条件：
（一）有举办宗教教育培训的传统和正确的教育培训宗旨；
（二）有固定的能够满足教育培训要求的场地；
（三）有合理的课程设置和合格的授课人员；
（四）有必要的资金，资金来源合法；
（五）有健全的管理制度；
（六）有管理组织和负责人。
全部条件 · 「宗教团体、寺观教堂申请开展宗教教育培训，应当符合下列条件：」
-/
def check_f3c20823b84a_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_f3c20823b84a_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f3c20823b84a_21 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_f3c20823b84a_21, and_assoc]
example : (check_f3c20823b84a_21 true true true true true true, check_f3c20823b84a_21 true true true true true false, check_f3c20823b84a_21 false true true true true true) =
    (true, false, false) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第三十五条　宗教教职人员有下列情形之一的，应当由认定的宗教团体收回宗教教职人员证书，并在备案部门办理注销手续后以适当方式予以公告：
（一）违反法律、法规、规章或者有关规定，被宗教团体取消宗教教职人员身份的；
（二）违反本宗教教义教规或者有关规定，被宗教团体取消宗教教职人员身份的；
（三）自动放弃宗教教职人员身份的；
（四）宗教教职人员证书有效期届满未延续的；
（五）脱离宗教活动场所管理从事相关宗教活动的；
（六）其他原因丧失宗教教职人员身份的。
任一情形 · 「宗教教职人员有下列情形之一的，应当由认定的宗教团体收回宗教教职人员证书，并在备案部门办理注销手续后以适当方式予以公告：」
-/
def check_f3c20823b84a_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f3c20823b84a_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f3c20823b84a_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f3c20823b84a_35, and_assoc]
example : (check_f3c20823b84a_35 false false false false false false, check_f3c20823b84a_35 false false false false false true, check_f3c20823b84a_35 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第四十六条　申请举行大型宗教活动，应当具备下列条件：
（一）符合法律、法规、规章的规定；
（二）符合宗教仪轨和宗教传统习惯；
（三）确有举办大型宗教活动的需要，并且具备组织大型宗教活动的能力和必要的条件；
（四）大型宗教活动不会对道路交通安全秩序和社会公共秩序造成严重影响；
（五）宗教活动场所的建筑、设施、场地符合安全要求；
（六）有相应的应急预案、责任人和安全防范措施；
（七）三年内举办的大型宗教活动没有不良安全信息记录；
（八）按照国家规定应当经政府有关部门事先批准的，取得政府有关部门的批准。
全部条件 · 「申请举行大型宗教活动，应当具备下列条件：」
-/
def check_f3c20823b84a_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_f3c20823b84a_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f3c20823b84a_46 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_f3c20823b84a_46, and_assoc]
example : (check_f3c20823b84a_46 true true true true true true true true, check_f3c20823b84a_46 true true true true true true true false, check_f3c20823b84a_46 false true true true true true true true) =
    (true, false, false) := by decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文
第十一条　产品质量监督工作人员在监督检查时必须出具有效的执法证件，使用统一的执法文书和省财政部门印制的罚没票据。需要抽取样品的，应当填写抽样单，并按照国家或者省规定的抽样标准确定抽样数量。
被抽取的样品除合理损耗和国家另有规定外，检查者应当在检验工作结束后十五日内，将样品退还被检查者；非合理损耗的，检查者应当予以赔偿。
日数余量 · 「十五日内」
-/
def check_21f017c20b8f_11 := remaining .day 15
theorem rule_21f017c20b8f_11 (used : Nat) :
    (∃ r : Int, check_21f017c20b8f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_21f017c20b8f_11 .day 14, check_21f017c20b8f_11 .day 15, check_21f017c20b8f_11 .day 16, check_21f017c20b8f_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第三十三条　选民登记结束后，经选举委员会审查，于选举日的二十日以前公布选民名单；实行凭选民证参加投票选举的，应当发给选民证。对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_3f133be2ef77_33 := remaining .day 5
theorem rule_3f133be2ef77_33 (used : Nat) :
    (∃ r : Int, check_3f133be2ef77_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3f133be2ef77_33 .day 4, check_3f133be2ef77_33 .day 5, check_3f133be2ef77_33 .day 6, check_3f133be2ef77_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文
第十七条　有下列情形之一的，应当变更土地承包合同和农村土地承包经营权证等证书：
（一）承包的土地部分被依法征收或者占用的；
（二）依照农村土地承包法和本办法规定对承包土地进行调整的；
（三）由于自然灾害等不可抗力的原因，致使承包土地位置、面积发生变动的；
（四）承包方自愿交回部分承包地的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当变更土地承包合同和农村土地承包经营权证等证书：」
-/
def check_3f743455ffc4_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3f743455ffc4_17 (x1 x2 x3 x4 x5 : Bool) :
    check_3f743455ffc4_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3f743455ffc4_17, and_assoc]
example : (check_3f743455ffc4_17 false false false false false, check_3f743455ffc4_17 false false false false true, check_3f743455ffc4_17 true false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文
第三十七条　发包方有下列行为之一的，由乡（镇）人民政府或者县级人民政府农牧、林业行政主管部门责令其限期改正，并依法承担民事责任：
（一）剥夺、侵害本集体经济组织成员土地承包经营权的；
（二）未经法定程序调整承包土地的；
（三）擅自变更或者终止承包合同的；
（四）强迫、阻碍承包方进行土地承包经营权流转的；
（五）未经法定程序擅自或者越权发包土地的；
（六）以其他方式承包农村牧区土地，未通过招标、拍卖、公开协商等方式发包的；
（七）其他侵害土地承包经营权的行为。
任一情形 · 「发包方有下列行为之一的，由乡（镇）人民政府或者县级人民政府农牧、林业行政主管部门责令其限期改正，并依法承担民事责任：」
-/
def check_3f743455ffc4_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3f743455ffc4_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3f743455ffc4_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3f743455ffc4_37, and_assoc]
example : (check_3f743455ffc4_37 false false false false false false false, check_3f743455ffc4_37 false false false false false false true, check_3f743455ffc4_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第十七条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，采取审查会、论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具专家、公众的意见采纳情况及理由。
经批准的城乡规划应当自批准之日起三十日内，由组织编制机关在政府门户网站、当地主要新闻媒体、办公场所或者其他专门场所向社会公布。法律、行政法规规定不得公开的内容除外。
日数余量 · 「自批准之日起三十日内」
-/
def check_06da40a84176_17 := remaining .day 30
theorem rule_06da40a84176_17 (used : Nat) :
    (∃ r : Int, check_06da40a84176_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_06da40a84176_17 .day 29, check_06da40a84176_17 .day 30, check_06da40a84176_17 .day 31, check_06da40a84176_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第三十五条　城乡规划主管部门自受理建设项目选址意见书、建设用地规划许可证、建设工程规划许可证申请之日起三十日内，作出决定。符合条件的，核发建设项目选址意见书、建设用地规划许可证、建设工程规划许可证；不符合条件的，应当书面告知申请人并说明理由。
日数余量 · 「自受理建设项目选址意见书、建设用地规划许可证、建设工程规划许可证申请之日起三十日内」
-/
def check_06da40a84176_35 := remaining .day 30
theorem rule_06da40a84176_35 (used : Nat) :
    (∃ r : Int, check_06da40a84176_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_06da40a84176_35 .day 29, check_06da40a84176_35 .day 30, check_06da40a84176_35 .day 31, check_06da40a84176_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第四十三条　建设工程竣工后，建设单位应当持建设工程竣工相关资料，向建设工程规划许可证或者乡村建设规划许可证发放机关申请规划核实。经核实，符合建设工程规划许可证要求的，应当自受理申请之日起二十日内，出具建设工程规划核实确认书；不符合建设工程规划许可证要求的，不予通过核实并书面告知理由和整改意见。
未经核实或者经核实不符合许可要求的，建设单位不得组织竣工验收，不得交付使用。
建设单位应当在工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_06da40a84176_43 := remaining .day 20
theorem rule_06da40a84176_43 (used : Nat) :
    (∃ r : Int, check_06da40a84176_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_06da40a84176_43 .day 19, check_06da40a84176_43 .day 20, check_06da40a84176_43 .day 21, check_06da40a84176_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第四十四条　建设单位在城市、镇规划区内进行临时建设的，应当经城市、县人民政府城乡规划主管部门批准。临时建设需要临时用地的，依法向城市、县人民政府自然资源部门申请办理临时用地审批手续。
受理临时建设申请的城乡规划主管部门应当在受理申请之日起十五日内作出审查决定。符合条件的，予以批准；不符合条件的，书面告知申请人并说明理由。
日数余量 · 「十五日内」
-/
def check_06da40a84176_44 := remaining .day 15
theorem rule_06da40a84176_44 (used : Nat) :
    (∃ r : Int, check_06da40a84176_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_06da40a84176_44 .day 14, check_06da40a84176_44 .day 15, check_06da40a84176_44 .day 16, check_06da40a84176_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第四十六条　有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设规划审批手续：
（一）历史文化名城、名镇、名村核心保护区内；
（二）影响近期建设规划、控制性详细规划实施的；
（三）影响道路交通、公共安全、市容或者其他公共利益的；
（四）占用绿地、水面和广场、公共停车场等公共活动场地的；
（五）占用电力、通信、人防、气象观测、防洪保护区或者占压城市地下管线的；
（六）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设规划审批手续：」
-/
def check_06da40a84176_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_06da40a84176_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_06da40a84176_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_06da40a84176_46, and_assoc]
example : (check_06da40a84176_46 false false false false false false, check_06da40a84176_46 false false false false false true, check_06da40a84176_46 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第六十四条　建设单位未经城乡规划主管部门定位、放线开工建设的，由城乡规划主管部门责令停止建设，经核查符合建设工程规划许可证规定的可以复工，并处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_06da40a84176_64 := inBand 100000 500000
theorem rule_06da40a84176_64 (fen : Nat) :
    check_06da40a84176_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_06da40a84176_64 99999, check_06da40a84176_64 100000, check_06da40a84176_64 500000, check_06da40a84176_64 500001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第六十五条　建设单位未取得建设工程规划核实确认书，组织建设工程竣工验收的，由城乡规划主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_06da40a84176_65 := inBand 1000000 3000000
theorem rule_06da40a84176_65 (fen : Nat) :
    check_06da40a84176_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_06da40a84176_65 999999, check_06da40a84176_65 1000000, check_06da40a84176_65 3000000, check_06da40a84176_65 3000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文
第五十二条　本办法自2026年10月1日起施行。
施行日 · 「本办法自2026年10月1日起施行。」
-/
def check_caa763980188_52 := reached 20261001
theorem rule_caa763980188_52 (d : Nat) (h : check_caa763980188_52 d) (later : Nat) (le : d ≤ later) :
    check_caa763980188_52 later := reached_later h le
example : ¬ check_caa763980188_52 20260930 ∧ check_caa763980188_52 20261001 := by
  unfold check_caa763980188_52 reached
  decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第五条　依法必须审批的招标项目，招标人在报送项目可行性研究报告或者初步设计时，应当同时拟定招标范围和方式等事项，报送项目审批部门核准。项目核准后，审批部门应当在五日内，向有关行政监督部门通报所确定的招标范围和方式等情况。经核准的项目招标范围和方式需作改变的，招标人应当重新办理核准手续。
日数余量 · 「五日内」
-/
def check_d9776e78a871_5 := remaining .day 5
theorem rule_d9776e78a871_5 (used : Nat) :
    (∃ r : Int, check_d9776e78a871_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d9776e78a871_5 .day 4, check_d9776e78a871_5 .day 5, check_d9776e78a871_5 .day 6, check_d9776e78a871_5 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第六条　工程建设项目招标应当具备下列条件：
（一）招标人已经依法成立；
（二）可行性研究报告或者初步设计及概算已获批准，已取得建设用地征用手续和工程建设规划许可等有关批准文件；
（三）招标范围、招标方式和招标组织形式等应当履行核准手续的，已经获准；
（四）建设项目有相应的资金或者资金来源已经落实；
（五）有满足投标需要的设计文件和技术资料。
全部条件 · 「工程建设项目招标应当具备下列条件：」
-/
def check_d9776e78a871_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d9776e78a871_6 (x1 x2 x3 x4 x5 : Bool) :
    check_d9776e78a871_6 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d9776e78a871_6, and_assoc]
example : (check_d9776e78a871_6 true true true true true, check_d9776e78a871_6 true true true true false, check_d9776e78a871_6 false true true true true) =
    (true, false, false) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第七条　全部使用国有资金、国有资金控股或者占主导地位的项目，以及省人民政府确定的重点项目，应当在有形市场公开招标。有下列情形之一的，经项目审批部门核准，可以邀请招标：
（一）因项目技术复杂或者特殊要求，只有少数潜在投标人可供选择的；
（二）受自然条件或者环境限制，不宜公开招标的；
（三）拟公开招标项目的招标费用与项目价值相比，不值得的；
（四）涉及国家安全、国家秘密或者抢险救灾，应当招标但不宜公开招标的；
（五）法律、法规规定不宜公开招标的。
任一情形 · 「有下列情形之一的，经项目审批部门核准，可以邀请招标：」
-/
def check_d9776e78a871_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d9776e78a871_7 (x1 x2 x3 x4 x5 : Bool) :
    check_d9776e78a871_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d9776e78a871_7, and_assoc]
example : (check_d9776e78a871_7 false false false false false, check_d9776e78a871_7 false false false false true, check_d9776e78a871_7 true false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第二十一条　有下列情形之一的，不得担任评标委员会成员：
（一）投标人或者投标人主要负责人的近亲属；
（二）与投标人有经济利益关系，可能影响投标公正评审的；
（三）项目主管部门和行政监督部门的工作人员；
（四）在评标活动中因违法违规行为受过惩戒或者处罚的。
任一情形 · 「有下列情形之一的，不得担任评标委员会成员：」
-/
def check_d9776e78a871_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d9776e78a871_21 (x1 x2 x3 x4 : Bool) :
    check_d9776e78a871_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d9776e78a871_21, and_assoc]
example : (check_d9776e78a871_21 false false false false, check_d9776e78a871_21 false false false true, check_d9776e78a871_21 true false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第二十三条　有下列情形之一的，评标委员会可以认定为废标：
（一）投标人的报价明显低于成本、标底或者其他投标报价，且不能合理说明和不能提供相关证明材料的；
（二）投标文件未能在实质上响应招标文件提出的实质性要求和条件的；
（三）投标人以他人名义投标、串通投标、以行贿手段谋取中标或者以其他弄虚作假方式投标，已经查实的；
（四）招标文件规定作废标处理的其他情形。
任一情形 · 「有下列情形之一的，评标委员会可以认定为废标：」
-/
def check_d9776e78a871_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d9776e78a871_23 (x1 x2 x3 x4 : Bool) :
    check_d9776e78a871_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d9776e78a871_23, and_assoc]
example : (check_d9776e78a871_23 false false false false, check_d9776e78a871_23 false false false true, check_d9776e78a871_23 true false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第三十九条　项目审批部门、有关行政部门及其工作人员在招标投标监督活动中有下列情形之一的，上级主管部门应当责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）指定招标代理机构的；
（二）逾期不履行有关核准手续和监督职责，或者擅自增加行政审批事项的；
（三）非法干涉招标投标活动的；
（四）无正当理由不受理投诉或者逾期不作出答复的；
（五）徇私舞弊、滥用职权、玩忽职守的。
任一情形 · 「项目审批部门、有关行政部门及其工作人员在招标投标监督活动中有下列情形之一的，上级主管部门应当责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d9776e78a871_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d9776e78a871_39 (x1 x2 x3 x4 x5 : Bool) :
    check_d9776e78a871_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d9776e78a871_39, and_assoc]
example : (check_d9776e78a871_39 false false false false false, check_d9776e78a871_39 false false false false true, check_d9776e78a871_39 true false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第二十六条　省人民政府文物行政部门应当在接到建设单位考古调查、勘探申请后，组织有资质的考古工作单位与建设单位签订文物考古工作合同，进行考古调查、勘探工作。
考古工作单位应当在考古调查、勘探结束后七个工作日内出具考古调查、勘探报告，并对报告的真实性负责。
工作日数余量 · 「七个工作日内」
-/
def check_b050fcd417b2_26 := remaining .workday 7
theorem rule_b050fcd417b2_26 (used : Nat) :
    (∃ r : Int, check_b050fcd417b2_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b050fcd417b2_26 .workday 6, check_b050fcd417b2_26 .workday 7, check_b050fcd417b2_26 .workday 8, check_b050fcd417b2_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第二十七条　省人民政府文物行政部门应当在接到考古调查、勘探报告后十个工作日内作出考古调查、勘探结果处理书。对没有文物埋藏的，应当及时通知建设单位；有文物埋藏的，应当提出具体处理意见并送达建设单位。
工作日数余量 · 「十个工作日内」
-/
def check_b050fcd417b2_27 := remaining .workday 10
theorem rule_b050fcd417b2_27 (used : Nat) :
    (∃ r : Int, check_b050fcd417b2_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b050fcd417b2_27 .workday 9, check_b050fcd417b2_27 .workday 10, check_b050fcd417b2_27 .workday 11, check_b050fcd417b2_27 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第三十条　考古工作单位应当在考古发掘完成之日起三十个工作日内，向省人民政府文物行政部门和国务院文物行政部门提交结项报告，并于提交结项报告之日起三年内，向省人民政府文物行政部门和国务院文物行政部门提交考古发掘报告。
考古工作单位获取的地下文物埋藏信息和重要的考古发现，如需对外公布的，应当经省人民政府文物行政部门同意。
工作日数余量 · 「三十个工作日内」
-/
def check_b050fcd417b2_30 := remaining .workday 30
theorem rule_b050fcd417b2_30 (used : Nat) :
    (∃ r : Int, check_b050fcd417b2_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_b050fcd417b2_30 .workday 29, check_b050fcd417b2_30 .workday 30, check_b050fcd417b2_30 .workday 31, check_b050fcd417b2_30 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十四条　违反本办法第二十条规定，不可移动文物的所有人、管理人或者使用人改变文物结构和原状的，或者对附属文物擅自进行彩绘、添建、改建、迁建、损毁的，由文物行政部门责令限期改正；造成严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b050fcd417b2_54 := inBand 5000000 10000000
theorem rule_b050fcd417b2_54 (fen : Nat) :
    check_b050fcd417b2_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b050fcd417b2_54 4999999, check_b050fcd417b2_54 5000000, check_b050fcd417b2_54 10000000, check_b050fcd417b2_54 10000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十五条　违反本办法第二十五条规定，建设单位未经考古调查、勘探擅自进行工程建设的，由文物行政部门责令改正；造成严重后果的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_b050fcd417b2_55 := inBand 10000000 30000000
theorem rule_b050fcd417b2_55 (fen : Nat) :
    check_b050fcd417b2_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_b050fcd417b2_55 9999999, check_b050fcd417b2_55 10000000, check_b050fcd417b2_55 30000000, check_b050fcd417b2_55 30000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十六条　违反本办法第三十四条规定，国有文物收藏单位未按照国家有关规定配备防火、防盗、防自然损坏设施的，由文物行政部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b050fcd417b2_56 := inBand 500000 1000000
theorem rule_b050fcd417b2_56 (fen : Nat) :
    check_b050fcd417b2_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b050fcd417b2_56 499999, check_b050fcd417b2_56 500000, check_b050fcd417b2_56 1000000, check_b050fcd417b2_56 1000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十七条　违反本办法第四十四条规定，未取得资质证书，擅自修复、复制、拓印馆藏文物的，由文物行政部门责令停止违法活动，没收违法所得和从事违法活动的专用工具、设备；造成严重后果的，处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b050fcd417b2_57 := inBand 1000000 5000000
theorem rule_b050fcd417b2_57 (fen : Nat) :
    check_b050fcd417b2_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b050fcd417b2_57 999999, check_b050fcd417b2_57 1000000, check_b050fcd417b2_57 5000000, check_b050fcd417b2_57 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十八条　违反本办法第四十六条规定，拍摄单位、举办单位未经文物行政部门批准擅自进行拍摄或者举办大型活动的，由文物行政部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b050fcd417b2_58 := inBand 1000000 5000000
theorem rule_b050fcd417b2_58 (fen : Nat) :
    check_b050fcd417b2_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b050fcd417b2_58 999999, check_b050fcd417b2_58 1000000, check_b050fcd417b2_58 5000000, check_b050fcd417b2_58 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十九条　违反本办法第五十二条第二款规定，有关组织或者个人交易未结案的涉案文物或者将国家禁止出境的文物转让、出租、质押给外国人，尚不构成犯罪的，由文物行政部门责令改正，没收违法所得，违法经营额在一万元以上的，并处违法经营额二倍以上五倍以下罚款；违法经营额不足一万元的，并处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b050fcd417b2_59 := inBand 500000 1000000
theorem rule_b050fcd417b2_59 (fen : Nat) :
    check_b050fcd417b2_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b050fcd417b2_59 499999, check_b050fcd417b2_59 500000, check_b050fcd417b2_59 1000000, check_b050fcd417b2_59 1000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第三十三条　村务监督委员会由主任、委员共三至五人单数组成。村务监督委员会任期与村民委员会任期相同，可以连选连任。
村民委员会选举产生后，村民委员会应当在三十日内主持召开村民会议或者村民代表会议，推选产生村务监督委员会。
日数余量 · 「三十日内」
-/
def check_655de84c6799_33 := remaining .day 30
theorem rule_655de84c6799_33 (used : Nat) :
    (∃ r : Int, check_655de84c6799_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_655de84c6799_33 .day 29, check_655de84c6799_33 .day 30, check_655de84c6799_33 .day 31, check_655de84c6799_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第四十条　实行村民委员会成员任期和离任经济责任审计，由县级人民政府农业农村主管部门、财政主管部门或者乡、民族乡、镇人民政府负责组织。由县级人民政府农业农村主管部门、财政主管部门组织进行村民委员会成员任期和离任经济责任审计的，应当将审计报告抄送乡、民族乡、镇人民政府备案。
村民委员会成员任期和离任经济责任的审计结果，应当形成书面报告并公布，其中离任经济责任审计结果应当在下一届村民委员会选举日十日前公布。
村民委员会成员因辞职、罢免、职务自行终止等原因任期未满离任的，审计结果在其离任后六十日内公布。
日数余量 · 「六十日内」
-/
def check_655de84c6799_40 := remaining .day 60
theorem rule_655de84c6799_40 (used : Nat) :
    (∃ r : Int, check_655de84c6799_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_655de84c6799_40 .day 59, check_655de84c6799_40 .day 60, check_655de84c6799_40 .day 61, check_655de84c6799_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第十八条　孕妇有下列情形之一的，医师应当对其进行产前诊断：
（一）羊水过多或者过少的；
（二）胎儿发育异常或者可能有畸形的；
（三）孕早期接触过可能导致胎儿先天性缺陷的物质的；
（四）有遗传病家族史或者分娩过先天性严重缺陷婴儿的；
（五）初产妇年龄超过35周岁的；
（六）省人民政府卫生健康行政部门规定的其他情形。
任一情形 · 「孕妇有下列情形之一的，医师应当对其进行产前诊断：」
-/
def check_6fb228e6e27c_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6fb228e6e27c_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6fb228e6e27c_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6fb228e6e27c_18, and_assoc]
example : (check_6fb228e6e27c_18 false false false false false false, check_6fb228e6e27c_18 false false false false false true, check_6fb228e6e27c_18 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第十九条　经产前诊断，发现有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）因患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前诊断，发现有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：」
-/
def check_6fb228e6e27c_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6fb228e6e27c_19 (x1 x2 x3 : Bool) :
    check_6fb228e6e27c_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6fb228e6e27c_19, and_assoc]
example : (check_6fb228e6e27c_19 false false false, check_6fb228e6e27c_19 false false true, check_6fb228e6e27c_19 true false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第二十九条　当事人对婚前医学检查、遗传病诊断、产前诊断的结果有异议的，可以在接到诊断结果之日起15日内向所在地母婴保健医学技术鉴定委员会提出书面鉴定申请。母婴保健医学技术鉴定委员会自接到鉴定申请之日起，应当在30日内作出医学技术鉴定结论，如有特殊情况，最长不得超过90日。
日数余量 · 「15日内」
-/
def check_6fb228e6e27c_29 := remaining .day 15
theorem rule_6fb228e6e27c_29 (used : Nat) :
    (∃ r : Int, check_6fb228e6e27c_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6fb228e6e27c_29 .day 14, check_6fb228e6e27c_29 .day 15, check_6fb228e6e27c_29 .day 16, check_6fb228e6e27c_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第三十条　当事人对医学技术鉴定结论有异议的，可以在接到鉴定结论通知书之日起15日内向上一级母婴保健医学技术鉴定委员会申请重新鉴定。
日数余量 · 「15日内」
-/
def check_6fb228e6e27c_30 := remaining .day 15
theorem rule_6fb228e6e27c_30 (used : Nat) :
    (∃ r : Int, check_6fb228e6e27c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6fb228e6e27c_30 .day 14, check_6fb228e6e27c_30 .day 15, check_6fb228e6e27c_30 .day 16, check_6fb228e6e27c_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第三十四条　违反本办法规定进行胎儿性别鉴定的，由县级人民政府卫生健康行政部门责令停止违法行为，给予警告；对医疗保健机构直接负责的主管人员和直接责任人员，依法给予处分；有违法所得的，没收违法所得；违法所得一万元以上的，处违法所得二倍以上四倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上二万元以下的罚款。违法进行胎儿性别鉴定两次以上或者以营利为目的进行胎儿性别鉴定的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_6fb228e6e27c_34 := inBand 1000000 2000000
theorem rule_6fb228e6e27c_34 (fen : Nat) :
    check_6fb228e6e27c_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_6fb228e6e27c_34 999999, check_6fb228e6e27c_34 1000000, check_6fb228e6e27c_34 2000000, check_6fb228e6e27c_34 2000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文
第三十二条　违反本办法规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石、开采零星矿产资源等可能造成水土流失活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，对个人处以一千元以上五千元以下的罚款，对单位处以二万元以上十万元以下的罚款；造成严重后果的，对个人处以五千元以上一万元以下的罚款，对单位处以十万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_c2d07e3a94ca_32 := inBand 100000 500000
theorem rule_c2d07e3a94ca_32 (fen : Nat) :
    check_c2d07e3a94ca_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c2d07e3a94ca_32 99999, check_c2d07e3a94ca_32 100000, check_c2d07e3a94ca_32 500000, check_c2d07e3a94ca_32 500001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文
第三十五条　从事水土保持的方案编制、工程监理、监测和评估的技术服务单位违反本办法规定，伪造数据或者提供虚假报告的，由县级以上人民政府水行政主管部门记入诚信信息记录向社会公布，责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_c2d07e3a94ca_35 := inBand 3000000 5000000
theorem rule_c2d07e3a94ca_35 (fen : Nat) :
    check_c2d07e3a94ca_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_c2d07e3a94ca_35 2999999, check_c2d07e3a94ca_35 3000000, check_c2d07e3a94ca_35 5000000, check_c2d07e3a94ca_35 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文
第二十七条　在饮用水水源保护区范围内，禁止下列行为：
（一）倾倒、堆放或者排放固体废弃物和其他有毒有害污染物；
（二）兴建与水源保护无关的建设项目；
（三）设置排污口；
（四）建坟、取土、采砂、采矿和砍伐林木活动；
（五）其他可能影响水量、水质的活动。
禁止行为 · 「在饮用水水源保护区范围内，禁止下列行为：」
-/
def check_df3cae04d503_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df3cae04d503_27 (x1 x2 x3 x4 x5 : Bool) :
    check_df3cae04d503_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df3cae04d503_27, and_assoc]
example : (check_df3cae04d503_27 false false false false false, check_df3cae04d503_27 false false false false true, check_df3cae04d503_27 true false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第二十四条　承担省内测绘项目的测绘单位，应当在合同签订之日起十五日内向项目所在地的测绘行政主管部门交验资质证书。
日数余量 · 「十五日内」
-/
def check_21a7bf31c675_24 := remaining .day 15
theorem rule_21a7bf31c675_24 (used : Nat) :
    (∃ r : Int, check_21a7bf31c675_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_21a7bf31c675_24 .day 14, check_21a7bf31c675_24 .day 15, check_21a7bf31c675_24 .day 16, check_21a7bf31c675_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第二十五条　从事测绘活动的单位不得有下列行为：
（一）无测绘资质从事测绘业务；
（二）超越资质等级许可范围从事测绘活动；
（三）伪造、变更、转借或者转让测绘资质证书；
（四）使用超过检定有效期限的测绘仪器设备；
（五）转包测绘项目。
禁止行为 · 「从事测绘活动的单位不得有下列行为：」
-/
def check_21a7bf31c675_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_21a7bf31c675_25 (x1 x2 x3 x4 x5 : Bool) :
    check_21a7bf31c675_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_21a7bf31c675_25, and_assoc]
example : (check_21a7bf31c675_25 false false false false false, check_21a7bf31c675_25 false false false false true, check_21a7bf31c675_25 true false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第二十七条　在本省行政区域内完成的测绘项目，测绘项目出资人或者承担财政投资的测绘项目的单位，应当在测绘成果检验合格后六十日内，汇交测绘成果副本或者目录。
属于省级基础测绘或者省财政投资的测绘项目，向省测绘行政主管部门汇交测绘成果副本，属于州（市、地）、县级基础测绘或者由州（市、地）、县级财政投资的测绘项目，向项目所在地州（市、地）测绘行政主管部门汇交测绘成果副本。承担非基础测绘项目的，向所在地的州（市、地）测绘行政主管部门汇交成果目录。
州（市、地）测绘行政主管部门对汇交的测绘成果和副本应当进行核对，并及时移交省测绘行政主管部门。
省测绘行政主管部门应当按照年度编制测绘成果目录，向社会公布。
日数余量 · 「六十日内」
-/
def check_21a7bf31c675_27 := remaining .day 60
theorem rule_21a7bf31c675_27 (used : Nat) :
    (∃ r : Int, check_21a7bf31c675_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_21a7bf31c675_27 .day 59, check_21a7bf31c675_27 .day 60, check_21a7bf31c675_27 .day 61, check_21a7bf31c675_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第三十七条　编制出版、公开展示、登载地图或者制作地图产品的单位必须将试制样图或者样品报省测绘行政主管部门批准，并在地图印刷或者地图产品制作后三十日内按照规定备案。不得编制出版、公开展示、登载或者制作、销售未经审核批准的地图及地图产品。
编制出版、公开展示、登载、插附地图或者制作地图产品的，应当载明省级以上测绘行政主管部门核发的地图审图号。
日数余量 · 「三十日内」
-/
def check_21a7bf31c675_37 := remaining .day 30
theorem rule_21a7bf31c675_37 (used : Nat) :
    (∃ r : Int, check_21a7bf31c675_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_21a7bf31c675_37 .day 29, check_21a7bf31c675_37 .day 30, check_21a7bf31c675_37 .day 31, check_21a7bf31c675_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第四十八条　违反本办法规定，有下列行为之一的，由测绘行政主管部门责令限期改正，给予警告；情节严重的，处以五百元以上五千元以下的罚款，造成损失的，依法承担赔偿责任：
（一）使用超过检定有效期限的测绘仪器设备的；
（二）承担省内测绘项目不按照规定向测绘行政主管部门交验测绘资质证书的；
（三）收取公共地理信息标注费的；
（四）使用测量标志前不办理使用登记手续的；
（五）不按照规定上报测绘统计资料或者上报资料不属实的。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_21a7bf31c675_48 := inBand 50000 500000
theorem rule_21a7bf31c675_48 (fen : Nat) :
    check_21a7bf31c675_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_21a7bf31c675_48 49999, check_21a7bf31c675_48 50000, check_21a7bf31c675_48 500000, check_21a7bf31c675_48 500001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第四十九条　测绘行政主管部门工作人员违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）不按照规定依法履行审批手续的；
（二）未定期向社会公布测绘成果目录或者测绘单位的测绘成果质量等信息的；
（三）限制具备测绘资质的单位从事与其资质等级相适应的测绘活动的；
（四）其他应当给予行政处分的行为。
任一情形 · 「测绘行政主管部门工作人员违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_21a7bf31c675_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21a7bf31c675_49 (x1 x2 x3 x4 : Bool) :
    check_21a7bf31c675_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21a7bf31c675_49, and_assoc]
example : (check_21a7bf31c675_49 false false false false, check_21a7bf31c675_49 false false false true, check_21a7bf31c675_49 true false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文
第二十四条　有下列情形之一的，由县级以上人民政府卫生健康主管部门会同红十字会给予表彰奖励：
（一）个人无偿献血累计三千毫升以上的；
（二）单位动员和组织献血，事迹突出的；
（三）为抢救危重病人主动献血，表现突出的；
（四）献血、采血、供血或者用血管理成效显著的；
（五）在献血的社会公益性宣传中成绩显著的；
（六）为献血事业捐赠资金、物资、设备做出突出贡献的。
任一情形 · 「有下列情形之一的，由县级以上人民政府卫生健康主管部门会同红十字会给予表彰奖励：」
-/
def check_cb302f924219_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cb302f924219_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cb302f924219_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cb302f924219_24, and_assoc]
example : (check_cb302f924219_24 false false false false false false, check_cb302f924219_24 false false false false false true, check_cb302f924219_24 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文
第二十四条　本办法自2019年10月1日起施行。
施行日 · 「本办法自2019年10月1日起施行。」
-/
def check_47495c5b81e5_24 := reached 20191001
theorem rule_47495c5b81e5_24 (d : Nat) (h : check_47495c5b81e5_24 d) (later : Nat) (le : d ≤ later) :
    check_47495c5b81e5_24 later := reached_later h le
example : ¬ check_47495c5b81e5_24 20190930 ∧ check_47495c5b81e5_24 20191001 := by
  unfold check_47495c5b81e5_24 reached
  decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文
第四十八条　使用国家和本省明令淘汰的用能设备或者生产工艺的，由节能主管部门或者省节能监察机构责令停止使用，没收明令淘汰的用能设备；情节严重的，由节能主管部门或者省节能监察机构提出意见，报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。
转让或者租借国家和本省明令淘汰的用能设备、生产工艺给他人使用的，由节能主管部门或者省节能监察机构没收违法所得，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c7cf16e358ea_48 := inBand 1000000 5000000
theorem rule_c7cf16e358ea_48 (fen : Nat) :
    check_c7cf16e358ea_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c7cf16e358ea_48 999999, check_c7cf16e358ea_48 1000000, check_c7cf16e358ea_48 5000000, check_c7cf16e358ea_48 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文
第五十一条　重点用能单位能源管理负责人未经专业节能培训合格的，主要耗能设备操作岗位工作人员未经节能岗位培训的，由省节能主管部门或者省节能监察机构责令改正；拒不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_c7cf16e358ea_51 := inBand 100000 300000
theorem rule_c7cf16e358ea_51 (fen : Nat) :
    check_c7cf16e358ea_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c7cf16e358ea_51 99999, check_c7cf16e358ea_51 100000, check_c7cf16e358ea_51 300000, check_c7cf16e358ea_51 300001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文
第五十二条　阻碍或者拒绝接受节能监督检查，拒不说明情况，拒不提供相关材料的，由节能主管部门或者省节能监察机构予以警告，责令改正；拒不改正的，处以五千元以上一万元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c7cf16e358ea_52 := inBand 500000 1000000
theorem rule_c7cf16e358ea_52 (fen : Nat) :
    check_c7cf16e358ea_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c7cf16e358ea_52 499999, check_c7cf16e358ea_52 500000, check_c7cf16e358ea_52 1000000, check_c7cf16e358ea_52 1000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第五十一条　有下列情形之一，当事人可以直接向保险公司报告和申请定损，保险公司应当依照法律法规的规定和合同约定及时向被保险人赔偿保险金：
（一）当事人依法自行协商处理未造成人身伤亡的交通事故；
（二）仅造成自身车辆损失的单方交通事故。
任一情形 · 「有下列情形之一，当事人可以直接向保险公司报告和申请定损，保险公司应当依照法律法规的规定和合同约定及时向被保险人赔偿保险金：」
-/
def check_066e86fbdc3a_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_066e86fbdc3a_51 (x1 x2 : Bool) :
    check_066e86fbdc3a_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_066e86fbdc3a_51]
example : (check_066e86fbdc3a_51 false false, check_066e86fbdc3a_51 false true, check_066e86fbdc3a_51 true false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第六十六条　非机动车驾驶人违反道路交通安全法律、法规和本办法关于道路通行规定的，处以警告或者五元以上三十元以下罚款。
罚款区间 · 「五元以上三十元以下罚款」
-/
def check_066e86fbdc3a_66 := inBand 500 3000
theorem rule_066e86fbdc3a_66 (fen : Nat) :
    check_066e86fbdc3a_66 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (check_066e86fbdc3a_66 499, check_066e86fbdc3a_66 500, check_066e86fbdc3a_66 3000, check_066e86fbdc3a_66 3001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第六十七条　机动车驾驶人违反道路交通安全法律、法规和本办法关于道路通行规定的，处以警告或者二十元以上二百元以下罚款。道路交通安全法律、法规和本办法另有规定的，依照规定处罚。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_066e86fbdc3a_67 := inBand 2000 20000
theorem rule_066e86fbdc3a_67 (fen : Nat) :
    check_066e86fbdc3a_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_066e86fbdc3a_67 1999, check_066e86fbdc3a_67 2000, check_066e86fbdc3a_67 20000, check_066e86fbdc3a_67 20001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第六十八条　机动车驾驶人有下列行为之一的，处以二百元罚款：
（一）服用国家管制的精神药品、麻醉药品或者患有妨碍安全驾驶的疾病驾驶机动车的；
（二）下陡坡时熄火或者空档滑行的；
（三）在车道上逆向行驶的；
（四）运载危险物品未经批准的；
（五）经批准运载危险物品，不按规定的时间、路线、速度行驶或者未悬挂警示标志的；
（六）机动车在道路上发生故障或者事故后妨碍交通时，未按规定使用警示灯光、设置警告标志或者未将故障车辆转移到安全地带的；
（七）驾驶证载明的准驾车型与驾驶的机动车不符的；
（八）在高速公路上倒车、穿越中央分隔带掉头的；
（九）警车、消防车、救护车、工程救险车未执行紧急任务时，违反规定使用警报器和标志灯具的。
任一情形 · 「机动车驾驶人有下列行为之一的，处以二百元罚款：」
-/
def check_066e86fbdc3a_68 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_066e86fbdc3a_68 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_066e86fbdc3a_68 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_066e86fbdc3a_68, and_assoc]
example : (check_066e86fbdc3a_68 false false false false false false false false false, check_066e86fbdc3a_68 false false false false false false false false true, check_066e86fbdc3a_68 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第七十三条　交通警察有下列行为之一的，依法给予处分：
（一）为道路交通事故车辆指定修理厂、拖车单位的；
（二）机动车安全技术检验实行社会化的地方，要求机动车到指定的场所进行检验的；
（三）要求参加机动车驾驶证审验、换证的驾驶人和申领机动车驾驶证的人员到指定的机构进行健康检查的。
任一情形 · 「交通警察有下列行为之一的，依法给予处分：」
-/
def check_066e86fbdc3a_73 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_066e86fbdc3a_73 (x1 x2 x3 : Bool) :
    check_066e86fbdc3a_73 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_066e86fbdc3a_73, and_assoc]
example : (check_066e86fbdc3a_73 false false false, check_066e86fbdc3a_73 false false true, check_066e86fbdc3a_73 true false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文
第三十条　违反本办法规定，构成犯罪的，由司法机关依法追究刑事责任；尚不构成犯罪，有下列行为之一的，按照部门职责分工，分别由野生动物行政主管部门或者其授权的单位、工商行政管理部门依照下列规定处罚：
（一）非法捕杀国家一级、二级和省级重点保护的野生动物，情节轻微的，没收猎获物、猎捕工具和违法所得，吊销特许猎捕证，并处以相当于猎获物价值十倍以下的罚款；没有猎获物的，处1万元以下的罚款；
（二）非法运输、携带和收购、加工、经营重点保护野生动物或者其产品的，没收实物或者违法所得，可以并处相当于实物价值十倍以下的罚款；
（三）为非法捕杀、经营、运输、加工、走私野生动物及其产品提供工具或者加工、交易、贮存场所的，按其价值处以五倍以下的罚款；
（四）未经批准，在自然保护区、禁猎区、禁猎期猎捕或者使用禁用工具和方法猎捕野生动物，有猎获物的，处以相当于猎获物价值八倍以下的罚款；没有猎获物的，处以500元-2000元的罚款；
（五）超计划进行狩猎生产和收购野生动物及其产品的，没收超计划狩猎的野生动物及其产品，并处以没收实物价值五倍以下的罚款；
（六）生产、销售和制作含有濒危野生动物成份的产（制）品，以及设计、制作、发布该类产（制）品的广告，处以其产（制）品价值或者用于广告费用五倍以下的罚款；
（七）破坏野生动物生存、繁衍场所和保护设施的，责令其停止破坏行为，限期恢复原状，并处以恢复原状所需费用二至三倍的罚款；
（八）伪造、倒卖、转让、出租狩猎证、驯养繁殖许可证和准运证的，处以2000元-5000元的罚款，并吊销经营许可证或者营业执照；伪造、倒卖、转让、出租特许猎捕证、允许进出口证明书的，处以5000元-5万元的罚款；
（九）餐饮业经营者未经批准收购、销售野生动物及其产品，宰杀野生动物的，没收违法所得和野生动物及其产品，并处以1000元-1万元的罚款；情节严重的吊销营业执照；
（十）外国人未经批准在本省境内对重点保护的野生动物进行野外考察或者拍摄电影、录像的，没收其资料、标本，并处以5万元以下的罚款。
任一情形 · 「尚不构成犯罪，有下列行为之一的，按照部门职责分工，分别由野生动物行政主管部门或者其授权的单位、工商行政管理部门依照下列规定处罚：」
-/
def check_af9bf155eacf_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_af9bf155eacf_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_af9bf155eacf_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_af9bf155eacf_30, and_assoc]
example : (check_af9bf155eacf_30 false false false false false false false false false false, check_af9bf155eacf_30 false false false false false false false false false true, check_af9bf155eacf_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文
第十一条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂、破坏民族团结的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_50a0708a700a_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50a0708a700a_11 (x1 x2 x3 x4 : Bool) :
    check_50a0708a700a_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50a0708a700a_11, and_assoc]
example : (check_50a0708a700a_11 false false false false, check_50a0708a700a_11 false false false true, check_50a0708a700a_11 true false false false) =
    (false, true, true) := by decide

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文
第三十条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_64ca5f05315d_30 := reached 20211101
theorem rule_64ca5f05315d_30 (d : Nat) (h : check_64ca5f05315d_30 d) (later : Nat) (le : d ≤ later) :
    check_64ca5f05315d_30 later := reached_later h le
example : ¬ check_64ca5f05315d_30 20211031 ∧ check_64ca5f05315d_30 20211101 := by
  unfold check_64ca5f05315d_30 reached
  decide

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文
第四十九条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_640598eb8fb8_49 := reached 20250601
theorem rule_640598eb8fb8_49 (d : Nat) (h : check_640598eb8fb8_49 d) (later : Nat) (le : d ≤ later) :
    check_640598eb8fb8_49 later := reached_later h le
example : ¬ check_640598eb8fb8_49 20250531 ∧ check_640598eb8fb8_49 20250601 := by
  unfold check_640598eb8fb8_49 reached
  decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第十三条　建设工程发包单位不得有下列行为：
（一）迫使承包方以低于工程成本的价格竞标；
（二）任意压缩合理工期；
（三）拖欠、克扣工程款；
（四）迫使承包方垫资施工；
（五）法律、法规禁止的其他行为。
禁止行为 · 「建设工程发包单位不得有下列行为：」
-/
def check_37664d9b87a1_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_37664d9b87a1_13 (x1 x2 x3 x4 x5 : Bool) :
    check_37664d9b87a1_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_37664d9b87a1_13, and_assoc]
example : (check_37664d9b87a1_13 false false false false false, check_37664d9b87a1_13 false false false false true, check_37664d9b87a1_13 true false false false false) =
    (false, true, true) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第二十二条　中介服务单位不得有下列行为：
（一）超越资质等级和服务范围承揽业务；
（二）采取欺诈、贿赂等手段承揽业务；
（三）同时接受发包方和承包方对同一工程的委托；
（四）与一方串通损害另一方合法权益；
（五）未经委托方同意，擅自转让中介业务；
（六）出具虚假的报告或者数据；
（七）法律、法规禁止的其他行为。
禁止行为 · 「中介服务单位不得有下列行为：」
-/
def check_37664d9b87a1_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_37664d9b87a1_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_37664d9b87a1_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_37664d9b87a1_22, and_assoc]
example : (check_37664d9b87a1_22 false false false false false false false, check_37664d9b87a1_22 false false false false false false true, check_37664d9b87a1_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第二十六条　有形建筑市场的开办者不得有下列行为：
（一）从事工程项目招标代理活动；
（二）与招标代理机构有隶属关系或者经济利益关系；
（三）干涉招标投标活动；
（四）发布虚假信息；
（五）违反规定收取费用；
（六）泄漏招标投标当事人的商业秘密；
（七）法律、法规禁止的其他行为。
禁止行为 · 「有形建筑市场的开办者不得有下列行为：」
-/
def check_37664d9b87a1_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_37664d9b87a1_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_37664d9b87a1_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_37664d9b87a1_26, and_assoc]
example : (check_37664d9b87a1_26 false false false false false false false, check_37664d9b87a1_26 false false false false false false true, check_37664d9b87a1_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第三十六条　中介服务机构违反本条例第二十二条规定的，由县级以上人民政府建设行政管理部门责令改正，处以一万元以上三万元以下的罚款，对责任人处以一千元以上五千元以下的罚款；情节严重的，由发证机关注销单位资质证书或者个人资格证书。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_37664d9b87a1_36 := inBand 1000000 3000000
theorem rule_37664d9b87a1_36 (fen : Nat) :
    check_37664d9b87a1_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_37664d9b87a1_36 999999, check_37664d9b87a1_36 1000000, check_37664d9b87a1_36 3000000, check_37664d9b87a1_36 3000001) =
    (false, true, true, false) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第三十七条　有形建筑市场的开办者及其工作人员违反本条例第二十六条、第二十七条规定的，由建设行政管理部门责令改正，对有形建筑市场的开办者可处以一万元以上五万元以下的罚款；对责任人员可处以五百元以上五千元以下的罚款；给当事人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_37664d9b87a1_37 := inBand 1000000 5000000
theorem rule_37664d9b87a1_37 (fen : Nat) :
    check_37664d9b87a1_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_37664d9b87a1_37 999999, check_37664d9b87a1_37 1000000, check_37664d9b87a1_37 5000000, check_37664d9b87a1_37 5000001) =
    (false, true, true, false) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第四十五条　违反本条例规定，生产经营者未遵守限制商品过度包装的强制性标准的，由县级以上人民政府市场监督管理部门或者有关部门责令改正；拒不改正的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a8790f13aa39_45 := inBand 200000 2000000
theorem rule_a8790f13aa39_45 (fen : Nat) :
    check_a8790f13aa39_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a8790f13aa39_45 199999, check_a8790f13aa39_45 200000, check_a8790f13aa39_45 2000000, check_a8790f13aa39_45 2000001) =
    (false, true, true, false) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第四十七条　违反本条例规定，随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正，没收违法所得，对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a8790f13aa39_47 := inBand 5000000 50000000
theorem rule_a8790f13aa39_47 (fen : Nat) :
    check_a8790f13aa39_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a8790f13aa39_47 4999999, check_a8790f13aa39_47 5000000, check_a8790f13aa39_47 50000000, check_a8790f13aa39_47 50000001) =
    (false, true, true, false) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第四十八条　违反本条例规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应条件的单位进行无害化处理的，由县级以上人民政府环境卫生主管部门责令改正，没收违法所得，对单位处以十万元以上一百万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a8790f13aa39_48 := inBand 10000000 100000000
theorem rule_a8790f13aa39_48 (fen : Nat) :
    check_a8790f13aa39_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a8790f13aa39_48 9999999, check_a8790f13aa39_48 10000000, check_a8790f13aa39_48 100000000, check_a8790f13aa39_48 100000001) =
    (false, true, true, false) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第五十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_a8790f13aa39_50 := reached 20220101
theorem rule_a8790f13aa39_50 (d : Nat) (h : check_a8790f13aa39_50 d) (later : Nat) (le : d ≤ later) :
    check_a8790f13aa39_50 later := reached_later h le
example : ¬ check_a8790f13aa39_50 20211231 ∧ check_a8790f13aa39_50 20220101 := by
  unfold check_a8790f13aa39_50 reached
  decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文
第二十五条　违反本条例规定有下列行为之一的，由县级以上工商行政管理机关视情节轻重，分别予以处罚：
（一）未经登记，擅自发布户外广告的，没收违法所得，处以三万元以下的罚款，限期补办登记手续。逾期不补办登记手续的，责令停止发布。
（二）擅自更改登记的户外广告内容、地点、形式、规格、时间的，责令停止发布广告，限期改正，并处以五百元以上三千元以下的罚款；情节严重的，注销其户外广告登记证。
（三）不标明户外广告登记证号和发布者名称的，责令限期标明，逾期不标明的，处以一百元以上三百元以下的罚款。
（四）户外广告的批准设置使用期满未自行拆除或更换，或者需要办理延期使用手续而未办理的，责令限期补办手续；逾期不办理的，处以五百元以上三千元以下的罚款。
（五）户外广告媒体空置时，其所有人或者使用人不按规定代之以公益广告的，或者户外广告框架、支撑物和其他附属设施临时空置有碍观瞻，不予以装饰或者遮隐的，责令限期改正；逾期不改正的，处以二百元以上五百元以下的罚款。
（六）广告经营者和广告发布者发布的公益广告低于其发布广告总数的百分之三的，予以通报批评，责令限期改正；逾期仍不改正的，处以二百元以上五百元以下的罚款。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def check_0466b24a3275_25 := inBand 10000 30000
theorem rule_0466b24a3275_25 (fen : Nat) :
    check_0466b24a3275_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_0466b24a3275_25 9999, check_0466b24a3275_25 10000, check_0466b24a3275_25 30000, check_0466b24a3275_25 30001) =
    (false, true, true, false) := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文
第五十五条　违反本条例规定，旅游经营者强行出售联票、套票的，由文化和旅游主管部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6b7d01b36648_55 := inBand 200000 1000000
theorem rule_6b7d01b36648_55 (fen : Nat) :
    check_6b7d01b36648_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6b7d01b36648_55 199999, check_6b7d01b36648_55 200000, check_6b7d01b36648_55 1000000, check_6b7d01b36648_55 1000001) =
    (false, true, true, false) := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文
第五十六条　违反本条例规定，旅行社租用不具备相应资质的客运车辆、船舶的，由文化和旅游主管部门责令改正，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6b7d01b36648_56 := inBand 1000000 5000000
theorem rule_6b7d01b36648_56 (fen : Nat) :
    check_6b7d01b36648_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6b7d01b36648_56 999999, check_6b7d01b36648_56 1000000, check_6b7d01b36648_56 5000000, check_6b7d01b36648_56 5000001) =
    (false, true, true, false) := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文
第五十七条　违反本条例规定，旅游经营者未取得相关质量标准等级而使用其称谓和标识的，由文化和旅游主管部门责令限期改正；逾期不改正的，责令停业整顿，可以并处五千元以上两万元以下的罚款。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def check_6b7d01b36648_57 := inBand 500000 2000000
theorem rule_6b7d01b36648_57 (fen : Nat) :
    check_6b7d01b36648_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6b7d01b36648_57 499999, check_6b7d01b36648_57 500000, check_6b7d01b36648_57 2000000, check_6b7d01b36648_57 2000001) =
    (false, true, true, false) := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文
第五十七条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_d6fcc620bbf9_57 := reached 20250801
theorem rule_d6fcc620bbf9_57 (d : Nat) (h : check_d6fcc620bbf9_57 d) (later : Nat) (le : d ≤ later) :
    check_d6fcc620bbf9_57 later := reached_later h le
example : ¬ check_d6fcc620bbf9_57 20250731 ∧ check_d6fcc620bbf9_57 20250801 := by
  unfold check_d6fcc620bbf9_57 reached
  decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第十四条　有下列情形之一的，村民选举委员会不应将其列入选民名单：
（一）患有精神病或者智力残疾的村民，不能正确表达自己意志的；
（二）登记期间不在户籍所在村居住的村民，村民选举委员会告知后，在规定期限内未表示参加选举的；
（三）本人明确表示不参加选举的。
任一情形 · 「有下列情形之一的，村民选举委员会不应将其列入选民名单：」
-/
def check_a93a589f7836_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a93a589f7836_14 (x1 x2 x3 : Bool) :
    check_a93a589f7836_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a93a589f7836_14, and_assoc]
example : (check_a93a589f7836_14 false false false, check_a93a589f7836_14 false false true, check_a93a589f7836_14 true false false) =
    (false, true, true) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第十六条　村民选举委员会应当将选民名单在选举日的二十日前张榜公布。村民对选民名单有异议的，应当自公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
日数余量 · 「自公布之日起五日内」
-/
def check_a93a589f7836_16 := remaining .day 5
theorem rule_a93a589f7836_16 (used : Nat) :
    (∃ r : Int, check_a93a589f7836_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a93a589f7836_16 .day 4, check_a93a589f7836_16 .day 5, check_a93a589f7836_16 .day 6, check_a93a589f7836_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第三十条　当选人数少于应选名额时，不足名额另行选举。
另行选举的，按第一次投票未当选人得票多少为序确定候选人，实行差额选举。另行选举以得票多的当选，但所得票数不得少于已投选票总数的三分之一。
另行选举应当在选举日后的三十日内举行。
日数余量 · 「三十日内」
-/
def check_a93a589f7836_30 := remaining .day 30
theorem rule_a93a589f7836_30 (used : Nat) :
    (∃ r : Int, check_a93a589f7836_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a93a589f7836_30 .day 29, check_a93a589f7836_30 .day 30, check_a93a589f7836_30 .day 31, check_a93a589f7836_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第三十六条　村民委员会应当在新一届村民委员会产生之日移交印章，并于十日内，将村民委员会办公场所、办公设施和设备、集体财务账目、固定资产、工作档案、债权债务等移交完毕。工作移交由村民选举委员会主持，乡（镇）人民政府监督。
日数余量 · 「十日内」
-/
def check_a93a589f7836_36 := remaining .day 10
theorem rule_a93a589f7836_36 (used : Nat) :
    (∃ r : Int, check_a93a589f7836_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a93a589f7836_36 .day 9, check_a93a589f7836_36 .day 10, check_a93a589f7836_36 .day 11, check_a93a589f7836_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第四十三条　村民委员会成员在任职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）村民会议或者村民代表会议对其履行职责情况民主评议，连续两次被评议为不称职的。
村民委员会成员职务终止后，村民委员会应当在五日内向全体村民公告。
日数余量 · 「五日内」
-/
def check_a93a589f7836_43 := remaining .day 5
theorem rule_a93a589f7836_43 (used : Nat) :
    (∃ r : Int, check_a93a589f7836_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a93a589f7836_43 .day 4, check_a93a589f7836_43 .day 5, check_a93a589f7836_43 .day 6, check_a93a589f7836_43 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文
第四十二条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_bc22e5c01edd_42 := reached 20250201
theorem rule_bc22e5c01edd_42 (d : Nat) (h : check_bc22e5c01edd_42 d) (later : Nat) (le : d ≤ later) :
    check_bc22e5c01edd_42 later := reached_later h le
example : ¬ check_bc22e5c01edd_42 20250131 ∧ check_bc22e5c01edd_42 20250201 := by
  unfold check_bc22e5c01edd_42 reached
  decide

end LocalLaw.Supplement
