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

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文
第五十三条　风景区管委会、有关行政主管部门及其工作人员，有下列行为之一的，依法给予处分：
（一）越权审批、违反规划审批的；
（二）未及时查处违法行为的；
（三）未按规定提供公共服务信息的；
（四）其他不履行或者不当履行管理服务职责的行为。
任一情形 · 「风景区管委会、有关行政主管部门及其工作人员，有下列行为之一的，依法给予处分：」
-/
def check_423e666bec29_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_423e666bec29_53 (x1 x2 x3 x4 : Bool) :
    check_423e666bec29_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_423e666bec29_53, and_assoc]
example : (check_423e666bec29_53 false false false false, check_423e666bec29_53 false false false true, check_423e666bec29_53 true false false false) =
    (false, true, true) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第十一条　职工有下列情形之一的，可以提取本人住房公积金账户内的存储余额：
（一）购买、建造、翻建、大修自住住房的；
（二）离休、退休的；
（三）完全丧失劳动能力，且与单位终止劳动关系的；
（四）出境定居的；
（五）偿还购房贷款本息的；
（六）房租超出家庭工资收入的规定比例的。
任一情形 · 「职工有下列情形之一的，可以提取本人住房公积金账户内的存储余额：」
-/
def check_e181b4e11718_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e181b4e11718_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e181b4e11718_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e181b4e11718_11, and_assoc]
example : (check_e181b4e11718_11 false false false false false false, check_e181b4e11718_11 false false false false false true, check_e181b4e11718_11 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第十二条　无住房公积金贷款的职工有下列情形之一的，可以提取本人住房公积金账户内的存储余额：
（一）与单位终止劳动关系，且户口迁出本市或者户口不在本市的；
（二）与单位终止劳动关系，且男性满五十周岁、女性满四十五周岁的；
（三）住房公积金账户封存满两年仍未重新就业的；
（四）享受城镇居民最低生活保障的；
（五）本人、配偶及子女因重大疾病造成家庭生活特别困难的；
（六）遇到其他突发事件造成家庭生活特别困难的；
（七）法律、法规规定的其他情形。
任一情形 · 「无住房公积金贷款的职工有下列情形之一的，可以提取本人住房公积金账户内的存储余额：」
-/
def check_e181b4e11718_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e181b4e11718_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e181b4e11718_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e181b4e11718_12, and_assoc]
example : (check_e181b4e11718_12 false false false false false false false, check_e181b4e11718_12 false false false false false false true, check_e181b4e11718_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第十四条　职工提取住房公积金账户内的存储余额的，所在单位应当予以核实，并出具提取证明。
职工应当持提取证明向住房公积金管理中心申请提取住房公积金。住房公积金管理中心应当自受理申请之日起三日内作出准予提取或者不准予提取的决定，并通知申请人；准予提取的，由受委托银行办理支付手续；不准予提取的，应当说明理由。
日数余量 · 「自受理申请之日起三日内」
-/
def check_e181b4e11718_14 := remaining .day 3
theorem rule_e181b4e11718_14 (used : Nat) :
    (∃ r : Int, check_e181b4e11718_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e181b4e11718_14 .day 2, check_e181b4e11718_14 .day 3, check_e181b4e11718_14 .day 4, check_e181b4e11718_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第三十四条　公积金管理中心应当严格按照国家规定的用途使用住房公积金，保证资金安全，不得有下列行为：
（一）向他人提供担保；
（二）在证券交易所债券市场购买国债；
（三）购买股票、基金；
（四）购买企业债券；
（五）发放任何非住房贷款；
（六）其他违反法律、法规和国家政策使用住房公积金的行为。
禁止行为 · 「公积金管理中心应当严格按照国家规定的用途使用住房公积金，保证资金安全，不得有下列行为：」
-/
def check_e181b4e11718_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e181b4e11718_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e181b4e11718_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e181b4e11718_34, and_assoc]
example : (check_e181b4e11718_34 false false false false false false, check_e181b4e11718_34 false false false false false true, check_e181b4e11718_34 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第三十六条　职工、单位有权查询本人、本单位住房公积金的缴存、提取情况，公积金管理中心、受委托银行不得拒绝。
职工、单位对住房公积金账户内的存储余额有异议的，可以申请受委托银行复核；对复核结果有异议的，可以申请公积金管理中心重新复核。受委托银行、公积金管理中心应当自收到申请之日起五日内给予书面答复。
职工有权揭发、检举、控告挪用住房公积金的行为。
日数余量 · 「自收到申请之日起五日内」
-/
def check_e181b4e11718_36 := remaining .day 5
theorem rule_e181b4e11718_36 (used : Nat) :
    (∃ r : Int, check_e181b4e11718_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e181b4e11718_36 .day 4, check_e181b4e11718_36 .day 5, check_e181b4e11718_36 .day 6, check_e181b4e11718_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第四十条　违反本条例第三十五条规定，被举报、投诉单位不如实向公积金管理中心提供相关数据、资料，不接受检查的，由公积金管理中心责令改正；拒不改正的，予以通报批评，并可以对单位处三千元以上三万元以下的罚款，对负有直接责任的主管人员处二百元以上二千元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_e181b4e11718_40 := inBand 300000 3000000
theorem rule_e181b4e11718_40 (fen : Nat) :
    check_e181b4e11718_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e181b4e11718_40 299999, check_e181b4e11718_40 300000, check_e181b4e11718_40 3000000, check_e181b4e11718_40 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文
第九条　  有下列情形之一，当事人应当根据平等自愿原则，就专利申请权、专利申请费用和专利年费以及利益分配等事项作出约定：
（一）利用本单位的物质技术条件进行发明创造的；
（二）个人兼职进行发明创造的；
（三）合作进行发明创造或者委托进行发明创造的；
（四）在其他单位进修学习期间进行发明创造的；
（五）订立其他科学技术研究与开发合同的。
任一情形 · 「有下列情形之一，当事人应当根据平等自愿原则，就专利申请权、专利申请费用和专利年费以及利益分配等事项作出约定：」
-/
def check_fdfd0380d46d_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fdfd0380d46d_9 (x1 x2 x3 x4 x5 : Bool) :
    check_fdfd0380d46d_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fdfd0380d46d_9, and_assoc]
example : (check_fdfd0380d46d_9 false false false false false, check_fdfd0380d46d_9 false false false false true, check_fdfd0380d46d_9 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文
第三十九条　发生学校安全事故，学校应当及时进行调查处理；情形严重的，由学校所在地区人民政府组织教育及其他相关部门、学校、保险机构、当事人或者当事人委托的代理人组成调查组进行调查。成立了家长委员会的学校，家长委员会应当推选代表参加调查。
调查组应当查清事故经过、事故原因和事故损失，查明事故性质，认定事故责任，及时提出整改措施和处理意见，并在事故发生之日起三十日内提交调查报告。依法需要检验、检疫、鉴定或者侦查等的，所需时间不计算在期限内。
日数余量 · 「三十日内」
-/
def check_7833e3d77cd0_39 := remaining .day 30
theorem rule_7833e3d77cd0_39 (used : Nat) :
    (∃ r : Int, check_7833e3d77cd0_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7833e3d77cd0_39 .day 29, check_7833e3d77cd0_39 .day 30, check_7833e3d77cd0_39 .day 31, check_7833e3d77cd0_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文
第四十三条　在学生人身损害事故调查处理过程中，禁止下列行为：
（一）侮辱、殴打、恐吓、扣留教职员工、学生及其监护人或者事故处理人员；
（二）侵占、损毁学校建筑和教育教学、生活服务设施设备及其他财产；
（三）扰乱学校正常教育教学秩序和社会秩序；
（四）其他妨碍、影响事故调查处理的行为。
禁止行为 · 「在学生人身损害事故调查处理过程中，禁止下列行为：」
-/
def check_7833e3d77cd0_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7833e3d77cd0_43 (x1 x2 x3 x4 : Bool) :
    check_7833e3d77cd0_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7833e3d77cd0_43, and_assoc]
example : (check_7833e3d77cd0_43 false false false false, check_7833e3d77cd0_43 false false false true, check_7833e3d77cd0_43 true false false false) =
    (false, true, true) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文
第二十五条　经营性人力资源服务机构设立分支机构的，应当自分支机构设立登记办理完毕之日起十五日内，向分支机构住所地的区人力资源主管部门书面报告。
经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自变更登记或者注销登记办理完毕之日起十五日内，到住所地的区行政审批部门办理人力资源服务许可证变更或者注销手续，并向住所地的区人力资源主管部门书面报告。
日数余量 · 「自分支机构设立登记办理完毕之日起十五日内」
-/
def check_c217686a9158_25 := remaining .day 15
theorem rule_c217686a9158_25 (used : Nat) :
    (∃ r : Int, check_c217686a9158_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c217686a9158_25 .day 14, check_c217686a9158_25 .day 15, check_c217686a9158_25 .day 16, check_c217686a9158_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文
第二十九条　经营性人力资源服务机构接受用人单位委托，提供人力资源管理、开发、配置等人力资源服务外包的，不得有下列行为：
（一）以欺诈、胁迫、诱导劳动者注册为个体工商户等方式，改变用人单位与劳动者的劳动关系，帮助用人单位规避用工主体责任；
（二）以人力资源服务外包名义，实际上按劳务派遣，将劳动者派往其他单位工作；
（三）与用人单位串通侵害劳动者的合法权益；
（四）法律、法规禁止的其他行为。
禁止行为 · 「经营性人力资源服务机构接受用人单位委托，提供人力资源管理、开发、配置等人力资源服务外包的，不得有下列行为：」
-/
def check_c217686a9158_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c217686a9158_29 (x1 x2 x3 x4 : Bool) :
    check_c217686a9158_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c217686a9158_29, and_assoc]
example : (check_c217686a9158_29 false false false false, check_c217686a9158_29 false false false true, check_c217686a9158_29 true false false false) =
    (false, true, true) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文
第三十八条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_c217686a9158_38 := reached 20240601
theorem rule_c217686a9158_38 (d : Nat) (h : check_c217686a9158_38 d) (later : Nat) (le : d ≤ later) :
    check_c217686a9158_38 later := reached_later h le
example : ¬ check_c217686a9158_38 20240531 ∧ check_c217686a9158_38 20240601 := by
  unfold check_c217686a9158_38 reached
  decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文
第二十二条　市人民代表大会有关专门委员会应当在市人民代表大会会议闭会之后十日内形成有关议案的正式文本，经常务委员会主任会议研究后，以市人民代表大会常务委员会文件形式印发。
日数余量 · 「十日内」
-/
def check_17f5b6d06518_22 := remaining .day 10
theorem rule_17f5b6d06518_22 (used : Nat) :
    (∃ r : Int, check_17f5b6d06518_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_17f5b6d06518_22 .day 9, check_17f5b6d06518_22 .day 10, check_17f5b6d06518_22 .day 11, check_17f5b6d06518_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文
第二十八条　承办单位对交办的建议应当及时研究，认为不属于本单位职责范围或者本单位无力承办的，应当在收到建议之次日起十日内，向交办机关说明情况，经交办机关同意后退回，不得滞留或者自行转办。
交办机关对承办单位退回的代表建议，应当在五日内重新确定承办单位并交其办理。
日数余量 · 「五日内」
-/
def check_17f5b6d06518_28 := remaining .day 5
theorem rule_17f5b6d06518_28 (used : Nat) :
    (∃ r : Int, check_17f5b6d06518_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_17f5b6d06518_28 .day 4, check_17f5b6d06518_28 .day 5, check_17f5b6d06518_28 .day 6, check_17f5b6d06518_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文
第十八条　人民调解员调解民间纠纷，不得有下列行为：
（一）徇私舞弊，偏袒一方当事人；
（二）压制、侮辱、打击报复当事人；
（三）泄露当事人的隐私或者商业秘密；
（四）索取、收受当事人的财物或者谋取其他不正当利益；
（五）其他损害当事人合法权益的行为。
禁止行为 · 「人民调解员调解民间纠纷，不得有下列行为：」
-/
def check_48547aa4c076_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_48547aa4c076_18 (x1 x2 x3 x4 x5 : Bool) :
    check_48547aa4c076_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_48547aa4c076_18, and_assoc]
example : (check_48547aa4c076_18 false false false false false, check_48547aa4c076_18 false false false false true, check_48547aa4c076_18 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文
第三十八条　本条例自2009年2月1日起施行。
施行日 · 「本条例自2009年2月1日起施行。」
-/
def check_48547aa4c076_38 := reached 20090201
theorem rule_48547aa4c076_38 (d : Nat) (h : check_48547aa4c076_38 d) (later : Nat) (le : d ≤ later) :
    check_48547aa4c076_38 later := reached_later h le
example : ¬ check_48547aa4c076_38 20090131 ∧ check_48547aa4c076_38 20090201 := by
  unfold check_48547aa4c076_38 reached
  decide

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文
第十二条　应当修建防空地下室，但受客观条件限制有下列情形之一不能修建的，经市人民防空主管部门批准，按照省规定缴纳易地建设费，由人民防空主管部门按照人民防空工程建设规划统筹安排易地修建：
（一）采用桩基且桩基承台顶面埋置深度小于3米（或者不足规定的地下室空间净高）的；
（二）因建设地段房屋或地下管网密集，防空地下室不能施工或者难以采取措施保证施工安全的；
（三）按照规定应建人民防空工程面积小于民用建筑地面首层面积的；
（四）在建筑物下只能局部修建防空地下室，达不到规定指标的；
（五）建在暗河、流沙等地质条件差的地段的民用建筑。
任一情形 · 「应当修建防空地下室，但受客观条件限制有下列情形之一不能修建的，经市人民防空主管部门批准，按照省规定缴纳易地建设费，由人民防空主管部门按照人民防空工程建设规划统筹安排易地修建：」
-/
def check_5ddc593e2fa8_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5ddc593e2fa8_12 (x1 x2 x3 x4 x5 : Bool) :
    check_5ddc593e2fa8_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5ddc593e2fa8_12, and_assoc]
example : (check_5ddc593e2fa8_12 false false false false false, check_5ddc593e2fa8_12 false false false false true, check_5ddc593e2fa8_12 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第十六条　住房租赁企业开展住房租赁业务的，应当提前通过住房租赁管理服务平台向企业登记注册地的区房屋主管部门报送开业信息。报送信息发生变化或者住房租赁业务终止的，应当在三十日内报送相关信息。
日数余量 · 「三十日内」
-/
def check_6d3113ccfabc_16 := remaining .day 30
theorem rule_6d3113ccfabc_16 (used : Nat) :
    (∃ r : Int, check_6d3113ccfabc_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d3113ccfabc_16 .day 29, check_6d3113ccfabc_16 .day 30, check_6d3113ccfabc_16 .day 31, check_6d3113ccfabc_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第十九条　住房租赁企业发布房源信息、推荐房源，应当真实，并注明住房租赁企业开业报送信息及其经办从业人员的实名登记信息。已成交的房源信息，应当在五个工作日内予以撤销。
工作日数余量 · 「五个工作日内」
-/
def check_6d3113ccfabc_19 := remaining .workday 5
theorem rule_6d3113ccfabc_19 (used : Nat) :
    (∃ r : Int, check_6d3113ccfabc_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6d3113ccfabc_19 .workday 4, check_6d3113ccfabc_19 .workday 5, check_6d3113ccfabc_19 .workday 6, check_6d3113ccfabc_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第二十一条　住房租赁企业应当自住房租赁合同订立之日起三十日内，通过住房租赁管理服务平台办理住房租赁合同登记备案；登记备案内容发生变更的，自变更之日起三十日内办理备案变更手续。办理住房租赁合同登记备案，不得提交虚假材料。
日数余量 · 「自住房租赁合同订立之日起三十日内」
-/
def check_6d3113ccfabc_21 := remaining .day 30
theorem rule_6d3113ccfabc_21 (used : Nat) :
    (∃ r : Int, check_6d3113ccfabc_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d3113ccfabc_21 .day 29, check_6d3113ccfabc_21 .day 30, check_6d3113ccfabc_21 .day 31, check_6d3113ccfabc_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第二十三条　住房租赁企业及其从业人员不得有下列行为：
（一）以隐瞒、欺诈、强迫、捆绑销售等不正当手段开展业务；
（二）诱导承租人使用住房租金贷款；
（三）违规提供金融产品和服务；
（四）利用承租人或者房屋所有权人名义套取信贷资金；
（五）以个人名义承办业务或者收取费用；
（六）无故克扣或者延迟返还押金、预收的租金；
（七）泄露或者不当处理租赁当事人的个人信息或者商业秘密；
（八）法律、法规禁止的其他行为。
禁止行为 · 「住房租赁企业及其从业人员不得有下列行为：」
-/
def check_6d3113ccfabc_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6d3113ccfabc_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6d3113ccfabc_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6d3113ccfabc_23, and_assoc]
example : (check_6d3113ccfabc_23 false false false false false false false false, check_6d3113ccfabc_23 false false false false false false false true, check_6d3113ccfabc_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第二十五条　房地产经纪机构及其分支机构应当自领取营业执照之日起三十日内，通过房地产经纪服务平台向企业登记注册地的区房屋主管部门办理备案手续。
房地产经纪机构及其分支机构变更或者终止的，应当自变更或者终止之日起三十日内，办理备案变更或者注销手续。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_6d3113ccfabc_25 := remaining .day 30
theorem rule_6d3113ccfabc_25 (used : Nat) :
    (∃ r : Int, check_6d3113ccfabc_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d3113ccfabc_25 .day 29, check_6d3113ccfabc_25 .day 30, check_6d3113ccfabc_25 .day 31, check_6d3113ccfabc_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第二十七条　房地产经纪机构与委托人签订房屋出租经纪服务合同，应当查看委托出租的房屋及房屋权属证书、委托人的身份证明等有关资料，并编制房屋状况说明书。经委托人书面同意后，方可对外发布相应的房源信息。
房地产经纪机构发布房源信息、推荐房源，应当真实。已成交或者撤销委托的房源信息，应当在五个工作日内予以撤销。
房地产经纪机构与委托人签订房屋承租经纪服务合同，应当查看委托人的身份证明等有关资料。
工作日数余量 · 「五个工作日内」
-/
def check_6d3113ccfabc_27 := remaining .workday 5
theorem rule_6d3113ccfabc_27 (used : Nat) :
    (∃ r : Int, check_6d3113ccfabc_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6d3113ccfabc_27 .workday 4, check_6d3113ccfabc_27 .workday 5, check_6d3113ccfabc_27 .workday 6, check_6d3113ccfabc_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第三十条　房地产经纪机构及其从业人员不得有下列行为：
（一）为依法不得出租的房屋提供经纪服务；
（二）赚取租金差价；
（三）冒用出租人或者承租人名义签订住房租赁合同；
（四）代收代付租金、押金；
（五）违规提供金融产品和服务；
（六）强制代办住房公积金提取等服务并额外收取费用；
（七）泄露或者不当处理租赁当事人的个人信息或者商业秘密；
（八）法律、法规禁止的其他行为。
禁止行为 · 「房地产经纪机构及其从业人员不得有下列行为：」
-/
def check_6d3113ccfabc_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6d3113ccfabc_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6d3113ccfabc_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6d3113ccfabc_30, and_assoc]
example : (check_6d3113ccfabc_30 false false false false false false false false, check_6d3113ccfabc_30 false false false false false false false true, check_6d3113ccfabc_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第四十六条　违反本条例第九条第二款规定，将违规改建的房间作为最小出租单位出租，或者将厨房、卫生间、阳台、地下储藏室以及其他非居住空间单独出租用于居住的，由区房屋主管部门责令限期改正；逾期不改的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6d3113ccfabc_46 := inBand 500000 3000000
theorem rule_6d3113ccfabc_46 (fen : Nat) :
    check_6d3113ccfabc_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6d3113ccfabc_46 499999, check_6d3113ccfabc_46 500000, check_6d3113ccfabc_46 3000000, check_6d3113ccfabc_46 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第四十八条　违反本条例第十六条、第二十五条第一款规定未报送开业信息，或者未办理备案手续的，由区房屋主管部门责令限期改正；逾期不改的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6d3113ccfabc_48 := inBand 1000000 3000000
theorem rule_6d3113ccfabc_48 (fen : Nat) :
    check_6d3113ccfabc_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6d3113ccfabc_48 999999, check_6d3113ccfabc_48 1000000, check_6d3113ccfabc_48 3000000, check_6d3113ccfabc_48 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第四十九条　违反本条例规定，有下列情形之一的，由区房屋主管部门责令限期改正；逾期不改的，处一千元以上一万元以下罚款：
（一）未依照本条例第十七条、第二十八条第一款规定公示有关信息的；
（二）未依照本条例第十八条第三款规定实行实名登记、全员入库的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6d3113ccfabc_49 := inBand 100000 1000000
theorem rule_6d3113ccfabc_49 (fen : Nat) :
    check_6d3113ccfabc_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6d3113ccfabc_49 99999, check_6d3113ccfabc_49 100000, check_6d3113ccfabc_49 1000000, check_6d3113ccfabc_49 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十一条　违反本条例第二十一条、第二十九条规定，未办理住房租赁合同登记备案的，由区房屋主管部门责令限期改正；逾期不改的，处一千元以上一万元以下罚款。
违反本条例第二十一条、第二十九条规定，办理住房租赁合同登记备案提交虚假材料的，由区房屋主管部门责令限期改正，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6d3113ccfabc_51 := inBand 100000 1000000
theorem rule_6d3113ccfabc_51 (fen : Nat) :
    check_6d3113ccfabc_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6d3113ccfabc_51 99999, check_6d3113ccfabc_51 100000, check_6d3113ccfabc_51 1000000, check_6d3113ccfabc_51 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十二条　违反本条例第二十二条规定，住房租赁企业未开立住房租赁资金监管专用账户，或者未将规定资金存入监管专用账户的，由区房屋主管部门责令限期改正；逾期不改的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_6d3113ccfabc_52 := inBand 2000000 10000000
theorem rule_6d3113ccfabc_52 (fen : Nat) :
    check_6d3113ccfabc_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_6d3113ccfabc_52 1999999, check_6d3113ccfabc_52 2000000, check_6d3113ccfabc_52 10000000, check_6d3113ccfabc_52 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_6d3113ccfabc_56 := reached 20240901
theorem rule_6d3113ccfabc_56 (d : Nat) (h : check_6d3113ccfabc_56 d) (later : Nat) (le : d ≤ later) :
    check_6d3113ccfabc_56 later := reached_later h le
example : ¬ check_6d3113ccfabc_56 20240831 ∧ check_6d3113ccfabc_56 20240901 := by
  unfold check_6d3113ccfabc_56 reached
  decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第三十八条　供水单位应当符合下列条件：
（一）依法取得取水许可证、卫生许可证；
（二）有符合标准的供水水源和制水、输配水设施；
（三）具备与供水规模相适应的原水和供水水质检测能力及应急处理能力；
（四）从事净水、水泵运行、水质检测等岗位的人员，应当按照国家有关规定经健康体检和专业培训合格，持证上岗；
（五）有健全的管理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「供水单位应当符合下列条件：」
-/
def check_91bbf04d9f30_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_91bbf04d9f30_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_91bbf04d9f30_38 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_91bbf04d9f30_38, and_assoc]
example : (check_91bbf04d9f30_38 true true true true true true, check_91bbf04d9f30_38 true true true true true false, check_91bbf04d9f30_38 false true true true true true) =
    (true, false, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第四十七条　用户或者供水单位对结算水表计量准确度有异议的，可以向市场监督管理部门申请仲裁检定，另一方应当予以配合。经法定计量检定机构检定，水表误差率超过国家规定标准的，供水单位应当负责更换水表，支付检验费和相关费用；水表误差率未超过国家规定标准的，由异议提出方承担检验费和相关费用。
用户发现结算水表损坏的，应当及时告知供水单位；供水单位应当在三日内予以维修或者更换。因供水单位未及时维修、更换水表造成水表计量数增加或者用水量无法计算的，由供水单位负担有关水费。
因用户原因造成结算水表损坏不能正常计量的，供水单位可以按照前十二个月的平均用水量计算用水量。
日数余量 · 「三日内」
-/
def check_91bbf04d9f30_47 := remaining .day 3
theorem rule_91bbf04d9f30_47 (used : Nat) :
    (∃ r : Int, check_91bbf04d9f30_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_91bbf04d9f30_47 .day 2, check_91bbf04d9f30_47 .day 3, check_91bbf04d9f30_47 .day 4, check_91bbf04d9f30_47 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十五条　违反本条例第十三条规定，建设单位未按照一户一结算水表、水表出户要求建设居民住宅供水设施的，由区水行政主管部门责令限期改造；逾期不改造的，处十万元以上十五万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_91bbf04d9f30_55 := inBand 10000000 15000000
theorem rule_91bbf04d9f30_55 (fen : Nat) :
    check_91bbf04d9f30_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_91bbf04d9f30_55 9999999, check_91bbf04d9f30_55 10000000, check_91bbf04d9f30_55 15000000, check_91bbf04d9f30_55 15000001) =
    (false, true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十六条　供水单位违反本条例第十六条第一款、第二十一条第二款、第三十九条第四项规定，有下列情形之一的，由水行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款：
（一）未按规定设置公共消火栓的；
（二）未向行政主管部门报告水质异常情况的；
（三）未按规定安装、检定、维修、更换结算水表的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_91bbf04d9f30_56 := inBand 5000000 10000000
theorem rule_91bbf04d9f30_56 (fen : Nat) :
    check_91bbf04d9f30_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_91bbf04d9f30_56 4999999, check_91bbf04d9f30_56 5000000, check_91bbf04d9f30_56 10000000, check_91bbf04d9f30_56 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十七条　违反本条例第二十五条第二款第一项、第二项规定的，由区水行政主管部门处三万元以上五万元以下罚款；造成危害后果的，处五万元以上十万元以下罚款。
违反本条例第二十五条第二款第三项规定的，由区水行政主管部门责令限期改正，给予警告；逾期不改正的，处三千元以上五千元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_91bbf04d9f30_57 := inBand 3000000 5000000
theorem rule_91bbf04d9f30_57 (fen : Nat) :
    check_91bbf04d9f30_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_91bbf04d9f30_57 2999999, check_91bbf04d9f30_57 3000000, check_91bbf04d9f30_57 5000000, check_91bbf04d9f30_57 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十八条　供水单位违反本条例第三十四条第二款规定，未制定供水应急预案或者发生突发事件时未及时采取措施的，由水行政主管部门责令限期改正；逾期不改正的，处十万元以上十五万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_91bbf04d9f30_58 := inBand 10000000 15000000
theorem rule_91bbf04d9f30_58 (fen : Nat) :
    check_91bbf04d9f30_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_91bbf04d9f30_58 9999999, check_91bbf04d9f30_58 10000000, check_91bbf04d9f30_58 15000000, check_91bbf04d9f30_58 15000001) =
    (false, true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十九条　违反本条例第五十一条第二款规定，未经验收或者验收不合格，擅自将二次供水设施与公共供水管网连接使用的，由区水行政主管部门责令限期改正；逾期不改正或者造成严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_91bbf04d9f30_59 := inBand 5000000 10000000
theorem rule_91bbf04d9f30_59 (fen : Nat) :
    check_91bbf04d9f30_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_91bbf04d9f30_59 4999999, check_91bbf04d9f30_59 5000000, check_91bbf04d9f30_59 10000000, check_91bbf04d9f30_59 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第六十条　违反本条例第五十三条第一款规定，二次供水设施管理单位未按规定进行水质检测的，由区水行政主管部门责令限期改正，给予警告，逾期未改正的处三万元以上五万元以下罚款；二次供水设施管理单位未按规定清洗消毒储水设施的，由区水行政主管部门责令限期改正，给予警告，并处三万元以上五万元以下罚款，造成水质不符合国家标准或者其他严重后果的处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_91bbf04d9f30_60 := inBand 5000000 10000000
theorem rule_91bbf04d9f30_60 (fen : Nat) :
    check_91bbf04d9f30_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_91bbf04d9f30_60 4999999, check_91bbf04d9f30_60 5000000, check_91bbf04d9f30_60 10000000, check_91bbf04d9f30_60 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文
第三十一条　科技中介服务机构及其从业人员故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由相关部门依照管理职责责令改正，给予警告，没收违法所得，并处二万元以上十万元以下罚款；情节严重的，由相关部门依法吊销许可证件。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ce65f8a77d3f_31 := inBand 2000000 10000000
theorem rule_ce65f8a77d3f_31 (fen : Nat) :
    check_ce65f8a77d3f_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ce65f8a77d3f_31 1999999, check_ce65f8a77d3f_31 2000000, check_ce65f8a77d3f_31 10000000, check_ce65f8a77d3f_31 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文
第二十七条　本办法自2017年6月1日起施行。
施行日 · 「本办法自2017年6月1日起施行。」
-/
def check_c3fad2fc045b_27 := reached 20170601
theorem rule_c3fad2fc045b_27 (d : Nat) (h : check_c3fad2fc045b_27 d) (later : Nat) (le : d ≤ later) :
    check_c3fad2fc045b_27 later := reached_later h le
example : ¬ check_c3fad2fc045b_27 20170531 ∧ check_c3fad2fc045b_27 20170601 := by
  unfold check_c3fad2fc045b_27 reached
  decide

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文
第七条　举办大型订货会、展览（销）会、物资交流会和大型文娱体育活动及其他商贸、文化、抽奖等大型活动和飞行器、驾车跨越等危险性较大的活动，除应经有关部门批准外，还应在举办前十日报区以上公安机关会同有关部门勘察现场，制定安全保卫措施，核定、落实必要的治安保卫力量。
公安机关接到申报后五日内应作出答复，逾期不答复的，视为同意。
日数余量 · 「五日内」
-/
def check_b4bce7cf6378_7 := remaining .day 5
theorem rule_b4bce7cf6378_7 (used : Nat) :
    (∃ r : Int, check_b4bce7cf6378_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b4bce7cf6378_7 .day 4, check_b4bce7cf6378_7 .day 5, check_b4bce7cf6378_7 .day 6, check_b4bce7cf6378_7 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第七条　重点管理区内个人养犬每户限养一只。所养犬只繁殖幼犬的，养犬人应当自犬只出生之日起六十日内，将超出限养数量的犬只自行妥善处理或者送交犬只收容、留检场所。
重点管理区内治安保卫重点单位可以饲养护卫用途的犬只，其他单位禁止养犬。
鼓励养犬人对饲养的犬只实施绝育。
日数余量 · 「自犬只出生之日起六十日内」
-/
def check_c6901a439bd2_7 := remaining .day 60
theorem rule_c6901a439bd2_7 (used : Nat) :
    (∃ r : Int, check_c6901a439bd2_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c6901a439bd2_7 .day 59, check_c6901a439bd2_7 .day 60, check_c6901a439bd2_7 .day 61, check_c6901a439bd2_7 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第十六条　本市实行犬只狂犬病强制免疫制度。
养犬人应当定期为犬只进行狂犬病免疫，并承担免疫费用。
养犬人应当自犬只出生满九十日起十五日内，或者自取得未免疫犬只之日起十五日内，或者犬只免疫有效期届满前，携带犬只到动物诊疗机构进行狂犬病免疫接种。
动物诊疗机构应当依法取得许可，对符合免疫条件的犬只接种狂犬病疫苗，发放省农业农村主管部门监制的狂犬病免疫证明，并及时将免疫信息录入养犬管理信息系统。
农业农村主管部门应当加强对狂犬病免疫证明发放、免疫信息录入的监督管理。
日数余量 · 「自取得未免疫犬只之日起十五日内」
-/
def check_c6901a439bd2_16 := remaining .day 15
theorem rule_c6901a439bd2_16 (used : Nat) :
    (∃ r : Int, check_c6901a439bd2_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6901a439bd2_16 .day 14, check_c6901a439bd2_16 .day 15, check_c6901a439bd2_16 .day 16, check_c6901a439bd2_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第十七条　本市实行养犬登记制度。
养犬人应当自取得狂犬病免疫证明之日起十五日内办理养犬登记。登记有效期为一年。
养犬人应当在养犬登记证有效期届满前十五日内，携带养犬登记证、狂犬病免疫证明办理延续登记。
从境外进口的犬只，在办理养犬登记时，应当提供海关出具的入境货物检验检疫证明。旅客携带入境的犬只，应当提供狂犬病免疫证明。
日数余量 · 「自取得狂犬病免疫证明之日起十五日内」
-/
def check_c6901a439bd2_17 := remaining .day 15
theorem rule_c6901a439bd2_17 (used : Nat) :
    (∃ r : Int, check_c6901a439bd2_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6901a439bd2_17 .day 14, check_c6901a439bd2_17 .day 15, check_c6901a439bd2_17 .day 16, check_c6901a439bd2_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第二十一条　公安机关应当自受理养犬登记申请之日起五个工作日内完成审核。符合登记条件的，应当予以登记，发放养犬登记证，为犬只植入电子身份标识或者进行生物技术识别，并开展依法文明养犬宣传教育；不符合登记条件的，书面说明理由，并告知申请人十五日内将犬只自行处理或者送交犬只收容、留检场所。确有特殊情况，公安机关可以延长五个工作日作出是否登记的决定。
工作日数余量 · 「自受理养犬登记申请之日起五个工作日内」
-/
def check_c6901a439bd2_21 := remaining .workday 5
theorem rule_c6901a439bd2_21 (used : Nat) :
    (∃ r : Int, check_c6901a439bd2_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c6901a439bd2_21 .workday 4, check_c6901a439bd2_21 .workday 5, check_c6901a439bd2_21 .workday 6, check_c6901a439bd2_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第二十二条　养犬登记证载明的养犬人姓名或者单位名称、联系方式、养犬地址等信息发生变更的，养犬人应当自信息变更之日起十五日内办理变更登记。
养犬登记证、狂犬病免疫证明、犬只电子身份标识损毁或者遗失的，养犬人应当及时申请补办或者补植。
登记的犬只死亡、丢失的，养犬人应当在三十日内办理注销登记手续。未办理注销登记手续的，不得再次养犬。
禁止骗领、伪造、变造、冒用、买卖养犬登记证、狂犬病免疫证明。
日数余量 · 「自信息变更之日起十五日内」
-/
def check_c6901a439bd2_22 := remaining .day 15
theorem rule_c6901a439bd2_22 (used : Nat) :
    (∃ r : Int, check_c6901a439bd2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6901a439bd2_22 .day 14, check_c6901a439bd2_22 .day 15, check_c6901a439bd2_22 .day 16, check_c6901a439bd2_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第三十九条　违反本条例第五条规定，饲养犬只的，由公安机关责令限期改正；逾期不改正的，处五百元以上一千元以下罚款，并可以没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c6901a439bd2_39 := inBand 50000 100000
theorem rule_c6901a439bd2_39 (fen : Nat) :
    check_c6901a439bd2_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c6901a439bd2_39 49999, check_c6901a439bd2_39 50000, check_c6901a439bd2_39 100000, check_c6901a439bd2_39 100001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十二条　违反本条例第十六条规定，未对犬只进行狂犬病免疫的，由农业农村主管部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，并由农业农村主管部门委托动物诊疗机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c6901a439bd2_42 := inBand 20000 100000
theorem rule_c6901a439bd2_42 (fen : Nat) :
    check_c6901a439bd2_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6901a439bd2_42 19999, check_c6901a439bd2_42 20000, check_c6901a439bd2_42 100000, check_c6901a439bd2_42 100001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十三条　违反本条例第十七条、第二十三条规定，无证养犬的，由公安机关责令限期改正；逾期不改正的，对单位处一千元以上三千元以下罚款，对个人处二百元以上一千元以下罚款，并可以没收犬只。
违反本条例第二十二条第一款、第二款规定，养犬登记证信息发生变更未办理变更登记的，损毁、遗失养犬登记证、狂犬病免疫证明、犬只电子身份标识不及时补办或者补植的，由公安机关责令限期改正；逾期不改正的，对单位处五百元罚款，对个人处二百元罚款。
违反本条例第二十二条第四款规定，骗领、伪造、变造、冒用或者买卖养犬登记证、狂犬病免疫证明的，由公安机关予以收缴，对单位处一千元以上三千元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c6901a439bd2_43 := inBand 20000 100000
theorem rule_c6901a439bd2_43 (fen : Nat) :
    check_c6901a439bd2_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6901a439bd2_43 19999, check_c6901a439bd2_43 20000, check_c6901a439bd2_43 100000, check_c6901a439bd2_43 100001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十四条　违反本条例第二十四条第一项、第二项、第七项和第二十五条第一项、第二项、第三项规定，未按规定饲养、管理犬只的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节严重的，没收犬只。
违反本条例第二十四条第三项、第四项规定，放任犬吠干扰他人正常生活或者放任、驱使犬只恐吓、伤害他人的，由公安机关依法给予治安管理处罚。放任、驱使犬只伤害他人的，由公安机关没收犬只。
违反本条例第二十四条第五项、第三十五条第二款规定，虐待犬只的，出售领养的犬只的，由公安机关收容犬只，吊销养犬登记证，并处五百元以上一千元以下罚款；遗弃犬只的，由公安机关依法处理。
违反本条例第二十五条第四项规定，未即时清理犬只排泄物的，由城市管理执法部门责令改正，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c6901a439bd2_44 := inBand 5000 20000
theorem rule_c6901a439bd2_44 (fen : Nat) :
    check_c6901a439bd2_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c6901a439bd2_44 4999, check_c6901a439bd2_44 5000, check_c6901a439bd2_44 20000, check_c6901a439bd2_44 20001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十五条　违反本条例第二十六条规定，携犬进入犬只禁入场所的，由公安机关责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c6901a439bd2_45 := inBand 20000 100000
theorem rule_c6901a439bd2_45 (fen : Nat) :
    check_c6901a439bd2_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6901a439bd2_45 19999, check_c6901a439bd2_45 20000, check_c6901a439bd2_45 100000, check_c6901a439bd2_45 100001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十六条　违反本条例第二十八条规定，养犬人或者携犬人在犬只伤人后未立即将被伤害人送至医疗机构诊治或者未先行垫付医疗费用的，由公安机关留检犬只，吊销养犬登记证，并处一千元以上五千元以下罚款。未将伤人犬只送至犬只留检场所的，由公安机关责令改正；拒不改正的，留检犬只，并处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c6901a439bd2_46 := inBand 100000 500000
theorem rule_c6901a439bd2_46 (fen : Nat) :
    check_c6901a439bd2_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c6901a439bd2_46 99999, check_c6901a439bd2_46 100000, check_c6901a439bd2_46 500000, check_c6901a439bd2_46 500001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第四十七条　违反本条例第三十七条第一款第四项规定，将犬只带出经营场所的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节严重的，收容犬只。
违反本条例第三十七条第二款规定，举办相关涉犬活动未提前备案的，由公安机关予以警告，责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c6901a439bd2_47 := inBand 50000 100000
theorem rule_c6901a439bd2_47 (fen : Nat) :
    check_c6901a439bd2_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c6901a439bd2_47 49999, check_c6901a439bd2_47 50000, check_c6901a439bd2_47 100000, check_c6901a439bd2_47 100001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第五十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_c6901a439bd2_51 := reached 20260101
theorem rule_c6901a439bd2_51 (d : Nat) (h : check_c6901a439bd2_51 d) (later : Nat) (le : d ≤ later) :
    check_c6901a439bd2_51 later := reached_later h le
example : ¬ check_c6901a439bd2_51 20251231 ∧ check_c6901a439bd2_51 20260101 := by
  unfold check_c6901a439bd2_51 reached
  decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第五十条　养老服务组织应当在提供服务或者收住老年人之后十个工作日内，向市、区民政主管部门备案。备案信息发生变化的，应当及时报市、区民政主管部门变更。
工作日数余量 · 「十个工作日内」
-/
def check_44df46b30abd_50 := remaining .workday 10
theorem rule_44df46b30abd_50 (used : Nat) :
    (∃ r : Int, check_44df46b30abd_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_44df46b30abd_50 .workday 9, check_44df46b30abd_50 .workday 10, check_44df46b30abd_50 .workday 11, check_44df46b30abd_50 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第七十四条　养老服务组织和个人擅自改变根据规划建设、配置的养老服务设施使用性质的，由相关部门责令限期改正；拒不改正或者情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_44df46b30abd_74 := inBand 1000000 3000000
theorem rule_44df46b30abd_74 (fen : Nat) :
    check_44df46b30abd_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_44df46b30abd_74 999999, check_44df46b30abd_74 1000000, check_44df46b30abd_74 3000000, check_44df46b30abd_74 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第七十五条　侵占、损坏、擅自拆除配套养老服务设施的，由民政主管部门责令限期改正；拒不改正的，责令退回补助资金和有关费用，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_44df46b30abd_75 := inBand 1000000 3000000
theorem rule_44df46b30abd_75 (fen : Nat) :
    check_44df46b30abd_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_44df46b30abd_75 999999, check_44df46b30abd_75 1000000, check_44df46b30abd_75 3000000, check_44df46b30abd_75 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第七十六条　养老机构未按照规定预防和处置突发事件的，由民政主管部门责令改正；拒不改正或者情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_44df46b30abd_76 := inBand 1000000 3000000
theorem rule_44df46b30abd_76 (fen : Nat) :
    check_44df46b30abd_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_44df46b30abd_76 999999, check_44df46b30abd_76 1000000, check_44df46b30abd_76 3000000, check_44df46b30abd_76 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第七十七条　养老机构暂停、终止养老服务前未按照规定提交安置方案，或者暂停、终止养老服务后未妥善安置入住老年人的，由民政主管部门责令改正；拒不改正或者情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_44df46b30abd_77 := inBand 1000000 3000000
theorem rule_44df46b30abd_77 (fen : Nat) :
    check_44df46b30abd_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_44df46b30abd_77 999999, check_44df46b30abd_77 1000000, check_44df46b30abd_77 3000000, check_44df46b30abd_77 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第八十二条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_44df46b30abd_82 := reached 20250801
theorem rule_44df46b30abd_82 (d : Nat) (h : check_44df46b30abd_82 d) (later : Nat) (le : d ≤ later) :
    check_44df46b30abd_82 later := reached_later h le
example : ¬ check_44df46b30abd_82 20250731 ∧ check_44df46b30abd_82 20250801 := by
  unfold check_44df46b30abd_82 reached
  decide

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文
第二十七条　有下列行为之一的，由公安部门按照《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》、《废旧金属收购业治安管理办法》等有关法律、法规的规定予以处罚：
（一）未向公安部门备案而从事生产性废旧金属收购业务的；
（二）回收明知是公安部门通报寻查的赃物或者有赃物嫌疑的物品以及其他禁止回收的物品的；
（三）回收无报废证明的生产性废旧金属和废旧市政公用设施的；
（四）回收生产性废旧金属时未按照规定登记，未按期向公安部门报送登记资料的；
（五）再生资源回收站（点）不符合消防规定，在回收易燃物品的经营场所内使用明火的。
任一情形 · 「有下列行为之一的，由公安部门按照《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》、《废旧金属收购业治安管理办法》等有关法律、法规的规定予以处罚：」
-/
def check_365204189779_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_365204189779_27 (x1 x2 x3 x4 x5 : Bool) :
    check_365204189779_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_365204189779_27, and_assoc]
example : (check_365204189779_27 false false false false false, check_365204189779_27 false false false false true, check_365204189779_27 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第十八条　拖拉机、联合收割机等国家规定实行牌证管理的自走式农业机械，其购买者应当申请登记；其他农业机械购买者应当进行备案。登记、备案事项由所在区农业机械安全监督管理机构受理；所在区未设农业机械安全监督管理机构的，由市农业机械安全监督管理机构受理。
农业机械安全监督管理机构应当自受理登记申请之日起五个工作日内完成申请事项审查工作，对符合国家规定条件且经安全技术检验合格的，予以登记并发给登记证书、号牌和行驶证；对不符合国家规定条件或者经安全技术检验不合格的，向申请人说明不予登记的理由。申请登记的农业机械在出厂时经检验符合国家安全技术标准、获得检验合格证的，免予安全技术检验。
牌证类农业机械的登记范围按照国家法律和行政法规的规定执行。牌证类农业机械登记后，应当每年接受一次安全技术检验。经检验合格的，由农业机械安全监督管理机构发给检验合格标志；未经检验或者经检验不合格的，不得继续使用。
工作日数余量 · 「自受理登记申请之日起五个工作日内」
-/
def check_e964c7842c5b_18 := remaining .workday 5
theorem rule_e964c7842c5b_18 (used : Nat) :
    (∃ r : Int, check_e964c7842c5b_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e964c7842c5b_18 .workday 4, check_e964c7842c5b_18 .workday 5, check_e964c7842c5b_18 .workday 6, check_e964c7842c5b_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第二十二条　农业机械化主管部门建立举报、投诉受理制度，设立举报、投诉电话或者监督信箱。对农业机械生产者、销售者、维修者、作业者违反本办法规定行为的举报或者投诉，自受理之日起三十个工作日内调查处理完毕，情况复杂的，调查处理时间可以适当延长，但延长时间不得超过十五个工作日；对依法属于其他部门处理的，及时移送。
工作日数余量 · 「自受理之日起三十个工作日内」
-/
def check_e964c7842c5b_22 := remaining .workday 30
theorem rule_e964c7842c5b_22 (used : Nat) :
    (∃ r : Int, check_e964c7842c5b_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_e964c7842c5b_22 .workday 29, check_e964c7842c5b_22 .workday 30, check_e964c7842c5b_22 .workday 31, check_e964c7842c5b_22 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文
第十四条　本条例自2019年4月15日起施行。
施行日 · 「本条例自2019年4月15日起施行。」
-/
def check_e756dbbe1a81_14 := reached 20190415
theorem rule_e756dbbe1a81_14 (d : Nat) (h : check_e756dbbe1a81_14 d) (later : Nat) (le : d ≤ later) :
    check_e756dbbe1a81_14 later := reached_later h le
example : ¬ check_e756dbbe1a81_14 20190414 ∧ check_e756dbbe1a81_14 20190415 := by
  unfold check_e756dbbe1a81_14 reached
  decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第四十三条　禁止下列危害和影响优秀历史建筑安全和景观的行为：
（一）擅自拆改围墙，改变建筑外墙材料和色彩，在建筑外墙上增设、拆改门窗，改变建筑造型和风格；
（二）损坏承重结构、危害建筑安全；
（三）违法搭建建（构）筑物；
（四）在建筑内生产、储存、经营易燃、易爆、剧毒、放射性和腐蚀性等危险物品；
（五）违反城市容貌管理规定，堆放、晾晒、吊挂有碍建筑风貌的物品；
（六）其他危害和影响优秀历史建筑安全和景观的行为。
禁止行为 · 「禁止下列危害和影响优秀历史建筑安全和景观的行为：」
-/
def check_a8199ea501d2_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a8199ea501d2_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a8199ea501d2_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a8199ea501d2_43, and_assoc]
example : (check_a8199ea501d2_43 false false false false false false, check_a8199ea501d2_43 false false false false false true, check_a8199ea501d2_43 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第四十九条　违反本条例规定，擅自设置、移动、涂改、损毁历史文化风貌街区保护标志的，由规划主管部门责令限期改正或者恢复原状，并可处五百元以上二千元以下的罚款。
擅自设置、移动、涂改或者损毁优秀历史建筑保护标志的，由房屋主管部门按照本条第一款的规定予以处罚。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_a8199ea501d2_49 := inBand 50000 200000
theorem rule_a8199ea501d2_49 (fen : Nat) :
    check_a8199ea501d2_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a8199ea501d2_49 49999, check_a8199ea501d2_49 50000, check_a8199ea501d2_49 200000, check_a8199ea501d2_49 200001) =
    (false, true, true, false) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第五十一条　违反本条例规定，未经批准或者未按照批准的要求，对优秀历史建筑进行维修或者装饰装修的，由房屋主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a8199ea501d2_51 := inBand 5000000 10000000
theorem rule_a8199ea501d2_51 (fen : Nat) :
    check_a8199ea501d2_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a8199ea501d2_51 4999999, check_a8199ea501d2_51 5000000, check_a8199ea501d2_51 10000000, check_a8199ea501d2_51 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第五十二条　违反本条例规定，擅自改变优秀历史建筑保护图则规定用途的，由房屋主管部门责令限期改正；造成严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a8199ea501d2_52 := inBand 5000000 10000000
theorem rule_a8199ea501d2_52 (fen : Nat) :
    check_a8199ea501d2_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a8199ea501d2_52 4999999, check_a8199ea501d2_52 5000000, check_a8199ea501d2_52 10000000, check_a8199ea501d2_52 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第五十三条　违反本条例第四十三条第一项、第二项规定的，由房屋主管部门责令限期改正、恢复原状；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
违反本条例第四十三条第三项、第四项和第五项规定的，由城管、公安、环保等部门按照各自职责依法予以处理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a8199ea501d2_53 := inBand 5000000 10000000
theorem rule_a8199ea501d2_53 (fen : Nat) :
    check_a8199ea501d2_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a8199ea501d2_53 4999999, check_a8199ea501d2_53 5000000, check_a8199ea501d2_53 10000000, check_a8199ea501d2_53 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第五十四条　违反本条例规定，擅自迁移、拆除优秀历史建筑的，由房屋主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并对单位处二十万元以上五十万元以下的罚款，对个人处十万元以上二十万元以下的罚款；逾期不恢复原状或者不采取其他补救措施的，房屋主管部门可以依法申请人民法院强制执行，移送有关部门追究单位主要负责人和直接责任人员责任；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_a8199ea501d2_54 := inBand 20000000 50000000
theorem rule_a8199ea501d2_54 (fen : Nat) :
    check_a8199ea501d2_54 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a8199ea501d2_54 19999999, check_a8199ea501d2_54 20000000, check_a8199ea501d2_54 50000000, check_a8199ea501d2_54 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文
第十九条　禁止下列损害古树、名木和古树后续资源的行为：
（一）刻划钉钉、缠绕绳索、攀树折枝、剥损树皮；
（二）利用树干做支撑物；
（三）擅自采摘果实；
（四）损坏古树、名木和古树后续资源的支撑、围栏、避雷针、标牌或者排水沟等相关保护设施；
（五）其他损害古树、名木和古树后续资源的行为。
禁止行为 · 「禁止下列损害古树、名木和古树后续资源的行为：」
-/
def check_c600f3dcce7b_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c600f3dcce7b_19 (x1 x2 x3 x4 x5 : Bool) :
    check_c600f3dcce7b_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c600f3dcce7b_19, and_assoc]
example : (check_c600f3dcce7b_19 false false false false false, check_c600f3dcce7b_19 false false false false true, check_c600f3dcce7b_19 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文
第二十五条　违反下列规定，由古树名木行政主管部门责令限期改正；逾期不改正的，处以三百元以上三千元以下罚款；造成树木死亡的，按每株三千元以上五万元以下的标准处以罚款：
（一）违反本条例第十九条规定，损害古树、名木或者古树后续资源的；
（二）危害古树、名木或者古树后续资源正常生长的；
（三）建设单位未按照保护要求实施保护的；
（四）不按照养护技术标准进行养护的。
个人所有的古树、名木和古树后续资源养护责任人不履行有关养护责任，并违反前款（一）、（二）、（四）项规定的，由市古树名木行政主管部门进行批评教育，并责令改正；逾期不改正，造成严重后果的，处以一百元以上一千元以下罚款；造成树木死亡的，处以一万元罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_c600f3dcce7b_25 := inBand 30000 300000
theorem rule_c600f3dcce7b_25 (fen : Nat) :
    check_c600f3dcce7b_25 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_c600f3dcce7b_25 29999, check_c600f3dcce7b_25 30000, check_c600f3dcce7b_25 300000, check_c600f3dcce7b_25 300001) =
    (false, true, true, false) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第四十六条　违反本条例规定，建设单位有下列行为之一的，由自然资源主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，处十万元以上五十万元以下罚款：
（一）未按照第二十一条规定对地质灾害易发区内的工程建设项目进行地质灾害危险性评估的；
（二）违反第二十二条规定，配套的地质灾害防治工程未经验收或者经验收不合格，主体工程投入生产或者使用的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e1a445aef35f_46 := inBand 10000000 50000000
theorem rule_e1a445aef35f_46 (fen : Nat) :
    check_e1a445aef35f_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e1a445aef35f_46 9999999, check_e1a445aef35f_46 10000000, check_e1a445aef35f_46 50000000, check_e1a445aef35f_46 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第四十七条　违反本条例第二十七条第三款规定，在地质灾害危险区内进行爆破、削坡、采矿、工程建设以及其他可能引发或者加剧地质灾害的活动的，由自然资源主管部门责令停止违法行为，对单位处五万元以上二十万元以下罚款，对个人处一万元以上五万元以下罚款。
违反本条例第二十七条第三款规定，在地质灾害危险区内抽取地下水的，由水行政主管部门责令停止违法行为，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e1a445aef35f_47 := inBand 5000000 20000000
theorem rule_e1a445aef35f_47 (fen : Nat) :
    check_e1a445aef35f_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e1a445aef35f_47 4999999, check_e1a445aef35f_47 5000000, check_e1a445aef35f_47 20000000, check_e1a445aef35f_47 20000001) =
    (false, true, true, false) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第四十八条　违反本条例第三十三条第一款规定，对生产经营（含工程建设）等人为活动引发的地质灾害不予治理的，由自然资源主管部门责令限期治理；逾期不治理或者治理不符合要求的，由自然资源主管部门组织治理，所需费用由责任人承担，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e1a445aef35f_48 := inBand 10000000 50000000
theorem rule_e1a445aef35f_48 (fen : Nat) :
    check_e1a445aef35f_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e1a445aef35f_48 9999999, check_e1a445aef35f_48 10000000, check_e1a445aef35f_48 50000000, check_e1a445aef35f_48 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第四十九条　违反本条例第四十一条规定，对已列入地质遗迹名录、尚未纳入自然保护地管理保护的地质遗迹造成破坏的，由自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施；情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e1a445aef35f_49 := inBand 100000 1000000
theorem rule_e1a445aef35f_49 (fen : Nat) :
    check_e1a445aef35f_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e1a445aef35f_49 99999, check_e1a445aef35f_49 100000, check_e1a445aef35f_49 1000000, check_e1a445aef35f_49 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第四十四条　城乡规划主管部门提出的用地性质、容积率等规划条件在土地出让后不得擅自变更。有下列情形之一，确需变更的，应当按照国家、省和本市规定的程序办理变更手续：
（一）因城市总体规划或者控制性详细规划修改造成建设用地使用条件发生变化的；
（二）因城乡基础设施、公共服务设施、公共安全设施、生态环境建设或者文物保护单位、优秀历史建筑保护需要导致建设用地面积、范围或者相关建设条件发生变化的；
（三）因城市功能提升需要增加公共建筑功能的；
（四）因保障性住房建设需要的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，确需变更的，应当按照国家、省和本市规定的程序办理变更手续：」
-/
def check_052e8e0f0cf3_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_052e8e0f0cf3_44 (x1 x2 x3 x4 x5 : Bool) :
    check_052e8e0f0cf3_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_052e8e0f0cf3_44, and_assoc]
example : (check_052e8e0f0cf3_44 false false false false false, check_052e8e0f0cf3_44 false false false false true, check_052e8e0f0cf3_44 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第五十三条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业、村民住宅等建设的，申请人应当持有关材料向所在地的乡（镇）人民政府、街道办事处申请办理乡村建设规划许可证。
乡（镇）人民政府、街道办事处应当自受理申请之日起十日内提出初审意见，报区城乡规划主管部门审查。区城乡规划主管部门应当自收到初审意见之日起十日内作出建设规划许可决定；符合条件的，核发乡村建设规划许可证。
利用原有宅基地进行住宅建设的，区城乡规划主管部门可以委托乡（镇）人民政府、街道办事处自受理申请之日起十日内作出建设规划许可决定。
乡、村庄规划区的具体范围在乡规划、村庄规划中划定。
日数余量 · 「自收到初审意见之日起十日内」
-/
def check_052e8e0f0cf3_53 := remaining .day 10
theorem rule_052e8e0f0cf3_53 (used : Nat) :
    (∃ r : Int, check_052e8e0f0cf3_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_052e8e0f0cf3_53 .day 9, check_052e8e0f0cf3_53 .day 10, check_052e8e0f0cf3_53 .day 11, check_052e8e0f0cf3_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第五十七条　单位和个人有权依法举报、控告违反城乡规划的行为。对举报、控告有功的单位或者个人，市、区人民政府应当予以奖励。
城乡规划主管部门和承担查处违法建设职责的部门应当设立、公布举报电话、电子信箱等，并在接到举报、控告之日起二日内受理并依法查处违反城乡规划的行为，对不属于本部门职责的事项，及时移送有关部门，并告知举报人或者控告人。接受举报、控告的部门应当为举报人、控告人保密。
日数余量 · 「二日内」
-/
def check_052e8e0f0cf3_57 := remaining .day 2
theorem rule_052e8e0f0cf3_57 (used : Nat) :
    (∃ r : Int, check_052e8e0f0cf3_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_052e8e0f0cf3_57 .day 1, check_052e8e0f0cf3_57 .day 2, check_052e8e0f0cf3_57 .day 3, check_052e8e0f0cf3_57 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第六十三条　被许可人涂改、擅自转让或者以欺骗、贿赂等不正当手段取得建设项目选址意见书、建设用地规划许可证、建设工程规划许可证和乡村建设规划许可证的，由城乡规划主管部门依法予以撤销，没收违法所得，并处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_052e8e0f0cf3_63 := inBand 1000000 5000000
theorem rule_052e8e0f0cf3_63 (fen : Nat) :
    check_052e8e0f0cf3_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_052e8e0f0cf3_63 999999, check_052e8e0f0cf3_63 1000000, check_052e8e0f0cf3_63 5000000, check_052e8e0f0cf3_63 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第六十四条　建设单位或者个人将未取得规划条件核实证明的建设工程交付使用的，责令改正，可以对单位处十万元以上五十万元以下罚款，对个人处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_052e8e0f0cf3_64 := inBand 10000000 50000000
theorem rule_052e8e0f0cf3_64 (fen : Nat) :
    check_052e8e0f0cf3_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_052e8e0f0cf3_64 9999999, check_052e8e0f0cf3_64 10000000, check_052e8e0f0cf3_64 50000000, check_052e8e0f0cf3_64 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十一条　凡取得线路经营权的经营者，必须具备下列条件：
（一）有与经营规模相适应的客运车船；
（二）有符合要求的停车船场地和配套设施；
（三）有与经营方案相配套的经营管理制度；
（四）有与经营业务相适应并经培训合格的驾驶员和乘务员；
（五）法律、法规规定的其他条件。
全部条件 · 「凡取得线路经营权的经营者，必须具备下列条件：」
-/
def check_1af9c50b099a_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1af9c50b099a_11 (x1 x2 x3 x4 x5 : Bool) :
    check_1af9c50b099a_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1af9c50b099a_11, and_assoc]
example : (check_1af9c50b099a_11 true true true true true, check_1af9c50b099a_11 true true true true false, check_1af9c50b099a_11 false true true true true) =
    (true, false, false) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十五条　未经市城市公共客运交通管理机构批准，经营者不得擅自停业、歇业；确需停业、歇业的，应提前九十日向市城市公共客运交通管理机构提出书面申请，市城市公共客运交通管理机构应当自接到书面申请之日起二十日内作出是否准予的书面答复。
市城市公共客运交通管理机构准予经营者停业、歇业的，应当按照本条例规定重新确定经营者。
日数余量 · 「自接到书面申请之日起二十日内」
-/
def check_1af9c50b099a_15 := remaining .day 20
theorem rule_1af9c50b099a_15 (used : Nat) :
    (∃ r : Int, check_1af9c50b099a_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1af9c50b099a_15 .day 19, check_1af9c50b099a_15 .day 20, check_1af9c50b099a_15 .day 21, check_1af9c50b099a_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第二十五条　市交通行政部门和市城市公共客运交通管理机构应当建立投诉受理制度，接受乘客、驾驶员和乘务员的投诉。市交通行政部门和市城市公共客运交通管理机构受理投诉，应当自受理之日起十日内调查处理完毕；情况复杂的，可延长十日。依法应由其他部门调查处理的，应当及时移送其他部门。
市公安交通管理部门受理对未取得本市线路经营权和城市公共客运交通营运证从事城市客运经营的举报，并依法查处。
日数余量 · 「自受理之日起十日内」
-/
def check_1af9c50b099a_25 := remaining .day 10
theorem rule_1af9c50b099a_25 (used : Nat) :
    (∃ r : Int, check_1af9c50b099a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1af9c50b099a_25 .day 9, check_1af9c50b099a_25 .day 10, check_1af9c50b099a_25 .day 11, check_1af9c50b099a_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第三十五条　违反本条例第八条第一款、第十三条规定，未取得本市线路经营权和城市公共客运交通营运证从事城市客运经营的，由市公安交通管理部门没收非法所得，暂扣车辆，按每辆车处以五千元以上二万元以下罚款，并吊销机动车驾驶证、注销车辆牌证。
违反本条例第三十条第二款、第三十二条第一项、第二项规定，擅自设置和变动公共汽车、电车站点和轮渡码头，擅自迁移、挤占、污损、涂改、覆盖、毁坏城市公共客运交通服务设施的，由市城市公共客运交通管理机构责令限期恢复原状，并处以二百元以上二千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1af9c50b099a_35 := inBand 500000 2000000
theorem rule_1af9c50b099a_35 (fen : Nat) :
    check_1af9c50b099a_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1af9c50b099a_35 499999, check_1af9c50b099a_35 500000, check_1af9c50b099a_35 2000000, check_1af9c50b099a_35 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第三十六条　经营者有下列行为之一，由市城市公共客运交通管理机构按下列规定予以处罚：
（一）违反本条例第十四条规定，擅自转让或变相转让线路经营权的，责令限期改正，没收非法所得，按每车船处以一万元罚款。拒不改正的 ，收回线路经营权，吊销城市公共客运交通营运证；
（二）违反本条例第十五条第一款、第十七条规定的，责令限期改正，并处以二千元以上一万元以下罚款。情节严重或者拒不改正的，收回线路经营权、吊销城市公共客运交通营运证；
（三）违反本条例第十八条规定，营运车船不符合要求的，责令限期改正。拒不改正的，按每车船处以三百元罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1af9c50b099a_36 := inBand 200000 1000000
theorem rule_1af9c50b099a_36 (fen : Nat) :
    check_1af9c50b099a_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1af9c50b099a_36 199999, check_1af9c50b099a_36 200000, check_1af9c50b099a_36 1000000, check_1af9c50b099a_36 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第三十七条　驾驶员、乘务员违反本条例第十九条规定的，由市城市公共客运交通管理机构予以警告，并责令改正；对情节严重或者拒不改正的，处以五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1af9c50b099a_37 := inBand 5000 50000
theorem rule_1af9c50b099a_37 (fen : Nat) :
    check_1af9c50b099a_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1af9c50b099a_37 4999, check_1af9c50b099a_37 5000, check_1af9c50b099a_37 50000, check_1af9c50b099a_37 50001) =
    (false, true, true, false) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文
第三十一条　公园内禁止下列行为：
（一）携带易燃易爆物品及其它危险品；
（二）捕捉或者伤害动物；
（三）在公园设施、树木、雕塑上涂写、刻划、张贴；
（四）损毁草坪、花卉、树木和公园内的设施；
（五）在禁止游泳的水域游泳；
（六）乱倒乱扔废弃物；
（七）焚烧树枝树叶和废弃物；
（八）散发经营性宣传物品；
（九）从事迷信活动；
（十）其他损害公园绿化及设施的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_2312fd1bb6b7_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2312fd1bb6b7_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2312fd1bb6b7_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2312fd1bb6b7_31, and_assoc]
example : (check_2312fd1bb6b7_31 false false false false false false false false false false, check_2312fd1bb6b7_31 false false false false false false false false false true, check_2312fd1bb6b7_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文
第三十九条　有下列行为之一的，由城市管理执法部门责令停止违法行为，并予以处罚；造成损失的，依法承担赔偿责任：
（一）在公园设施、树木、雕塑上涂写、刻划、张贴，在禁止游泳的水域游泳的，处五元以上五十元以下罚款；
（二）未经许可驾车进入公园，未经批准营火、垂钓、宿营的，处五十元以上一百元以下罚款；
（三）损毁草坪、花卉、树木和公园内的设施，捕捉或者伤害动物的，处一百元以上五百元以下罚款；
（四）散发经营性宣传物品，从事迷信活动的，没收违法物品和非法所得，并处五十元以上五百元以下罚款。
在公园内焚烧树枝树叶和废弃物、乱倒乱扔废弃物，违反《中华人民共和国生态环境法典》、《中华人民共和国动物防疫法》等法律、法规规定的，依照有关规定予以处罚。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_2312fd1bb6b7_39 := inBand 500 5000
theorem rule_2312fd1bb6b7_39 (fen : Nat) :
    check_2312fd1bb6b7_39 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_2312fd1bb6b7_39 499, check_2312fd1bb6b7_39 500, check_2312fd1bb6b7_39 5000, check_2312fd1bb6b7_39 5001) =
    (false, true, true, false) := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文
第五十七条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_88e8154fb0b1_57 := reached 20260601
theorem rule_88e8154fb0b1_57 (d : Nat) (h : check_88e8154fb0b1_57 d) (later : Nat) (le : d ≤ later) :
    check_88e8154fb0b1_57 later := reached_later h le
example : ¬ check_88e8154fb0b1_57 20260531 ∧ check_88e8154fb0b1_57 20260601 := by
  unfold check_88e8154fb0b1_57 reached
  decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第十四条　城市桥梁、隧道交付使用后需要移交的，建设单位应当自交付使用之日起三十日内，向养护人移交设计、施工、养护等相关工程建设资料并办理移交手续；养护人拒绝办理移交手续的，应当向建设单位作出书面说明。养护人自办理移交手续完成之日起，承担该城市桥梁、隧道的养护维修责任；城市管理执法部门自办理移交手续完成之日起，承担该城市桥梁、隧道的安全监督管理责任。
日数余量 · 「自交付使用之日起三十日内」
-/
def check_3bfa5491c2b0_14 := remaining .day 30
theorem rule_3bfa5491c2b0_14 (used : Nat) :
    (∃ r : Int, check_3bfa5491c2b0_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bfa5491c2b0_14 .day 29, check_3bfa5491c2b0_14 .day 30, check_3bfa5491c2b0_14 .day 31, check_3bfa5491c2b0_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第二十一条　在城市桥梁、隧道安全保护区内进行下列作业，有关主管部门在办理建筑工程施工、占道挖掘、爆破作业等行政许可时，应当就申请人的作业方案和安全防护方案书面征求城市管理执法部门的意见：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）敷设管线、挖掘、钻孔、爆破、桩基施工、地基加固；
（三）打井、挖沙、采石、取土、堆土；
（四）其他影响城市桥梁、隧道安全的作业。
上述作业方案和安全防护方案应当由具有专业资质的单位编制。对技术复杂的或者对城市桥梁、隧道安全有影响的作业，有关主管部门应当组织专家进行评审。
城市管理执法部门对上述作业方案和安全防护方案进行技术审查，应当自受理之日起五个工作日内出具书面技术审查意见。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_3bfa5491c2b0_21 := remaining .workday 5
theorem rule_3bfa5491c2b0_21 (used : Nat) :
    (∃ r : Int, check_3bfa5491c2b0_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3bfa5491c2b0_21 .workday 4, check_3bfa5491c2b0_21 .workday 5, check_3bfa5491c2b0_21 .workday 6, check_3bfa5491c2b0_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第三十三条　车辆违反限高、限重规定通行城市桥梁、隧道的，由城市管理执法部门按照下列规定处理：
（一）驶入警示区域的，责令驶离或者卸载通行；
（二）驶入限高区域的，责令驶离，并可处二千元以上二万元以下罚款；造成限高设施或者城市桥梁、隧道损坏的，依法承担赔偿责任；
（三）驶入限重区域的，责令停驶，卸载后通行。超重百分之十以内的，处五百元以上二千元以下罚款；超重百分之十至百分之五十的，处二千元以上一万元以下罚款；超重百分之五十以上的，处一万元以上二万元以下罚款；造成限重设施或者城市桥梁、隧道损坏的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3bfa5491c2b0_33 := inBand 200000 2000000
theorem rule_3bfa5491c2b0_33 (fen : Nat) :
    check_3bfa5491c2b0_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3bfa5491c2b0_33 199999, check_3bfa5491c2b0_33 200000, check_3bfa5491c2b0_33 2000000, check_3bfa5491c2b0_33 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第三十四条　违反本条例第十八条第六项、第八项规定的，由城市管理执法部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3bfa5491c2b0_34 := inBand 200000 2000000
theorem rule_3bfa5491c2b0_34 (fen : Nat) :
    check_3bfa5491c2b0_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3bfa5491c2b0_34 199999, check_3bfa5491c2b0_34 200000, check_3bfa5491c2b0_34 2000000, check_3bfa5491c2b0_34 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第三十五条　违反本条例第二十条第一款规定的，由城市管理执法部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；其中违反第四项规定，情节严重的，处三万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3bfa5491c2b0_35 := inBand 1000000 3000000
theorem rule_3bfa5491c2b0_35 (fen : Nat) :
    check_3bfa5491c2b0_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3bfa5491c2b0_35 999999, check_3bfa5491c2b0_35 1000000, check_3bfa5491c2b0_35 3000000, check_3bfa5491c2b0_35 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第三十六条　违反本条例第二十条第三款规定的，由城市管理执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3bfa5491c2b0_36 := inBand 100000 1000000
theorem rule_3bfa5491c2b0_36 (fen : Nat) :
    check_3bfa5491c2b0_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3bfa5491c2b0_36 99999, check_3bfa5491c2b0_36 100000, check_3bfa5491c2b0_36 1000000, check_3bfa5491c2b0_36 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第六十一条　施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的，由建设等有关部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
施工工地未硬化进出口道路的，由建设等有关部门责令限期改正，并处一千元以上一万元以下罚款。
渣土运输车辆驶出工地污染路面的，由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处；情节严重的，可以责令工地停工整顿或者禁止生产性车辆进出工地。
建设单位和施工单位未采取保护措施，对周边建筑物、构筑物和其他设施造成损害的，应当依法赔偿。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3af3303b7a9b_61 := inBand 1000000 10000000
theorem rule_3af3303b7a9b_61 (fen : Nat) :
    check_3af3303b7a9b_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3af3303b7a9b_61 999999, check_3af3303b7a9b_61 1000000, check_3af3303b7a9b_61 10000000, check_3af3303b7a9b_61 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第六十三条　违法占用城市道路、桥梁、公共广场、地下通道及其他公共场所堆放物品、摆摊设点、销售商品的，在城市道路、电线杆、建筑物、构筑物或者其他公共场所、设施上涂写、刻画或者违规张贴、悬挂宣传品的，由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处。
在城市道路、桥梁、公共广场、地下通道及其他公共场所散发经营性宣传品的，由城市综合管理主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3af3303b7a9b_63 := inBand 20000 100000
theorem rule_3af3303b7a9b_63 (fen : Nat) :
    check_3af3303b7a9b_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3af3303b7a9b_63 19999, check_3af3303b7a9b_63 20000, check_3af3303b7a9b_63 100000, check_3af3303b7a9b_63 100001) =
    (false, true, true, false) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第七十条　排放油烟污染物的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由城市综合管理主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市综合管理主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下罚款。
在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市综合管理主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3af3303b7a9b_70 := inBand 500000 5000000
theorem rule_3af3303b7a9b_70 (fen : Nat) :
    check_3af3303b7a9b_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3af3303b7a9b_70 499999, check_3af3303b7a9b_70 500000, check_3af3303b7a9b_70 5000000, check_3af3303b7a9b_70 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第七十一条　未依法取得连续施工作业证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的，由城市综合管理主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，可以责令暂停施工。
经营中的文化娱乐场所边界噪声超过国家规定的环境噪声排放标准的，商业经营活动中使用空调器、冷却塔等产生环境噪声污染的，由城市综合管理主管部门依法处理。
工业生产中因使用固定的设备造成环境噪声污染的，由生态环境主管部门依法处理。
在城市市区街道、广场等公共场所组织娱乐、集会等活动，使用音响器材产生干扰周围生活环境的过大音量、从家庭室内发出严重干扰周围居民生活的环境噪声、未经批准进行产生强烈噪声活动、机动车辆不按照规定使用声响装置等造成环境噪声污染的，由公安机关按照《中华人民共和国治安管理处罚法》、《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规的规定予以处罚。
在公园内活动，使用音响器材造成环境噪声污染的，由园林部门按照《武汉市城市公园管理条例》的规定予以处罚。
在商业经营活动中使用高音喇叭或者采取其他发出高噪声的方式招揽顾客等造成环境噪声污染的，由城市综合管理主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3af3303b7a9b_71 := inBand 1000000 10000000
theorem rule_3af3303b7a9b_71 (fen : Nat) :
    check_3af3303b7a9b_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3af3303b7a9b_71 999999, check_3af3303b7a9b_71 1000000, check_3af3303b7a9b_71 10000000, check_3af3303b7a9b_71 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第四十四条　因抢险救灾需要，可以先行移栽、砍伐树木，但应当在抢险救灾结束后五日内到绿化主管部门补办相关手续，有关区人民政府应当及时组织补种。
日数余量 · 「五日内」
-/
def check_141d63126827_44 := remaining .day 5
theorem rule_141d63126827_44 (used : Nat) :
    (∃ r : Int, check_141d63126827_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_141d63126827_44 .day 4, check_141d63126827_44 .day 5, check_141d63126827_44 .day 6, check_141d63126827_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第四十八条　禁止下列损害城市绿化的行为：
（一）偷盗、损伤、践踏树木花草；
（二）擅自采摘花果枝叶、采收种条、采挖种苗；
（三）擅自在绿地内取土，搭建建筑物、构筑物，围圈树木，设置广告牌；
（四）设置强光照射树木；
（五）在绿地内焚烧物品、堆放杂物、丢弃废弃物或者倾倒有毒有害物质；
（六）损坏绿化设施；
（七）损坏绿地的地形、地貌；
（八）其他损害城市绿化的行为。
禁止行为 · 「禁止下列损害城市绿化的行为：」
-/
def check_141d63126827_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_141d63126827_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_141d63126827_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_141d63126827_48, and_assoc]
example : (check_141d63126827_48 false false false false false false false false, check_141d63126827_48 false false false false false false false true, check_141d63126827_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第五十二条　下列绿化规划、建设、养护和管理等信息应当自形成或者批准之日起二十日内向社会公开：
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整、变更的城市绿线；
（三）树种规划；
（四）城市绿化行政许可条件、程序以及依法作出的行政许可决定；
（五）城市绿化监督检查的情况以及处理结果；
（六）其他依法应当公开的信息。
日数余量 · 「自形成或者批准之日起二十日内」
-/
def check_141d63126827_52 := remaining .day 20
theorem rule_141d63126827_52 (used : Nat) :
    (∃ r : Int, check_141d63126827_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_141d63126827_52 .day 19, check_141d63126827_52 .day 20, check_141d63126827_52 .day 21, check_141d63126827_52 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第五十五条　违反本条例规定，有下列情形之一的，由城市管理执法部门予以处罚：
（一）未按照批准的绿地率建设配套绿地的，责令限期改正；逾期未改正的，按照所缺的配套绿地面积，处每平方米绿化补偿费标准三倍以上五倍以下罚款；
（二）主体工程竣工后未按照第二十二条的规定完成配套绿化工程的，责令限期改正，并按照未完成的绿地面积，处每日每平方米十元以上三十元以下罚款；
（三）未按照批准的设计方案进行绿化工程建设的，责令停止施工、限期改正或者采取其他补救措施；
（四）建设单位委托不具备相应资质的单位进行绿化工程设计、监理的，责令改正，处五十万元以上一百万元以下罚款；
（五）不具备相应资质进行绿化工程设计、监理的，责令停止违法行为，没收违法所得，并对设计单位、监理单位处酬金一倍以上二倍以下罚款；
（六）将未经验收或者验收不合格的绿化工程交付使用的，责令改正，并处绿化工程合同价款百分之二以上百分之四以下罚款；
（七）施工单位不按规定设置硬质围挡、未采取有效防尘降尘措施、建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（八）施工单位未按规定采取安全生产措施的，责令限期改正；逾期未改正的，责令停业整顿，并处五万元以上十万元以下罚款；
（九）养护管理责任人未按照绿化养护技术规范进行养护或者未履行养护责任的，责令限期改正；逾期不改正的，处二千元以上五千元以下罚款；造成严重后果的，处五千元以上一万元以下罚款。
园林绿化工程建设中违反招投标、质量监督等规定的行为，由城市管理执法部门依照建设工程招投标、建设工程质量管理有关法律、法规的规定进行处罚。
绿化主管部门发现违反绿化工程建设、绿地养护管理规定的，应当及时进行技术认定，提出处理意见，由城市管理执法部门依法查处。城市管理执法部门应当公布查处情况，及时反馈绿化主管部门，由绿化主管部门在诚信档案中予以记载。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_141d63126827_55 := inBand 1000 3000
theorem rule_141d63126827_55 (fen : Nat) :
    check_141d63126827_55 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_141d63126827_55 999, check_141d63126827_55 1000, check_141d63126827_55 3000, check_141d63126827_55 3001) =
    (false, true, true, false) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第五十六条　损害城市绿化的，由城市管理执法部门和绿化主管部门根据市人民政府确定的职责分工，按照下列规定予以处罚：
（一）擅自改变城市绿地性质的，责令限期改正，并处每平方米五百元以上一千元以下罚款；
（二）擅自占用绿地的，责令限期改正，按照实际占用期限处每日每平方米一百元罚款；逾期不改正的，依法强制清除或者拆除在绿地上建设的建筑物、构筑物及相关设施，并自逾期之日起处每日每平方米二百元罚款；
（三）超过批准的临时占用绿地期限未恢复绿地的，责令限期改正，并自超过批准的期限之日起处每日每平方米三十元以上五十元以下罚款；
（四）擅自移栽、砍伐树木的，责令赔偿损失，并处赔偿金额三倍以上五倍以下罚款；
（五）有本条例第四十八条第一项、第二项行为的，责令停止侵害，恢复原状，处五十元以上二百元以下罚款；情节严重的，处三百元以上一千元以下罚款；
（六）有本条例第四十八条第三项、第四项、第六项、第八项行为的，责令停止侵害，恢复原状，并处五百元以上三千元以下罚款；情节严重的，处三千元以上一万元以下罚款；
（七）有本条例第四十八条第五项行为，违反《中华人民共和国生态环境法典》等法律、法规规定的，依照有关规定予以处罚；
（八）有本条例第四十八条第七项行为的，按照损坏的绿地面积处每平方米五百元以上一千元以下罚款。
损害城市绿化的，应当依法承担民事责任；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def check_141d63126827_56 := inBand 3000 5000
theorem rule_141d63126827_56 (fen : Nat) :
    check_141d63126827_56 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_141d63126827_56 2999, check_141d63126827_56 3000, check_141d63126827_56 5000, check_141d63126827_56 5001) =
    (false, true, true, false) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第十三条　节水监管机构应当按照全市年度用水计划、用水定额标准、相应的产业政策、非居民用水户的合理用水水平及其发展规划，于每年11月1日前向非居民用水户下达下一年度的用水计划。
尚未制定用水定额的行业的非居民用水户，其年度用水计划参照该用水户上年度用水总量、生产经营状况等予以核定；新设立的非居民用水户，其年度用水计划按照同行业的平均水平予以核定。
非居民用水户需要调整用水计划的，应当在接到用水计划后三十日内向节水监管机构提出申请并提供水平衡测试报告等相关资料，节水监管机构应当自受理申请之日起十日内作出是否同意调整的决定。逾期未作出决定的，视为同意。
日数余量 · 「三十日内」
-/
def check_6282b8a740fe_13 := remaining .day 30
theorem rule_6282b8a740fe_13 (used : Nat) :
    (∃ r : Int, check_6282b8a740fe_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6282b8a740fe_13 .day 29, check_6282b8a740fe_13 .day 30, check_6282b8a740fe_13 .day 31, check_6282b8a740fe_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第十四条　非居民用水户因生产经营和事业发展需要增加用水计划的，可向节水监管机构提出补办调整用水计划的申请。节水监管机构应当自受理申请之日起十日内进行核实、调整。逾期未作出核实、调整的，视为同意。
日数余量 · 「自受理申请之日起十日内」
-/
def check_6282b8a740fe_14 := remaining .day 10
theorem rule_6282b8a740fe_14 (used : Nat) :
    (∃ r : Int, check_6282b8a740fe_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6282b8a740fe_14 .day 9, check_6282b8a740fe_14 .day 10, check_6282b8a740fe_14 .day 11, check_6282b8a740fe_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第三十二条　违反本条例有下列行为之一的，由节水监管机构按照下列规定予以处罚：
（一）非居民用水户未按照要求进行水平衡测试的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；
（二）居民用水户将生活用水用于生产经营的，责令改正，可并处一百元以上二千元以下罚款；
（三）非居民用水户超过国家规定时间后仍安装使用国家明令淘汰和禁止使用的用水器具的，责令改正，并处货值金额一倍以上五倍以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）建设项目的节约用水设施没有建成或者没有达到国家规定要求，擅自投入使用的，按照《中华人民共和国水法》的规定予以处罚；
（五）经营洗浴、游泳、水上娱乐、洗车等耗水量高的行业的非居民用水户以及以水为原料生产饮料、纯净水等产品的非居民用水户未安装节约用水设施或者擅自停止使用节约用水设施的，责令改正，逾期不改正的，处五千元以上一万元以下罚款。
任一情形 · 「违反本条例有下列行为之一的，由节水监管机构按照下列规定予以处罚：」
-/
def check_6282b8a740fe_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6282b8a740fe_32 (x1 x2 x3 x4 x5 : Bool) :
    check_6282b8a740fe_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6282b8a740fe_32, and_assoc]
example : (check_6282b8a740fe_32 false false false false false, check_6282b8a740fe_32 false false false false true, check_6282b8a740fe_32 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第三十三条　供水设施维护管理单位未按照规定对其管理的供水设施进行维护管理，由水行政主管部门责令限期改正；逾期不改正，造成水严重浪费的，处五千元以上二万元以下罚款。
前款规定中的供水设施维护管理单位为供水单位的，由水行政主管部门责令改正，可以处五万元以下罚款；拒不改正或者造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6282b8a740fe_33 := inBand 500000 2000000
theorem rule_6282b8a740fe_33 (fen : Nat) :
    check_6282b8a740fe_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6282b8a740fe_33 499999, check_6282b8a740fe_33 500000, check_6282b8a740fe_33 2000000, check_6282b8a740fe_33 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文
第十六条　调整基本生态控制线应当按照下列程序进行：
（一）区人民政府在本市主要新闻媒体和政府网站上公示申请调整内容，征求公众和利害关系人的意见，征求意见时间不少于十五日；组织对调整的必要性、可行性进行论证，对环境影响和社会稳定风险进行评估，经区人民代表大会常务委员会审议后，向市人民政府提出调整申请，同时提供区人民代表大会常务委员会的审议意见、公众和利害关系人的意见以及论证和评估等方面的情况；
（二）市城乡规划主管部门对调整申请进行审查，向市人民政府提出专题报告，经市人民政府同意，组织编制调整方案。调整方案应当征求市人民政府相关部门、相关区人民政府以及利害关系人的意见，采取论证会、听证会或者其他方式征求专家和公众的意见，并向社会公示，公示时间不少于三十日；
（三）调整方案由市城乡规划主管部门根据有关意见修改完善，经市规划委员会审议通过，报市人民政府批准。涉及生态底线区调整的，市人民政府在审批前应当将调整方案提请市人民代表大会常务委员会审议；
（四）经批准的调整方案应当报市人民代表大会常务委员会备案，并自批准之日起十五日内，在本市主要新闻媒体和政府网站上公布。
因上位规划修改需要调整基本生态控制线的，按照前款第二项至第四项规定的程序执行。
基本生态控制线涉及城市总体规划等上位规划强制性内容的部分，上位规划未经修改的，不得调整。
日数余量 · 「自批准之日起十五日内」
-/
def check_2d0221cc7fc0_16 := remaining .day 15
theorem rule_2d0221cc7fc0_16 (used : Nat) :
    (∃ r : Int, check_2d0221cc7fc0_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2d0221cc7fc0_16 .day 14, check_2d0221cc7fc0_16 .day 15, check_2d0221cc7fc0_16 .day 16, check_2d0221cc7fc0_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第十四条　宗教活动场所经批准筹备并建设完工后，该宗教活动场所的管理组织应当向所在地的区人民政府宗教事务部门或者管委会申请登记。区人民政府宗教事务部门或者管委会应当自收到申请之日起三十日内，对该宗教活动场所的管理组织、规章制度建设等是否符合国家规定的条件进行审核，符合条件的，予以登记，发给《宗教活动场所登记证》。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_95f689ff31a6_14 := remaining .day 30
theorem rule_95f689ff31a6_14 (used : Nat) :
    (∃ r : Int, check_95f689ff31a6_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95f689ff31a6_14 .day 29, check_95f689ff31a6_14 .day 30, check_95f689ff31a6_14 .day 31, check_95f689ff31a6_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第二十二条　宗教教职人员担任宗教活动场所主要教职，应当经宗教团体同意后十日内，由该宗教活动场所分别报所在地的区人民政府宗教事务部门或者管委会和市人民政府宗教事务部门备案。宗教教职人员离任宗教活动场所主要教职，应当按照国家有关规定办理注销备案手续。
日数余量 · 「十日内」
-/
def check_95f689ff31a6_22 := remaining .day 10
theorem rule_95f689ff31a6_22 (used : Nat) :
    (∃ r : Int, check_95f689ff31a6_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_95f689ff31a6_22 .day 9, check_95f689ff31a6_22 .day 10, check_95f689ff31a6_22 .day 11, check_95f689ff31a6_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文
第二十条　鼓励企业开展清洁生产审核。
企业应当按照清洁生产管理的有关规定从源头减少或者避免生产过程中废水（液）、废气、废料、废渣和余热、余压等废弃物的产生和排放，合理调配和使用能源资源，提高能源资源的利用率。
对有下列情形之一的企业，应当实施强制性清洁生产审核：
（一）污染物排放超过国家或者省规定的排放标准，或者虽未超过国家或者省规定的排放标准，但超过重点污染物排放总量控制指标的；
（二）使用有毒有害原料进行生产或者在生产中排放有毒有害物质的；
（三）国家规定应当实施强制性清洁生产审核的其他情形。
任一情形 · 「对有下列情形之一的企业，应当实施强制性清洁生产审核：」
-/
def check_f13be06f7fe1_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f13be06f7fe1_20 (x1 x2 x3 : Bool) :
    check_f13be06f7fe1_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f13be06f7fe1_20, and_assoc]
example : (check_f13be06f7fe1_20 false false false, check_f13be06f7fe1_20 false false true, check_f13be06f7fe1_20 true false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文
第五十四条　违反本办法第二十八条第二款规定，服务性企业和超市、商场、集贸市场未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定的，由商务、邮政等有关部门按照职责分工责令改正，对企业事业单位处一万元以上十万元以下罚款，对其他生产经营者处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f13be06f7fe1_54 := inBand 1000000 10000000
theorem rule_f13be06f7fe1_54 (fen : Nat) :
    check_f13be06f7fe1_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f13be06f7fe1_54 999999, check_f13be06f7fe1_54 1000000, check_f13be06f7fe1_54 10000000, check_f13be06f7fe1_54 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文
第二十六条　本办法自2022年5月8日起施行。
施行日 · 「本办法自2022年5月8日起施行。」
-/
def check_40b5b63a820c_26 := reached 20220508
theorem rule_40b5b63a820c_26 (d : Nat) (h : check_40b5b63a820c_26 d) (later : Nat) (le : d ≤ later) :
    check_40b5b63a820c_26 later := reached_later h le
example : ¬ check_40b5b63a820c_26 20220507 ∧ check_40b5b63a820c_26 20220508 := by
  unfold check_40b5b63a820c_26 reached
  decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第四十五条　乘车人不得有下列行为：
（一）影响机动车驾驶人安全驾驶；
（二）向车外抛撒物品；
（三）乘坐公共汽车和长途汽车，在停靠站或者指定地点外上、下车；
（四）法律、法规禁止的其他行为。
禁止行为 · 「乘车人不得有下列行为：」
-/
def check_d0d85bf6baa2_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d0d85bf6baa2_45 (x1 x2 x3 x4 : Bool) :
    check_d0d85bf6baa2_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d0d85bf6baa2_45, and_assoc]
example : (check_d0d85bf6baa2_45 false false false false, check_d0d85bf6baa2_45 false false false true, check_d0d85bf6baa2_45 true false false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第五十七条　有下列行为之一的，由公安交管部门处警告或者二十元以上一百元以下罚款：
（一）违反规定停放车辆或者临时停车，机动车驾驶人不在现场或者驾驶人虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的；
（二）机动车不按照规定车道行驶的；
（三）变更车道时影响其他车辆正常行驶的。
任一情形 · 「有下列行为之一的，由公安交管部门处警告或者二十元以上一百元以下罚款：」
-/
def check_d0d85bf6baa2_57 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d0d85bf6baa2_57 (x1 x2 x3 : Bool) :
    check_d0d85bf6baa2_57 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d0d85bf6baa2_57, and_assoc]
example : (check_d0d85bf6baa2_57 false false false, check_d0d85bf6baa2_57 false false true, check_d0d85bf6baa2_57 true false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第五十八条　机动车驾驶人有下列行为之一的，由公安交管部门处警告或者一百元罚款：
（一）通过有交通信号灯控制路口时，不按照所需行进方向驶入导向车道的；
（二）违反禁令标志、禁止标线指示的；
（三）遇前方机动车停车排队或者缓慢行驶时，从前方车辆两侧穿插或者超越行驶的。
任一情形 · 「机动车驾驶人有下列行为之一的，由公安交管部门处警告或者一百元罚款：」
-/
def check_d0d85bf6baa2_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d0d85bf6baa2_58 (x1 x2 x3 : Bool) :
    check_d0d85bf6baa2_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d0d85bf6baa2_58, and_assoc]
example : (check_d0d85bf6baa2_58 false false false, check_d0d85bf6baa2_58 false false true, check_d0d85bf6baa2_58 true false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第五十九条　有下列行为之一的，由公安交管部门责令改正，并处一千元以上二千元以下罚款：
（一）擅自对机动车加长、加宽、加高以及对座椅数量等内部结构进行改变的；
（二）安装、使用影响交通技术监控设备正常运行或者妨碍交通安全的照明、音响、镜面反光遮阳膜装置和材料的；
（三）未按照本办法第十三条规定安装、使用卫星定位行驶记录仪的。
任一情形 · 「有下列行为之一的，由公安交管部门责令改正，并处一千元以上二千元以下罚款：」
-/
def check_d0d85bf6baa2_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d0d85bf6baa2_59 (x1 x2 x3 : Bool) :
    check_d0d85bf6baa2_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d0d85bf6baa2_59, and_assoc]
example : (check_d0d85bf6baa2_59 false false false, check_d0d85bf6baa2_59 false false true, check_d0d85bf6baa2_59 true false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十条　有下列行为之一的，由公安交管部门责令改正，并处二十元罚款：
（一）未随车携带电动自行车、残疾人机动轮椅车行驶证的；
（二）未按照规定安装电动自行车、残疾人机动轮椅车号牌的；
（三）故意遮挡、污损电动自行车、残疾人机动轮椅车号牌的；
（四）驾驶自行车违反规定载人的。
任一情形 · 「有下列行为之一的，由公安交管部门责令改正，并处二十元罚款：」
-/
def check_d0d85bf6baa2_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d0d85bf6baa2_60 (x1 x2 x3 x4 : Bool) :
    check_d0d85bf6baa2_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d0d85bf6baa2_60, and_assoc]
example : (check_d0d85bf6baa2_60 false false false false, check_d0d85bf6baa2_60 false false false true, check_d0d85bf6baa2_60 true false false false) =
    (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十四条　渣土运输车辆驾驶人员私自拆除、故意损坏车辆限速装置的，由主管部门责令限期改正，并处二千元以上五千元以下罚款；运输单位私自拆除、故意损坏车辆限速装置的，由主管部门责令限期改正，并对单位直接负责人处三千元以上五千元以下罚款，对单位处五千元以上一万元以下罚款。
水泥搅拌车、渣土运输车的驾驶人在一个记分周期内，有违反本办法第四十一条第一款规定的道路交通违法行为三次以上的，由公安交管部门对驾驶人处五百元以上一千元以下罚款，对运输单位直接负责人处三千元以上五千元以下罚款，并暂扣车辆行驶证一个月，对车辆驾驶人处暂扣机动车驾驶证三个月以上六个月以下处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_d0d85bf6baa2_64 := inBand 200000 500000
theorem rule_d0d85bf6baa2_64 (fen : Nat) :
    check_d0d85bf6baa2_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d0d85bf6baa2_64 199999, check_d0d85bf6baa2_64 200000, check_d0d85bf6baa2_64 500000, check_d0d85bf6baa2_64 500001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十五条　发生交通事故有下列情形之一，由公安交管部门处一千元以上二千元以下罚款：
（一）破坏、伪造道路交通事故现场的；
（二）隐瞒交通事故重要事实的；
（三）故意毁灭证据或者提供伪证的；
（四）为达到非法目的制造道路交通事故的。
机动车驾驶人驾驶机动车有第一款所列情形之一的，由公安交管部门并处暂扣三个月机动车驾驶证。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_d0d85bf6baa2_65 := inBand 100000 200000
theorem rule_d0d85bf6baa2_65 (fen : Nat) :
    check_d0d85bf6baa2_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_d0d85bf6baa2_65 99999, check_d0d85bf6baa2_65 100000, check_d0d85bf6baa2_65 200000, check_d0d85bf6baa2_65 200001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第七十条　未经道路主管部门许可，占用道路施工作业或者从事其他非交通活动，由道路主管部门责令停止违法行为，恢复原状，并可以处五千元以上二万元以下罚款；致使通行的人员、车辆及其他财产遭受损失的，依法承担赔偿责任。
有前款行为，影响道路交通安全、畅通的，由公安交管部门责令相关责任人停止违法行为，迅速恢复交通；拒不执行的，由公安交管部门依法代为履行，所需费用由责任人承担，并处一万以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款。
未在施工现场公示施工范围和时限或者擅自扩大活动范围、延长活动时间的，由道路主管部门责令改正，并可以处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d0d85bf6baa2_70 := inBand 500000 2000000
theorem rule_d0d85bf6baa2_70 (fen : Nat) :
    check_d0d85bf6baa2_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d0d85bf6baa2_70 499999, check_d0d85bf6baa2_70 500000, check_d0d85bf6baa2_70 2000000, check_d0d85bf6baa2_70 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第七十二条　违反本办法规定有下列情形之一的，由公安交管部门对单位处五千元以上一万元以下罚款；对个人处二百元以上一千元以下罚款：
（一）擅自设置、占用或者撤除道路停车泊位的；
（二）设置障碍影响机动车在道路停车泊位内停放的；
（三）涂改、损坏或者擅自撤除道路停车泊位设施的。
人行道上设置的道路停车泊位有前款规定的情形之一的，由公安交管部门、城市管理部门按照职责分工依法予以处理。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d0d85bf6baa2_72 := inBand 500000 1000000
theorem rule_d0d85bf6baa2_72 (fen : Nat) :
    check_d0d85bf6baa2_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d0d85bf6baa2_72 499999, check_d0d85bf6baa2_72 500000, check_d0d85bf6baa2_72 1000000, check_d0d85bf6baa2_72 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第七十三条　未按照规定落实道路交通安全责任制度，存在安全隐患的，由公安交管部门责令限期改正，并处警告；逾期不改正的，对单位处一万元以上三万元以下罚款，对单位主要负责人和其他直接责任人员处五百元以上一千元以下罚款；造成后果的，对单位处三万元以上五万元以下罚款，对单位主要负责人和其他直接责任人员处一千元以上二千元以下罚款；造成严重后果的，对单位处五万元以上十万元以下罚款，对单位主要负责人和其他直接责任人员处二千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d0d85bf6baa2_73 := inBand 1000000 3000000
theorem rule_d0d85bf6baa2_73 (fen : Nat) :
    check_d0d85bf6baa2_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d0d85bf6baa2_73 999999, check_d0d85bf6baa2_73 1000000, check_d0d85bf6baa2_73 3000000, check_d0d85bf6baa2_73 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第七十四条　市、区人民政府和公安交管部门以及其他有关部门、单位及其工作人员有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行法定职责的；
（二）无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的；
（三）要求当事人承担超出法律、法规规定义务的；
（四）包庇、纵容违法行为人的；
（五）利用职务上的便利，索要、收受当事人财物或者谋取其他利益的；
（六）截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的；
（七）引诱当事人实施违法行为的；
（八）其他违反法律、法规规定的情形。
任一情形 · 「市、区人民政府和公安交管部门以及其他有关部门、单位及其工作人员有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d0d85bf6baa2_74 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d0d85bf6baa2_74 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d0d85bf6baa2_74 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d0d85bf6baa2_74, and_assoc]
example : (check_d0d85bf6baa2_74 false false false false false false false false, check_d0d85bf6baa2_74 false false false false false false false true, check_d0d85bf6baa2_74 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第十三条　用于巡游车营运的车辆，应当符合下列条件：
（一）符合本市巡游车技术规定；
（二）按规定喷涂车身颜色，车门印有经营者名称；
（三）设置有中英文“出租汽车”字样的顶灯和能显示有客、空车待租、暂停服务、电召等营运状态的标志；
（四）安装符合技术标准并经市场监督管理部门检定合格的计价器；
（五）安装符合国家规定的具有行驶记录、应急报警、录音录像、数据实时传输和服务评价等功能的营运设备；
（六）车辆尾气排放符合环保标准；
（七）法律、法规规定的其他条件。
全部条件 · 「用于巡游车营运的车辆，应当符合下列条件：」
-/
def check_4def67cc9945_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_4def67cc9945_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4def67cc9945_13 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_4def67cc9945_13, and_assoc]
example : (check_4def67cc9945_13 true true true true true true true, check_4def67cc9945_13 true true true true true true false, check_4def67cc9945_13 false true true true true true true) =
    (true, false, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第十五条　被许可人应当持巡游车道路运输经营许可证和拟投入车辆承诺书等材料，到市交通运输主管部门或者区行政审批部门申请办理巡游车道路运输证。审批机关应当自受理申请之日起十日内审查完毕，对符合本条例第十三条规定条件的车辆颁发巡游车道路运输证。
日数余量 · 「自受理申请之日起十日内」
-/
def check_4def67cc9945_15 := remaining .day 10
theorem rule_4def67cc9945_15 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4def67cc9945_15 .day 9, check_4def67cc9945_15 .day 10, check_4def67cc9945_15 .day 11, check_4def67cc9945_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第十八条　车辆经营权期限自机动车注册登记之日起，至车辆退出营运时止。车辆经营权期限不得超过车辆营运年限。
车辆经营权到期后，由交通运输主管部门对应核减巡游车经营者的车辆经营权，注销其巡游车道路运输证。巡游车经营者拟继续从事经营的，应当在车辆经营权有效期届满三十日前向原许可机关提出申请。原许可机关应当在二十日内对巡游车经营者在原许可期限内的服务质量情况进行审核，经审核认定为合格的，予以许可。
巡游车经营者在办理继续经营的手续前，应当将驾驶员、营运车辆所涉及的违反客运出租汽车管理规定的行为处理完毕。
日数余量 · 「二十日内」
-/
def check_4def67cc9945_18 := remaining .day 20
theorem rule_4def67cc9945_18 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4def67cc9945_18 .day 19, check_4def67cc9945_18 .day 20, check_4def67cc9945_18 .day 21, check_4def67cc9945_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二十条　申请从事网约车经营的，应当符合下列条件：
（一）具有企业法人资格；
（二）在本市行政区域内有相应服务机构、人员和场地；
（三）具备符合规定的线上线下服务能力；
（四）有健全的营运管理、安全生产管理和服务质量管理制度；
（五）法律、法规、规章规定的其他条件。
申请人应当向市交通运输主管部门提出申请，并按规定提交申请材料。市交通运输主管部门经审查，对符合条件的，应当自受理之日起二十日内作出许可决定，并颁发网约车经营许可证；对不符合条件的，应当书面通知申请人并说明理由。对情况复杂，不能在规定期限内作出决定的，可以适当延长审查期限并告知申请人，但延长期限最长不超过十日。
日数余量 · 「自受理之日起二十日内」
-/
def check_4def67cc9945_20 := remaining .day 20
theorem rule_4def67cc9945_20 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4def67cc9945_20 .day 19, check_4def67cc9945_20 .day 20, check_4def67cc9945_20 .day 21, check_4def67cc9945_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二十一条　申请用于网约车营运的车辆，应当符合下列条件：
（一）在本市登记注册的七座及以下乘用车，车辆登记使用性质为预约出租客运；
（二）安装符合国家规定的具有行驶记录、应急报警、录音录像、数据实时传输和服务评价等功能的营运设备；
（三）车辆符合安全和环保相关标准，有关参数、性能符合交通运输主管部门的规定；
（四）法律、法规、规章规定的其他条件。
申请人应当向区行政审批部门提出申请，并按规定提交申请材料。区行政审批部门应当自受理申请之日起十日内完成审查。经审查符合条件的，申请人应当到公安机关交通管理部门办理预约出租客运登记手续。市交通运输主管部门应当自车辆登记为预约出租客运车辆之日起十日内作出许可决定，区行政审批部门依据许可决定向申请人颁发网约车运输证。
日数余量 · 「自受理申请之日起十日内」
-/
def check_4def67cc9945_21 := remaining .day 10
theorem rule_4def67cc9945_21 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4def67cc9945_21 .day 9, check_4def67cc9945_21 .day 10, check_4def67cc9945_21 .day 11, check_4def67cc9945_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二十五条　申请从业资格证的人员应当符合下列条件：
（一）年龄未满六十五周岁；
（二）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历；
（三）无交通肇事犯罪、危险驾驶犯罪和暴力犯罪记录，无吸毒记录，无饮酒后驾驶记录，且最近连续三个记分周期内无记满十二分记录；
（四）自申请之日起前五年内无被吊销从业资格证记录；
（五）法律、法规规定的其他条件。
申请人应当向区行政审批部门提出申请，区行政审批部门应当自受理申请之日起十日内完成审查。经审查符合条件的，申请人应当参加市交通运输主管部门组织的客运出租汽车从业资格考试。考试合格的，市交通运输主管部门应当自考试成绩公布之日起十日内作出许可决定，区行政审批部门依据许可决定向申请人颁发从业资格证。
日数余量 · 「自受理申请之日起十日内」
-/
def check_4def67cc9945_25 := remaining .day 10
theorem rule_4def67cc9945_25 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4def67cc9945_25 .day 9, check_4def67cc9945_25 .day 10, check_4def67cc9945_25 .day 11, check_4def67cc9945_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第三十四条　驾驶员在从事巡游车营运服务过程中有下列行为之一的，乘客可以拒绝支付车费：
（一）不按照规定的计程计价方式和标准收费的；
（二）不出具车费发票的；
（三）起步价里程内因机械故障、交通事故等原因无法完成运送服务的；
（四）未经乘客允许另载其他乘客的。
任一情形 · 「驾驶员在从事巡游车营运服务过程中有下列行为之一的，乘客可以拒绝支付车费：」
-/
def check_4def67cc9945_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4def67cc9945_34 (x1 x2 x3 x4 : Bool) :
    check_4def67cc9945_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4def67cc9945_34, and_assoc]
example : (check_4def67cc9945_34 false false false false, check_4def67cc9945_34 false false false true, check_4def67cc9945_34 true false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第四十一条　市交通运输主管部门应当建立健全乘客投诉、举报处理制度，指导和督促区交通运输主管部门处理乘客投诉、举报。区交通运输主管部门应当自受理乘客投诉、举报之日起十日内调查处理完毕，并将调查处理结果及时回告乘客；乘客的投诉、举报按照规定应当由其他部门处理的，及时移送相关部门。
日数余量 · 「自受理乘客投诉、举报之日起十日内」
-/
def check_4def67cc9945_41 := remaining .day 10
theorem rule_4def67cc9945_41 (used : Nat) :
    (∃ r : Int, check_4def67cc9945_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4def67cc9945_41 .day 9, check_4def67cc9945_41 .day 10, check_4def67cc9945_41 .day 11, check_4def67cc9945_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第四十九条　客运出租汽车营运起讫点均不在许可的经营区域内的，由交通运输主管部门处以三千元以上一万元以下罚款。
未取得客运出租汽车经营许可或者使用失效、伪造、变造、被注销等无效许可证件的车辆从事客运出租汽车营运的，由交通运输主管部门扣押车辆，并处以三千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
交通运输主管部门依前款规定扣押车辆后，应当在三十日内依法作出行政处理决定；情况复杂的，经部门负责人批准，可以延长，但是延长期限不得超过三十日。依法处理完毕的，交通运输主管部门应当及时返还扣押车辆。无法查明违法行为人或者违法行为人逾期未接受处理的，交通运输主管部门应当及时发布公告。自公告发布之日起六十日内违法行为人仍无法查明或者仍未接受处理的，交通运输主管部门可以对扣押车辆依法作出拍卖等处理；所得款项应当上缴国库或者划入财政专户。被扣押车辆属于拼装车或者被扣押时已经达到报废标准的，移送公安机关交通管理部门收缴，强制报废。
在非巡游车上设置巡游车专用设施、喷涂巡游车专用颜色的，由交通运输主管部门责令改正，没收专用设施，并处以五千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_4def67cc9945_49 := inBand 300000 1000000
theorem rule_4def67cc9945_49 (fen : Nat) :
    check_4def67cc9945_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4def67cc9945_49 299999, check_4def67cc9945_49 300000, check_4def67cc9945_49 1000000, check_4def67cc9945_49 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十条　巡游车经营者违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以二百元以上一千元以下罚款：
（一）在营运车辆上安装语音开放式通信设备的；
（二）未保持车身内外整洁，违反规定投放或者张贴广告的；
（三）未在车辆规定位置放置服务监督卡的；
（四）未按照规定处理乘客投诉的。
任一情形 · 「巡游车经营者违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以二百元以上一千元以下罚款：」
-/
def check_4def67cc9945_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4def67cc9945_50 (x1 x2 x3 x4 : Bool) :
    check_4def67cc9945_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4def67cc9945_50, and_assoc]
example : (check_4def67cc9945_50 false false false false, check_4def67cc9945_50 false false false true, check_4def67cc9945_50 true false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十一条　巡游车经营者违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以二千元以上五千元以下罚款：
（一）车辆退出营运时，未改变车身颜色或者未拆除营运标志和专用设施的；
（二）将营运车辆交给未经从业资格注册或者无服务监督卡的人员营运的；
（三）未按照规定申请检定计价器设备的；
（四）未向驾驶员公示营运收入分配标准的。
任一情形 · 「巡游车经营者违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以二千元以上五千元以下罚款：」
-/
def check_4def67cc9945_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4def67cc9945_51 (x1 x2 x3 x4 : Bool) :
    check_4def67cc9945_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4def67cc9945_51, and_assoc]
example : (check_4def67cc9945_51 false false false false, check_4def67cc9945_51 false false false true, check_4def67cc9945_51 true false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十二条　巡游车经营者所属驾驶员一个月内受到行政处罚的人次，累计达到其营运车辆总数百分之三的，由区交通运输主管部门责令改正，并处以二千元以上五千元以下罚款；累计达到其营运车辆总数百分之五的，由区交通运输主管部门责令违规车辆停止营运三日至十五日。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_4def67cc9945_52 := inBand 200000 500000
theorem rule_4def67cc9945_52 (fen : Nat) :
    check_4def67cc9945_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_4def67cc9945_52 199999, check_4def67cc9945_52 200000, check_4def67cc9945_52 500000, check_4def67cc9945_52 500001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十三条　巡游车经营者有下列情形之一的，由交通运输主管部门收回对应车辆经营权，并注销道路运输证：
（一）采取预收承包费、高额保证金等方式变相转嫁投资风险的；
（二）车辆超过规定营运年限未退出营运的；
（三）伪造、变造客运出租汽车号牌和许可证件非法从事营运的；
（四）发生较大及以上交通运输安全事故且负同等以上责任的；
（五）法律、法规规定的其他情形。
任一情形 · 「巡游车经营者有下列情形之一的，由交通运输主管部门收回对应车辆经营权，并注销道路运输证：」
-/
def check_4def67cc9945_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4def67cc9945_53 (x1 x2 x3 x4 x5 : Bool) :
    check_4def67cc9945_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4def67cc9945_53, and_assoc]
example : (check_4def67cc9945_53 false false false false false, check_4def67cc9945_53 false false false false true, check_4def67cc9945_53 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十五条　网约车平台公司及驾驶员违法使用或者泄露乘客个人信息的，由公安、网信等部门依照各自职责处以二千元以上一万元以下罚款；给信息主体造成损失的，依法承担民事责任；涉嫌犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4def67cc9945_55 := inBand 200000 1000000
theorem rule_4def67cc9945_55 (fen : Nat) :
    check_4def67cc9945_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4def67cc9945_55 199999, check_4def67cc9945_55 200000, check_4def67cc9945_55 1000000, check_4def67cc9945_55 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十六条　网约车平台公司违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）为未取得合法资质的车辆、驾驶员提供网约车营运服务信息对接的；
（二）线下实际提供服务的车辆、驾驶员与线上预约的车辆、驾驶员不一致的；
（三）未按照规定公布运价规则、未将运价调整情况及时报告市价格主管部门并向社会公告的；
（四）不配合相关主管部门调取查阅相关数据信息的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4def67cc9945_56 := inBand 500000 1000000
theorem rule_4def67cc9945_56 (fen : Nat) :
    check_4def67cc9945_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4def67cc9945_56 499999, check_4def67cc9945_56 500000, check_4def67cc9945_56 1000000, check_4def67cc9945_56 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十七条　网约车平台公司有下列情形之一的，由市交通运输主管部门吊销其网约车经营许可证：
（一）连续二年年度服务质量信誉考核等级评定为不合格的；
（二）接入未取得网约车运输证的车辆，受到三次以上行政处罚的；
（三）线上约定服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员不一致，受到三次以上行政处罚的；
（四）不再具备线上线下服务能力的；
（五）利用网络服务平台发布严重危害社会稳定以及其他法律法规禁止传播的信息的；
（六）法律、法规规定的其他情形。
任一情形 · 「网约车平台公司有下列情形之一的，由市交通运输主管部门吊销其网约车经营许可证：」
-/
def check_4def67cc9945_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4def67cc9945_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4def67cc9945_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4def67cc9945_57, and_assoc]
example : (check_4def67cc9945_57 false false false false false false, check_4def67cc9945_57 false false false false false true, check_4def67cc9945_57 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十八条　网约车平台公司及所属驾驶员有下列情形之一的，由市交通运输主管部门吊销其网约车运输证：
（一）发生较大及以上交通运输安全事故且负同等以上责任的；
（二）车辆行驶里程达到六十万千米或者使用年限达到八年，拒不退出网约车营运的；
（三）法律、法规规定的其他情形。
任一情形 · 「网约车平台公司及所属驾驶员有下列情形之一的，由市交通运输主管部门吊销其网约车运输证：」
-/
def check_4def67cc9945_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4def67cc9945_58 (x1 x2 x3 : Bool) :
    check_4def67cc9945_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4def67cc9945_58, and_assoc]
example : (check_4def67cc9945_58 false false false, check_4def67cc9945_58 false false true, check_4def67cc9945_58 true false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第五十九条　驾驶员违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以五十元以上二百元以下罚款：
（一）未保持车身内外整洁的；
（二）在车内吸烟或者营运中进食的；
（三）未按照乘客意愿使用空调、音响等服务设备的；
（四）从事巡游车营运服务时，未明确显示营运状态标志的。
任一情形 · 「驾驶员违反本条例规定，有下列情形之一的，由区交通运输主管部门责令改正，并处以五十元以上二百元以下罚款：」
-/
def check_4def67cc9945_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4def67cc9945_59 (x1 x2 x3 x4 : Bool) :
    check_4def67cc9945_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4def67cc9945_59, and_assoc]
example : (check_4def67cc9945_59 false false false false, check_4def67cc9945_59 false false false true, check_4def67cc9945_59 true false false false) =
    (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第六十条　驾驶员违反本条例规定，有下列情形之一的，由交通运输主管部门处以二百元以上五百元以下罚款；情节严重的，由交通运输主管部门吊销其从业资格证：
（一）议价、拒载、中途甩客倒客、故意绕道行驶的；
（二）未按照规定的计程计价方式和标准收费的；
（三）破坏车载设施设备的；
（四）使用未经检定或者检定不合格的计价器，私自拆除、改装计价器，破坏计价及其附属管理功能的；
（五）在机场、火车站、客运码头、长途客运汽车站、旅游景点等地违规揽客、不服从管理的；
（六）未经乘客允许另载其他乘客的；
（七）从事网约车营运服务时巡游揽客、在巡游车营业站排队候客的。
驾驶员在从事巡游车营运服务过程中，有前款规定的行为，造成恶劣影响的，由交通运输主管部门收回巡游车经营者对应车辆经营权指标。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4def67cc9945_60 := inBand 20000 50000
theorem rule_4def67cc9945_60 (fen : Nat) :
    check_4def67cc9945_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4def67cc9945_60 19999, check_4def67cc9945_60 20000, check_4def67cc9945_60 50000, check_4def67cc9945_60 50001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第六十二条　驾驶员组织或者参与扰乱社会秩序、破坏营运秩序、损害公共利益等违法行为，受到行政拘留或者刑事处罚的，由市交通运输主管部门吊销其从业资格证；巡游车经营者或者网约车平台公司组织、教唆、胁迫、煽动驾驶员参与上述违法行为，情节严重的，由交通运输主管部门处一万元以上三万元以下罚款，并吊销其经营许可证件。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4def67cc9945_62 := inBand 1000000 3000000
theorem rule_4def67cc9945_62 (fen : Nat) :
    check_4def67cc9945_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4def67cc9945_62 999999, check_4def67cc9945_62 1000000, check_4def67cc9945_62 3000000, check_4def67cc9945_62 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第三十七条　审计组对审计事项实施审计后，依据相关法律法规和内部控制制度作出审计评价，对需要整改的事项提出审计意见和建议，编制审计组的审计报告，并征求被审计单位的意见；被审计单位应当自接到审计组的审计报告之日起十日内，将其书面意见送交审计组；逾期未提出书面意见的，视同无异议。
审计组应当将被审计单位的书面意见连同审计组的审计报告一并报送工会经审会。
日数余量 · 「自接到审计组的审计报告之日起十日内」
-/
def check_c6bac84f89d1_37 := remaining .day 10
theorem rule_c6bac84f89d1_37 (used : Nat) :
    (∃ r : Int, check_c6bac84f89d1_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c6bac84f89d1_37 .day 9, check_c6bac84f89d1_37 .day 10, check_c6bac84f89d1_37 .day 11, check_c6bac84f89d1_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第三十八条　工会经审会应当自收到审计组的审计报告之日起十日内，按照相关程序对审计组的审计报告和被审计单位提交的书面意见进行审定核实，并出具工会经审会的审计报告或者审计决定。
工会经审会应当将审计报告或者审计决定及时送达被审计单位。审计报告或者审计决定自送达之日起生效。审计决定应同时报送上级工会经审会备案。
日数余量 · 「自收到审计组的审计报告之日起十日内」
-/
def check_c6bac84f89d1_38 := remaining .day 10
theorem rule_c6bac84f89d1_38 (used : Nat) :
    (∃ r : Int, check_c6bac84f89d1_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c6bac84f89d1_38 .day 9, check_c6bac84f89d1_38 .day 10, check_c6bac84f89d1_38 .day 11, check_c6bac84f89d1_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第四十一条　被审计单位应当根据审计报告或者审计决定要求进行整改和处理。审计报告或者审计决定送达被审计单位后三十日内，被审计单位应当将审计整改、处理结果以书面形式报送对其实施审计的工会经审会。
日数余量 · 「三十日内」
-/
def check_c6bac84f89d1_41 := remaining .day 30
theorem rule_c6bac84f89d1_41 (used : Nat) :
    (∃ r : Int, check_c6bac84f89d1_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6bac84f89d1_41 .day 29, check_c6bac84f89d1_41 .day 30, check_c6bac84f89d1_41 .day 31, check_c6bac84f89d1_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第四十六条　工会审计人员有下列行为之一的，由其所在工会根据有关规定处理：
（一）利用职权谋取私利的；
（二）弄虚作假，徇私舞弊的；
（三）玩忽职守，给国家和工会造成重大损失的；
（四）泄露相关秘密并造成严重后果的。
任一情形 · 「工会审计人员有下列行为之一的，由其所在工会根据有关规定处理：」
-/
def check_c6bac84f89d1_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c6bac84f89d1_46 (x1 x2 x3 x4 : Bool) :
    check_c6bac84f89d1_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c6bac84f89d1_46, and_assoc]
example : (check_c6bac84f89d1_46 false false false false, check_c6bac84f89d1_46 false false false true, check_c6bac84f89d1_46 true false false false) =
    (false, true, true) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文
第四十一条　违反本条例规定，有下列情形之一的，工会应当提请市、区人民政府责令改正，依法处理：
（一）阻挠和限制职工、流动从业的劳动者依法参加工会，拒绝和阻挠上级工会帮助、指导基层和职工建立工会的；
（二）非法撤销、合并工会组织或者将工会组织的机构归属其他工作部门的；
（三）对依法履行职责的工会工作人员进行打击报复、调动工作岗位、解除劳动关系的；
（四）妨碍工会参加职工因工伤亡事故或者职业病危害事故调查处理的；
（五）妨碍工会依法组织职工行使民主权利的；
（六）拒不执行集体合同规定或者最低工资规定的；
（七）侵占、挪用和任意调拨工会经费的；
（八）侵占、挪用和任意调拨工会所属企业、事业单位财产的；
（九）侵犯工会和职工其他合法权益的。
任一情形 · 「违反本条例规定，有下列情形之一的，工会应当提请市、区人民政府责令改正，依法处理：」
-/
def check_045fd4103b9f_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_045fd4103b9f_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_045fd4103b9f_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_045fd4103b9f_41, and_assoc]
example : (check_045fd4103b9f_41 false false false false false false false false false, check_045fd4103b9f_41 false false false false false false false false true, check_045fd4103b9f_41 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文
第四十四条　工会工作人员有下列情形之一的，工会会员和上级工会有权提出追究责任的建议，本级或者上级工会应当依照有关规定处理：
（一）在帮助、指导基层单位和职工建立工会，接转失业和退休人员会员关系，吸收流动从业的劳动者加入工会组织的工作中不依法履行职责的；
（二）在帮助、指导职工和流动从业的劳动者与单位依法签订劳动合同时不履行职责的，对本单位签订劳动合同的情况不履行监督职责的；
（三）在实行平等协商和集体合同制度或者职工（代表）大会、厂务公开制度中不依法履行职责的；
（四）对侵犯职工合法权益的行为应当依法监督而不履行监督职责的；
（五）单位发生伤亡事故或者其他严重危害职工安全和健康的问题时，不及时报告或者不依法调查的；
（六）在主持劳动争议调解工作或者参加劳动争议仲裁工作中不依法履行职责的；
（七）侵占、挪用、任意调拨或者贪污工会经费的；
（八）不依法履行本条例规定的其他义务的。
任一情形 · 「工会工作人员有下列情形之一的，工会会员和上级工会有权提出追究责任的建议，本级或者上级工会应当依照有关规定处理：」
-/
def check_045fd4103b9f_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_045fd4103b9f_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_045fd4103b9f_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_045fd4103b9f_44, and_assoc]
example : (check_045fd4103b9f_44 false false false false false false false false, check_045fd4103b9f_44 false false false false false false false true, check_045fd4103b9f_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第十五条　市容环境卫生责任区的责任要求是：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土；
（三）保持环境卫生设施的整洁、完好。
市容环境卫生责任人应当履行责任区市容环境卫生保洁责任和市人民政府确定的门前市容环境卫生管理责任。
市容环境卫生责任人有权对责任区内破坏市容环境卫生和损坏环境卫生设施的行为进行劝阻、制止，并通知城市管理执法部门查处。
违反第二款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9ac0f760eb03_15 := inBand 5000 50000
theorem rule_9ac0f760eb03_15 (fen : Nat) :
    check_9ac0f760eb03_15 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9ac0f760eb03_15 4999, check_9ac0f760eb03_15 5000, check_9ac0f760eb03_15 50000, check_9ac0f760eb03_15 50001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第十九条　在城市道路设置燃气、电力、通信、供水排水等地下管网检修井和沟渠的所有权人或者维护管理单位，应当在井、沟相应部位设置标志，逐一编号登记并报市城市管理主管部门备案；应当定期巡查，保持井盖、沟盖完好、正位。
所有权人或者维护管理单位发现井盖、沟盖破损、移位或者丢失的，应当在半小时内设置明显警示标志，并在二十四小时内予以更换、补缺或者正位。其他单位或者个人发现井盖、沟盖破损、移位或者丢失的，可以向所在区城市管理主管部门报告；区城市管理主管部门应当在接到报告后半小时内设置明显警示标志，并及时通知所有权人或者维护管理单位在二十四小时内予以更换、补缺或者正位。所有权人或者维护管理单位未在规定时间内设置警示标志或者更换、补缺、正位的，责令改正；拒不改正的，每处处一千元罚款，但罚款最高不超过二万元。
任何单位和个人不得损坏、挪用城市道路上设置的井盖、沟盖。违反规定的，处一千元以上五千元以下罚款。故意损毁、盗窃、非法销售或者收购井盖、沟盖的，由公安机关依照有关法律、法规的规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9ac0f760eb03_19 := inBand 100000 500000
theorem rule_9ac0f760eb03_19 (fen : Nat) :
    check_9ac0f760eb03_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9ac0f760eb03_19 99999, check_9ac0f760eb03_19 100000, check_9ac0f760eb03_19 500000, check_9ac0f760eb03_19 500001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十条　在城市道路和其他公共场所上空及住宅、楼宇之间或者楼顶设置架空管线、无线电基站、塔（杆）的，应当符合本市城市容貌标准的有关规定。违反规定的，责令限期改正；逾期不改正的，对个人处五百元以上二千元以下罚款，对单位处五千元以上二万元以下罚款。
禁止在城市道路和其他公共场所的护栏、电线杆、路牌等设施上晾晒、吊挂物品。
不得在城市主要道路临街建筑物的阳台外、窗外、屋顶堆放、晾晒、吊挂有碍市容的物品。
违反本条第二款、第三款规定的，责令改正；拒不改正的，处五十元以上三百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_20 := inBand 50000 200000
theorem rule_9ac0f760eb03_20 (fen : Nat) :
    check_9ac0f760eb03_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ac0f760eb03_20 49999, check_9ac0f760eb03_20 50000, check_9ac0f760eb03_20 200000, check_9ac0f760eb03_20 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十二条　任何单位和个人不得擅自占用城市道路、桥梁、广场、地下通道及其他公共场所堆放物品、摆摊设点、销售商品。经依法批准临时占用城市道路或者其他公共场所从事经营活动的，应当按照批准的时间、地点及要求进行。违反规定的，责令改正；拒不改正的，按占地面积每平方米三百元的标准处罚款，但罚款最高不超过二万元。涉嫌无证（照）经营的，依照国家有关法律法规予以查处。以机动车为工具占用城市道路从事经营活动，违反道路交通安全管理规定的，由公安交通管理部门依照《中华人民共和国道路交通安全法》的规定予以处理。
区人民政府在不影响消防安全、道路通行和居民生活的前提下，可以在本辖区内划定临时设摊经营的区域，经市城市管理主管部门批准后公布。在临时设摊区域内的经营者应当遵守有关经营时间、地点等管理规定，保持场地清洁。
经依法批准临时占用城市道路或者其他公共场所举办活动的，应当保持活动场所市容环境卫生整洁。违反规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
临街门店的经营者不得超出门、窗外墙摆卖、经营、作业或者展示商品。违反规定的，责令改正；拒不改正的，按超出面积每平方米三百元的标准处罚款，但罚款最高不超过二万元。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_22 := inBand 20000 200000
theorem rule_9ac0f760eb03_22 (fen : Nat) :
    check_9ac0f760eb03_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9ac0f760eb03_22 19999, check_9ac0f760eb03_22 20000, check_9ac0f760eb03_22 200000, check_9ac0f760eb03_22 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十五条　门面招牌、户外广告、指示牌的设置人应当加强日常管理，保持外型美观、安全牢固和亮化设施功能完好。门面招牌、户外广告、指示牌画面污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。
门面招牌应当符合市城市管理主管部门制定的设置规范。
设置户外广告应当符合本市户外广告设施规划和设置技术规范，并严格按照批准要求和期限设置。
违反第一款、第二款规定的，责令限期改正或者拆除；逾期不改正或者拆除的，处五十元以上五百元以下罚款。
违反第三款规定，未经批准或者未按照批准的要求和期限设置户外广告的，责令限期拆除或者改正，并可以按每平方米二千元的标准处罚款，但罚款最高不得超过十万元；逾期不拆除或者改正的，申请人民法院强制执行。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9ac0f760eb03_25 := inBand 5000 50000
theorem rule_9ac0f760eb03_25 (fen : Nat) :
    check_9ac0f760eb03_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9ac0f760eb03_25 4999, check_9ac0f760eb03_25 5000, check_9ac0f760eb03_25 50000, check_9ac0f760eb03_25 50001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十六条　区城市管理主管部门应当按照规划设置公共信息栏，供市民发布信息，并负责日常管理和维护。
任何单位和个人不得在城市道路、电线杆、建筑物、构筑物或者其他公共场所、设施上涂写、刻画。违反规定的，责令清除，并按每处五十元的标准处罚款。指使涂写、刻画的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
经城市管理主管部门批准张贴、悬挂宣传品的，应当按照批准的范围、地点、数量、规格、内容和期限设置，保持整洁美观，文字规范，无破损、无残缺。违反规定的，责令改正；拒不改正的，处五十元以上五百元以下罚款。擅自组织张贴、悬挂宣传品的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9ac0f760eb03_26 := inBand 5000 50000
theorem rule_9ac0f760eb03_26 (fen : Nat) :
    check_9ac0f760eb03_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9ac0f760eb03_26 4999, check_9ac0f760eb03_26 5000, check_9ac0f760eb03_26 50000, check_9ac0f760eb03_26 50001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十七条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、纸屑、烟蒂、饮料罐、饭盒、口香糖、塑料袋等废弃物；
（二）从建筑物内、车内向外抛掷废弃物；
（三）在道路或公共场所抛撒、焚烧纸课、冥票等丧葬用品；
（四）在露天场地或者公共垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（五）乱倒污水，乱扔动物尸体等废弃物；
（六）当街冲洗石料；
（七）在城市道路、广场等公共场所清洗车辆。
有前款第一项至第五项行为，违反《中华人民共和国生态环境法典》、《中华人民共和国动物防疫法》等法律、法规规定的，依照有关规定予以处罚；违反前款第六项、第七项规定的，责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_27 := inBand 50000 200000
theorem rule_9ac0f760eb03_27 (fen : Nat) :
    check_9ac0f760eb03_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ac0f760eb03_27 49999, check_9ac0f760eb03_27 50000, check_9ac0f760eb03_27 200000, check_9ac0f760eb03_27 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十八条　单位和个人不得饲养鸡、鸭、鹅、猪、羊等家禽家畜和食用鸽，因教学、科研等特殊需要饲养的除外。违反规定，影响市容环境卫生的，责令限期处理；逾期不处理的，予以没收。
饲养宠物、信鸽，应当符合有关规定，并采取措施防止影响周围环境卫生。违反规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9ac0f760eb03_28 := inBand 5000 20000
theorem rule_9ac0f760eb03_28 (fen : Nat) :
    check_9ac0f760eb03_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9ac0f760eb03_28 4999, check_9ac0f760eb03_28 5000, check_9ac0f760eb03_28 20000, check_9ac0f760eb03_28 20001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第二十九条　生活垃圾的收集，应当采取方便居民的方式，做到日产日清，并逐步实行生活垃圾的分类投放、收集、运输。
单位和个人应当按照规定的地点和方式投放生活垃圾。
违反本条规定的，责令改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处五万元以上五十万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9ac0f760eb03_29 := inBand 10000 100000
theorem rule_9ac0f760eb03_29 (fen : Nat) :
    check_9ac0f760eb03_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9ac0f760eb03_29 9999, check_9ac0f760eb03_29 10000, check_9ac0f760eb03_29 100000, check_9ac0f760eb03_29 100001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十条　新建、改建及扩建工程，建设单位或者施工单位应当公示工程开工及竣工时间。
建设单位应当到城市管理主管部门办理建筑垃圾处置核准手续；建设单位通过合同约定由施工单位负责处置建筑垃圾的，由施工单位办理建筑垃圾处置核准手续。
居民装饰装修房屋产生的建筑垃圾，应当按照规定投放到指定地点，不得与生活垃圾混倒。
违反第二款规定，未经核准处置建筑垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。违反第三款规定的，责令改正，并处一百元以上一千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_9ac0f760eb03_30 := inBand 10000000 100000000
theorem rule_9ac0f760eb03_30 (fen : Nat) :
    check_9ac0f760eb03_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9ac0f760eb03_30 9999999, check_9ac0f760eb03_30 10000000, check_9ac0f760eb03_30 100000000, check_9ac0f760eb03_30 100000001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十一条　从事厨余垃圾经营性收集、运输、处置的单位应当依法取得收集、运输、处置服务许可证。未经许可从事经营性厨余垃圾收集、运输或者处置活动的，责令停止违法行为，没收非法收集、运输、处置的厨余垃圾及其他相关非法物品，并处三万元罚款。构成犯罪的，依法追究刑事责任。
从事餐饮服务、集体供餐、食品生产加工等活动的单位和个人产生的厨余垃圾，应当按照规定交由取得许可的专业服务单位收集、运输。违反规定，将厨余垃圾交由未取得许可的单位或者个人收集、运输的，对个人处一千元以上三千元以下罚款，对单位处一万元以上三万元以下罚款。
产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，对个人处一百元以上五百元以下罚款，对单位处十万元以上一百万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9ac0f760eb03_31 := inBand 100000 300000
theorem rule_9ac0f760eb03_31 (fen : Nat) :
    check_9ac0f760eb03_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9ac0f760eb03_31 99999, check_9ac0f760eb03_31 100000, check_9ac0f760eb03_31 300000, check_9ac0f760eb03_31 300001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十二条　公共厕所粪便应当排入贮（化）粪池或者污水处理系统。未接入贮（化）粪池或者污水处理系统的粪便，应当倾倒在指定场所的容器内。
贮（化）粪池的市容环境卫生责任人应当定期疏通，防止粪便外溢。
违反本条规定的，责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_32 := inBand 50000 200000
theorem rule_9ac0f760eb03_32 (fen : Nat) :
    check_9ac0f760eb03_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ac0f760eb03_32 49999, check_9ac0f760eb03_32 50000, check_9ac0f760eb03_32 200000, check_9ac0f760eb03_32 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十三条　建设单位、施工单位应当按照规定在临街建设工程施工工地设置硬质围档或者围墙遮挡并保持完好、整洁，硬化进出口通道，设置车辆冲洗设施，落实车辆冲洗保洁措施。停工工地应当及时整理并作必要的覆盖。违反规定的，由建设主管部门依法予以处理。
建设工程竣工后，应当在规定的时间内清理和平整场地。
禁止向工地外地表排放污水、污物。车辆驶出工地不得污染路面。
未经市城市管理主管部门批准，不得利用施工围挡发布商业广告。
建设单位、施工单位违反第二款规定的，责令改正，并可以处五百元以上二千元以下罚款；违反第三款规定的，责令清除污染物，并按污染面积每平方米一百元的标准处罚款；违反第四款规定的，按照本条例第二十五条第五款的规定处理。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_33 := inBand 50000 200000
theorem rule_9ac0f760eb03_33 (fen : Nat) :
    check_9ac0f760eb03_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ac0f760eb03_33 49999, check_9ac0f760eb03_33 50000, check_9ac0f760eb03_33 200000, check_9ac0f760eb03_33 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十五条　从事车辆清洗业务，应当按照行业标准配置导水池、污水沉淀池等必要设施，防止污水流溢。
从事废品收购和废弃物接纳作业的，应当保持经营场所周围环境卫生整洁，采取措施防止污水流溢或者废弃物向外散落。
违反本条规定的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ac0f760eb03_35 := inBand 50000 200000
theorem rule_9ac0f760eb03_35 (fen : Nat) :
    check_9ac0f760eb03_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ac0f760eb03_35 49999, check_9ac0f760eb03_35 50000, check_9ac0f760eb03_35 200000, check_9ac0f760eb03_35 200001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第三十六条　因栽培、修剪树木、花草等作业留下渣土、枝叶等杂物的，作业单位应当及时清除。
维护城市道路、维修管道、清理窨井、疏浚管道等产生的淤泥及其他废弃物，作业单位应当及时清运，并清理作业场地。
违反本条规定的，责令及时清除；拒不清除的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9ac0f760eb03_36 := inBand 100000 500000
theorem rule_9ac0f760eb03_36 (fen : Nat) :
    check_9ac0f760eb03_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9ac0f760eb03_36 99999, check_9ac0f760eb03_36 100000, check_9ac0f760eb03_36 500000, check_9ac0f760eb03_36 500001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第四十条　推行市容环境卫生作业服务社会化。
鼓励具备相应资金、技术、人员、设备的单位和个人兴办市容环境卫生作业企业。
从事城市生活垃圾经营性清扫、收集、运输、处置服务的，应当经城市管理主管部门批准。
违反第三款规定的，责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_9ac0f760eb03_40 := inBand 500000 1000000
theorem rule_9ac0f760eb03_40 (fen : Nat) :
    check_9ac0f760eb03_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9ac0f760eb03_40 499999, check_9ac0f760eb03_40 500000, check_9ac0f760eb03_40 1000000, check_9ac0f760eb03_40 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第四十四条　各类公共场所、商品交易市场的管理单位或者经营单位，应当按照规定和标准设置垃圾收集容器、供社会公众使用的厕所等环境卫生设施。未按照规定和标准设置垃圾收集容器的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。未按照规定和标准设置供社会公众使用的厕所的，责令限期改正，并可以处二千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9ac0f760eb03_44 := inBand 5000 50000
theorem rule_9ac0f760eb03_44 (fen : Nat) :
    check_9ac0f760eb03_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9ac0f760eb03_44 4999, check_9ac0f760eb03_44 5000, check_9ac0f760eb03_44 50000, check_9ac0f760eb03_44 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
