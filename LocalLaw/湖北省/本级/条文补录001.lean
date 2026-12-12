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

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第二十七条　请求专利管理部门处理专利侵权纠纷，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人和具体的请求事项、事实和理由；
（三）当事人未向人民法院提起诉讼；
（四）属于专利管理部门的受案和管辖范围。
全部条件 · 「请求专利管理部门处理专利侵权纠纷，应当符合下列条件：」
-/
def check_5516b293877e_27 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_5516b293877e_27 (x1 x2 x3 x4 : Bool) :
    check_5516b293877e_27 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_5516b293877e_27, and_assoc]
example : (check_5516b293877e_27 true true true true, check_5516b293877e_27 true true true false, check_5516b293877e_27 false true true true) =
    (true, false, false) := by decide

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第四十九条　有下列行为之一的，由专利管理部门责令改正，没收违法所得；拒不改正的，处5千元以上2万元以下罚款；情节严重的，处2万元以上10万元以下罚款：
（一）网络、电视等交易平台运营商对假冒专利或者侵犯专利权，未采取必要措施的；
（二）大型零售企业经营者、展会举办者对未提供专利有效证明文件的单位，未拒绝其入场销售或者参展的。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_5516b293877e_49 := inBand 2000000 10000000
theorem rule_5516b293877e_49 (fen : Nat) :
    check_5516b293877e_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5516b293877e_49 1999999, check_5516b293877e_49 2000000, check_5516b293877e_49 10000000, check_5516b293877e_49 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第五十条　重复侵犯专利权的，由专利管理部门责令改正，非法经营额5万元以上的，处非法经营额1倍以上5倍以下罚款。非法经营额5万元以下的，处5万元以上10万元以下罚款；情节严重的，处10万元以上20万元以下罚款。没有非法经营额的，处1万元以上5万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_5516b293877e_50 := inBand 5000000 10000000
theorem rule_5516b293877e_50 (fen : Nat) :
    check_5516b293877e_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5516b293877e_50 4999999, check_5516b293877e_50 5000000, check_5516b293877e_50 10000000, check_5516b293877e_50 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第五十一条　从事专利服务，未依法取得相关资质或者资格的，由专利管理部门责令停止违法行为，没收违法所得，并处违法所得1倍以上5倍以下罚款。
专利服务机构及其从业人员泄露、剽窃委托人的发明创造，出具虚假报告，牟取不正当利益或者损害国家利益和社会公共利益的，由专利管理部门责令改正；拒不改正的，处5千元以上2万元以下罚款；情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_5516b293877e_51 := inBand 2000000 10000000
theorem rule_5516b293877e_51 (fen : Nat) :
    check_5516b293877e_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5516b293877e_51 1999999, check_5516b293877e_51 2000000, check_5516b293877e_51 10000000, check_5516b293877e_51 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文
第五十七条　国家机关及其工作人员违反本条例，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，未按照规定征求意见的；
（二）违反法律法规规定颁发执业许可证或者执业证书的；
（三）未履行中医医疗和中药药品广告监督管理职责的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员违反本条例，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b4d0975baf0a_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b4d0975baf0a_57 (x1 x2 x3 x4 : Bool) :
    check_b4d0975baf0a_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b4d0975baf0a_57, and_assoc]
example : (check_b4d0975baf0a_57 false false false false, check_b4d0975baf0a_57 false false false true, check_b4d0975baf0a_57 true false false false) =
    (false, true, true) := by decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文
第八条　进入交通建设市场的项目法人必须具备下列条件：
（一）依法取得项目法人资格；
（二）具有与拟建工程规模相适应的组织、技术、财务管理人员和相应机构；
（三）具有相应的项目策划、资金筹措、建设工程管理的能力；经营性交通建设项目法人还应具有相应的运营管理、债务偿还和资产管理的能力。
全部条件 · 「进入交通建设市场的项目法人必须具备下列条件：」
-/
def check_23f9fa0dddb8_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_23f9fa0dddb8_8 (x1 x2 x3 : Bool) :
    check_23f9fa0dddb8_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_23f9fa0dddb8_8, and_assoc]
example : (check_23f9fa0dddb8_8 true true true, check_23f9fa0dddb8_8 true true false, check_23f9fa0dddb8_8 false true true) =
    (true, false, false) := by decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文
