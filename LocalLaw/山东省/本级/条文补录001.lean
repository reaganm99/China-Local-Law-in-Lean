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

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文
第五十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_4568229a5cfb_59 := reached 20210101
theorem rule_4568229a5cfb_59 (d : Nat) (h : check_4568229a5cfb_59 d) (later : Nat) (le : d ≤ later) :
    check_4568229a5cfb_59 later := reached_later h le
example : ¬ check_4568229a5cfb_59 20201231 ∧ check_4568229a5cfb_59 20210101 := by
  unfold check_4568229a5cfb_59 reached
  decide

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文
第三十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e0c05f06098e_33 := reached 20260101
theorem rule_e0c05f06098e_33 (d : Nat) (h : check_e0c05f06098e_33 d) (later : Nat) (le : d ≤ later) :
    check_e0c05f06098e_33 later := reached_later h le
example : ¬ check_e0c05f06098e_33 20251231 ∧ check_e0c05f06098e_33 20260101 := by
  unfold check_e0c05f06098e_33 reached
  decide

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文
第三十二条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_600ca6f4045e_32 := reached 20211201
theorem rule_600ca6f4045e_32 (d : Nat) (h : check_600ca6f4045e_32 d) (later : Nat) (le : d ≤ later) :
    check_600ca6f4045e_32 later := reached_later h le
example : ¬ check_600ca6f4045e_32 20211130 ∧ check_600ca6f4045e_32 20211201 := by
  unfold check_600ca6f4045e_32 reached
  decide

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文
第五十九条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_6e5a65df1ffb_59 := reached 20230801
theorem rule_6e5a65df1ffb_59 (d : Nat) (h : check_6e5a65df1ffb_59 d) (later : Nat) (le : d ≤ later) :
    check_6e5a65df1ffb_59 later := reached_later h le
example : ¬ check_6e5a65df1ffb_59 20230731 ∧ check_6e5a65df1ffb_59 20230801 := by
  unfold check_6e5a65df1ffb_59 reached
  decide

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文
第三十条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_4b1bbe0b176b_30 := reached 20200801
theorem rule_4b1bbe0b176b_30 (d : Nat) (h : check_4b1bbe0b176b_30 d) (later : Nat) (le : d ≤ later) :
    check_4b1bbe0b176b_30 later := reached_later h le
example : ¬ check_4b1bbe0b176b_30 20200731 ∧ check_4b1bbe0b176b_30 20200801 := by
  unfold check_4b1bbe0b176b_30 reached
  decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第十五条　设立人力资源服务机构（职业中介机构、人才中介服务机构），应当取得人力资源服务许可，并在许可范围内开展活动。
取得人力资源服务许可应当具备下列条件：
（一）有明确的章程和管理制度；
（二）有与其业务范围和规模相适应的场所、设施和三名以上专职工作人员；
（三）法律、法规规定的其他条件。
全部条件 · 「取得人力资源服务许可应当具备下列条件：」
-/
def check_f5bceec54f28_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_f5bceec54f28_15 (x1 x2 x3 : Bool) :
    check_f5bceec54f28_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_f5bceec54f28_15, and_assoc]
example : (check_f5bceec54f28_15 true true true, check_f5bceec54f28_15 true true false, check_f5bceec54f28_15 false true true) =
    (true, false, false) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第十七条　设区的市或者县(市、区)人民政府人力资源社会保障部门，应当自受理行政许可申请之日起十五个工作日内作出决定；对符合条件的，依法作出准予行政许可的书面决定，同时向申请人颁发人力资源服务许可证，注明许可范围；对不符合条件的，依法作出不予行政许可的书面决定，说明理由，并告知申请人享有依法申请行政复议或者提起行政诉讼的权利。
工作日数余量 · 「自受理行政许可申请之日起十五个工作日内」
-/
def check_f5bceec54f28_17 := remaining .workday 15
theorem rule_f5bceec54f28_17 (used : Nat) :
    (∃ r : Int, check_f5bceec54f28_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f5bceec54f28_17 .workday 14, check_f5bceec54f28_17 .workday 15, check_f5bceec54f28_17 .workday 16, check_f5bceec54f28_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第二十四条　人力资源服务机构举办人力资源交流会，应当按照有关规定提前制定活动方案，核实招聘单位的资质证明和招聘资料，并向社会公布交流会信息。
人力资源服务机构应当自交流会结束之日起十五个工作日内，向举办地的县（市、区）人民政府人力资源社会保障部门报告交流会举办情况。
工作日数余量 · 「自交流会结束之日起十五个工作日内」
-/
def check_f5bceec54f28_24 := remaining .workday 15
theorem rule_f5bceec54f28_24 (used : Nat) :
    (∃ r : Int, check_f5bceec54f28_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f5bceec54f28_24 .workday 14, check_f5bceec54f28_24 .workday 15, check_f5bceec54f28_24 .workday 16, check_f5bceec54f28_24 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第二十八条　人力资源服务机构不得有下列行为：
（一）提供虚假求职和招聘信息；
（二）发布包含歧视性内容的招聘信息；
（三）为无合法身份证件的求职者或者无合法证照的用人单位提供人力资源服务；
（四）介绍未满十六周岁的未成年人就业；
（五）介绍求职者从事法律、法规禁止的职业；
（六）扣押求职者的居民身份证和其他证件，或者向求职者收取押金；
（七）未经求职者、用人单位同意公开其信息，或者出售、非法向他人提供求职者、用人单位信息；
（八）伪造、涂改、转让人力资源服务许可证；
（九）以欺骗、贿赂等不正当手段取得人力资源服务许可；
（十）以胁迫、欺诈等方式提供人力资源服务；
（十一）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构不得有下列行为：」
-/
def check_f5bceec54f28_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_f5bceec54f28_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_f5bceec54f28_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_f5bceec54f28_28, and_assoc]
example : (check_f5bceec54f28_28 false false false false false false false false false false false, check_f5bceec54f28_28 false false false false false false false false false false true, check_f5bceec54f28_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第四十四条　违反本条例规定，未取得人力资源服务许可从事职业中介或者人才中介活动，擅自扩大许可范围的，由县级以上人民政府人力资源社会保障部门责令停止违法行为，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f5bceec54f28_44 := inBand 1000000 5000000
theorem rule_f5bceec54f28_44 (fen : Nat) :
    check_f5bceec54f28_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f5bceec54f28_44 999999, check_f5bceec54f28_44 1000000, check_f5bceec54f28_44 5000000, check_f5bceec54f28_44 5000001) =
    (false, true, true, false) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第四十六条　违反本条例规定，人力资源服务机构提供虚假求职和招聘信息，为无合法证照的用人单位提供人力资源服务，介绍求职者从事法律、法规禁止的职业，伪造、涂改、转让人力资源服务许可证的，由县级以上人民政府人力资源社会保障部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f5bceec54f28_46 := inBand 1000000 5000000
theorem rule_f5bceec54f28_46 (fen : Nat) :
    check_f5bceec54f28_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f5bceec54f28_46 999999, check_f5bceec54f28_46 1000000, check_f5bceec54f28_46 5000000, check_f5bceec54f28_46 5000001) =
    (false, true, true, false) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第四十七条　违反本条例规定，用人单位提供虚假招聘信息的，由县级以上人民政府人力资源社会保障部门责令改正，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_f5bceec54f28_47 := inBand 300000 3000000
theorem rule_f5bceec54f28_47 (fen : Nat) :
    check_f5bceec54f28_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f5bceec54f28_47 299999, check_f5bceec54f28_47 300000, check_f5bceec54f28_47 3000000, check_f5bceec54f28_47 3000001) =
    (false, true, true, false) := by decide

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文
第十二条　人工影响天气作业应当由人工影响天气作业单位依法实施。
人工影响天气作业单位应当具备下列条件：
（一）有符合国家技术标准和要求的作业设备；
（二）有符合安全管理规定的作业设备库房、弹药临时储存场所等设施；
（三）有经过专业培训合格的作业指挥、操作等作业人员；
（四）有完善的作业安全管理制度和作业设备的维护、运输、储存、保管等制度；
（五）省气象主管机构规定的其他条件。
全部条件 · 「人工影响天气作业单位应当具备下列条件：」
-/
def check_15bfaf706842_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_15bfaf706842_12 (x1 x2 x3 x4 x5 : Bool) :
    check_15bfaf706842_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_15bfaf706842_12, and_assoc]
example : (check_15bfaf706842_12 true true true true true, check_15bfaf706842_12 true true true true false, check_15bfaf706842_12 false true true true true) =
    (true, false, false) := by decide

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文
第三十五条　违反本条例规定，侵占人工影响天气作业场地或者损毁、擅自移动人工影响天气作业设施、设备的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对违法个人处五百元以上一千元以下罚款，对违法单位处一万元以上五万元以下罚款；造成损害的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_15bfaf706842_35 := inBand 50000 100000
theorem rule_15bfaf706842_35 (fen : Nat) :
    check_15bfaf706842_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_15bfaf706842_35 49999, check_15bfaf706842_35 50000, check_15bfaf706842_35 100000, check_15bfaf706842_35 100001) =
    (false, true, true, false) := by decide

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文
第三十六条　违反本条例规定，人工影响天气作业单位未按照规定建立作业档案的，由县级以上气象主管机构责令限期改正，给予警告；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_15bfaf706842_36 := inBand 200000 500000
theorem rule_15bfaf706842_36 (fen : Nat) :
    check_15bfaf706842_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_15bfaf706842_36 199999, check_15bfaf706842_36 200000, check_15bfaf706842_36 500000, check_15bfaf706842_36 500001) =
    (false, true, true, false) := by decide

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文
第三十八条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_15bfaf706842_38 := reached 20221001
theorem rule_15bfaf706842_38 (d : Nat) (h : check_15bfaf706842_38 d) (later : Nat) (le : d ≤ later) :
    check_15bfaf706842_38 later := reached_later h le
example : ¬ check_15bfaf706842_38 20220930 ∧ check_15bfaf706842_38 20221001 := by
  unfold check_15bfaf706842_38 reached
  decide

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文
第六十条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_1322f8e03c76_60 := reached 20200601
theorem rule_1322f8e03c76_60 (d : Nat) (h : check_1322f8e03c76_60 d) (later : Nat) (le : d ≤ later) :
    check_1322f8e03c76_60 later := reached_later h le
example : ¬ check_1322f8e03c76_60 20200531 ∧ check_1322f8e03c76_60 20200601 := by
  unfold check_1322f8e03c76_60 reached
  decide

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文
第三十条　地方性法规通过后十五日内，听证机构应当将意见采纳情况通过信函、电话、传真、电子邮件等方式向陈述人和报名但是未被确定参加立法听证会的公民、法人和其他组织作出反馈，或者通过山东人大门户网站作出综合反馈。
日数余量 · 「十五日内」
-/
def check_a853768c455c_30 := remaining .day 15
theorem rule_a853768c455c_30 (used : Nat) :
    (∃ r : Int, check_a853768c455c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a853768c455c_30 .day 14, check_a853768c455c_30 .day 15, check_a853768c455c_30 .day 16, check_a853768c455c_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文
第二十四条　本规定自2019年1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_015d39ae1895_24 := reached 20190101
theorem rule_015d39ae1895_24 (d : Nat) (h : check_015d39ae1895_24 d) (later : Nat) (le : d ≤ later) :
    check_015d39ae1895_24 later := reached_later h le
example : ¬ check_015d39ae1895_24 20181231 ∧ check_015d39ae1895_24 20190101 := by
  unfold check_015d39ae1895_24 reached
  decide

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文
第三十六条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_c5d6378a7c8d_36 := reached 20180301
theorem rule_c5d6378a7c8d_36 (d : Nat) (h : check_c5d6378a7c8d_36 d) (later : Nat) (le : d ≤ later) :
    check_c5d6378a7c8d_36 later := reached_later h le
example : ¬ check_c5d6378a7c8d_36 20180228 ∧ check_c5d6378a7c8d_36 20180301 := by
  unfold check_c5d6378a7c8d_36 reached
  decide

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文
第二十一条　除法律、法规明确规定外，任何单位和个人不得有下列行为：
（一）强制或者变相强制企业参加各类评比、达标、升级、排序、认证和表彰等活动并收取费用；
（二）强制或者变相强制企业接受有偿宣传、征订报刊、图书、音像资料；
（三）强制或者变相强制企业参加各类社会团体，提供会费、活动经费及其他赞助，参加保险；
（四）违反规定要求企业接受指定培训、指定服务或者购买指定产品；
（五）干涉企业合法用工自主权；
（六）未经企业允许，公开企业核心技术和涉及企业商业秘密的信息；
（七）强制或者变相强制企业为其他经济组织的金融借款提供信用担保，或者以企业名义借款给其他经济组织使用，造成企业经营风险；
（八）强制或者变相强制企业在接受有关专项性、阶段性监督检查时暂停法律、法规许可的正常生产经营活动；
（九）向企业摊派、索要赞助以及强制企业捐赠捐献；
（十）其他侵害企业合法权益的行为。
禁止行为 · 「除法律、法规明确规定外，任何单位和个人不得有下列行为：」
-/
def check_369c706ad985_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_369c706ad985_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_369c706ad985_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_369c706ad985_21, and_assoc]
example : (check_369c706ad985_21 false false false false false false false false false false, check_369c706ad985_21 false false false false false false false false false true, check_369c706ad985_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第二十七条　企业及其工作人员违反本条例规定，有下列情形之一的，工会或者有关当事人有权要求县级以上人民政府以及有关部门依法处理：
（一）妨碍、阻挠职工依法行使民主管理、民主决策、民主监督权利的；
（二）拒不建立职工代表大会制度的；
（三）不按规定召开职工代表大会的；
（四）应当提交职工代表大会审议的事项而不提交的；
（五）拒不执行职工代表大会决议、决定的；
（六）打击报复职工代表的；
（七）违法与职工代表解除劳动合同的；
（八）违反本条例规定的其他行为。
任一情形 · 「企业及其工作人员违反本条例规定，有下列情形之一的，工会或者有关当事人有权要求县级以上人民政府以及有关部门依法处理：」
-/
def check_fcd91a0acfee_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fcd91a0acfee_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fcd91a0acfee_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fcd91a0acfee_27, and_assoc]
example : (check_fcd91a0acfee_27 false false false false false false false false, check_fcd91a0acfee_27 false false false false false false false true, check_fcd91a0acfee_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第三十二条　本条例自2006年1月1日起施行。
施行日 · 「本条例自2006年1月1日起施行。」
-/
def check_fcd91a0acfee_32 := reached 20060101
theorem rule_fcd91a0acfee_32 (d : Nat) (h : check_fcd91a0acfee_32 d) (later : Nat) (le : d ≤ later) :
    check_fcd91a0acfee_32 later := reached_later h le
example : ¬ check_fcd91a0acfee_32 20051231 ∧ check_fcd91a0acfee_32 20060101 := by
  unfold check_fcd91a0acfee_32 reached
  decide

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文
第二十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_6418edba96e6_22 := reached 20250701
theorem rule_6418edba96e6_22 (d : Nat) (h : check_6418edba96e6_22 d) (later : Nat) (le : d ≤ later) :
    check_6418edba96e6_22 later := reached_later h le
example : ¬ check_6418edba96e6_22 20250630 ∧ check_6418edba96e6_22 20250701 := by
  unfold check_6418edba96e6_22 reached
  decide

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文
第四十一条　违反本条例，有下列行为之一的，由教育行政部门责令其限期改正，并根据情节对直接责任人员给予批评教育或者行政处分：
（一）未按照规定开设或者随意停止体育课的；
（二）未保证学生每天在校期间1小时体育活动时间的；
（三）将学校体育场地设施挪作他用的。
任一情形 · 「违反本条例，有下列行为之一的，由教育行政部门责令其限期改正，并根据情节对直接责任人员给予批评教育或者行政处分：」
-/
def check_3c17d88d1e05_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3c17d88d1e05_41 (x1 x2 x3 : Bool) :
    check_3c17d88d1e05_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3c17d88d1e05_41, and_assoc]
