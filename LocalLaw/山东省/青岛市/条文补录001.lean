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

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文
第二十三条　人民法院或者专利管理部门认定当事人的行为构成专利侵权后,同一行为人对同一专利权再次实施侵权行为的,除依法承担民事责任外,由市专利管理部门责令立即停止侵权行为并予公告,没收违法所得和侵权产品,可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_46af0c27b3cf_23 := inBand 1000000 5000000
theorem rule_46af0c27b3cf_23 (fen : Nat) :
    check_46af0c27b3cf_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_46af0c27b3cf_23 999999, check_46af0c27b3cf_23 1000000, check_46af0c27b3cf_23 5000000, check_46af0c27b3cf_23 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文
第二十四条　专利管理部门处理专利侵权纠纷、查处专利违法行为时,有关单位和个人拒不提供或者隐匿、转移、销毁与案件有关的合同、图纸、发票、账簿、标记等资料以及有关物品和设施的,或者擅自启封、转移、隐匿、毁损、处理已被登记保存、查封的资料、物品和设施的,由市专利管理部门处一千元以上二万元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_46af0c27b3cf_24 := inBand 100000 2000000
theorem rule_46af0c27b3cf_24 (fen : Nat) :
    check_46af0c27b3cf_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_46af0c27b3cf_24 99999, check_46af0c27b3cf_24 100000, check_46af0c27b3cf_24 2000000, check_46af0c27b3cf_24 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文
第五十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a7b60cb15b17_52 := reached 20240301
theorem rule_a7b60cb15b17_52 (d : Nat) (h : check_a7b60cb15b17_52 d) (later : Nat) (le : d ≤ later) :
    check_a7b60cb15b17_52 later := reached_later h le
example : ¬ check_a7b60cb15b17_52 20240229 ∧ check_a7b60cb15b17_52 20240301 := by
  unfold check_a7b60cb15b17_52 reached
  decide

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文
第四十二条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_e801fdbc44eb_42 := reached 20260301
theorem rule_e801fdbc44eb_42 (d : Nat) (h : check_e801fdbc44eb_42 d) (later : Nat) (le : d ≤ later) :
    check_e801fdbc44eb_42 later := reached_later h le
example : ¬ check_e801fdbc44eb_42 20260228 ∧ check_e801fdbc44eb_42 20260301 := by
  unfold check_e801fdbc44eb_42 reached
  decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文
第十九条　承办单位认为代表建议、批评和意见不属于本单位办理范围的，应当自收到之日起五个工作日内，向市人民代表大会常务委员会代表工作机构书面说明情况和理由。
市人民代表大会常务委员会代表工作机构同意退回的，应当重新确定承办单位。其中，属于行政机关办理范围的，由市人民政府办公厅重新确定承办单位。未同意退回的，承办单位应当继续办理。
工作日数余量 · 「自收到之日起五个工作日内」
-/
def check_7c242b95790f_19 := remaining .workday 5
theorem rule_7c242b95790f_19 (used : Nat) :
    (∃ r : Int, check_7c242b95790f_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7c242b95790f_19 .workday 4, check_7c242b95790f_19 .workday 5, check_7c242b95790f_19 .workday 6, check_7c242b95790f_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文
第四十二条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_7c242b95790f_42 := reached 20210901
theorem rule_7c242b95790f_42 (d : Nat) (h : check_7c242b95790f_42 d) (later : Nat) (le : d ≤ later) :
    check_7c242b95790f_42 later := reached_later h le
example : ¬ check_7c242b95790f_42 20210831 ∧ check_7c242b95790f_42 20210901 := by
  unfold check_7c242b95790f_42 reached
  decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文
第二十九条　经营者违反本条例规定的，由价格主管部门按照下列规定处理：
（一）未按照规定办理价格备案手续的，责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；
（二）不执行法律、法规、规章规定的给予特殊群体的优惠价格的，责令改正，没收违法所得，并处二千元以上二万元以下罚款；
（三）拒绝按照规定提供价格（成本）调查、定价成本监审、价格监测所需资料或者提供虚假资料的，责令限期改正，给予警告；逾期不改正的，处二千元以上五千元以下罚款；
（四）违反本条例第十四条规定的，责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_236e3f1c5b66_29 := inBand 200000 1000000
theorem rule_236e3f1c5b66_29 (fen : Nat) :
    check_236e3f1c5b66_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_236e3f1c5b66_29 199999, check_236e3f1c5b66_29 200000, check_236e3f1c5b66_29 1000000, check_236e3f1c5b66_29 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第八条　价格监测定点单位应当符合下列条件：
（一）具有一定的经营规模且掌握相关价格信息，其经营、提供的商品或者服务价格具有一定代表性；
（二）具备价格信息收集和传送能力；
（三）遵守法律、法规、规章；
（四）价格监测报告制度规定的其他条件。
全部条件 · 「价格监测定点单位应当符合下列条件：」
-/
def check_daec50664faf_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_daec50664faf_8 (x1 x2 x3 x4 : Bool) :
    check_daec50664faf_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_daec50664faf_8, and_assoc]
example : (check_daec50664faf_8 true true true true, check_daec50664faf_8 true true true false, check_daec50664faf_8 false true true true) =
    (true, false, false) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第十条　价格监测定点单位有下列情形之一的，价格主管部门应当取消其价格监测定点单位资格，收回价格监测定点单位标志牌和证书，并予以公布：
（一）价格监测定点单位的价格信息已不再具有代表性；
（二）价格监测定点单位因拒报、虚报、瞒报、伪造价格信息资料受到两次以上处罚；
（三）不适宜作为价格监测定点单位的其他情形。
任一情形 · 「价格监测定点单位有下列情形之一的，价格主管部门应当取消其价格监测定点单位资格，收回价格监测定点单位标志牌和证书，并予以公布：」
-/
def check_daec50664faf_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_daec50664faf_10 (x1 x2 x3 : Bool) :
    check_daec50664faf_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_daec50664faf_10, and_assoc]
example : (check_daec50664faf_10 false false false, check_daec50664faf_10 false false true, check_daec50664faf_10 true false false) =
    (false, true, true) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第三十一条　价格监测定点单位违反本条例规定，有下列行为之一的，由负责指定的价格主管部门责令改正：
（一）未指定专人负责本单位价格信息的采集、整理、报送工作的；
（二）报送的价格信息未经本单位负责人审核签字的；
（三）未按照规定设立、保存价格监测台账的；
（四）迟报价格信息资料的。
任一情形 · 「价格监测定点单位违反本条例规定，有下列行为之一的，由负责指定的价格主管部门责令改正：」
-/
def check_daec50664faf_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_daec50664faf_31 (x1 x2 x3 x4 : Bool) :
    check_daec50664faf_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_daec50664faf_31, and_assoc]
example : (check_daec50664faf_31 false false false false, check_daec50664faf_31 false false false true, check_daec50664faf_31 true false false false) =
    (false, true, true) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第三十二条　价格监测定点单位违反本条例规定，拒报、虚报、瞒报、伪造价格信息资料的，由负责指定的价格主管部门责令改正；逾期不改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_daec50664faf_32 := inBand 200000 500000
theorem rule_daec50664faf_32 (fen : Nat) :
    check_daec50664faf_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_daec50664faf_32 199999, check_daec50664faf_32 200000, check_daec50664faf_32 500000, check_daec50664faf_32 500001) =
    (false, true, true, false) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文
第五十三条　行政机关及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正，依法依规追究责任：
（一）擅自增加或者变相增加办事事项、办事环节、办事材料、办事时限的；
（二）不履行依法作出的政策承诺或者不履行、不完全履行、迟延履行合同的；
（三）违法实施行政检查、行政处罚、行政强制等行政行为，妨碍市场主体正常生产经营活动的；
（四）其他不履行优化营商环境职责或者损害营商环境情形的。
任一情形 · 「行政机关及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正，依法依规追究责任：」
-/
def check_b9ee649dd88f_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b9ee649dd88f_53 (x1 x2 x3 x4 : Bool) :
    check_b9ee649dd88f_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b9ee649dd88f_53, and_assoc]
example : (check_b9ee649dd88f_53 false false false false, check_b9ee649dd88f_53 false false false true, check_b9ee649dd88f_53 true false false false) =
    (false, true, true) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文
第五十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_b9ee649dd88f_56 := reached 20210301
theorem rule_b9ee649dd88f_56 (d : Nat) (h : check_b9ee649dd88f_56 d) (later : Nat) (le : d ≤ later) :
    check_b9ee649dd88f_56 later := reached_later h le
example : ¬ check_b9ee649dd88f_56 20210228 ∧ check_b9ee649dd88f_56 20210301 := by
  unfold check_b9ee649dd88f_56 reached
  decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第二十条　供热设施建设竣工后，建设单位应当依法组织竣工验收，并于验收合格之日起十五日内将竣工验收资料以及有关部门的验收意见，报城乡建设行政主管部门备案。供热设施未经验收或者验收不合格的，不得交付使用。
城乡建设行政主管部门应当将供热设施竣工验收备案意见告知供热行政主管部门。
日数余量 · 「十五日内」
-/
def check_9ebeece0cf03_20 := remaining .day 15
theorem rule_9ebeece0cf03_20 (used : Nat) :
    (∃ r : Int, check_9ebeece0cf03_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ebeece0cf03_20 .day 14, check_9ebeece0cf03_20 .day 15, check_9ebeece0cf03_20 .day 16, check_9ebeece0cf03_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第四十六条　禁止下列行为：
（一）擅自改装、拆除、移动供热设施；
（二）擅自在规定的供热设施安全防护范围内挖坑、取土、爆破等；
（三）向供热管沟内排放有毒、有害、易燃、易爆、易堵塞管沟物或者雨水、污水等；
（四）擅自将用热设施与供热管网连接；
（五）擅自开启或者关闭供热管道上的公共阀门；
（六）其他损坏供热设施的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_9ebeece0cf03_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9ebeece0cf03_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9ebeece0cf03_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9ebeece0cf03_46, and_assoc]
example : (check_9ebeece0cf03_46 false false false false false false, check_9ebeece0cf03_46 false false false false false true, check_9ebeece0cf03_46 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第四十九条　供热单位接到投诉后，应当按照下列规定处理：
（一）对供热设施漏水的投诉，必须在接到投诉后的一小时内到达现场抢修；
（二）对供热温度等有关供热质量的投诉，在采暖期开始后的十日内，必须在接到投诉后的五小时内到达现场处理；在采暖期的其他时间，必须在接到投诉后的二小时内到达现场处理。
日数余量 · 「十日内」
-/
def check_9ebeece0cf03_49 := remaining .day 10
theorem rule_9ebeece0cf03_49 (used : Nat) :
    (∃ r : Int, check_9ebeece0cf03_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9ebeece0cf03_49 .day 9, check_9ebeece0cf03_49 .day 10, check_9ebeece0cf03_49 .day 11, check_9ebeece0cf03_49 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第五十五条　违反本条例规定，有下列行为之一的，由供热行政主管部门责令改正，处五万元以上五十万元以下罚款，有违法所得的，没收违法所得：
（一）供热单位未按照规定向所在供热范围内具备集中供热条件的用户实施供热的；
（二）供热单位超出供热范围发展用户的；
（三）供热单位不按照规定的供热方式建设热源、实施供热的；
（四）新建住宅开发建设单位未按照规定办理供热手续或者在供热设施保修期内擅自暂停供热的。
任一情形 · 「违反本条例规定，有下列行为之一的，由供热行政主管部门责令改正，处五万元以上五十万元以下罚款，有违法所得的，没收违法所得：」
-/
def check_9ebeece0cf03_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9ebeece0cf03_55 (x1 x2 x3 x4 : Bool) :
    check_9ebeece0cf03_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9ebeece0cf03_55, and_assoc]
example : (check_9ebeece0cf03_55 false false false false, check_9ebeece0cf03_55 false false false true, check_9ebeece0cf03_55 true false false false) =
    (false, true, true) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第五十六条　违反本条例规定，有下列行为之一的，由供热行政主管部门或者城乡建设行政主管部门责令改正，对单位处三万元以上十万元以下罚款；对个人处二千元罚款：
（一）未按照本条例第十五条第二款规定建设供热设施的；
（二）擅自在供热设施安全防护范围内挖坑、取土、爆破等的；
（三）向供热管沟内排放有毒、有害、易燃、易爆、易堵塞管沟物或者雨水、污水等的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_9ebeece0cf03_56 := inBand 3000000 10000000
theorem rule_9ebeece0cf03_56 (fen : Nat) :
    check_9ebeece0cf03_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_9ebeece0cf03_56 2999999, check_9ebeece0cf03_56 3000000, check_9ebeece0cf03_56 10000000, check_9ebeece0cf03_56 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第五十七条　违反本条例第四十六条第四项、第五项规定的，由供热行政主管部门责令改正，对单位处三万元以上五万元以下罚款；对个人处一千元罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_9ebeece0cf03_57 := inBand 3000000 5000000
theorem rule_9ebeece0cf03_57 (fen : Nat) :
    check_9ebeece0cf03_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_9ebeece0cf03_57 2999999, check_9ebeece0cf03_57 3000000, check_9ebeece0cf03_57 5000000, check_9ebeece0cf03_57 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第五十八条　违反本条例规定，供热单位有下列行为之一的，由供热行政主管部门责令改正，处五千元以上一万元以下罚款：
（一）未在采暖期开始前五日进行试供热的；
（二）供热温度不符合规定标准且逾期不改正的；
（三）设备检修、充水试压未按照规定通知用户的；
（四）未按照规定向供热行政主管部门报送有关资料的；
（五）未及时处理用户投诉的。
任一情形 · 「违反本条例规定，供热单位有下列行为之一的，由供热行政主管部门责令改正，处五千元以上一万元以下罚款：」
-/
def check_9ebeece0cf03_58 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9ebeece0cf03_58 (x1 x2 x3 x4 x5 : Bool) :
    check_9ebeece0cf03_58 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9ebeece0cf03_58, and_assoc]
example : (check_9ebeece0cf03_58 false false false false false, check_9ebeece0cf03_58 false false false false true, check_9ebeece0cf03_58 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第三十一条　公安机关交通管理部门应当对道路停车泊位至少每年评估一次，并依据评估结果对道路停车泊位进行调整。
有下列情形之一的，公安机关交通管理部门应当及时撤除道路停车泊位，并向社会公告：
（一）道路交通状况发生变化，道路停车已影响行人、车辆正常通行；
（二）道路周边的公共停车场能够满足停车需求；
（三）道路停车泊位使用率过低；
（四）道路停车泊位处或者泊位影响范围内需要设置公共交通站点；
（五）设置道路停车泊位的路段情况发生变化，不符合法律、法规等规定的设置要求。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当及时撤除道路停车泊位，并向社会公告：」
-/
def check_709e18a77cb9_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_709e18a77cb9_31 (x1 x2 x3 x4 x5 : Bool) :
    check_709e18a77cb9_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_709e18a77cb9_31, and_assoc]
example : (check_709e18a77cb9_31 false false false false false, check_709e18a77cb9_31 false false false false true, check_709e18a77cb9_31 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第六十四条　违反本条例规定，有下列行为之一的，由公安机关交通管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款：
（一）公共停车场、向社会开放的专用停车场的经营者或者管理者，未履行本条例第四十二条第一款第一至四项规定职责的；
（二）道路停车泊位经营者或者管理者违反本条例第四十二条第二款规定的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_709e18a77cb9_64 := inBand 50000 500000
theorem rule_709e18a77cb9_64 (fen : Nat) :
    check_709e18a77cb9_64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_709e18a77cb9_64 49999, check_709e18a77cb9_64 50000, check_709e18a77cb9_64 500000, check_709e18a77cb9_64 500001) =
    (false, true, true, false) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第六十五条　违反本条例规定，提供经营服务的停车场未将停车数据信息接入停车场信息管理服务平台并实时在线传输的，由公安机关交通管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_709e18a77cb9_65 := inBand 200000 1000000