第十九条　经营性人力资源服务机构从事职业中介活动的，应当依法向人力资源和社会保障主管部门申请行政许可。
人力资源和社会保障主管部门应当自收到申请之日起十五日内依法作出行政许可决定。符合条件的，颁发人力资源服务许可证；不符合条件的，作出不予批准的书面决定并说明理由。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_e89c8cff8cf9_19 := remaining .day 15
theorem rule_e89c8cff8cf9_19 (used : Nat) :
    (∃ r : Int, check_e89c8cff8cf9_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e89c8cff8cf9_19 .day 14, check_e89c8cff8cf9_19 .day 15, check_e89c8cff8cf9_19 .day 16, check_e89c8cff8cf9_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文
第二十条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向所在地人力资源和社会保障主管部门备案：
（一）人力资源供求信息的收集、发布；
（二）就业和创业指导；
（三）人力资源管理咨询；
（四）人力资源测评；
（五）人力资源培训；
（六）承接人力资源服务外包；
（七）其他依法需要备案的业务。
经营性人力资源服务机构从事劳务派遣业务的，执行国家有关劳务派遣的规定。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_e89c8cff8cf9_20 := remaining .day 15
theorem rule_e89c8cff8cf9_20 (used : Nat) :
    (∃ r : Int, check_e89c8cff8cf9_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e89c8cff8cf9_20 .day 14, check_e89c8cff8cf9_20 .day 15, check_e89c8cff8cf9_20 .day 16, check_e89c8cff8cf9_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文
第四十三条　违反本条例第二十六条第二款规定，用人单位发布或者向人力资源服务机构提供的招聘信息含有民族、种族、性别、地域等方面的歧视性内容的，由人力资源和社会保障主管部门责令限期改正；拒不改正的，处1万元以上5万元以下罚款；给个人造成损害的，依法承担民事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_e89c8cff8cf9_43 := inBand 1000000 5000000
theorem rule_e89c8cff8cf9_43 (fen : Nat) :
    check_e89c8cff8cf9_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e89c8cff8cf9_43 999999, check_e89c8cff8cf9_43 1000000, check_e89c8cff8cf9_43 5000000, check_e89c8cff8cf9_43 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文
第三十三条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_d82efa15a255_33 := reached 20221101
theorem rule_d82efa15a255_33 (d : Nat) (h : check_d82efa15a255_33 d) (later : Nat) (le : d ≤ later) :
    check_d82efa15a255_33 later := reached_later h le
example : ¬ check_d82efa15a255_33 20221031 ∧ check_d82efa15a255_33 20221101 := by
  unfold check_d82efa15a255_33 reached
  decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文
第十二条　代表向省人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见，由常务委员会工作机构交有关机关、组织承办。其中属于对省人民政府及其所属部门的建议、批评和意见，由常务委员会工作机构统一交省人民政府办公厅，再由省人民政府办公厅协调落实承办单位。属于对下级机关、组织的建议、批评和意见，由常务委员会工作机构通过各市（州）人民代表大会常务委员会交当地有关机关、组织承办。
代表提出的解决本人及其亲属个人问题或者代转人民群众来信等事项，由常务委员会工作机构转作人民来信处理，并于转交之日起十日内告知代表。
日数余量 · 「十日内」
-/
def check_b3036c6a0651_12 := remaining .day 10
theorem rule_b3036c6a0651_12 (used : Nat) :
    (∃ r : Int, check_b3036c6a0651_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b3036c6a0651_12 .day 9, check_b3036c6a0651_12 .day 10, check_b3036c6a0651_12 .day 11, check_b3036c6a0651_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文
第十三条　代表在省人民代表大会会议期间提出的建议、批评和意见，由大会秘书处受理并研究提出交办意见，经大会主席团同意后交办。
代表在省人民代表大会闭会期间提出的建议、批评和意见，由常务委员会工作机构受理，并于十日内交办。
日数余量 · 「十日内」
-/
def check_b3036c6a0651_13 := remaining .day 10
theorem rule_b3036c6a0651_13 (used : Nat) :
    (∃ r : Int, check_b3036c6a0651_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b3036c6a0651_13 .day 9, check_b3036c6a0651_13 .day 10, check_b3036c6a0651_13 .day 11, check_b3036c6a0651_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文
第三十二条　承办单位违反本规定，有下列情形之一的，由其上级机关责令改正，省人民代表大会常务委员会主任会议可以要求承办单位说明情况，必要时，责成有关机关依法追究承办单位负责人及有关责任人员的责任：
（一）对办理工作无故拒不受理或者敷衍塞责的；
（二）隐瞒事实真相、弄虚作假的；
（三）逾期不办理又不说明理由的；
（四）贻误办理工作造成损失或者负面影响的；
（五）对提出建议、批评和意见的代表进行刁难、威胁、打击报复的。
任一情形 · 「承办单位违反本规定，有下列情形之一的，由其上级机关责令改正，省人民代表大会常务委员会主任会议可以要求承办单位说明情况，必要时，责成有关机关依法追究承办单位负责人及有关责任人员的责任：」
-/
def check_b3036c6a0651_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b3036c6a0651_32 (x1 x2 x3 x4 x5 : Bool) :
    check_b3036c6a0651_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b3036c6a0651_32, and_assoc]
example : (check_b3036c6a0651_32 false false false false false, check_b3036c6a0651_32 false false false false true, check_b3036c6a0651_32 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第七十三条　法规应当明确规定施行日期。对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
法规标题的题注应当载明制定机关、通过日期。经过修改的法规，应当依次载明修改机关、修改日期。
法规通过后，法规文本以及发布的公告、草案的说明、修改情况的说明等，应当及时在常务委员会公报上刊登，在湖北人大网公布，并于十五日内在《湖北日报》上刊登。
在常务委员会公报上刊登的法规文本为标准文本。
日数余量 · 「十五日内」
-/
def check_52bf21deac90_73 := remaining .day 15
theorem rule_52bf21deac90_73 (used : Nat) :
    (∃ r : Int, check_52bf21deac90_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_52bf21deac90_73 .day 14, check_52bf21deac90_73 .day 15, check_52bf21deac90_73 .day 16, check_52bf21deac90_73 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第七十九条　省人民代表大会及其常务委员会制定的地方性法规和常务委员会批准的地方性法规、自治条例和单行条例，应当在公布后的三十日内由常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_52bf21deac90_79 := remaining .day 30
theorem rule_52bf21deac90_79 (used : Nat) :
    (∃ r : Int, check_52bf21deac90_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52bf21deac90_79 .day 29, check_52bf21deac90_79 .day 30, check_52bf21deac90_79 .day 31, check_52bf21deac90_79 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第十四条　政府定价的权限和具体适用范围，以国家定价目录和本省定价目录为依据。
省人民政府价格主管部门应当依据法律、法规制定本省定价目录，明确定价的项目、内容和部门，经省人民政府审核同意，报国务院价格主管部门审定后十五日内公布，并定期评估价格改革成效和市场竞争程度，适时调整定价目录。
政府定价机构应当将政府定价纳入权力清单和责任清单，并向社会公开。
县级以上人民政府价格主管部门应当完善政府定价监督管理制度，建立政府定价与政府定价监督管理相分离的机制，加强对其他政府定价机构定价行为的监督。
日数余量 · 「十五日内」
-/
def check_6de1381e0511_14 := remaining .day 15
theorem rule_6de1381e0511_14 (used : Nat) :
    (∃ r : Int, check_6de1381e0511_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6de1381e0511_14 .day 14, check_6de1381e0511_14 .day 15, check_6de1381e0511_14 .day 16, check_6de1381e0511_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第二十一条　行政事业性收费单位和实行政府定价的经营服务性收费单位，应当在收费场所显著位置公示收费项目、标准和依据，不得有下列行为：
（一）不按照规定标准或者执行时间收费；
（二）分解收费项目、扩大收费范围、增加计费频次、减少或者不提供服务；
（三）不执行收费减免优惠政策；
（四）以保证金、抵押金、滞纳金、集资、赞助等形式变相收费；
（五）擅自增加收费项目或者改变收费主体；
（六）法律、法规禁止的其他收费行为。
禁止行为 · 「行政事业性收费单位和实行政府定价的经营服务性收费单位，应当在收费场所显著位置公示收费项目、标准和依据，不得有下列行为：」
-/
def check_6de1381e0511_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6de1381e0511_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6de1381e0511_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6de1381e0511_21, and_assoc]
example : (check_6de1381e0511_21 false false false false false false, check_6de1381e0511_21 false false false false false true, check_6de1381e0511_21 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第三十三条　有下列情形之一的，县级以上人民政府价格主管部门可以采取书面通知、约谈、公告等方式，提醒告诫相关经营者、行业组织等履行法定价格义务和不履行义务需要承担的法律责任：
（一）市场价格总水平出现剧烈波动等异常状态；
（二）重要商品和服务价格异常波动或者可能异常波动；
（三）社会反映强烈的价格问题；
（四）重大价格政策出台；
（五）重大活动期间。
任一情形 · 「有下列情形之一的，县级以上人民政府价格主管部门可以采取书面通知、约谈、公告等方式，提醒告诫相关经营者、行业组织等履行法定价格义务和不履行义务需要承担的法律责任：」
-/
def check_6de1381e0511_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6de1381e0511_33 (x1 x2 x3 x4 x5 : Bool) :
    check_6de1381e0511_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6de1381e0511_33, and_assoc]
example : (check_6de1381e0511_33 false false false false false, check_6de1381e0511_33 false false false false true, check_6de1381e0511_33 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第四十条　经营者违反本条例第八条规定，不执行政府定价机构依法制定的价格行为规范的，由价格主管部门责令限期改正；逾期不改正的，纳入失信者名单。
经营者违反本条例第八条规定，拒不提供成本监审等相关资料或者不按照规定公开成本的，由价格主管部门责令限期改正，予以警告；逾期不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6de1381e0511_40 := inBand 1000000 5000000
theorem rule_6de1381e0511_40 (fen : Nat) :
    check_6de1381e0511_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6de1381e0511_40 999999, check_6de1381e0511_40 1000000, check_6de1381e0511_40 5000000, check_6de1381e0511_40 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第四十一条　经营者违反本条例第九条第二款规定的，由价格主管部门责令限期改正，没收违法所得；逾期不改正的，处违法所得三倍以下罚款；没有违法所得的，处5万元以上20万元以下罚款；情节严重的，责令停业整顿，并处20万元以上50万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_6de1381e0511_41 := inBand 5000000 20000000
theorem rule_6de1381e0511_41 (fen : Nat) :
    check_6de1381e0511_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6de1381e0511_41 4999999, check_6de1381e0511_41 5000000, check_6de1381e0511_41 20000000, check_6de1381e0511_41 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第四十三条　网络平台经营者违反本条例第十二条第二款规定，不依法核存并公布网络销售商品或者提供服务经营者提交的身份信息、价格信息的，由工商行政管理部门、价格主管部门责令限期改正；逾期不改正的，纳入失信者名单，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_6de1381e0511_43 := inBand 1000000 3000000
theorem rule_6de1381e0511_43 (fen : Nat) :
    check_6de1381e0511_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6de1381e0511_43 999999, check_6de1381e0511_43 1000000, check_6de1381e0511_43 3000000, check_6de1381e0511_43 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文
第三十条　国有独资企业、国有独资公司有本条例第二十七条第一款所列事项，除依照本条例第二十九条和有关法律、法规和企业章程的规定由履行出资人职责的机构决定外，国有独资企业由企业负责人集体讨论决定，国有独资公司由董事会决定，并应当自该事项决定之日起15日内报履行出资人职责的机构备案。
国有独资企业、国有独资公司报送备案的重大事项违反法律、法规、企业章程的，履行出资人职责的机构应当督促纠正。
日数余量 · 「自该事项决定之日起15日内」
-/
def check_1607f82761db_30 := remaining .day 15
theorem rule_1607f82761db_30 (used : Nat) :
    (∃ r : Int, check_1607f82761db_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1607f82761db_30 .day 14, check_1607f82761db_30 .day 15, check_1607f82761db_30 .day 16, check_1607f82761db_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文
第四十八条　国家出资企业发生需要进行资产评估的事项时，由产权持有单位委托有资质的资产评估机构进行评估，履行出资人职责的机构应当按照国家规定的程序对资产评估结果进行核准或者备案。
履行出资人职责的机构收到企业报送的国有资产评估结果后，对符合核准或者备案要求的，应当在20日内办理核准或者备案手续。
日数余量 · 「20日内」
-/
def check_1607f82761db_48 := remaining .day 20
theorem rule_1607f82761db_48 (used : Nat) :
    (∃ r : Int, check_1607f82761db_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1607f82761db_48 .day 19, check_1607f82761db_48 .day 20, check_1607f82761db_48 .day 21, check_1607f82761db_48 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第十七条　市场主体依法享有自主加入或者退出行业协会商会的权利，任何单位和个人不得非法强制或者变相强制市场主体入会、退会。
行业协会商会应当根据法律、法规、规章和章程，加强行业自律，为市场主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等服务；可以根据需要，制定符合高质量发展要求的行业发展标准、技术服务标准。
行业协会商会及其工作人员不得有下列行为：
（一）组织市场主体达成垄断协议，排除或者限制竞争；
（二）没有法律法规依据，强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动；
（三）非法向市场主体收费或者强制要求市场主体捐赠、赞助等变相收费。
禁止行为 · 「行业协会商会及其工作人员不得有下列行为：」
-/
def check_fccf89162cd6_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fccf89162cd6_17 (x1 x2 x3 : Bool) :
    check_fccf89162cd6_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fccf89162cd6_17, and_assoc]
example : (check_fccf89162cd6_17 false false false, check_fccf89162cd6_17 false false true, check_fccf89162cd6_17 true false false) =
    (false, true, true) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第五十八条　国家机关及其工作人员违反本条例规定，有下列情形之一的，依法依规追究责任：
（一）未依法平等对待各类市场主体的；
（二）禁止、限制外地市场主体到本地从事生产经营活动、进入政府采购市场、参与招标投标活动，或者禁止、限制外地商品、服务进入本地市场的；
（三）滥用行政权力，干预企业生产经营自主权，或者对企业跨区域经营或者迁移设置障碍的；
（四）以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他形式违法变相设定或者实施行政许可，变相恢复已取消的或者擅自收回已下放的行政审批事项的；
（五）违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、扣押、冻结等强制措施的；
（六）强制或者变相强制市场主体参加或者退出协会、商会等社会组织，以及强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动的；
（七）为市场主体指定或者变相指定中介服务机构的；
（八）对市场主体作出违反有关法律、法规或者超出本级人民政府法定权限的政策承诺，或者未经法定程序改变承诺的，或者未及时、全面落实惠企政策和纾困帮扶措施的；
（九）违法设立或者在目录清单之外执行政府性基金、涉企行政事业性收费、涉企保证金的；
（十）拒不履行向市场主体依法作出的政策承诺和合同约定，或者违约拖欠市场主体的货物、工程、服务等账款的；
（十一）制定与市场主体生产经营活动密切相关的地方性法规、政府规章、规范性文件时，未按照规定听取市场主体、行业协会商会和有关方面意见的；
（十二）其他履行法定职责不力，存在慢作为、不作为、乱作为的。
任一情形 · 「国家机关及其工作人员违反本条例规定，有下列情形之一的，依法依规追究责任：」
-/
def check_fccf89162cd6_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_fccf89162cd6_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_fccf89162cd6_58 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_fccf89162cd6_58, and_assoc]
example : (check_fccf89162cd6_58 false false false false false false false false false false false false, check_fccf89162cd6_58 false false false false false false false false false false false true, check_fccf89162cd6_58 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第五十九条　供水、供电、供气等公用企事业单位有下列情形之一的，由有关部门责令改正，并依法追究法律责任：
（一）未向社会公开服务标准、资费标准、办理时限等信息的；
（二）强制或者变相强制市场主体接受不合理服务条件的；
（三）向市场主体收取不合理费用的；
（四）无正当理由中断或者终止服务的；
（五）其他侵害市场主体合法权益的行为。
任一情形 · 「供水、供电、供气等公用企事业单位有下列情形之一的，由有关部门责令改正，并依法追究法律责任：」
-/
def check_fccf89162cd6_59 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fccf89162cd6_59 (x1 x2 x3 x4 x5 : Bool) :
    check_fccf89162cd6_59 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fccf89162cd6_59, and_assoc]
example : (check_fccf89162cd6_59 false false false false false, check_fccf89162cd6_59 false false false false true, check_fccf89162cd6_59 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第六十条　行业协会商会有下列情形之一的，由有关部门责令改正，并依法追究法律责任：
（一）强制或者变相强制市场主体入会、退会的；
（二）组织市场主体达成垄断协议，排除或者限制竞争的；
（三）没有法律法规依据，强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动的；
（四）非法向市场主体收费或者强制要求市场主体捐赠、赞助等变相收费的。
任一情形 · 「行业协会商会有下列情形之一的，由有关部门责令改正，并依法追究法律责任：」
-/
def check_fccf89162cd6_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fccf89162cd6_60 (x1 x2 x3 x4 : Bool) :
    check_fccf89162cd6_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fccf89162cd6_60, and_assoc]
example : (check_fccf89162cd6_60 false false false false, check_fccf89162cd6_60 false false false true, check_fccf89162cd6_60 true false false false) =
    (false, true, true) := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文
第四十九条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_77bfe32ea24e_49 := reached 20210501
theorem rule_77bfe32ea24e_49 (d : Nat) (h : check_77bfe32ea24e_49 d) (later : Nat) (le : d ≤ later) :
    check_77bfe32ea24e_49 later := reached_later h le
example : ¬ check_77bfe32ea24e_49 20210430 ∧ check_77bfe32ea24e_49 20210501 := by
  unfold check_77bfe32ea24e_49 reached
  decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第四十七条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_6b7b02789fb2_47 := reached 20221201
theorem rule_6b7b02789fb2_47 (d : Nat) (h : check_6b7b02789fb2_47 d) (later : Nat) (le : d ≤ later) :
    check_6b7b02789fb2_47 later := reached_later h le
example : ¬ check_6b7b02789fb2_47 20221130 ∧ check_6b7b02789fb2_47 20221201 := by
  unfold check_6b7b02789fb2_47 reached
  decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文
第三十七条　国家工作人员在改革工作中有下列情形之一的，由本级全面深化改革领导机构、主管机关或者上级主管部门按照管理权限，责令其予以改正，并根据情节轻重，给予批评教育、处分或者依法追究其责任：
（一）超越法定权限或者滥用职权的；
（二）抵制、阻扰、延误改革或者拒不执行改革决定的；
（三）非法牟取私利的；
（四）与他人恶意串通，损害公共利益或者他人合法权益的。
任一情形 · 「国家工作人员在改革工作中有下列情形之一的，由本级全面深化改革领导机构、主管机关或者上级主管部门按照管理权限，责令其予以改正，并根据情节轻重，给予批评教育、处分或者依法追究其责任：」
-/
def check_48e33b1633c8_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_48e33b1633c8_37 (x1 x2 x3 x4 : Bool) :
    check_48e33b1633c8_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_48e33b1633c8_37, and_assoc]
example : (check_48e33b1633c8_37 false false false false, check_48e33b1633c8_37 false false false true, check_48e33b1633c8_37 true false false false) =
    (false, true, true) := by decide

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文
第二十二条　省内出版单位应当自出版物出版之日起三十日内，向湖北省图书馆交存不少于两册（件）正式出版物。鼓励省内出版单位向所在地市（州）、县（市、区）公共图书馆交存正式出版物。
鼓励和支持单位自愿交存内部出版物。
受交、受赠公共图书馆应当出具交存、捐赠凭证，定期编制目录并向社会公布。
日数余量 · 「自出版物出版之日起三十日内」
-/
def check_50741d75a530_22 := remaining .day 30
theorem rule_50741d75a530_22 (used : Nat) :
    (∃ r : Int, check_50741d75a530_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_50741d75a530_22 .day 29, check_50741d75a530_22 .day 30, check_50741d75a530_22 .day 31, check_50741d75a530_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文
第五十条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_50741d75a530_50 := reached 20221201
theorem rule_50741d75a530_50 (d : Nat) (h : check_50741d75a530_50 d) (later : Nat) (le : d ≤ later) :
    check_50741d75a530_50 later := reached_later h le
example : ¬ check_50741d75a530_50 20221130 ∧ check_50741d75a530_50 20221201 := by
  unfold check_50741d75a530_50 reached
  decide

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文
第五十条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_944564c8d6fe_50 := reached 20190201
theorem rule_944564c8d6fe_50 (d : Nat) (h : check_944564c8d6fe_50 d) (later : Nat) (le : d ≤ later) :
    check_944564c8d6fe_50 later := reached_later h le
example : ¬ check_944564c8d6fe_50 20190131 ∧ check_944564c8d6fe_50 20190201 := by
  unfold check_944564c8d6fe_50 reached
  decide

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文
第四十五条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_bd33d7233293_45 := reached 20210301
theorem rule_bd33d7233293_45 (d : Nat) (h : check_bd33d7233293_45 d) (later : Nat) (le : d ≤ later) :
    check_bd33d7233293_45 later := reached_later h le
example : ¬ check_bd33d7233293_45 20210228 ∧ check_bd33d7233293_45 20210301 := by
  unfold check_bd33d7233293_45 reached
  decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第十条　招标项目的审批、核准部门应当在项目审批、核准之日起十日内，将项目审批、核准确定的招标范围、招标方式、招标组织形式公示。
日数余量 · 「十日内」
-/
def check_f89ec83c9176_10 := remaining .day 10
theorem rule_f89ec83c9176_10 (used : Nat) :
    (∃ r : Int, check_f89ec83c9176_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f89ec83c9176_10 .day 9, check_f89ec83c9176_10 .day 10, check_f89ec83c9176_10 .day 11, check_f89ec83c9176_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第十六条　招标人应当自收到评标报告之日起三日内，在公共服务平台公示中标候选人名称及排序、投标报价、资质情况、质量目标、履约期限、项目经理情况、业绩情况等信息，公示期不得少于三日。
评标委员会否决所有投标的，招标人应当在公共服务平台上公示。
日数余量 · 「自收到评标报告之日起三日内」
-/
def check_f89ec83c9176_16 := remaining .day 3
theorem rule_f89ec83c9176_16 (used : Nat) :
    (∃ r : Int, check_f89ec83c9176_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f89ec83c9176_16 .day 2, check_f89ec83c9176_16 .day 3, check_f89ec83c9176_16 .day 4, check_f89ec83c9176_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第十九条　招标人不得有下列行为：
（一）采取化整为零或者以其他方式规避招标；
（二）以不合理的条件排斥、歧视潜在投标人；
（三）擅自中止、终止招标；
（四）拒绝签订合同或者提出额外附加条件；
（五）与投标人串通；
（六）违反法律、法规的其他行为。
禁止行为 · 「招标人不得有下列行为：」
-/
def check_f89ec83c9176_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f89ec83c9176_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f89ec83c9176_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f89ec83c9176_19, and_assoc]
example : (check_f89ec83c9176_19 false false false false false false, check_f89ec83c9176_19 false false false false false true, check_f89ec83c9176_19 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二十条　投标人不得有下列行为：
（一）以他人名义、借用资质投标或者以其他方式弄虚作假骗取中标；
（二）串通或者通过行贿等违法手段谋取中标；
（三）捏造事实、伪造材料，或者以非法手段获取证明材料进行投诉；
（四）拒绝签订合同或者提出额外附加条件；
（五）违反法律、法规的其他行为。
禁止行为 · 「投标人不得有下列行为：」
-/
def check_f89ec83c9176_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f89ec83c9176_20 (x1 x2 x3 x4 x5 : Bool) :
    check_f89ec83c9176_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f89ec83c9176_20, and_assoc]
example : (check_f89ec83c9176_20 false false false false false, check_f89ec83c9176_20 false false false false true, check_f89ec83c9176_20 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二十一条　招标代理机构不得有下列行为：
（一）借用他人资质或者超出资质范围从事招标代理业务；
（二）与招标人、投标人串通损害国家利益、社会公共利益或者他人合法权益；
（三）在代理过程中接受贿赂或者获取其他不正当利益；
（四）泄露应当保密的信息以及隐匿、销毁应当保存的文件资料或者伪造、变造文件资料；
（五）违反法律、法规的其他行为。
禁止行为 · 「招标代理机构不得有下列行为：」
-/
def check_f89ec83c9176_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f89ec83c9176_21 (x1 x2 x3 x4 x5 : Bool) :
    check_f89ec83c9176_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f89ec83c9176_21, and_assoc]
example : (check_f89ec83c9176_21 false false false false false, check_f89ec83c9176_21 false false false false true, check_f89ec83c9176_21 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二十二条　资格审查委员会、评标委员会成员不得有下列行为：
（一）向招标人征询确定中标人的意向；
（二）接受单位、个人提出的倾向性意见或者排斥特定投标人的要求；
（三）接受贿赂或者获取其他不正当利益；
（四）玩忽职守等渎职行为；
（五）违反法律、法规的其他行为。
禁止行为 · 「资格审查委员会、评标委员会成员不得有下列行为：」
-/
def check_f89ec83c9176_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f89ec83c9176_22 (x1 x2 x3 x4 x5 : Bool) :
    check_f89ec83c9176_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f89ec83c9176_22, and_assoc]
example : (check_f89ec83c9176_22 false false false false false, check_f89ec83c9176_22 false false false false true, check_f89ec83c9176_22 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二十三条　综合监督管理机构和有关行政监督部门应当建立完善举报受理和投诉处理机制，向社会公布投诉的途径和方式。
综合监督管理机构负责协调、监督处理进入公共资源交易中心项目招标投标活动的投诉。
投标人或者其他利害关系人认为在公共资源交易中心进行的招标投标活动不符合法律、法规规定的，可以向综合监督管理机构或者有关行政监督部门投诉。投诉应当有明确的诉求和必要的证明材料。
综合监督管理机构或者有关行政监督部门收到投诉后，应当自收到投诉之日起三日内作出是否受理的决定；对于不属于本部门职责范围的，应当移送有管辖权的机关处理，并告知投诉人；属于本部门职责范围的，自受理投诉之日起三十日内作出书面处理答复。需要检验、检测、鉴定、专家评审的，所需时间不计算在内。
日数余量 · 「自收到投诉之日起三日内」
-/
def check_f89ec83c9176_23 := remaining .day 3
theorem rule_f89ec83c9176_23 (used : Nat) :
    (∃ r : Int, check_f89ec83c9176_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f89ec83c9176_23 .day 2, check_f89ec83c9176_23 .day 3, check_f89ec83c9176_23 .day 4, check_f89ec83c9176_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二十七条　实行评标专家资格管理制度，符合国家有关评标专家条件的人员，由个人或者单位向综合监督管理机构或者有关行政监督部门提出书面申请或者推荐，并提供有关证明材料。
综合监督管理机构或者有关行政监督部门收到申请或者推荐后，应当组织对申请人或者被推荐人进行评审，并在评审后三十日内回复。对于符合条件的，确认其评标专家资格，纳入省综合评标专家库管理。
综合监督管理机构会同有关行政监督部门开展评标专家的培训。
日数余量 · 「三十日内」
-/
def check_f89ec83c9176_27 := remaining .day 30
theorem rule_f89ec83c9176_27 (used : Nat) :
    (∃ r : Int, check_f89ec83c9176_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f89ec83c9176_27 .day 29, check_f89ec83c9176_27 .day 30, check_f89ec83c9176_27 .day 31, check_f89ec83c9176_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第三十三条　有关行政监督部门应当在十五日内，将本部门对招标人、招标代理机构、投标人、评标委员会成员等当事人违法行为的行政处理决定，通报综合监督管理机构。综合监督管理机构应当在收到处理决定信息后五日内，将当事人违法违规不良记录在公共服务平台予以公布。
日数余量 · 「十五日内」
-/
def check_f89ec83c9176_33 := remaining .day 15
theorem rule_f89ec83c9176_33 (used : Nat) :
    (∃ r : Int, check_f89ec83c9176_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f89ec83c9176_33 .day 14, check_f89ec83c9176_33 .day 15, check_f89ec83c9176_33 .day 16, check_f89ec83c9176_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第十条　改建公路涉及改变公路线路的，县级以上人民政府应当在改建公路立项时，确定原有公路的管理和养护单位，并在改建公路建成交付使用之日起十日内，组织有关部门办理管理和养护移交手续。
公路永久性停止使用的，县级以上人民政府应当向社会公告。交通运输主管部门和公安机关交通管理部门应当采取安全防护措施，设置必要的警示标志和隔离设施；城乡规划主管部门和国土资源主管部门应当依法调整公路报废后土地的用途。
日数余量 · 「十日内」
-/
def check_90ef4a6a5fc5_10 := remaining .day 10
theorem rule_90ef4a6a5fc5_10 (used : Nat) :
    (∃ r : Int, check_90ef4a6a5fc5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_90ef4a6a5fc5_10 .day 9, check_90ef4a6a5fc5_10 .day 10, check_90ef4a6a5fc5_10 .day 11, check_90ef4a6a5fc5_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第十二条　在公路及公路用地范围内，禁止下列行为：
（一）擅自挖掘公路；
（二）损坏、涂改、擅自移动公路附属设施；
（三）将公路作为检验车辆制动性能的试车场地；
（四）摆摊设点、打场晒粮、堆放物品、违规停车、设置障碍、倾倒垃圾、焚烧物品、破坏绿化物、采石、取土、采空作业、挖沟引水、种植作物、放养牲畜；
（五）车辆装载物触地拖行、掉落、遗洒或者飘散；
（六）未经批准在公路用地范围内架设、埋设管线、电缆等设施或者设置公路标志以外的其他标志；
（七）利用公路桥梁进行牵拉、吊装等危及公路桥梁安全的施工作业；
（八）利用公路桥梁(含桥下空间)、公路隧道、涵洞堆放物品，搭建设施以及铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（九）利用公路边沟排放污物；
（十）其他破坏、损坏公路路产和影响公路畅通的行为。
禁止行为 · 「在公路及公路用地范围内，禁止下列行为：」
-/
def check_90ef4a6a5fc5_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_90ef4a6a5fc5_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_90ef4a6a5fc5_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_90ef4a6a5fc5_12, and_assoc]
example : (check_90ef4a6a5fc5_12 false false false false false false false false false false, check_90ef4a6a5fc5_12 false false false false false false false false false true, check_90ef4a6a5fc5_12 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第十八条　新建、改建公路的建筑控制区范围，应当自公路初步设计批准之日起三十日内，由县级以上人民政府依法划定并公告。
已建公路的建筑控制区范围，由县级以上人民政府根据当地实际依法划定并公告。
交通运输主管部门应当在已划定的公路建筑控制区外缘设置标桩、界桩。任何单位和个人不得损坏、擅自移动该标桩、界桩。
日数余量 · 「自公路初步设计批准之日起三十日内」
-/
def check_90ef4a6a5fc5_18 := remaining .day 30
theorem rule_90ef4a6a5fc5_18 (used : Nat) :
    (∃ r : Int, check_90ef4a6a5fc5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_90ef4a6a5fc5_18 .day 29, check_90ef4a6a5fc5_18 .day 30, check_90ef4a6a5fc5_18 .day 31, check_90ef4a6a5fc5_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第四十六条　违反本条例第二十八条，未安装符合标准的超限检测设备或者未按照规定对出场（站）货运车辆进行检测的，由道路运输管理机构责令限期改正；逾期不改正的，处1万元以上3万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_90ef4a6a5fc5_46 := inBand 1000000 3000000
theorem rule_90ef4a6a5fc5_46 (fen : Nat) :
    check_90ef4a6a5fc5_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_90ef4a6a5fc5_46 999999, check_90ef4a6a5fc5_46 1000000, check_90ef4a6a5fc5_46 3000000, check_90ef4a6a5fc5_46 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第四十七条　违反本条例第二十九条，从事货物装载活动的经营者超限装载货物，为无号牌或者无车辆行驶证、营运证的货运车辆装载货物的，由道路运输管理机构责令改正，没收违法所得，并处1万元以上3万元以下罚款；情节严重的，依法吊销道路运输经营许可证。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_90ef4a6a5fc5_47 := inBand 1000000 3000000
theorem rule_90ef4a6a5fc5_47 (fen : Nat) :
    check_90ef4a6a5fc5_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_90ef4a6a5fc5_47 999999, check_90ef4a6a5fc5_47 1000000, check_90ef4a6a5fc5_47 3000000, check_90ef4a6a5fc5_47 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第四十八条　违反本条例第三十条第一款，货运经营者指使、强令货运车辆驾驶人违法超限运输货物的，由道路运输管理机构责令改正，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_90ef4a6a5fc5_48 := inBand 1000000 3000000
theorem rule_90ef4a6a5fc5_48 (fen : Nat) :
    check_90ef4a6a5fc5_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_90ef4a6a5fc5_48 999999, check_90ef4a6a5fc5_48 1000000, check_90ef4a6a5fc5_48 3000000, check_90ef4a6a5fc5_48 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第五十条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_90ef4a6a5fc5_50 := reached 20170901
theorem rule_90ef4a6a5fc5_50 (d : Nat) (h : check_90ef4a6a5fc5_50 d) (later : Nat) (le : d ≤ later) :
    check_90ef4a6a5fc5_50 later := reached_later h le
example : ¬ check_90ef4a6a5fc5_50 20170831 ∧ check_90ef4a6a5fc5_50 20170901 := by
  unfold check_90ef4a6a5fc5_50 reached
  decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第十二条　县级以上人民政府自然资源、住房和城乡建设部门按照职责分工落实养老服务设施配套建设要求，对养老服务设施建设活动实施监督管理。
建设单位应当按照规划要求和标准配套建设养老服务设施。配套建设的养老服务设施应当与居住区建设项目同步规划、同步建设、同步验收、同步交付。
多期开发的新建住宅小区项目，配套建设的养老服务设施应当安排在首期，且不得拆分。确实无法安排在首期的项目，配建养老服务设施应当在住宅总规模完成百分之五十之前同步建设完成。
建设单位应当按照约定的移交方式，自竣工验收合格之日起六十日内将配套建设的养老服务设施以及有关建设资料无偿移交所在地县级人民政府民政部门或者乡镇人民政府、街道办事处，将其用于开展公益性、普惠性养老服务。
日数余量 · 「自竣工验收合格之日起六十日内」
-/
def check_1fe3565e0c3c_12 := remaining .day 60
theorem rule_1fe3565e0c3c_12 (used : Nat) :
    (∃ r : Int, check_1fe3565e0c3c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1fe3565e0c3c_12 .day 59, check_1fe3565e0c3c_12 .day 60, check_1fe3565e0c3c_12 .day 61, check_1fe3565e0c3c_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第七十八条　违反本条例规定，有下列行为之一的，由民政部门按照下列规定处罚：
（一）擅自改变根据规划建设、配置的养老服务设施使用性质的，责令限期改正，有违法所得的，没收违法所得；拒不改正的，处1万元以上3万元以下罚款；情节严重的，处3万元以上10万元以下罚款。
（二）侵占、损坏或者擅自拆除养老服务设施的，责令限期改正；拒不改正的，处1万元以上5万元以下罚款；情节严重的，处5万元以上20万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_1fe3565e0c3c_78 := inBand 1000000 3000000
theorem rule_1fe3565e0c3c_78 (fen : Nat) :
    check_1fe3565e0c3c_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1fe3565e0c3c_78 999999, check_1fe3565e0c3c_78 1000000, check_1fe3565e0c3c_78 3000000, check_1fe3565e0c3c_78 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第七十九条　违反本条例规定，养老机构有下列行为之一的，由民政部门责令改正，给予警告；情节严重的，处1万元以上3万元以下罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动；
（二）未与老年人或者其代理人、监护人签订服务协议，协议损害老年人合法权益或者未按照协议约定提供服务；
（三）暂停、终止养老服务后未妥善安置入住老年人；
（四）向负责监督检查的民政等有关部门隐瞒情况、提供虚假材料或者拒绝提供反映其真实活动情况材料；
（五）其他违反本条例规定的行为。
对有前款所列行为之一的养老机构，有关部门可以中止、取消有关扶持、优惠措施；情节严重或者涉及骗取财政补贴补助的，追回已经减免的费用和发放的补贴补助。养老机构经整改消除前款所列行为的，可以重新申请相关扶持、优惠措施。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_1fe3565e0c3c_79 := inBand 1000000 3000000
theorem rule_1fe3565e0c3c_79 (fen : Nat) :
    check_1fe3565e0c3c_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1fe3565e0c3c_79 999999, check_1fe3565e0c3c_79 1000000, check_1fe3565e0c3c_79 3000000, check_1fe3565e0c3c_79 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第八十条　养老服务机构及其工作人员歧视、侮辱、虐待、遗弃老年人或者有其他侵犯老年人合法权益行为的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任，并对相关责任人依法实施行业禁入措施。
养老服务机构有前款行为的，由县级以上人民政府民政部门责令改正，给予警告；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_1fe3565e0c3c_80 := inBand 1000000 3000000
theorem rule_1fe3565e0c3c_80 (fen : Nat) :
    check_1fe3565e0c3c_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1fe3565e0c3c_80 999999, check_1fe3565e0c3c_80 1000000, check_1fe3565e0c3c_80 3000000, check_1fe3565e0c3c_80 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第八十四条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_1fe3565e0c3c_84 := reached 20260301
theorem rule_1fe3565e0c3c_84 (d : Nat) (h : check_1fe3565e0c3c_84 d) (later : Nat) (le : d ≤ later) :
    check_1fe3565e0c3c_84 later := reached_later h le
example : ¬ check_1fe3565e0c3c_84 20260228 ∧ check_1fe3565e0c3c_84 20260301 := by
  unfold check_1fe3565e0c3c_84 reached
  decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第三十九条　违反本条例规定，被审计对象有下列情形之一，由单位或者有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法进行处理：
（一）拒绝接受或者拒不配合内部审计工作的；
（二）拒绝、拖延提供与审计事项相关的资料，或者提供资料不真实、不完整的；
（三）拒不纠正内部审计查出问题的；
（四）虚假整改、整改不到位、屡审屡犯的；
（五）违反法律、法规规定的其他情形。
任一情形 · 「违反本条例规定，被审计对象有下列情形之一，由单位或者有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法进行处理：」
-/
def check_2db6416b9e89_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2db6416b9e89_39 (x1 x2 x3 x4 x5 : Bool) :
    check_2db6416b9e89_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2db6416b9e89_39, and_assoc]
example : (check_2db6416b9e89_39 false false false false false, check_2db6416b9e89_39 false false false false true, check_2db6416b9e89_39 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第四十条　违反本条例规定，内部审计机构和内部审计人员有下列情形之一，由单位或者有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法进行处理：
（一）隐瞒内部审计查出的问题或者提供虚假审计报告的；
（二）泄露国家秘密、工作秘密、商业秘密、个人隐私或者个人信息的；
（三）利用职权谋取私利的；
（四）违反法律、法规规定的其他情形。
任一情形 · 「违反本条例规定，内部审计机构和内部审计人员有下列情形之一，由单位或者有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法进行处理：」
-/
def check_2db6416b9e89_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2db6416b9e89_40 (x1 x2 x3 x4 : Bool) :
    check_2db6416b9e89_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2db6416b9e89_40, and_assoc]
example : (check_2db6416b9e89_40 false false false false, check_2db6416b9e89_40 false false false true, check_2db6416b9e89_40 true false false false) =
    (false, true, true) := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第四十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_2db6416b9e89_44 := reached 20250101
theorem rule_2db6416b9e89_44 (d : Nat) (h : check_2db6416b9e89_44 d) (later : Nat) (le : d ≤ later) :
    check_2db6416b9e89_44 later := reached_later h le
example : ¬ check_2db6416b9e89_44 20241231 ∧ check_2db6416b9e89_44 20250101 := by
  unfold check_2db6416b9e89_44 reached
  decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文
第三十四条　违反本条例规定，有下列行为之一的，由农机监理机构给予警告，责令停止违法行为，可处20元以上100元以下罚款；情节严重的，处100元以上500元以下罚款：
（一）无驾驶证或者驾驶证未经审验及审验不合格驾驶农业机械的；
（二）驾驶未办理登记注册或者驾驶未经安全技术检验及检验不合格的农业机械的；
（三）违法载人或者超载货物的；
（四）酒后驾驶作业的；
（五）使用伪造、变造的登记证书、行驶证、驾驶证、号牌及检验合格标志的；
（六）其他违法行为。
罚款区间 · 「20元以上100元以下罚款」
-/
def check_8b7b746f2e6a_34 := inBand 2000 10000
theorem rule_8b7b746f2e6a_34 (fen : Nat) :
    check_8b7b746f2e6a_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8b7b746f2e6a_34 1999, check_8b7b746f2e6a_34 2000, check_8b7b746f2e6a_34 10000, check_8b7b746f2e6a_34 10001) =
    (false, true, true, false) := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文
第三十六条　农业（农业机械）主管部门、农机监理机构及其工作人员有下列行为之一的，由上级主管部门或者监察机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）为不符合法定条件的农业机械或者驾驶人员发放登记证书、行驶证、驾驶证、号牌及检验合格标志的；
（二）擅自制作农业机械登记证书、行驶证、驾驶证、号牌及检验合格标志的；
（三）截留、挪用财政专项资金或者罚没收入的；
（四）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「农业（农业机械）主管部门、农机监理机构及其工作人员有下列行为之一的，由上级主管部门或者监察机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_8b7b746f2e6a_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8b7b746f2e6a_36 (x1 x2 x3 x4 : Bool) :
    check_8b7b746f2e6a_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8b7b746f2e6a_36, and_assoc]
example : (check_8b7b746f2e6a_36 false false false false, check_8b7b746f2e6a_36 false false false true, check_8b7b746f2e6a_36 true false false false) =
    (false, true, true) := by decide

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文
第二十九条　违反本条例规定，非法采集、侵占、购销、破坏省级重点保护农业野生植物的，由农业农村行政主管部门给予警告，责令停止违法行为，没收实物和违法所得，可并处1千元以上1万元以下罚款；造成严重后果的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_aefc36a52986_29 := inBand 1000000 5000000
theorem rule_aefc36a52986_29 (fen : Nat) :
    check_aefc36a52986_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aefc36a52986_29 999999, check_aefc36a52986_29 1000000, check_aefc36a52986_29 5000000, check_aefc36a52986_29 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第六十一条　农产品批发、零售等集中交易市场、大型超市（含网络经营超市）违反本条例第三十二条，按照下列规定进行处罚：
（一）未按照规定查验农产品承诺达标合格证或者其他质量安全合格证明即允许入场销售的，由市场监督管理部门责令改正；逾期不改正的，处5千元以上3万元以下罚款；
（二）未按照规定对销售的农产品质量安全状况进行日常抽查检测的，由市场监督管理部门责令改正，没收违法所得；对批发市场并处5万元以上20万元以下罚款；对零售市场、大型超市（含网络经营超市）并处2千元以上2万元以下罚款；造成严重后果的，责令停业，依法吊销许可证。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_c543ab12af9d_61 := inBand 5000000 20000000
theorem rule_c543ab12af9d_61 (fen : Nat) :
    check_c543ab12af9d_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c543ab12af9d_61 4999999, check_c543ab12af9d_61 5000000, check_c543ab12af9d_61 20000000, check_c543ab12af9d_61 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文
第十二条　供养对象有下列情形之一的，不再享受农村五保供养待遇，由乡镇人民政府、街道办事处审核并报县级人民政府民政部门核准后，核销其供养资格：
（一）已有具备供养能力的法定赡养人、抚养人、扶养义务人的；
（二）重新获得稳定生活来源，个人收入超过当地农村最低生活保障标准的；
（三）已满十六周岁，已完成义务教育、高中教育（含中等职业教育）和普通高等教育在校学习，且具有劳动能力的；
（四）自愿申请停止农村五保供养待遇的；
（五）其他不符合农村五保供养条件的。
供养对象对核销结果有异议的，可以在收到核销通知书后三十日内向核准机关提出复查申请，核准机关应当在十五日内作出复查决定。
日数余量 · 「三十日内」
-/
def check_d1ef06c1e5ea_12 := remaining .day 30
theorem rule_d1ef06c1e5ea_12 (used : Nat) :
    (∃ r : Int, check_d1ef06c1e5ea_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d1ef06c1e5ea_12 .day 29, check_d1ef06c1e5ea_12 .day 30, check_d1ef06c1e5ea_12 .day 31, check_d1ef06c1e5ea_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文
第三十二条　违反本条例第二十七条规定，聘用未获得相应资格证书的人员从事农村可再生能源工程施工、设备安装以及维修服务的，由农业农村主管部门责令限期改正；逾期不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_93db01053232_32 := inBand 100000 500000
theorem rule_93db01053232_32 (fen : Nat) :
    check_93db01053232_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_93db01053232_32 99999, check_93db01053232_32 100000, check_93db01053232_32 500000, check_93db01053232_32 500001) =
    (false, true, true, false) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第三十九条　家庭承包经营的土地承包权转让只能在同一集体经济组织内进行。转让双方应当事先向发包方提出书面申请，发包方应当在收到书面申请之日起十五日内给予答复。不同意转让的，应当书面说明理由。
日数余量 · 「十五日内」
-/
def check_5f82e110aae9_39 := remaining .day 15
theorem rule_5f82e110aae9_39 (used : Nat) :
    (∃ r : Int, check_5f82e110aae9_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5f82e110aae9_39 .day 14, check_5f82e110aae9_39 .day 15, check_5f82e110aae9_39 .day 16, check_5f82e110aae9_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第五十五条　发包方有下列行为之一的，由县级以上人民政府土地承包经营管理部门责令限期改正；逾期不改正的，对直接责任人员处以1000元以上5000元以下的罚款；给承包方造成损失的，依法承担民事责任：
（一）越权发包土地的；
（二）约定的承包期不符合法定期限的；
（三）未按照法定程序发包的；
（四）剥夺、侵害本集体经济组织成员依法享有的土地承包经营权的；
（五）干涉承包方依法享有的生产经营自主权的；
（六）未经法定程序调整或者收回承包地的；
（七）擅自变更、解除或者扣留承包方的承包合同的；
（八）未按照规定申办土地承包经营权证，扣留或者擅自更改土地承包经营权证的；
（九）强迫或者阻碍承包方进行土地承包经营权流转的；
（十）侵占、截留、扣缴、挪用承包方流转收益的；
（十一）其他侵害承包方土地承包经营权益的行为。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_5f82e110aae9_55 := inBand 100000 500000
theorem rule_5f82e110aae9_55 (fen : Nat) :
    check_5f82e110aae9_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5f82e110aae9_55 99999, check_5f82e110aae9_55 100000, check_5f82e110aae9_55 500000, check_5f82e110aae9_55 500001) =
    (false, true, true, false) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第五十六条　承包方或者流转受让方改变土地农业用途或者对土地造成永久性损害的，由县级以上人民政府土地行政主管部门责令限期改正或者治理，并依法处以罚款；构成犯罪的，依法追究刑事责任。
承包方占用应当交回的承包土地的，由县级以上人民政府土地承包经营管理部门责令限期改正，逾期不改正的，处500元以上2000元以下的罚款，并依法注销土地承包经营权证，予以公告；给他人造成损失的，依法承担民事责任。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_5f82e110aae9_56 := inBand 50000 200000
theorem rule_5f82e110aae9_56 (fen : Nat) :
    check_5f82e110aae9_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5f82e110aae9_56 49999, check_5f82e110aae9_56 50000, check_5f82e110aae9_56 200000, check_5f82e110aae9_56 200001) =
    (false, true, true, false) := by decide

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文
第三十四条　违反本条例，拒不清除洪障的，或在分洪区擅自生产、储存危险物品的，或不按时转移危险物品的，由分洪区管理部门责令其限期清除、停产、转移，到期不清除、停产、转移的，由县级以上防汛指挥部门强制清除、停产、转移，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_65e679f0a48d_34 := inBand 500000 1000000
theorem rule_65e679f0a48d_34 (fen : Nat) :
    check_65e679f0a48d_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_65e679f0a48d_34 499999, check_65e679f0a48d_34 500000, check_65e679f0a48d_34 1000000, check_65e679f0a48d_34 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文
第四十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_9375f55d4569_46 := reached 20220301
theorem rule_9375f55d4569_46 (d : Nat) (h : check_9375f55d4569_46 d) (later : Nat) (le : d ≤ later) :
    check_9375f55d4569_46 later := reached_later h le
example : ¬ check_9375f55d4569_46 20220228 ∧ check_9375f55d4569_46 20220301 := by
  unfold check_9375f55d4569_46 reached
  decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第十七条　劳动和社会保障监察人员在查处案件过程中有下列情形之一的，应当回避：
（一）是本案当事人近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）与本案当事人有其他关系可能影响案件公正处理的。
任一情形 · 「劳动和社会保障监察人员在查处案件过程中有下列情形之一的，应当回避：」
-/
def check_09dc49391441_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_09dc49391441_17 (x1 x2 x3 : Bool) :
    check_09dc49391441_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_09dc49391441_17, and_assoc]
example : (check_09dc49391441_17 false false false, check_09dc49391441_17 false false true, check_09dc49391441_17 true false false) =
    (false, true, true) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第十九条　用人单位有下列侵害劳动者合法权益情形之一的，由劳动和社会保障行政部门依照有关规定责令限期支付劳动者的工资报酬、经济补偿及赔偿金；逾期不改的，可并处5000元以上3万元以下罚款：
（一）克扣或者无故拖欠劳动者工资的；
（二）不支付劳动者延长工作时间的工资报酬的；
（三）低于当地最低工资标准支付劳动者工资的。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_09dc49391441_19 := inBand 500000 3000000
theorem rule_09dc49391441_19 (fen : Nat) :
    check_09dc49391441_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_09dc49391441_19 499999, check_09dc49391441_19 500000, check_09dc49391441_19 3000000, check_09dc49391441_19 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第二十条　用人单位提供虚假证明办理职工退休手续的，责令改正，可并处3000元以上1万元以下罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_09dc49391441_20 := inBand 300000 1000000
theorem rule_09dc49391441_20 (fen : Nat) :
    check_09dc49391441_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_09dc49391441_20 299999, check_09dc49391441_20 300000, check_09dc49391441_20 1000000, check_09dc49391441_20 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第二十一条　未经劳动和社会保障行政部门批准，擅自开办职业介绍、职业技能鉴定和职业培训机构或者滥发职业资格证书的，责令停止活动，没收违法所得，可并处违法所得1倍以上3倍以下罚款。
职业介绍机构、职业培训机构与用人单位恶意串通损害劳动者合法权益的，责令停止活动和赔偿损失；情节严重的，可分别对违法双方处以3000元以上1万元以下罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_09dc49391441_21 := inBand 300000 1000000
theorem rule_09dc49391441_21 (fen : Nat) :
    check_09dc49391441_21 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_09dc49391441_21 299999, check_09dc49391441_21 300000, check_09dc49391441_21 1000000, check_09dc49391441_21 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第二十二条　有下列行为之一的，给予警告或者责令改正；情节严重的，可处3000元以上1万元以下罚款：
（一）阻挠劳动和社会保障监察人员依法进行监督检查的；
（二）隐瞒事实真相，出具伪证，或者隐匿、毁灭证据的；
（三）拒绝按照劳动和社会保障监察询问通知书的要求接受询问或者拒绝提供有关资料的；
（四）打击报复举报人的。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_09dc49391441_22 := inBand 300000 1000000
theorem rule_09dc49391441_22 (fen : Nat) :
    check_09dc49391441_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_09dc49391441_22 299999, check_09dc49391441_22 300000, check_09dc49391441_22 1000000, check_09dc49391441_22 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第二十六条　选民名单应当在选举日的二十日以前张榜公布，实行凭选民证参加投票选举的，并应当发给选民证。
对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向选区所在地的基层人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_1baae04b3e56_26 := remaining .day 5
theorem rule_1baae04b3e56_26 (used : Nat) :
    (∃ r : Int, check_1baae04b3e56_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1baae04b3e56_26 .day 4, check_1baae04b3e56_26 .day 5, check_1baae04b3e56_26 .day 6, check_1baae04b3e56_26 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第五十三条　代表有下列情形之一的，其代表资格终止，缺额由原选区补选：
（一）迁出或者调离本行政区域的；
（二）辞职被接受的；
（三）未经批准两次不参加本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
任一情形 · 「代表有下列情形之一的，其代表资格终止，缺额由原选区补选：」
-/
def check_1baae04b3e56_53 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1baae04b3e56_53 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1baae04b3e56_53 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1baae04b3e56_53, and_assoc]
example : (check_1baae04b3e56_53 false false false false false false false, check_1baae04b3e56_53 false false false false false false true, check_1baae04b3e56_53 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文
第二十条　对家庭暴力案件情节较轻，依法不给予治安管理处罚的，公安机关对加害人可以给予批评教育或者出具告诫书；对具有下列情形之一的，应当出具告诫书：
（一）未取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（三）因实施家庭暴力曾被公安机关给予批评教育的；
（四）其他依法应当出具告诫书的情形。
任一情形 · 「对具有下列情形之一的，应当出具告诫书：」
-/
def check_6a402c77fa88_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a402c77fa88_20 (x1 x2 x3 x4 : Bool) :
    check_6a402c77fa88_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a402c77fa88_20, and_assoc]
example : (check_6a402c77fa88_20 false false false false, check_6a402c77fa88_20 false false false true, check_6a402c77fa88_20 true false false false) =
    (false, true, true) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第九条　申请从事司法鉴定业务的法人或者其他组织，应当向市级人民政府司法行政部门提交申请材料，报省人民政府司法行政部门。
省人民政府司法行政部门应当依法审核申请材料，并在二十日内作出决定。符合条件的予以登记，颁发《司法鉴定许可证》；不符合条件的，不予登记，书面告知申请人并说明理由。审核时，按照国家有关规定组织专家评审。
日数余量 · 「二十日内」
-/
def check_8d9affa2c75a_9 := remaining .day 20
theorem rule_8d9affa2c75a_9 (used : Nat) :
    (∃ r : Int, check_8d9affa2c75a_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8d9affa2c75a_9 .day 19, check_8d9affa2c75a_9 .day 20, check_8d9affa2c75a_9 .day 21, check_8d9affa2c75a_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第十四条　司法鉴定机构有下列情形之一的，省人民政府司法行政部门应当依法注销登记：
(一)依法申请终止司法鉴定活动的；
(二)自愿解散或者无正当理由停止执业一年以上的；
(三)登记事项发生变化，不再符合设立条件的；
(四)《司法鉴定许可证》有效期届满未申请延续的；
(五)法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，省人民政府司法行政部门应当依法注销登记：」
-/
def check_8d9affa2c75a_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8d9affa2c75a_14 (x1 x2 x3 x4 x5 : Bool) :
    check_8d9affa2c75a_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8d9affa2c75a_14, and_assoc]
example : (check_8d9affa2c75a_14 false false false false false, check_8d9affa2c75a_14 false false false false true, check_8d9affa2c75a_14 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第十六条　有下列情形之一的人员，不得申请登记从事司法鉴定业务：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被撤销司法鉴定人登记的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的人员，不得申请登记从事司法鉴定业务：」
-/
def check_8d9affa2c75a_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8d9affa2c75a_16 (x1 x2 x3 x4 : Bool) :
    check_8d9affa2c75a_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8d9affa2c75a_16, and_assoc]
example : (check_8d9affa2c75a_16 false false false false, check_8d9affa2c75a_16 false false false true, check_8d9affa2c75a_16 true false false false) =
    (false, true, true) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第十七条　申请登记从事司法鉴定业务的人员，应当通过拟执业的司法鉴定机构向市级人民政府司法行政部门提交申请材料，报省人民政府司法行政部门。
省人民政府司法行政部门应当依法审核申请材料，并在二十日内作出决定。符合条件的予以登记，颁发《司法鉴定人执业证》；不符合条件的，不予登记，书面告知申请人并说明理由。审核时，按照国家有关规定组织执业能力考核。
日数余量 · 「二十日内」
-/
def check_8d9affa2c75a_17 := remaining .day 20
theorem rule_8d9affa2c75a_17 (used : Nat) :
    (∃ r : Int, check_8d9affa2c75a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8d9affa2c75a_17 .day 19, check_8d9affa2c75a_17 .day 20, check_8d9affa2c75a_17 .day 21, check_8d9affa2c75a_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第二十二条　司法鉴定人有下列情形之一的，省人民政府司法行政部门应当依法注销登记：
（一）依法申请终止司法鉴定活动的； 
（二）《司法鉴定人执业证》有效期届满未申请延续的； 
（三）所在司法鉴定机构被撤销或者注销的；
（四）相关专业的执业资格被撤销的；
（五）死亡或者丧失行为能力的；
（六）法律、法规规定的其他情形。 
任一情形 · 「司法鉴定人有下列情形之一的，省人民政府司法行政部门应当依法注销登记：」
-/
def check_8d9affa2c75a_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8d9affa2c75a_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d9affa2c75a_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8d9affa2c75a_22, and_assoc]
example : (check_8d9affa2c75a_22 false false false false false false, check_8d9affa2c75a_22 false false false false false true, check_8d9affa2c75a_22 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第二十五条　司法鉴定机构应当对委托鉴定事项、鉴定材料等进行审查，并自收到委托之日起七个工作日内作出是否接受委托的决定。
对属于本机构司法鉴定业务范围的委托鉴定事项，提供的鉴定材料能够满足鉴定需要的，应当受理。对委托鉴定事项不明确，鉴定材料不完整、不充分，不能满足鉴定需要的，司法鉴定机构可以要求委托人补充；经补充后能够满足鉴定需要的，应当受理。
司法鉴定机构无正当理由不得拒绝接受司法鉴定委托。
工作日数余量 · 「自收到委托之日起七个工作日内」
-/
def check_8d9affa2c75a_25 := remaining .workday 7
theorem rule_8d9affa2c75a_25 (used : Nat) :
    (∃ r : Int, check_8d9affa2c75a_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_8d9affa2c75a_25 .workday 6, check_8d9affa2c75a_25 .workday 7, check_8d9affa2c75a_25 .workday 8, check_8d9affa2c75a_25 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第三十四条　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格的；
（二）原司法鉴定机构超出登记的业务范围组织鉴定的；
（三）原司法鉴定人应当回避没有回避的；
（四）原司法鉴定程序严重违法的；
（五）法律、法规规定需要重新鉴定的其他情形。
任一情形 · 「有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_8d9affa2c75a_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8d9affa2c75a_34 (x1 x2 x3 x4 x5 : Bool) :
    check_8d9affa2c75a_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8d9affa2c75a_34, and_assoc]
example : (check_8d9affa2c75a_34 false false false false false, check_8d9affa2c75a_34 false false false false true, check_8d9affa2c75a_34 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第十一条　制定机关应当自规范性文件发布之日起三十日内，按照规定格式、数量报送纸质备案材料及其电子文本。电子文本应当通过省备案审查信息平台报送。
制定机关报送的规范性文件备案材料包括：备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案；涉及其他机关的，由各制定机关分别向相关机关报送备案。
制定机关应当于每年一月底前将其上一年度制定、修改和废止的规范性文件目录，报送接受备案的机关。
日数余量 · 「自规范性文件发布之日起三十日内」
-/
def check_062169a98956_11 := remaining .day 30
theorem rule_062169a98956_11 (used : Nat) :
    (∃ r : Int, check_062169a98956_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_062169a98956_11 .day 29, check_062169a98956_11 .day 30, check_062169a98956_11 .day 31, check_062169a98956_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第十二条　备案审查工作机构应当自收到报备文件之日起五日内进行形式审查，对符合备案范围和要求的，应当接收、登记备案。
对不属于备案范围的，应当通知制定机关，同时通过省备案审查信息平台退回并说明理由。对报送备案材料不齐全或者不符合格式标准和要求的，应当通知制定机关；制定机关应当自收到通知之日起十日内按照要求补充或者重新报送备案。
制定机关报送的实施内部管理，决定人事任免和奖惩，处理具体事项，请示报告工作等不具有普遍约束力的文件，不予登记备案。
日数余量 · 「自收到报备文件之日起五日内」
-/
def check_062169a98956_12 := remaining .day 5
theorem rule_062169a98956_12 (used : Nat) :
    (∃ r : Int, check_062169a98956_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_062169a98956_12 .day 4, check_062169a98956_12 .day 5, check_062169a98956_12 .day 6, check_062169a98956_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第二十条　有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）发现特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_062169a98956_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_062169a98956_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_062169a98956_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_062169a98956_20, and_assoc]
example : (check_062169a98956_20 false false false false false false, check_062169a98956_20 false false false false false true, check_062169a98956_20 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第二十四条　有关专工委对分送的规范性文件应当在三十日内提出书面审查意见；确需延长审查期限的，应当说明理由。有关专工委审查结束后，应当将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_062169a98956_24 := remaining .day 30
theorem rule_062169a98956_24 (used : Nat) :
    (∃ r : Int, check_062169a98956_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_062169a98956_24 .day 29, check_062169a98956_24 .day 30, check_062169a98956_24 .day 31, check_062169a98956_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第二十五条　对收到的审查要求、审查建议，属于本级人民代表大会常务委员会审查范围的，备案审查工作机构应当接收、登记，并及时研究处理。
对不属于本级人民代表大会常务委员会审查范围的审查建议，备案审查工作机构应当自收到之日起十日内移送其他机关，或者告知审查建议提出人向其他机关提出。其他机关收到移送的审查建议后，应当按照规定处理、回复，并及时书面反馈移送的备案审查工作机构。
日数余量 · 「自收到之日起十日内」
-/
def check_062169a98956_25 := remaining .day 10
theorem rule_062169a98956_25 (used : Nat) :
    (∃ r : Int, check_062169a98956_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_062169a98956_25 .day 9, check_062169a98956_25 .day 10, check_062169a98956_25 .day 11, check_062169a98956_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第二十六条　经备案审查工作机构研究，审查建议有下列情形之一的，可以不启动审查程序，并告知审查建议提出人：
（一）建议审查的规范性文件已经修改、废止或者失效的；
（二）此前已就建议审查的规范性文件与其制定机关作过沟通，制定机关明确表示同意修改或者废止并提出书面处理意见的；
（三）此前对建议审查的规范性文件的同一规定以相同或者相似理由提出，已有审查结论的；
（四）建议审查的理由不明确或者明显不成立的；
（五）其他不宜启动审查程序的情形。
任一情形 · 「经备案审查工作机构研究，审查建议有下列情形之一的，可以不启动审查程序，并告知审查建议提出人：」
-/
def check_062169a98956_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_062169a98956_26 (x1 x2 x3 x4 x5 : Bool) :
    check_062169a98956_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_062169a98956_26, and_assoc]
example : (check_062169a98956_26 false false false false false, check_062169a98956_26 false false false false true, check_062169a98956_26 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第三十条　经审查，备案审查工作机构、有关专工委认为规范性文件需要予以纠正的，应当要求制定机关及时修改或者废止。
制定机关同意对规范性文件予以修改或者废止并在三十日内书面提出明确处理意见的，可以不再向其提出书面审查意见，审查中止。书面处理意见包括处置方式、完成时限、责任单位等内容。
日数余量 · 「三十日内」
-/
def check_062169a98956_30 := remaining .day 30
theorem rule_062169a98956_30 (used : Nat) :
    (∃ r : Int, check_062169a98956_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_062169a98956_30 .day 29, check_062169a98956_30 .day 30, check_062169a98956_30 .day 31, check_062169a98956_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第三十一条　制定机关不同意修改、废止或者未提出书面处理意见的，备案审查工作机构、有关专工委应当提出书面审查意见；制定机关应当自收到审查意见之日起三十日内书面报送是否修改或者废止的意见，并说明理由。
制定机关逾期未书面报送是否修改或者废止意见的，备案审查工作机构、有关专工委可以向制定机关发函督促或者约谈其有关负责人，要求制定机关限期报送。
制定机关按照书面审查意见对规范性文件进行修改或者废止的，审查终止。
日数余量 · 「自收到审查意见之日起三十日内」
-/
def check_062169a98956_31 := remaining .day 30
theorem rule_062169a98956_31 (used : Nat) :
    (∃ r : Int, check_062169a98956_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_062169a98956_31 .day 29, check_062169a98956_31 .day 30, check_062169a98956_31 .day 31, check_062169a98956_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第三十二条　制定机关未按照书面审查意见或者处理意见对规范性文件予以修改或者废止的，备案审查工作机构、有关专工委可以依法提出下列议案、建议，由人民代表大会常务委员会主任会议决定提请人民代表大会常务委员会会议审议：
（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；
（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；
（三）依法予以撤销。
人民代表大会常务委员会会议对撤销规范性文件的议案、建议进行审议时，制定机关应当派有关负责人员到会听取意见，回答询问；人民代表大会常务委员会会议经过审议，认为应予撤销的，应当依法作出撤销该规范性文件的决定并向社会公布。
人民代表大会常务委员会会议要求修改、废止、清理规范性文件的，制定机关应当及时处理，并在处理后三十日内向本级人民代表大会常务委员会书面报告处理情况。
日数余量 · 「三十日内」
-/
def check_062169a98956_32 := remaining .day 30
theorem rule_062169a98956_32 (used : Nat) :
    (∃ r : Int, check_062169a98956_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_062169a98956_32 .day 29, check_062169a98956_32 .day 30, check_062169a98956_32 .day 31, check_062169a98956_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文
第二十四条　本规定自2017年12月1日起施行。
施行日 · 「本规定自2017年12月1日起施行。」
-/
def check_0944aa481ec4_24 := reached 20171201
theorem rule_0944aa481ec4_24 (d : Nat) (h : check_0944aa481ec4_24 d) (later : Nat) (le : d ≤ later) :
    check_0944aa481ec4_24 later := reached_later h le
example : ¬ check_0944aa481ec4_24 20171130 ∧ check_0944aa481ec4_24 20171201 := by
  unfold check_0944aa481ec4_24 reached
  decide

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文
第二十条　违反本条例第六条、第七条，法律、法规已有行政处罚规定的，从其规定。法律、法规未作规定的，由市场监督管理部门责令改正；情节严重的，处以一千元以上三万元以下的罚款；有非法所得的，应当依法追缴，上交国库或者按规定返还集体、有关当事人。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_9334f90994ee_20 := inBand 100000 3000000
theorem rule_9334f90994ee_20 (fen : Nat) :
    check_9334f90994ee_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_9334f90994ee_20 99999, check_9334f90994ee_20 100000, check_9334f90994ee_20 3000000, check_9334f90994ee_20 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第五十九条　土壤污染高风险行业企业未按照规定对其用地及周边土壤进行监测的，由生态环境主管部门责令限期改正，处2万元以上20万元以下罚款；拒不改正的，责令停产整治。
土壤污染高风险行业企业未按照规定公开信息的，由生态环境主管部门责令限期改正；逾期未改正的，处2万元以上5万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_b306c911ce54_59 := inBand 2000000 20000000
theorem rule_b306c911ce54_59 (fen : Nat) :
    check_b306c911ce54_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b306c911ce54_59 1999999, check_b306c911ce54_59 2000000, check_b306c911ce54_59 20000000, check_b306c911ce54_59 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第六十条　建设项目的土壤污染防治设施未建成，主体工程即投入生产、使用，或者建成后擅自拆除、闲置的，由生态环境主管部门责令限期改正，处20万元以上100万元以下罚款；逾期不改正的，处100万元以上200万元以下罚款；对直接负责的主管人员和其他责任人员，处5万元以上20万元以下罚款；造成重大环境污染或者生态破坏的，责令停止生产或者使用，或者报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「20万元以上100万元以下罚款」
-/
def check_b306c911ce54_60 := inBand 20000000 100000000
theorem rule_b306c911ce54_60 (fen : Nat) :
    check_b306c911ce54_60 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_b306c911ce54_60 19999999, check_b306c911ce54_60 20000000, check_b306c911ce54_60 100000000, check_b306c911ce54_60 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第六十一条　违法生产、销售本条例第四十条所列农药（含除草剂）、肥料、土壤改良剂、添加物、农用薄膜的，由农业农村主管部门或者法律、行政法规规定的其他有关部门责令停止生产、销售，没收违法所得，并处违法所得五倍以上十倍以下罚款；没有违法所得的，处5万元以上10万元以下罚款；情节严重的，依法吊销有关资质证书。
有下列情形之一的，由农业农村主管部门给予警告，责令改正；拒不改正的，公告违法单位名称和个人姓名；造成严重后果的，对农业生产经营组织可以并处1万元以上3万元以下罚款：
（一）使用重金属等有毒有害物质超标的肥料、土壤改良剂或者添加物的；
（二）使用不符合标准的农用薄膜的；
（三）在农产品产地范围内，使用不符合农用标准的污水、污泥的。
违法使用剧毒、高毒、高残留农药（含除草剂）的，由农业农村主管部门责令改正，农药使用者为农业生产经营组织的，处5万元以上10万元以下罚款，农药使用者为个人的，处1千元以上1万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_b306c911ce54_61 := inBand 1000000 3000000
theorem rule_b306c911ce54_61 (fen : Nat) :
    check_b306c911ce54_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b306c911ce54_61 999999, check_b306c911ce54_61 1000000, check_b306c911ce54_61 3000000, check_b306c911ce54_61 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第六十二条　土壤污染控制责任人、修复责任人未按照规定开展土壤污染控制或者修复活动的，由生态环境主管部门责令限期改正，处2万元以上20万元以下罚款；拒不改正的，处20万元以上100万元以下罚款，并委托他人代为履行，所需费用由土壤污染控制责任人、修复责任人承担；对直接负责的主管人员和其他直接责任人员处5千元以上2万元以下罚款。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_b306c911ce54_62 := inBand 2000000 20000000
theorem rule_b306c911ce54_62 (fen : Nat) :
    check_b306c911ce54_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b306c911ce54_62 1999999, check_b306c911ce54_62 2000000, check_b306c911ce54_62 20000000, check_b306c911ce54_62 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第六十三条　单位和其他生产经营者违法排放污染物受到罚款处罚，被责令改正，拒不改正的，生态环境主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，对排放污染物的单位主要负责人处5万元以上10万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停产停业、关闭。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b306c911ce54_63 := inBand 5000000 10000000
theorem rule_b306c911ce54_63 (fen : Nat) :
    check_b306c911ce54_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b306c911ce54_63 4999999, check_b306c911ce54_63 5000000, check_b306c911ce54_63 10000000, check_b306c911ce54_63 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第十三条　地方金融组织因法律规定的解散、破产事由出现或者决定终止经营相关金融业务的，应当在十五日内向地方金融监督管理部门报告，接受地方金融监督管理部门的指导和监督。
地方金融组织解散、被依法宣告破产的，应当依法进行清算，对相关业务承接、债务清偿作出明确安排。解散、被依法宣告破产或者不再经营相关金融业务的，省地方金融监督管理部门应当依法注销其经营许可。
日数余量 · 「十五日内」
-/
def check_4f44de9d7fdf_13 := remaining .day 15
theorem rule_4f44de9d7fdf_13 (used : Nat) :
    (∃ r : Int, check_4f44de9d7fdf_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f44de9d7fdf_13 .day 14, check_4f44de9d7fdf_13 .day 15, check_4f44de9d7fdf_13 .day 16, check_4f44de9d7fdf_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第四十八条　违反本条例规定，未经批准擅自设立地方金融组织，或者从事、变相从事地方金融业务活动的，由地方金融监督管理部门联合有关部门责令关闭或者责令停止经营，处50万元以上500万元以下罚款，有违法所得的，没收违法所得。
地方金融组织未按照国家规定办理备案的，由地方金融监督管理部门责令限期改正；逾期未改正的，处5万元以上10万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「50万元以上500万元以下罚款」
-/
def check_4f44de9d7fdf_48 := inBand 50000000 500000000
theorem rule_4f44de9d7fdf_48 (fen : Nat) :
    check_4f44de9d7fdf_48 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_4f44de9d7fdf_48 49999999, check_4f44de9d7fdf_48 50000000, check_4f44de9d7fdf_48 500000000, check_4f44de9d7fdf_48 500000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第四十九条　违反本条例规定，地方金融组织超出核准业务范围从事其他地方金融业务的，由地方金融监督管理部门责令限期改正，给予警告，处5万元以上20万元以下罚款，有违法所得的，没收违法所得；逾期未改正或者情节严重的，责令停业整顿。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_4f44de9d7fdf_49 := inBand 5000000 20000000
theorem rule_4f44de9d7fdf_49 (fen : Nat) :
    check_4f44de9d7fdf_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4f44de9d7fdf_49 4999999, check_4f44de9d7fdf_49 5000000, check_4f44de9d7fdf_49 20000000, check_4f44de9d7fdf_49 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第五十条　违反本条例规定，地方金融组织有下列情形之一的，由地方金融监督管理部门责令限期改正；逾期未改正的，处5万元以上20万元以下罚款；情节严重的，责令停业整顿或者吊销经营许可证：
（一）未按照规定建立业务规则和管理制度；
（二）未按照规定报送相关材料；
（三）未按照规定报告重大风险事件或者有关事项；
（四）未按照规定向金融消费者如实提示风险、披露相关信息，或者违反金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件；
（五）法律、法规规定的其他违反审慎经营规则、损害公众合法权益的情形。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_4f44de9d7fdf_50 := inBand 5000000 20000000
theorem rule_4f44de9d7fdf_50 (fen : Nat) :
    check_4f44de9d7fdf_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4f44de9d7fdf_50 4999999, check_4f44de9d7fdf_50 5000000, check_4f44de9d7fdf_50 20000000, check_4f44de9d7fdf_50 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第五十一条　违反本条例规定，地方金融组织拒绝、阻碍地方金融监督管理部门实施非现场监督、现场检查或者拒绝配合执行相关风险处置措施的，由地方金融监督管理部门责令改正，给予警告，处5万元以上50万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_4f44de9d7fdf_51 := inBand 5000000 50000000
theorem rule_4f44de9d7fdf_51 (fen : Nat) :
    check_4f44de9d7fdf_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4f44de9d7fdf_51 4999999, check_4f44de9d7fdf_51 5000000, check_4f44de9d7fdf_51 50000000, check_4f44de9d7fdf_51 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第五十二条　依照本条例规定对地方金融组织实施处罚的，实施处罚的部门可以根据具体情形，对负有直接责任的董事、监事、高级管理人员以及其他直接责任人员处2万元以上10万元以下罚款；情节严重的，由省地方金融监督管理部门依法采取限制从业等措施。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_4f44de9d7fdf_52 := inBand 2000000 10000000
theorem rule_4f44de9d7fdf_52 (fen : Nat) :
    check_4f44de9d7fdf_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4f44de9d7fdf_52 1999999, check_4f44de9d7fdf_52 2000000, check_4f44de9d7fdf_52 10000000, check_4f44de9d7fdf_52 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第五十五条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_4f44de9d7fdf_55 := reached 20210701
theorem rule_4f44de9d7fdf_55 (d : Nat) (h : check_4f44de9d7fdf_55 d) (later : Nat) (le : d ≤ later) :
    check_4f44de9d7fdf_55 later := reached_later h le
example : ¬ check_4f44de9d7fdf_55 20210630 ∧ check_4f44de9d7fdf_55 20210701 := by
  unfold check_4f44de9d7fdf_55 reached
  decide

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文
第二十七条　有下列行为之一的，由自然资源、水行政主管部门按照职责分工，分别予以处罚；构成犯罪的，依法追究刑事责任：
（一）侵占、损毁、移动地质环境保护的各种保护设施和标志的，责令限期改正；逾期不改正的，处300元以上3000元以下罚款，造成损失的，责令赔偿；
（二）在地质灾害危险区内进行爆破、采矿、削坡、进行工程建设以及从事其他可能引发地质灾害活动的，责令停止违法行为，对单位处5万元以上20万元以下罚款，对个人处1万元以上5万元以下罚款；
（三）在地质灾害危险区内擅自取用地下水的，责令停止违法行为，限期采取补救措施，处5万元以上50万元以下罚款；
（四）无资质证书或者超越其资质等级许可的范围，承揽地质灾害危险性评估、地质灾害治理工程勘查、设计、施工及监理业务的，责令停止违法行为，对地质灾害危险性评估单位、地质灾害治理工程勘查、设计或者监理单位处合同约定的评估费、勘查费、设计费或者监理酬金一倍以上二倍以下罚款，对地质灾害治理工程施工单位处工程价款百分之二以上百分之四以下罚款，并可以责令停业整顿，降低资质等级；有违法所得的，没收违法所得；情节严重的，吊销其资质证书；给他人造成损失的，依法承担赔偿责任；
（五）拒不接受自然资源主管部门的监督检查或者拒报、谎报有关资料的，由自然资源主管部门责令限期改正；其负有责任的领导人员和直接责任人员属于公职人员的，依法给予处分。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_0c3a3bae48f9_27 := inBand 30000 300000
theorem rule_0c3a3bae48f9_27 (fen : Nat) :
    check_0c3a3bae48f9_27 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_0c3a3bae48f9_27 29999, check_0c3a3bae48f9_27 30000, check_0c3a3bae48f9_27 300000, check_0c3a3bae48f9_27 300001) =
    (false, true, true, false) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第十一条　探矿权人应当自领取矿产资源勘查许可证之日起6个月内开始施工。在施工之前，应向登记管理机关报送施工报告，并从施工之日起10日内向勘查项目所在地的地质矿产管理部门报告施工情况。
探矿权人因故须中途停工的，应及时向登记管理机关提出停工申请，办理停工手续。停工时间最长不得超过6个月。
探矿权人应按国务院有关规定完成最低的地质勘查资金投入。
日数余量 · 「10日内」
-/
def check_f9b96ddbc9d3_11 := remaining .day 10
theorem rule_f9b96ddbc9d3_11 (used : Nat) :
    (∃ r : Int, check_f9b96ddbc9d3_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f9b96ddbc9d3_11 .day 9, check_f9b96ddbc9d3_11 .day 10, check_f9b96ddbc9d3_11 .day 11, check_f9b96ddbc9d3_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第十七条　违反本条例规定，有下列情形之一的，由县以上地质矿产管理部门按照国务院地质矿产主管部门规定的权限，责令停止违法行为，予以警告，没收违法所得，可以并处3千元以上5万元以下的罚款；情节特别严重的，没收违法所得，并处以5万元以上10万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未取得矿产资源勘查许可证，擅自进行勘查活动的；
（二）擅自印制或者伪造、冒用矿产资源勘查许可证的；
（三）超越批准的矿产资源勘查区块范围进行勘查工作的；
（四）非法进入他人依法取得的探矿权的勘查作业区内进行勘查、开采活动的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_f9b96ddbc9d3_17 := inBand 5000000 10000000
theorem rule_f9b96ddbc9d3_17 (fen : Nat) :
    check_f9b96ddbc9d3_17 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9b96ddbc9d3_17 4999999, check_f9b96ddbc9d3_17 5000000, check_f9b96ddbc9d3_17 10000000, check_f9b96ddbc9d3_17 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第十八条　违反本条例规定，有下列情形之一的，由县以上地质矿产管理部门按照国务院矿产主管部门规定的权限，责令限期改正；逾期不改正的，处以1千元以上2万元以下的罚款；情节特别严重的，处以2万元以上5万元以下的罚款，并可由原发证机关吊销其矿产资源勘查许可证：
（一）不按照本条例的规定备案、报告有关情况、拒绝接受监督检查或者弄虚作假的；
（二）未按国家规定完成最低地质勘查投入的；
（三）已经领取矿产资源勘查许可证的勘查项目，满６个月未开始施工或者施工后无故停止勘查工作超过６个月的；
（四）进行以采代探的。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_f9b96ddbc9d3_18 := inBand 2000000 5000000
theorem rule_f9b96ddbc9d3_18 (fen : Nat) :
    check_f9b96ddbc9d3_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f9b96ddbc9d3_18 1999999, check_f9b96ddbc9d3_18 2000000, check_f9b96ddbc9d3_18 5000000, check_f9b96ddbc9d3_18 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第三十五条　建设项目依法需要办理选址意见书的，按照项目批准、核准权限实行分级管理。市（县）人民政府有关部门批准、核准的建设项目，由同级人民政府城乡规划主管部门核发。省级以上人民政府有关部门批准、核准的建设项目，由项目所在地的县级以上人民政府城乡规划主管部门提出初审意见，报省人民政府城乡规划主管部门核发。跨行政区域的建设项目由项目所在地的县级以上人民政府城乡规划主管部门提出初审意见，报共同上一级城乡规划主管部门核发。
选址意见书按照下列程序办理：
（一）建设单位持申请文件、地形图、重大项目选址环境影响评价等材料，向项目所在地城乡规划主管部门提交申请；
（二）需要征求有关部门意见的，受理申请的机关应当及时征求意见，有关部门应当自收到征求意见书之日起5日内反馈；
（三）受理申请的机关应当自受理申请之日起20日内作出决定。符合条件的，核发选址意见书。
未按规定核发选址意见书的建设项目，有关部门不得批准、核准立项。
日数余量 · 「自收到征求意见书之日起5日内」
-/
def check_8182a9dcd187_35 := remaining .day 5
theorem rule_8182a9dcd187_35 (used : Nat) :
    (∃ r : Int, check_8182a9dcd187_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8182a9dcd187_35 .day 4, check_8182a9dcd187_35 .day 5, check_8182a9dcd187_35 .day 6, check_8182a9dcd187_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第三十六条　城乡规划主管部门不得在城乡规划确定的建设用地范围以外作出规划许可。
在城市、镇规划区内提供国有土地使用权的建设项目，建设单位应当取得建设用地规划许可证。
以划拨方式提供国有土地使用权的建设项目，其建设用地规划许可证按照下列程序办理：
（一）申请人持项目批准、核准、备案文件、国有土地划拨文件和建设工程相关材料，向项目所在地城乡规划主管部门提交申请；
（二）需要征求有关部门意见的，受理申请的机关应当及时征求意见，有关部门应当自收到征求意见书之日起5日内反馈；
（三）受理申请的机关应当依据控制性详细规划核定建设用地的位置、面积、允许建设的范围，自受理申请之日起20日内作出决定。符合条件的，核发建设用地规划许可证。
以出让方式提供国有土地使用权的建设项目，由受让人持项目批准、核准、备案文件和土地出让合同等材料向城乡规划主管部门申请办理建设用地规划许可证。受理申请的机关自受理之日起20日内作出决定。符合条件的，核发建设用地规划许可证。
日数余量 · 「自收到征求意见书之日起5日内」
-/
def check_8182a9dcd187_36 := remaining .day 5
theorem rule_8182a9dcd187_36 (used : Nat) :
    (∃ r : Int, check_8182a9dcd187_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8182a9dcd187_36 .day 4, check_8182a9dcd187_36 .day 5, check_8182a9dcd187_36 .day 6, check_8182a9dcd187_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第三十七条　在城市、镇规划区内进行工程建设的，应当按照下列程序办理建设工程规划许可证：
（一）申请人持项目批准、核准、备案文件和土地使用的有关证明文件、建设用地规划许可证、符合规划条件的工程项目设计方案等相关材料，向城乡规划主管部门提交申请；
（二）需要征求有关部门意见的，受理申请的机关应当及时征求意见，有关部门应当自收到征求意见书之日起5日内反馈；
（三）受理申请的机关自受理申请之日起20日内作出决定。符合条件的，核发建设工程规划许可证。
建设工程开工之前，由城乡规划主管部门组织定位、放线；其基础工程或者隐蔽工程完成后，由城乡规划主管部门组织验线，合格后方可继续施工。
日数余量 · 「自收到征求意见书之日起5日内」
-/
def check_8182a9dcd187_37 := remaining .day 5
theorem rule_8182a9dcd187_37 (used : Nat) :
    (∃ r : Int, check_8182a9dcd187_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8182a9dcd187_37 .day 4, check_8182a9dcd187_37 .day 5, check_8182a9dcd187_37 .day 6, check_8182a9dcd187_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第四十四条　城乡规划主管部门应当在规划许可后5日内向社会公布规划许可结果。
建设单位在建设工程放线前，应当在建设施工场地醒目位置公示建设工程规划许可内容及附图，并在建设工程竣工经规划条件核实合格后予以撤除。
日数余量 · 「5日内」
-/
def check_8182a9dcd187_44 := remaining .day 5
theorem rule_8182a9dcd187_44 (used : Nat) :
    (∃ r : Int, check_8182a9dcd187_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8182a9dcd187_44 .day 4, check_8182a9dcd187_44 .day 5, check_8182a9dcd187_44 .day 6, check_8182a9dcd187_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第五十六条　买卖、骗取建设项目选址意见书、建设用地规划许可证、建设工程规划许可证和乡村建设规划许可证的，由城乡规划主管部门依法予以撤销，没收违法收入，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_8182a9dcd187_56 := inBand 1000000 5000000
theorem rule_8182a9dcd187_56 (fen : Nat) :
    check_8182a9dcd187_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8182a9dcd187_56 999999, check_8182a9dcd187_56 1000000, check_8182a9dcd187_56 5000000, check_8182a9dcd187_56 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第五十七条　建设单位或者个人未按照规定在建设施工场地醒目位置公示建设工程规划许可内容及附图的，或者公示期未达到规定要求的，由县级以上人民政府确定的有关执法部门或者机构责令限期改正；逾期未改正的，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_8182a9dcd187_57 := inBand 500000 1000000
theorem rule_8182a9dcd187_57 (fen : Nat) :
    check_8182a9dcd187_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8182a9dcd187_57 499999, check_8182a9dcd187_57 500000, check_8182a9dcd187_57 1000000, check_8182a9dcd187_57 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第二十七条　供水单位应当符合下列条件：
（一）依法取得取水许可证、卫生许可证；
（二）有符合标准的供水水源和制水、输配水设施；
（三）具备水质检测能力，能够开展与供水规模相适应的原水和供水水质自检；
（四）有健全的管理制度；
（五）法律、法规规定的其他条件。
全部条件 · 「供水单位应当符合下列条件：」
-/
def check_8d89cff50cae_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8d89cff50cae_27 (x1 x2 x3 x4 x5 : Bool) :
    check_8d89cff50cae_27 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8d89cff50cae_27, and_assoc]
example : (check_8d89cff50cae_27 true true true true true, check_8d89cff50cae_27 true true true true false, check_8d89cff50cae_27 false true true true true) =
    (true, false, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第三十条　城镇供水特许经营者应当遵守特许经营协议。在特许经营期间有下列行为之一，城镇供水主管部门应当依法终止特许经营协议，并可以实施临时接管：
（一）不按照规定提供供水服务，严重损害用户权益的；
（二）擅自转让、出租特许经营权的；
（三）擅自停业、歇业，严重影响社会公共利益和安全的；
（四）因管理不善，发生重大质量、安全生产事故的；
（五）财务状况严重恶化，无力保证城镇正常供水的；
（六）年度评估为不合格的；
（七）不按照特许经营协议的约定提供供水服务、严重影响公共利益的其他情形。
任一情形 · 「在特许经营期间有下列行为之一，城镇供水主管部门应当依法终止特许经营协议，并可以实施临时接管：」
-/
def check_8d89cff50cae_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8d89cff50cae_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8d89cff50cae_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8d89cff50cae_30, and_assoc]
example : (check_8d89cff50cae_30 false false false false false false false, check_8d89cff50cae_30 false false false false false false true, check_8d89cff50cae_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第四十七条　违反本条例第十二条第一款，建设单位未按照水表出户、一户一表、计量到户要求进行建设的，由城镇供水主管部门责令限期改造；逾期不改造的，处10万元以上15万元以下罚款，由城镇供水主管部门依法确定有关单位或者个人代为改造，所需费用由违法行为人承担。
罚款区间 · 「10万元以上15万元以下罚款」
-/
def check_8d89cff50cae_47 := inBand 10000000 15000000
theorem rule_8d89cff50cae_47 (fen : Nat) :
    check_8d89cff50cae_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_8d89cff50cae_47 9999999, check_8d89cff50cae_47 10000000, check_8d89cff50cae_47 15000000, check_8d89cff50cae_47 15000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第四十八条　违反本条例第十七条第二款第一项、第二项，在城镇供水取水泵站、净水厂安全保护区内建造建筑物、构筑物或者进行爆破、打井、采石、挖砂、取土等危及取水泵站、净水厂安全的活动的，由城镇供水主管部门责令停止违法行为，恢复原状或者采取其他补救措施，对单位可以处5万元以下罚款，对个人可以处1万元以下罚款；拒不改正或者情节严重的，对单位处5万元以上50万元以下罚款，对个人处1万元以上5万元以下罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
违反本条例第十七条第二款第四项，擅自移动、覆盖、涂改、拆除、损坏取水泵站、净水厂的安全警示标志的，由城镇供水主管部门给予警告、责令限期改正；逾期不改正的，处3千元以上5千元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8d89cff50cae_48 := inBand 5000000 50000000
theorem rule_8d89cff50cae_48 (fen : Nat) :
    check_8d89cff50cae_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8d89cff50cae_48 4999999, check_8d89cff50cae_48 5000000, check_8d89cff50cae_48 50000000, check_8d89cff50cae_48 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第四十九条　违反本条例第十八条第二款、第二十条、第三十一条第二项，供水单位未按照规定进行水质检测，未按照规定进行清洗、消毒，或者供水水压不符合标准的，由城镇供水主管部门责令改正，可以处5万元以下罚款；拒不改正或者造成严重后果的，处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8d89cff50cae_49 := inBand 5000000 50000000
theorem rule_8d89cff50cae_49 (fen : Nat) :
    check_8d89cff50cae_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8d89cff50cae_49 4999999, check_8d89cff50cae_49 5000000, check_8d89cff50cae_49 50000000, check_8d89cff50cae_49 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第五十条　违反本条例第二十二条第一项至第四项，由城镇供水主管部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款；造成危害后果的，处3万元以上5万元以下罚款。
违反本条例第二十二条第五项，由城镇供水主管部门责令限期搬离；逾期不搬离的，处3万元以上5万元以下罚款，由城镇供水主管部门依法确定有关单位或者个人代为搬离至安全场所，所需费用由违法行为人承担。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8d89cff50cae_50 := inBand 1000000 3000000
theorem rule_8d89cff50cae_50 (fen : Nat) :
    check_8d89cff50cae_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8d89cff50cae_50 999999, check_8d89cff50cae_50 1000000, check_8d89cff50cae_50 3000000, check_8d89cff50cae_50 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第五十一条　违反本条例第二十四条第一款，擅自占压、改装、迁移或者拆除城镇供水设施的，由城镇供水主管部门责令停止违法行为，恢复原状或者采取其他补救措施，对单位可以处5万元以下罚款，对个人可以处1万元以下罚款；拒不改正或者情节严重的，对单位处5万元以上50万元以下罚款，对个人处1万元以上5万元以下罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8d89cff50cae_51 := inBand 5000000 50000000
theorem rule_8d89cff50cae_51 (fen : Nat) :
    check_8d89cff50cae_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8d89cff50cae_51 4999999, check_8d89cff50cae_51 5000000, check_8d89cff50cae_51 50000000, check_8d89cff50cae_51 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第五十三条　违反本条例第四十二条第一款，新建、改建、扩建建筑物应当配套建设二次供水设施而未配套建设的，由城镇供水主管部门责令限期改正；逾期不改正的，由城镇供水主管部门依法确定有关单位或者个人代为建设，所需费用由违法行为人承担。
违反本条例第四十二条第四款，擅自将二次供水设施与城镇供水管网连接使用的，由城镇供水主管部门责令停止违法行为，恢复原状或者采取其他补救措施，对单位可以处5万元以下罚款，对个人可以处1万元以下罚款；拒不改正或者情节严重的，对单位处5万元以上50万元以下罚款，对个人处1万元以上5万元以下罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8d89cff50cae_53 := inBand 5000000 50000000
theorem rule_8d89cff50cae_53 (fen : Nat) :
    check_8d89cff50cae_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8d89cff50cae_53 4999999, check_8d89cff50cae_53 5000000, check_8d89cff50cae_53 50000000, check_8d89cff50cae_53 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第五十四条　违反本条例第四十四条，二次供水设施管理单位未按照规定进行水质检测，或者未按照规定清洗消毒储水设施的，由城镇供水主管部门、疾病预防控制部门按照职责分工责令改正，可以处5万元以下罚款；拒不改正或者造成严重后果的，处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8d89cff50cae_54 := inBand 5000000 50000000
theorem rule_8d89cff50cae_54 (fen : Nat) :
    check_8d89cff50cae_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8d89cff50cae_54 4999999, check_8d89cff50cae_54 5000000, check_8d89cff50cae_54 50000000, check_8d89cff50cae_54 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第八十三条　违反本条例第二十条第三款规定，侵占、损毁、干扰或者擅自移动、改变大气环境质量监测设施和大气污染物排放自动监测设备的，由生态环境主管部门责令改正，处2万元以上20万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
违反本条例第二十条第三款规定，篡改、伪造或者指使篡改、伪造大气环境质量和大气污染物排放监测数据的，由生态环境主管部门责令改正，处10万元以上100万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处5万元以上20万元以下罚款；情节严重的，责令限制生产、停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_5be3f7717b57_83 := inBand 2000000 20000000
theorem rule_5be3f7717b57_83 (fen : Nat) :
    check_5be3f7717b57_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5be3f7717b57_83 1999999, check_5be3f7717b57_83 2000000, check_5be3f7717b57_83 20000000, check_5be3f7717b57_83 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第八十四条　违反本条例第二十九条第二款规定，燃煤发电机组大气污染物排放未执行国家超低排放限值要求的，由生态环境主管部门责令改正或者限制生产、停产整治，处20万元以上100万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「20万元以上100万元以下罚款」
-/
def check_5be3f7717b57_84 := inBand 20000000 100000000
theorem rule_5be3f7717b57_84 (fen : Nat) :
    check_5be3f7717b57_84 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_5be3f7717b57_84 19999999, check_5be3f7717b57_84 20000000, check_5be3f7717b57_84 100000000, check_5be3f7717b57_84 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第八十五条　违反本条例第三十条第四款规定，新建国家和本省规定规模以下燃煤锅炉的，由生态环境主管部门报本级人民政府批准后拆除，处2万元以上10万元以下罚款；情节严重的，处10万元以上20万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_5be3f7717b57_85 := inBand 2000000 10000000
theorem rule_5be3f7717b57_85 (fen : Nat) :
    check_5be3f7717b57_85 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5be3f7717b57_85 1999999, check_5be3f7717b57_85 2000000, check_5be3f7717b57_85 10000000, check_5be3f7717b57_85 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第八十八条　违反本条例第五十二条、第五十三条规定，有下列情形之一的，由住房城乡建设等主管部门按照职责分工责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治：
（一）未在施工现场出入口设置车辆冲洗设施的；
（二）未按照规定在施工工地安装扬尘在线监测设施的；
（三）在城市建成区内的施工工地现场搅拌砂浆的；
（四）大型堆场未配置车辆冲洗专用设施的。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_5be3f7717b57_88 := inBand 1000000 10000000
theorem rule_5be3f7717b57_88 (fen : Nat) :
    check_5be3f7717b57_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5be3f7717b57_88 999999, check_5be3f7717b57_88 1000000, check_5be3f7717b57_88 10000000, check_5be3f7717b57_88 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第八十九条　违反本条例第六十四条第三款规定，从事产生恶臭气体的生产经营活动的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停产整治或者停业整治；情节严重的，报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_5be3f7717b57_89 := inBand 1000000 10000000
theorem rule_5be3f7717b57_89 (fen : Nat) :
    check_5be3f7717b57_89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5be3f7717b57_89 999999, check_5be3f7717b57_89 1000000, check_5be3f7717b57_89 10000000, check_5be3f7717b57_89 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文
第二十三条　禁止在天然林保护范围内实施下列行为：
（一）毁林开垦；
（二）毁林造林；
（三）建设光伏发电项目；
（四）在有林地上建设风力发电项目；
（五）建设可能造成水土流失、破坏生物多样性和污染环境的生产经营设施；
（六）商业性采伐林木；
（七）采挖移植林木或者树蔸，采割树脂；
（八）倾倒石渣、垃圾等固体废弃物；
（九）违反国家规定采石、采矿、取土；
（十）使用剧毒、高毒、高残留农药（含除草剂等药剂）；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「禁止在天然林保护范围内实施下列行为：」
-/
def check_a4ed74d30762_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a4ed74d30762_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a4ed74d30762_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a4ed74d30762_23, and_assoc]
example : (check_a4ed74d30762_23 false false false false false false false false false false false, check_a4ed74d30762_23 false false false false false false false false false false true, check_a4ed74d30762_23 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文
第五十三条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_baff3bd55a11_53 := reached 20200801
theorem rule_baff3bd55a11_53 (d : Nat) (h : check_baff3bd55a11_53 d) (later : Nat) (le : d ≤ later) :
    check_baff3bd55a11_53 later := reached_later h le
example : ¬ check_baff3bd55a11_53 20200731 ∧ check_baff3bd55a11_53 20200801 := by
  unfold check_baff3bd55a11_53 reached
  decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第十四条　生产经营单位应当配备安全生产管理人员。其中，从业人员一百人以上的，应当设置安全生产管理机构或者配备专职安全生产管理人员；从业人员三百人以上的，应当设置安全生产管理机构，并配备两名以上专职安全生产管理人员。
矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位应当设置安全生产管理机构或者配备专职安全生产管理人员。其中，从业人员五十人以上的，应当设置安全生产管理机构，并配备两名以上且不低于从业人员百分之一比例的专职安全生产管理人员。
矿山、金属冶炼单位和危险物品的生产、储存、装卸单位安全生产管理人员中应当有相应类别的注册安全工程师。其安全生产管理人员的任免，应当在作出任免决定后十五日内书面告知负有安全生产监督管理职责的部门。
日数余量 · 「十五日内」
-/
def check_aada10e7d458_14 := remaining .day 15
theorem rule_aada10e7d458_14 (used : Nat) :
    (∃ r : Int, check_aada10e7d458_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aada10e7d458_14 .day 14, check_aada10e7d458_14 .day 15, check_aada10e7d458_14 .day 16, check_aada10e7d458_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第六十三条　生产安全事故调查报告经人民政府批复后，应当及时向社会公布。
有关部门、事故责任单位和人员应当在事故调查报告批复后三十日内，将事故责任追究建议、整改落实措施报送应急管理部门和同级监察机关。
负责事故调查处理的人民政府应当在批复事故调查报告后一年内，组织有关部门对事故整改和防范措施落实情况进行评估，并及时向社会公开评估结果；对不履行职责导致事故整改和防范措施未落实的有关单位和人员，应当按照有关规定追究责任。
日数余量 · 「三十日内」
-/
def check_aada10e7d458_63 := remaining .day 30
theorem rule_aada10e7d458_63 (used : Nat) :
    (∃ r : Int, check_aada10e7d458_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aada10e7d458_63 .day 29, check_aada10e7d458_63 .day 30, check_aada10e7d458_63 .day 31, check_aada10e7d458_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第六十八条　危险化学品生产经营单位违反本条例第三十六条第四款规定，未按照要求建立并实施发货和装载查验制度的，由负有安全生产监督管理职责的部门责令限期改正；逾期未改正的，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_aada10e7d458_68 := inBand 5000000 10000000
theorem rule_aada10e7d458_68 (fen : Nat) :
    check_aada10e7d458_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_aada10e7d458_68 4999999, check_aada10e7d458_68 5000000, check_aada10e7d458_68 10000000, check_aada10e7d458_68 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第十二条　宗教院校应当依法设立。
省宗教团体申请设立宗教院校的，应当向省宗教事务部门提出。省宗教事务部门应当自收到申请之日起30日内，提出审核意见，报国家宗教事务部门审批。
宗教院校变更校名、校址、隶属关系、培养目标、学制、办学规模等以及合并、分设和终止，应当按照前款规定的程序办理。
经批准设立的宗教院校，可以按照有关规定向省人民政府民政部门申请法人登记。
日数余量 · 「自收到申请之日起30日内」
-/
def check_eb60720ae008_12 := remaining .day 30
theorem rule_eb60720ae008_12 (used : Nat) :
    (∃ r : Int, check_eb60720ae008_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb60720ae008_12 .day 29, check_eb60720ae008_12 .day 30, check_eb60720ae008_12 .day 31, check_eb60720ae008_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第二十七条　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的，应当符合国家有关规定，由省宗教团体向省宗教事务部门提出申请。省宗教事务部门应当自收到申请之日起30日内提出意见，报国家宗教事务部门审批。
在寺观教堂外，任何组织或者个人不得修建大型露天宗教造像，不得利用投影、灯光或者其他方式营造大型露天宗教造像的图像、影像。
日数余量 · 「自收到申请之日起30日内」
-/
def check_eb60720ae008_27 := remaining .day 30
theorem rule_eb60720ae008_27 (used : Nat) :
    (∃ r : Int, check_eb60720ae008_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb60720ae008_27 .day 29, check_eb60720ae008_27 .day 30, check_eb60720ae008_27 .day 31, check_eb60720ae008_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第二十九条　信教公民有进行经常性集体宗教活动需要，尚不具备条件申请设立宗教活动场所的，由信教公民代表依法向县级宗教事务部门提出申请设立临时活动地点。信教公民代表应当是拟设临时活动地点所在地的户籍居民或者常住居民。
县级宗教事务部门指定临时活动地点时，应当征求所在地乡镇人民政府、街道办事处和宗教团体的意见；对涉及公共利益或者与他人有重大利益关系的，应当听取周边单位、居民和其他利益相关人的意见。
县级宗教事务部门作出批准决定的，应当自作出决定之日起10日内书面通知申请人，同时抄送临时活动地点所在地乡镇人民政府、街道办事处和宗教团体，并报设区的市、自治州宗教事务部门备案。
临时活动地点有效期最长为三年。期满后不具备设立宗教活动场所条件、仍有举行经常性集体宗教活动需要的，应当重新申请。
日数余量 · 「自作出决定之日起10日内」
-/
def check_eb60720ae008_29 := remaining .day 10
theorem rule_eb60720ae008_29 (used : Nat) :
    (∃ r : Int, check_eb60720ae008_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb60720ae008_29 .day 9, check_eb60720ae008_29 .day 10, check_eb60720ae008_29 .day 11, check_eb60720ae008_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第五十七条　违反本条例规定，宗教活动场所为他人非法敛财等违法活动提供条件的，由宗教事务部门给予警告，有违法所得、非法财物的，没收违法所得和非法财物，情节严重的，并处2万元以上20万元以下罚款；有违法房屋、构筑物的，由自然资源、住房和城乡建设等部门依法处理。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_eb60720ae008_57 := inBand 2000000 20000000
theorem rule_eb60720ae008_57 (fen : Nat) :
    check_eb60720ae008_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_eb60720ae008_57 1999999, check_eb60720ae008_57 2000000, check_eb60720ae008_57 20000000, check_eb60720ae008_57 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第五十九条　违反本条例规定，在景区、游览参观点内不属于宗教活动场所的建筑物、构筑物设置宗教设施、宗教标识物的，由宗教事务部门责令改正；拒不改正的，处2千元以上1万元以下罚款。
在景区、游览参观点内不属于宗教活动场所的建筑物、构筑物接受宗教性捐赠或者进行宗教活动的，由宗教事务部门会同文化和旅游等有关部门责令改正；有违法所得、非法财物的，没收违法所得和非法财物，可以并处违法所得一倍以上三倍以下罚款；违法所得无法确定的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_eb60720ae008_59 := inBand 1000000 5000000
theorem rule_eb60720ae008_59 (fen : Nat) :
    check_eb60720ae008_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eb60720ae008_59 999999, check_eb60720ae008_59 1000000, check_eb60720ae008_59 5000000, check_eb60720ae008_59 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第六十五条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_eb60720ae008_65 := reached 20200301
theorem rule_eb60720ae008_65 (d : Nat) (h : check_eb60720ae008_65 d) (later : Nat) (le : d ≤ later) :
    check_eb60720ae008_65 later := reached_later h le
example : ¬ check_eb60720ae008_65 20200229 ∧ check_eb60720ae008_65 20200301 := by
  unfold check_eb60720ae008_65 reached
  decide

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文
第五十九条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_d76a19df33c5_59 := reached 20210101
theorem rule_d76a19df33c5_59 (d : Nat) (h : check_d76a19df33c5_59 d) (later : Nat) (le : d ≤ later) :
    check_d76a19df33c5_59 later := reached_later h le
example : ¬ check_d76a19df33c5_59 20201231 ∧ check_d76a19df33c5_59 20210101 := by
  unfold check_d76a19df33c5_59 reached
  decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文
第七条　依法进行产品质量检验所需的样品，应当在市场上或者企业成品仓库内的待销产品中随机抽取，由被检查者提供。抽样的方法、数量应当符合国家有关规定。抽样数量没有规定的，不得超过检验的合理需要。
抽取的样品必须当场封样并妥善保管，除合理损耗品和国家另有规定的以外，检验工作结束且无异议后15日内，检查者应当将样品退还被检查者。抽取的样品发生非合理损耗的，被检查者有权要求赔偿。
抽样人员不得少于两人，抽样人员应当告知被抽样生产者、销售者抽查产品范围、抽样方法等，并向被抽样生产者、销售者出示组织监督抽查的市场监督管理部门出具的监督抽查通知书、抽样人员身份证明。抽样机构执行抽样任务的，还应当出示组织监督抽查的市场监督管理部门出具的授权委托书复印件。
日数余量 · 「15日内」
-/
def check_eb8144c73feb_7 := remaining .day 15
theorem rule_eb8144c73feb_7 (used : Nat) :
    (∃ r : Int, check_eb8144c73feb_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb8144c73feb_7 .day 14, check_eb8144c73feb_7 .day 15, check_eb8144c73feb_7 .day 16, check_eb8144c73feb_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文
第十三条　查封、扣押的物品有下列情形之一的，经决定查封、扣押的行政执法机关主要负责人批准，可以先行处理：
（一）易燃、易爆、有腐蚀性、有放射性必须及时处理的；
（二）易腐烂、变质的；
（三）已经超过保质（保存）期、安全使用期或者失效日期的。
任一情形 · 「查封、扣押的物品有下列情形之一的，经决定查封、扣押的行政执法机关主要负责人批准，可以先行处理：」
-/
def check_eb8144c73feb_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_eb8144c73feb_13 (x1 x2 x3 : Bool) :
    check_eb8144c73feb_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_eb8144c73feb_13, and_assoc]
example : (check_eb8144c73feb_13 false false false, check_eb8144c73feb_13 false false true, check_eb8144c73feb_13 true false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文
第十四条　被查获的违法产品的生产者、销售者下落不明或者拒不接受处理的，市场监督管理部门应当发布公告，责令其自公告之日起60日内到指定地点接受处理；逾期不到的，可以将所查获的产品连同涉案财物予以没收，并追究违法生产者、销售者或者相关责任者的法律责任。
日数余量 · 「自公告之日起60日内」
-/
def check_eb8144c73feb_14 := remaining .day 60
theorem rule_eb8144c73feb_14 (used : Nat) :
    (∃ r : Int, check_eb8144c73feb_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_eb8144c73feb_14 .day 59, check_eb8144c73feb_14 .day 60, check_eb8144c73feb_14 .day 61, check_eb8144c73feb_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文
第三十二条　违反本办法规定，擅自从事产品质量检验活动的，处1万元以上3万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_eb8144c73feb_32 := inBand 1000000 3000000
theorem rule_eb8144c73feb_32 (fen : Nat) :
    check_eb8144c73feb_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_eb8144c73feb_32 999999, check_eb8144c73feb_32 1000000, check_eb8144c73feb_32 3000000, check_eb8144c73feb_32 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文
第二十五条　科技中介服务机构及其从业人员故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由相关部门依照管理职责责令改正，给予警告，没收违法所得，并处2万元以上10万元以下的罚款；情节严重的，由相关部门依法吊销营业执照。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_3c92c55ac398_25 := inBand 2000000 10000000
theorem rule_3c92c55ac398_25 (fen : Nat) :
    check_3c92c55ac398_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3c92c55ac398_25 1999999, check_3c92c55ac398_25 2000000, check_3c92c55ac398_25 10000000, check_3c92c55ac398_25 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文
第六十四条　本办法自2026年3月1日起施行。
施行日 · 「本办法自2026年3月1日起施行。」
-/
def check_8ce4bcdbcd26_64 := reached 20260301
theorem rule_8ce4bcdbcd26_64 (d : Nat) (h : check_8ce4bcdbcd26_64 d) (later : Nat) (le : d ≤ later) :
    check_8ce4bcdbcd26_64 later := reached_later h le
example : ¬ check_8ce4bcdbcd26_64 20260228 ∧ check_8ce4bcdbcd26_64 20260301 := by
  unfold check_8ce4bcdbcd26_64 reached
  decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第八条　在常务委员会听取和审议专项工作报告四十日前，有关专门委员会或者常务委员会工作机构、办事机构将有关国家机关、组织以及人民群众等各方面对该项工作的意见进行汇总，以书面形式交由报告机关研究，报告机关应当在报告中对上述意见作出回应。
有关专门委员会或者常务委员会工作机构对人民政府、人民法院和人民检察院送交征求意见的专项工作报告，应当在五日内提出修改意见，经常务委员会有关负责人审定后，以书面形式反馈给报告机关。报告机关应当根据修改意见对专项工作报告予以修改；确系不宜修改的，应当说明理由。
日数余量 · 「五日内」
-/
def check_7398f4c8ec8c_8 := remaining .day 5
theorem rule_7398f4c8ec8c_8 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7398f4c8ec8c_8 .day 4, check_7398f4c8ec8c_8 .day 5, check_7398f4c8ec8c_8 .day 6, check_7398f4c8ec8c_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第十三条　主任会议根据常务委员会组成人员多数人的意见，对专项工作报告审议意见处理情况的报告，可以决定按下列方式处理：
（一）提请常务委员会对专项工作报告作出决议，交由报告机关执行，并在决议规定期限内报告执行情况；
（二）交由报告机关进一步研究后，就有关事项提出处理的补充报告；
（三）退由报告机关重新向常务委员会提出处理情况的报告。
补充报告、重新报告，应当在六十日内提出。
日数余量 · 「六十日内」
-/
def check_7398f4c8ec8c_13 := remaining .day 60
theorem rule_7398f4c8ec8c_13 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7398f4c8ec8c_13 .day 59, check_7398f4c8ec8c_13 .day 60, check_7398f4c8ec8c_13 .day 61, check_7398f4c8ec8c_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第十五条　计划、预算经本级人民代表大会批准后，应当严格执行。在执行过程中出现变更的，人民政府应当向常务委员会报告。有下列情形之一的，人民政府应当编制调整方案，并列明调整的原因、项目、指标或者数额等，于当年的十一月底以前提请常务委员会审查和批准：
（一）计划中对国民经济和社会发展、国计民生有重要影响的指标以及约束性指标变动较大，需要调整的；
（二）预算安排的农业、教育、科技、文化、卫生、社会保障等重点资金需要调减的；
（三）省人民政府预计省级预算收入（支出）总额超过原批准的预算收入（支出）总额百分之三；市、州和县级人民政府预计本级预算收入（支出）总额超过原批准的预算收入（支出）总额一定比例的，具体比例由本级常务委员会决定。
任一情形 · 「有下列情形之一的，人民政府应当编制调整方案，并列明调整的原因、项目、指标或者数额等，于当年的十一月底以前提请常务委员会审查和批准：」
-/
def check_7398f4c8ec8c_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7398f4c8ec8c_15 (x1 x2 x3 : Bool) :
    check_7398f4c8ec8c_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7398f4c8ec8c_15, and_assoc]
example : (check_7398f4c8ec8c_15 false false false, check_7398f4c8ec8c_15 false false true, check_7398f4c8ec8c_15 true false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第二十九条　执法检查结束后十五日内，执法检查组应当按照监督法第二十六条规定的内容提出执法检查报告，由主任会议决定提请常务委员会会议审议。
根据常务委员会听取和审议专项工作报告年度计划、执法检查年度计划的安排，执法检查报告内容与专项工作报告内容有关联的，应当将两个报告列入常务委员会同一次会议议题，先由有关机关报告专项工作情况，执法检查组再报告检查情况，常务委员会会议一并进行审议。
日数余量 · 「十五日内」
-/
def check_7398f4c8ec8c_29 := remaining .day 15
theorem rule_7398f4c8ec8c_29 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7398f4c8ec8c_29 .day 14, check_7398f4c8ec8c_29 .day 15, check_7398f4c8ec8c_29 .day 16, check_7398f4c8ec8c_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第三十二条　本办法所称规范性文件，是指由人民代表大会及其常务委员会作出或者人民政府发布的，涉及公民、法人和其他组织的权利义务关系，在本行政区域内具有普遍约束力的下列文件：
（一）各级人民代表大会及其常务委员会作出的决议、决定；
（二）省人民政府和设区的市、自治州人民政府制定的规章；
（三）各级人民政府发布的决定、命令、规定、办法、细则等；
（四）有解释权的机关对地方性法规、自治条例、单行条例和规章所作的解释。
前款所列规范性文件自公布之日起三十日内，由制定机关按照下列规定报送备案：第（一）项报上一级常务委员会备案，第（二）项中的省规章和第（三）项报本级常务委员会备案，第（二）项中的设区的市、自治州规章报本级和上一级常务委员会备案，第（四）项报省人民代表大会常务委员会备案。
报送规范性文件备案，应当提交专题备案报告、规范性文件文本及其相关说明材料。
日数余量 · 「自公布之日起三十日内」
-/
def check_7398f4c8ec8c_32 := remaining .day 30
theorem rule_7398f4c8ec8c_32 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7398f4c8ec8c_32 .day 29, check_7398f4c8ec8c_32 .day 30, check_7398f4c8ec8c_32 .day 31, check_7398f4c8ec8c_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第三十四条　规范性文件的制定机关自收到书面审查意见后三十日内，应当向有关专门委员会或者常务委员会工作机构反馈是否修改的意见并说明理由。有关专门委员会或者常务委员会工作机构研究后，认为制定机关不予修改的意见不当的，应当向主任会议提出处理意见或者依法提出建议撤销该规范性文件的议案，由主任会议决定提请常务委员会会议审议。
日数余量 · 「三十日内」
-/
def check_7398f4c8ec8c_34 := remaining .day 30
theorem rule_7398f4c8ec8c_34 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7398f4c8ec8c_34 .day 29, check_7398f4c8ec8c_34 .day 30, check_7398f4c8ec8c_34 .day 31, check_7398f4c8ec8c_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第四十四条　特定问题调查一般应当在调查委员会成立之日起九十日内完成，涉及重大复杂问题的，经主任会议决定，可以延长六十日。
特定问题调查委员会应当集体讨论问题，并及时向常务委员会提出调查报告。调查报告的内容应当包括调查过程、调查结论及其依据和处理建议等。调查委员会成员对调查结论和处理建议有不同意见的，可以在调查报告中写明。调查委员会成员应当在调查报告上署名。
日数余量 · 「九十日内」
-/
def check_7398f4c8ec8c_44 := remaining .day 90
theorem rule_7398f4c8ec8c_44 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_7398f4c8ec8c_44 .day 89, check_7398f4c8ec8c_44 .day 90, check_7398f4c8ec8c_44 .day 91, check_7398f4c8ec8c_44 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第五十一条　在常务委员会会议结束后十五日内，由常务委员会有关工作机构、办事机构向本级人民代表大会代表通报，并向社会公布下列内容：
（一）常务委员会作出的决议、决定；
（二）常务委员会听取和审议专项工作报告的年度计划、执法检查的年度计划；
（三）常务委员会听取和审议的专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告；
（四）常务委员会组成人员对有关报告的审议意见以及工作评议情况；
（五）对常务委员会决议、决定执行情况的报告；
（六）对常务委员会组成人员审议意见处理情况的报告。
日数余量 · 「十五日内」
-/
def check_7398f4c8ec8c_51 := remaining .day 15
theorem rule_7398f4c8ec8c_51 (used : Nat) :
    (∃ r : Int, check_7398f4c8ec8c_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7398f4c8ec8c_51 .day 14, check_7398f4c8ec8c_51 .day 15, check_7398f4c8ec8c_51 .day 16, check_7398f4c8ec8c_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文
第五十六条　企业事业单位有下列情形之一的，由县级以上人民政府责令限期改正；逾期不改的，强制其履行义务，并处5万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的；
（二）因管理不善导致战略储备物资丢失、损坏或者不服从战略物资调用的；
（三）拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造的；
（四）未按照转产、扩大生产军品和维修保障任务的要求进行军品科研、生产和维修保障能力储备，或者未按照规定组建专业技术队伍的；
（五）拒绝或者故意延误军事订货的。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_34a2ba448c9c_56 := inBand 5000000 20000000
theorem rule_34a2ba448c9c_56 (fen : Nat) :
    check_34a2ba448c9c_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_34a2ba448c9c_56 4999999, check_34a2ba448c9c_56 5000000, check_34a2ba448c9c_56 20000000, check_34a2ba448c9c_56 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文
第五十八条　有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）泄露统计调查对象资料的；
（二）虚报、瞒报、迟报、拒报统计调查资料的；
（三）伪造、篡改和毁损统计调查资料的。
任一情形 · 「有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_34a2ba448c9c_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_34a2ba448c9c_58 (x1 x2 x3 : Bool) :
    check_34a2ba448c9c_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_34a2ba448c9c_58, and_assoc]
example : (check_34a2ba448c9c_58 false false false, check_34a2ba448c9c_58 false false true, check_34a2ba448c9c_58 true false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第十九条　房地产当事人转让、抵押房地产或者出租房屋的，在合同签订后的三十日内，持合同、土地使用权证、房屋所有权证、当事人的合法证件、价格评估报告等有关文件，到房产管理部门办理交易登记手续。房产管理部门就地产涉及的权属问题交由土地管理部门签署意见后，向登记人出具登记证明。
房地产权利人转让房地产，应向房产管理部门如实申报成交价。
房地产转让的成交价格，可在办理交易登记手续时一同申报。
房产管理部门应及时向有关部门通报房地产交易登记和价格申报的情况。
日数余量 · 「三十日内」
-/
def check_fda55aeaff0f_19 := remaining .day 30
theorem rule_fda55aeaff0f_19 (used : Nat) :
    (∃ r : Int, check_fda55aeaff0f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fda55aeaff0f_19 .day 29, check_fda55aeaff0f_19 .day 30, check_fda55aeaff0f_19 .day 31, check_fda55aeaff0f_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第二十三条　有下列情形之一的房地产可以设定抵押权：
（一）以出让方式取得的土地使用权；
（二）依法获得所有权的房屋及其占有范围内的土地使用权；
（三）依法获得的房屋期权；
（四）依法可以抵押的其他房地产。
任一情形 · 「有下列情形之一的房地产可以设定抵押权：」
-/
def check_fda55aeaff0f_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fda55aeaff0f_23 (x1 x2 x3 x4 : Bool) :
    check_fda55aeaff0f_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fda55aeaff0f_23, and_assoc]
example : (check_fda55aeaff0f_23 false false false false, check_fda55aeaff0f_23 false false false true, check_fda55aeaff0f_23 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第二十四条　有下列情形之一的房地产不得设定抵押权：
（一）尚未建有地上房屋及其他附属物的；
（二）文物建筑或有重要纪念意义的其他建筑；
（三）已出租的公有住宅和公益事业用房；
（四）未依法登记领取权属证书的房地产；
（五）依法列入拆迁范围的房屋；
（六）依法不得设定抵押权的其他房地产。
任一情形 · 「有下列情形之一的房地产不得设定抵押权：」
-/
def check_fda55aeaff0f_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fda55aeaff0f_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fda55aeaff0f_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fda55aeaff0f_24, and_assoc]
example : (check_fda55aeaff0f_24 false false false false false false, check_fda55aeaff0f_24 false false false false false true, check_fda55aeaff0f_24 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第二十五条　有下列情形之一的，抵押权人有权要求处分房地产抵押物：
（一）债务人未依法履行到期债务的；
（二）作为公民的债务人死亡，无人代为履行到期债务的；
（三）抵押人的合法继承人或者受遗赠人拒不履行到期债务的；
（四）抵押人被宣告解散或破产的；
（五）抵押合同约定的其他情形。
任一情形 · 「有下列情形之一的，抵押权人有权要求处分房地产抵押物：」
-/
def check_fda55aeaff0f_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fda55aeaff0f_25 (x1 x2 x3 x4 x5 : Bool) :
    check_fda55aeaff0f_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fda55aeaff0f_25, and_assoc]
example : (check_fda55aeaff0f_25 false false false false false, check_fda55aeaff0f_25 false false false false true, check_fda55aeaff0f_25 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第二十七条　有下列情形之一的房屋不得出租：
（一）未依法取得房屋所有权证的；
（二）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的；
（三）共有房屋未取得共有人同意的；
（四）权属有争议的；
（五）属于违法建筑的；
（六）不符合安全标准的；
（七）已抵押，未经抵押权人同意的；
（八）法律、法规禁止出租的其他情形。
任一情形 · 「有下列情形之一的房屋不得出租：」
-/
def check_fda55aeaff0f_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fda55aeaff0f_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fda55aeaff0f_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fda55aeaff0f_27, and_assoc]
example : (check_fda55aeaff0f_27 false false false false false false false false, check_fda55aeaff0f_27 false false false false false false false true, check_fda55aeaff0f_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文
第六十二条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_404c86af48be_62 := reached 20260101
theorem rule_404c86af48be_62 (d : Nat) (h : check_404c86af48be_62 d) (later : Nat) (le : d ≤ later) :
    check_404c86af48be_62 later := reached_later h le
example : ¬ check_404c86af48be_62 20251231 ∧ check_404c86af48be_62 20260101 := by
  unfold check_404c86af48be_62 reached
  decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第十五条　工会主席、副主席任期未满时，一般不得调动其工作。确因工作需要调动时，应当事先书面征求本级工会委员会和上一级工会的意见，本级工会委员会和上一级工会应当在三十日内作出书面答复。本级工会委员会或者上一级工会不同意的，不得调动。
基层工会主席、副主席、委员任期未满，所在单位不得单方解除其劳动合同，但本人有严重过失或者达到法定退休年龄的除外。
国有、国有控股企业工会主席、副主席和女职工委员会主任的配备，按照国家和省有关规定执行。
日数余量 · 「三十日内」
-/
def check_6d2ca807370c_15 := remaining .day 30
theorem rule_6d2ca807370c_15 (used : Nat) :
    (∃ r : Int, check_6d2ca807370c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d2ca807370c_15 .day 29, check_6d2ca807370c_15 .day 30, check_6d2ca807370c_15 .day 31, check_6d2ca807370c_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第二十四条　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形，工会应当代表职工与企业、事业单位、社会组织交涉，本级或者上一级工会可以发出劳动法律监督书面意见，要求企业、事业单位、社会组织采取措施予以改正；企业、事业单位、社会组织应当研究处理，并自交涉之日起十五日内向工会作出书面答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理：
（一）克扣、拖欠职工工资或者低于当地最低工资标准支付职工工资的；
（二）不提供劳动安全卫生条件的；
（三）随意延长劳动时间的；
（四）侵犯女职工和未成年工特殊权益的；
（五）未依法为职工缴纳社会保险费的；
（六）其他严重侵犯职工劳动权益的情形。
日数余量 · 「自交涉之日起十五日内」
-/
def check_6d2ca807370c_24 := remaining .day 15
theorem rule_6d2ca807370c_24 (used : Nat) :
    (∃ r : Int, check_6d2ca807370c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6d2ca807370c_24 .day 14, check_6d2ca807370c_24 .day 15, check_6d2ca807370c_24 .day 16, check_6d2ca807370c_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第二十五条　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
用人单位单方解除职工劳动合同时，应当提前十五日以书面形式征求工会意见，工会认为解除劳动合同违反法律法规和有关合同的，应当在七日内提出书面意见，要求重新处理。用人单位应当研究或者听取工会意见，并将处理结果书面通知工会。
日数余量 · 「七日内」
-/
def check_6d2ca807370c_25 := remaining .day 7
theorem rule_6d2ca807370c_25 (used : Nat) :
    (∃ r : Int, check_6d2ca807370c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6d2ca807370c_25 .day 6, check_6d2ca807370c_25 .day 7, check_6d2ca807370c_25 .day 8, check_6d2ca807370c_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第四十一条　违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工（代表）大会或者其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝平等协商、签订集体合同的。
任一情形 · 「违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：」
-/
def check_6d2ca807370c_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d2ca807370c_41 (x1 x2 x3 x4 : Bool) :
    check_6d2ca807370c_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d2ca807370c_41, and_assoc]
example : (check_6d2ca807370c_41 false false false false, check_6d2ca807370c_41 false false false true, check_6d2ca807370c_41 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第四十四条　本办法自2024年3月1日起施行。
施行日 · 「本办法自2024年3月1日起施行。」
-/
def check_6d2ca807370c_44 := reached 20240301
theorem rule_6d2ca807370c_44 (d : Nat) (h : check_6d2ca807370c_44 d) (later : Nat) (le : d ≤ later) :
    check_6d2ca807370c_44 later := reached_later h le
example : ¬ check_6d2ca807370c_44 20240229 ∧ check_6d2ca807370c_44 20240301 := by
  unfold check_6d2ca807370c_44 reached
  decide

end LocalLaw.Supplement