example : (check_3c17d88d1e05_41 false false false, check_3c17d88d1e05_41 false false true, check_3c17d88d1e05_41 true false false) =
    (false, true, true) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第二十八条　供热企业应当实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班。
用户有权就供热收费、供热服务等事项向供热企业查询、投诉，供热企业应当在三日内予以答复。
供热企业的工作人员上门服务时，应当佩带统一标志，文明服务，用户应当予以配合。
日数余量 · 「三日内」
-/
def check_a01acc47c94e_28 := remaining .day 3
theorem rule_a01acc47c94e_28 (used : Nat) :
    (∃ r : Int, check_a01acc47c94e_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a01acc47c94e_28 .day 2, check_a01acc47c94e_28 .day 3, check_a01acc47c94e_28 .day 4, check_a01acc47c94e_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十二条　违反本条例规定，供热企业、房地产开发企业等建设单位未按照规定安装供热系统调控装置、用热计量装置和室内温度调控装置的，由住房城乡建设主管部门责令改正，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_a01acc47c94e_42 := inBand 10000000 30000000
theorem rule_a01acc47c94e_42 (fen : Nat) :
    check_a01acc47c94e_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_a01acc47c94e_42 9999999, check_a01acc47c94e_42 10000000, check_a01acc47c94e_42 30000000, check_a01acc47c94e_42 30000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十三条　违反本条例规定，建设单位擅自施工危害供热设施安全的，由供热主管部门责令改正，逾期不改正的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a01acc47c94e_43 := inBand 1000000 5000000
theorem rule_a01acc47c94e_43 (fen : Nat) :
    check_a01acc47c94e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a01acc47c94e_43 999999, check_a01acc47c94e_43 1000000, check_a01acc47c94e_43 5000000, check_a01acc47c94e_43 5000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十四条　违反本条例规定，擅自改建、迁移、拆除供热设施的，由供热主管部门责令限期改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a01acc47c94e_44 := inBand 5000000 10000000
theorem rule_a01acc47c94e_44 (fen : Nat) :
    check_a01acc47c94e_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a01acc47c94e_44 4999999, check_a01acc47c94e_44 5000000, check_a01acc47c94e_44 10000000, check_a01acc47c94e_44 10000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十五条　违反本条例规定，未取得供热经营许可证从事供热经营活动的，由供热主管部门责令停止违法行为，没收违法所得，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_a01acc47c94e_45 := inBand 5000000 50000000
theorem rule_a01acc47c94e_45 (fen : Nat) :
    check_a01acc47c94e_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a01acc47c94e_45 4999999, check_a01acc47c94e_45 5000000, check_a01acc47c94e_45 50000000, check_a01acc47c94e_45 50000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十六条　违反本条例规定，供热企业不按照供热经营许可证的规定从事供热经营活动的，由供热主管部门责令限期改正，没收违法所得，处三万元以上二十万元以下罚款；情节严重的，吊销供热经营许可证。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_a01acc47c94e_46 := inBand 3000000 20000000
theorem rule_a01acc47c94e_46 (fen : Nat) :
    check_a01acc47c94e_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_a01acc47c94e_46 2999999, check_a01acc47c94e_46 3000000, check_a01acc47c94e_46 20000000, check_a01acc47c94e_46 20000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十七条　违反本条例规定，供热企业转让、出借供热经营许可证的，由供热主管部门责令停止违法行为，没收违法所得，处一万元以上十万元以下罚款；情节严重的，吊销供热经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a01acc47c94e_47 := inBand 1000000 10000000
theorem rule_a01acc47c94e_47 (fen : Nat) :
    check_a01acc47c94e_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a01acc47c94e_47 999999, check_a01acc47c94e_47 1000000, check_a01acc47c94e_47 10000000, check_a01acc47c94e_47 10000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第四十八条　违反本条例规定，供热企业延迟供热、提前结束供热或者拒绝用户直接交纳热费的，由供热主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a01acc47c94e_48 := inBand 1000000 5000000
theorem rule_a01acc47c94e_48 (fen : Nat) :
    check_a01acc47c94e_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a01acc47c94e_48 999999, check_a01acc47c94e_48 1000000, check_a01acc47c94e_48 5000000, check_a01acc47c94e_48 5000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第五十条　违反本条例规定，供热企业擅自中断或者停止供热、停业的，由供热主管部门给予警告，责令限期改正，处十万元以上五十万元以下罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a01acc47c94e_50 := inBand 10000000 50000000
theorem rule_a01acc47c94e_50 (fen : Nat) :
    check_a01acc47c94e_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a01acc47c94e_50 9999999, check_a01acc47c94e_50 10000000, check_a01acc47c94e_50 50000000, check_a01acc47c94e_50 50000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第五十一条　违反本条例规定，用户有妨碍供热设施正常运行行为的，由供热主管部门责令限期改正，逾期不改正的，对单位用户可以处一万元以上五万元以下罚款，对个人用户可以处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a01acc47c94e_51 := inBand 1000000 5000000
theorem rule_a01acc47c94e_51 (fen : Nat) :
    check_a01acc47c94e_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a01acc47c94e_51 999999, check_a01acc47c94e_51 1000000, check_a01acc47c94e_51 5000000, check_a01acc47c94e_51 5000001) =
    (false, true, true, false) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第五十二条　违反本条例规定，危害供热设施安全的，由供热主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下罚款，对个人处五千元以下罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_a01acc47c94e_52 := inBand 3000000 10000000
theorem rule_a01acc47c94e_52 (fen : Nat) :
    check_a01acc47c94e_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_a01acc47c94e_52 2999999, check_a01acc47c94e_52 3000000, check_a01acc47c94e_52 10000000, check_a01acc47c94e_52 10000001) =
    (false, true, true, false) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第三十九条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励或者荣誉称号、诈骗钱财、牟取非法利益的，由县级以上人民政府科学技术行政部门或者其他有关部门依照管理职责责令改正，取消其奖励或者荣誉称号，处一万元以上五万元以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e048484a5eee_39 := inBand 1000000 5000000
theorem rule_e048484a5eee_39 (fen : Nat) :
    check_e048484a5eee_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e048484a5eee_39 999999, check_e048484a5eee_39 1000000, check_e048484a5eee_39 5000000, check_e048484a5eee_39 5000001) =
    (false, true, true, false) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第四十一条　科技中介服务机构及其从业人员在提供专业服务过程中欺骗当事人的，由县级以上人民政府科学技术行政部门或者其他有关部门依照管理职责责令改正，处二万元以上十万元以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e048484a5eee_41 := inBand 2000000 10000000
theorem rule_e048484a5eee_41 (fen : Nat) :
    check_e048484a5eee_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e048484a5eee_41 1999999, check_e048484a5eee_41 2000000, check_e048484a5eee_41 10000000, check_e048484a5eee_41 10000001) =
    (false, true, true, false) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第四十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_e048484a5eee_45 := reached 20180101
theorem rule_e048484a5eee_45 (d : Nat) (h : check_e048484a5eee_45 d) (later : Nat) (le : d ≤ later) :
    check_e048484a5eee_45 later := reached_later h le
example : ¬ check_e048484a5eee_45 20171231 ∧ check_e048484a5eee_45 20180101 := by
  unfold check_e048484a5eee_45 reached
  decide

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文
第二十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_a2d56ebfc1c5_20 := reached 20241201
theorem rule_a2d56ebfc1c5_20 (d : Nat) (h : check_a2d56ebfc1c5_20 d) (later : Nat) (le : d ≤ later) :
    check_a2d56ebfc1c5_20 later := reached_later h le
example : ¬ check_a2d56ebfc1c5_20 20241130 ∧ check_a2d56ebfc1c5_20 20241201 := by
  unfold check_a2d56ebfc1c5_20 reached
  decide

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文
第四十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ff516fa19743_49 := reached 20210101
theorem rule_ff516fa19743_49 (d : Nat) (h : check_ff516fa19743_49 d) (later : Nat) (le : d ≤ later) :
    check_ff516fa19743_49 later := reached_later h le
example : ¬ check_ff516fa19743_49 20201231 ∧ check_ff516fa19743_49 20210101 := by
  unfold check_ff516fa19743_49 reached
  decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文
第十二条　有下列情形之一的人员，不得招录为警务辅助人员：
（一）参加暴力恐怖、民族分裂、黑社会性质等非法组织，或者从事危害国家安全活动的；
（二）被追究刑事责任的；
（三）有吸毒、卖淫嫖娼、赌博违法行为的；
（四）曾被行政拘留、司法拘留或者强制隔离戒毒的；
（五）被开除公职、开除军籍的；
（六）警务辅助劳动合同期未满擅自离职的；
（七）被依法列为失信联合惩戒对象的；
（八）国家和省规定不适宜从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的人员，不得招录为警务辅助人员：」
-/
def check_0ee12b4ac75d_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0ee12b4ac75d_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0ee12b4ac75d_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0ee12b4ac75d_12, and_assoc]
example : (check_0ee12b4ac75d_12 false false false false false false false false, check_0ee12b4ac75d_12 false false false false false false false true, check_0ee12b4ac75d_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文
第十三条　使用警务辅助人员，由公安机关按照国家规定的方式依法建立劳动关系，约定劳动期限和试用期。
警务辅助人员有下列情形之一的，可以依法解除劳动关系：
（一）协商一致的；
（二）试用期考核不合格的；
（三）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（四）严重违反警务辅助人员管理规定的；
（五）被追究刑事责任的；
（六）法律、行政法规规定可以解除劳动关系的其他情形。
任一情形 · 「警务辅助人员有下列情形之一的，可以依法解除劳动关系：」
-/
def check_0ee12b4ac75d_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0ee12b4ac75d_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0ee12b4ac75d_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0ee12b4ac75d_13, and_assoc]
example : (check_0ee12b4ac75d_13 false false false false false false, check_0ee12b4ac75d_13 false false false false false true, check_0ee12b4ac75d_13 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文
第四十一条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_0ee12b4ac75d_41 := reached 20221001
theorem rule_0ee12b4ac75d_41 (d : Nat) (h : check_0ee12b4ac75d_41 d) (later : Nat) (le : d ≤ later) :
    check_0ee12b4ac75d_41 later := reached_later h le
example : ¬ check_0ee12b4ac75d_41 20220930 ∧ check_0ee12b4ac75d_41 20221001 := by
  unfold check_0ee12b4ac75d_41 reached
  decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第四十条　违反本条例规定，穿越公路修建公路桥梁未设置必要的检修通道，或者未经专项论证并落实必要的安全保障措施，擅自修建穿（跨）越高速公路互通立交区的设施的，由交通运输主管部门责令改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_2dc39b38b2df_40 := inBand 1000000 3000000
theorem rule_2dc39b38b2df_40 (fen : Nat) :
    check_2dc39b38b2df_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2dc39b38b2df_40 999999, check_2dc39b38b2df_40 1000000, check_2dc39b38b2df_40 3000000, check_2dc39b38b2df_40 3000001) =
    (false, true, true, false) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第四十二条　违反本条例规定，擅自在公路和桥梁两端设置限高、限宽设施的，由交通运输主管部门责令改正，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_2dc39b38b2df_42 := inBand 100000 500000
theorem rule_2dc39b38b2df_42 (fen : Nat) :
    check_2dc39b38b2df_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2dc39b38b2df_42 99999, check_2dc39b38b2df_42 100000, check_2dc39b38b2df_42 500000, check_2dc39b38b2df_42 500001) =
    (false, true, true, false) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第四十三条　违反本条例规定，在公路桥梁下、公路隧道、涵洞内埋设高压电线和输送易燃、易爆或者其他有毒有害气体、液体管道的，由交通运输主管部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_2dc39b38b2df_43 := inBand 2000000 10000000
theorem rule_2dc39b38b2df_43 (fen : Nat) :
    check_2dc39b38b2df_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2dc39b38b2df_43 1999999, check_2dc39b38b2df_43 2000000, check_2dc39b38b2df_43 10000000, check_2dc39b38b2df_43 10000001) =
    (false, true, true, false) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第六十八条　违反本条例规定，擅自改变依法规划建设或者配置的养老服务设施使用性质的，由县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_04240c5e77a3_68 := inBand 5000000 10000000
theorem rule_04240c5e77a3_68 (fen : Nat) :
    check_04240c5e77a3_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_04240c5e77a3_68 4999999, check_04240c5e77a3_68 5000000, check_04240c5e77a3_68 10000000, check_04240c5e77a3_68 10000001) =
    (false, true, true, false) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第七十条　违反本条例规定，养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正；情节严重的，处一万元以上三万元以下的罚款；可能危及人身健康和生命财产安全的，责令停业整顿，并处三万元以上十万元以下的罚款：
（一）未与老年人或者其代理人订立养老服务合同的；
（二）未按照国家和省规定的技术标准和规范开展服务的；
（三）暂停、终止养老服务时未妥善安置入住老年人的；
（四）有歧视、侮辱、虐待、遗弃老年人或者其他侵犯老年人合法权益行为的；
（五）法律、法规规定的其他违法行为。
对有前款所列行为之一的养老机构，有关部门可以中止或者取消扶持、优惠待遇。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_04240c5e77a3_70 := inBand 1000000 3000000
theorem rule_04240c5e77a3_70 (fen : Nat) :
    check_04240c5e77a3_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_04240c5e77a3_70 999999, check_04240c5e77a3_70 1000000, check_04240c5e77a3_70 3000000, check_04240c5e77a3_70 3000001) =
    (false, true, true, false) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第七十二条　各级人民政府及其有关部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定标准规划配置社区养老服务设施的；