theorem rule_709e18a77cb9_65 (fen : Nat) :
    check_709e18a77cb9_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_709e18a77cb9_65 199999, check_709e18a77cb9_65 200000, check_709e18a77cb9_65 1000000, check_709e18a77cb9_65 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文
第十六条　全民健身场地设施应当符合国家体育设施建设标准、有关质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求。
公共体育场地设施的规划设计和竣工验收，应当征求本级体育行政部门的意见。公共体育场地设施的管理维护责任单位应当自竣工验收合格之日起三十日内，将该场地设施的名称、地址、服务项目、收费标准等内容报所在地的区（市）体育行政部门备案。
日数余量 · 「自竣工验收合格之日起三十日内」
-/
def check_ee8c890a4a03_16 := remaining .day 30
theorem rule_ee8c890a4a03_16 (used : Nat) :
    (∃ r : Int, check_ee8c890a4a03_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ee8c890a4a03_16 .day 29, check_ee8c890a4a03_16 .day 30, check_ee8c890a4a03_16 .day 31, check_ee8c890a4a03_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文
第五十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_ee8c890a4a03_50 := reached 20240101
theorem rule_ee8c890a4a03_50 (d : Nat) (h : check_ee8c890a4a03_50 d) (later : Nat) (le : d ≤ later) :
    check_ee8c890a4a03_50 later := reached_later h le
example : ¬ check_ee8c890a4a03_50 20231231 ∧ check_ee8c890a4a03_50 20240101 := by
  unfold check_ee8c890a4a03_50 reached
  decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十八条　驾驶车辆对公路造成较大损害的,必须立即停车,保护现场,报告公路管理机构接受调查处理;对当场不能处理的,公路管理机构可以责令其将车辆停放到指定地点,开具停放凭证,依法登记保存有关证据,并在七日内作出处理决定。对装有危险品、抢险救灾物品或者鲜活易腐烂物资等不宜停放的车辆,可依法先行登记保存有关证据,
责令其限期到公路管理机构接受处理。
日数余量 · 「七日内」
-/
def check_f40cfcc2e551_38 := remaining .day 7
theorem rule_f40cfcc2e551_38 (used : Nat) :
    (∃ r : Int, check_f40cfcc2e551_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f40cfcc2e551_38 .day 6, check_f40cfcc2e551_38 .day 7, check_f40cfcc2e551_38 .day 8, check_f40cfcc2e551_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文
第十六条　犬只收留所应当对收留的犬只建立信息档案。对佩带犬牌的流浪犬只，应当在三日内通知养犬人认领；无法通知或者未佩带犬牌的，应当依法发布招领公告。
对送交、被没收以及无人认领的犬只，犬只收留所可以为其寻找领养人或者采取适当方式进行处理。
支持相关行业协会、动物保护组织等社会团体和动物诊疗机构参与犬只的收留、领养等救助活动。
日数余量 · 「三日内」
-/
def check_6c7afb5ef876_16 := remaining .day 3
theorem rule_6c7afb5ef876_16 (used : Nat) :
    (∃ r : Int, check_6c7afb5ef876_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6c7afb5ef876_16 .day 2, check_6c7afb5ef876_16 .day 3, check_6c7afb5ef876_16 .day 4, check_6c7afb5ef876_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文
第二十条　违反本条例规定，有下列行为之一的，由公安机关责令改正，处五百元以上二千元以下罚款；拒不改正的，并处没收犬只：
（一）居民饲养烈性犬、居民养犬超过每户限养数量或者单位违反规定饲养护卫犬的；
（二）遗弃、虐待、屠宰犬只或者组织、参与斗犬的。
违反本条例规定，携犬进入第十条第一款第一项规定场所的，由公安机关责令改正；拒不改正的，可以扣押犬只，处二百元以上一千元以下罚款。
违反本条例规定，犬吠影响他人正常生活、放任犬只恐吓他人或者驱使犬只伤害他人的，由公安机关依照治安管理处罚的有关规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6c7afb5ef876_20 := inBand 50000 200000
theorem rule_6c7afb5ef876_20 (fen : Nat) :
    check_6c7afb5ef876_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6c7afb5ef876_20 49999, check_6c7afb5ef876_20 50000, check_6c7afb5ef876_20 200000, check_6c7afb5ef876_20 200001) =
    (false, true, true, false) := by decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文
第二十二条　违反本条例规定，有下列行为之一的，由城管执法部门责令改正；拒不改正的，可以扣押犬只，处二百元以上一千元以下罚款：
（一）携犬出户未佩带犬牌、未为犬只束牵引带或者未即时清除犬粪的；
（二）携犬进入第十条第一款第二项、第三项规定场所的；
（三）占用公共区域养犬的；
（四）自行掩埋或者丢弃犬只尸体的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_6c7afb5ef876_22 := inBand 20000 100000
theorem rule_6c7afb5ef876_22 (fen : Nat) :
    check_6c7afb5ef876_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6c7afb5ef876_22 19999, check_6c7afb5ef876_22 20000, check_6c7afb5ef876_22 100000, check_6c7afb5ef876_22 100001) =
    (false, true, true, false) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第二十七条　投诉事项有下列情形之一的，人力资源和社会保障行政部门不予受理：
（一）不属于劳动保障监察范围的；
（二）经补正材料仍不能明确被投诉用人单位的；
（三）投诉请求事项，已经立案调查处理的；
（四）违法行为超过法定追责期限的；
（五）法律、法规或者规章规定的其他不予受理的情形。
任一情形 · 「投诉事项有下列情形之一的，人力资源和社会保障行政部门不予受理：」
-/
def check_fd76a97fb452_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fd76a97fb452_27 (x1 x2 x3 x4 x5 : Bool) :
    check_fd76a97fb452_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fd76a97fb452_27, and_assoc]
