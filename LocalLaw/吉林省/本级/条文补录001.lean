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

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文
第十九条　违反本条例规定，有下列行为之一的单位和个人，由保护区管理局责令其改正，并视其情节处一百元以上五千元以下罚款：
（一）擅自移动或者破坏保护区界标的；
（二）未经批准进入保护区或者在保护区内不服从保护区管理局管理的；
（三）经批准在保护区的缓冲区内从事科学研究、教学实习和标本采集的单位和个人，不向保护区管理局提交活动成果副本的。
任一情形 · 「违反本条例规定，有下列行为之一的单位和个人，由保护区管理局责令其改正，并视其情节处一百元以上五千元以下罚款：」
-/
def check_812a4f9f750c_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_812a4f9f750c_19 (x1 x2 x3 : Bool) :
    check_812a4f9f750c_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_812a4f9f750c_19, and_assoc]
example : (check_812a4f9f750c_19 false false false, check_812a4f9f750c_19 false false true, check_812a4f9f750c_19 true false false) =
    (false, true, true) := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第三十二条　县级以上人民政府专利行政主管部门受理的专利侵权纠纷，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人；
（三）有明确的请求事项和具体事实、理由；
（四）属于该专利行政主管部门的受案范围和管辖范围；
（五）专利侵权纠纷未进入诉讼程序。
专利行政主管部门应当自收到请求书之日起五个工作日内，作出是否受理的决定并书面通知请求人。
对已驳回请求或者作出处理决定的专利侵权纠纷案件，同一请求人以相同的事实和理由再次对同一被请求人提出专利侵权纠纷处理请求的，专利行政主管部门不予受理。
工作日数余量 · 「自收到请求书之日起五个工作日内」
-/
def check_8ba98cc32898_32 := remaining .workday 5
theorem rule_8ba98cc32898_32 (used : Nat) :
    (∃ r : Int, check_8ba98cc32898_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8ba98cc32898_32 .workday 4, check_8ba98cc32898_32 .workday 5, check_8ba98cc32898_32 .workday 6, check_8ba98cc32898_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第四十四条　违反本条例规定，为明知是假冒专利提供制造、销售、运输、仓储、隐匿、展示等便利条件，由县级以上人民政府专利行政主管部门责令其停止违法行为，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8ba98cc32898_44 := inBand 500000 2000000
theorem rule_8ba98cc32898_44 (fen : Nat) :
    check_8ba98cc32898_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8ba98cc32898_44 499999, check_8ba98cc32898_44 500000, check_8ba98cc32898_44 2000000, check_8ba98cc32898_44 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第四十七条　违反本条例规定，专利中介服务机构及其工作人员出具虚假报告，与当事人串通牟取不正当利益的，由县级以上人民政府专利行政主管部门责令改正，处五千元以上二万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8ba98cc32898_47 := inBand 500000 2000000
theorem rule_8ba98cc32898_47 (fen : Nat) :
    check_8ba98cc32898_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8ba98cc32898_47 499999, check_8ba98cc32898_47 500000, check_8ba98cc32898_47 2000000, check_8ba98cc32898_47 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第五十一条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_8ba98cc32898_51 := reached 20180101
theorem rule_8ba98cc32898_51 (d : Nat) (h : check_8ba98cc32898_51 d) (later : Nat) (le : d ≤ later) :
    check_8ba98cc32898_51 later := reached_later h le
example : ¬ check_8ba98cc32898_51 20171231 ∧ check_8ba98cc32898_51 20180101 := by
  unfold check_8ba98cc32898_51 reached
  decide

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文
第八十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_445e192f3103_89 := reached 20220301
theorem rule_445e192f3103_89 (d : Nat) (h : check_445e192f3103_89 d) (later : Nat) (le : d ≤ later) :
    check_445e192f3103_89 later := reached_later h le
example : ¬ check_445e192f3103_89 20220228 ∧ check_445e192f3103_89 20220301 := by
  unfold check_445e192f3103_89 reached
  decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第二十二条　乡镇人民政府和街道办事处在行政检查时，应当优化行政检查事项和频次，禁止重复检查、多头检查；优先采用书面核查、信息共享、智慧监管等方式进行监管。
行政检查结束后，行政执法人员应当将检查结果当场告知被检查人。需要鉴定、检验、检测、检疫的，应当在收到鉴定、检验、检测、检疫结果之日起三个工作日内告知被检查人。被检查人对行政检查结果有异议的，可以依法向乡镇人民政府或者街道办事处申请复核。
工作日数余量 · 「三个工作日内」
-/
def check_d04c90d55be5_22 := remaining .workday 3
theorem rule_d04c90d55be5_22 (used : Nat) :
    (∃ r : Int, check_d04c90d55be5_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d04c90d55be5_22 .workday 2, check_d04c90d55be5_22 .workday 3, check_d04c90d55be5_22 .workday 4, check_d04c90d55be5_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第三十三条　乡镇人民政府和街道办事处在调查取证过程中，需要县级人民政府有关部门提供资料或者进行鉴定、检验、检测、检疫的，县级人民政府有关部门应当予以支持保障，并于七个工作日内出具书面意见；案情复杂需要延期的，应当以书面形式向乡镇人民政府和街道办事处说明理由并明确答复期限，鉴定、检验、检测、检疫所用时间不计入案件办理期限；县级人民政府有关部门需要乡镇人民政府和街道办事处补充资料的，应当于两个工作日内告知，补充资料所用时间不计入答复期限。
县级人民政府有关部门开展行政执法活动时，需要乡镇人民政府或者街道办事处在职责范围内协助开展相关行政执法工作的，乡镇人民政府和街道办事处应当予以配合。
工作日数余量 · 「七个工作日内」
-/
def check_d04c90d55be5_33 := remaining .workday 7
theorem rule_d04c90d55be5_33 (used : Nat) :
    (∃ r : Int, check_d04c90d55be5_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_d04c90d55be5_33 .workday 6, check_d04c90d55be5_33 .workday 7, check_d04c90d55be5_33 .workday 8, check_d04c90d55be5_33 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第五十三条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_d04c90d55be5_53 := reached 20260701
theorem rule_d04c90d55be5_53 (d : Nat) (h : check_d04c90d55be5_53 d) (later : Nat) (le : d ≤ later) :
    check_d04c90d55be5_53 later := reached_later h le
example : ¬ check_d04c90d55be5_53 20260630 ∧ check_d04c90d55be5_53 20260701 := by
  unfold check_d04c90d55be5_53 reached
  decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第二十四条　经营性人力资源服务机构申请人力资源服务行政许可，应当符合下列条件：
（一）依法取得营业执照；
（二）有章程和管理制度；
（三）具备开展业务必要的固定场所、设施和一定数量具备相应职业资格的专职工作人员；
（四）法律、法规规定的其他条件。
经营性人力资源服务机构申请从事职业中介活动的，可以自愿选择按照一般程序或采用告知承诺制方式办理许可事项。按照一般程序办理许可事项的，县级以上人民政府人力资源社会保障部门应当自收到申请之日起二十日内依法作出行政许可决定；采用告知承诺制方式的，应当当场作出行政许可决定。符合条件的，颁发人力资源服务许可证；不符合条件的，作出不予批准的书面决定并说明理由。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_e3d8dc5376ba_24 := remaining .day 20
theorem rule_e3d8dc5376ba_24 (used : Nat) :
    (∃ r : Int, check_e3d8dc5376ba_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e3d8dc5376ba_24 .day 19, check_e3d8dc5376ba_24 .day 20, check_e3d8dc5376ba_24 .day 21, check_e3d8dc5376ba_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第三十四条　用人单位招聘人员，不得有下列行为：
（一）提供虚假招聘信息，发布虚假招聘广告；
（二）以招聘为名牟取不正当利益或者进行其他违法活动；
（三）招用未满法定年龄或者无合法身份证件等法律、行政法规规定不得招用的人员；
（四）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（五）扣押求职者的身份证、学历证或者职业资格证等证件；
（六）泄露或者违法使用求职者个人信息；
（七）其他违反法律、法规规定的行为。
禁止行为 · 「用人单位招聘人员，不得有下列行为：」
-/
def check_e3d8dc5376ba_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e3d8dc5376ba_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e3d8dc5376ba_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e3d8dc5376ba_34, and_assoc]
example : (check_e3d8dc5376ba_34 false false false false false false false, check_e3d8dc5376ba_34 false false false false false false true, check_e3d8dc5376ba_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第三十七条　人力资源服务机构接受用人单位委托招聘人员或者开展其他人力资源服务，不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法身份证件的求职者提供职业介绍服务；
（三）为无合法证照的用人单位提供人员招聘服务；
（四）要求求职者提供担保或者扣押求职者的身份证、学历证、职业资格证等证件；
（五）以担保或者其他名义向求职者收取或者变相收取风险金、保证金、抵押金等财物；
（六）未经求职者书面同意，将求职者的个人信息、智力成果向第三方披露或者做其他商业性使用；
（七）介绍求职者从事法律、法规禁止从事的职业；
（八）以虚假承诺或者威胁、引诱等方式进行人力资源服务活动；
（九）以人力资源服务为名牟取不正当利益；
（十）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构接受用人单位委托招聘人员或者开展其他人力资源服务，不得有下列行为：」
-/
def check_e3d8dc5376ba_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e3d8dc5376ba_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e3d8dc5376ba_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e3d8dc5376ba_37, and_assoc]
example : (check_e3d8dc5376ba_37 false false false false false false false false false false, check_e3d8dc5376ba_37 false false false false false false false false false true, check_e3d8dc5376ba_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第三十八条　人力资源服务机构举办现场招聘会，应当制定组织实施办法、应急预案和安全保卫工作方案，核实参加招聘会的招聘单位及其招聘简章的真实性、合法性，于举办前及时向社会公布招聘会信息，并对招聘中的各项活动进行管理。
人力资源服务机构应当自招聘会结束后五个工作日内，向举办地人力资源社会保障部门书面报告招聘会举办情况。
举办大型现场招聘会，应当符合《大型群众性活动安全管理条例》等法律、法规的规定。
工作日数余量 · 「五个工作日内」
-/
def check_e3d8dc5376ba_38 := remaining .workday 5
theorem rule_e3d8dc5376ba_38 (used : Nat) :
    (∃ r : Int, check_e3d8dc5376ba_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e3d8dc5376ba_38 .workday 4, check_e3d8dc5376ba_38 .workday 5, check_e3d8dc5376ba_38 .workday 6, check_e3d8dc5376ba_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第四十八条　违反本条例第二十三条规定，未经许可擅自从事职业中介活动的，由人力资源社会保障部门依法予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e3d8dc5376ba_48 := inBand 1000000 5000000
theorem rule_e3d8dc5376ba_48 (fen : Nat) :
    check_e3d8dc5376ba_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e3d8dc5376ba_48 999999, check_e3d8dc5376ba_48 1000000, check_e3d8dc5376ba_48 5000000, check_e3d8dc5376ba_48 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第十六条　禁止在人参种植过程中实施下列行为：
（一）违反规定使用禁用、限用的农药、肥料、农膜等农业投入品；
（二）利用和使用农药残留或者重金属超标的土壤和种苗；
（三）使用不符合规定标准的灌溉用水；
（四）使用不符合规定的垃圾作为肥料；
（五）其他危害人参质量安全的种植行为。
禁止行为 · 「禁止在人参种植过程中实施下列行为：」
-/
def check_2e4d9cf7473b_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2e4d9cf7473b_16 (x1 x2 x3 x4 x5 : Bool) :
    check_2e4d9cf7473b_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2e4d9cf7473b_16, and_assoc]
example : (check_2e4d9cf7473b_16 false false false false false, check_2e4d9cf7473b_16 false false false false true, check_2e4d9cf7473b_16 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第二十二条　禁止在人参加工和经营过程中实施下列行为：
（一）加工和经营含有国家禁止使用的农药或者其他化学物质的人参及其产品；
（二）加工和经营农药残留、重金属以及其他危害人体健康物质的含量超过相关质量安全标准限量的人参及其产品；
（三）使用有毒有害物质加工；
（四）使用的保鲜剂、防腐剂、添加剂或者其他制剂不符合国家有关标准和技术规范；
（五）经营变质或者超过保质期的人参及其产品；
（六）经营被有毒有害包装材料、容器、运输工具等污染的人参及其产品；
（七）加工和经营其他不符合相关质量安全标准的人参及其产品。
禁止行为 · 「禁止在人参加工和经营过程中实施下列行为：」
-/
def check_2e4d9cf7473b_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e4d9cf7473b_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e4d9cf7473b_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e4d9cf7473b_22, and_assoc]
example : (check_2e4d9cf7473b_22 false false false false false false false, check_2e4d9cf7473b_22 false false false false false false true, check_2e4d9cf7473b_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第四十七条　违反本条例第十五条规定，人参种植企业、农民专业合作社、从事人参种植的农业社会化服务组织有下列情形之一的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款：
（一）未建立人参生产记录的；
（二）未按照规定内容填写人参生产记录的；
（三）未按照规定期限保留人参生产记录的；
（四）伪造、变造人参生产记录的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2e4d9cf7473b_47 := inBand 200000 2000000
theorem rule_2e4d9cf7473b_47 (fen : Nat) :
    check_2e4d9cf7473b_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2e4d9cf7473b_47 199999, check_2e4d9cf7473b_47 200000, check_2e4d9cf7473b_47 2000000, check_2e4d9cf7473b_47 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十条　违反本条例第二十六条规定，人参及其产品集中交易市场的开办者或者主办者，未履行查验、检查或者报告等义务的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，并处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_2e4d9cf7473b_50 := inBand 5000000 20000000
theorem rule_2e4d9cf7473b_50 (fen : Nat) :
    check_2e4d9cf7473b_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2e4d9cf7473b_50 4999999, check_2e4d9cf7473b_50 5000000, check_2e4d9cf7473b_50 20000000, check_2e4d9cf7473b_50 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十二条　违反本条例第二十八条规定，加工和经营假冒人参及其产品的，由县级以上人民政府市场监督管理部门没收违法所得和违法加工经营的人参及其产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法加工经营的人参及其产品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2e4d9cf7473b_52 := inBand 5000000 10000000
theorem rule_2e4d9cf7473b_52 (fen : Nat) :
    check_2e4d9cf7473b_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2e4d9cf7473b_52 4999999, check_2e4d9cf7473b_52 5000000, check_2e4d9cf7473b_52 10000000, check_2e4d9cf7473b_52 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十三条　违反本条例第二十八条规定，加工和经营劣质人参及其产品的，由县级以上人民政府市场监督管理部门没收违法所得和违法加工经营的人参及其产品，并可以没收用于违法加工经营的工具、设备、原料等物品，违法加工经营的人参及其产品货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2e4d9cf7473b_53 := inBand 500000 5000000
theorem rule_2e4d9cf7473b_53 (fen : Nat) :
    check_2e4d9cf7473b_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2e4d9cf7473b_53 499999, check_2e4d9cf7473b_53 500000, check_2e4d9cf7473b_53 5000000, check_2e4d9cf7473b_53 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十六条　人参检验检测机构伪造检验检测结果或者出具虚假鉴定证明的，由有关部门责令改正，没收违法所得，并处五万元以上十万元以下罚款，依法对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；情节严重的，依法撤销其检验检测资质资格；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2e4d9cf7473b_56 := inBand 5000000 10000000
theorem rule_2e4d9cf7473b_56 (fen : Nat) :
    check_2e4d9cf7473b_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2e4d9cf7473b_56 4999999, check_2e4d9cf7473b_56 5000000, check_2e4d9cf7473b_56 10000000, check_2e4d9cf7473b_56 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第六十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2e4d9cf7473b_61 := reached 20260101
theorem rule_2e4d9cf7473b_61 (d : Nat) (h : check_2e4d9cf7473b_61 d) (later : Nat) (le : d ≤ later) :
    check_2e4d9cf7473b_61 later := reached_later h le
example : ¬ check_2e4d9cf7473b_61 20251231 ∧ check_2e4d9cf7473b_61 20260101 := by
  unfold check_2e4d9cf7473b_61 reached
  decide

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文
第五十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_50c38a60dc92_55 := reached 20240301
theorem rule_50c38a60dc92_55 (d : Nat) (h : check_50c38a60dc92_55 d) (later : Nat) (le : d ≤ later) :
    check_50c38a60dc92_55 later := reached_later h le
example : ¬ check_50c38a60dc92_55 20240229 ∧ check_50c38a60dc92_55 20240301 := by
  unfold check_50c38a60dc92_55 reached
  decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第十条　企业方协商代表由企业法定代表人确定。
职工方协商代表由企业工会提名，并经职工代表大会或者职工大会通过，也可以由本企业工会组织职工民主推举产生。
未建立工会的企业，职工方协商代表由上一级工会指导企业职工民主推举，并经半数以上职工同意产生。
协商代表产生后三日内应在本企业予以公示。
日数余量 · 「三日内」
-/
def check_044effc70ce4_10 := remaining .day 3
theorem rule_044effc70ce4_10 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_044effc70ce4_10 .day 2, check_044effc70ce4_10 .day 3, check_044effc70ce4_10 .day 4, check_044effc70ce4_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第二十二条　企业方与职工方均有权提出工资集体协商要求。提出方应当向对方发出协商要约书，明确协商的时间、地点、内容、协商代表人数等。对方应当在收到要约书之日起二十日内予以书面答复，同意协商的应当在答复后十日内进行协商。
企业工会可以代表职工方向企业发出要约，企业尚未建立工会的，上一级工会可以指导职工推举的代表提出工资集体协商要约。
日数余量 · 「二十日内」
-/
def check_044effc70ce4_22 := remaining .day 20
theorem rule_044effc70ce4_22 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_044effc70ce4_22 .day 19, check_044effc70ce4_22 .day 20, check_044effc70ce4_22 .day 21, check_044effc70ce4_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第二十五条　工资集体协商期限为被要约方收到协商要约书之日起六十日内。
工资集体协商期间因不可抗力导致协商无法继续进行的，协商可以中止，待不可抗力情形消除后继续协商,中止期间不计入工资集体协商期限。
日数余量 · 「六十日内」
-/
def check_044effc70ce4_25 := remaining .day 60
theorem rule_044effc70ce4_25 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_044effc70ce4_25 .day 59, check_044effc70ce4_25 .day 60, check_044effc70ce4_25 .day 61, check_044effc70ce4_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第二十六条　工资集体协商自首次会议之日起三十日内未达成一致意见的，协商双方均可申请属地同级人力资源和社会保障行政部门协调处理。人力资源和社会保障行政部门应当自接到申请之日起五日内，协调处理或者组织同级总工会、企业代表组织共同协调处理。
日数余量 · 「自首次会议之日起三十日内」
-/
def check_044effc70ce4_26 := remaining .day 30
theorem rule_044effc70ce4_26 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_044effc70ce4_26 .day 29, check_044effc70ce4_26 .day 30, check_044effc70ce4_26 .day 31, check_044effc70ce4_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第三十二条　人力资源和社会保障行政部门应当在企业报送工资集体合同之日起十五日内进行审查，并出具书面审查意见。
日数余量 · 「十五日内」
-/
def check_044effc70ce4_32 := remaining .day 15
theorem rule_044effc70ce4_32 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_044effc70ce4_32 .day 14, check_044effc70ce4_32 .day 15, check_044effc70ce4_32 .day 16, check_044effc70ce4_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第三十三条　经审查未提出异议的，自收到书面审查意见之日起，工资集体合同生效；对提出异议的，协商双方应当对提出异议的内容及时协商和修改，并于三十日内重新报送人力资源和社会保障行政部门审查，待重新审查通过后生效。
日数余量 · 「三十日内」
-/
def check_044effc70ce4_33 := remaining .day 30
theorem rule_044effc70ce4_33 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_044effc70ce4_33 .day 29, check_044effc70ce4_33 .day 30, check_044effc70ce4_33 .day 31, check_044effc70ce4_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第三十五条　在工资集体合同有效期内，有下列情形之一的，可以变更或解除工资集体合同：
（一）企业和职工双方协商一致的；
（二）工资集体合同约定的变更或解除条件出现的；
（三）订立工资集体合同所依据的客观情况发生重大变化，致使工资集体合同无法履行的；
（四）因不可抗力致使工资集体合同无法履行或者部分无法履行的；
（五）依法可以变更或解除的其他情形。
任一情形 · 「在工资集体合同有效期内，有下列情形之一的，可以变更或解除工资集体合同：」
-/
def check_044effc70ce4_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_044effc70ce4_35 (x1 x2 x3 x4 x5 : Bool) :
    check_044effc70ce4_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_044effc70ce4_35, and_assoc]
example : (check_044effc70ce4_35 false false false false false, check_044effc70ce4_35 false false false false true, check_044effc70ce4_35 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第三十七条　变更工资集体合同的，按照本条例规定的工资集体合同签订程序办理，并报送人力资源和社会保障行政部门审查。
解除工资集体合同的，企业应当自解除工资集体合同之日起十日内报送原审查部门备案。
日数余量 · 「自解除工资集体合同之日起十日内」
-/
def check_044effc70ce4_37 := remaining .day 10
theorem rule_044effc70ce4_37 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_044effc70ce4_37 .day 9, check_044effc70ce4_37 .day 10, check_044effc70ce4_37 .day 11, check_044effc70ce4_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第四十六条　开展区域性、行业性工资集体协商形成的工资集体合同草案，应当提交区域、行业职工代表（联合）大会审议通过。
尚未建立区域性、行业性职工代表（联合）大会制度的，应当分别经各成员企业半数以上职工通过。通过的工资集体合同由双方首席代表签字。
开展区域性、行业性工资集体协商的，区域、行业企业代表组织应当自工资集体合同生效之日起十日内向成员企业的全体职工公布。
基层工会联合会或者行业工会应当将生效的工资集体合同报上一级工会备案。
开展区域性、行业性工资集体协商，未建立区域、行业职工代表大会的，企业方和职工方的首席代表应当以适当的方式每年至少向全体成员企业和职工报告一次工资集体合同的履行情况。
日数余量 · 「自工资集体合同生效之日起十日内」
-/
def check_044effc70ce4_46 := remaining .day 10
theorem rule_044effc70ce4_46 (used : Nat) :
    (∃ r : Int, check_044effc70ce4_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_044effc70ce4_46 .day 9, check_044effc70ce4_46 .day 10, check_044effc70ce4_46 .day 11, check_044effc70ce4_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第四十九条　企业违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令改正，拒不改正的，予以通报批评：
（一）职工方发出协商要约后，不在规定期限内答复或无正当理由不应约的；
（二）不提供与工资集体协商有关信息资料或者提供虚假信息资料的；
（三）不向协商代表提供开展工资集体协商所必需的工作条件和工作时间的；
（四）企业确定和调整工资或者劳动定额标准等事项未与职工方进行平等协商的；
（五）未按法定程序开展工资集体协商的；
（六）未按约定履行工资集体合同的。
任一情形 · 「企业违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令改正，拒不改正的，予以通报批评：」
-/
def check_044effc70ce4_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_044effc70ce4_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_044effc70ce4_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_044effc70ce4_49, and_assoc]
example : (check_044effc70ce4_49 false false false false false false, check_044effc70ce4_49 false false false false false true, check_044effc70ce4_49 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第五十五条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_044effc70ce4_55 := reached 20180301
theorem rule_044effc70ce4_55 (d : Nat) (h : check_044effc70ce4_55 d) (later : Nat) (le : d ≤ later) :
    check_044effc70ce4_55 later := reached_later h le
example : ¬ check_044effc70ce4_55 20180228 ∧ check_044effc70ce4_55 20180301 := by
  unfold check_044effc70ce4_55 reached
  decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文
第八十二条　本省全面实施行政检查备案制度。开展行政检查前，应当将实施检查主体、人员、内容等信息在行政检查执法备案智能管理系统报备并主动向经营主体亮码进行核验；检查结束后，应当如实填报检查结果，并将检查结果及时告知经营主体。
实施行政检查应当编制年度行政检查计划，报本级司法行政部门审核，并向社会公开。多个部门对同一经营主体提出行政检查计划的，由审核部门协调，明确由一个部门牵头实施联合检查。
对食品药品安全、安全生产、公共安全、环境保护、劳动保障等直接涉及公众生命财产安全事项的随机检查，以及国务院、省人民政府临时部署的行政检查，应当在检查结束后二十日内，将检查依据、理由和检查情况报本级司法行政部门备案。
日数余量 · 「二十日内」
-/
def check_f3f86511181f_82 := remaining .day 20
theorem rule_f3f86511181f_82 (used : Nat) :
    (∃ r : Int, check_f3f86511181f_82 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f3f86511181f_82 .day 19, check_f3f86511181f_82 .day 20, check_f3f86511181f_82 .day 21, check_f3f86511181f_82 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文
第九十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f3f86511181f_98 := reached 20260101
theorem rule_f3f86511181f_98 (d : Nat) (h : check_f3f86511181f_98 d) (later : Nat) (le : d ≤ later) :
    check_f3f86511181f_98 later := reached_later h le
example : ¬ check_f3f86511181f_98 20251231 ∧ check_f3f86511181f_98 20260101 := by
  unfold check_f3f86511181f_98 reached
  decide

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文
第六十条　本条例自2018年4月1日起施行。
施行日 · 「本条例自2018年4月1日起施行。」
-/
def check_29f2b5dcb97a_60 := reached 20180401
theorem rule_29f2b5dcb97a_60 (d : Nat) (h : check_29f2b5dcb97a_60 d) (later : Nat) (le : d ≤ later) :
    check_29f2b5dcb97a_60 later := reached_later h le
example : ¬ check_29f2b5dcb97a_60 20180331 ∧ check_29f2b5dcb97a_60 20180401 := by
  unfold check_29f2b5dcb97a_60 reached
  decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第五十条　科技成果完成单位应当按照规定或者约定时间给予科技成果转化奖励和报酬。
未确定奖励和报酬支付时间的，以转让、许可等方式实施转化的，应当在到账之日起六十日内支付；以作价投资方式实施转化的，应当在股权登记或者变更时完成；以自行实施或者与他人合作的方式实施转化的，应当在取得收益的次年四月底之前支付。法律、法规另有规定的，从其规定。
前款规定的获取奖励和报酬的情况，应当在本单位公示。公示时间不得少于十五日。
日数余量 · 「六十日内」
-/
def check_4624ad00a18e_50 := remaining .day 60
theorem rule_4624ad00a18e_50 (used : Nat) :
    (∃ r : Int, check_4624ad00a18e_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4624ad00a18e_50 .day 59, check_4624ad00a18e_50 .day 60, check_4624ad00a18e_50 .day 61, check_4624ad00a18e_50 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第五十二条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和称号、诈骗钱财、非法牟利的，由政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，收回奖牌、证书和奖金，并记入科研诚信严重失信行为数据库；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；按照违法所得一倍以上三倍以下计算低于二万元或者没有违法所得的，处二万元以上十万元以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_4624ad00a18e_52 := inBand 2000000 10000000
theorem rule_4624ad00a18e_52 (fen : Nat) :
    check_4624ad00a18e_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4624ad00a18e_52 1999999, check_4624ad00a18e_52 2000000, check_4624ad00a18e_52 10000000, check_4624ad00a18e_52 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第五十三条　违反本条例规定，科技成果转化服务机构及其从业人员故意提供虚假的信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由政府有关部门依照管理职责责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；按照违法所得一倍以上三倍以下计算低于五万元或者没有违法所得的，处五万元以上十万元以下的罚款；情节严重的，由市场监督管理部门依法吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例规定，科技成果转化服务机构及其从业人员泄露国家秘密或者当事人的商业秘密的，依照有关法律、行政法规的规定承担相应的法律责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4624ad00a18e_53 := inBand 5000000 10000000
theorem rule_4624ad00a18e_53 (fen : Nat) :
    check_4624ad00a18e_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4624ad00a18e_53 4999999, check_4624ad00a18e_53 5000000, check_4624ad00a18e_53 10000000, check_4624ad00a18e_53 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第五十七条　本条例自2023年5月4日起施行。
施行日 · 「本条例自2023年5月4日起施行。」
-/
def check_4624ad00a18e_57 := reached 20230504
theorem rule_4624ad00a18e_57 (d : Nat) (h : check_4624ad00a18e_57 d) (later : Nat) (le : d ≤ later) :
    check_4624ad00a18e_57 later := reached_later h le
example : ¬ check_4624ad00a18e_57 20230503 ∧ check_4624ad00a18e_57 20230504 := by
  unfold check_4624ad00a18e_57 reached
  decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第六条　保健用品生产企业应当符合吉林省保健用品生产企业卫生规范，具备下列条件：
（一）具有符合保健用品生产要求的场所、设备设施和卫生环境；
（二）具有符合要求的专业技术人员；
（三）具有健全的卫生管理制度和质量保证体系。
保健用品生产企业应当向省人民政府卫生主管部门申请生产现场核查。省人民政府卫生主管部门收到申请后，应当在十五日内会同生产企业所在地设区的市级人民政府卫生主管部门，对生产企业的生产环境、生产条件、设备以及质量保证体系等进行现场核查，出具现场核查意见。
生产场地变更的应当重新申请生产现场核查。
日数余量 · 「十五日内」
-/
def check_ab354f853351_6 := remaining .day 15
theorem rule_ab354f853351_6 (used : Nat) :
    (∃ r : Int, check_ab354f853351_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ab354f853351_6 .day 14, check_ab354f853351_6 .day 15, check_ab354f853351_6 .day 16, check_ab354f853351_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第八条　省人民政府卫生主管部门收到申请后，应当在五日内决定是否受理；决定受理的，应当在十五日内组织召开评审委员会会议进行评审。对符合条件的，予以批准，并颁发批准证书；不予批准的，应当向申请人书面说明理由。
日数余量 · 「十五日内」
-/
def check_ab354f853351_8 := remaining .day 15
theorem rule_ab354f853351_8 (used : Nat) :
    (∃ r : Int, check_ab354f853351_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ab354f853351_8 .day 14, check_ab354f853351_8 .day 15, check_ab354f853351_8 .day 16, check_ab354f853351_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十四条　违反本条例规定，未取得保健用品批准证书，擅自生产保健用品的，由县级以上人民政府卫生主管部门责令停止生产，没收违法生产的产品和违法所得，并处十万元以上十五万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_ab354f853351_34 := inBand 10000000 15000000
theorem rule_ab354f853351_34 (fen : Nat) :
    check_ab354f853351_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_ab354f853351_34 9999999, check_ab354f853351_34 10000000, check_ab354f853351_34 15000000, check_ab354f853351_34 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十五条　违反本条例规定，保健用品生产企业有下列行为之一的，由县级以上人民政府卫生主管部门责令停止生产，没收违法生产的产品和违法所得，并处五万元以上十万元以下罚款；情节严重的，吊销保健用品批准证书：
（一）弄虚作假或者以其他不正当手段取得保健用品批准证书的；
（二）涂改、倒卖、出租、出借或者转让保健用品批准证书的；
（三）擅自改变产品名称、配方、生产工艺、质量标准、生产场地、包装、标签和说明书以及批准证书载明的其他内容的；
（四）将未经检验的保健用品原料或者检验不合格的原料投入生产的；
（五）将未经检验或者检验不合格的保健用品出售的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_ab354f853351_35 := inBand 5000000 10000000
theorem rule_ab354f853351_35 (fen : Nat) :
    check_ab354f853351_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ab354f853351_35 4999999, check_ab354f853351_35 5000000, check_ab354f853351_35 10000000, check_ab354f853351_35 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十六条　违反本条例规定，保健用品生产企业未按照保健用品生产卫生规范组织生产，由县级以上人民政府卫生主管部门责令限期改正；逾期不改正的，责令停产整顿，并处一万元以上二万元以下罚款；情节严重的，吊销保健用品批准证书。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_ab354f853351_36 := inBand 1000000 2000000
theorem rule_ab354f853351_36 (fen : Nat) :
    check_ab354f853351_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_ab354f853351_36 999999, check_ab354f853351_36 1000000, check_ab354f853351_36 2000000, check_ab354f853351_36 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十七条　违反本条例规定，保健用品生产企业未建立生产、检验和销售记录并按照规定保存的，由县级以上人民政府卫生主管部门责令限期改正；逾期不改正的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_ab354f853351_37 := inBand 1000000 2000000
theorem rule_ab354f853351_37 (fen : Nat) :
    check_ab354f853351_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_ab354f853351_37 999999, check_ab354f853351_37 1000000, check_ab354f853351_37 2000000, check_ab354f853351_37 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十八条　违反本条例规定，保健用品生产企业或者销售者利用广告对保健用品作虚假宣传或者涉及预防、治疗疾病内容的，由县级以上人民政府市场监督管理部门依法进行处理。
以健康讲座、免费试用、体检、培训等为由欺骗或者误导消费者的，由县级以上人民政府卫生主管部门没收违法所得，并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_ab354f853351_38 := inBand 1000000 2000000
theorem rule_ab354f853351_38 (fen : Nat) :
    check_ab354f853351_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_ab354f853351_38 999999, check_ab354f853351_38 1000000, check_ab354f853351_38 2000000, check_ab354f853351_38 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第四十条　违反本条例规定，保健用品销售者有下列行为之一的，由县级以上人民政府卫生主管部门责令停止销售，限期改正，没收违法所得；逾期不改正的，并处五千元以上一万元以下罚款：
（一）销售未经审批、无产品合格证明、超过保质期的保健用品的；
（二）购进保健用品时未按规定持有保健用品生产相关批准、证明文件的；
（三）未建立真实完整的保健用品购销记录的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ab354f853351_40 := inBand 500000 1000000
theorem rule_ab354f853351_40 (fen : Nat) :
    check_ab354f853351_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ab354f853351_40 499999, check_ab354f853351_40 500000, check_ab354f853351_40 1000000, check_ab354f853351_40 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文
第四十二条　企业、个体工商户经营高危体育项目的，应当向所在地县级以上人民政府体育主管部门提出书面申请。
县级以上人民政府体育主管部门应当自收到经营高危体育项目申请书之日起的三十日内作出决定。对审核合格的，予以登记，颁发《高危体育项目经营许可证》；对审核不合格的，应当书面通知申请人并说明理由。
经营高危体育项目应当持《高危体育项目经营许可证》，到市场监督主管部门依法办理相关登记手续。
高危体育项目以国务院体育主管部门公布的目录为准。
日数余量 · 「三十日内」
-/
def check_1924b68527be_42 := remaining .day 30
theorem rule_1924b68527be_42 (used : Nat) :
    (∃ r : Int, check_1924b68527be_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1924b68527be_42 .day 29, check_1924b68527be_42 .day 30, check_1924b68527be_42 .day 31, check_1924b68527be_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文
第四十九条　未经许可，擅自经营高危体育项目的，由县级以上人民政府体育主管部门按照管理权限责令改正；有违法所得的，没收违法所得；违法所得不足三万元或者没有违法所得的，并处三万元以上十万元以下的罚款；违法所得三万元以上的，并处违法所得二倍以上五倍以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_1924b68527be_49 := inBand 3000000 10000000
theorem rule_1924b68527be_49 (fen : Nat) :
    check_1924b68527be_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1924b68527be_49 2999999, check_1924b68527be_49 3000000, check_1924b68527be_49 10000000, check_1924b68527be_49 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文
第五十条　高危体育项目经营者取得许可证后，不再符合规定条件仍经营该体育项目的，由县级以上人民政府体育主管部门按照管理权限责令改正；有违法所得的，没收违法所得；违法所得不足三万元或者没有违法所得的，并处三万元以上十万元以下的罚款；违法所得三万元以上的，并处违法所得两倍以上五倍以下的罚款；拒不改正的，由原发证机关吊销许可证。在吊销许可证后五个工作日内通知市场监督主管部门，由市场监督主管部门责令当事人依法办理变更登记。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_1924b68527be_50 := inBand 3000000 10000000
theorem rule_1924b68527be_50 (fen : Nat) :
    check_1924b68527be_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1924b68527be_50 2999999, check_1924b68527be_50 3000000, check_1924b68527be_50 10000000, check_1924b68527be_50 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文
第四十条　本条例自2017年12月1日起施行。
施行日 · 「本条例自2017年12月1日起施行。」
-/
def check_e2c4a707c4fe_40 := reached 20171201
theorem rule_e2c4a707c4fe_40 (d : Nat) (h : check_e2c4a707c4fe_40 d) (later : Nat) (le : d ≤ later) :
    check_e2c4a707c4fe_40 later := reached_later h le
example : ¬ check_e2c4a707c4fe_40 20171130 ∧ check_e2c4a707c4fe_40 20171201 := by
  unfold check_e2c4a707c4fe_40 reached
  decide

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文
第五十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_46c110c3a547_55 := reached 20240101
theorem rule_46c110c3a547_55 (d : Nat) (h : check_46c110c3a547_55 d) (later : Nat) (le : d ≤ later) :
    check_46c110c3a547_55 later := reached_later h le
example : ¬ check_46c110c3a547_55 20231231 ∧ check_46c110c3a547_55 20240101 := by
  unfold check_46c110c3a547_55 reached
  decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第十五条　公证机构不得有下列行为：
（一）为不真实、不合法的事项出具公证书；
（二）毁损、篡改公证文书或者公证档案；
（三）以诋毁其他公证机构、公证员或者支付回扣、佣金等不正当手段争揽公证业务；
（四）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私；
（五）违反规定的收费标准收取公证费；
（六）为未查核真实身份的公证申请人办理公证；
（七）未经实质审查出具公证书；
（八）法律、法规、国务院司法行政部门规定禁止的其他行为。
禁止行为 · 「公证机构不得有下列行为：」
-/
def check_250f28f7f8c9_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_250f28f7f8c9_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_250f28f7f8c9_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_250f28f7f8c9_15, and_assoc]
example : (check_250f28f7f8c9_15 false false false false false false false false, check_250f28f7f8c9_15 false false false false false false false true, check_250f28f7f8c9_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第二十条　公证员不得有下列行为：
（一）同时在二个以上公证机构执业；
（二）从事有报酬的其他职业；
（三）为本人及近亲属办理公证或者办理与本人及近亲属有利害关系的公证；
（四）私自出具公证书；
（五）为不真实、不合法的事项出具公证书；
（六）侵占、挪用公证费或者侵占、盗窃公证专用物品；
（七）毁损、篡改公证文书或者公证档案；
（八）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私；
（九）为未查核真实身份的公证申请人办理公证；
（十）未经实质审查出具公证书；
（十一）法律、法规、国务院司法行政部门规定禁止的其他行为。
禁止行为 · 「公证员不得有下列行为：」
-/
def check_250f28f7f8c9_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_250f28f7f8c9_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_250f28f7f8c9_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_250f28f7f8c9_20, and_assoc]
example : (check_250f28f7f8c9_20 false false false false false false false false false false false, check_250f28f7f8c9_20 false false false false false false false false false false true, check_250f28f7f8c9_20 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第二十六条　公证机构对申请公证的事项以及当事人提供的证明材料，按照有关办证规则需要核实或者对其有疑义的，应当进行核实，有关单位或者个人应当依法予以协助。
核实工作应当在三十日内完成，最长不得超过六十日。
日数余量 · 「三十日内」
-/
def check_250f28f7f8c9_26 := remaining .day 30
theorem rule_250f28f7f8c9_26 (used : Nat) :
    (∃ r : Int, check_250f28f7f8c9_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_250f28f7f8c9_26 .day 29, check_250f28f7f8c9_26 .day 30, check_250f28f7f8c9_26 .day 31, check_250f28f7f8c9_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十条　公证机构办理招标、投标、开奖、拍卖等公证应当由二人共同办理。承办公证员应当依照有关规定，通过事前审查、现场监督，对其真实性、合法性予以审查核实，对真实、合法的，应当当场宣读公证词，并在七个工作日内出具公证书。该公证书自宣读之日起生效。
在前款活动中，公证员发现当事人有弄虚作假、违反活动规则或者违法行为的，应当及时要求当事人改正，拒不改正的，应当不予办理公证。
工作日数余量 · 「七个工作日内」
-/
def check_250f28f7f8c9_30 := remaining .workday 7
theorem rule_250f28f7f8c9_30 (used : Nat) :
    (∃ r : Int, check_250f28f7f8c9_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_250f28f7f8c9_30 .workday 6, check_250f28f7f8c9_30 .workday 7, check_250f28f7f8c9_30 .workday 8, check_250f28f7f8c9_30 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十二条　有下列情形之一的，公证机构不予办理：
(一)无民事行为能力人或者限制民事行为能力人没有监护人代理申请办理公证的；
(二)当事人与申请公证的事项没有利害关系的；
(三)申请公证的事项属专业技术鉴定、评估事项的；
(四)当事人之间对申请公证的事项有争议的；
(五)当事人虚构、隐瞒事实，或者提供虚假证明材料的；
(六)当事人提供的证明材料不充分又无法补充，或者拒绝补充证明材料的；
(七)申请公证的事项不真实、不合法的；
(八)申请公证的事项违背社会公德的；
(九)当事人拒绝按照规定支付公证费的。
任一情形 · 「有下列情形之一的，公证机构不予办理：」
-/
def check_250f28f7f8c9_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_250f28f7f8c9_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_250f28f7f8c9_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_250f28f7f8c9_32, and_assoc]
example : (check_250f28f7f8c9_32 false false false false false false false false false, check_250f28f7f8c9_32 false false false false false false false false true, check_250f28f7f8c9_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十三条　公证事项有下列情形之一的，公证机构应当终止公证：
（一）因当事人的原因致使该公证事项在六个月内不能办结的；
（二）公证书出具前当事人撤回公证申请的；
（三）因申请公证的自然人死亡、法人或者非法人组织终止，不能继续办理公证或者继续办理公证已经无意义的；
（四）当事人阻挠、妨碍公证机构以及承办公证员按规定的程序、期限办理公证的；
（五）其他应当终止的情形。
任一情形 · 「公证事项有下列情形之一的，公证机构应当终止公证：」
-/
def check_250f28f7f8c9_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_250f28f7f8c9_33 (x1 x2 x3 x4 x5 : Bool) :
    check_250f28f7f8c9_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_250f28f7f8c9_33, and_assoc]
example : (check_250f28f7f8c9_33 false false false false false, check_250f28f7f8c9_33 false false false false true, check_250f28f7f8c9_33 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十五条　公证机构收到当事人、公证事项的利害关系人的复查申请后，应当另行指派公证员进行复查，并在三十日内作出复查处理决定。
公证机构处理复查事项需要补充证明材料，核实有关情况的，所需时间不计算在前款规定的时限内，但最长不得超过六个月。
日数余量 · 「三十日内」
-/
def check_250f28f7f8c9_35 := remaining .day 30
theorem rule_250f28f7f8c9_35 (used : Nat) :
    (∃ r : Int, check_250f28f7f8c9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_250f28f7f8c9_35 .day 29, check_250f28f7f8c9_35 .day 30, check_250f28f7f8c9_35 .day 31, check_250f28f7f8c9_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十七条　当事人、公证事项的利害关系人因复查事宜对公证机构作出的不予受理、维持或者撤销公证书等处理决定有异议的，可以自收到或者知道处理决定之日起六十日内，以书面形式向公证协会提出复查争议投诉。
公证协会应当自收到公证复查争议投诉之日起十个工作日内，决定受理或者不予受理，并于受理之日起六十日内作出处理决定，书面答复复查争议投诉人。
日数余量 · 「自收到或者知道处理决定之日起六十日内」
-/
def check_250f28f7f8c9_37 := remaining .day 60
theorem rule_250f28f7f8c9_37 (used : Nat) :
    (∃ r : Int, check_250f28f7f8c9_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_250f28f7f8c9_37 .day 59, check_250f28f7f8c9_37 .day 60, check_250f28f7f8c9_37 .day 61, check_250f28f7f8c9_37 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第四十六条　公证机构及其公证员有下列行为之一的，由有管辖权的司法行政部门给予警告；给当事人造成损失的，对公证机构处一万元以上三万元以下罚款，对公证员处一千元以上三千元以下罚款；给当事人造成损失且造成不良社会影响的，对公证机构处三万元以上五万元以下罚款，对公证员处三千元以上五千元以下罚款，并可以给予三个月以上六个月以下停止执业的处罚；有违法所得的，没收违法所得：
（一）以诋毁其他公证机构、公证员或者支付回扣、佣金等不正当手段争揽公证业务的；
（二）违反规定的收费标准收取公证费的；
（三）同时在二个以上公证机构执业的；
（四）从事有报酬的其他职业的；
（五）为本人及近亲属办理公证或者办理与本人及近亲属有利害关系的公证的；
（六）依照法律、行政法规的规定，应当给予处罚的其他行为。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_250f28f7f8c9_46 := inBand 1000000 3000000
theorem rule_250f28f7f8c9_46 (fen : Nat) :
    check_250f28f7f8c9_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_250f28f7f8c9_46 999999, check_250f28f7f8c9_46 1000000, check_250f28f7f8c9_46 3000000, check_250f28f7f8c9_46 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第四十七条　公证机构及其公证员有下列行为之一的，由有管辖权的司法行政部门对公证机构给予警告，并处二万元以上十万元以下罚款，并可以给予一个月以上三个月以下停业整顿的处罚；对公证员给予警告，并处二千元以上一万元以下罚款，并可以给予三个月以上十二个月以下停止执业的处罚；有违法所得的，没收违法所得；情节严重的，由省司法行政部门吊销公证员执业证书：
（一）私自出具公证书的；
（二）为不真实、不合法的事项出具公证书的；
（三）侵占、挪用公证费或者侵占、盗窃公证专用物品的；
（四）毁损、篡改公证文书或者公证档案的；
（五）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私的；
（六）为未经审查核实真实身份的公证申请人办理公证的；
（七）未经实质审查出具公证书的；
（八）依照法律、行政法规的规定，应当给予处罚的其他行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_250f28f7f8c9_47 := inBand 2000000 10000000
theorem rule_250f28f7f8c9_47 (fen : Nat) :
    check_250f28f7f8c9_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_250f28f7f8c9_47 1999999, check_250f28f7f8c9_47 2000000, check_250f28f7f8c9_47 10000000, check_250f28f7f8c9_47 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文
第六十七条　有下列违法行为之一的，由交通运输主管部门责令停止违法行为，限期改正，可以处以五千元以下罚款；对情节严重的，可以处以五千元以上三万元以下罚款:
（一）违反本条例第三十四条规定，擅自移动公路养护施工安全警示标志和防护设施，可能危及公路安全的；
（二）违反本条例第四十五条规定，在禁止范围内从事危及公路安全活动的；
（三）违反本条例第四十七条第一款第一项规定，未经批准擅自占用、挖掘、跨越、穿越公路、公路用地、公路建筑控制区的；
（四）违反本条例第四十七条第一款第二项规定，拟建设施不符合公路工程技术标准和规范，妨碍安全通行视距或者遮挡公路标志、信号灯的；
（五）违反本条例第四十七条第一款第三项规定，新建跨越公路电讯、广播、电力线路时，导线距离路面的垂直高度不符合要求的；
（六）违反本条例第四十七条第一款第四项规定，未按照批准的施工方案施工的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_7a7bb120f123_67 := inBand 500000 3000000
theorem rule_7a7bb120f123_67 (fen : Nat) :
    check_7a7bb120f123_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_7a7bb120f123_67 499999, check_7a7bb120f123_67 500000, check_7a7bb120f123_67 3000000, check_7a7bb120f123_67 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第十七条　公路水运工程经建设单位验收合格后，方可投入使用。自验收合格之日起15日内，建设单位应当将验收报告报负责项目监管的交通运输主管部门备案。
交通运输主管部门发现建设单位在验收过程中，有违反国家有关建设工程质量管理规定行为的，责令停止使用，重新组织验收。
日数余量 · 「自验收合格之日起15日内」
-/
def check_67bb7440d11e_17 := remaining .day 15
theorem rule_67bb7440d11e_17 (used : Nat) :
    (∃ r : Int, check_67bb7440d11e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_67bb7440d11e_17 .day 14, check_67bb7440d11e_17 .day 15, check_67bb7440d11e_17 .day 16, check_67bb7440d11e_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十三条　建设单位有下列情形之一的，责令限期改正；逾期未改正的，责令停工整顿，并处一万元以上二万元以下罚款，对其直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款：
（一）违反本条例第五条第二款规定，未在公路水运工程明显处设立永久性公示标志，载明公路水运工程项目的建设、勘察、设计、施工、监理等质量责任主体和主要责任人的；
（二）违反本条例第七条规定，未依法设立项目管理机构或者未依法配备专职质量管理人员的；
（三）违反本条例第十一条规定，对发现的工程项目质量和安全生产问题未及时组织整改的，或者未按照规定向交通运输主管部门报告工程项目质量和安全生产情况的；
（四）违反本条例第十三条规定，未按照规定核查施工单位实际投入项目的质量保障条件和安全生产条件的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_67bb7440d11e_53 := inBand 1000000 2000000
theorem rule_67bb7440d11e_53 (fen : Nat) :
    check_67bb7440d11e_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_67bb7440d11e_53 999999, check_67bb7440d11e_53 1000000, check_67bb7440d11e_53 2000000, check_67bb7440d11e_53 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十四条　违反本条例第十条规定，建设单位未按照有关规定，在公路水运工程初步设计阶段以及开工前对设计单位的安全风险评估报告进行评审的，责令限期改正，可以处十万元以下罚款；逾期未改正的，处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_67bb7440d11e_54 := inBand 10000000 20000000
theorem rule_67bb7440d11e_54 (fen : Nat) :
    check_67bb7440d11e_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_67bb7440d11e_54 9999999, check_67bb7440d11e_54 10000000, check_67bb7440d11e_54 20000000, check_67bb7440d11e_54 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十五条　违反本条例第二十条第一款规定，设计单位未按照有关规定，对桥梁、隧道和高边坡防治等工程进行安全风险评估的，责令限期改正，可以处十万元以下罚款；逾期未改正的，处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_67bb7440d11e_55 := inBand 10000000 20000000
theorem rule_67bb7440d11e_55 (fen : Nat) :
    check_67bb7440d11e_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_67bb7440d11e_55 9999999, check_67bb7440d11e_55 10000000, check_67bb7440d11e_55 20000000, check_67bb7440d11e_55 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十六条　违反本条例第二十七条、第三十二条第二款规定，有下列情形之一的，责令限期改正；逾期未改正的，对单位的主要负责人和直接责任人员处一万元以上二万元以下罚款：
监理单位的监理人员同时在两个以上工程项目承担监理工作的；
施工单位的项目负责人和主要技术质量管理人员、专职安全生产管理人员，同时在两个以上工程项目承担施工业务的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_67bb7440d11e_56 := inBand 1000000 2000000
theorem rule_67bb7440d11e_56 (fen : Nat) :
    check_67bb7440d11e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_67bb7440d11e_56 999999, check_67bb7440d11e_56 1000000, check_67bb7440d11e_56 2000000, check_67bb7440d11e_56 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十七条　施工单位有下列情形之一的，责令限期改正，可以处十万元以下罚款；逾期未改正的，责令停工整顿，处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款：
（一）违反本条例第三十七条规定，未按照有关规定对桥梁、隧道、高边坡、深基坑、大型临时围堰等具有施工安全风险的工程进行专项施工风险评估的；
（二）违反本条例第三十八条规定，未对隧道开挖作业、桥梁预制和吊装作业以及高边坡、深基坑、大型临时围堰等易发生事故的部位、环节作业现场进行监控的；
（三）违反本条例第四十条第二款规定，上道工序未经验收合格进入下道工序施工的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_67bb7440d11e_57 := inBand 10000000 20000000
theorem rule_67bb7440d11e_57 (fen : Nat) :
    check_67bb7440d11e_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_67bb7440d11e_57 9999999, check_67bb7440d11e_57 10000000, check_67bb7440d11e_57 20000000, check_67bb7440d11e_57 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十八条　违反本条例第四十二条第二款规定，试验检测单位出具虚假试验检测报告的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；依法吊销其试验检测等级证书；对具有执业资格的直接责任人员，提请相关部门吊销其资格证书。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_67bb7440d11e_58 := inBand 10000000 20000000
theorem rule_67bb7440d11e_58 (fen : Nat) :
    check_67bb7440d11e_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_67bb7440d11e_58 9999999, check_67bb7440d11e_58 10000000, check_67bb7440d11e_58 20000000, check_67bb7440d11e_58 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第五十九条　负有监督管理职责部门的工作人员在公路水运工程质量和安全生产监督管理工作中，有下列情形之一的，责令限期改正，并依法给予处分：
（一）未依法履行质量和安全生产监督管理职责的；
（二）对质量和安全生产违法行为的举报、投诉不予查处的；
（三）违法实施行政处罚和监督检查的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「负有监督管理职责部门的工作人员在公路水运工程质量和安全生产监督管理工作中，有下列情形之一的，责令限期改正，并依法给予处分：」
-/
def check_67bb7440d11e_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_67bb7440d11e_59 (x1 x2 x3 x4 : Bool) :
    check_67bb7440d11e_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_67bb7440d11e_59, and_assoc]
example : (check_67bb7440d11e_59 false false false false, check_67bb7440d11e_59 false false false true, check_67bb7440d11e_59 true false false false) =
    (false, true, true) := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文
第二十三条　有下列行为之一的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务，并处以1000元以上3000元以下罚款：
（一）应征公民拒绝、逃避征集的；
（二）新兵训练期间私自逃离部队的。
有前款第（一）项行为，拒不改正的，在两年内不得被录用为国家公务员、国有企业事业单位职工，不得出国或者升学。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_d11e8bc92dbf_23 := inBand 100000 300000
theorem rule_d11e8bc92dbf_23 (fen : Nat) :
    check_d11e8bc92dbf_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d11e8bc92dbf_23 99999, check_d11e8bc92dbf_23 100000, check_d11e8bc92dbf_23 300000, check_d11e8bc92dbf_23 300001) =
    (false, true, true, false) := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文
第二十四条　有下列行为之一的，由县级人民政府责令限期改正，并处以5000元以上２万元以下罚款；对单位直接负责的主管人员和其他责任人，处以500元以上1000元以下罚款，并由其本单位或者上级主管部门给予行政处分。
（一）拒绝完成民兵、预备役工作任务的；
（二）拒绝完成年度兵员征集任务的；
（三）阻挠公民履行兵役义务的；
（四）明知是逃离部队的军人而雇用的；
（五）拒绝完成退役义务兵安置任务的。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_d11e8bc92dbf_24 := inBand 50000 100000
theorem rule_d11e8bc92dbf_24 (fen : Nat) :
    check_d11e8bc92dbf_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d11e8bc92dbf_24 49999, check_d11e8bc92dbf_24 50000, check_d11e8bc92dbf_24 100000, check_d11e8bc92dbf_24 100001) =
    (false, true, true, false) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第六十八条　加强对养老机构和养老服务从业人员的监督管理。养老服务从业人员在养老服务工作中应当严格遵守职业道德，禁止有下列行为：
（一）歧视、恐吓、谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）诱导、欺骗老年人消费和投资；
（五）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员在养老服务工作中应当严格遵守职业道德，禁止有下列行为：」
-/
def check_7b8e5a0b6768_68 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7b8e5a0b6768_68 (x1 x2 x3 x4 x5 : Bool) :
    check_7b8e5a0b6768_68 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7b8e5a0b6768_68, and_assoc]
example : (check_7b8e5a0b6768_68 false false false false false, check_7b8e5a0b6768_68 false false false false true, check_7b8e5a0b6768_68 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第七十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_7b8e5a0b6768_75 := reached 20251001
theorem rule_7b8e5a0b6768_75 (d : Nat) (h : check_7b8e5a0b6768_75 d) (later : Nat) (le : d ≤ later) :
    check_7b8e5a0b6768_75 later := reached_later h le
example : ¬ check_7b8e5a0b6768_75 20250930 ∧ check_7b8e5a0b6768_75 20251001 := by
  unfold check_7b8e5a0b6768_75 reached
  decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第十五条　禁止农业机械维修者实施下列行为：
（一）使用不符合国家强制性技术规范的维修配件维修农业机械；
（二）使用维修配件和报废机具的部件改装、拼装农业机械整机；
（三）承揽已报废农业机械的维修业务；
（四）以次充好，以旧充新；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止农业机械维修者实施下列行为：」
-/
def check_5659c0141131_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5659c0141131_15 (x1 x2 x3 x4 x5 : Bool) :
    check_5659c0141131_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5659c0141131_15, and_assoc]
example : (check_5659c0141131_15 false false false false false, check_5659c0141131_15 false false false false true, check_5659c0141131_15 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第十七条　农业机械试验鉴定机构应当具备下列条件：     （一）非营利性的公益性事业组织；
（二）通过国家规定的计量认证；
（三）具有与鉴定工作相适应的工作人员、场所和设施设备；
（四）具有符合鉴定工作要求的工作制度和操作规范。
全部条件 · 「农业机械试验鉴定机构应当具备下列条件：」
-/
def check_5659c0141131_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_5659c0141131_17 (x1 x2 x3 x4 : Bool) :
    check_5659c0141131_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_5659c0141131_17, and_assoc]
example : (check_5659c0141131_17 true true true true, check_5659c0141131_17 true true true false, check_5659c0141131_17 false true true true) =
    (true, false, false) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第五十四条　拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构处二百元罚款，并处吊扣六个月驾驶证：
（一）饮酒后驾驶拖拉机、联合收割机的；
（二）驾驶报废、拼装或者与本人证件准驾机型不符的拖拉机、联合收割机的；
（三）违反其他法律、法规规定驾驶拖拉机、联合收割机的。
任一情形 · 「拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构处二百元罚款，并处吊扣六个月驾驶证：」
-/
def check_5659c0141131_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5659c0141131_54 (x1 x2 x3 : Bool) :
    check_5659c0141131_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5659c0141131_54, and_assoc]
example : (check_5659c0141131_54 false false false, check_5659c0141131_54 false false true, check_5659c0141131_54 true false false) =
    (false, true, true) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第五十五条　拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构按照以下标准处罚：
（一）无证驾驶拖拉机、联合收割机或者拖拉机违反规定载人的，处二百元罚款；
（二）不服从农业机械安全监理人员管理，未在指定期限内到农业机械安全监理机构接受处理的，并处一百元罚款。
任一情形 · 「拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构按照以下标准处罚：」
-/
def check_5659c0141131_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5659c0141131_55 (x1 x2 : Bool) :
    check_5659c0141131_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5659c0141131_55]
example : (check_5659c0141131_55 false false, check_5659c0141131_55 false true, check_5659c0141131_55 true false) =
    (false, true, true) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第五十六条　拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构吊销驾驶证，并按照以下标准处罚：
（一）醉酒驾驶拖拉机、联合收割机的，处五百元罚款；     （二）造成农业机械安全事故后逃逸，尚未构成犯罪的，处一千元罚款。
任一情形 · 「拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构吊销驾驶证，并按照以下标准处罚：」
-/
def check_5659c0141131_56 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5659c0141131_56 (x1 x2 : Bool) :
    check_5659c0141131_56 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5659c0141131_56]
example : (check_5659c0141131_56 false false, check_5659c0141131_56 false true, check_5659c0141131_56 true false) =
    (false, true, true) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第二十二条　列入非主要农作物登记目录的品种，在推广前应当登记。
省人民政府农业农村主管部门负责品种登记的实施和监督管理，受理登记申请，并于受理品种登记申请之日起二十个工作日内，对申请者提交的申请文件进行书面审查，符合要求的，将审查意见报国务院农业农村主管部门，并通知申请者提交种子样品；经审查不符合要求的，通知申请者并说明理由。品种登记的具体工作，可以由省人民政府农业农村主管部门所属的种子管理机构负责。
工作日数余量 · 「二十个工作日内」
-/
def check_77ac511e913e_22 := remaining .workday 20
theorem rule_77ac511e913e_22 (used : Nat) :
    (∃ r : Int, check_77ac511e913e_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_77ac511e913e_22 .workday 19, check_77ac511e913e_22 .workday 20, check_77ac511e913e_22 .workday 21, check_77ac511e913e_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第二十四条　在本省通过审定的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核确认后，应当撤销审定，并由省人民政府农业农村主管部门发布公告，停止发布广告、推广、销售：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）未按照要求提供品种标准样品或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的；
（五）审定十年以上没有推广面积的；
（六）品种权人自愿撤销其授权品种审定，或者未取得植物新品种权的品种，其品种审定申请者自愿撤销审定的；
（七）按照其他法律、法规以及国家有关规定应当撤销审定的。
任一情形 · 「在本省通过审定的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核确认后，应当撤销审定，并由省人民政府农业农村主管部门发布公告，停止发布广告、推广、销售：」
-/
def check_77ac511e913e_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_77ac511e913e_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_77ac511e913e_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_77ac511e913e_24, and_assoc]
example : (check_77ac511e913e_24 false false false false false false false, check_77ac511e913e_24 false false false false false false true, check_77ac511e913e_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第二十九条　在种子生产经营许可证有效期内，有下列情形之一，发证机关应当注销许可证，并予以公告：
（一）企业停止生产经营活动一年以上的；
（二）企业不再具备规定的许可条件，经限期整改仍达不到要求的；
（三）企业自愿申请注销的。
任一情形 · 「在种子生产经营许可证有效期内，有下列情形之一，发证机关应当注销许可证，并予以公告：」
-/
def check_77ac511e913e_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_77ac511e913e_29 (x1 x2 x3 : Bool) :
    check_77ac511e913e_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_77ac511e913e_29, and_assoc]
example : (check_77ac511e913e_29 false false false, check_77ac511e913e_29 false false true, check_77ac511e913e_29 true false false) =
    (false, true, true) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十一条　违反本条例第二十四条、第二十五条第三款、第二十六条规定，有下列行为之一，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下罚款：
（一）推广、销售应当停止推广、销售的品种的；
（二）对应当审定而未经审定的品种进行推广、销售的；
（三）对应当登记而未经登记的品种进行推广或者以登记品种的名义销售的。
任一情形 · 「违反本条例第二十四条、第二十五条第三款、第二十六条规定，有下列行为之一，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下罚款：」
-/
def check_77ac511e913e_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_77ac511e913e_61 (x1 x2 x3 : Bool) :
    check_77ac511e913e_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_77ac511e913e_61, and_assoc]
example : (check_77ac511e913e_61 false false false, check_77ac511e913e_61 false false true, check_77ac511e913e_61 true false false) =
    (false, true, true) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十二条　违反本条例第二十五条第一款、第二十七条第三款、第三十六条第一款规定，未按规定办理备案的，由县级以上人民政府农业农村主管部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_77ac511e913e_62 := inBand 200000 2000000
theorem rule_77ac511e913e_62 (fen : Nat) :
    check_77ac511e913e_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_77ac511e913e_62 199999, check_77ac511e913e_62 200000, check_77ac511e913e_62 2000000, check_77ac511e913e_62 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十三条　违反本条例第二十七条第四款关于种子生产经营许可有关规定的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得和种子；违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款；可以吊销种子生产经营许可证。
被吊销种子生产经营许可证的单位，其法定代表人、直接负责的主管人员自处罚决定作出之日起五年内不得担任种子企业的法定代表人、高级管理人员。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_77ac511e913e_63 := inBand 300000 3000000
theorem rule_77ac511e913e_63 (fen : Nat) :
    check_77ac511e913e_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_77ac511e913e_63 299999, check_77ac511e913e_63 300000, check_77ac511e913e_63 3000000, check_77ac511e913e_63 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十四条　违反本条例第三十五条第一款规定，种子生产经营者未在首页显著位置持续公示营业执照、种子生产经营许可证或者备案信息，或者上述信息的链接标识的，由县级以上人民政府市场监督管理部门责令限期改正，可以处一万元以下罚款。
违反本条例第三十五条第二款规定，电子商务平台经营者未按照规定履行核验、登记义务的，由县级以上人民政府市场监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_77ac511e913e_64 := inBand 2000000 10000000
theorem rule_77ac511e913e_64 (fen : Nat) :
    check_77ac511e913e_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_77ac511e913e_64 1999999, check_77ac511e913e_64 2000000, check_77ac511e913e_64 10000000, check_77ac511e913e_64 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十六条　违反本条例第三十九条、第四十七条规定，销售的种子没有使用说明或者标签内容不符合规定的，由县级以上人民政府农业农村主管部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_77ac511e913e_66 := inBand 200000 2000000
theorem rule_77ac511e913e_66 (fen : Nat) :
    check_77ac511e913e_66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_77ac511e913e_66 199999, check_77ac511e913e_66 200000, check_77ac511e913e_66 2000000, check_77ac511e913e_66 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十七条　违反本条例规定，品种测试、试验和种子质量检验机构伪造测试、试验、检验数据或者出具虚假证明的，由县级以上人民政府农业农村主管部门责令改正，对单位处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，没收违法所得；给种子使用者和其他种子生产经营者造成损失的，与种子生产经营者承担连带责任；情节严重的，依法取消种子质量检验资格。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_77ac511e913e_67 := inBand 5000000 10000000
theorem rule_77ac511e913e_67 (fen : Nat) :
    check_77ac511e913e_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_77ac511e913e_67 4999999, check_77ac511e913e_67 5000000, check_77ac511e913e_67 10000000, check_77ac511e913e_67 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十八条　违反本条例第四十四条第三款规定，非法生产、经营和推广转基因种子的，由县级以上人民政府农业农村主管部门按照下列规定进行处罚：
（一）未按规定标注转基因标识的，责令限期改正，可以没收非法销售的产品和违法所得，并可以处一万元以上五万元以下罚款；
（二）未取得转基因农作物种子生产经营许可证或者未按照规定进行备案的，依照本条例第六十二条、第六十三条进行处罚；
（三）对应当审定而未经审定的转基因品种进行推广、销售的，依照本条例第六十一条进行处罚；
（四）其他违反转基因种子生产、经营和推广规定的，依照《中华人民共和国种子法》等法律、行政法规的规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_77ac511e913e_68 := inBand 1000000 5000000
theorem rule_77ac511e913e_68 (fen : Nat) :
    check_77ac511e913e_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_77ac511e913e_68 999999, check_77ac511e913e_68 1000000, check_77ac511e913e_68 5000000, check_77ac511e913e_68 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第七十一条　本条例自2026年9月30日起施行。
施行日 · 「本条例自2026年9月30日起施行。」
-/
def check_77ac511e913e_71 := reached 20260930
theorem rule_77ac511e913e_71 (d : Nat) (h : check_77ac511e913e_71 d) (later : Nat) (le : d ≤ later) :
    check_77ac511e913e_71 later := reached_later h le
example : ¬ check_77ac511e913e_71 20260929 ∧ check_77ac511e913e_71 20260930 := by
  unfold check_77ac511e913e_71 reached
  decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级人民政府水行政主管部门按照以下规定予以处罚：
（一）不听劝阻，阻挠或者干扰供水设施建设及维修的，处一千元以上五千元以下罚款；
（二）擅自改装、迁移、拆除或者破坏农村集中供水设施的，依照《中华人民共和国治安管理处罚法》进行处罚；
（三）盗用或者擅自转供农村供水的，责令补交水费，拆除转供水设施，并处盗水或者擅自转供用水违法所得二倍以上五倍以下罚款；
（四）擅自改变用水性质的，责令改正，补交水费，处一千元以上三千元以下罚款；
（五）擅自占用农村供水设施的，责令停止违法行为，拒不改正的，处一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级人民政府水行政主管部门按照以下规定予以处罚：」
-/
def check_14a4fb4679e8_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_14a4fb4679e8_39 (x1 x2 x3 x4 x5 : Bool) :
    check_14a4fb4679e8_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_14a4fb4679e8_39, and_assoc]
example : (check_14a4fb4679e8_39 false false false false false, check_14a4fb4679e8_39 false false false false true, check_14a4fb4679e8_39 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第二十七条　审计终结后，审计组应当向指派其进行审计的农村审计机构提出审计报告。
审计报告在报送审议前，审计组应当征求被审计单位和个人意见，被审计单位和个人应当在收到审计报告之日起10日内提出书面意见，逾期未提出书面意见的，视为无异议。
被审计单位和个人提出书面意见的，审计组应当进一步核实情况，必要时对审计报告进行修改。
日数余量 · 「10日内」
-/
def check_533c0384460f_27 := remaining .day 10
theorem rule_533c0384460f_27 (used : Nat) :
    (∃ r : Int, check_533c0384460f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_533c0384460f_27 .day 9, check_533c0384460f_27 .day 10, check_533c0384460f_27 .day 11, check_533c0384460f_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第三十条　农村审计机构应当及时将审计结论和处理决定送达被审计单位和个人。审计结论和处理决定自送达之日起生效。被审计单位、个人和有关部门应当在15日内执行处理决定。农村审计机构应当及时检查审计处理决定的执行情况。
农村审计机构可以向有关部门通报或者向社会公布审计结果。
日数余量 · 「15日内」
-/
def check_533c0384460f_30 := remaining .day 15
theorem rule_533c0384460f_30 (used : Nat) :
    (∃ r : Int, check_533c0384460f_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_533c0384460f_30 .day 14, check_533c0384460f_30 .day 15, check_533c0384460f_30 .day 16, check_533c0384460f_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第三十九条　违反本条例第十三条规定，增加农民负担的，应当责令其改正，对增加农民负担的有关部门、单位和组织处五千元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员，可以处两千元以上两万元以下罚款。
建议有关部门进行处理的，有关部门应当在三个月内将处理结果反馈农村审计机构。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_533c0384460f_39 := inBand 500000 5000000
theorem rule_533c0384460f_39 (fen : Nat) :
    check_533c0384460f_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_533c0384460f_39 499999, check_533c0384460f_39 500000, check_533c0384460f_39 5000000, check_533c0384460f_39 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第三十四条　有下列情形之一的，一方当事人有权请求承包合同管理机关或者人民法院变更或者撤销承包合同：
（一）当事人对承包合同的内容有重大误解的；
（二）承包合同的内容显失公平的。
任一情形 · 「有下列情形之一的，一方当事人有权请求承包合同管理机关或者人民法院变更或者撤销承包合同：」
-/
def check_4d9ebb1a4ac5_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4d9ebb1a4ac5_34 (x1 x2 : Bool) :
    check_4d9ebb1a4ac5_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4d9ebb1a4ac5_34]
example : (check_4d9ebb1a4ac5_34 false false, check_4d9ebb1a4ac5_34 false true, check_4d9ebb1a4ac5_34 true false) =
    (false, true, true) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第四十六条　调解达成协议的，应当制作调解书，调解书一经送达，当事人应当履行。
仲裁作出裁决的，应当制作仲裁决定书。当事人对第一次仲裁不服的，可以在接到仲裁决定书之日起十五日内向上级仲裁机关申请仲裁；当事人对第二次仲裁不服的，可以在接到仲裁决定书之日起三十日内，向人民法院提起诉讼；期满不申请第二次仲裁又不起诉的，仲裁决定书即行生效，当事人必须在规定的期限内履行。
当事人一方对送达的调解书或者生效的仲裁决定书，逾期不履行的，另一方当事人可以向人民法院申请执行。
日数余量 · 「十五日内」
-/
def check_4d9ebb1a4ac5_46 := remaining .day 15
theorem rule_4d9ebb1a4ac5_46 (used : Nat) :
    (∃ r : Int, check_4d9ebb1a4ac5_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4d9ebb1a4ac5_46 .day 14, check_4d9ebb1a4ac5_46 .day 15, check_4d9ebb1a4ac5_46 .day 16, check_4d9ebb1a4ac5_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文
第十一条　农民专业合作社名称、住所、成员出资总额、业务范围、法定代表人等法定登记事项发生变更的，应当自作出变更决定之日起30日内向原登记机关申请变更登记。
日数余量 · 「自作出变更决定之日起30日内」
-/
def check_9b3e29d2d188_11 := remaining .day 30
theorem rule_9b3e29d2d188_11 (used : Nat) :
    (∃ r : Int, check_9b3e29d2d188_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9b3e29d2d188_11 .day 29, check_9b3e29d2d188_11 .day 30, check_9b3e29d2d188_11 .day 31, check_9b3e29d2d188_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文
第十七条　农民专业合作社应当于每年1月1日至6月30日按照国家有关规定向市场监督管理部门报送上一年度年度报告。在申报期内未向市场监督管理部门报送年度报告的，市场监督管理部门应当自当年年度报告公示结束之日起10个工作日内作出将其列入经营异常名录的决定，并通过国家企业信用信息公示系统向社会公布。
工作日数余量 · 「自当年年度报告公示结束之日起10个工作日内」
-/
def check_9b3e29d2d188_17 := remaining .workday 10
theorem rule_9b3e29d2d188_17 (used : Nat) :
    (∃ r : Int, check_9b3e29d2d188_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9b3e29d2d188_17 .workday 9, check_9b3e29d2d188_17 .workday 10, check_9b3e29d2d188_17 .workday 11, check_9b3e29d2d188_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文
第二十二条　农民专业合作社有下列情形之一的，三年内不得列入财政补助范围：
（一）从事与章程规定无关活动的；
（二）弄虚作假套取财政扶持项目资金或者改变资金用途的；
（三）被登记机关列入经营异常名录的；
（四）生产销售的产品存在严重质量问题，或者制假售假的；
（五）在银信等部门有严重失信记录的；
（六）未进行会计核算、未建立成员账户的；
（七）其他违反法律、法规的情形。
任一情形 · 「农民专业合作社有下列情形之一的，三年内不得列入财政补助范围：」
-/
def check_9b3e29d2d188_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9b3e29d2d188_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9b3e29d2d188_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9b3e29d2d188_22, and_assoc]
example : (check_9b3e29d2d188_22 false false false false false false false, check_9b3e29d2d188_22 false false false false false false true, check_9b3e29d2d188_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第二十二条　劳动保障监察人员与被检查单位或者当事人有直接利害关系的，应当回避。被检查单位和个人要求有关监察人员回避的，劳动保障主管部门应当在三日内做出是否回避的答复。
日数余量 · 「三日内」
-/
def check_83574a9fca6b_22 := remaining .day 3
theorem rule_83574a9fca6b_22 (used : Nat) :
    (∃ r : Int, check_83574a9fca6b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_83574a9fca6b_22 .day 2, check_83574a9fca6b_22 .day 3, check_83574a9fca6b_22 .day 4, check_83574a9fca6b_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第二十三条　劳动保障主管部门在检查结束后，应当在七日内将处理结果以书面形式告知被检查单位和个人。
日数余量 · 「七日内」
-/
def check_83574a9fca6b_23 := remaining .day 7
theorem rule_83574a9fca6b_23 (used : Nat) :
    (∃ r : Int, check_83574a9fca6b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_83574a9fca6b_23 .day 6, check_83574a9fca6b_23 .day 7, check_83574a9fca6b_23 .day 8, check_83574a9fca6b_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第二十四条　劳动保障主管部门对严重违反劳动保障法律、法规行为作出的行政处罚决定，应当在十日内报送上一级劳动保障主管部门备案。
上级劳动保障主管部门对下级劳动保障主管部门作出的行政处罚行为依法实行监督，对不适当或者违法的行政处罚决定，可以建议下级劳动保障主管部门予以变更或者撤销。
日数余量 · 「十日内」
-/
def check_83574a9fca6b_24 := remaining .day 10
theorem rule_83574a9fca6b_24 (used : Nat) :
    (∃ r : Int, check_83574a9fca6b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_83574a9fca6b_24 .day 9, check_83574a9fca6b_24 .day 10, check_83574a9fca6b_24 .day 11, check_83574a9fca6b_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第三十条　有下列行为之一的，由劳动保障主管部门责令改正；有第一项、第二项或者第三项规定的行为的，处二千元以上二万元以下罚款：
（一）无理抗拒、阻挠劳动保障主管部门依照本条例的规定实施劳动保障监察的；
（二）不按照劳动保障主管部门的要求报送书面材料，隐瞒事实真相，出具伪证或者隐匿、毁灭证据的；
（三）经劳动保障主管部门责令改正拒不改正，或者拒不履行劳动保障主管部门的行政处理决定的；
（四）打击、报复举报人员的。
违反前款规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_83574a9fca6b_30 := inBand 200000 2000000
theorem rule_83574a9fca6b_30 (fen : Nat) :
    check_83574a9fca6b_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_83574a9fca6b_30 199999, check_83574a9fca6b_30 200000, check_83574a9fca6b_30 2000000, check_83574a9fca6b_30 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第二十五条　劳动者有下列情形之一的，用人单位可以解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）严重违反用人单位的规章制度的；
（三）严重失职，营私舞弊，给用人单位造成重大损害的；
（四）劳动者同时与其他用人单位建立劳动关系，对完成本单位的工作造成严重影响，或者经用人单位提出，拒不改正的；
（五）因《中华人民共和国劳动合同法》第二十六条第一款第一项规定的情形致使劳动合同无效的；
（六）被依法追究刑事责任的。
任一情形 · 「劳动者有下列情形之一的，用人单位可以解除劳动合同：」
-/
def check_3d8c3a79e706_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3d8c3a79e706_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3d8c3a79e706_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3d8c3a79e706_25, and_assoc]
example : (check_3d8c3a79e706_25 false false false false false false, check_3d8c3a79e706_25 false false false false false true, check_3d8c3a79e706_25 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第二十六条　劳动合同期满，有下列情形之一的，劳动合同应当延续至相应的情形消失时终止：
（一）从事接触职业病危害作业的劳动者未进行离岗前职业病健康检查，或者疑似职业病病人在诊断或者医学观察期间的；
（二）患病或者非因工负伤，在规定的医疗期内的；
（三）女职工在孕期、产期、哺乳期的；
（四）在本单位连续工作满十五年，且距法定退休年龄不足五年的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「劳动合同期满，有下列情形之一的，劳动合同应当延续至相应的情形消失时终止：」
-/
def check_3d8c3a79e706_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3d8c3a79e706_26 (x1 x2 x3 x4 x5 : Bool) :
    check_3d8c3a79e706_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3d8c3a79e706_26, and_assoc]
example : (check_3d8c3a79e706_26 false false false false false, check_3d8c3a79e706_26 false false false false true, check_3d8c3a79e706_26 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第三十条　用人单位应当在与劳动者解除或者终止劳动合同之日起十五日内，出具解除或者终止劳动合同的证明，并为劳动者办理档案和社会保险关系转移手续。
用人单位对已经解除或者终止的劳动合同的文本，至少保存二年备查。
日数余量 · 「十五日内」
-/
def check_3d8c3a79e706_30 := remaining .day 15
theorem rule_3d8c3a79e706_30 (used : Nat) :
    (∃ r : Int, check_3d8c3a79e706_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3d8c3a79e706_30 .day 14, check_3d8c3a79e706_30 .day 15, check_3d8c3a79e706_30 .day 16, check_3d8c3a79e706_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第三十二条　用人单位应当与职工一方通过平等协商依法订立集体合同。用人单位或者职工一方均有权对集体合同的订立、履行、变更、解除、终止等事项提出协商要求。协商要求应当以书面形式提出，一方提出协商要求后，另一方应当自收到协商要求之日起二十日内予以书面答复。
日数余量 · 「自收到协商要求之日起二十日内」
-/
def check_3d8c3a79e706_32 := remaining .day 20
theorem rule_3d8c3a79e706_32 (used : Nat) :
    (∃ r : Int, check_3d8c3a79e706_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3d8c3a79e706_32 .day 19, check_3d8c3a79e706_32 .day 20, check_3d8c3a79e706_32 .day 21, check_3d8c3a79e706_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第三十四条　集体合同应当经职工代表大会或者全体职工大会讨论通过，由工会代表企业职工一方与用人单位订立，尚未建立工会的用人单位，由上级工会指导劳动者推举的代表与用人单位订立。集体合同订立后，应当报送劳动保障主管部门审查，劳动保障主管部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_3d8c3a79e706_34 := remaining .day 15
theorem rule_3d8c3a79e706_34 (used : Nat) :
    (∃ r : Int, check_3d8c3a79e706_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3d8c3a79e706_34 .day 14, check_3d8c3a79e706_34 .day 15, check_3d8c3a79e706_34 .day 16, check_3d8c3a79e706_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文
第二十二条　设立博物馆，应当具备下列条件：
（一）固定的馆址以及符合国家规定的展室、藏品保管场所；
（二）相应数量的藏品以及必要的研究资料，并能够形成陈列展览体系；
（三）与其规模和功能相适应的专业技术人员；
（四）必要的办馆资金和稳定的运行经费来源；
（五）确保观众人身安全的设施、制度及应急预案；
（六）依法制定博物馆章程。
全部条件 · 「设立博物馆，应当具备下列条件：」
-/
def check_c585ace03d55_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c585ace03d55_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c585ace03d55_22 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c585ace03d55_22, and_assoc]
example : (check_c585ace03d55_22 true true true true true true, check_c585ace03d55_22 true true true true true false, check_c585ace03d55_22 false true true true true true) =
    (true, false, false) := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文
第五十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_c585ace03d55_53 := reached 20260101
theorem rule_c585ace03d55_53 (d : Nat) (h : check_c585ace03d55_53 d) (later : Nat) (le : d ≤ later) :
    check_c585ace03d55_53 later := reached_later h le
example : ¬ check_c585ace03d55_53 20251231 ∧ check_c585ace03d55_53 20260101 := by
  unfold check_c585ace03d55_53 reached
  decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第二十四条　历史建筑所在地城市、县人民政府保护主管部门应当会同有关部门自历史建筑公布之日起一年内组织编制完成历史建筑保护方案，报本级人民政府批准后三十日内公布。
历史建筑保护方案应当明确历史建筑基本信息、保护范围、保护内容、重要管控措施、使用要求等内容。
经依法批准的历史建筑保护方案不得擅自修改。确需修改的，应当按照原审批程序报送审批、公布。
日数余量 · 「三十日内」
-/
def check_cb72b751a051_24 := remaining .day 30
theorem rule_cb72b751a051_24 (used : Nat) :
    (∃ r : Int, check_cb72b751a051_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb72b751a051_24 .day 29, check_cb72b751a051_24 .day 30, check_cb72b751a051_24 .day 31, check_cb72b751a051_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第五十一条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_cb72b751a051_51 := reached 20261101
theorem rule_cb72b751a051_51 (d : Nat) (h : check_cb72b751a051_51 d) (later : Nat) (le : d ≤ later) :
    check_cb72b751a051_51 later := reached_later h le
example : ¬ check_cb72b751a051_51 20261031 ∧ check_cb72b751a051_51 20261101 := by
  unfold check_cb72b751a051_51 reached
  decide

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文
第十一条　具有下列情形之一，在正常情况下足以防止商业秘密泄露的，应当认定权利人采取了相应保密措施：
（一）签订保密协议或者在合同中约定保密义务的；
（二）通过章程、培训、规章制度、书面告知等方式，对能够接触、获取商业秘密的员工、前员工、供应商、客户、来访者等提出保密要求的；
（三）对涉密的厂房、车间等生产经营场所限制来访者或者进行区分管理的；
（四）以标记、分类、隔离、加密、封存、限制能够接触或者获取的人员范围等方式，对商业秘密及其载体进行区分和管理的；
（五）对能够接触、获取商业秘密的计算机设备、电子设备、网络设备、存储设备、软件等，采取禁止或者限制使用、访问、存储、复制等措施的；
（六）要求离职员工登记、返还、清除、销毁其接触或者获取的商业秘密及其载体，继续承担保密义务的；
（七）采取其他合理保密措施的。
任一情形 · 「具有下列情形之一，在正常情况下足以防止商业秘密泄露的，应当认定权利人采取了相应保密措施：」
-/
def check_308f8be9c30e_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_308f8be9c30e_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_308f8be9c30e_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_308f8be9c30e_11, and_assoc]
example : (check_308f8be9c30e_11 false false false false false false false, check_308f8be9c30e_11 false false false false false false true, check_308f8be9c30e_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_308f8be9c30e_23 := reached 20260101
theorem rule_308f8be9c30e_23 (d : Nat) (h : check_308f8be9c30e_23 d) (later : Nat) (le : d ≤ later) :
    check_308f8be9c30e_23 later := reached_later h le
example : ¬ check_308f8be9c30e_23 20251231 ∧ check_308f8be9c30e_23 20260101 := by
  unfold check_308f8be9c30e_23 reached
  decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文
第十八条　违反本条例规定，生产、销售专门用于窃电装置的，由质量技术监督部门或者工商行政管理部门责令其停止违法行为，没收生产、销售的窃电装置和非法所得，并处以一万元以上二万元以下罚款；为他人提供、安装窃电装置的，由电力行政管理部门责令其停止违法行为，没收窃电装置，并处以三千元以上五千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_43d2f3050348_18 := inBand 1000000 2000000
theorem rule_43d2f3050348_18 (fen : Nat) :
    check_43d2f3050348_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_43d2f3050348_18 999999, check_43d2f3050348_18 1000000, check_43d2f3050348_18 2000000, check_43d2f3050348_18 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文
第二十二条　用户对供电企业中断供电有异议的，可以向电力行政管理部门提出异议审查申请，电力行政管理部门应当在三日内做出处理决定。
日数余量 · 「三日内」
-/
def check_43d2f3050348_22 := remaining .day 3
theorem rule_43d2f3050348_22 (used : Nat) :
    (∃ r : Int, check_43d2f3050348_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_43d2f3050348_22 .day 2, check_43d2f3050348_22 .day 3, check_43d2f3050348_22 .day 4, check_43d2f3050348_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文
第三十三条　禁止采伐古树名木。
因重大植物疫情防控、抢险救灾等特殊紧急情形，依法采取应急处置措施采伐古树名木的，县级人民政府有关部门应当及时通知县级人民政府古树名木主管部门。县级人民政府古树名木主管部门应当在应急处置工作结束后三十日内将有关情况逐级报告至省人民政府古树名木主管部门。涉及实行一级保护的古树和名木的，由省人民政府古树名木主管部门报告至国务院古树名木主管部门。
日数余量 · 「三十日内」
-/
def check_0a1b5ce57a17_33 := remaining .day 30
theorem rule_0a1b5ce57a17_33 (used : Nat) :
    (∃ r : Int, check_0a1b5ce57a17_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0a1b5ce57a17_33 .day 29, check_0a1b5ce57a17_33 .day 30, check_0a1b5ce57a17_33 .day 31, check_0a1b5ce57a17_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文
第四十二条　有本条例第三十条第一项、第二项、第三项、第四项规定行为之一的，由县级以上人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款。
有本条例第三十条第五项、第六项、第七项规定行为之一的，由县级以上人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_0a1b5ce57a17_42 := inBand 5000000 20000000
theorem rule_0a1b5ce57a17_42 (fen : Nat) :
    check_0a1b5ce57a17_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0a1b5ce57a17_42 4999999, check_0a1b5ce57a17_42 5000000, check_0a1b5ce57a17_42 20000000, check_0a1b5ce57a17_42 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文
第四十四条　违反本条例第三十三条、第三十四条规定，采伐、移植古树名木的，由县级以上人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款：
（一）涉及实行一级保护的古树和名木的，处以每株五十万元以上一百万元以下的罚款；
（二）涉及实行二级保护的古树的，处以每株二十万元以上五十万元以下的罚款；
（三）涉及实行三级保护的古树的，处以每株十万元以上二十万元以下的罚款。
违反本条例规定，损害古树名木及其生长环境，造成古树名木死亡的，依照前款规定处罚。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_0a1b5ce57a17_44 := inBand 50000000 100000000
theorem rule_0a1b5ce57a17_44 (fen : Nat) :
    check_0a1b5ce57a17_44 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_0a1b5ce57a17_44 49999999, check_0a1b5ce57a17_44 50000000, check_0a1b5ce57a17_44 100000000, check_0a1b5ce57a17_44 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文
第四十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_0a1b5ce57a17_46 := reached 20250901
theorem rule_0a1b5ce57a17_46 (d : Nat) (h : check_0a1b5ce57a17_46 d) (later : Nat) (le : d ≤ later) :
    check_0a1b5ce57a17_46 later := reached_later h le
example : ¬ check_0a1b5ce57a17_46 20250831 ∧ check_0a1b5ce57a17_46 20250901 := by
  unfold check_0a1b5ce57a17_46 reached
  decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第十四条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式十份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_cb0b626188a9_14 := remaining .day 30
theorem rule_cb0b626188a9_14 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb0b626188a9_14 .day 29, check_cb0b626188a9_14 .day 30, check_cb0b626188a9_14 .day 31, check_cb0b626188a9_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第十五条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对属于本条例规定的备案范围、符合备案要求的，予以登记。
对不属于本条例规定的备案范围的，备案审查工作机构予以退回并说明理由。对不符合备案材料格式标准和其他备案要求的，备案审查工作机构暂缓办理登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到通知之日起十日内补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_cb0b626188a9_15 := remaining .day 10
theorem rule_cb0b626188a9_15 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cb0b626188a9_15 .day 9, check_cb0b626188a9_15 .day 10, check_cb0b626188a9_15 .day 11, check_cb0b626188a9_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十条　对不属于本级人大常委会审查范围的审查要求、审查建议，备案审查工作机构应当在十日内移送有权审查的机关，并向审查要求、审查建议提起人告知移送情况。移送审查建议时，可以向有关机关提出研究处理的意见建议。
对有关机关通过备案审查衔接联动机制移送的规范性文件，由备案审查工作机构审查处理。
日数余量 · 「十日内」
-/
def check_cb0b626188a9_20 := remaining .day 10
theorem rule_cb0b626188a9_20 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cb0b626188a9_20 .day 9, check_cb0b626188a9_20 .day 10, check_cb0b626188a9_20 .day 11, check_cb0b626188a9_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十一条　有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人大及其常委会要求开展专项审查；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：」
-/
def check_cb0b626188a9_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cb0b626188a9_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cb0b626188a9_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cb0b626188a9_21, and_assoc]
example : (check_cb0b626188a9_21 false false false false false false, check_cb0b626188a9_21 false false false false false true, check_cb0b626188a9_21 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十七条　对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关专工委对分送的规范性文件一般应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_cb0b626188a9_27 := remaining .day 30
theorem rule_cb0b626188a9_27 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb0b626188a9_27 .day 29, check_cb0b626188a9_27 .day 30, check_cb0b626188a9_27 .day 31, check_cb0b626188a9_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十八条　备案审查工作机构负责对审查要求、审查建议进行接收、登记。对属于本级人大常委会审查范围的审查要求、审查建议，备案审查工作机构应当及时组织研究处理，必要时，送相关专工委进行审查，提出意见。
审查要求、审查建议内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_cb0b626188a9_28 := remaining .workday 5
theorem rule_cb0b626188a9_28 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cb0b626188a9_28 .workday 4, check_cb0b626188a9_28 .workday 5, check_cb0b626188a9_28 .workday 6, check_cb0b626188a9_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十九条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_cb0b626188a9_29 := remaining .day 10
theorem rule_cb0b626188a9_29 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cb0b626188a9_29 .day 9, check_cb0b626188a9_29 .day 10, check_cb0b626188a9_29 .day 11, check_cb0b626188a9_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第三十四条　经沟通，制定机关不同意修改、废止规范性文件或者未提出书面处理计划的，备案审查工作机构应当提出建议修改或者废止规范性文件的书面审查意见。
制定机关在收到书面审查意见之日起三十日内提出修改或者废止的书面处理意见，并反馈备案审查工作机构；逾期未报送书面处理意见的，备案审查工作机构可以督促制定机关，要求其限期报送。
日数余量 · 「三十日内」
-/
def check_cb0b626188a9_34 := remaining .day 30
theorem rule_cb0b626188a9_34 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb0b626188a9_34 .day 29, check_cb0b626188a9_34 .day 30, check_cb0b626188a9_34 .day 31, check_cb0b626188a9_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第三十五条　制定机关自行修改或者废止规范性文件、按照书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送人大常委会备案。
日数余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def check_cb0b626188a9_35 := remaining .day 30
theorem rule_cb0b626188a9_35 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb0b626188a9_35 .day 29, check_cb0b626188a9_35 .day 30, check_cb0b626188a9_35 .day 31, check_cb0b626188a9_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第三十七条　经人大常委会会议审议，认为规范性文件应予以撤销的，应当作出撤销决定并向社会公布。
人大常委会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人大常委会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_cb0b626188a9_37 := remaining .day 30
theorem rule_cb0b626188a9_37 (used : Nat) :
    (∃ r : Int, check_cb0b626188a9_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb0b626188a9_37 .day 29, check_cb0b626188a9_37 .day 30, check_cb0b626188a9_37 .day 31, check_cb0b626188a9_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1496b6826732_32 := reached 20240101
theorem rule_1496b6826732_32 (d : Nat) (h : check_1496b6826732_32 d) (later : Nat) (le : d ≤ later) :
    check_1496b6826732_32 later := reached_later h le
example : ¬ check_1496b6826732_32 20231231 ∧ check_1496b6826732_32 20240101 := by
  unfold check_1496b6826732_32 reached
  decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第三十六条　征收土地申请经依法批准后，县级以上人民政府应当自收到批准文件之日起十五个工作日内在政府网站、征收土地所在的乡（镇）政务公开栏和村务公开栏以及村民小组显著位置进行公告，公告时间不少于三十日。
公告内容包括批准征地机关、批准文号、征收土地的用途、权属、范围、面积以及征地补偿标准、征收时间、农业人员安置办法和办理征地补偿的期限等。
对个别未签订征地补偿安置协议的，县级以上人民政府在土地征收公告期满后，应当依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定，并依法组织实施。
工作日数余量 · 「自收到批准文件之日起十五个工作日内」
-/
def check_818527fe48c0_36 := remaining .workday 15
theorem rule_818527fe48c0_36 (used : Nat) :
    (∃ r : Int, check_818527fe48c0_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_818527fe48c0_36 .workday 14, check_818527fe48c0_36 .workday 15, check_818527fe48c0_36 .workday 16, check_818527fe48c0_36 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第六十条　未经批准或者采取欺骗手段骗取批准，非法占用土地的，依照《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》给予处罚。其中，罚款按照下列标准执行：
（一）占用永久基本农田的，处每平方米五百元以上一千元以下罚款；
（二）占用永久基本农田以外的耕地的，处每平方米三百元以上五百元以下罚款；
（三）占用其他土地的，处每平方米一百元以上三百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_818527fe48c0_60 := inBand 50000 100000
theorem rule_818527fe48c0_60 (fen : Nat) :
    check_818527fe48c0_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_818527fe48c0_60 49999, check_818527fe48c0_60 50000, check_818527fe48c0_60 100000, check_818527fe48c0_60 100001) =
    (false, true, true, false) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第六十三条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_818527fe48c0_63 := reached 20230201
theorem rule_818527fe48c0_63 (d : Nat) (h : check_818527fe48c0_63 d) (later : Nat) (le : d ≤ later) :
    check_818527fe48c0_63 later := reached_later h le
example : ¬ check_818527fe48c0_63 20230131 ∧ check_818527fe48c0_63 20230201 := by
  unfold check_818527fe48c0_63 reached
  decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第六十五条　拟列入年度立法计划的立法项目，应当开展立法项目评估。常务委员会法制工作机构会同法制委员会，充分征求有关专门委员会、常务委员会工作机构和省人民政府法制机构等有关方面的意见，结合立法项目评估情况，提出年度立法计划草案。
有下列情形之一的，不予列入年度立法计划：
（一）不属于地方立法权限的；
（二）不适应本省经济社会发展和全面深化改革要求的；
（三）立法时机不成熟的；
（四）有重大问题未协调一致等其他重大原因可能影响立法项目完成的。
任一情形 · 「有下列情形之一的，不予列入年度立法计划：」
-/
def check_cd18224d19e5_65 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd18224d19e5_65 (x1 x2 x3 x4 : Bool) :
    check_cd18224d19e5_65 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd18224d19e5_65, and_assoc]
example : (check_cd18224d19e5_65 false false false false, check_cd18224d19e5_65 false false false true, check_cd18224d19e5_65 true false false false) =
    (false, true, true) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十一条　违反本条例第十三条规定，未经批准、授权或者备案擅自设立地方金融组织或者非法从事地方金融组织业务活动的，责令停止经营，没收违法所得，处违法所得三倍以上五倍以下罚款；没有违法所得或者违法所得不足五万元的，处五万元以上二十万元以下罚款。
违反本条例第十三条规定，地方金融组织变更相关事项，未按照国家有关规定办理批准、授权或者备案等手续的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3654ed5b08b4_41 := inBand 5000000 20000000
theorem rule_3654ed5b08b4_41 (fen : Nat) :
    check_3654ed5b08b4_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3654ed5b08b4_41 4999999, check_3654ed5b08b4_41 5000000, check_3654ed5b08b4_41 20000000, check_3654ed5b08b4_41 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十二条　违反本条例第十五条、第十七条、第十八条规定，地方金融组织有下列情形之一的，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿：
（一）未按照规定执行风险管理、内部控制、资产质量、风险准备、风险集中、关联交易、资产流动性等业务规则和管理制度的；
（二）未按照规定披露信息的；
（三）披露的信息不符合要求的；
（四）未按照规定提示风险的；
（五）设置违反公平原则交易条件的；
（六）违背金融消费者意愿捆绑搭售产品或者服务的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3654ed5b08b4_42 := inBand 5000000 20000000
theorem rule_3654ed5b08b4_42 (fen : Nat) :
    check_3654ed5b08b4_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3654ed5b08b4_42 4999999, check_3654ed5b08b4_42 5000000, check_3654ed5b08b4_42 20000000, check_3654ed5b08b4_42 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十四条　违反本条例第二十一条规定，地方金融组织从事下列活动之一的，责令限期改正，处五十万元以上一百万元以下罚款，没收违法所得；逾期不改正的，责令停业整顿；情节严重的，依法吊销其经营许可证：
（一）超出核准业务范围开展金融业务的；
（二）采用虚假、欺诈、隐瞒、引人误解等方式开展营销宣传的；
（三）涂改、倒卖、出租、出借经营许可证，或者以其他形式非法转让经营许可证的；
（四）非法受托投资、自营或者受托发放贷款的；
（五）以暴力、威胁或者其他非法手段进行债务催收的；
（六）法律法规和国家规定禁止从事的其他活动。 
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_3654ed5b08b4_44 := inBand 50000000 100000000
theorem rule_3654ed5b08b4_44 (fen : Nat) :
    check_3654ed5b08b4_44 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_3654ed5b08b4_44 49999999, check_3654ed5b08b4_44 50000000, check_3654ed5b08b4_44 100000000, check_3654ed5b08b4_44 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十五条　违反本条例第二十七条规定，地方金融组织拒绝、阻碍监督检查或者转移、隐匿、损毁相关材料的，责令限期改正，处二十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，依法吊销其经营许可证。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_3654ed5b08b4_45 := inBand 20000000 50000000
theorem rule_3654ed5b08b4_45 (fen : Nat) :
    check_3654ed5b08b4_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_3654ed5b08b4_45 19999999, check_3654ed5b08b4_45 20000000, check_3654ed5b08b4_45 50000000, check_3654ed5b08b4_45 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十六条　违反本条例第三十四条第一款规定，发生风险事件时，地方金融组织未按照规定报告或者采取相应措施的，责令限期改正，处五万元以上二十万元以下罚款；逾期不改正的，责令停业整顿；情节严重的，依法吊销其经营许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3654ed5b08b4_46 := inBand 5000000 20000000
theorem rule_3654ed5b08b4_46 (fen : Nat) :
    check_3654ed5b08b4_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3654ed5b08b4_46 4999999, check_3654ed5b08b4_46 5000000, check_3654ed5b08b4_46 20000000, check_3654ed5b08b4_46 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第五十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_3654ed5b08b4_51 := reached 20220101
theorem rule_3654ed5b08b4_51 (d : Nat) (h : check_3654ed5b08b4_51 d) (later : Nat) (le : d ≤ later) :
    check_3654ed5b08b4_51 later := reached_later h le
example : ¬ check_3654ed5b08b4_51 20211231 ∧ check_3654ed5b08b4_51 20220101 := by
  unfold check_3654ed5b08b4_51 reached
  decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文
第三十九条　违反本条例第二十三条规定，地方铁路企业不执行设备养护维修的标准和规定的，由地方铁路管理机构责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3e23d8a78fae_39 := inBand 1000000 3000000
theorem rule_3e23d8a78fae_39 (fen : Nat) :
    check_3e23d8a78fae_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3e23d8a78fae_39 999999, check_3e23d8a78fae_39 1000000, check_3e23d8a78fae_39 3000000, check_3e23d8a78fae_39 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文
第四十条　违反本条例第三十四条规定，地方铁路企业不落实安全制度，不及时排查、处理事故隐患的，由地方铁路管理机构责令改正；逾期不改正的，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3e23d8a78fae_40 := inBand 2000000 10000000
theorem rule_3e23d8a78fae_40 (fen : Nat) :
    check_3e23d8a78fae_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3e23d8a78fae_40 1999999, check_3e23d8a78fae_40 2000000, check_3e23d8a78fae_40 10000000, check_3e23d8a78fae_40 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文
第四十五条　违反本条例第十九条规定，在地质灾害危险区内实施可能引发地质灾害行为的，由县级以上地方人民政府国土资源主管部门责令停止违法行为，对单位处以5万元以上10万元以下的罚款，对个人处以1万元以上3万元以下的罚款；已经造成严重后果的，对单位处以10万元以上20万元以下的罚款，对个人处以3万元以上5万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_2d8205710ad5_45 := inBand 5000000 10000000
theorem rule_2d8205710ad5_45 (fen : Nat) :
    check_2d8205710ad5_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2d8205710ad5_45 4999999, check_2d8205710ad5_45 5000000, check_2d8205710ad5_45 10000000, check_2d8205710ad5_45 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文
第四十六条　违反本条例第二十四条第一款、第二十八条第三款规定，建设单位有下列行为之一的，由县级以上地方人民政府国土资源主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，处以10万元以上30万元以下的罚款；造成严重后果的，处以30万元以上50万元以下的罚款:
（一）未按规定对地质灾害易发区内建设工程进行地质灾害危险性评估的；
（二）地质灾害治理工程未经验收或者验收不合格，相关工程投入生产或者使用的。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_2d8205710ad5_46 := inBand 10000000 30000000
theorem rule_2d8205710ad5_46 (fen : Nat) :
    check_2d8205710ad5_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2d8205710ad5_46 9999999, check_2d8205710ad5_46 10000000, check_2d8205710ad5_46 30000000, check_2d8205710ad5_46 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第三十九条　市、镇规划区内的建设工程开工前，建设单位或者个人应当委托具有相应资质的测绘单位进行定位、放线。测绘单位应当按照建设工程规划许可证的要求实地放线、出具真实测量报告以及附图。
定位、放线后建设单位或者个人应当持书面申请、定位、放线测量报告等相关材料向城乡规划主管部门申请验线。地下管线工程应当在覆土前申请验线。城乡规划主管部门应当自接到书面申请之日起五日内现场核验放线情况。
日数余量 · 「自接到书面申请之日起五日内」
-/
def check_65f2c8c814b3_39 := remaining .day 5
theorem rule_65f2c8c814b3_39 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_65f2c8c814b3_39 .day 4, check_65f2c8c814b3_39 .day 5, check_65f2c8c814b3_39 .day 6, check_65f2c8c814b3_39 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十条　建设工程竣工验收前，建设单位或者个人应当持书面申请、竣工测绘报告等相关材料向县级以上人民政府城乡规划主管部门申请办理规划核实手续。城乡规划主管部门应当自接到申请之日起十个工作日内对建设工程是否符合规划条件予以核实，符合规划条件的出具认可文件，未经核实或者经核实不符合规划条件的，建设单位不得组织竣工验收，建设工程不得交付使用，有关部门不得办理房屋登记。
建设单位或者个人应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
利用已竣工验收的建设工程改建、扩建的，应当重新办理规划许可，未经规划许可、验收擅自改建、扩建的，不得办理房屋登记。
工作日数余量 · 「自接到申请之日起十个工作日内」
-/
def check_65f2c8c814b3_40 := remaining .workday 10
theorem rule_65f2c8c814b3_40 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_65f2c8c814b3_40 .workday 9, check_65f2c8c814b3_40 .workday 10, check_65f2c8c814b3_40 .workday 11, check_65f2c8c814b3_40 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十二条　按照国家规定需要有关部门批准、核准，以划拨方式提供国有土地使用权的建设项目，在报送有关部门批准或者核准前，应当按照下列程序办理选址意见书:
（一）建设单位应当持书面申请、拟建项目情况说明、现状地形图、选址论证报告等材料，向项目所在地县级以上人民政府城乡规划主管部门提出申请；
（二）需要上级城乡规划主管部门核发选址意见书的建设项目，经项目所在地城乡规划主管部门审查同意后，由建设单位报上级城乡规划主管部门；
（三）城乡规划主管部门应当自受理申请之日起二十个工作日内对建设项目是否符合有关法律、法规和城乡规划要求进行审查，符合要求的，应当核发选址意见书或者签署审查意见；不符合要求的，不予核发选址意见书或者签署审查意见，并书面通知建设单位。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_65f2c8c814b3_42 := remaining .workday 20
theorem rule_65f2c8c814b3_42 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f2c8c814b3_42 .workday 19, check_65f2c8c814b3_42 .workday 20, check_65f2c8c814b3_42 .workday 21, check_65f2c8c814b3_42 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十五条　在市、镇规划区内以划拨方式提供国有土地使用权的建设项目、在已取得国有土地使用权的划拨建设用地上拟改变原批准用途的建设项目，经有关部门依法批准、核准、备案后，应当按照下列程序申请核发建设用地规划许可证:
（一）建设单位持有关部门批准、核准、备案文件等材料，向项目所在地市、县人民政府城乡规划主管部门提出申请；
（二）城乡规划主管部门依据控制性详细规划，核定规划条件，及时告知建设单位该地块是否需要编制修建性详细规划；
（三）城乡规划主管部门应当自受理申请之日起二十个工作日内对建设项目是否符合有关法律、法规和城乡规划要求进行审查，符合要求的，核发建设用地规划许可证；不符合要求的，不予核发，并书面通知建设单位。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_65f2c8c814b3_45 := remaining .workday 20
theorem rule_65f2c8c814b3_45 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f2c8c814b3_45 .workday 19, check_65f2c8c814b3_45 .workday 20, check_65f2c8c814b3_45 .workday 21, check_65f2c8c814b3_45 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十六条　在市、镇规划区内以出让方式取得国有土地使用权的建设项目，应当按照下列程序领取建设用地规划许可证:
（一）建设单位或者个人持建设项目的批准、核准、备案文件和国有土地使用权出让合同等材料，向项目所在地市、县人民政府城乡规划主管部门申请；
（二）城乡规划主管部门依据控制性详细规划，核定国有土地使用权出让合同的规划条件，及时告知建设单位或者个人该地块是否需要编制修建性详细规划；
（三）城乡规划主管部门应当自受理申请之日起二十个工作日内对建设项目是否符合有关法律、法规和城乡规划要求进行审查，符合要求的，发放建设用地规划许可证；不符合要求的，不予发放，并书面通知建设单位或者个人。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_65f2c8c814b3_46 := remaining .workday 20
theorem rule_65f2c8c814b3_46 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f2c8c814b3_46 .workday 19, check_65f2c8c814b3_46 .workday 20, check_65f2c8c814b3_46 .workday 21, check_65f2c8c814b3_46 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十八条　因国家安全、文物保护、地质灾害或者国家、省、市（州）实施重点工程建设等原因，建设项目无法按照原规划条件建设，确需变更建设用地规划许可手续的，应当按照下列程序办理:
（一）建设单位或者个人应当持原建设用地规划许可证、现状地形图、国有土地使用权出让合同或者土地权属证明、变更情况说明和建设项目批准、核准、备案文件等材料，向项目所在地市、县人民政府城乡规划主管部门提出书面申请；
（二）符合有关法律、法规和城乡规划要求的，城乡规划主管部门应当按照法定程序重新提出规划条件，及时将依法变更后的规划条件通报同级国土资源主管部门并公示。建设单位或者个人应当将依法变更后的规划条件报有关国土资源主管部门备案。不符合要求的，城乡规划主管部门不予变更并书面通知建设单位或者个人。
（三）建设单位或者个人与国土资源主管部门重新签订国有土地使用权出让合同或者变更出让合同后，向项目所在地市、县人民政府城乡规划主管部门申请变更建设用地规划许可证，城乡规划主管部门应当自受理申请之日起二十个工作日内予以变更。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_65f2c8c814b3_48 := remaining .workday 20
theorem rule_65f2c8c814b3_48 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f2c8c814b3_48 .workday 19, check_65f2c8c814b3_48 .workday 20, check_65f2c8c814b3_48 .workday 21, check_65f2c8c814b3_48 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第四十九条　在市、镇规划区内国有土地上新建、扩建和改建建筑物、构筑物、道路、管线和其他工程设施的，应当按照下列程序办理建设工程规划许可证:
（一）建设单位或者个人持建设工程设计方案、土地使用权证或者土地权属证明文件等材料，向项目所在地市、县城乡规划主管部门提出申请。需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划；
（二）城乡规划主管部门应当自受理申请之日起二十个工作日内，对符合规划条件的，核发建设工程规划许可证；对不符合规划条件的，不予核发，并书面通知建设单位或者个人。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_65f2c8c814b3_49 := remaining .workday 20
theorem rule_65f2c8c814b3_49 (used : Nat) :
    (∃ r : Int, check_65f2c8c814b3_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f2c8c814b3_49 .workday 19, check_65f2c8c814b3_49 .workday 20, check_65f2c8c814b3_49 .workday 21, check_65f2c8c814b3_49 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第七十三条　建设单位或者个人未经城乡规划主管部门验线，擅自开工建设的，由城乡规划主管部门责令停止建设，并处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_65f2c8c814b3_73 := inBand 1000000 2000000
theorem rule_65f2c8c814b3_73 (fen : Nat) :
    check_65f2c8c814b3_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_65f2c8c814b3_73 999999, check_65f2c8c814b3_73 1000000, check_65f2c8c814b3_73 2000000, check_65f2c8c814b3_73 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第十二条　城市供热经营实行许可制度。热经营企业应当具备下列条件：
(一)有稳定、安全的热源；
(二)有与其经营规模相适应的资金；
(三)有健全的服务和安全管理制度；
(四)有具备相应从业资格的供热技术人员和安全管理人员；
(五)法律、法规规定的其他条件。
全部条件 · 「热经营企业应当具备下列条件：」
-/
def check_1e8b5130c80e_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1e8b5130c80e_12 (x1 x2 x3 x4 x5 : Bool) :
    check_1e8b5130c80e_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1e8b5130c80e_12, and_assoc]
example : (check_1e8b5130c80e_12 true true true true true, check_1e8b5130c80e_12 true true true true false, check_1e8b5130c80e_12 false true true true true) =
    (true, false, false) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第十九条　热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自转让、移交、接管供热设施、供热区域；
（五）对供热设施不履行养护、维修和更新改造义务；
（六）供热设施不符合环保、节能、安全技术规范和标准要求；
（七）法律、法规禁止的其他行为。
禁止行为 · 「热经营企业不得有下列行为：」
-/
def check_1e8b5130c80e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1e8b5130c80e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1e8b5130c80e_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1e8b5130c80e_19, and_assoc]
example : (check_1e8b5130c80e_19 false false false false false false false, check_1e8b5130c80e_19 false false false false false false true, check_1e8b5130c80e_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第二十条　用户不得有下列行为：
(一)擅自增挂暖气片；
(二)擅自增加水循环设施；
(三)擅自排水放热；
(四)擅自改变热用途；
(五)阻碍热经营企业对供热设施进行维护、管理。
禁止行为 · 「用户不得有下列行为：」
-/
def check_1e8b5130c80e_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e8b5130c80e_20 (x1 x2 x3 x4 x5 : Bool) :
    check_1e8b5130c80e_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e8b5130c80e_20, and_assoc]
example : (check_1e8b5130c80e_20 false false false false false, check_1e8b5130c80e_20 false false false false true, check_1e8b5130c80e_20 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第三十五条　用户违反本条例第二十条第二项、第三项、第四项规定，擅自增加水循环设施、擅自排水放热或者擅自改变热用途的，由县级以上人民政府城市供热主管部门给予警告，并责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下的罚款，对单位处以三千元以上一万元以下的罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_1e8b5130c80e_35 := inBand 50000 300000
theorem rule_1e8b5130c80e_35 (fen : Nat) :
    check_1e8b5130c80e_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_1e8b5130c80e_35 49999, check_1e8b5130c80e_35 50000, check_1e8b5130c80e_35 300000, check_1e8b5130c80e_35 300001) =
    (false, true, true, false) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第三十六条　用户违反本条例第二十八条规定，故意损坏或者擅自拆改、移动公共供热设施的，由县级以上人民政府城市供热主管部门责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下的罚款，对单位处以三千元以上一万元以下的罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_1e8b5130c80e_36 := inBand 50000 300000
theorem rule_1e8b5130c80e_36 (fen : Nat) :
    check_1e8b5130c80e_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_1e8b5130c80e_36 49999, check_1e8b5130c80e_36 50000, check_1e8b5130c80e_36 300000, check_1e8b5130c80e_36 300001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第四十八条　乘客应当文明乘车，不得吸烟、乱扔东西和污损车内设施。
有下列情形之一的，出租汽车驾驶员可以拒绝其乘车：
（一）在禁止停车的路段要求乘车的；
（二）无看护陪同的醉酒者或者精神病患者要求乘车的；
（三）携带易燃、易爆、有毒等危险物品要求乘车的；
（四）乘客的要求违反交通管理、治安管理法律法规的。
任一情形 · 「有下列情形之一的，出租汽车驾驶员可以拒绝其乘车：」
-/
def check_4f7b9d5e80c3_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f7b9d5e80c3_48 (x1 x2 x3 x4 : Bool) :
    check_4f7b9d5e80c3_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f7b9d5e80c3_48, and_assoc]
example : (check_4f7b9d5e80c3_48 false false false false, check_4f7b9d5e80c3_48 false false false true, check_4f7b9d5e80c3_48 true false false false) =
    (false, true, true) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第四十九条　乘客应当按照规定标准支付车费和过桥、过路、过渡、停车等费用。
有下列情形之一的，乘客可以拒绝支付车费：
（一）未按照规定使用计价器的；
（二）未向乘客出具客运出租汽车专用票据或者高于计价器显示金额收费的；
（三）中途拒绝服务或者在基础里程内因故未完成运送服务的；
（四）未经乘客同意，搭载他人乘车的。
任一情形 · 「有下列情形之一的，乘客可以拒绝支付车费：」
-/
def check_4f7b9d5e80c3_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f7b9d5e80c3_49 (x1 x2 x3 x4 : Bool) :
    check_4f7b9d5e80c3_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f7b9d5e80c3_49, and_assoc]
example : (check_4f7b9d5e80c3_49 false false false false, check_4f7b9d5e80c3_49 false false false true, check_4f7b9d5e80c3_49 true false false false) =
    (false, true, true) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第五十九条　擅自从事城市公共汽电车客运线路运营的，由城市交通运输主管部门责令停止运营，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下的罚款。
城市公共汽电车客运经营者将其运营的城市公共汽电车客运线路转让、出租或者变相转让、出租给他人运营的，由城市交通运输主管部门责令改正，并依照前款规定处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4f7b9d5e80c3_59 := inBand 1000000 5000000
theorem rule_4f7b9d5e80c3_59 (fen : Nat) :
    check_4f7b9d5e80c3_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4f7b9d5e80c3_59 999999, check_4f7b9d5e80c3_59 1000000, check_4f7b9d5e80c3_59 5000000, check_4f7b9d5e80c3_59 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十条　城市公共汽电车客运经营者有下列行为之一的，由城市交通运输主管部门责令改正；拒不改正的，处一万元以上五万元以下的罚款：
（一）擅自变更运营线路、停靠站点、运营时间的；
（二）运营车辆不能正常行驶时，未安排乘客免费换乘同线路同方向车辆或者后续车辆拒载的；
（三）运营车辆未参加定期检查或者定期检查不合格继续运营的；
（四）运营时甩客、站外上下客、滞站揽客、拒绝持优惠凭证乘客乘车的；
（五）城市公共汽电车遇有抢险救灾和突发事件等特殊情况，不服从当地人民政府指挥调度的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4f7b9d5e80c3_60 := inBand 1000000 5000000
theorem rule_4f7b9d5e80c3_60 (fen : Nat) :
    check_4f7b9d5e80c3_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4f7b9d5e80c3_60 999999, check_4f7b9d5e80c3_60 1000000, check_4f7b9d5e80c3_60 5000000, check_4f7b9d5e80c3_60 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十一条　城市公共汽电车客运经营者擅自中断运营服务的，由城市交通运输主管部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_4f7b9d5e80c3_61 := inBand 5000000 20000000
theorem rule_4f7b9d5e80c3_61 (fen : Nat) :
    check_4f7b9d5e80c3_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4f7b9d5e80c3_61 4999999, check_4f7b9d5e80c3_61 5000000, check_4f7b9d5e80c3_61 20000000, check_4f7b9d5e80c3_61 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十二条　城市公共汽电车客运经营者未经城市人民政府同意终止运营服务的，由城市交通运输主管部门责令改正；拒不改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4f7b9d5e80c3_62 := inBand 10000000 50000000
theorem rule_4f7b9d5e80c3_62 (fen : Nat) :
    check_4f7b9d5e80c3_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4f7b9d5e80c3_62 9999999, check_4f7b9d5e80c3_62 10000000, check_4f7b9d5e80c3_62 50000000, check_4f7b9d5e80c3_62 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十三条　未取得相应出租汽车客运许可或者涂改、伪造相应出租汽车客运许可，从事出租汽车客运经营活动的，由城市交通运输主管部门责令停止违法行为，并对经营者处五千元以上一万元以下的罚款；情节严重的，处一万元以上二万元以下的罚款。
无运营许可的车辆安装出租汽车标志、标识的，由城市交通运输主管部门予以没收。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4f7b9d5e80c3_63 := inBand 500000 1000000
theorem rule_4f7b9d5e80c3_63 (fen : Nat) :
    check_4f7b9d5e80c3_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4f7b9d5e80c3_63 499999, check_4f7b9d5e80c3_63 500000, check_4f7b9d5e80c3_63 1000000, check_4f7b9d5e80c3_63 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十四条　出租汽车客运经营者有下列行为之一的，由城市交通运输主管部门责令限期改正，并处五千元以上一万元以下的罚款；逾期未改正的，吊销许可：
（一）非法转让出租汽车运营许可的；
（二）擅自变更出租汽车经营方案的；
（三）擅自暂停、终止经营的；
（四）批准暂停期间，擅自从事经营活动的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4f7b9d5e80c3_64 := inBand 500000 1000000
theorem rule_4f7b9d5e80c3_64 (fen : Nat) :
    check_4f7b9d5e80c3_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4f7b9d5e80c3_64 499999, check_4f7b9d5e80c3_64 500000, check_4f7b9d5e80c3_64 1000000, check_4f7b9d5e80c3_64 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十五条　出租汽车客运经营者使用无运营证，擅自改装、或者定期检查不合格的车辆运营的，由城市交通运输主管部门责令限期改正，并处五千元以上一万元以下的罚款；情节严重的，可以吊销许可。
使用报废车辆从事出租汽车运营的，由城市交通运输主管部门暂扣车辆，移交公安机关处理，并对驾驶员处一千元以上三千元以下的罚款；情节严重的，可以吊销从业资格证。对经营者处一万元以上三万元以下的罚款；情节严重的，可以吊销出租汽车运营许可。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4f7b9d5e80c3_65 := inBand 500000 1000000
theorem rule_4f7b9d5e80c3_65 (fen : Nat) :
    check_4f7b9d5e80c3_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4f7b9d5e80c3_65 499999, check_4f7b9d5e80c3_65 500000, check_4f7b9d5e80c3_65 1000000, check_4f7b9d5e80c3_65 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