（二）未按照规定安排养老服务设施年度用地计划的；
（三）未按照规定落实特殊困难老年人服务保障措施的；
（四）未按照规定对养老服务组织履行监督管理职责的；
（五）未按照规定落实养老服务优惠扶持政策的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府及其有关部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_04240c5e77a3_72 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04240c5e77a3_72 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04240c5e77a3_72 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04240c5e77a3_72, and_assoc]
example : (check_04240c5e77a3_72 false false false false false false, check_04240c5e77a3_72 false false false false false true, check_04240c5e77a3_72 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第七十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_04240c5e77a3_75 := reached 20200501
theorem rule_04240c5e77a3_75 (d : Nat) (h : check_04240c5e77a3_75 d) (later : Nat) (le : d ≤ later) :
    check_04240c5e77a3_75 later := reached_later h le
example : ¬ check_04240c5e77a3_75 20200430 ∧ check_04240c5e77a3_75 20200501 := by
  unfold check_04240c5e77a3_75 reached
  decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文
第三十三条　禁止下列危害军用管线的行为：
（一）破坏、损毁管线，擅自拆卸、开启、关闭附属器材，或者移动、损毁、涂改管线标志；
（二）在地下管线两侧各五米范围内钻探或者倾倒垃圾、矿渣、腐蚀性物质；
（三）在地下管线安全保护范围内修建建筑物、构筑物或者挖砂、取土、采矿、采石；
（四）在架空线路安全保护范围内烧窑、烧荒或者堆放易燃易爆以及其他影响安全的物品；
（五）在安全保护范围内进行爆破；
（六）在水下管线两侧各五百米范围内抛锚、拖锚、挖砂、挖泥、采石；
（七）其他危害军用管线安全和使用效能的行为。
禁止行为 · 「禁止下列危害军用管线的行为：」
-/
def check_09fa367ed826_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_09fa367ed826_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_09fa367ed826_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_09fa367ed826_33, and_assoc]
example : (check_09fa367ed826_33 false false false false false false false, check_09fa367ed826_33 false false false false false false true, check_09fa367ed826_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文
第三十四条　禁止下列危害军用铁路、公路的行为：
（一）破坏、损毁军用铁路、公路或者擅自移动、拆卸配套设备、器材；
（二）在安全保护范围内修建建筑物、构筑物或者从事爆破、挖砂、取土、挖沟、采空等作业；
（三）在安全保护范围内设立生产、储存易燃易爆物品的场所、仓库；
（四）其他危害军用铁路、公路安全使用的行为。
禁止行为 · 「禁止下列危害军用铁路、公路的行为：」
-/
def check_09fa367ed826_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_09fa367ed826_34 (x1 x2 x3 x4 : Bool) :
    check_09fa367ed826_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_09fa367ed826_34, and_assoc]
example : (check_09fa367ed826_34 false false false false, check_09fa367ed826_34 false false false true, check_09fa367ed826_34 true false false false) =
    (false, true, true) := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文
第五十五条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_09fa367ed826_55 := reached 20190101
theorem rule_09fa367ed826_55 (d : Nat) (h : check_09fa367ed826_55 d) (later : Nat) (le : d ≤ later) :
    check_09fa367ed826_55 later := reached_later h le
example : ¬ check_09fa367ed826_55 20181231 ∧ check_09fa367ed826_55 20190101 := by
  unfold check_09fa367ed826_55 reached
  decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文
第三十二条　违反本条
例规定，给应用者或推广者造成经济损失，有下列行为之一者，由人民政府或有关部门责令其赔偿损失或退还被平调、挪用、侵占的财产，并对有关责任人员给予行政处分，情节严重构成犯罪的，依法追究刑事责任：
(一)擅自推广未经审定通过的农业新技术的；
(二)在推广工作中玩忽职守、不负责任的；
(三)在推广和经营服务中徇私舞弊，弄虚作假，欺骗应用者的；
(四)凭借职权非法干预农业技术推广工作的；
(五)平调、挪用和侵占农业技术推广机构所有的房屋、试验地、资金、仪器设备和其他财产的。
任一情形 · 「违反本条例规定，给应用者或推广者造成经济损失，有下列行为之一者，由人民政府或有关部门责令其赔偿损失或退还被平调、挪用、侵占的财产，并对有关责任人员给予行政处分，情节严重构成犯罪的，依法追究刑事责任：」
-/
def check_207bebde888f_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_207bebde888f_32 (x1 x2 x3 x4 x5 : Bool) :
    check_207bebde888f_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_207bebde888f_32, and_assoc]
example : (check_207bebde888f_32 false false false false false, check_207bebde888f_32 false false false false true, check_207bebde888f_32 true false false false false) =
    (false, true, true) := by decide

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文
第二十一条　从事农业机械维修活动的单位和个人，不得有下列行为：
（一）使用不符合农业机械安全技术标准的零配件；
（二）拼装、改装农业机械整机；
（三）承揽维修已经达到报废条件的农业机械；
（四）法律、法规和国务院农业机械化主管部门规定的其他禁止性行为。
禁止行为 · 「从事农业机械维修活动的单位和个人，不得有下列行为：」
-/
def check_5717aae8232a_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5717aae8232a_21 (x1 x2 x3 x4 : Bool) :
    check_5717aae8232a_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5717aae8232a_21, and_assoc]
example : (check_5717aae8232a_21 false false false false, check_5717aae8232a_21 false false false true, check_5717aae8232a_21 true false false false) =
    (false, true, true) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第六十五条　违反本条例规定，各级人民政府、农业农村、林业、畜牧兽医部门以及其他有关部门有下列情形之一的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定组织进行农产品产地监测和实施分类管控措施的；
（二）未按照规定履行农药、兽药等农业投入品的监督管理职责，造成严重后果的；
（三）未按照规定制定、实施农产品质量安全监督抽查计划的；
（四）未按照规定实施农产品质量安全追溯制度并造成严重后果的；
（五）未按照规定履行农产品质量安全监督管理职责，导致发生农产品质量安全事故的；
（六）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「违反本条例规定，各级人民政府、农业农村、林业、畜牧兽医部门以及其他有关部门有下列情形之一的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f1aa2e44d4e4_65 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f1aa2e44d4e4_65 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f1aa2e44d4e4_65 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f1aa2e44d4e4_65, and_assoc]
example : (check_f1aa2e44d4e4_65 false false false false false false, check_f1aa2e44d4e4_65 false false false false false true, check_f1aa2e44d4e4_65 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第六十六条　违反本条例规定，在肥料生产经营中添加农药的，由县级以上人民政府农业农村部门责令停止生产，没收违法所得、违法生产的产品和用于违法生产的工具、设备、原料等物品，违法生产的产品货值金额不足一万元的，并处五万元以上十万元以下的罚款，货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f1aa2e44d4e4_66 := inBand 5000000 10000000
theorem rule_f1aa2e44d4e4_66 (fen : Nat) :
    check_f1aa2e44d4e4_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f1aa2e44d4e4_66 4999999, check_f1aa2e44d4e4_66 5000000, check_f1aa2e44d4e4_66 10000000, check_f1aa2e44d4e4_66 10000001) =
    (false, true, true, false) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第六十八条　违反本条例规定，在农产品生产经营过程中使用国家禁止使用的农业投入品或者有毒有害物质，尚不构成犯罪的，由县级以上人民政府农业农村部门责令停止生产经营、追回已经销售的农产品，对违法生产经营的农产品进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的农产品货值金额不足一万元的，并处十万元以上十五万元以下的罚款，货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对农户，并处一千元以上一万元以下的罚款；情节严重的，有许可证的吊销许可证，并可以由公安机关依法对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_f1aa2e44d4e4_68 := inBand 10000000 15000000
theorem rule_f1aa2e44d4e4_68 (fen : Nat) :
    check_f1aa2e44d4e4_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_f1aa2e44d4e4_68 9999999, check_f1aa2e44d4e4_68 10000000, check_f1aa2e44d4e4_68 15000000, check_f1aa2e44d4e4_68 15000001) =
    (false, true, true, false) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第六十九条　违反本条例规定，将农产品与有毒有害物质一同储存、运输的，由县级以上人民政府农业农村部门责令停止生产经营、追回已经销售的农产品，对生产经营的农产品进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的农产品货值金额不足一万元的，并处五千元以上五万元以下的罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下的罚款；对农户，并处三百元以上三千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f1aa2e44d4e4_69 := inBand 500000 5000000
theorem rule_f1aa2e44d4e4_69 (fen : Nat) :
    check_f1aa2e44d4e4_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f1aa2e44d4e4_69 499999, check_f1aa2e44d4e4_69 500000, check_f1aa2e44d4e4_69 5000000, check_f1aa2e44d4e4_69 5000001) =
    (false, true, true, false) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第七十四条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_f1aa2e44d4e4_74 := reached 20241201
theorem rule_f1aa2e44d4e4_74 (d : Nat) (h : check_f1aa2e44d4e4_74 d) (later : Nat) (le : d ≤ later) :
    check_f1aa2e44d4e4_74 later := reached_later h le
example : ¬ check_f1aa2e44d4e4_74 20241130 ∧ check_f1aa2e44d4e4_74 20241201 := by
  unfold check_f1aa2e44d4e4_74 reached
  decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第四十三条　违反本条例规定，在农村供水工程保护范围内有下列行为之一的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定予以处罚：
（一）从事影响供水工程运行或者危害供水安全的采石、爆破、打桩或者顶进作业的，处以一万元以上五万元以下的罚款；
（二）修建影响供水工程运行或者危害供水安全建筑物、构筑物的，处以五千元以上二万元以下的罚款；
（三）生产、加工、储存易燃、易爆、剧毒、放射性等危险物品的，处以三万元以上五万元以下的罚款；
（四）排放、倾倒有毒有害物质的，处以三万元以上十万元以下的罚款。
任一情形 · 「违反本条例规定，在农村供水工程保护范围内有下列行为之一的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定予以处罚：」
-/
def check_dc4831d2befc_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dc4831d2befc_43 (x1 x2 x3 x4 : Bool) :
    check_dc4831d2befc_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dc4831d2befc_43, and_assoc]
example : (check_dc4831d2befc_43 false false false false, check_dc4831d2befc_43 false false false true, check_dc4831d2befc_43 true false false false) =
    (false, true, true) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第四十五条　违反本条例规定，在能够满足用水需求的规模化供水工程管网覆盖区域内，擅自新建公共供水自备水源工程取水的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_dc4831d2befc_45 := inBand 5000000 10000000
theorem rule_dc4831d2befc_45 (fen : Nat) :
    check_dc4831d2befc_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dc4831d2befc_45 4999999, check_dc4831d2befc_45 5000000, check_dc4831d2befc_45 10000000, check_dc4831d2befc_45 10000001) =
    (false, true, true, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第四十七条　供水单位饮用水供水水质不符合国家规定标准的，由所在地设区的市、县（市、区）人民政府水行政主管部门责令改正，处以二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dc4831d2befc_47 := inBand 2000000 20000000
theorem rule_dc4831d2befc_47 (fen : Nat) :
    check_dc4831d2befc_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dc4831d2befc_47 1999999, check_dc4831d2befc_47 2000000, check_dc4831d2befc_47 20000000, check_dc4831d2befc_47 20000001) =
    (false, true, true, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第四十八条　违反本条例规定，单位或者个人转供水的，由县级人民政府水行政主管部门责令停止违法行为，没收违法所得，并可处以一万元以上十万元以下的罚款。
违反本条例规定，擅自改装、迁移、拆除公共供水设施的，由县级人民政府水行政主管部门责令停止违法行为，限期恢复原状，可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_dc4831d2befc_48 := inBand 1000000 10000000
theorem rule_dc4831d2befc_48 (fen : Nat) :
    check_dc4831d2befc_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dc4831d2befc_48 999999, check_dc4831d2befc_48 1000000, check_dc4831d2befc_48 10000000, check_dc4831d2befc_48 10000001) =
    (false, true, true, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第五十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_dc4831d2befc_51 := reached 20240101
theorem rule_dc4831d2befc_51 (d : Nat) (h : check_dc4831d2befc_51 d) (later : Nat) (le : d ≤ later) :
    check_dc4831d2befc_51 later := reached_later h le
example : ¬ check_dc4831d2befc_51 20231231 ∧ check_dc4831d2befc_51 20240101 := by
  unfold check_dc4831d2befc_51 reached
  decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第四十六条　禁止在村道以及村道用地范围内从事下列行为：
（一）堆放物料及设置其他障碍物；
（二）挖沟引水、漫路灌溉；
（三）堆粪沤肥、倾倒垃圾及撒漏污物；
（四）其他损坏、污染村道和影响村道使用的行为。
禁止行为 · 「禁止在村道以及村道用地范围内从事下列行为：」
-/
def check_c8ff79c0c7bf_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c8ff79c0c7bf_46 (x1 x2 x3 x4 : Bool) :
    check_c8ff79c0c7bf_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c8ff79c0c7bf_46, and_assoc]
example : (check_c8ff79c0c7bf_46 false false false false, check_c8ff79c0c7bf_46 false false false true, check_c8ff79c0c7bf_46 true false false false) =
    (false, true, true) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十三条　违反本条例规定，在村道建筑控制区内新建、扩建建筑物和构筑物，或者在村道建筑控制区外修建的建筑物、地面构筑物以及其他设施遮挡公路标志、妨碍安全视距的，由县级人民政府交通运输主管部门责令限期拆除，处五百元以上二千元以下的罚款；情节严重的，处二千元以上五千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c8ff79c0c7bf_53 := inBand 50000 200000
theorem rule_c8ff79c0c7bf_53 (fen : Nat) :
    check_c8ff79c0c7bf_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c8ff79c0c7bf_53 49999, check_c8ff79c0c7bf_53 50000, check_c8ff79c0c7bf_53 200000, check_c8ff79c0c7bf_53 200001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十四条　违反本条例规定，擅自占用、挖掘、损坏村道的，由县级人民政府交通运输主管部门责令限期改正，处五百元以上二千元以下的罚款；情节严重的，处三千元以上一万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c8ff79c0c7bf_54 := inBand 50000 200000
theorem rule_c8ff79c0c7bf_54 (fen : Nat) :
    check_c8ff79c0c7bf_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c8ff79c0c7bf_54 49999, check_c8ff79c0c7bf_54 50000, check_c8ff79c0c7bf_54 200000, check_c8ff79c0c7bf_54 200001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十六条　违反本条例规定，在村道以及村道用地范围内堆放物料、设置其他障碍物或者挖沟引水、漫路灌溉的，由县级人民政府交通运输主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下的罚款；情节严重的，处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c8ff79c0c7bf_56 := inBand 20000 100000
theorem rule_c8ff79c0c7bf_56 (fen : Nat) :
    check_c8ff79c0c7bf_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c8ff79c0c7bf_56 19999, check_c8ff79c0c7bf_56 20000, check_c8ff79c0c7bf_56 100000, check_c8ff79c0c7bf_56 100001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十七条　违反本条例规定，铁轮车、履带车和其他可能损害公路路面的机具在村道上行驶的，由县级人民政府交通运输主管部门责令停止违法行为，处五百元以上二千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c8ff79c0c7bf_57 := inBand 50000 200000
theorem rule_c8ff79c0c7bf_57 (fen : Nat) :
    check_c8ff79c0c7bf_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c8ff79c0c7bf_57 49999, check_c8ff79c0c7bf_57 50000, check_c8ff79c0c7bf_57 200000, check_c8ff79c0c7bf_57 200001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十八条　违反本条例规定，超过村道限载、限高、限宽、限长标准的车辆在村道上行驶的，由县级人民政府交通运输主管部门责令停止违法行为，处五百元以上二千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c8ff79c0c7bf_58 := inBand 50000 200000
theorem rule_c8ff79c0c7bf_58 (fen : Nat) :
    check_c8ff79c0c7bf_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c8ff79c0c7bf_58 49999, check_c8ff79c0c7bf_58 50000, check_c8ff79c0c7bf_58 200000, check_c8ff79c0c7bf_58 200001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十九条　违反本条例规定，损坏或者擅自移动、涂改村道附属设施的，由县级人民政府交通运输主管部门责令停止违法行为，处二百元以上一千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款。