example : (check_fd76a97fb452_27 false false false false false, check_fd76a97fb452_27 false false false false true, check_fd76a97fb452_27 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第三十一条　劳动保障监察案件应当自立案之日起六十个工作日内完成调查；对情况复杂的，经人力资源和社会保障行政部门负责人批准，可以延长三十个工作日。
调查完成，应在十五个工作日内作出责令改正指令、行政处理决定、行政处罚决定或者撤销立案决定。
责令改正指令书、行政处理决定书、行政处罚决定书应当在宣告后当场交付当事人；当事人不在场的，应当在七日内送达。
工作日数余量 · 「自立案之日起六十个工作日内」
-/
def check_fd76a97fb452_31 := remaining .workday 60
theorem rule_fd76a97fb452_31 (used : Nat) :
    (∃ r : Int, check_fd76a97fb452_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_fd76a97fb452_31 .workday 59, check_fd76a97fb452_31 .workday 60, check_fd76a97fb452_31 .workday 61, check_fd76a97fb452_31 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第三十四条　有下列情形之一的，经人力资源和社会保障行政部门负责人批准，可以对用人单位的工资支付表、考勤记录等相关劳动用工资料和记载相关内容的物品等证据先行登记保存，并应当在七日内作出处理决定：
（一）当事人可能对证据采取伪造、变造、毁灭行为的；
（二）当事人采取措施不当可能导致证据灭失的；
（三）不采取证据登记保存措施以后难以取得的；
（四）其他可能导致证据灭失的情形。
日数余量 · 「七日内」
-/
def check_fd76a97fb452_34 := remaining .day 7
theorem rule_fd76a97fb452_34 (used : Nat) :
    (∃ r : Int, check_fd76a97fb452_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fd76a97fb452_34 .day 6, check_fd76a97fb452_34 .day 7, check_fd76a97fb452_34 .day 8, check_fd76a97fb452_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第三十六条　人力资源和社会保障行政部门在劳动保障监察案件立案后，对有下列情形之一的，应当撤销立案，有投诉人的告知投诉人：
（一）违法事实不能成立的；
（二）违法情节轻微，且已改正的；
（三）经调查发现属于不予受理情形的。
任一情形 · 「人力资源和社会保障行政部门在劳动保障监察案件立案后，对有下列情形之一的，应当撤销立案，有投诉人的告知投诉人：」
-/
def check_fd76a97fb452_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fd76a97fb452_36 (x1 x2 x3 : Bool) :
    check_fd76a97fb452_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fd76a97fb452_36, and_assoc]
example : (check_fd76a97fb452_36 false false false, check_fd76a97fb452_36 false false true, check_fd76a97fb452_36 true false false) =
    (false, true, true) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第三十七条　人力资源和社会保障行政部门在劳动保障监察案件立案后，对有下列情形之一的，经人力资源和社会保障行政部门负责人批准可以结案：
（一）已履行劳动保障监察行政处罚决定或者行政处理决定的；
（二）人民法院予以终结执行的；
（三）被调查单位破产、解散、关闭的；
（四）劳动者已与用人单位在工资、经济补偿、赔偿金等涉及个人权益处分方面达成书面协议的；
（五）其他应当结案的情形。
任一情形 · 「人力资源和社会保障行政部门在劳动保障监察案件立案后，对有下列情形之一的，经人力资源和社会保障行政部门负责人批准可以结案：」
-/
def check_fd76a97fb452_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fd76a97fb452_37 (x1 x2 x3 x4 x5 : Bool) :
    check_fd76a97fb452_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fd76a97fb452_37, and_assoc]
example : (check_fd76a97fb452_37 false false false false false, check_fd76a97fb452_37 false false false false true, check_fd76a97fb452_37 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第十六条　城乡建设中发现可能有保护价值而尚未认定为历史建筑和传统风貌建筑的建筑物、构筑物，建设单位应当暂时停止施工，采取临时保护措施，并立即向区（市）保护主管部门报告。
区（市）保护主管部门接到报告后，应当及时会同同级文物主管部门组织专家现场查勘，并于十五个工作日内提出处理意见。确有保护价值的，市、区（市）保护主管部门应当及时启动认定程序；建设单位或者建筑物、构筑物的所有权人、管理人、使用人应当按照要求采取保护措施。
工作日数余量 · 「十五个工作日内」
-/
def check_be1e75f810e4_16 := remaining .workday 15
theorem rule_be1e75f810e4_16 (used : Nat) :
    (∃ r : Int, check_be1e75f810e4_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_be1e75f810e4_16 .workday 14, check_be1e75f810e4_16 .workday 15, check_be1e75f810e4_16 .workday 16, check_be1e75f810e4_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第二十条　禁止任何单位和个人实施下列行为：
（一）损毁历史建筑和传统风貌建筑价值要素；
（二）堆放易燃、易爆和腐蚀性的物品，影响历史建筑和传统风貌建筑安全；
（三）在历史建筑和传统风貌建筑上刻划、涂污；
（四）擅自设置、移动、遮挡、涂改或者损毁历史建筑和传统风貌建筑保护标志；
（五）其他危害或者影响历史建筑和传统风貌建筑安全和风貌的行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_be1e75f810e4_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_be1e75f810e4_20 (x1 x2 x3 x4 x5 : Bool) :
    check_be1e75f810e4_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_be1e75f810e4_20, and_assoc]
example : (check_be1e75f810e4_20 false false false false false, check_be1e75f810e4_20 false false false false true, check_be1e75f810e4_20 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第四十五条　违反本条例规定，有下列危害、影响历史建筑和传统风貌建筑安全和风貌行为的，由市、区（市）保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；造成严重后果的，按照下列规定给予罚款：
（一）未经保护主管部门会同文物主管部门批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；
（二）损毁传统风貌建筑价值要素的，对单位并处二万元以上十万元以下罚款，对个人并处五千元以上五万元以下罚款；
（三）在历史建筑和传统风貌建筑上设置、改建或者增设设施不符合该建筑的具体保护要求的，对单位并处五千元以上五万元以下罚款，对个人并处一千元以上五千元以下罚款。
实施危害、影响历史建筑安全和风貌的行为，逾期未按照保护主管部门的决定恢复原状也不采取其他补救措施的，由市、区（市）保护主管部门依法处理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_be1e75f810e4_45 := inBand 5000000 10000000
theorem rule_be1e75f810e4_45 (fen : Nat) :
    check_be1e75f810e4_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_be1e75f810e4_45 4999999, check_be1e75f810e4_45 5000000, check_be1e75f810e4_45 10000000, check_be1e75f810e4_45 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第四十七条　违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁历史建筑、传统风貌建筑保护标志的，由市、区（市）保护主管部门责令限期改正；逾期不改正的，对单位处二千元以上一万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_be1e75f810e4_47 := inBand 200000 1000000
theorem rule_be1e75f810e4_47 (fen : Nat) :
    check_be1e75f810e4_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_be1e75f810e4_47 199999, check_be1e75f810e4_47 200000, check_be1e75f810e4_47 1000000, check_be1e75f810e4_47 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第四十八条　违反本条例第二十五条规定，未按照保护图则的要求对历史建筑和传统风貌建筑进行维护和修缮的，由市、区（市）保护主管部门责令限期改正；逾期拒不改正致使建筑有损毁危险的，由市、区（市）保护主管部门对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_be1e75f810e4_48 := inBand 5000000 10000000
theorem rule_be1e75f810e4_48 (fen : Nat) :
    check_be1e75f810e4_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_be1e75f810e4_48 4999999, check_be1e75f810e4_48 5000000, check_be1e75f810e4_48 10000000, check_be1e75f810e4_48 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第五十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_be1e75f810e4_53 := reached 20230101
theorem rule_be1e75f810e4_53 (d : Nat) (h : check_be1e75f810e4_53 d) (later : Nat) (le : d ≤ later) :
    check_be1e75f810e4_53 later := reached_later h le
example : ¬ check_be1e75f810e4_53 20221231 ∧ check_be1e75f810e4_53 20230101 := by
  unfold check_be1e75f810e4_53 reached
  decide

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_c76aa3e69189_38 := reached 20250501
theorem rule_c76aa3e69189_38 (d : Nat) (h : check_c76aa3e69189_38 d) (later : Nat) (le : d ≤ later) :
    check_c76aa3e69189_38 later := reached_later h le
example : ¬ check_c76aa3e69189_38 20250430 ∧ check_c76aa3e69189_38 20250501 := by
  unfold check_c76aa3e69189_38 reached
  decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第四十四条　市房屋征收部门应当向社会公布房地产价格评估机构的名录，供当事人选择。
房地产价格评估机构由被征收人、公有房屋承租人协商选定；在征收补偿方案规定的期限内未能协商一致的，由房屋征收部门组织被征收人、公有房屋承租人以投票、抽签等方式选定。
房屋征收部门应当将选定的房地产价格评估机构在征收范围内公告。
房屋征收部门应当与选定的房地产价格评估机构订立评估委托合同。区（市）房屋征收部门应当将评估委托合同在签订后的十五日内报市房屋征收部门备案。
日数余量 · 「十五日内」
-/
def check_a5073362bb07_44 := remaining .day 15
theorem rule_a5073362bb07_44 (used : Nat) :
    (∃ r : Int, check_a5073362bb07_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a5073362bb07_44 .day 14, check_a5073362bb07_44 .day 15, check_a5073362bb07_44 .day 16, check_a5073362bb07_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文
第十七条　地下空间建设项目符合划拨用地条件的，可以采用划拨方式取得地下建设用地使用权。
除划拨外，地下建设用地使用权应当依法通过出让等有偿使用方式取得。有下列情形之一的，地下建设用地使用权出让可以采用协议方式：
（一）地表建设用地使用权人申请开发其建设用地范围内的地下空间；
（二）附着于市政设施、交通设施等公益性项目且不具备独立开发条件的地下建设项目；
（三）其他依法可以协议出让的情形。
任一情形 · 「有下列情形之一的，地下建设用地使用权出让可以采用协议方式：」
-/
def check_6ec6308781b3_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6ec6308781b3_17 (x1 x2 x3 : Bool) :
    check_6ec6308781b3_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6ec6308781b3_17, and_assoc]
example : (check_6ec6308781b3_17 false false false, check_6ec6308781b3_17 false false true, check_6ec6308781b3_17 true false false) =
    (false, true, true) := by decide

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文
第三十六条　违反本条例规定，擅自改动地下空间房屋建筑结构的，由房屋行政主管部门责令限期改正，处五万元以上十万元以下的罚款；擅自改动地下空间其他建（构）筑物结构的，由相关主管部门依法处罚。
前款规定的行政处罚，已实施相对集中行政处罚权的，由综合执法部门处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6ec6308781b3_36 := inBand 5000000 10000000
theorem rule_6ec6308781b3_36 (fen : Nat) :
    check_6ec6308781b3_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ec6308781b3_36 4999999, check_6ec6308781b3_36 5000000, check_6ec6308781b3_36 10000000, check_6ec6308781b3_36 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文
第三十九条　本条例自2020 年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_6ec6308781b3_39 := reached 20200701
theorem rule_6ec6308781b3_39 (d : Nat) (h : check_6ec6308781b3_39 d) (later : Nat) (le : d ≤ later) :
    check_6ec6308781b3_39 later := reached_later h le
example : ¬ check_6ec6308781b3_39 20200630 ∧ check_6ec6308781b3_39 20200701 := by
  unfold check_6ec6308781b3_39 reached
  decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第十六条　 民政部门应当在地名命名、更名批准后十日内通知有关部门，并在二十日内将命名或更名的地名向社会公布。
日数余量 · 「二十日内」
-/
def check_757790bf5f3e_16 := remaining .day 20
theorem rule_757790bf5f3e_16 (used : Nat) :
    (∃ r : Int, check_757790bf5f3e_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_757790bf5f3e_16 .day 19, check_757790bf5f3e_16 .day 20, check_757790bf5f3e_16 .day 21, check_757790bf5f3e_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第十七条　需撤销的地名，按照地名命名和更名的程序，由原批准机关予以撤销，并在三十日内向社会公布。
日数余量 · 「三十日内」
-/
def check_757790bf5f3e_17 := remaining .day 30
theorem rule_757790bf5f3e_17 (used : Nat) :
    (∃ r : Int, check_757790bf5f3e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_757790bf5f3e_17 .day 29, check_757790bf5f3e_17 .day 30, check_757790bf5f3e_17 .day 31, check_757790bf5f3e_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第二十五条　违反本条例规定，擅自对地名命名、更名的，由民政部门责令改正，并可处以一千元以上、五千元以下罚款。
罚款区间 · 「一千元以上、五千元以下罚款」
-/
def check_757790bf5f3e_25 := inBand 100000 500000
theorem rule_757790bf5f3e_25 (fen : Nat) :
    check_757790bf5f3e_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_757790bf5f3e_25 99999, check_757790bf5f3e_25 100000, check_757790bf5f3e_25 500000, check_757790bf5f3e_25 500001) =
    (false, true, true, false) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第三十一条　村庄规划区内的建设工程，建设单位或者个人应当依法取得乡村建设规划许可证。未取得乡村建设规划许可证的，土地主管部门不得办理用地审批手续。
在村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的，应当向镇人民政府提出申请。镇人民政府应当根据村庄规划，对建设工程的性质、规模提出审查意见，报县级市城乡规划主管部门核发乡村建设规划许可证。
村民新建、改建住宅的，应当向村民委员会提出建房申请，由村民委员会组织进行公示，并将公示意见与建房申请一并报镇人民政府审查。镇人民政府应当自受理之日起二十日内进行审查，符合建房条件的，报县级市城乡规划主管部门核发乡村建设规划许可证。村民住宅进行恢复性建设的，按照前列规定公示、审查后，由镇人民政府核发乡村建设规划许可证。
自乡村建设规划许可证核发之日起二年内，建设项目未取得建设用地批准手续且乡村建设规划许可证未被批准延期的，乡村建设规划许可证失效。
日数余量 · 「自受理之日起二十日内」
-/
def check_01de1bcc0d36_31 := remaining .day 20
theorem rule_01de1bcc0d36_31 (used : Nat) :
    (∃ r : Int, check_01de1bcc0d36_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_01de1bcc0d36_31 .day 19, check_01de1bcc0d36_31 .day 20, check_01de1bcc0d36_31 .day 21, check_01de1bcc0d36_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第六十五条　城乡规划主管部门应当自建设工程规划许可证、临时建设工程规划许可证核发之日起三日内，将许可证件复印件以及核准的相关施工图纸抄送城管执法部门。
城管执法部门对建筑物使用性质是否被改变不能直接确认时，应当书面征询城乡规划主管部门意见，城乡规划主管部门应当依据原许可资料对建筑物使用性质是否被改变予以确认。
日数余量 · 「自建设工程规划许可证、临时建设工程规划许可证核发之日起三日内」
-/
def check_01de1bcc0d36_65 := remaining .day 3
theorem rule_01de1bcc0d36_65 (used : Nat) :
    (∃ r : Int, check_01de1bcc0d36_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_01de1bcc0d36_65 .day 2, check_01de1bcc0d36_65 .day 3, check_01de1bcc0d36_65 .day 4, check_01de1bcc0d36_65 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第六十八条　城乡规划主管部门应当在政府网站上建立统一的信息公开平台，除依法不得公开的内容外，将以下城乡规划信息，自形成或者批准之日起二十日内向社会公开：
（一）经依法批准的城乡规划；
（二）经依法批准修改的城乡规划；
（三）规划许可的条件、程序和作出的许可决定；
（四）城乡规划实施的监督检查情况以及处理结果；
（五）其他依照法律、法规和国家有关规定应当主动公开的信息。
城乡规划主管部门应当设立规划展示固定场所，并配备方便查询的设施、设备。
日数余量 · 「自形成或者批准之日起二十日内」
-/
def check_01de1bcc0d36_68 := remaining .day 20
theorem rule_01de1bcc0d36_68 (used : Nat) :
    (∃ r : Int, check_01de1bcc0d36_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_01de1bcc0d36_68 .day 19, check_01de1bcc0d36_68 .day 20, check_01de1bcc0d36_68 .day 21, check_01de1bcc0d36_68 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第七十六条　建设单位或者个人违反本条例有关规定，由城乡规划主管部门按照以下规定处罚：
（一）违反本条例第三十三条第二款规定，未经验线或者验线不合格擅自开工建设的，责令停止建设，限期改正，按违法建筑面积处每平方米一百元以上二百元以下罚款；
（二）违反本条例第三十五条第一款规定，未按照批准的功能使用临时建筑或者转让、租赁临时建筑的，责令停止违法行为，限期改正，按建筑面积处每平方米一百元以上五百元以下罚款；
（三）违反本条例第四十条规定，未在建设工程施工现场的显著位置设置建设工程规划公示牌的，责令限期改正，处一千元以上五千元以下罚款；
（四）违反本条例第四十四条第一款规定，未经规划验收将建设工程投入使用的，责令停止违法行为，限期改正，处十万元以上二十万元以下罚款；
（五）违反本条例第四十四条第二款规定，管线、地下工程复土前未进行竣工测量的，责令停止违法行为，限期改正，处五万元以上十万元以下罚款；
（六）违反本条例第四十五条第一款规定，擅自改变建筑物使用性质的,责令限期改正，按建筑面积处每平方米一百元以上五百元以下罚款；逾期不改正的，每逾期一日，按罚款额的百分之三加处罚款；
（七）违反本条例第四十六条第一款规定，擅自拆除建筑物、构筑物和其他设施的,责令停止违法行为，按已拆除建筑面积处每平方米五十元以上二百元以下罚款；不能计算面积的，处建设工程造价百分之十以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01de1bcc0d36_76 := inBand 10000 20000
theorem rule_01de1bcc0d36_76 (fen : Nat) :
    check_01de1bcc0d36_76 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01de1bcc0d36_76 9999, check_01de1bcc0d36_76 10000, check_01de1bcc0d36_76 20000, check_01de1bcc0d36_76 20001) =
    (false, true, true, false) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第七十八条　建设单位或者个人违反本条例规定，有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期拆除、恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，委托代为恢复原状或者采取其他补救措施所需费用由当事人承担；有违法所得的，没收违法所得，并处以下罚款：
（一）在历史建筑及其附属设施上设置广告、牌匾、安装动力设备，或者实施其他危害、损毁历史建筑和影响历史建筑风貌的行为的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款；
（二）未按照批准的方案对历史建筑进行维护、修缮的，处五万元以上十万元以下罚款；
（三）未经批准改建历史建筑及其附属设施的，处十万元以上二十万元以下罚款；
（四）未经批准在历史城区、历史文化街区内进行建设的，处五十万元以上一百万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01de1bcc0d36_78 := inBand 1000000 5000000
theorem rule_01de1bcc0d36_78 (fen : Nat) :
    check_01de1bcc0d36_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01de1bcc0d36_78 999999, check_01de1bcc0d36_78 1000000, check_01de1bcc0d36_78 5000000, check_01de1bcc0d36_78 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第十三条　城市公共供水设施和二次供水设施建设工程的设计方案及其变更,应当征求供水企业的意见。供水企业应当在十日内就与设计方案有关的技术问题出具书面意见。
日数余量 · 「十日内」
-/
def check_4b925ffb6665_13 := remaining .day 10
theorem rule_4b925ffb6665_13 (used : Nat) :
    (∃ r : Int, check_4b925ffb6665_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b925ffb6665_13 .day 9, check_4b925ffb6665_13 .day 10, check_4b925ffb6665_13 .day 11, check_4b925ffb6665_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第十五条　城市公共供水设施、二次供水设施和再生水利用设施建设竣工后,建设单位应当依法组织竣工验收,并于验收合格后十五日内将有关供水设施竣工验收资料报城市供水行政主管部门备案。未经验收或者验收不合格的,不得交付使用。
城市公共供水设施和二次供水设施建设竣工后,建设单位应当通知供水企业就其是否具备供水条件进行查验。
日数余量 · 「十五日内」
-/
def check_4b925ffb6665_15 := remaining .day 15
theorem rule_4b925ffb6665_15 (used : Nat) :
    (∃ r : Int, check_4b925ffb6665_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b925ffb6665_15 .day 14, check_4b925ffb6665_15 .day 15, check_4b925ffb6665_15 .day 16, check_4b925ffb6665_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第二十条　用户需要供水企业供水、增加供水量的,应当向供水企业提出申请。供水企业应当自受理之日起十日内作出答复。
用户需要变更用水性质、用户名称或者终止、恢复供水的,应当到供水企业办理有关手续。供水企业应当自受理之日起五日内办理完毕。
禁止盗用和擅自转供城市公共供水。用户不得擅自改变用水性质。
日数余量 · 「自受理之日起十日内」
-/
def check_4b925ffb6665_20 := remaining .day 10
theorem rule_4b925ffb6665_20 (used : Nat) :
    (∃ r : Int, check_4b925ffb6665_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b925ffb6665_20 .day 9, check_4b925ffb6665_20 .day 10, check_4b925ffb6665_20 .day 11, check_4b925ffb6665_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第二十七条　用户应当按照实际用水量和规定的时间交纳水费。未按期交纳水费的,供水企业可以向用户发出水费催交通知。用户对水费有异议的,可以自接到水费催交通知之日起七日内向供水企业提出,供水企业应当进行核实并在七日内答复用户。供水企业不答复的,用户可以拒绝交纳水费;用户对答复不满意的,可以向城市供水行政主管部门或者其他有关部门投诉。
日数余量 · 「自接到水费催交通知之日起七日内」
-/
def check_4b925ffb6665_27 := remaining .day 7
theorem rule_4b925ffb6665_27 (used : Nat) :
    (∃ r : Int, check_4b925ffb6665_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4b925ffb6665_27 .day 6, check_4b925ffb6665_27 .day 7, check_4b925ffb6665_27 .day 8, check_4b925ffb6665_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第四十六条　未取得城市供水特许经营权从事城市供水经营的,由市城市供水行政主管部门责令停止违法行为,并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4b925ffb6665_46 := inBand 5000000 10000000
theorem rule_4b925ffb6665_46 (fen : Nat) :
    check_4b925ffb6665_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4b925ffb6665_46 4999999, check_4b925ffb6665_46 5000000, check_4b925ffb6665_46 10000000, check_4b925ffb6665_46 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第四十七条　有下列行为之一的,由城市供水行政主管部门责令停止违法行为或者限期改正,并处以一万元以上五万元以下的罚款:
(一)擅自改建、拆除、迁移城市公共供水设施的;
(二)供水企业超越特许经营权范围从事城市供水经营的;
(三)供水企业擅自停业、歇业的;
(四)供水水质、水压不符合规定标准的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4b925ffb6665_47 := inBand 1000000 5000000
theorem rule_4b925ffb6665_47 (fen : Nat) :
    check_4b925ffb6665_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4b925ffb6665_47 999999, check_4b925ffb6665_47 1000000, check_4b925ffb6665_47 5000000, check_4b925ffb6665_47 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第四十八条　有下列行为之一的,由市供水管理机构或者区(市)城市供水行政主管部门责令限期改正,并按照以下规定处罚:
(一)建设工程未按照规定建设再生水利用设施即交付使用的,处以一万元以上五万元以下的罚款;
(二)建设单位未组织供水工程竣工验收或者验收不合格即交付使用的,处以供水工程合同价款百分之二以上百分之四以下的罚款;
(三)擅自转供城市公共供水的,没收其非法所得,并处五千元以上二万元以下的罚款;
(四)擅自改变用水性质的,处以一千元以上五千元以下的罚款;
(五)供水企业擅自停止供水的,处以五千元以上三万元以下的罚款;
(六)违反本条例第三十五条规定,在城市公共供水设施安全保护区或者保护范围内进行危害供水设施安全活动的,处以一万元以上五万元以下的罚款;情节严重的,处以五万元以上十万元以下的罚款;
(七)违反本条例第三十七条规定,造成城市供水管网及其附属设施损坏的,处以一万元以上五万元以下的罚款;
(八)二次供水设施的管理单位违反本条例第四十二条规定的,处以一千元以上五千元以下的罚款;情节严重的,处以五千元以上二万元以下的罚款;
(九)违反本条例第三十八条、第四十五条规定的,处以五千元以上五万元以下的罚款。
以上行为给供水企业或者用户造成损失的,应当依法给予赔偿。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_4b925ffb6665_48 := inBand 500000 3000000
theorem rule_4b925ffb6665_48 (fen : Nat) :
    check_4b925ffb6665_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4b925ffb6665_48 499999, check_4b925ffb6665_48 500000, check_4b925ffb6665_48 3000000, check_4b925ffb6665_48 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第十六条　取得城市公共汽车客运线路经营权的客运经营者,由市道路运输管理机构或者县级市城市公共汽车客运管理部门发给城市公共汽车客运线路经营权证书,并签订城市公共汽车客运线路经营合同。
城市公共汽车客运线路经营合同应当载明下列事项:
（一）营运线路、站点、首末车时间、发车间隔、车型及车辆数量、运价标准;
（二）线路经营权期限及使用费;
（三）各项营运服务指标;
（四）主管部门应当履行的职责;
（五）合同的变更和终止;
（六）违约责任;
（七）双方约定的其他事项。
本条例施行前已获准从事城市公共汽车客运线路经营但没有办理线路经营权手续的客运经营者,应当在本条例施行后六十日内到市道路运输管理机构或者县级市城市公共汽车客运管理部门办理城市公共汽车客运线路经营权手续。
日数余量 · 「六十日内」
-/
def check_aad1d9883f2f_16 := remaining .day 60
theorem rule_aad1d9883f2f_16 (used : Nat) :
    (∃ r : Int, check_aad1d9883f2f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_aad1d9883f2f_16 .day 59, check_aad1d9883f2f_16 .day 60, check_aad1d9883f2f_16 .day 61, check_aad1d9883f2f_16 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第十七条　以招标等公平竞争的方式取得的城市公共汽车客运线路经营权拟转让的,客运经营者应当提前三个月向市道路运输管理机构或者县级市城市公共汽车客运管理部门提出申请。受理申请的部门应当自受理之日起二十日内作出是否准予转让的决定,并书面告知申请人;对受让方具备本条例第十四条规定的条件的,应当准予转让。对准予转让的,转让方和受让方应当到市道路运输管理机构或者县级市城市公共汽车客运管理部门办理城市公共汽车客运线路经营权变更手续。
非以招标等公平竞争的方式取得的城市公共汽车客运线路经营权不得转让。
日数余量 · 「自受理之日起二十日内」
-/
def check_aad1d9883f2f_17 := remaining .day 20
theorem rule_aad1d9883f2f_17 (used : Nat) :
    (∃ r : Int, check_aad1d9883f2f_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_aad1d9883f2f_17 .day 19, check_aad1d9883f2f_17 .day 20, check_aad1d9883f2f_17 .day 21, check_aad1d9883f2f_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第十九条　客运经营者变更名称、地址、法定代表人等城市公共汽车客运线路经营权证书载明事项的,应当在办理工商变更登记后三十日内到市道路运输管理机构或者县级市城市公共汽车客运管理部门办理变更手续。
日数余量 · 「三十日内」
-/
def check_aad1d9883f2f_19 := remaining .day 30
theorem rule_aad1d9883f2f_19 (used : Nat) :
    (∃ r : Int, check_aad1d9883f2f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aad1d9883f2f_19 .day 29, check_aad1d9883f2f_19 .day 30, check_aad1d9883f2f_19 .day 31, check_aad1d9883f2f_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第三十九条　未取得城市公共汽车客运线路经营权即从事经营的,由市道路运输管理机构或者县级市城市公共汽车客运管理部门责令其驶至指定地点接受处理,没收非法所得,并处以二万元以上八万元以下罚款。
罚款区间 · 「二万元以上八万元以下罚款」
-/
def check_aad1d9883f2f_39 := inBand 2000000 8000000
theorem rule_aad1d9883f2f_39 (fen : Nat) :
    check_aad1d9883f2f_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_aad1d9883f2f_39 1999999, check_aad1d9883f2f_39 2000000, check_aad1d9883f2f_39 8000000, check_aad1d9883f2f_39 8000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第四十条　客运经营者违反本条例规定有下列行为之一的,由市道路运输管理机构或者县级市城市公共汽车客运管理部门按照以下规定给予处罚:
（一）擅自转让线路经营权的,责令限期改正,处以五千元以上一万元以下罚款;逾期不改正的,吊销其线路经营权证。
（二）出租线路经营权或者以承包、挂靠等方式经营的,责令限期改正,处以五千元以上一万元以下罚款;逾期不改正的,吊销其线路经营权证。
（三）擅自停运或者终止经营的,责令限期改正,处以一万元以上三万元以下罚款。
（四）未按照规定的营运线路、站点、时间、车型及车辆数量组织营运的,责令限期改正,处以一千元以上五千元以下罚款。
（五）未在车辆规定位置放置营运标识的,给予警告,可以并处二百元罚款。
（六）未在营运车辆或者站牌上注明营运信息的,责令限期改正;逾期不改正的,处以一千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_aad1d9883f2f_40 := inBand 1000000 3000000
theorem rule_aad1d9883f2f_40 (fen : Nat) :
    check_aad1d9883f2f_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_aad1d9883f2f_40 999999, check_aad1d9883f2f_40 1000000, check_aad1d9883f2f_40 3000000, check_aad1d9883f2f_40 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文
第三十一条　禁止下列行为：
（一）擅自占压地下管线及其养护管理通道进行建设活动；
（二）损坏和擅自占用、迁移地下管线；
（三）涂改、损坏、覆盖和擅自移动、拆除地下管线设施的安全警示标志；
（四）在地下管线保护范围内排放腐蚀性液体、气体，堆放易燃、易爆、有腐蚀性的物质，种植深根性植物；
（五）擅自接驳地下管线；
（六）其他危及地下管线安全、妨碍地下管线正常运行的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_73108cbece54_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_73108cbece54_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_73108cbece54_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_73108cbece54_31, and_assoc]
example : (check_73108cbece54_31 false false false false false false, check_73108cbece54_31 false false false false false true, check_73108cbece54_31 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文
第五十条　地下管线管理维护单位违反本条例第二十七条规定的，由城乡建设行政主管部门或者行业主管部门责令限期改正，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_73108cbece54_50 := inBand 1000000 5000000
theorem rule_73108cbece54_50 (fen : Nat) :
    check_73108cbece54_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_73108cbece54_50 999999, check_73108cbece54_50 1000000, check_73108cbece54_50 5000000, check_73108cbece54_50 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文
第五十一条　违反本条例第三十一条规定，有危及地下管线安全或者妨碍地下管线正常运行行为的，由有关主管部门责令限期改正；逾期不改正或者造成严重后果的，对单位处二万元以上十万元以下罚款，对个人处一千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。法律、法规另有规定的，从其规定。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_73108cbece54_51 := inBand 2000000 10000000
theorem rule_73108cbece54_51 (fen : Nat) :
    check_73108cbece54_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_73108cbece54_51 1999999, check_73108cbece54_51 2000000, check_73108cbece54_51 10000000, check_73108cbece54_51 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文
第五十二条　地下管线管理维护单位违反本条例第三十七条第二款规定，未按照要求向城建档案管理机构报送变化信息，或者未移交相关资料的，由城乡建设行政主管部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_73108cbece54_52 := inBand 500000 1000000
theorem rule_73108cbece54_52 (fen : Nat) :
    check_73108cbece54_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_73108cbece54_52 499999, check_73108cbece54_52 500000, check_73108cbece54_52 1000000, check_73108cbece54_52 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第六条　新设立的房地产开发企业，应当向市城乡建设行政主管部门申请暂定资质，并提交以下材料：
（一）营业执照；
（二）企业章程；
（三）法定代表人的身份证明；
（四）专业技术人员的资格证书和劳动关系证明；
（五）法律、法规规定的其他材料。
市城乡建设行政主管部门应当自受理申请之日起七日内，向符合条件的房地产开发企业核发暂定资质证书。
日数余量 · 「自受理申请之日起七日内」
-/
def check_3758a3a7b6e2_6 := remaining .day 7
theorem rule_3758a3a7b6e2_6 (used : Nat) :
    (∃ r : Int, check_3758a3a7b6e2_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_3758a3a7b6e2_6 .day 6, check_3758a3a7b6e2_6 .day 7, check_3758a3a7b6e2_6 .day 8, check_3758a3a7b6e2_6 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第八条　房地产开发企业变更企业名称、住所、法定代表人的，应当在变更后二十日内向市城乡建设行政主管部门办理变更手续。
房地产开发企业变更主要工程技术、财务、统计等业务负责人的，应当将新任人员的资格证书和劳动关系证明报送市房地产开发管理机构。
日数余量 · 「二十日内」
-/
def check_3758a3a7b6e2_8 := remaining .day 20
theorem rule_3758a3a7b6e2_8 (used : Nat) :
    (∃ r : Int, check_3758a3a7b6e2_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3758a3a7b6e2_8 .day 19, check_3758a3a7b6e2_8 .day 20, check_3758a3a7b6e2_8 .day 21, check_3758a3a7b6e2_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第十九条　房地产开发企业应当自取得国有土地使用权之日起十日内，到城乡建设行政主管部门领取房地产开发经营权证明和项目管理手册。
房地产开发企业应当将开发建设方案实施以及调整、项目审查批准手续等开发经营过程中的主要事项如实记载于房地产开发项目管理手册，并定期报送项目所在地的城乡建设行政主管部门，作为城乡建设行政主管部门实施项目过程监管的依据。
日数余量 · 「自取得国有土地使用权之日起十日内」
-/
def check_3758a3a7b6e2_19 := remaining .day 10
theorem rule_3758a3a7b6e2_19 (used : Nat) :
    (∃ r : Int, check_3758a3a7b6e2_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3758a3a7b6e2_19 .day 9, check_3758a3a7b6e2_19 .day 10, check_3758a3a7b6e2_19 .day 11, check_3758a3a7b6e2_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十三条　房地产开发企业违反本条例第八条第一款、第二款规定的，分别由市城乡建设行政主管部门、市房地产开发管理机构责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3758a3a7b6e2_33 := inBand 500000 1000000
theorem rule_3758a3a7b6e2_33 (fen : Nat) :
    check_3758a3a7b6e2_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3758a3a7b6e2_33 499999, check_3758a3a7b6e2_33 500000, check_3758a3a7b6e2_33 1000000, check_3758a3a7b6e2_33 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十四条　房地产开发企业违反本条例规定，有下列行为之一的，由城乡建设行政主管部门责令限期改正；逾期不改正的，按照以下规定处以罚款：
（一）未按照要求报送统计资料的，处五千元以上一万元以下罚款；
（二）未按照要求制定开发建设方案的，处十万元以上三十万元以下罚款；
（三）未按照要求将开发项目各项验收合格和投入使用的证明材料进行公示的，处十万元以上三十万元以下罚款；
（四）未按照规定提供商品住宅使用手册的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3758a3a7b6e2_34 := inBand 500000 1000000
theorem rule_3758a3a7b6e2_34 (fen : Nat) :
    check_3758a3a7b6e2_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3758a3a7b6e2_34 499999, check_3758a3a7b6e2_34 500000, check_3758a3a7b6e2_34 1000000, check_3758a3a7b6e2_34 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十五条　违反本条例第二十五条第一款规定，将房地产开发项目配套公共服务设施改作他用的,由规划主管部门责令限期改正，处十万元以上五十万元以下罚款。
房地产开发企业违反本条例第二十五条第三款规定，拒不办理相关设施产权移交手续的，由城乡建设行政主管部门责令限期办理，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_3758a3a7b6e2_35 := inBand 10000000 50000000
theorem rule_3758a3a7b6e2_35 (fen : Nat) :
    check_3758a3a7b6e2_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3758a3a7b6e2_35 9999999, check_3758a3a7b6e2_35 10000000, check_3758a3a7b6e2_35 50000000, check_3758a3a7b6e2_35 50000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十六条　房地产开发企业违反本条例第二十八条规定，拒不办理预售资金监管的，由房屋行政主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_3758a3a7b6e2_36 := inBand 10000000 30000000
theorem rule_3758a3a7b6e2_36 (fen : Nat) :
    check_3758a3a7b6e2_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_3758a3a7b6e2_36 9999999, check_3758a3a7b6e2_36 10000000, check_3758a3a7b6e2_36 30000000, check_3758a3a7b6e2_36 30000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十七条　房地产开发企业违反本条例第二十九条第一款规定，未按照要求在商品房销售场所明示或者公示相关文件和材料的，由房屋行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3758a3a7b6e2_37 := inBand 1000000 5000000
theorem rule_3758a3a7b6e2_37 (fen : Nat) :
    check_3758a3a7b6e2_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3758a3a7b6e2_37 999999, check_3758a3a7b6e2_37 1000000, check_3758a3a7b6e2_37 5000000, check_3758a3a7b6e2_37 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文
第二十九条　有关行政管理部门应当为综合行政执法部门开展行政执法活动提供专业技术、信息数据、业务培训等支持保障。
对城市管理综合行政执法过程中涉及的专业问题需要有关行政管理部门提供意见的，综合行政执法部门可以向有关行政管理部门书面征询，并提供案件有关材料。有关行政管理部门应当在七个工作日内以书面形式提供明确意见。特殊情况涉及专业问题难以认定的，综合行政执法部门应当与有关行政管理部门进行会商，研究确定相关处理意见。
工作日数余量 · 「七个工作日内」
-/
def check_606dcbaa7d03_29 := remaining .workday 7
theorem rule_606dcbaa7d03_29 (used : Nat) :
    (∃ r : Int, check_606dcbaa7d03_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_606dcbaa7d03_29 .workday 6, check_606dcbaa7d03_29 .workday 7, check_606dcbaa7d03_29 .workday 8, check_606dcbaa7d03_29 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文
第三十一条　综合行政执法部门、有关行政管理部门在执法中发现应当由对方处理的违法行为的，应当在三个工作日内将案件移送处理，涉案物品应当一并移送；受移送部门无正当理由，不得拒绝接受移送的案件和相关物品，并应当在作出处理决定后，及时通报移送部门。
工作日数余量 · 「三个工作日内」
-/
def check_606dcbaa7d03_31 := remaining .workday 3
theorem rule_606dcbaa7d03_31 (used : Nat) :
    (∃ r : Int, check_606dcbaa7d03_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_606dcbaa7d03_31 .workday 2, check_606dcbaa7d03_31 .workday 3, check_606dcbaa7d03_31 .workday 4, check_606dcbaa7d03_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第十九条　 公园绿地、防护绿地、风景林地、城市绿化隔离带等绿化工程的设计方案，应当报送城市园林绿化行政主管部门备案。城市园林绿化行政主管部门应当在七个工作日内对备案内容进行核实，发现绿地布局、植物配置等不符合有关标准要求的，书面告知报送设计方案的单位或者个人进行整改。
工作日数余量 · 「七个工作日内」
-/
def check_12abdb80a507_19 := remaining .workday 7
theorem rule_12abdb80a507_19 (used : Nat) :
    (∃ r : Int, check_12abdb80a507_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_12abdb80a507_19 .workday 6, check_12abdb80a507_19 .workday 7, check_12abdb80a507_19 .workday 8, check_12abdb80a507_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第三十条　  任何单位和个人不得擅自迁移、砍伐树木。
因下列情形需要迁移树木的，应当向城市园林绿化行政主管部门提出申请：
（一）城市建设需要；
（二）严重影响居民采光、通风；
（三）存在安全隐患，可能造成人身伤害或者财产损失。
经批准迁移树木的，应当移植于城市园林绿化行政主管部门确认的城市绿地，并在迁移树木旁设置标志。树木迁移后一年内未成活的，申请人应当补植相应的树木或者按照规定缴纳树木补偿费。
对应予迁移而确无迁移价值的树木，可以向城市园林绿化行政主管部门申请砍伐。经批准砍伐树木的，申请人应当按照规定缴纳树木补偿费。
因抢险救灾需要，有关部门或者单位可以先行修剪、迁移或者砍伐树木，但应当在险情排除后五日内到城市园林绿化行政主管部门补办相关手续。
日数余量 · 「五日内」
-/
def check_12abdb80a507_30 := remaining .day 5
theorem rule_12abdb80a507_30 (used : Nat) :
    (∃ r : Int, check_12abdb80a507_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_12abdb80a507_30 .day 4, check_12abdb80a507_30 .day 5, check_12abdb80a507_30 .day 6, check_12abdb80a507_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十三条　 
城市园林绿化行政主管部门应当建立城市绿化管理信息公开平台，除依法不得公开的内容外，将下列信息自形成或者批准之日起二十日内向社会公开：
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序以及依法作出的行政许可决定；
（四）城市绿化监督检查的情况以及处理结果；
（五）其他依照法律、法规和国家有关规定应当主动公开的信息。
城管执法部门实施城市绿化监督检查的情况和对城市绿化违法行为的处理结果，应当依法公开。
日数余量 · 「自形成或者批准之日起二十日内」
-/
def check_12abdb80a507_43 := remaining .day 20
theorem rule_12abdb80a507_43 (used : Nat) :
    (∃ r : Int, check_12abdb80a507_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_12abdb80a507_43 .day 19, check_12abdb80a507_43 .day 20, check_12abdb80a507_43 .day 21, check_12abdb80a507_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十五条　 
违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，按照面积处每平方米五百元以上二千元以下罚款：
（一）违反本条例第二十条规定，未按照批准的设计方案进行绿化工程建设或者主体工程竣工后未在第一个绿化季节内完成绿化工程的；
（二）违反本条例第二十五条规定，擅自占用城市绿地、超过期限和范围占用城市绿地或者占用期满后未按照要求恢复城市绿地的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，按照面积处每平方米五百元以上二千元以下罚款：」
-/
def check_12abdb80a507_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_12abdb80a507_45 (x1 x2 : Bool) :
    check_12abdb80a507_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_12abdb80a507_45]
example : (check_12abdb80a507_45 false false, check_12abdb80a507_45 false true, check_12abdb80a507_45 true false) =
    (false, true, true) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十六条　 
违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，处一千元以上五千元以下罚款：
（一）违反本条例第二十一条第一款规定，项目开工前未办理绿化工程质量监督手续的；
（二）违反本条例第二十一条第二款规定，项目完工后未通知城市园林绿化行政主管部门查验或者竣工验收合格后未将绿化工程的竣工验收资料报城市园林绿化行政主管部门的；
（三）违反本条例第二十七条第二款规定，养护责任单位未按照绿化养护技术标准进行养护或者未按照规定清理树木并补植更新的；
（四）违反本条例第二十八条规定，养护责任单位未按照有关技术规范或者要求修剪树木的；
（五）违反本条例第三十二条规定，施工单位未按照规定在现场设置告示牌的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，处一千元以上五千元以下罚款：」
-/
def check_12abdb80a507_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12abdb80a507_46 (x1 x2 x3 x4 x5 : Bool) :
    check_12abdb80a507_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12abdb80a507_46, and_assoc]
example : (check_12abdb80a507_46 false false false false false, check_12abdb80a507_46 false false false false true, check_12abdb80a507_46 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十七条　 
违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，处二千元以上一万元以下的罚款：
（一）违反本条例第二十二条规定，未按照要求进行简易绿化的；
（二）违反本条例第二十六条规定，养护责任单位未尽到养护责任造成绿地损失的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令限期改正，处二千元以上一万元以下的罚款：」
-/
def check_12abdb80a507_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_12abdb80a507_47 (x1 x2 : Bool) :
    check_12abdb80a507_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_12abdb80a507_47]
example : (check_12abdb80a507_47 false false, check_12abdb80a507_47 false true, check_12abdb80a507_47 true false) =
    (false, true, true) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十九条　 
违反本条例第三十四条规定，由城市园林绿化行政主管部门责令停止侵害、限期改正、赔偿损失，按照以下规定给予罚款：
（一）有第一项规定行为之一的，处一千元以上五千元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（二）有第二项至第七项以及第九项规定行为之一的，处二百元以上一千元以下罚款；情节严重的，处二千元以上一万元以下罚款；
（三）有第八项规定行为之一的，按其造价二倍处以罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_12abdb80a507_49 := inBand 100000 500000
theorem rule_12abdb80a507_49 (fen : Nat) :
    check_12abdb80a507_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_12abdb80a507_49 99999, check_12abdb80a507_49 100000, check_12abdb80a507_49 500000, check_12abdb80a507_49 500001) =
    (false, true, true, false) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第五十三条　违反本条例第二十二条第一项规定的，由海洋与渔业部门、国土资源部门按照各自职责，责令恢复原状或者采取补救措施，处每平方米五千元罚款。
违反本条例第二十二条第二项规定的，由海洋与渔业部门、国土资源部门按照各自职责，责令改正、恢复原状，没收违法所得，并处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_f8e0212388ad_53 := inBand 10000000 20000000
theorem rule_f8e0212388ad_53 (fen : Nat) :
    check_f8e0212388ad_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f8e0212388ad_53 9999999, check_f8e0212388ad_53 10000000, check_f8e0212388ad_53 20000000, check_f8e0212388ad_53 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第五十六条　违反本条例规定，有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期拆除、恢复原状或者采取其他补救措施，没收违法所得，并处以下罚款：
（一）在城市风貌保护项目的保护范围内违法进行建设的，处五十万元以上一百万元以下罚款；
（二）擅自打通、封堵特色院落的，处十万元以上二十万元以下罚款；
（三）违法更换、拆除历史环境要素的，处一万元以上十万元以下罚款；
（四）未按照本条例第四十八条第三款规定修复、修缮人文风貌的，处五万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期拆除、恢复原状或者采取其他补救措施，没收违法所得，并处以下罚款：」
-/
def check_f8e0212388ad_56 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8e0212388ad_56 (x1 x2 x3 x4 : Bool) :
    check_f8e0212388ad_56 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8e0212388ad_56, and_assoc]
example : (check_f8e0212388ad_56 false false false false, check_f8e0212388ad_56 false false false true, check_f8e0212388ad_56 true false false false) =
    (false, true, true) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第五十七条　违反本条例第四十九条规定，擅自设置、移动、涂改或者损毁保护标志的，由城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f8e0212388ad_57 := inBand 1000000 5000000
theorem rule_f8e0212388ad_57 (fen : Nat) :
    check_f8e0212388ad_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8e0212388ad_57 999999, check_f8e0212388ad_57 1000000, check_f8e0212388ad_57 5000000, check_f8e0212388ad_57 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第十九条　排放的污水有下列情形之一的，排水单位和个人应当按照要求进行预处理，处理达标后方可排入排水设施：
（一）医疗卫生机构产生的含病原体的污水和含放射性物质的废水；
（二）含难以生物降解的有机污染物的废水；
（三）含高盐、高氟的工业废水；
（四）含重金属和不易生物降解有毒污染物的废水；
（五）含强酸、强碱等腐蚀性物质的污水；
（六）超标或者不能稳定达标需要预处理的其他污水、废水。
任一情形 · 「排放的污水有下列情形之一的，排水单位和个人应当按照要求进行预处理，处理达标后方可排入排水设施：」
-/
def check_4b3429cc2146_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4b3429cc2146_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4b3429cc2146_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4b3429cc2146_19, and_assoc]
example : (check_4b3429cc2146_19 false false false false false false, check_4b3429cc2146_19 false false false false false true, check_4b3429cc2146_19 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第四十二条　禁止下列危及排水设施安全的行为：
（一）损毁、盗窃、穿凿、堵塞排水设施；
（二）向排水设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（三）向排水设施排放有害气体和油烟；
（四）向排水设施排放、倾倒垃圾、渣土、施工泥浆、油脂、污泥等废弃物；
（五）建设占压排水设施的建筑物、构筑物或者其他设施；
（六）擅自接入公共排水设施；
（七）擅自向排水设施加压排放污水；
（八）擅自开启或者关闭排水设施闸门；
（九）其他危及排水设施安全的行为。
禁止行为 · 「禁止下列危及排水设施安全的行为：」
-/
def check_4b3429cc2146_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_4b3429cc2146_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_4b3429cc2146_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_4b3429cc2146_42, and_assoc]
example : (check_4b3429cc2146_42 false false false false false false false false false, check_4b3429cc2146_42 false false false false false false false false true, check_4b3429cc2146_42 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第五十二条　违反本条例第二十条规定，未按照国家技术规范建设相应的隔油池、沉砂池，并定期清疏、保证正常使用的，由排水、生态环境主管部门或者其他负有监督管理职责的部门责令停止违法行为，对单位处二万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4b3429cc2146_52 := inBand 2000000 10000000
theorem rule_4b3429cc2146_52 (fen : Nat) :
    check_4b3429cc2146_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4b3429cc2146_52 1999999, check_4b3429cc2146_52 2000000, check_4b3429cc2146_52 10000000, check_4b3429cc2146_52 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第五十三条　违反本条例第四十二条规定，有危及排水设施安全行为的，由排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_4b3429cc2146_53 := inBand 10000000 30000000
theorem rule_4b3429cc2146_53 (fen : Nat) :
    check_4b3429cc2146_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_4b3429cc2146_53 9999999, check_4b3429cc2146_53 10000000, check_4b3429cc2146_53 30000000, check_4b3429cc2146_53 30000001) =
    (false, true, true, false) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第十五条　举办幼儿园，应当具备下列条件：
（一）有符合规定的场所和配套设施、设备；
（二）有必备的办学资金和稳定的经费来源；
（三）有符合规定条件的工作人员；
（四）符合法律、法规规定的其他条件。
全部条件 · 「举办幼儿园，应当具备下列条件：」
-/
def check_a2ace94286c2_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_a2ace94286c2_15 (x1 x2 x3 x4 : Bool) :
    check_a2ace94286c2_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_a2ace94286c2_15, and_assoc]
example : (check_a2ace94286c2_15 true true true true, check_a2ace94286c2_15 true true true false, check_a2ace94286c2_15 false true true true) =
    (true, false, false) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第十六条　举办幼儿园，举办者应当向拟举办地的区（市）教育行政部门提出申请。区（市）教育行政部门应当自受理之日起二十日内作出许可或者不予许可的决定。准予许可的，应当在十日内核发许可证；不予许可的，应当书面说明理由。
经区（市）教育行政部门许可举办幼儿园的，应当依法办理登记手续。
日数余量 · 「自受理之日起二十日内」
-/
def check_a2ace94286c2_16 := remaining .day 20
theorem rule_a2ace94286c2_16 (used : Nat) :
    (∃ r : Int, check_a2ace94286c2_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a2ace94286c2_16 .day 19, check_a2ace94286c2_16 .day 20, check_a2ace94286c2_16 .day 21, check_a2ace94286c2_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第三十二条　幼儿园不得有下列行为：
（一）提前教授小学阶段的文化课内容，或者以举办兴趣班、特长班和实验班为名进行小学阶段文化课的提前学习和强化训练活动；
（二）要求或者变相要求家长购买幼儿教材、读物、教辅材料或者参加有偿培训活动；
（三）泄露幼儿及其家长信息；
（四）组织幼儿参加商业性活动。
禁止行为 · 「幼儿园不得有下列行为：」
-/
def check_a2ace94286c2_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a2ace94286c2_32 (x1 x2 x3 x4 : Bool) :
    check_a2ace94286c2_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a2ace94286c2_32, and_assoc]
example : (check_a2ace94286c2_32 false false false false, check_a2ace94286c2_32 false false false true, check_a2ace94286c2_32 true false false false) =
    (false, true, true) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第五十六条　幼儿园工作人员违反本条例第二十条规定的，由教育行政部门给予处分，并对其所在单位处五千元以上二万元以下罚款；情节严重的，责令幼儿园停止招生或者吊销许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a2ace94286c2_56 := inBand 500000 2000000
theorem rule_a2ace94286c2_56 (fen : Nat) :
    check_a2ace94286c2_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a2ace94286c2_56 499999, check_a2ace94286c2_56 500000, check_a2ace94286c2_56 2000000, check_a2ace94286c2_56 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第五十七条　幼儿园违反本条例第二十四条第一款、第二十九条第一款、第三十二条规定的，由教育行政部门责令限期改正，处五千元以上二万元以下罚款；情节严重的，责令停止招生或者吊销许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a2ace94286c2_57 := inBand 500000 2000000
theorem rule_a2ace94286c2_57 (fen : Nat) :
    check_a2ace94286c2_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a2ace94286c2_57 499999, check_a2ace94286c2_57 500000, check_a2ace94286c2_57 2000000, check_a2ace94286c2_57 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第五十八条　幼儿园和早期教育指导机构违反本条例第五十一条规定的，由价格主管部门责令限期改正，可以处五千元以上二万元以下罚款；逾期未改正的，没收违法所得，并处违法所得五倍以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a2ace94286c2_58 := inBand 500000 2000000
theorem rule_a2ace94286c2_58 (fen : Nat) :
    check_a2ace94286c2_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a2ace94286c2_58 499999, check_a2ace94286c2_58 500000, check_a2ace94286c2_58 2000000, check_a2ace94286c2_58 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第三十七条　生产经营单位可以委托专业安全生产服务机构为其安全生产工作提供技术、管理服务，但保证安全生产的责任仍由本单位负责。
承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，依照法律法规和相关标准、规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：
（一）违法更改或者简化安全评价、认证、检测、检验程序和内容；
（二）出租、出借资质、资格，或者将资质提供给他人挂靠使用；
（三）转让、转包承接的服务项目；
（四）出具失实或者虚假报告。
禁止行为 · 「承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，依照法律法规和相关标准、规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：」
-/
def check_95956739203e_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95956739203e_37 (x1 x2 x3 x4 : Bool) :
    check_95956739203e_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95956739203e_37, and_assoc]
example : (check_95956739203e_37 false false false false, check_95956739203e_37 false false false true, check_95956739203e_37 true false false false) =
    (false, true, true) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第四十三条　应急管理部门以及其他负有安全生产监督管理职责的部门，应当明确或者配备与其安全生产监督管理工作相适应的机构和人员，依法对生产经营单位执行有关安全生产的法律法规和国家标准或者行业标准的情况进行监督检查，开展安全生产行政执法工作，并行使下列职权：
（一）进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况；
（二）对检查中发现的安全生产违法行为，当场予以纠正或者要求限期改正；对应当给予行政处罚的行为，依法作出行政处罚决定；
（三）对检查中发现的事故隐患，应当责令立即排除；重大事故隐患排除前或者排除过程中无法保证安全的，应当责令从危险区域内撤出作业人员，责令暂时停产停业或者停止使用相关设施、设备；重大事故隐患排除后，经审查同意，方可恢复生产经营和使用；
（四）对有根据认为不符合保障安全生产的国家标准或者行业标准的设施、设备、器材以及违法生产、储存、使用、经营、运输的危险物品予以查封或者扣押，对违法生产、储存、使用、经营危险物品的作业场所依法予以查封，并依法作出处理决定。
负有安全生产监督管理职责的部门在监督检查中，发现存在的安全问题应当由其他有关部门处理的，应当及时移送其他有关部门并形成记录备查。接受移送的部门应当及时处理，并在处理完成后七个工作日内将处理结果书面告知移送部门。
工作日数余量 · 「七个工作日内」
-/
def check_95956739203e_43 := remaining .workday 7
theorem rule_95956739203e_43 (used : Nat) :
    (∃ r : Int, check_95956739203e_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_95956739203e_43 .workday 6, check_95956739203e_43 .workday 7, check_95956739203e_43 .workday 8, check_95956739203e_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第四十六条　生产经营单位有下列情形之一的，除依法承担相应法律责任外，负有安全生产监督管理职责的部门可以对其主要负责人进行约谈：
（一）拒不履行规定的安全生产工作职责的；
（二）拒不保障本单位安全生产管理机构、安全生产管理人员依法履行职责，情节严重的；
（三）拒不组织从业人员参加安全生产教育和培训的；
（四）对存在的重大事故隐患未及时组织治理的；
（五）拒不接受或者配合安全生产监督检查的；
（六）其他需要约谈的情形。
任一情形 · 「生产经营单位有下列情形之一的，除依法承担相应法律责任外，负有安全生产监督管理职责的部门可以对其主要负责人进行约谈：」
-/
def check_95956739203e_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95956739203e_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95956739203e_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95956739203e_46, and_assoc]
example : (check_95956739203e_46 false false false false false false, check_95956739203e_46 false false false false false true, check_95956739203e_46 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第五十八条　生产安全事故调查按照事故的等级分级组织，其中较大事故、一般事故分别由市和区（市）人民政府负责调查；市人民政府认为必要时，可以按照规定调查区（市）人民政府负责调查的事故。市、区（市）人民政府可以直接组织事故调查组进行调查，也可以授权或者委托有关部门组织事故调查组进行调查；未造成人员伤亡的一般事故，区（市）人民政府也可以委托事故发生单位组织事故调查组进行调查。授权和委托调查的具体规定由市、区（市）人民政府制定。
水上交通、铁路交通、民用航空、特种设备、农业机械、渔业船舶等领域发生的生产安全事故，其事故调查报告经批复后，有关部门应当于十日内向本级安全生产委员会报告。
日数余量 · 「十日内」
-/
def check_95956739203e_58 := remaining .day 10
theorem rule_95956739203e_58 (used : Nat) :
    (∃ r : Int, check_95956739203e_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_95956739203e_58 .day 9, check_95956739203e_58 .day 10, check_95956739203e_58 .day 11, check_95956739203e_58 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第六十六条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_95956739203e_66 := reached 20240601
theorem rule_95956739203e_66 (d : Nat) (h : check_95956739203e_66 d) (later : Nat) (le : d ≤ later) :
    check_95956739203e_66 later := reached_later h le
example : ¬ check_95956739203e_66 20240531 ∧ check_95956739203e_66 20240601 := by
  unfold check_95956739203e_66 reached
  decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第七条　设立实施学历教育、学前教育、自学考试助学及其他文化教育民办学校的，按照下列规定审批：
（一）学前教育、小学、初中学校由区（市）教育行政部门审批；
（二）普通中等专业学校、普通高中学校、中等职业学校由市教育行政部门审批；
（三）中等及以下非学历教育学校，由区（市）教育行政部门审批；
（四）民办高等教育学校按照国家规定的权限审批。
涉及多个办学层次的，按照最高办学层次的审批权限和程序办理。
设立实施以职业技能为主的职业资格培训、职业技能培训的民办学校，由劳动和社会保障行政部门按照有关规定审批，并于审批后十日内抄送同级教育行政部门备案。
日数余量 · 「十日内」
-/
def check_05729b110018_7 := remaining .day 10
theorem rule_05729b110018_7 (used : Nat) :
    (∃ r : Int, check_05729b110018_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_05729b110018_7 .day 9, check_05729b110018_7 .day 10, check_05729b110018_7 .day 11, check_05729b110018_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第八条　民办学校取得办学许可证后，应当到登记机关办理法人登记。符合登记条件的，登记机关应当自受理之日起五日内进行登记，并于完成登记手续后五日内将登记情况抄送审批机关。
日数余量 · 「自受理之日起五日内」
-/
def check_05729b110018_8 := remaining .day 5
theorem rule_05729b110018_8 (used : Nat) :
    (∃ r : Int, check_05729b110018_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_05729b110018_8 .day 4, check_05729b110018_8 .day 5, check_05729b110018_8 .day 6, check_05729b110018_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第十六条　民办学校的招生简章和广告应当客观、真实、准确。招生简章应当载明学校名称、办学地址、学校性质、培养目标、办学层次、专业设置、办学形式、收费项目和标准、证书发放等有关事项。
民办学校的招生简章和广告应当报审批机关备案。审批机关应当在七个工作日内对备案内容进行核实，发现存在问题的，书面告知民办学校整改。
民办学校不得向广告经营者和发布者提供与备案内容不一致的招生简章和广告，或者要求广告经营者和发布者发布与备案内容不一致的招生简章和广告。
工作日数余量 · 「七个工作日内」
-/
def check_05729b110018_16 := remaining .workday 7
theorem rule_05729b110018_16 (used : Nat) :
    (∃ r : Int, check_05729b110018_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_05729b110018_16 .workday 6, check_05729b110018_16 .workday 7, check_05729b110018_16 .workday 8, check_05729b110018_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第八条　公安消防机构对建筑工程消防设计的防火审核,从登记收图之日起,一般工程应在十日内,重点工程以及设置建筑自动消防设施的建筑工程应在二十日内签发《建筑工程消防设计审核意见书》;需要组织专家论证消防设计的工程,可延长至三十日。逾期不予答复的,视为同意。
公安消防机构接到建设单位消防验收申请且材料齐全后,应在十日内进行消防验收,并在验收后七日内签发《建筑工程消防验收意见书》。
日数余量 · 「二十日内」
-/
def check_bccc837d1042_8 := remaining .day 20
theorem rule_bccc837d1042_8 (used : Nat) :
    (∃ r : Int, check_bccc837d1042_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bccc837d1042_8 .day 19, check_bccc837d1042_8 .day 20, check_bccc837d1042_8 .day 21, check_bccc837d1042_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十二条　有下列行为之一的,由公安消防机构责令其停止违法行为,可以处警告或三千元以上三万元以下罚款:
(一)在禁火区域使用机动车辆、动力机械未采取防火安全措施的;
(二)加油站向塑料容器内加注汽油的;
(三)擅自在公共场所使用可燃性气体填充的气球的;
(四)私自倒灌液化石油气和倾倒液化石油气残液的;
(五)在公共餐饮场所的餐厅内使用或存放燃气钢瓶、液体燃料的;
(六)液化石油气代灌点、柴油经营点、燃气车加气站、流动加油车未经公安消防机构防火审查合格擅自经营的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bccc837d1042_22 := inBand 300000 3000000
theorem rule_bccc837d1042_22 (fen : Nat) :
    check_bccc837d1042_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bccc837d1042_22 299999, check_bccc837d1042_22 300000, check_bccc837d1042_22 3000000, check_bccc837d1042_22 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十三条　有下列行为之一的,由公安消防机构责令改正,可处三千元以上三万元以下罚款:
(一)高层建筑、地下工程、大型商场、室内公共娱乐场所等人员密集场所及易燃易爆场所未制定灭火、应急、疏散方案并按期组织演练的;
(二)建筑装修施工中,擅自移动消防设备,影响消防设施使用功能的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bccc837d1042_23 := inBand 300000 3000000
theorem rule_bccc837d1042_23 (fen : Nat) :
    check_bccc837d1042_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bccc837d1042_23 299999, check_bccc837d1042_23 300000, check_bccc837d1042_23 3000000, check_bccc837d1042_23 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十四条　有下列行为之一的,由公安消防机构责令限期改正;逾期不改正的,责令停产停业,可以并处五千元以上五万元以下罚款:
(一)高层宾馆饭店和具有火灾危险性的其他餐饮场所厨房油气烟道未按规定清理的;
(二)高层宾馆饭店未按规定配备宾客避难自救器具的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_bccc837d1042_24 := inBand 500000 5000000
theorem rule_bccc837d1042_24 (fen : Nat) :
    check_bccc837d1042_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bccc837d1042_24 499999, check_bccc837d1042_24 500000, check_bccc837d1042_24 5000000, check_bccc837d1042_24 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十五条　有下列行为之一的,由公安消防机构责令限期改正;逾期不改正的,责令停止施工、停止使用或停产停业,可并处一万元以上十万元以下罚款:
(一)建设单位违反第七条规定,其消防设计未经公安消防机构审核或审核不合格,擅自施工的;
(二)未按照公安消防机构审核批准的消防设计施工的;
(三)建设单位违反第七条规定,工程竣工后未经公安消防机构消防验收合格,擅自交付或使用的;
(四)建筑自动消防设施不与城市自动报警系统联网或定期维护保养的;
(五)建设单位及施工单位使用劣质产品或施工质量低劣,使消防设施不能正常开通使用的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bccc837d1042_25 := inBand 1000000 10000000
theorem rule_bccc837d1042_25 (fen : Nat) :
    check_bccc837d1042_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bccc837d1042_25 999999, check_bccc837d1042_25 1000000, check_bccc837d1042_25 10000000, check_bccc837d1042_25 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十六条　公安消防机构对单位存在火灾隐患因整改不及时发生一般火灾事故的,处三千元以上二万元以下罚款;发生重、特大火灾事故的,处二万元以上二十万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_bccc837d1042_26 := inBand 300000 2000000
theorem rule_bccc837d1042_26 (fen : Nat) :
    check_bccc837d1042_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_bccc837d1042_26 299999, check_bccc837d1042_26 300000, check_bccc837d1042_26 2000000, check_bccc837d1042_26 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文
第十七条　对违反本办法的下列行为,尚未构成犯罪的,由烟草专卖行政主管部门给予以下处罚:
（一）涂改、倒卖、出租、出借或者以其他形式转让烟草专卖许可证的,没收违法所得,吊销烟草专卖零售许可证,可以并处一百元以上五百元以下罚款。
（二）未依法取得烟草专卖许可证从事烟草制品经营业务的,没收涉案烟草制品及违法所得,可以并处非法经营总额百分之五[十的罚款;非法经营总额无法确定的,可以并处一百元以上一千元以下罚款。]{.mark}
（三）经营、存储、运输无专卖标识、假冒专卖标识的卷烟、雪茄烟或者非法经营、存储、运输烟丝、烟叶、复烤烟叶的,没收涉案烟草专卖品及违法所得,可以并处涉案烟草专卖品价值百分之二十以上百分之五十以下罚款;涉案烟草专卖品价值无法确定的,可以并处二千元以上一万元以下罚款;对依据本项规定被两次处罚的烟草专卖零售经营者,吊销其烟草专卖零售许可证。
（四）知道或者应当知道是无专卖标识或者假冒专卖标识的卷烟、雪茄烟,而为其提供存储场所或者运输、邮寄等条件的,没收涉案烟草制品及违法所得,可以并处涉案烟草制品价值百分之十以上百分之二十以下罚款;涉案烟草制品价值无法确定的,可以并处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_0c68bfe09d54_17 := inBand 10000 50000
theorem rule_0c68bfe09d54_17 (fen : Nat) :
    check_0c68bfe09d54_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0c68bfe09d54_17 9999, check_0c68bfe09d54_17 10000, check_0c68bfe09d54_17 50000, check_0c68bfe09d54_17 50001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文
第二十四条　本规定自2020年4月1日起施行。
施行日 · 「本规定自2020年4月1日起施行。」
-/
def check_64e46ae96f62_24 := reached 20200401
theorem rule_64e46ae96f62_24 (d : Nat) (h : check_64e46ae96f62_24 d) (later : Nat) (le : d ≤ later) :
    check_64e46ae96f62_24 later := reached_later h le
example : ¬ check_64e46ae96f62_24 20200331 ∧ check_64e46ae96f62_24 20200401 := by
  unfold check_64e46ae96f62_24 reached
  decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第三十七条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处一万元以上三万元以下罚款：
（一）未取得出租汽车经营许可证、道路运输证、驾驶员从业资格证从事出租汽车经营服务的；
（二）伪造、变造、冒用出租汽车经营许可证、道路运输证、驾驶员从业资格证从事出租汽车经营服务的；
（三）违反本条例第二十一条规定在经营区域外巡游揽客的。
任一情形 · 「违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处一万元以上三万元以下罚款：」
-/
def check_ad6801cd932a_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ad6801cd932a_37 (x1 x2 x3 : Bool) :
    check_ad6801cd932a_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ad6801cd932a_37, and_assoc]
example : (check_ad6801cd932a_37 false false false, check_ad6801cd932a_37 false false true, check_ad6801cd932a_37 true false false) =
    (false, true, true) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第三十八条　出租汽车经营者违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处一千元以上三千元以下罚款：
（一）未按照规定组织车辆参加审验的；
（二）未按照规定开展驾驶员教育培训的；
（三）不配合相关部门监督检查、调查的；
（四）遇有政府指令性运输任务时，不服从相关部门统一调度的。
任一情形 · 「出租汽车经营者违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处一千元以上三千元以下罚款：」
-/
def check_ad6801cd932a_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad6801cd932a_38 (x1 x2 x3 x4 : Bool) :
    check_ad6801cd932a_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad6801cd932a_38, and_assoc]
example : (check_ad6801cd932a_38 false false false false, check_ad6801cd932a_38 false false false true, check_ad6801cd932a_38 true false false false) =
    (false, true, true) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第三十九条　出租汽车经营者违反本条例规定，未将营运信息、车辆运行和服务监控数据以及其他必要的营运资料实时、准确、完整地传输至行业监管平台的，由交通运输主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ad6801cd932a_39 := inBand 500000 1000000
theorem rule_ad6801cd932a_39 (fen : Nat) :
    check_ad6801cd932a_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ad6801cd932a_39 499999, check_ad6801cd932a_39 500000, check_ad6801cd932a_39 1000000, check_ad6801cd932a_39 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第四十条　网约车经营者违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，对每次违法行为处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）线上预约车辆与实际提供服务车辆不一致的；
（二）线上预约驾驶员与实际提供服务驾驶员不一致的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ad6801cd932a_40 := inBand 500000 1000000
theorem rule_ad6801cd932a_40 (fen : Nat) :
    check_ad6801cd932a_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ad6801cd932a_40 499999, check_ad6801cd932a_40 500000, check_ad6801cd932a_40 1000000, check_ad6801cd932a_40 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第四十一条　巡游车经营者违反本条例规定，擅自暂停或者终止经营的，由交通运输主管部门责令改正，处一万元以上二万元以下罚款；情节严重的，吊销出租汽车经营许可证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_ad6801cd932a_41 := inBand 1000000 2000000
theorem rule_ad6801cd932a_41 (fen : Nat) :
    check_ad6801cd932a_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_ad6801cd932a_41 999999, check_ad6801cd932a_41 1000000, check_ad6801cd932a_41 2000000, check_ad6801cd932a_41 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第四十二条　出租汽车驾驶员违反本条例规定，有下列情形之一的，由交通运输主管部门责令改正，处一百元以上五百元以下罚款：
（一）未按照规定携带道路运输证、驾驶员从业资格证或者使用服务监督卡的；
（二）服务行为不符合本条例第二十五条第二项规定要求的；
（三）车容车貌不符合规定要求的；
（四）未按照规定使用空调的；
（五）巡游车未按照规定使用顶灯、空车待租、暂停营运等营运标志，或者营运标志缺损时营运的。
任一情形 · 「出租汽车驾驶员违反本条例规定，有下列情形之一的，由交通运输主管部门责令改正，处一百元以上五百元以下罚款：」
-/
def check_ad6801cd932a_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ad6801cd932a_42 (x1 x2 x3 x4 x5 : Bool) :
    check_ad6801cd932a_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ad6801cd932a_42, and_assoc]
example : (check_ad6801cd932a_42 false false false false false, check_ad6801cd932a_42 false false false false true, check_ad6801cd932a_42 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第四十三条　出租汽车驾驶员违反本条例规定，有下列情形之一的，由交通运输主管部门责令改正，处五百元以上二千元以下罚款；情节严重的，吊销驾驶员从业资格证：
（一）违反本条例第二十六条规定之一的；
（二）在机场、车站、港口等客流集散地不服从调度管理私自揽客的；
（三）抗拒相关部门监督检查、调查的；
（四）未按照规定标准或者方式收取车费的；
（五）未按照规定使用车载智能终端等设施设备，或者车载智能终端等设施设备不能正常使用时营运的；
（六）巡游车未按照规定使用计程计价设备的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ad6801cd932a_43 := inBand 50000 200000
theorem rule_ad6801cd932a_43 (fen : Nat) :
    check_ad6801cd932a_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ad6801cd932a_43 49999, check_ad6801cd932a_43 50000, check_ad6801cd932a_43 200000, check_ad6801cd932a_43 200001) =
    (false, true, true, false) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第四十五条　出租汽车有下列情形之一的，由交通运输主管部门吊销道路运输证：
（一）未依法办理车辆强制性保险且拒不改正的；
（二）经营过程中出现重大服务质量问题、重大安全生产责任事故或者违法经营情节严重的。
任一情形 · 「出租汽车有下列情形之一的，由交通运输主管部门吊销道路运输证：」
-/
def check_ad6801cd932a_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ad6801cd932a_45 (x1 x2 : Bool) :
    check_ad6801cd932a_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ad6801cd932a_45]
example : (check_ad6801cd932a_45 false false, check_ad6801cd932a_45 false true, check_ad6801cd932a_45 true false) =
    (false, true, true) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第二十八条　风景区内禁止下列行为：
（一）开山、开矿、采石、采砂、开荒等破坏景观、植被和地形地貌的活动；
（二）非法引进、带入外来物种或者未经依法检疫的动植物及其产品；
（三）在一级保护区、二级保护区内放牧牲畜；
（四）非法猎捕野生动物、采集野生植物；
（五）擅自砍伐树木；
（六）非法采集鹅卵石、景观石或者珍稀岩石；
（七）在景物或者设施上刻划、涂写；
（八）乱扔乱倒垃圾、乱排污水；
（九）其他破坏风景名胜资源的行为。
禁止行为 · 「风景区内禁止下列行为：」
-/
def check_2825c2053589_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2825c2053589_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2825c2053589_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2825c2053589_28, and_assoc]
example : (check_2825c2053589_28 false false false false false false false false false, check_2825c2053589_28 false false false false false false false false true, check_2825c2053589_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十二条　违反本条例第十六条第一款规定，在风景区内修坟立碑的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处每处一千元以上一万元以下罚款；在风景区内建设经营性墓地的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2825c2053589_52 := inBand 100000 1000000
theorem rule_2825c2053589_52 (fen : Nat) :
    check_2825c2053589_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2825c2053589_52 99999, check_2825c2053589_52 100000, check_2825c2053589_52 1000000, check_2825c2053589_52 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十三条　违反本条例第十八条第一款规定，在风景区内从事禁止范围以外的建设活动，未经风景区管理机构审核的，由风景区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_2825c2053589_53 := inBand 2000000 5000000
theorem rule_2825c2053589_53 (fen : Nat) :
    check_2825c2053589_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2825c2053589_53 1999999, check_2825c2053589_53 2000000, check_2825c2053589_53 5000000, check_2825c2053589_53 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十四条　违反本条例第二十三条第一款规定，擅自改变水资源、水环境自然状态的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2825c2053589_54 := inBand 5000000 10000000
theorem rule_2825c2053589_54 (fen : Nat) :
    check_2825c2053589_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2825c2053589_54 4999999, check_2825c2053589_54 5000000, check_2825c2053589_54 10000000, check_2825c2053589_54 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十五条　违反本条例第二十七条第一款规定，未经批准在风景区内野外用火的，由风景区管理机构、林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款；森林高火险期内携带火种进入风景区或者擅自进入森林高火险区的，由风景区管理机构、林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处二千元以上五千元以下罚款。
违反本条例规定，造成森林火灾，构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_2825c2053589_55 := inBand 20000 300000
theorem rule_2825c2053589_55 (fen : Nat) :
    check_2825c2053589_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_2825c2053589_55 19999, check_2825c2053589_55 20000, check_2825c2053589_55 300000, check_2825c2053589_55 300001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十六条　违反本条例第二十八条第一项规定，在风景区内从事开山、开矿、采石、采砂等破坏景观、植被、地形地貌活动的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款；个人在风景区内开荒破坏景观、植被、地形地貌的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
违反本条例第二十八条第二项至六项规定的，由风景区管理机构责令停止违法行为、限期恢复原状，处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款。
违反本条例第二十八条第七项、第八项规定，在景物、设施上刻划、涂写或者在风景区内乱扔乱倒生活垃圾、乱排生活污水的，由风景区管理机构责令恢复原状或者采取其他补救措施，处五十元罚款。单位和个体经营者违法排放污水或者倾倒建筑废弃物、餐厨废弃物的，按照有关法律、法规的规定处罚。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_2825c2053589_56 := inBand 50000000 100000000
theorem rule_2825c2053589_56 (fen : Nat) :
    check_2825c2053589_56 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_2825c2053589_56 49999999, check_2825c2053589_56 50000000, check_2825c2053589_56 100000000, check_2825c2053589_56 100000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十七条　违反本条例第二十九条第一项、第二项规定，未经风景区管理机构审核，在风景区内采集物种、标本或者张贴、悬挂户外广告的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处二百元以上一千元以下罚款。
违反本条例第二十九条第三项至八项规定，未经风景区管理机构审核，在风景区内从事可能影响生态和景观的活动的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2825c2053589_57 := inBand 20000 100000
theorem rule_2825c2053589_57 (fen : Nat) :
    check_2825c2053589_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2825c2053589_57 19999, check_2825c2053589_57 20000, check_2825c2053589_57 100000, check_2825c2053589_57 100001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十八条　违反本条例第三十条规定，对周围景物、水体、植被、野生动植物资源和地形地貌造成破坏的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由风景区管理机构责令停止建设以及其他活动。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2825c2053589_58 := inBand 2000000 10000000
theorem rule_2825c2053589_58 (fen : Nat) :
    check_2825c2053589_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2825c2053589_58 1999999, check_2825c2053589_58 2000000, check_2825c2053589_58 10000000, check_2825c2053589_58 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十九条　违反本条例第三十二条第一款规定，围海、填海的，由海洋行政主管部门责令改正、恢复原状，处非法占用海域期间内该海域面积应缴纳的海域使用金十五倍以上二十倍以下罚款；采石、采砂或者建设破坏景观的工程项目的，由海洋行政主管部门责令改正、恢复原状，没收违法所得，并处十万元以上二十万元以下罚款；破坏沙滩的，由海洋行政主管部门责令恢复原状或者采取补救措施，处每平方米五千元罚款。
违反本条例第三十二条第二款规定，在一级保护区毗连海域筑池养殖的，由海洋行政主管部门责令改正、恢复原状，处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_2825c2053589_59 := inBand 10000000 20000000
theorem rule_2825c2053589_59 (fen : Nat) :
    check_2825c2053589_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_2825c2053589_59 9999999, check_2825c2053589_59 10000000, check_2825c2053589_59 20000000, check_2825c2053589_59 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第六十条　违反本条例第四十六条第一款规定，在风景区内从事经营活动的单位或者个人，围追兜售、强买强卖、强行揽客，或者未在景点内指定地点、划定范围内从事经营活动的，由风景区管理机构责令改正，没收违法所得，可以并处二百元以上一千元以下罚款；情节严重的，并处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2825c2053589_60 := inBand 20000 100000
theorem rule_2825c2053589_60 (fen : Nat) :
    check_2825c2053589_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2825c2053589_60 19999, check_2825c2053589_60 20000, check_2825c2053589_60 100000, check_2825c2053589_60 100001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第六十一条　违反本条例第四十七条规定，不遵守风景区游览秩序、安全保障、设施管理等有关制度的，由风景区管理机构给予警告，可以并处五百元以上五千元以下罚款；构成违反治安管理行为的，由公安机关依法处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2825c2053589_61 := inBand 50000 500000
theorem rule_2825c2053589_61 (fen : Nat) :
    check_2825c2053589_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2825c2053589_61 49999, check_2825c2053589_61 50000, check_2825c2053589_61 500000, check_2825c2053589_61 500001) =
    (false, true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第六十五条　本条例自2016年12月1日起施行。
施行日 · 「本条例自2016年12月1日起施行。」
-/
def check_2825c2053589_65 := reached 20161201
theorem rule_2825c2053589_65 (d : Nat) (h : check_2825c2053589_65 d) (later : Nat) (le : d ≤ later) :
    check_2825c2053589_65 later := reached_later h le
example : ¬ check_2825c2053589_65 20161130 ∧ check_2825c2053589_65 20161201 := by
  unfold check_2825c2053589_65 reached
  decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第十二条　市容和环境卫生责任人应当保持责任区内市容和环境卫生整洁，无乱堆乱放，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源，按照规定扫雪除冰。
责任人应当对责任区内违反市容和环境卫生管理规定的行为予以劝阻和制止。被劝阻人拒不改正的，责任人应当及时报告所在地市容和环境卫生主管部门、城市管理行政执法部门处理。
责任人未履行市容和环境卫生责任的，责令改正；拒不改正的，对个人处一百元以上二百元以下罚款，对单位处一千元以上一万元以下罚款或者建议其上级主管部门对直接负责的主管人员给予处理。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_eabe4aa2086b_12 := inBand 10000 20000
theorem rule_eabe4aa2086b_12 (fen : Nat) :
    check_eabe4aa2086b_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_eabe4aa2086b_12 9999, check_eabe4aa2086b_12 10000, check_eabe4aa2086b_12 20000, check_eabe4aa2086b_12 20001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第十五条　建（构）筑物外立面应当保持整洁、完好。禁止擅自改变建（构）筑物的形态和色彩。
主要街道和重点区域建（构）筑物的外立面残损、变色、有明显污渍，影响市容的，其责任人应当进行整修、清洗或者粉刷。违反规定的，责令改正；拒不改正的，处二千元以上二万元以下罚款。
本条例规定的主要街道和重点区域，由市、有关区（市）市容和环境卫生主管部门公布。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_eabe4aa2086b_15 := inBand 200000 2000000
theorem rule_eabe4aa2086b_15 (fen : Nat) :
    check_eabe4aa2086b_15 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_eabe4aa2086b_15 199999, check_eabe4aa2086b_15 200000, check_eabe4aa2086b_15 2000000, check_eabe4aa2086b_15 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第十六条　在建筑物外安装窗栏、遮阳（雨）篷、空调室外机、排气扇、广告支架等设施，应当符合设置规范，并保持整洁、完好。违反规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_eabe4aa2086b_16 := inBand 10000 50000
theorem rule_eabe4aa2086b_16 (fen : Nat) :
    check_eabe4aa2086b_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_eabe4aa2086b_16 9999, check_eabe4aa2086b_16 10000, check_eabe4aa2086b_16 50000, check_eabe4aa2086b_16 50001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第十九条　待建土地的临街一侧，除已经进行绿化或者设置停车场外，应当按照规范设置围挡，围挡外观应当与周边环境相协调。违反规定的，责令改正；拒不改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_eabe4aa2086b_19 := inBand 500000 2000000
theorem rule_eabe4aa2086b_19 (fen : Nat) :
    check_eabe4aa2086b_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_eabe4aa2086b_19 499999, check_eabe4aa2086b_19 500000, check_eabe4aa2086b_19 2000000, check_eabe4aa2086b_19 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十条　城市雕塑、街景小品以及其他景观设施的造型、风格、色彩应当与周边环境相协调，并保持整洁美观。出现残缺污损、色彩剥蚀等情形的，产权人或者管理维护单位应当及时修复或者清理。违反规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_20 := inBand 100000 500000
theorem rule_eabe4aa2086b_20 (fen : Nat) :
    check_eabe4aa2086b_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_20 99999, check_eabe4aa2086b_20 100000, check_eabe4aa2086b_20 500000, check_eabe4aa2086b_20 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十一条　道路、广场等公共场地应当保持平整、完好，发生塌陷、破损、隆起等情况的，应当立即处置，并在规定时限内修复。
在道路或者其他公共场地设置的井盖、沟盖、篦子等设施应当保持完好、正位。出现缺失、破损、移位的，应当立即修复；不能立即修复的，应当设立警示标志，在规定时限内修复。无法确定管理维护单位的，由区（市）市容和环境卫生主管部门负责处置。
违反第一款、第二款规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_21 := inBand 100000 500000
theorem rule_eabe4aa2086b_21 (fen : Nat) :
    check_eabe4aa2086b_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_21 99999, check_eabe4aa2086b_21 100000, check_eabe4aa2086b_21 500000, check_eabe4aa2086b_21 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十二条　在道路或者其他公共场地设置照明、交通、监控、通讯、电力等设施，应当符合相关设置规划、标准；设施可以合并设置在同一桩杆的，应当按照规划要求合并设置。
设置单位应当负责设施的日常维护，保持设施干净整洁、牢固安全。设施出现污浊、腐蚀、破损的，设置单位应当及时清洗、修复、拆除或者更换。违反规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_22 := inBand 100000 500000
theorem rule_eabe4aa2086b_22 (fen : Nat) :
    check_eabe4aa2086b_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_22 99999, check_eabe4aa2086b_22 100000, check_eabe4aa2086b_22 500000, check_eabe4aa2086b_22 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十四条　任何单位和个人不得擅自占用道路或者其他公共场地从事经营活动。临街门店的经营者不得超出门、窗外墙经营、作业或者展示商品。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。对涉嫌用于无照经营的工具、设备、原材料、产品（商品）等物品，可以予以查封、扣押。
商品交易市场责任人应当按照规定的区域经营，发现摊位经营者占用市场外道路或者其他公共场地的，及时予以劝阻。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_24 := inBand 50000 200000
theorem rule_eabe4aa2086b_24 (fen : Nat) :
    check_eabe4aa2086b_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_24 49999, check_eabe4aa2086b_24 50000, check_eabe4aa2086b_24 200000, check_eabe4aa2086b_24 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十五条　市市容和环境卫生主管部门应当会同有关部门编制便民摊点群设置规范，明确便民摊点群设置条件、数量、环境卫生要求等。
区（市）人民政府可以按照便民摊点群设置规范，在不影响消防安全、道路通行和居民生活的前提下，划定本行政区域便民摊点群经营区域，并确定管理责任人。划定便民摊点群经营区域应当向社会公示，征求意见。
便民摊点群责任人应当组织摊点经营者按照规定的时间、区域经营，并对产生的污水、污泥、油污、废弃物等进行处理。违反规定的，责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_25 := inBand 100000 500000
theorem rule_eabe4aa2086b_25 (fen : Nat) :
    check_eabe4aa2086b_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_25 99999, check_eabe4aa2086b_25 100000, check_eabe4aa2086b_25 500000, check_eabe4aa2086b_25 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十六条　任何单位和个人不得擅自在道路两侧或者其他公共场地堆放物品、搭建建（构）筑物。经依法批准在道路两侧以及其他公共场地临时堆放物料、搭建建（构）筑物的，应当保持周围环境卫生整洁，并在占用结束后及时清除建（构）筑物、临时设施和废弃物。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
禁止在居民住宅区内的道路或者其他公共区域堆放物品。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_eabe4aa2086b_26 := inBand 200000 1000000
theorem rule_eabe4aa2086b_26 (fen : Nat) :
    check_eabe4aa2086b_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_eabe4aa2086b_26 199999, check_eabe4aa2086b_26 200000, check_eabe4aa2086b_26 1000000, check_eabe4aa2086b_26 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十七条　任何单位和个人不得设置地桩、地锁以及放置其他障碍物圈占道路、公共场地或者阻碍通行。
在道路上设置地桩、地锁或者放置其他障碍物圈占道路、阻碍通行的，由公安机关交通管理部门联合城市管理行政执法部门责令停止违法行为，恢复原状；拒不改正的，处五百元以上二千元以下罚款。在道路以外的公共场地或者居民住宅区的公共区域设置地桩、地锁等障碍物的，由城市管理行政执法部门责令停止违法行为，恢复原状；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_27 := inBand 50000 200000
theorem rule_eabe4aa2086b_27 (fen : Nat) :
    check_eabe4aa2086b_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_27 49999, check_eabe4aa2086b_27 50000, check_eabe4aa2086b_27 200000, check_eabe4aa2086b_27 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十八条　城市河道以及近海岸边、滩涂等应当保持清洁，责任人应当及时清除废弃物、水面漂浮物。驳岸、护栏、涵闸等设施应当保持整洁、完好，与周围环境相协调。违反规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_28 := inBand 100000 500000
theorem rule_eabe4aa2086b_28 (fen : Nat) :
    check_eabe4aa2086b_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_28 99999, check_eabe4aa2086b_28 100000, check_eabe4aa2086b_28 500000, check_eabe4aa2086b_28 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第二十九条　任何单位和个人不得在建（构）筑物、设施、地面、树木上刻画、涂写，或者张挂、张贴广告、传单等。因举办会展、节庆、文化、体育、旅游、公益宣传等活动，确需在建（构）筑物、设施上临时张挂、张贴宣传品的，应当经区（市）市容和环境卫生主管部门批准。举办者应当按照规定的时间、地点、规格等张挂、张贴，到期后及时清除。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
禁止在道路、广场等公共场地散发广告、传单。违反规定的，责令改正，处一百元以上五百元以下罚款。
街道办事处、镇人民政府、居（村）民委员会应当组织设置公共信息栏，用于发布便民信息，并负责日常管理维护。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_29 := inBand 50000 200000
theorem rule_eabe4aa2086b_29 (fen : Nat) :
    check_eabe4aa2086b_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_29 49999, check_eabe4aa2086b_29 50000, check_eabe4aa2086b_29 200000, check_eabe4aa2086b_29 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第三十条　建设工程施工应当在批准的范围内作业，按照规定设置防治扬尘设施，不得污染周边环境。施工场地应当按照规定安装围挡，设置警示标志。建设工程竣工后，应当及时清理现场，拆除临时建筑以及施工设施。违反规定，施工单位超出批准的范围作业或者施工完成后未及时拆除临时建筑以及施工设施的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_30 := inBand 100000 500000
theorem rule_eabe4aa2086b_30 (fen : Nat) :
    check_eabe4aa2086b_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_30 99999, check_eabe4aa2086b_30 100000, check_eabe4aa2086b_30 500000, check_eabe4aa2086b_30 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第三十五条　设置户外广告应当符合规划和技术规范。其中，设置大型户外广告的，应当经区（市）市容和环境卫生主管部门会同有关部门批准。违反规定设置户外广告的，责令改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
户外广告应当保持整洁美观，出现破损、褪色、脏污、字体残缺的，户外广告发布者应当及时维护、整修；管理维护单位应当加强户外广告设施的安全检查，发现出现锈蚀或者存在安全隐患的，应当及时整修或者拆除。违反规定的，责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_eabe4aa2086b_35 := inBand 2000000 5000000
theorem rule_eabe4aa2086b_35 (fen : Nat) :
    check_eabe4aa2086b_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_eabe4aa2086b_35 1999999, check_eabe4aa2086b_35 2000000, check_eabe4aa2086b_35 5000000, check_eabe4aa2086b_35 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第三十九条　夜景照明设施的产权人或者管理维护单位负责夜景照明设施的使用和维护。任何单位和个人不得擅自改变、迁移、拆除夜景照明设施。夜景照明设施损坏的，产权人或者管理维护单位应当及时维修或者更换。
夜景照明设施应当按照规定时间开启和关闭。
违反第一款、第二款规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eabe4aa2086b_39 := inBand 100000 500000
theorem rule_eabe4aa2086b_39 (fen : Nat) :
    check_eabe4aa2086b_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eabe4aa2086b_39 99999, check_eabe4aa2086b_39 100000, check_eabe4aa2086b_39 500000, check_eabe4aa2086b_39 500001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十二条　环境卫生设施应当与城市建设相关工程项目配套建设，同时设计、同时施工、同时验收。环境卫生设施竣工验收合格后，建设单位应当及时与接收使用单位办理移交手续，并于办理移交后十五日内书面告知区（市）市容和环境卫生主管部门。
任何单位和个人不得擅自占用、损毁或者关闭、闲置、拆除、迁移环境卫生设施，不得擅自改变使用用途。确需关闭、闲置、拆除、迁移的，管理使用单位应当报市容和环境卫生主管部门批准。
日数余量 · 「十五日内」
-/
def check_eabe4aa2086b_42 := remaining .day 15
theorem rule_eabe4aa2086b_42 (used : Nat) :
    (∃ r : Int, check_eabe4aa2086b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eabe4aa2086b_42 .day 14, check_eabe4aa2086b_42 .day 15, check_eabe4aa2086b_42 .day 16, check_eabe4aa2086b_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十四条　新建、改建公共厕所的，应当严格按照城市公共厕所设计标准设置厕位，并按照规定设置无障碍设施。
城市建成区以及风景名胜区内新建、改建公共厕所，应当执行国家城市公共厕所一类标准。
公共厕所应当按照规范设置标志，免费开放，不得擅自停用。未免费开放或者擅自停用的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_44 := inBand 50000 200000
theorem rule_eabe4aa2086b_44 (fen : Nat) :
    check_eabe4aa2086b_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_44 49999, check_eabe4aa2086b_44 50000, check_eabe4aa2086b_44 200000, check_eabe4aa2086b_44 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十五条　商品交易市场应当设置二类标准以上的厕所；建设工地应当按照规定设置厕所。违反规定的，责令改正，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
鼓励单位的内部厕所免费对外开放。对免费开放的内部厕所，区（市）市容和环境卫生主管部门应当设置指示牌，并予以适当补助。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_45 := inBand 50000 200000
theorem rule_eabe4aa2086b_45 (fen : Nat) :
    check_eabe4aa2086b_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_45 49999, check_eabe4aa2086b_45 50000, check_eabe4aa2086b_45 200000, check_eabe4aa2086b_45 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十六条　公共厕所应当按照公厕保洁管理服务规范进行维护、保洁，保持设施齐全、完好，保洁质量达到环境卫生质量要求。违反规定的，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
单位、居民住宅区内的公用厕所，由产权人或者管理使用单位负责维护、保洁。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_eabe4aa2086b_46 := inBand 10000 50000
theorem rule_eabe4aa2086b_46 (fen : Nat) :
    check_eabe4aa2086b_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_eabe4aa2086b_46 9999, check_eabe4aa2086b_46 10000, check_eabe4aa2086b_46 50000, check_eabe4aa2086b_46 50001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十七条　从事环境卫生作业服务的单位，应当遵循环境卫生作业服务规范。其中，从事城市生活垃圾经营性清扫、收集、运输、处理服务的单位，应当按照国家规定取得相应许可。
单位和个人应当按照规定缴纳垃圾收集、清运和处理的有关费用。违反规定未缴纳的，由市容和环境卫生主管部门责令限期缴纳；逾期不缴纳的，由城市管理行政执法部门对单位处应缴城市生活垃圾处理费一倍以上三倍以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_eabe4aa2086b_47 := inBand 20000 100000
theorem rule_eabe4aa2086b_47 (fen : Nat) :
    check_eabe4aa2086b_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_eabe4aa2086b_47 19999, check_eabe4aa2086b_47 20000, check_eabe4aa2086b_47 100000, check_eabe4aa2086b_47 100001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第四十九条　居民生活垃圾由环境卫生专业单位按照日产日清的要求负责清运。环境卫生专业单位应当将收集频率、运输线路等信息书面报告市容和环境卫生主管部门。未交由符合规定条件的环境卫生专业单位清运或者不按照日产日清要求清运的，处二千元以上一万元以下罚款。
生活垃圾清运作业应当按照规定时间，进楼院收集，并对生活垃圾收集容器及时复位，清理作业场地。违反规定的，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
工程建设妨碍生活垃圾清运的，建设单位应当负责清运，不得积存。违反规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
生活垃圾应当密闭运输，并在市容和环境卫生主管部门指定的地点倾倒或者处置。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_49 := inBand 50000 200000
theorem rule_eabe4aa2086b_49 (fen : Nat) :
    check_eabe4aa2086b_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_49 49999, check_eabe4aa2086b_49 50000, check_eabe4aa2086b_49 200000, check_eabe4aa2086b_49 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第五十一条　居民生活垃圾收集容器由市容和环境卫生责任人负责维护和保洁。
道路、广场、机场、车站、码头、海水浴场等公共场所，其市容和环境卫生责任人应当按照规定的标准设置、更新废弃物分类投放收集容器，并负责维护和保洁。商品交易市场、便民摊点群、建设工地的责任人应当合理设置、更新废弃物分类投放收集容器，并负责维护和保洁。未按照规定设置、更新废弃物分类投放收集容器的，责令改正；拒不改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_51 := inBand 50000 200000
theorem rule_eabe4aa2086b_51 (fen : Nat) :
    check_eabe4aa2086b_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_51 49999, check_eabe4aa2086b_51 50000, check_eabe4aa2086b_51 200000, check_eabe4aa2086b_51 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第五十二条　餐厨废弃物、工业废弃物、危险废物应当按照规定单独收集、运输、处置。
任何单位和个人不得将餐厨废弃物、工业废弃物、危险废物投放到生活垃圾收集容器。
废旧物品回收经营单位应当有固定收购场所，并保持整洁，不得污染周边环境。违反规定的，责令改正，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_eabe4aa2086b_52 := inBand 200000 1000000
theorem rule_eabe4aa2086b_52 (fen : Nat) :
    check_eabe4aa2086b_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_eabe4aa2086b_52 199999, check_eabe4aa2086b_52 200000, check_eabe4aa2086b_52 1000000, check_eabe4aa2086b_52 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第五十四条　从事道路、管线工程建设维护以及树木栽培、修剪等施工作业的，责任单位应当及时清除施工作业产生的废弃物。违反规定的，责令改正，处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
城市绿地的养护责任单位应当按照有关技术标准和规范修剪树木，处理倒伏、死亡树木，及时清除绿地中的废弃物。违反规定的，责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_54 := inBand 50000 200000
theorem rule_eabe4aa2086b_54 (fen : Nat) :
    check_eabe4aa2086b_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_54 49999, check_eabe4aa2086b_54 50000, check_eabe4aa2086b_54 200000, check_eabe4aa2086b_54 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第五十五条　禁止在城市建成区饲养家禽家畜、食用鸽，因教学、科研以及其他特殊需要饲养的除外。禁止在镇建成区以及实行城市化管理的其他区域的街巷、广场等公共场所敞放、散养家禽家畜。
饲养宠物、信鸽的，应当遵守有关规定，并采取措施防止影响市容和环境卫生。禁止在住宅楼外立面、楼梯、楼顶、走廊等搭建鸽舍、犬舍等禽畜笼舍。
违反第一款、第二款规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款。法律、法规对动物饲养另有规定的，从其规定。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eabe4aa2086b_55 := inBand 50000 200000
theorem rule_eabe4aa2086b_55 (fen : Nat) :
    check_eabe4aa2086b_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eabe4aa2086b_55 49999, check_eabe4aa2086b_55 50000, check_eabe4aa2086b_55 200000, check_eabe4aa2086b_55 200001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第五十六条　禁止下列损害环境卫生的行为：
（一）随地吐痰，随处便溺；
（二）乱倒粪便、污水；
（三）乱弃瓜果皮核、纸屑、烟蒂、口香糖、物品包装等；
（四）在道路、广场以及居民区等露天场所焚烧废弃物等；
（五）法律、法规、规章禁止的其他损害环境卫生的行为。
违反前款规定的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_eabe4aa2086b_56 := inBand 10000 100000
theorem rule_eabe4aa2086b_56 (fen : Nat) :
    check_eabe4aa2086b_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_eabe4aa2086b_56 9999, check_eabe4aa2086b_56 10000, check_eabe4aa2086b_56 100000, check_eabe4aa2086b_56 100001) =
    (false, true, true, false) := by decide

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文
第九条　市、县级市住房城乡建设主管部门应当在收到建筑废弃物资源化利用方案之日起五个工作日内对建筑废弃物资源化利用方案进行核实，发现存在问题的，书面告知报送方案的单位或者个人进行整改。市、县级市住房城乡建设主管部门应当将有关备案信息告知市、县级市环境卫生主管部门。
建设单位、房屋征收实施单位或者建筑物、构筑物的所有权人，应当按照建筑废弃物资源化利用方案处置建筑废弃物。任何单位和个人不得随意处置建筑废弃物。
对建筑废弃物资源化利用方案确定不宜进行资源化利用的建筑废弃物，按照有关规定向区（市）环境卫生主管部门办理处置核准。
工作日数余量 · 「五个工作日内」
-/
def check_47a0a6bebe7d_9 := remaining .workday 5
theorem rule_47a0a6bebe7d_9 (used : Nat) :
    (∃ r : Int, check_47a0a6bebe7d_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_47a0a6bebe7d_9 .workday 4, check_47a0a6bebe7d_9 .workday 5, check_47a0a6bebe7d_9 .workday 6, check_47a0a6bebe7d_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第十一条　申报装修安全登记应当填报下列事项：
（一）装修项目及其说明、施工期限、施工时间、施工措施；
（二）堆放、清除废弃物措施；
（三）原设计单位或者具有相应资质的设计单位出具的设计文件；涉及配套建设的设施改动的，应当同时提交有关单位审查同意的文件。
区（市）房屋行政主管部门应当在收到登记申请之日起七日内对有关情况进行核查，符合要求的予以登记，并将信息录入管理信息系统。不符合要求的，告知申请人补正。
日数余量 · 「七日内」
-/
def check_967f3f687f43_11 := remaining .day 7
theorem rule_967f3f687f43_11 (used : Nat) :
    (∃ r : Int, check_967f3f687f43_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_967f3f687f43_11 .day 6, check_967f3f687f43_11 .day 7, check_967f3f687f43_11 .day 8, check_967f3f687f43_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第二十三条　房屋安全鉴定报告应当客观、真实反映房屋安全状况。鉴定单位对其出具的鉴定报告依法承担法律责任。
对依照本条例规定应当进行鉴定的房屋鉴定后，鉴定单位应当在房屋安全鉴定报告作出之日起三日内将鉴定结论报送房屋所在地的区（市）房屋行政主管部门或者镇人民政府、街道办事处。
日数余量 · 「三日内」
-/
def check_967f3f687f43_23 := remaining .day 3
theorem rule_967f3f687f43_23 (used : Nat) :
    (∃ r : Int, check_967f3f687f43_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_967f3f687f43_23 .day 2, check_967f3f687f43_23 .day 3, check_967f3f687f43_23 .day 4, check_967f3f687f43_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第三十七条　经鉴定为危险房屋拒不治理的、因违法装修造成结构损坏严重影响房屋使用安全拒不整改的，区（市）房屋行政主管部门可以向房屋所有权人以及房地产交易管理机构送达暂时停止办理房屋转让、抵押、租赁备案等手续的文书，房地产交易管理机构应当在签收该文书后，停止办理该房屋的转让、抵押、租赁备案等手续。
前述情形消除后，区（市）房屋行政主管部门应当在七日内向房屋所有权人以及房地产交易管理机构送达解除停止办理房屋转让、抵押、租赁备案等手续的文书，房地产交易管理机构应当在签收该文书后，立即恢复办理该房屋的转让、抵押、租赁备案等手续。
日数余量 · 「七日内」
-/
def check_967f3f687f43_37 := remaining .day 7
theorem rule_967f3f687f43_37 (used : Nat) :
    (∃ r : Int, check_967f3f687f43_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_967f3f687f43_37 .day 6, check_967f3f687f43_37 .day 7, check_967f3f687f43_37 .day 8, check_967f3f687f43_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第三十九条　违反本条例第九条第一项至五项规定的，由区（市）房屋行政主管部门、镇人民政府、街道办事处责令改正并排除危险，由区（市）房屋行政主管部门处二万元以上十万元以下罚款。其中第四项涉及开挖室外地面的，由城乡规划主管部门实施处罚。
违反本条例第九条第六项、第七项规定的，由城乡规划主管部门责令改正，按照违法房屋建筑面积处每平方米一百元以上五百元以下罚款。
违反本条例第九条第八项规定的，由有关部门依法处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_967f3f687f43_39 := inBand 2000000 10000000
theorem rule_967f3f687f43_39 (fen : Nat) :
    check_967f3f687f43_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_967f3f687f43_39 1999999, check_967f3f687f43_39 2000000, check_967f3f687f43_39 10000000, check_967f3f687f43_39 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第四十条　违反本条例第十条第一款规定，未申报装修安全登记的，由区（市）房屋行政主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_967f3f687f43_40 := inBand 1000000 5000000
theorem rule_967f3f687f43_40 (fen : Nat) :
    check_967f3f687f43_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_967f3f687f43_40 999999, check_967f3f687f43_40 1000000, check_967f3f687f43_40 5000000, check_967f3f687f43_40 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第四十二条　违反本条例第十七条规定，未定期进行房屋安全鉴定的，由区（市）房屋行政主管部门、镇人民政府、街道办事处责令改正，由区（市）房屋行政主管部门处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_967f3f687f43_42 := inBand 5000000 10000000
theorem rule_967f3f687f43_42 (fen : Nat) :
    check_967f3f687f43_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_967f3f687f43_42 4999999, check_967f3f687f43_42 5000000, check_967f3f687f43_42 10000000, check_967f3f687f43_42 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第四十三条　违反本条例第二十三条第二款规定的，由区（市）房屋行政主管部门责令改正，可处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_967f3f687f43_43 := inBand 500000 1000000
theorem rule_967f3f687f43_43 (fen : Nat) :
    check_967f3f687f43_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_967f3f687f43_43 499999, check_967f3f687f43_43 500000, check_967f3f687f43_43 1000000, check_967f3f687f43_43 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