违反本条例规定，擅自在村道上设卡、收费的，由县级人民政府交通运输主管部门责令停止违法行为，没收违法所得，并处违法所得三倍以下的罚款；没有违法所得的，处一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c8ff79c0c7bf_59 := inBand 20000 100000
theorem rule_c8ff79c0c7bf_59 (fen : Nat) :
    check_c8ff79c0c7bf_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c8ff79c0c7bf_59 19999, check_c8ff79c0c7bf_59 20000, check_c8ff79c0c7bf_59 100000, check_c8ff79c0c7bf_59 100001) =
    (false, true, true, false) := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文
第十四条　审计组对审计事项实施审计后，必须向经管部门提出审计报告。审计报告在报送前，应当征求被审计单位意见。被审计单位在收到审计报告之日起十日内提出书面意见。
重大审计事项的审计报告及被审计单位对审计报告提出的书面意见，经营管理部门应当报送同级人民政府和上级主管部门。
日数余量 · 「十日内」
-/
def check_7333a7e5c99c_14 := remaining .day 10
theorem rule_7333a7e5c99c_14 (used : Nat) :
    (∃ r : Int, check_7333a7e5c99c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7333a7e5c99c_14 .day 9, check_7333a7e5c99c_14 .day 10, check_7333a7e5c99c_14 .day 11, check_7333a7e5c99c_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文
第十七条　被审计单位对经营管理部门出具的审计意见书和作出的审计决定有异议的，可在收到审计意见书或者审计决定之日起十五日内，向上一级主管机关申请复审。复审机关应当在收到复审申请之日起三十日内，作出复审结论或者复审决定。
复审期间，原审计意见书或者审计决定继续执行。
日数余量 · 「十五日内」
-/
def check_7333a7e5c99c_17 := remaining .day 15
theorem rule_7333a7e5c99c_17 (used : Nat) :
    (∃ r : Int, check_7333a7e5c99c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7333a7e5c99c_17 .day 14, check_7333a7e5c99c_17 .day 15, check_7333a7e5c99c_17 .day 16, check_7333a7e5c99c_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文
第十五条　农村集体资产经营过程中有下列情形之一者，应当进行资产评估：
（一）资产实行承包、租赁、参股、联营、合资、合作经营的；
（二）产权交易中变更产权的；
（三）企业兼并、合并、分立、破产等需要清算的；
（四）资产抵押及其他担保的；
（五）依照国家有关规定必须进行资产评估的其他情形。
任一情形 · 「农村集体资产经营过程中有下列情形之一者，应当进行资产评估：」
-/
def check_d4b877a29718_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d4b877a29718_15 (x1 x2 x3 x4 x5 : Bool) :
    check_d4b877a29718_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d4b877a29718_15, and_assoc]
example : (check_d4b877a29718_15 false false false false false, check_d4b877a29718_15 false false false false true, check_d4b877a29718_15 true false false false false) =
    (false, true, true) := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文
第十九条　农民专业合作社应当置备成员名册，并报送市场监督管理部门。成员名册载明的成员应当与实有成员相一致。
农民专业合作社成员发生变更的，应当自本财务年度终了之日起三十日内，将法定代表人签署的修改后的成员名册报送市场监督管理部门。其中，新成员入社的，还应当提交新成员的身份证明。
农民专业合作社因成员发生变更，使农民成员低于法定比例的，应当自事由发生之日起六个月内，采取吸收新的农民成员入社等方式使农民成员达到法定比例。
日数余量 · 「自本财务年度终了之日起三十日内」
-/
def check_902dd3cdc014_19 := remaining .day 30
theorem rule_902dd3cdc014_19 (used : Nat) :
    (∃ r : Int, check_902dd3cdc014_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_902dd3cdc014_19 .day 29, check_902dd3cdc014_19 .day 30, check_902dd3cdc014_19 .day 31, check_902dd3cdc014_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文
第五十五条　农民专业合作社理事长、理事及其他管理人员有下列行为之一的，所得收入应当归本社所有，给本社造成损失的，应当承担赔偿责任：
（一）侵占、挪用或者私分本社资产的；
（二）违反章程规定，将本社资金借贷给他人或者以本社资产为他人提供担保的；
（三）违反章程规定或者未经成员大会同意对外进行投资的；
（四）向本社转嫁债务的；
（五）收受他人财物，损害本社利益的；
（六）操控农民专业合作社决策，损害本社及其成员权益的；
（七）其他损害本社经济利益的行为。
任一情形 · 「农民专业合作社理事长、理事及其他管理人员有下列行为之一的，所得收入应当归本社所有，给本社造成损失的，应当承担赔偿责任：」
-/
def check_902dd3cdc014_55 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_902dd3cdc014_55 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_902dd3cdc014_55 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_902dd3cdc014_55, and_assoc]
example : (check_902dd3cdc014_55 false false false false false false false, check_902dd3cdc014_55 false false false false false false true, check_902dd3cdc014_55 true false false false false false false) =
    (false, true, true) := by decide

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文
第十三条　在纪念地及其保护范围内，禁止下列行为：
（一）悬挂、张贴设置商业广告；
（二）从事占卜算卦等封建迷信活动；
（三）举办不健康的展览和表演；
（四）生产、制造、销售有损纪念地形象的商品；
（五）法律法规禁止的其他有损纪念地保护的行为。
禁止行为 · 「在纪念地及其保护范围内，禁止下列行为：」
-/
def check_7effc0f8ff6e_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7effc0f8ff6e_13 (x1 x2 x3 x4 x5 : Bool) :
    check_7effc0f8ff6e_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7effc0f8ff6e_13, and_assoc]
example : (check_7effc0f8ff6e_13 false false false false false, check_7effc0f8ff6e_13 false false false false true, check_7effc0f8ff6e_13 true false false false false) =
    (false, true, true) := by decide

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文
第十六条　违反本规定，有下列行为之一的，由市文物行政管理部门依照下列规定予以处理：
（一）改变纪念地的纪念建筑物及其附属物原状的，责令赔偿损失或者恢复原状，并处以一千元以上一万元以下的罚款；
（二）破坏性使用纪念地的纪念建筑物、遗址的，责令停止使用、赔偿损失或者恢复原状，并处以二千元以上二万元以下的罚款；
（三）出租纪念地的纪念建筑物或者未经批准将纪念建筑物的附属物出租、辟为经营场所的，责令停止违法行为，没收违法所得，并处以二千元以上二万元以下的罚款。
任一情形 · 「违反本规定，有下列行为之一的，由市文物行政管理部门依照下列规定予以处理：」
-/
def check_7effc0f8ff6e_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7effc0f8ff6e_16 (x1 x2 x3 : Bool) :
    check_7effc0f8ff6e_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7effc0f8ff6e_16, and_assoc]
example : (check_7effc0f8ff6e_16 false false false, check_7effc0f8ff6e_16 false false true, check_7effc0f8ff6e_16 true false false) =
    (false, true, true) := by decide

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文
第十九条　文物行政管理及其他行政管理部门的国家工作人员在纪念地保护、管理工作中有下列行为之一的，依法给予行政处分：
（一）挪用文物事业费、文物修缮、维护费和其他文物保护管理经费的；
（二）对纪念建筑物的附属物不应当批准出租、辟为经营场所而予以批准的；
（三）违反文物保护要求，擅自决定或者批准对纪念建筑物及其附属物进行改建、添建、装修和在内外墙壁书写商品信息、店堂告示的；
（四）违反本规定，使纪念建筑物、遗址受到其他损失或者破坏的。
任一情形 · 「文物行政管理及其他行政管理部门的国家工作人员在纪念地保护、管理工作中有下列行为之一的，依法给予行政处分：」
-/
def check_7effc0f8ff6e_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7effc0f8ff6e_19 (x1 x2 x3 x4 : Bool) :
    check_7effc0f8ff6e_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7effc0f8ff6e_19, and_assoc]
example : (check_7effc0f8ff6e_19 false false false false, check_7effc0f8ff6e_19 false false false true, check_7effc0f8ff6e_19 true false false false) =
    (false, true, true) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十一条　违反本条例规定，拒绝或者阻碍动物疫病流行病学调查的，由县级以上人民政府动物防疫主管部门责令改正,可以处二千元以上一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_25adf47f94ad_51 := inBand 200000 1000000
theorem rule_25adf47f94ad_51 (fen : Nat) :
    check_25adf47f94ad_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_25adf47f94ad_51 199999, check_25adf47f94ad_51 200000, check_25adf47f94ad_51 1000000, check_25adf47f94ad_51 1000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十二条　违反本条例规定，从事动物饲养、屠宰、经营、隔离、运输、诊疗、演出、比赛、展示、研究实验以及动物产品生产、经营、加工、贮藏、运输等活动的单位和个人，未按照规定做好免疫、消毒、检测、隔离、净化、消灭、清洗等工作的，由县级以上人民政府动物防疫主管部门责令限期改正，处五百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_25adf47f94ad_52 := inBand 50000 100000
theorem rule_25adf47f94ad_52 (fen : Nat) :
    check_25adf47f94ad_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_25adf47f94ad_52 49999, check_25adf47f94ad_52 50000, check_25adf47f94ad_52 100000, check_25adf47f94ad_52 100001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十五条　违反本条例规定，输入本省的乳用、种用动物到达输入地后，货主未按照国家规定履行隔离观察义务的，由县级以上人民政府动物防疫主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_25adf47f94ad_55 := inBand 300000 3000000
theorem rule_25adf47f94ad_55 (fen : Nat) :
    check_25adf47f94ad_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_25adf47f94ad_55 299999, check_25adf47f94ad_55 300000, check_25adf47f94ad_55 3000000, check_25adf47f94ad_55 3000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十七条　违反本条例规定，从事动物、动物产品收购、运输、销售的单位和个人，未按照规定建立台账的，由县级以上人民政府动物防疫主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。涉及食品安全监督管理的，由市场监督管理部门依法处理。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_25adf47f94ad_57 := inBand 300000 3000000
theorem rule_25adf47f94ad_57 (fen : Nat) :
    check_25adf47f94ad_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_25adf47f94ad_57 299999, check_25adf47f94ad_57 300000, check_25adf47f94ad_57 3000000, check_25adf47f94ad_57 3000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十八条　违反本条例规定，向无规定动物疫病区输入易感动物，未经隔离或者未经指定通道进入的，由县级以上人民政府动物防疫主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_25adf47f94ad_58 := inBand 300000 3000000
theorem rule_25adf47f94ad_58 (fen : Nat) :
    check_25adf47f94ad_58 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_25adf47f94ad_58 299999, check_25adf47f94ad_58 300000, check_25adf47f94ad_58 3000000, check_25adf47f94ad_58 3000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十九条　违反本条例规定，屠宰厂（场）出厂（场）的动物产品未经肉品品质检验或者检验不合格的，由县级以上人民政府动物防疫主管部门责令停业整顿，没收动物产品和违法所得，货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；对其直接负责的主管人员和其他直接责任人员并处五万元以上十万元以下罚款；情节严重的，由原发证机关吊销屠宰许可证。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_25adf47f94ad_59 := inBand 10000000 15000000
theorem rule_25adf47f94ad_59 (fen : Nat) :
    check_25adf47f94ad_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_25adf47f94ad_59 9999999, check_25adf47f94ad_59 10000000, check_25adf47f94ad_59 15000000, check_25adf47f94ad_59 15000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第六十条　违反本条例规定，未对病死动物和病害动物产品进行无害化处理或者随意抛弃病死动物和病害动物产品的，由县级以上人民政府动物防疫主管部门责令进行无害化处理，所需处理费用由行为人承担，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
违反本条例规定，非法收购、贩卖、屠宰病死动物和病害动物产品的，由县级以上人民政府动物防疫主管部门责令改正、采取补救措施，没收违法所得、动物和动物产品，并处同类检疫合格动物、动物产品货值金额十五倍以上三十倍以下罚款；同类检疫合格动物、动物产品货值金额不足一万元的，并处五万元以上十五万元以下罚款。
本条第二款规定的违法行为人及其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得从事相关活动；构成犯罪的，终身不得从事相关活动。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_25adf47f94ad_60 := inBand 300000 3000000
theorem rule_25adf47f94ad_60 (fen : Nat) :
    check_25adf47f94ad_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_25adf47f94ad_60 299999, check_25adf47f94ad_60 300000, check_25adf47f94ad_60 3000000, check_25adf47f94ad_60 3000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第六十二条　违反本条例规定，无害化处理运营单位未按照规定处理病死动物和病害动物产品的，由县级以上人民政府动物防疫主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，责令停业整顿，处五万元以上十万元以下罚款。
无害化处理运营单位未按照规定建立台账的，由县级以上人民政府动物防疫主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_25adf47f94ad_62 := inBand 1000000 5000000
theorem rule_25adf47f94ad_62 (fen : Nat) :
    check_25adf47f94ad_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25adf47f94ad_62 999999, check_25adf47f94ad_62 1000000, check_25adf47f94ad_62 5000000, check_25adf47f94ad_62 5000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第六十三条　各级人民政府和有关部门及其工作人员违反本条例规定，有下列情形之一的，由上级主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任：
（一）未按照规定健全动物疫病防控机制和重大动物疫情应急处置体系的；
（二）未按照规定组织实施强制免疫计划的；
（三）瞒报、谎报、迟报、漏报动物疫情的；
（四）未按照规定对动物、动物产品实施检疫监督的；
（五）未按照规定查处动物防疫违法行为的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门及其工作人员违反本条例规定，有下列情形之一的，由上级主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任：」
-/
def check_25adf47f94ad_63 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_25adf47f94ad_63 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_25adf47f94ad_63 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_25adf47f94ad_63, and_assoc]
example : (check_25adf47f94ad_63 false false false false false false, check_25adf47f94ad_63 false false false false false true, check_25adf47f94ad_63 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第十二条　发生劳动人事争议，当事人可以口头或者书面向劳动人事争议调解组织提出调解申请，劳动人事争议调解组织也可以在征得双方当事人同意后主动进行调解。
劳动人事争议调解组织自收到调解申请或者主动进行调解之日起十五日内结束调解，但是双方当事人同意延期的除外。
日数余量 · 「自收到调解申请或者主动进行调解之日起十五日内」
-/
def check_ad20becafe1b_12 := remaining .day 15
theorem rule_ad20becafe1b_12 (used : Nat) :
    (∃ r : Int, check_ad20becafe1b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ad20becafe1b_12 .day 14, check_ad20becafe1b_12 .day 15, check_ad20becafe1b_12 .day 16, check_ad20becafe1b_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第二十一条　劳动人事争议仲裁委员会应当自收到仲裁申请之日起五个工作日内作出是否受理的决定。
对符合下列条件的仲裁申请应当受理，并通知申请人；需要补充相关材料的，应当一次性书面告知申请人需要补正的内容：
（一）属于本条例规定的劳动人事争议范围；
（二）有明确的仲裁请求和事实理由；
（三）申请人是与本案有直接利害关系的自然人、法人或者其他组织，有明确的被申请人；
（四）属于本仲裁委员会管辖范围。
劳动人事争议仲裁委员会认为仲裁申请不符合受理条件的，应当书面通知申请人不予受理，并说明理由。
劳动人事争议仲裁委员会不予受理或者逾期未作出决定的，申请人可以就该劳动人事争议事项依法向人民法院提起诉讼。
工作日数余量 · 「自收到仲裁申请之日起五个工作日内」
-/
def check_ad20becafe1b_21 := remaining .workday 5
theorem rule_ad20becafe1b_21 (used : Nat) :
    (∃ r : Int, check_ad20becafe1b_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ad20becafe1b_21 .workday 4, check_ad20becafe1b_21 .workday 5, check_ad20becafe1b_21 .workday 6, check_ad20becafe1b_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第三十一条　劳动人事争议案件仲裁期间，有下列情形之一的，仲裁庭应当终结仲裁：
（一）劳动者一方当事人死亡，没有继承人或者继承人明确表示不参加仲裁的；
（二）申请人撤回仲裁申请的；
（三）仲裁庭逾期未作出裁决，当事人就该争议事项向人民法院提起诉讼，人民法院已经受理的；
（四）法律、法规、规章规定的其他情形。
任一情形 · 「劳动人事争议案件仲裁期间，有下列情形之一的，仲裁庭应当终结仲裁：」
-/
def check_ad20becafe1b_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad20becafe1b_31 (x1 x2 x3 x4 : Bool) :
    check_ad20becafe1b_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad20becafe1b_31, and_assoc]
example : (check_ad20becafe1b_31 false false false false, check_ad20becafe1b_31 false false false true, check_ad20becafe1b_31 true false false false) =
    (false, true, true) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第三十三条　仲裁庭裁决劳动人事争议案件，应当自劳动人事争议仲裁委员会受理仲裁申请之日起四十五日内结案；案情复杂需要延期的，经劳动人事争议仲裁委员会主任或者其委托的仲裁机构负责人书面批准，可以延期并书面通知当事人，但是延长期限不得超过十五日。仲裁庭逾期未作出仲裁裁决的，当事人可以就该劳动人事争议事项向人民法院提起诉讼。
仲裁庭裁决劳动人事争议案件，其中一部分事实已经清楚的，可以就该部分先行裁决。
日数余量 · 「自劳动人事争议仲裁委员会受理仲裁申请之日起四十五日内」
-/
def check_ad20becafe1b_33 := remaining .day 45
theorem rule_ad20becafe1b_33 (used : Nat) :
    (∃ r : Int, check_ad20becafe1b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_ad20becafe1b_33 .day 44, check_ad20becafe1b_33 .day 45, check_ad20becafe1b_33 .day 46, check_ad20becafe1b_33 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第三十九条　劳动人事争议案件有下列情形之一的，可以适用简易程序：
（一）权利义务明确、事实清楚的；
（二）双方当事人同意适用简易程序的；
（三）法律、法规、规章规定的其他情形。
适用简易程序的劳动人事争议案件可以由一名仲裁员独任仲裁。
适用简易程序的劳动人事争议案件，应当自劳动人事争议仲裁委员会受理仲裁申请之日起三十日内结案。
日数余量 · 「自劳动人事争议仲裁委员会受理仲裁申请之日起三十日内」
-/
def check_ad20becafe1b_39 := remaining .day 30
theorem rule_ad20becafe1b_39 (used : Nat) :
    (∃ r : Int, check_ad20becafe1b_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad20becafe1b_39 .day 29, check_ad20becafe1b_39 .day 30, check_ad20becafe1b_39 .day 31, check_ad20becafe1b_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第五十条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_ad20becafe1b_50 := reached 20171001
theorem rule_ad20becafe1b_50 (d : Nat) (h : check_ad20becafe1b_50 d) (later : Nat) (le : d ≤ later) :
    check_ad20becafe1b_50 later := reached_later h le
example : ¬ check_ad20becafe1b_50 20170930 ∧ check_ad20becafe1b_50 20171001 := by
  unfold check_ad20becafe1b_50 reached
  decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第二十八条　解除或者终止劳动合同，符合法定情形的，用人单位应当向劳动者支付经济补偿。
劳动者有下列情形之一，用人单位解除或者终止劳动合同的，可以不支付经济补偿：
（一）在试用期间被证明不符合录用条件的；
（二）严重违反用人单位规章制度的；
（三）严重失职，营私舞弊，给用人单位造成重大损害的；
（四）被依法追究刑事责任的；
（五）同时与其他用人单位建立劳动关系，对完成本单位的工作任务造成严重影响，或者经用人单位提出，拒不改正的；
（六）以欺诈、胁迫的手段或者乘人之危，使用人单位在违背真实意思的情况下订立或者变更劳动合同致使劳动合同无效的；
（七）自用工之日起三十日内经用人单位书面通知后，仍然不与用人单位订立劳动合同而终止劳动关系的；
（八）提出解除劳动合同并与用人单位协商一致解除劳动合同的；
（九）提前三十日以书面形式通知用人单位解除劳动合同，或者在试用期内提前三日通知用人单位解除劳动合同的；
（十）固定期限劳动合同期满终止，用人单位维持或者提高劳动合同约定条件续订劳动合同，劳动者不同意续订的；
（十一）法律、法规规定的其他情形。
任一情形 · 「劳动者有下列情形之一，用人单位解除或者终止劳动合同的，可以不支付经济补偿：」
-/
def check_7912c8cb29ce_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_7912c8cb29ce_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_7912c8cb29ce_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_7912c8cb29ce_28, and_assoc]
example : (check_7912c8cb29ce_28 false false false false false false false false false false false, check_7912c8cb29ce_28 false false false false false false false false false false true, check_7912c8cb29ce_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第三十条　用人单位应当自出具解除或者终止劳动合同证明之日起十五日内为劳动者办理档案和社会保险转移手续，并结清劳动者的劳动报酬和其他费用。
劳动合同解除或者终止后，劳动者应当按照双方约定的时间、地点办理工作交接，归还用人单位的生产工具、技术资料等财物；用人单位依法向劳动者支付经济补偿的，应当在办理工作交接时支付。
日数余量 · 「自出具解除或者终止劳动合同证明之日起十五日内」
-/
def check_7912c8cb29ce_30 := remaining .day 15
theorem rule_7912c8cb29ce_30 (used : Nat) :
    (∃ r : Int, check_7912c8cb29ce_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7912c8cb29ce_30 .day 14, check_7912c8cb29ce_30 .day 15, check_7912c8cb29ce_30 .day 16, check_7912c8cb29ce_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第三十八条　集体协商一方有权向对方提出进行集体协商的要求，另一方应当在十日内以书面形式回应，无正当理由不得拒绝进行集体协商。
日数余量 · 「十日内」
-/
def check_7912c8cb29ce_38 := remaining .day 10
theorem rule_7912c8cb29ce_38 (used : Nat) :
    (∃ r : Int, check_7912c8cb29ce_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7912c8cb29ce_38 .day 9, check_7912c8cb29ce_38 .day 10, check_7912c8cb29ce_38 .day 11, check_7912c8cb29ce_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第四十一条　企业应当自集体合同订立之日起十日内将集体合同文本报县级以上人民政府劳动行政部门审查。
县级以上人民政府劳动行政部门自收到集体合同文本之日起十五日内，对集体合同双方主体及其代表资格、协商程序和合同内容等进行审查，并将审查意见送达双方协商代表。经审查认为集体合同违法提出异议的，双方协商代表应当对提出异议的有关事项进行集体协商，重新订立集体合同，并按照前款规定的程序重新报送审查。
县级以上人民政府劳动行政部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
日数余量 · 「自集体合同订立之日起十日内」
-/
def check_7912c8cb29ce_41 := remaining .day 10
theorem rule_7912c8cb29ce_41 (used : Nat) :
    (∃ r : Int, check_7912c8cb29ce_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7912c8cb29ce_41 .day 9, check_7912c8cb29ce_41 .day 10, check_7912c8cb29ce_41 .day 11, check_7912c8cb29ce_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第四十四条　集体协商代表应当自集体合同生效之日起七日内，将生效的集体合同以适当的形式向本方全体成员公布。
工会或者职工一方应当将生效的集体合同报上一级工会备案。
日数余量 · 「自集体合同生效之日起七日内」
-/
def check_7912c8cb29ce_44 := remaining .day 7
theorem rule_7912c8cb29ce_44 (used : Nat) :
    (∃ r : Int, check_7912c8cb29ce_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7912c8cb29ce_44 .day 6, check_7912c8cb29ce_44 .day 7, check_7912c8cb29ce_44 .day 8, check_7912c8cb29ce_44 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文
第三十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_bd37acf5fbc1_33 := reached 20230101
theorem rule_bd37acf5fbc1_33 (d : Nat) (h : check_bd37acf5fbc1_33 d) (later : Nat) (le : d ≤ later) :
    check_bd37acf5fbc1_33 later := reached_later h le
example : ¬ check_bd37acf5fbc1_33 20221231 ∧ check_bd37acf5fbc1_33 20230101 := by
  unfold check_bd37acf5fbc1_33 reached
  decide

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文
第三十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_00050e7e710a_31 := reached 20220101
theorem rule_00050e7e710a_31 (d : Nat) (h : check_00050e7e710a_31 d) (later : Nat) (le : d ≤ later) :
    check_00050e7e710a_31 later := reached_later h le
example : ¬ check_00050e7e710a_31 20211231 ∧ check_00050e7e710a_31 20220101 := by
  unfold check_00050e7e710a_31 reached
  decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第十六条　禁止实施危害南水北调工程设施的下列行为：
（一）侵占、损毁输水河道（渠道、管道）、水库、堤防、护岸；
（二）在地下输水隧洞、暗渠（涵）、管道（线）上方地面修建建筑物、构筑物或者种植深根植物、堆放超重物品；
（三）移动、覆盖、涂改、损毁标志物；
（四）侵占、损毁或者擅自使用和操作专用输电线路、专用通信线路、闸门等设施；
（五）侵占、损毁交通、通信、水文水质监测等设施。
禁止行为 · 「禁止实施危害南水北调工程设施的下列行为：」
-/
def check_fc34e37477a7_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fc34e37477a7_16 (x1 x2 x3 x4 x5 : Bool) :
    check_fc34e37477a7_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fc34e37477a7_16, and_assoc]
example : (check_fc34e37477a7_16 false false false false false, check_fc34e37477a7_16 false false false false true, check_fc34e37477a7_16 true false false false false) =
    (false, true, true) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第五十一条　县级以上人民政府、有关部门、管理机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不及时编制年度用水计划建议的；
（二）不组织编制或者不执行年度水量调度方案的；
（三）不组织编制或者不执行水量调度应急预案的；
（四）不编制或者不执行南水北调工程受水区地下水限制开采方案的；
（五）不履行水量、水质监测职责的；
（六）不按照规定缴纳、收取水费或者截留挪用水费的；
（七）不履行监督检查职责、发现违法行为不及时查处的；
（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府、有关部门、管理机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_fc34e37477a7_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fc34e37477a7_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fc34e37477a7_51 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fc34e37477a7_51, and_assoc]
example : (check_fc34e37477a7_51 false false false false false false false false, check_fc34e37477a7_51 false false false false false false false true, check_fc34e37477a7_51 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第五十三条　违反本条例规定，有下列行为之一的，责令停止违法行为，恢复原状或者采取补救措施；逾期不恢复原状或者未采取补救措施的，按照下列规定处罚：
（一）在南水北调工程管理范围内开沟、挖洞、挖塘、建窑、修建坟墓或者弃置渣土的，处五千元以上一万元以下的罚款；
（二）在地下输水隧洞、暗渠（涵）、管道（线）上方地面修建建筑物、构筑物或者种植深根植物、堆放超重物品的，处一千元以上五千元以下的罚款；
（三）移动、覆盖、涂改、损毁标志物的，处二百元以上二千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_fc34e37477a7_53 := inBand 500000 1000000
theorem rule_fc34e37477a7_53 (fen : Nat) :
    check_fc34e37477a7_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_fc34e37477a7_53 499999, check_fc34e37477a7_53 500000, check_fc34e37477a7_53 1000000, check_fc34e37477a7_53 1000001) =
    (false, true, true, false) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第五十四条　违反本条例规定，有下列行为之一的，责令停止违法行为，并按照下列规定处罚：
（一）在堤（坝）顶、涵（管）、隧洞、暗渠、地下通信光缆等工程设施上行驶履带车辆或者超限行驶机动车的，处一千元以上五千元以下的罚款；
（二）擅自从输水渠道引水或者向输水渠道排水的，处五百元以上一千元以下的罚款；
（三）在南水北调工程管理范围内网箱（围网）养鱼、养殖水禽、非法捕（钓）鱼的，处二百元以上一千元以下的罚款；
（四）在南水北调工程管理范围内游泳、滑冰、洗涤、打场、晾晒、烧荒、放养牲畜、集市贸易或者倾倒垃圾的，处二百元以上五百元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，责令停止违法行为，并按照下列规定处罚：」
-/
def check_fc34e37477a7_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fc34e37477a7_54 (x1 x2 x3 x4 : Bool) :
    check_fc34e37477a7_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fc34e37477a7_54, and_assoc]
example : (check_fc34e37477a7_54 false false false false, check_fc34e37477a7_54 false false false true, check_fc34e37477a7_54 true false false false) =
    (false, true, true) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第五十五条　违反本条例规定，有下列行为之一的，责令停止违法行为，恢复原状或者采取补救措施，处一万元以上五万元以下的罚款：
（一）在南水北调工程管理范围内取土、采石、采砂、采矿、爆破、打井、钻探的；
（二）在南水北调工程保护范围内生产、加工、储存易燃、易爆、剧毒、放射性等危险物品或者倾倒废液、废渣等有毒有害物质，影响工程运行、危害工程安全和供水安全的；
（三）在输水干线堤顶专用道路上运输影响水质安全的危险化学品的；
（四）侵占、损毁输水河道（渠道、管道）、水库、堤防、护岸、闸门或者通信、水文水质监测设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令停止违法行为，恢复原状或者采取补救措施，处一万元以上五万元以下的罚款：」
-/
def check_fc34e37477a7_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fc34e37477a7_55 (x1 x2 x3 x4 : Bool) :
    check_fc34e37477a7_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fc34e37477a7_55, and_assoc]
example : (check_fc34e37477a7_55 false false false false, check_fc34e37477a7_55 false false false true, check_fc34e37477a7_55 true false false false) =
    (false, true, true) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第五十八条　本条例自2015年5月1日起施行。
施行日 · 「本条例自2015年5月1日起施行。」
-/
def check_fc34e37477a7_58 := reached 20150501
theorem rule_fc34e37477a7_58 (d : Nat) (h : check_fc34e37477a7_58 d) (later : Nat) (le : d ≤ later) :
    check_fc34e37477a7_58 later := reached_later h le
example : ¬ check_fc34e37477a7_58 20150430 ∧ check_fc34e37477a7_58 20150501 := by
  unfold check_fc34e37477a7_58 reached
  decide

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文
第十二条　厂务公开的时限，应当依照下列规定执行：
（一）阶段性与年度性、专项性与综合性公开的事项定期公开；
（二）直接涉及职工切身利益和依法应当公开的其他重大事项办理过程与结果随时公开；
（三）向职工代表大会或者临时职工代表大会公开的事项，应当将会议的议程和相关事项于召开会议七日前向职工公开，会议审议、通过、决定的事项应当于闭会后的三日内公开。
前款规定的公开时限不得少于十五日。
本条例规定的厂务公开事项，前两款对其公开时限未作规定，单位章程作出具体规定的，应当按照其规定执行。
日数余量 · 「三日内」
-/
def check_fedf9fe73e64_12 := remaining .day 3
theorem rule_fedf9fe73e64_12 (used : Nat) :
    (∃ r : Int, check_fedf9fe73e64_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fedf9fe73e64_12 .day 2, check_fedf9fe73e64_12 .day 3, check_fedf9fe73e64_12 .day 4, check_fedf9fe73e64_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第十四条　申报省历史文化名村，应当具备下列条件：
（一）保存文物或者非物质文化遗产较为丰富，或者与重要历史事件和历史名人密切相关；
（二）传统风貌建筑集中，能够反映本地区建筑的文化特色、民族特色；
（三）保留着传统格局和历史风貌。
全部条件 · 「申报省历史文化名村，应当具备下列条件：」
-/
def check_0e7762a63ea7_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0e7762a63ea7_14 (x1 x2 x3 : Bool) :
    check_0e7762a63ea7_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0e7762a63ea7_14, and_assoc]
example : (check_0e7762a63ea7_14 true true true, check_0e7762a63ea7_14 true true false, check_0e7762a63ea7_14 false true true) =
    (true, false, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第十五条　申报历史文化街区，应当具备下列条件：
（一）有比较完整的历史风貌；
（二）构成风貌的历史建筑和环境要素具备历史真实性；
（三）核心保护范围用地面积不小于一公顷；
（四）历史文化街区核心保护范围内的不可移动文物、历史建筑、传统风貌建筑的总用地面积占核心保护范围内建筑总用地面积的比例一般不小于百分之六十。
全部条件 · 「申报历史文化街区，应当具备下列条件：」
-/
def check_0e7762a63ea7_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0e7762a63ea7_15 (x1 x2 x3 x4 : Bool) :
    check_0e7762a63ea7_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0e7762a63ea7_15, and_assoc]
example : (check_0e7762a63ea7_15 true true true true, check_0e7762a63ea7_15 true true true false, check_0e7762a63ea7_15 false true true true) =
    (true, false, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第四十六条　违反本条例规定，在历史文化名城、名镇、名村保护范围内有下列行为之一的，由城市、县人民政府保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，保护主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的；
（四）法律、法规禁止的其他行为。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_0e7762a63ea7_46 := inBand 50000000 100000000
theorem rule_0e7762a63ea7_46 (fen : Nat) :
    check_0e7762a63ea7_46 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_0e7762a63ea7_46 49999999, check_0e7762a63ea7_46 50000000, check_0e7762a63ea7_46 100000000, check_0e7762a63ea7_46 100000001) =
    (false, true, true, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第四十七条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化名城、名镇、名村和历史文化街区、历史建筑标志物的，由城市、县人民政府保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0e7762a63ea7_47 := inBand 1000000 5000000
theorem rule_0e7762a63ea7_47 (fen : Nat) :
    check_0e7762a63ea7_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0e7762a63ea7_47 999999, check_0e7762a63ea7_47 1000000, check_0e7762a63ea7_47 5000000, check_0e7762a63ea7_47 5000001) =
    (false, true, true, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第四十八条　违反本条例规定，冒用历史文化名城、名镇、名村和历史文化街区名称的，由城市、县人民政府保护主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0e7762a63ea7_48 := inBand 5000000 10000000
theorem rule_0e7762a63ea7_48 (fen : Nat) :
    check_0e7762a63ea7_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0e7762a63ea7_48 4999999, check_0e7762a63ea7_48 5000000, check_0e7762a63ea7_48 10000000, check_0e7762a63ea7_48 10000001) =
    (false, true, true, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第四十九条　违反本条例规定，堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全的，由城市、县人民政府保护主管部门或者相关执法部门责令改正；处二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0e7762a63ea7_49 := inBand 200000 2000000
theorem rule_0e7762a63ea7_49 (fen : Nat) :
    check_0e7762a63ea7_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0e7762a63ea7_49 199999, check_0e7762a63ea7_49 200000, check_0e7762a63ea7_49 2000000, check_0e7762a63ea7_49 2000001) =
    (false, true, true, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第五十条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由城市、县人民政府保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，保护主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_0e7762a63ea7_50 := inBand 20000000 50000000
theorem rule_0e7762a63ea7_50 (fen : Nat) :
    check_0e7762a63ea7_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_0e7762a63ea7_50 19999999, check_0e7762a63ea7_50 20000000, check_0e7762a63ea7_50 50000000, check_0e7762a63ea7_50 50000001) =
    (false, true, true, false) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第五十一条　违反本条例规定，未经保护主管部门会同同级文物主管部门批准，有下列行为之一的，由城市、县人民政府保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，保护主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）在历史文化名镇、名村和历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
单位或者个人进行本条例第三十条规定的活动，或者经批准进行本条第一款规定的活动，但是在活动过程中对传统格局、历史风貌或者历史建筑构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0e7762a63ea7_51 := inBand 5000000 10000000
theorem rule_0e7762a63ea7_51 (fen : Nat) :
    check_0e7762a63ea7_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0e7762a63ea7_51 4999999, check_0e7762a63ea7_51 5000000, check_0e7762a63ea7_51 10000000, check_0e7762a63ea7_51 10000001) =
    (false, true, true, false) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文
第十二条　县乡两级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照本细则的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_1e09e07284c3_12 := remaining .day 30
theorem rule_1e09e07284c3_12 (used : Nat) :
    (∃ r : Int, check_1e09e07284c3_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1e09e07284c3_12 .day 29, check_1e09e07284c3_12 .day 30, check_1e09e07284c3_12 .day 31, check_1e09e07284c3_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第二十九条　家庭暴力行为具有下列情形之一，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书：
（一）情节特别轻微的；
（二）加害人主动消除或者减轻危害后果，并取得受害人谅解的；
（三）当事人自行和解并履行和解协议,双方当事人书面申请并经公安机关认可的；
（四）经公安机关调解处理，当事人达成协议的；
（五）其他依法不予治安管理处罚的家庭暴力行为。
任一情形 · 「家庭暴力行为具有下列情形之一，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书：」
-/
def check_056e36bc6b07_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_056e36bc6b07_29 (x1 x2 x3 x4 x5 : Bool) :
    check_056e36bc6b07_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_056e36bc6b07_29, and_assoc]
example : (check_056e36bc6b07_29 false false false false false, check_056e36bc6b07_29 false false false false true, check_056e36bc6b07_29 true false false false false) =
    (false, true, true) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第四十九条　被申请人违反人身安全保护令，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，人民法院应当给予训诫，可以根据情节轻重处以五百元以上一千元以下罚款、十五日以下拘留。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_056e36bc6b07_49 := inBand 50000 100000
theorem rule_056e36bc6b07_49 (fen : Nat) :
    check_056e36bc6b07_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_056e36bc6b07_49 49999, check_056e36bc6b07_49 50000, check_056e36bc6b07_49 100000, check_056e36bc6b07_49 100001) =
    (false, true, true, false) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第五十四条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_056e36bc6b07_54 := reached 20190101
theorem rule_056e36bc6b07_54 (d : Nat) (h : check_056e36bc6b07_54 d) (later : Nat) (le : d ≤ later) :
    check_056e36bc6b07_54 later := reached_later h le
example : ¬ check_056e36bc6b07_54 20181231 ∧ check_056e36bc6b07_54 20190101 := by
  unfold check_056e36bc6b07_54 reached
  decide

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文
第七条　餐饮服务经营者应当建立健全食材采购、运输、储存、加工、配送、销售等环节的节约管理制度和规范，将反食品浪费理念融入菜单设计、菜品制作，并采取下列措施，防止食品浪费：
（一）开展从业人员职业培训，将珍惜粮食、反对浪费纳入培训内容；
（二）在显著位置张贴或者摆放节约食物、杜绝浪费的标识，提醒消费者适量点餐；
（三）合理确定食品菜品的数量、分量；
（四）为消费者按需提供半份菜、小份菜等不同规格的选择；
（五）配备公勺、公筷；
（六）为消费者提供环保卫生的打包服务。
餐饮服务经营者可以通过充实菜单信息，明示菜品主辅配料、口味、分量、建议消费人数等信息；对参与"光盘行动"的消费者，可以通过返现、打折、积分、停车优惠等多种方式给予奖励。
餐饮服务经营者不得误导、诱导消费者超量点餐。误导、诱导消费者超量点餐造成明显浪费的，由县级以上人民政府市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下的罚款。
餐饮服务经营者不得设置最低消费额。设置最低消费额的，由县级以上人民政府市场监督管理部门或者县级以上人民政府指定的部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8eb69f845e54_7 := inBand 100000 1000000
theorem rule_8eb69f845e54_7 (fen : Nat) :
    check_8eb69f845e54_7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8eb69f845e54_7 99999, check_8eb69f845e54_7 100000, check_8eb69f845e54_7 1000000, check_8eb69f845e54_7 1000001) =
    (false, true, true, false) := by decide

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文
第二十一条　禁止下列影响台儿庄古城环境卫生的行为：
（一）在水体内洗涤物品，污染水质；
（二）放养家禽、家畜；
（三）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖残渣；
（四）在建筑物、树木上涂写、刻画，未经批准在建筑物、公共设施、树木上悬挂、张贴宣传品；
（五）运输液体、散装货物未作密封、包扎、覆盖；
（六）临街工地不设置护栏或者不作遮挡，停工场地不及时整理，竣工后不及时清理和平整场地，乱堆乱倒建筑垃圾；
（七）焚烧沥青、油毡、橡胶、塑料、皮革等产生有毒有害烟尘和恶臭气体的物质；
（八）向古运河和其他水体排放污水，乱倒垃圾、工业废渣和其他废弃物品；
（九）影响环境卫生的其他行为。
禁止行为 · 「禁止下列影响台儿庄古城环境卫生的行为：」
-/
def check_8da92f8a6530_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8da92f8a6530_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8da92f8a6530_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8da92f8a6530_21, and_assoc]
example : (check_8da92f8a6530_21 false false false false false false false false false, check_8da92f8a6530_21 false false false false false false false false true, check_8da92f8a6530_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文
第三十三条　违反本条例规定，有下列行为之一的，由台儿庄古城保护管理机构责令改正，处五万元以上三十万元以下罚款：
（一）擅自维修、改造台儿庄古城的建筑物或者构筑物、道路、水系和其他设施的；
（二）擅自改变台儿庄古城核心区内现有街巷、水系、建筑的空间尺度和布局以及建筑现状的；
（三）对台儿庄古城的房屋进行装修装饰改变其主体结构，或者损毁其房屋外立面以及砖雕、石雕、木雕的。
任一情形 · 「违反本条例规定，有下列行为之一的，由台儿庄古城保护管理机构责令改正，处五万元以上三十万元以下罚款：」
-/
def check_8da92f8a6530_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8da92f8a6530_33 (x1 x2 x3 : Bool) :
    check_8da92f8a6530_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8da92f8a6530_33, and_assoc]
example : (check_8da92f8a6530_33 false false false, check_8da92f8a6530_33 false false true, check_8da92f8a6530_33 true false false) =
    (false, true, true) := by decide

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文
第三十四条　违反本条例规定，在台儿庄古城功能配套区内建设与台儿庄古城功能、性质无直接关系的设施，或者建筑的体量、高度、色彩以及形式与台儿庄古城核心区风貌不一致的，由台儿庄古城保护管理机构责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8da92f8a6530_34 := inBand 1000000 5000000
theorem rule_8da92f8a6530_34 (fen : Nat) :
    check_8da92f8a6530_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8da92f8a6530_34 999999, check_8da92f8a6530_34 1000000, check_8da92f8a6530_34 5000000, check_8da92f8a6530_34 5000001) =
    (false, true, true, false) := by decide

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文
第三十二条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_78a160f67446_32 := reached 20190101
theorem rule_78a160f67446_32 (d : Nat) (h : check_78a160f67446_32 d) (later : Nat) (le : d ≤ later) :
    check_78a160f67446_32 later := reached_later h le
example : ¬ check_78a160f67446_32 20181231 ∧ check_78a160f67446_32 20190101 := by
  unfold check_78a160f67446_32 reached
  decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第十一条　法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理：
（一）法定代表人或者负责人受过刑事处罚或者开除公职处分的；
（二）司法鉴定机构负责人人选不符合本条例规定条件的；
（三）曾被吊销《司法鉴定许可证》的；
（四）法律、法规、规章规定不予受理的其他情形。
任一情形 · 「法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理：」
-/
def check_980f8451f170_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_980f8451f170_11 (x1 x2 x3 x4 : Bool) :
    check_980f8451f170_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_980f8451f170_11, and_assoc]
example : (check_980f8451f170_11 false false false false, check_980f8451f170_11 false false false true, check_980f8451f170_11 true false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第十二条　法人或者其他组织申请设立司法鉴定机构，应当向所在地设区的市人民政府司法行政部门申请并提交相关材料。受理申请的部门应当自受理之日起二十日内进行审查，将审查意见和全部申请材料直接报送省人民政府司法行政部门。省人民政府司法行政部门应当自收到报送材料之日起二十日内予以审核，作出是否准予登记的决定，准予登记的，自作出决定之日起十日内向申请人颁发《司法鉴定许可证》；不准予登记的，书面通知申请人并说明理由。
司法行政部门组织专家对申请人的仪器、设备、执业场所和检测实验室进行评审，所需时间不计算在前款规定的期限内。
日数余量 · 「自受理之日起二十日内」
-/
def check_980f8451f170_12 := remaining .day 20
theorem rule_980f8451f170_12 (used : Nat) :
    (∃ r : Int, check_980f8451f170_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_980f8451f170_12 .day 19, check_980f8451f170_12 .day 20, check_980f8451f170_12 .day 21, check_980f8451f170_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第十四条　司法鉴定机构变更名称、负责人、业务范围、资金数额、司法鉴定人，以及设立司法鉴定机构的法人或者其他组织变更法定代表人或者负责人，应当依照本条例第十二条规定向司法行政部门申请变更登记；变更其他登记事项，应当自变更之日起十五日内向省人民政府司法行政部门备案。
司法鉴定机构因登记事项发生变化不能保持法定设立条件，可以自发生变化之日起十五日内向省人民政府司法行政部门申请停业整改，期限不超过一年；整改达到设立条件，可以申请恢复执业。
司法鉴定机构因登记事项发生变化不能保持某项司法鉴定业务执业条件，可以依照前款规定申请停业整改，期限不超过一年；整改达到执业条件，可以申请恢复从事该项业务；逾期不申请停业整改或者整改期满仍不符合执业条件以及整改期满不申请恢复从事该项业务的，应当依照本条第一款规定办理业务范围变更登记。
日数余量 · 「自变更之日起十五日内」
-/
def check_980f8451f170_14 := remaining .day 15
theorem rule_980f8451f170_14 (used : Nat) :
    (∃ r : Int, check_980f8451f170_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_980f8451f170_14 .day 14, check_980f8451f170_14 .day 15, check_980f8451f170_14 .day 16, check_980f8451f170_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第十五条　有下列情形之一的，由省人民政府司法行政部门依法撤销登记：
（一）以欺诈、贿赂等不正当手段取得登记的；
（二）违反法定程序准予登记的；
（三）对不符合法定条件的申请准予登记的；
（四）法律、法规规定应当撤销登记的其他情形。
任一情形 · 「有下列情形之一的，由省人民政府司法行政部门依法撤销登记：」
-/
def check_980f8451f170_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_980f8451f170_15 (x1 x2 x3 x4 : Bool) :
    check_980f8451f170_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_980f8451f170_15, and_assoc]
example : (check_980f8451f170_15 false false false false, check_980f8451f170_15 false false false true, check_980f8451f170_15 true false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第二十二条　个人申请登记从事司法鉴定业务，有下列情形之一的，司法行政部门不予受理：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）曾被吊销《司法鉴定人执业证》的；
（四）无民事行为能力或者限制行为能力的；
（五）未参加岗位培训或者培训不合格的；
（六）法律、法规、规章规定不予受理的其他情形。
任一情形 · 「个人申请登记从事司法鉴定业务，有下列情形之一的，司法行政部门不予受理：」
-/
def check_980f8451f170_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_980f8451f170_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_980f8451f170_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_980f8451f170_22, and_assoc]
example : (check_980f8451f170_22 false false false false false false, check_980f8451f170_22 false false false false false true, check_980f8451f170_22 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第二十四条　司法鉴定人有下列情形之一的，省人民政府司法行政部门应当注销其《司法鉴定人执业证》：
（一）申请终止司法鉴定执业的；
（二）死亡或者丧失行为能力的；
（三）司法鉴定人登记被依法撤销的；
（四）所在司法鉴定机构终止后六个月内未依法申请变更执业机构的；
（五）司法鉴定人不能保持执业条件的；
（六）《司法鉴定人执业证》被依法吊销或者有效期满未申请延续的；
（七）受到开除公职处分的；
（八）法律、法规、规章规定应当注销的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，省人民政府司法行政部门应当注销其《司法鉴定人执业证》：」
-/
def check_980f8451f170_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_980f8451f170_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_980f8451f170_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_980f8451f170_24, and_assoc]
example : (check_980f8451f170_24 false false false false false false false false, check_980f8451f170_24 false false false false false false false true, check_980f8451f170_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第三十条　司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：
（一）委托事项超出本机构业务范围的；
（二）鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定事项的用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者相关技术规范的；
（五）鉴定要求超出本机构技术条件和鉴定能力的；
（六）委托人拒绝签订司法鉴定协议书的；
（七）司法鉴定机构负责人应当回避的；
（八）法律、法规、规章规定不得受理的其他情形。
任一情形 · 「司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：」
-/
def check_980f8451f170_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_980f8451f170_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_980f8451f170_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_980f8451f170_30, and_assoc]
example : (check_980f8451f170_30 false false false false false false false false, check_980f8451f170_30 false false false false false false false true, check_980f8451f170_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第三十二条　司法鉴定机构受理鉴定委托后，应当指定本机构两名以上具有委托鉴定事项执业资格的司法鉴定人进行鉴定。
司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与委托人、委托鉴定事项或者鉴定事项涉及的案件有利害关系的；
（二）曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的；
（三）法律、法规、规章规定应当回避的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_980f8451f170_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_980f8451f170_32 (x1 x2 x3 : Bool) :
    check_980f8451f170_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_980f8451f170_32, and_assoc]
example : (check_980f8451f170_32 false false false, check_980f8451f170_32 false false true, check_980f8451f170_32 true false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第三十九条　有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：
（一）委托人增加新的鉴定要求的；
（二）委托人发现委托的鉴定事项有遗漏的；
（三）委托人提供或者补充新的鉴定材料的；
（四）需要补充鉴定的其他情形。
任一情形 · 「有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：」
-/
def check_980f8451f170_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_980f8451f170_39 (x1 x2 x3 x4 : Bool) :
    check_980f8451f170_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_980f8451f170_39, and_assoc]
example : (check_980f8451f170_39 false false false false, check_980f8451f170_39 false false false true, check_980f8451f170_39 true false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第四十八条　投诉有下列情形之一的，不予受理：
（一）投诉事项不属于本部门管辖的；
（二）投诉事项已经司法行政部门处理，或者经行政复议、行政诉讼结案，没有新的事实和证据的；
（三）对司法鉴定意见或者人民法院采信司法鉴定意见的决定有异议的；
（四）对司法鉴定程序规则和技术规范有异议的；
（五）法律、法规、规章规定不予受理的其他情形。
任一情形 · 「投诉有下列情形之一的，不予受理：」
-/
def check_980f8451f170_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_980f8451f170_48 (x1 x2 x3 x4 x5 : Bool) :
    check_980f8451f170_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_980f8451f170_48, and_assoc]
example : (check_980f8451f170_48 false false false false false, check_980f8451f170_48 false false false false true, check_980f8451f170_48 true false false false false) =
    (false, true, true) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第五十一条　违反本条例，司法鉴定机构有下列行为之一的，由设区的市以上人民政府司法行政部门根据情节轻重给予警告、停止执业三个月以上一年以下的处罚，可以并处一万元以上五万元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记的业务范围执业的；
（二）登记事项发生变化，未依法办理变更登记或者备案的；
（三）涂改、出借、出租、转让《司法鉴定许可证》的；
（四）以诋毁其他司法鉴定机构、司法鉴定人或者支付介绍费、进行虚假宣传等不正当手段招揽业务的；
（五）违反规定接受委托、收取费用的；
（六）应当停业整改或者终止，继续从事司法鉴定业务的；
（七）受理委托后，无正当理由拒绝或者不按时出具司法鉴定文书的；
（八）组织未经登记的人员违反规定从事司法鉴定业务或者组织司法鉴定人超出本人登记的业务范围执业的；
（九）组织司法鉴定人违反司法鉴定程序、技术标准和操作规范进行鉴定的；
（十）拒绝履行司法鉴定援助义务的；
（十一）拒绝接受司法行政部门监督、检查或者采取提供虚假材料等手段弄虚作假的；
（十二）对本机构司法鉴定人疏于管理，造成严重后果的。
司法鉴定机构受到处罚的，对其负责人根据情节轻重给予警告、停止执业三个月以上一年以下的处罚，可以并处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_980f8451f170_51 := inBand 1000000 5000000
theorem rule_980f8451f170_51 (fen : Nat) :
    check_980f8451f170_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_980f8451f170_51 999999, check_980f8451f170_51 1000000, check_980f8451f170_51 5000000, check_980f8451f170_51 5000001) =
    (false, true, true, false) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第五十三条　违反本条例，司法鉴定人有下列行为之一的，由设区的市以上人民政府司法行政部门根据情节轻重给予警告、停止执业三个月以上六个月以下的处罚，可以并处二千元以上一万元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记的业务范围从事司法鉴定业务的；
（二）同时在两个以上司法鉴定机构执业的；
（三）涂改、出借、出租、转让《司法鉴定人执业证》的；
（四）私自接受委托、收取费用或者当事人财物的；
（五）停业整改期间或者所在司法鉴定机构终止，继续从事司法鉴定业务的；
（六）违反保密和回避规定的；
（七）违反司法鉴定程序、技术标准和操作规范进行司法鉴定的；
（八）无正当理由拒绝或者不按时出具司法鉴定文书的；
（九）拒绝履行司法鉴定援助义务的；
（十）拒绝接受司法行政部门监督、检查或者采取提供虚假材料等手段弄虚作假的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_980f8451f170_53 := inBand 200000 1000000
theorem rule_980f8451f170_53 (fen : Nat) :
    check_980f8451f170_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_980f8451f170_53 199999, check_980f8451f170_53 200000, check_980f8451f170_53 1000000, check_980f8451f170_53 1000001) =
    (false, true, true, false) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第五十五条　违反本条例，司法鉴定人有下列行为之一的，由省人民政府司法行政部门吊销其《司法鉴定人执业证》：
（一）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（二）故意作虚假鉴定的；
（三）受到停止执业处罚期间继续从事司法鉴定业务的；
（四）受到停止执业处罚期满后二年内，又发生应当给予停止执业处罚情形的。
任一情形 · 「违反本条例，司法鉴定人有下列行为之一的，由省人民政府司法行政部门吊销其《司法鉴定人执业证》：」
-/
def check_980f8451f170_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_980f8451f170_55 (x1 x2 x3 x4 : Bool) :
    check_980f8451f170_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_980f8451f170_55, and_assoc]
example : (check_980f8451f170_55 false false false false, check_980f8451f170_55 false false false true, check_980f8451f170_55 true false false false) =
    (false, true, true) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。
报送规范性文件备案，应当提交备案报告、规范性文件文本、说明等文件和制定依据，一式五份；同时报送电子文本，电子文本应当通过备案审查综合信息平台报送。
每年1月31日前，制定机关应当将上一年度制定、修改和废止的文件目录报送备查。
日数余量 · 「自公布之日起三十日内」
-/
def check_3e603cd6703c_11 := remaining .day 30
theorem rule_3e603cd6703c_11 (used : Nat) :
    (∃ r : Int, check_3e603cd6703c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3e603cd6703c_11 .day 29, check_3e603cd6703c_11 .day 30, check_3e603cd6703c_11 .day 31, check_3e603cd6703c_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第十二条　备案审查工作机构应当自收到备案文件之日起十日内进行形式审查。对符合备案要求的，予以登记；对不属于本条例规定备案范围的，予以退回并说明理由；对备案文件不齐全或者不符合格式标准和要求的，通知制定机关十日内补充报送或者重新报送备案。
属于有关国家机关制定的内部工作制度、人事任免、对具体事项作出处理决定、向上级机关请示、报告或者会议材料等不具有普遍约束力、反复适用性的文件，备案审查工作机构对其不予备案登记。
日数余量 · 「自收到备案文件之日起十日内」
-/
def check_3e603cd6703c_12 := remaining .day 10
theorem rule_3e603cd6703c_12 (used : Nat) :
    (∃ r : Int, check_3e603cd6703c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3e603cd6703c_12 .day 9, check_3e603cd6703c_12 .day 10, check_3e603cd6703c_12 .day 11, check_3e603cd6703c_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第十七条　备案审查工作机构应当自收到审查建议之日起十五日内，将以下初步处理意见告知审查建议提起人：
（一）是否符合启动审查程序的情形；
（二）审查建议内容不完整的，予以补充；
（三）对不属于本级人民代表大会常务委员会备案范围的，拟移送审查的情况或者告知其向其他备案审查机关提出；
（四）其他初步处理意见。
日数余量 · 「自收到审查建议之日起十五日内」
-/
def check_3e603cd6703c_17 := remaining .day 15
theorem rule_3e603cd6703c_17 (used : Nat) :
    (∃ r : Int, check_3e603cd6703c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3e603cd6703c_17 .day 14, check_3e603cd6703c_17 .day 15, check_3e603cd6703c_17 .day 16, check_3e603cd6703c_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第十八条　经备案审查工作机构研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的规范性文件的相关规定，已经修改、废止或者失效的；
（二）建议审查的规范性文件，制定机关同意修改或者废止的；
（三）建议审查的规范性文件的同一规定，已经审查并有审查结论的；
（四）建议审查的理由明显不成立的；
（五）其他不启动审查程序的情形。
任一情形 · 「经备案审查工作机构研究，审查建议有下列情形之一的，可以不启动审查程序：」
-/
def check_3e603cd6703c_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3e603cd6703c_18 (x1 x2 x3 x4 x5 : Bool) :
    check_3e603cd6703c_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3e603cd6703c_18, and_assoc]
example : (check_3e603cd6703c_18 false false false false false, check_3e603cd6703c_18 false false false false true, check_3e603cd6703c_18 true false false false false) =
    (false, true, true) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第二十条　人民代表大会专门委员会、常务委员会工作机构对规范性文件进行审查有下列情形之一的，可以组织开展专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及生态环境保护、政府债务、教育、医疗、就业等人民群众切身利益和社会普遍关注的重大问题；
（四）上级人大及其常委会要求开展专项审查；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
任一情形 · 「人民代表大会专门委员会、常务委员会工作机构对规范性文件进行审查有下列情形之一的，可以组织开展专项审查：」
-/
def check_3e603cd6703c_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3e603cd6703c_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3e603cd6703c_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3e603cd6703c_20, and_assoc]
example : (check_3e603cd6703c_20 false false false false false false, check_3e603cd6703c_20 false false false false false true, check_3e603cd6703c_20 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第三十三条　备案审查工作机构发现规范性文件有下列情形之一的，可以提醒制定机关在实施和修改规范性文件时予以注意：
（一）引用的法律、法规已经修改或者废止；
（二）规定的事项不明确；
（三）可能造成理解歧义、执行不当等问题；
（四）不符合规范性文件制定技术要求；
（五）其他不规范或者可能影响规范性文件适用的情形。
任一情形 · 「备案审查工作机构发现规范性文件有下列情形之一的，可以提醒制定机关在实施和修改规范性文件时予以注意：」
-/
def check_3e603cd6703c_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3e603cd6703c_33 (x1 x2 x3 x4 x5 : Bool) :
    check_3e603cd6703c_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3e603cd6703c_33, and_assoc]
example : (check_3e603cd6703c_33 false false false false false, check_3e603cd6703c_33 false false false false true, check_3e603cd6703c_33 true false false false false) =
    (false, true, true) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第三十五条　人民代表大会常务委员会会议经过审议，认为规范性文件应当予以撤销的，作出撤销决定并向社会公布。
人民代表大会常务委员会要求修改或者废止、清理规范性文件的，制定机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_3e603cd6703c_35 := remaining .day 30
theorem rule_3e603cd6703c_35 (used : Nat) :
    (∃ r : Int, check_3e603cd6703c_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3e603cd6703c_35 .day 29, check_3e603cd6703c_35 .day 30, check_3e603cd6703c_35 .day 31, check_3e603cd6703c_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第三十六条　备案审查工作机构应当在规范性文件审查工作结束后十五日内，将审查结果向审查要求、审查建议提起人反馈。
日数余量 · 「十五日内」
-/
def check_3e603cd6703c_36 := remaining .day 15
theorem rule_3e603cd6703c_36 (used : Nat) :
    (∃ r : Int, check_3e603cd6703c_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3e603cd6703c_36 .day 14, check_3e603cd6703c_36 .day 15, check_3e603cd6703c_36 .day 16, check_3e603cd6703c_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文
第七条　商品房预售应当符合下列条件：
（一）已交纳全部土地使用权出让金，取得土地使用权证书；
（二）持有建设工程规划许可证和施工许可证；
（三）按照提供的预售商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并确定施工进度和竣工交付日期。
全部条件 · 「商品房预售应当符合下列条件：」
-/
def check_7ee3cbba4920_7 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_7ee3cbba4920_7 (x1 x2 x3 : Bool) :
    check_7ee3cbba4920_7 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_7ee3cbba4920_7, and_assoc]
example : (check_7ee3cbba4920_7 true true true, check_7ee3cbba4920_7 true true false, check_7ee3cbba4920_7 false true true) =
    (true, false, false) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文
第三十四条　商品房已经预售的，房地产开发企业不得擅自变更其规划、设计。
经依法批准的规划、设计变更，导致商品房的结构型式、户型、空间尺寸、朝向环境等发生变化，或者出现合同当事人约定的其他对商品房质量、使用功能产生不良影响情形的，房地产开发企业应当自变更之日起十日内，书面通知买受人并承担违约责任，买受人有权解除合同。
日数余量 · 「自变更之日起十日内」
-/
def check_7ee3cbba4920_34 := remaining .day 10
theorem rule_7ee3cbba4920_34 (used : Nat) :
    (∃ r : Int, check_7ee3cbba4920_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7ee3cbba4920_34 .day 9, check_7ee3cbba4920_34 .day 10, check_7ee3cbba4920_34 .day 11, check_7ee3cbba4920_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文
第四十六条　违反本条例规定，房地产开发企业或者商品房承销机构在销售商品房过程中，分割拆零销售住宅商品房或者未按照规定在商品房销售场所明示有关文件和材料的，由商品房销售管理部门责令限期改正，给予警告，并可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7ee3cbba4920_46 := inBand 1000000 5000000
theorem rule_7ee3cbba4920_46 (fen : Nat) :
    check_7ee3cbba4920_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7ee3cbba4920_46 999999, check_7ee3cbba4920_46 1000000, check_7ee3cbba4920_46 5000000, check_7ee3cbba4920_46 5000001) =
    (false, true, true, false) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文
第四十七条　违反本条例规定，房地产开发企业或者商品房承销机构在销售商品房过程中有下列行为之一的，由商品房销售管理部门责令限期改正，给予警告，并可处以三万元以上十万元以下的罚款：
（一）未按照规定的现售条件销售商品房的；
（二）采取返本销售或者变相返本销售的方式销售商品房的；
（三）采取售后包租或者变相售后包租的方式销售未建成商品房的。
任一情形 · 「违反本条例规定，房地产开发企业或者商品房承销机构在销售商品房过程中有下列行为之一的，由商品房销售管理部门责令限期改正，给予警告，并可处以三万元以上十万元以下的罚款：」
-/
def check_7ee3cbba4920_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7ee3cbba4920_47 (x1 x2 x3 : Bool) :
    check_7ee3cbba4920_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7ee3cbba4920_47, and_assoc]
example : (check_7ee3cbba4920_47 false false false, check_7ee3cbba4920_47 false false true, check_7ee3cbba4920_47 true false false) =
    (false, true, true) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文
第十四条　接受省外转入固体废物的单位，应当具备主体资格和实际贮存、利用、处置能力，不得有下列行为：
（一）以利用名义进行处置；
（二）以利用或者处置名义长期贮存；
（三）以副产品、原料、燃料等名义接受固体废物。
禁止行为 · 「接受省外转入固体废物的单位，应当具备主体资格和实际贮存、利用、处置能力，不得有下列行为：」
-/
def check_0655d78b77ae_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0655d78b77ae_14 (x1 x2 x3 : Bool) :
    check_0655d78b77ae_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0655d78b77ae_14, and_assoc]
example : (check_0655d78b77ae_14 false false false, check_0655d78b77ae_14 false false true, check_0655d78b77ae_14 true false false) =
    (false, true, true) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文
第四十七条　违反本条例规定，接受省外转入固体废物的单位有下列行为之一的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭：
（一）不具备主体资格或者实际贮存、利用、处置能力的；
（二）以利用名义进行处置的；
（三）以利用或者处置名义长期贮存的；
（四）以副产品、原料、燃料等名义接受固体废物的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0655d78b77ae_47 := inBand 10000000 100000000
theorem rule_0655d78b77ae_47 (fen : Nat) :
    check_0655d78b77ae_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0655d78b77ae_47 9999999, check_0655d78b77ae_47 10000000, check_0655d78b77ae_47 100000000, check_0655d78b77ae_47 100000001) =
    (false, true, true, false) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文
第四十八条　违反本条例规定，接受省外转入固体废物的单位发现固体废物的名称、数量、特性、形态等与审批内容或者备案信息不符，未及时向所在地人民政府生态环境主管部门报告的，由生态环境主管部门责令改正，处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_0655d78b77ae_48 := inBand 300000 1000000
theorem rule_0655d78b77ae_48 (fen : Nat) :
    check_0655d78b77ae_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_0655d78b77ae_48 299999, check_0655d78b77ae_48 300000, check_0655d78b77ae_48 1000000, check_0655d78b77ae_48 1000001) =
    (false, true, true, false) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文
第四十九条　违反本条例规定，产生危险废物的单位发生重大改变事项后未调整危险废物管理计划的，由生态环境主管部门责令改正，没收违法所得，处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_0655d78b77ae_49 := inBand 5000000 20000000
theorem rule_0655d78b77ae_49 (fen : Nat) :
    check_0655d78b77ae_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0655d78b77ae_49 4999999, check_0655d78b77ae_49 5000000, check_0655d78b77ae_49 20000000, check_0655d78b77ae_49 20000001) =
    (false, true, true, false) := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第十条　国家安全机关对建设项目的国家安全事项审查，应当在收到申请之日起十个工作日内进行，对符合国家安全要求的，出具批准意见书；对不符合国家安全要求的，出具不予批准意见书并说明理由。
对不予批准，但是采取技术安全防范措施可以消除隐患的建设项目，建设单位按照国家安全机关要求制定整改方案后，可以重新提出申请。
工作日数余量 · 「十个工作日内」
-/
def check_68e7e3060abe_10 := remaining .workday 10
theorem rule_68e7e3060abe_10 (used : Nat) :
    (∃ r : Int, check_68e7e3060abe_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_68e7e3060abe_10 .workday 9, check_68e7e3060abe_10 .workday 10, check_68e7e3060abe_10 .workday 11, check_68e7e3060abe_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第二十一条　违反本条例，有下列行为之一的，由国家安全机关责令限期改正；逾期不改正的，责令停止建设或者使用，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款，有违法所得的，没收违法所得：
（一）建设项目未经国家安全事项审批进行建设的；
（二）国家安全技术防范设备、设施未经国家安全机关验收合格，建设工程投入使用的；
（三）房屋等建筑物、构筑物以及场地未经国家安全事项审批，出租、出售、赠与或者以其他方式提供给境外机构、组织和人员的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_68e7e3060abe_21 := inBand 100000 500000
theorem rule_68e7e3060abe_21 (fen : Nat) :
    check_68e7e3060abe_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_68e7e3060abe_21 99999, check_68e7e3060abe_21 100000, check_68e7e3060abe_21 500000, check_68e7e3060abe_21 500001) =
    (false, true, true, false) := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第二十二条　违反本条例，互联网以及其他公共信息网络运营商、服务商拒绝落实技术安全防范措施或者拒绝删除涉及泄露国家秘密信息的，由国家安全机关责令改正；拒不改正的，处一万元以上五万元以下罚款，并由其主管部门依法处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_68e7e3060abe_22 := inBand 1000000 5000000
theorem rule_68e7e3060abe_22 (fen : Nat) :
    check_68e7e3060abe_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_68e7e3060abe_22 999999, check_68e7e3060abe_22 1000000, check_68e7e3060abe_22 5000000, check_68e7e3060abe_22 5000001) =
    (false, true, true, false) := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第二十四条　违反本条例，被检查单位拒绝落实技术安全防范措施的，由国家安全机关责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；被检查单位直接负责的主管人员和其他直接责任人员属于国家工作人员的，依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_68e7e3060abe_24 := inBand 500000 2000000
theorem rule_68e7e3060abe_24 (fen : Nat) :
    check_68e7e3060abe_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_68e7e3060abe_24 499999, check_68e7e3060abe_24 500000, check_68e7e3060abe_24 2000000, check_68e7e3060abe_24 2000001) =
    (false, true, true, false) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第三十三条　被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的，作出房屋征收决定的人民政府应当催告当事人履行搬迁义务，催告书送达十日后当事人仍未履行搬迁义务的，可以自被征收人的法定起诉期限届满之日起三个月内，依法向被征收房屋所在地有管辖权的人民法院申请强制执行。
人民法院对强制执行的申请进行书面审查，对符合法律规定的，应当自立案之日起三十日内作出执行裁定，并向被执行人发出执行通知书，责令其在指定的期限内履行搬迁义务；对拒不履行搬迁义务的，依法强制执行。
日数余量 · 「自立案之日起三十日内」
-/
def check_344b89e5164a_33 := remaining .day 30
theorem rule_344b89e5164a_33 (used : Nat) :
    (∃ r : Int, check_344b89e5164a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_344b89e5164a_33 .day 29, check_344b89e5164a_33 .day 30, check_344b89e5164a_33 .day 31, check_344b89e5164a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第四十三条　被征收人或者房屋征收部门对评估报告有异议的，应当自收到评估报告之日起十日内，向房地产价格评估机构书面申请复核。房地产价格评估机构应当自收到复核申请之日起十日内进行复核，出具复核结果。
对复核结果有异议的，应当自收到复核结果之日起十日内向设区的市房地产价格评估专家委员会申请鉴定。房地产价格评估专家委员会应当自收到鉴定申请之日起十日内对评估报告进行审核，出具鉴定结论。
鉴定结论认为评估报告存在错误的，房地产价格评估机构应当改正错误，重新出具评估报告。
房地产价格评估专家委员会成员由设区的市房屋征收部门从注册房地产估价师以及价格、房地产、土地、城乡规划、法律等方面的专家中选定组成，并予以公示。
日数余量 · 「自收到评估报告之日起十日内」
-/
def check_344b89e5164a_43 := remaining .day 10
theorem rule_344b89e5164a_43 (used : Nat) :
    (∃ r : Int, check_344b89e5164a_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_344b89e5164a_43 .day 9, check_344b89e5164a_43 .day 10, check_344b89e5164a_43 .day 11, check_344b89e5164a_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文
第二十七条　土地整治项目竣工验收合格后，项目承担单位应当在三十日内，将土地整治形成的新增耕地和农田水利、田间道路、农田林网等工程设施向乡（镇）人民政府、街道办事处和村（居）民委员会、土地权利人办理移交手续。
日数余量 · 「三十日内」
-/
def check_e93f5c3223c4_27 := remaining .day 30
theorem rule_e93f5c3223c4_27 (used : Nat) :
    (∃ r : Int, check_e93f5c3223c4_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e93f5c3223c4_27 .day 29, check_e93f5c3223c4_27 .day 30, check_e93f5c3223c4_27 .day 31, check_e93f5c3223c4_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文
第七十三条　违反本条例规定，有下列行为之一的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处以罚款；拒不改正的，责令限制生产、停产整治：
（一）矿山企业在开采、选矿、运输、仓储等矿产资源开发活动中未按照规定采取措施防止土壤污染的；
（二）石油勘探开发单位未对钻井、采油、集输等环节实施全过程管理，或者未按照规定采取措施防止土壤污染的；
（三）输油管、储油罐、加油站的所有者或者运营者未按照规定采取措施防止土壤污染的。
有前款规定行为之一的，处二万元以上二十万元以下的罚款；造成严重后果的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3bab600ae07f_73 := inBand 2000000 20000000
theorem rule_3bab600ae07f_73 (fen : Nat) :
    check_3bab600ae07f_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3bab600ae07f_73 1999999, check_3bab600ae07f_73 2000000, check_3bab600ae07f_73 20000000, check_3bab600ae07f_73 20000001) =
    (false, true, true, false) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文
第七十五条　违反本条例规定，土壤污染责任人或者土地使用权人委托同一单位从事土壤污染状况调查和风险评估、风险管控和修复、风险管控和修复效果评估等活动的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，处二十万元以上一百万元以下的罚款，并依法另行委托有关单位对风险管控效果、修复效果进行评估，所需费用由土壤污染责任人或者土地使用权人承担；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3bab600ae07f_75 := inBand 2000000 20000000
theorem rule_3bab600ae07f_75 (fen : Nat) :
    check_3bab600ae07f_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3bab600ae07f_75 1999999, check_3bab600ae07f_75 2000000, check_3bab600ae07f_75 20000000, check_3bab600ae07f_75 20000001) =
    (false, true, true, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第四十八条　违反本条例规定，有下列情形之一的，责令停止相关业务，没收违法所得，并处违法所得一倍以上三倍以下罚款；情节严重的，处违法所得三倍以上五倍以下罚款；没有违法所得或者违法所得不足五万元的，处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未经批准擅自设立由法律、行政法规或者国务院决定授权省人民政府监督管理的小额贷款公司、融资担保公司以及其他金融组织的；
（二）民间融资机构未经批准擅自从事民间资本管理业务或者民间融资登记服务业务的；
（三）交易场所未经批准擅自从事权益类交易或者介于现货与期货之间的大宗商品交易业务的；
（四）未经批准擅自从事农民专业合作社信用互助业务的。
前款规定的第一项至三项情形，由省人民政府地方金融监管机构依法予以处罚；第四项情形，由所在地县（市、区）人民政府地方金融监管机构依法予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_071ecaa0feff_48 := inBand 5000000 10000000
theorem rule_071ecaa0feff_48 (fen : Nat) :
    check_071ecaa0feff_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_071ecaa0feff_48 4999999, check_071ecaa0feff_48 5000000, check_071ecaa0feff_48 10000000, check_071ecaa0feff_48 10000001) =
    (false, true, true, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第五十条　违反本条例规定，地方金融组织违反审慎经营的要求，不落实风险管理、内部控制、关联交易等业务规则和管理制度的，由县级以上人民政府地方金融监管机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款，并可责令其暂停相关业务；情节严重的，处三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_071ecaa0feff_50 := inBand 1000000 3000000
theorem rule_071ecaa0feff_50 (fen : Nat) :
    check_071ecaa0feff_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_071ecaa0feff_50 999999, check_071ecaa0feff_50 1000000, check_071ecaa0feff_50 3000000, check_071ecaa0feff_50 3000001) =
    (false, true, true, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第五十一条　违反本条例规定，地方金融组织不按照规定报送相关信息或者不按照要求就重大事项作出说明的，由县级以上人民政府地方金融监管机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；故意提供虚假信息或者隐瞒重要事实的，处三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_071ecaa0feff_51 := inBand 1000000 3000000
theorem rule_071ecaa0feff_51 (fen : Nat) :
    check_071ecaa0feff_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_071ecaa0feff_51 999999, check_071ecaa0feff_51 1000000, check_071ecaa0feff_51 3000000, check_071ecaa0feff_51 3000001) =
    (false, true, true, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第五十四条　违反本条例规定，地方金融组织拒绝执行暂停相关业务、重组等监管措施的，由县级以上人民政府地方金融监管机构责令改正，处五万元以上十万元以下罚款；造成重大金融风险的，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_071ecaa0feff_54 := inBand 5000000 10000000
theorem rule_071ecaa0feff_54 (fen : Nat) :
    check_071ecaa0feff_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_071ecaa0feff_54 4999999, check_071ecaa0feff_54 5000000, check_071ecaa0feff_54 10000000, check_071ecaa0feff_54 10000001) =
    (false, true, true, false) := by decide

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文
第十六条　在地震观测环境保护范围内新建、改建、扩建建设工程项目，建设单位应当事先征得县级以上人民政府地震行政主管部门同意，并提交下列材料：
(一)建设工程项目建议书或者申请报告复印件；
(二)建设工程项目选址位置图；
(三)建设工程项目申请表；
(四)法律、法规规定的其他相关材料。
县级以上人民政府地震行政主管部门应当在十个工作日内出具书面意见。
工作日数余量 · 「十个工作日内」
-/
def check_ea48909bb21a_16 := remaining .workday 10
theorem rule_ea48909bb21a_16 (used : Nat) :
    (∃ r : Int, check_ea48909bb21a_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ea48909bb21a_16 .workday 9, check_ea48909bb21a_16 .workday 10, check_ea48909bb21a_16 .workday 11, check_ea48909bb21a_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
