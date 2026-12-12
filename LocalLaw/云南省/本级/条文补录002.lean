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

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第三十九条　用人单位不代扣代缴或者迟延缴纳失业保险费的，由地方税务机关责令限期缴纳，逾期拒不缴纳的，除补缴欠缴数额外，从欠缴之日起按日加收欠缴费额万分之五的滞纳金，并对直接负责的主管人员和其他直接责任人员处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_5613db692789_39 := inBand 500000 2000000
theorem rule_5613db692789_39 (fen : Nat) :
    check_5613db692789_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5613db692789_39 499999, check_5613db692789_39 500000, check_5613db692789_39 2000000, check_5613db692789_39 2000001) =
    (false, true, true, false) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第十四条　申请设立学前教育机构应当具备下列条件：
（一）有稳定的经费来源和符合规定的固定场所、配套设施；
（二）符合国家和省规定要求的学前教育机构负责人、教师、保育员等人员，其中，教职工的数量应当符合省规定的生师比标准；
（三）有健全的安全保障制度和卫生保健制度；
（四）国家和省规定的其他办学条件。
全部条件 · 「申请设立学前教育机构应当具备下列条件：」
-/
def check_f8a63c1ff232_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f8a63c1ff232_14 (x1 x2 x3 x4 : Bool) :
    check_f8a63c1ff232_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f8a63c1ff232_14, and_assoc]
example : (check_f8a63c1ff232_14 true true true true, check_f8a63c1ff232_14 true true true false, check_f8a63c1ff232_14 false true true true) =
    (true, false, false) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第十七条　申请设立学前教育机构的，举办者应当向所在地县级教育行政部门提出书面申请，并提交国家和省规定的相关材料。教育行政部门应当自受理申请之日起20日内作出是否批准的书面决定并送达申请人；不予批准的，应当书面说明理由。
县级教育行政部门对批准设立的公办学前教育机构发给办学登记证；对批准设立的民办学前教育机构发给办学许可证，同时报州（市）教育行政部门备案，并将批准设立的民办学前教育机构及其章程向社会公开。
公办学前教育机构取得办学登记证后，依法经所在地县级机构编制管理部门登记取得法人资格；民办学前教育机构取得办学许可证后，依法经所在地县级民政部门登记取得法人资格。
日数余量 · 「自受理申请之日起20日内」
-/
def check_f8a63c1ff232_17 := remaining .day 20
theorem rule_f8a63c1ff232_17 (used : Nat) :
    (∃ r : Int, check_f8a63c1ff232_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f8a63c1ff232_17 .day 19, check_f8a63c1ff232_17 .day 20, check_f8a63c1ff232_17 .day 21, check_f8a63c1ff232_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第二十四条　学前教育机构工作人员应当尊重和爱护学龄前儿童，不得有下列行为：
（一）歧视进城务工人员子女、残疾儿童或者其他学龄前儿童；
（二）对学龄前儿童实施体罚、变相体罚或者其他有损人格尊严的行为；
（三）侵犯学龄前儿童其他合法权益。
禁止行为 · 「学前教育机构工作人员应当尊重和爱护学龄前儿童，不得有下列行为：」
-/
def check_f8a63c1ff232_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f8a63c1ff232_24 (x1 x2 x3 : Bool) :
    check_f8a63c1ff232_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f8a63c1ff232_24, and_assoc]
example : (check_f8a63c1ff232_24 false false false, check_f8a63c1ff232_24 false false true, check_f8a63c1ff232_24 true false false) =
    (false, true, true) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第二十五条　学前教育机构不得有下列行为：
（一）提供不符合卫生安全标准的食品；
（二）使用有安全隐患的建筑物、活动场地、设施、交通工具；
（三）使用有毒、有害物质制作的教具、玩具和用具；
（四）组织学龄前儿童参加商业性活动和无安全保障的其他活动。
禁止行为 · 「学前教育机构不得有下列行为：」
-/
def check_f8a63c1ff232_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8a63c1ff232_25 (x1 x2 x3 x4 : Bool) :
    check_f8a63c1ff232_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8a63c1ff232_25, and_assoc]
example : (check_f8a63c1ff232_25 false false false false, check_f8a63c1ff232_25 false false false true, check_f8a63c1ff232_25 true false false false) =
    (false, true, true) := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第五十一条　发生学校安全事故的，教职员工、学生、学生父母或者其他监护人以及其他有关人员应当配合有关部门依法调查处理。
任何单位和个人不得干扰学校安全事故的调查处理，有下列行为之一的，公安机关应当依法及时处置：
（一）故意伤害他人或者侵占、故意损毁学校公私财物；
（二）采用堵塞大门、围堵办公场所和道路、拉挂横幅等方式扰乱学校正常教育教学秩序；
（三）以不准离开工作场所等方式非法限制教职员工、学生人身自由；
（四）跟踪、纠缠、侮辱、恐吓、威胁教职员工、学生或者散布恐怖言论；
（五）制造、散布谣言，编造、故意传播虚假、不实信息；
（六）法律、法规规定的其他行为。
任一情形 · 「任何单位和个人不得干扰学校安全事故的调查处理，有下列行为之一的，公安机关应当依法及时处置：」
-/
def check_97b28c9ae061_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_97b28c9ae061_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_97b28c9ae061_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_97b28c9ae061_51, and_assoc]
example : (check_97b28c9ae061_51 false false false false false false, check_97b28c9ae061_51 false false false false false true, check_97b28c9ae061_51 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第五十九条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_97b28c9ae061_59 := reached 20250901
theorem rule_97b28c9ae061_59 (d : Nat) (h : check_97b28c9ae061_59 d) (later : Nat) (le : d ≤ later) :
    check_97b28c9ae061_59 later := reached_later h le
example : ¬ check_97b28c9ae061_59 20250831 ∧ check_97b28c9ae061_59 20250901 := by
  unfold check_97b28c9ae061_59 reached
  decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第三十六条　生产经营单位不得有下列行为：
（一）提供不符合安全技术标准的劳动工具、劳动防护用品和自救器材，或者以货币等形式替代发放劳动防护用品；
（二）关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁相关数据、信息、影像资料；
（三）因从业人员的建议、批评、检举和控告或者因拒绝违章指挥、强令冒险作业以及因紧急情况下停止作业或者采取紧急撤离措施，降低从业人员工资、福利等待遇或者解除与其订立的劳动合同等；
（四）与从业人员订立协议，免除或者减轻其对从业人员因生产安全事故伤亡依法应承担的责任；
（五）法律、法规规定的其他禁止性行为。
禁止行为 · 「生产经营单位不得有下列行为：」
-/
def check_2f23ad7f1a9c_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2f23ad7f1a9c_36 (x1 x2 x3 x4 x5 : Bool) :
    check_2f23ad7f1a9c_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2f23ad7f1a9c_36, and_assoc]
example : (check_2f23ad7f1a9c_36 false false false false false, check_2f23ad7f1a9c_36 false false false false true, check_2f23ad7f1a9c_36 true false false false false) =
    (false, true, true) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第四十三条　负有安全生产监督管理职责的部门应当实行安全生产诚信分类管理，建立安全生产违法行为信息库，对违法行为情节严重的生产经营单位及其有关从业人员，及时向社会公告，并通报有关部门和机构。有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员采取联合惩戒措施，并向社会公示。
负有安全生产监督管理职责的部门应当加强对生产经营单位行政处罚信息的及时归集、共享、应用和公开，对生产经营单位作出处罚决定后7个工作日内在监管部门公示系统予以公开曝光。
工作日数余量 · 「7个工作日内」
-/
def check_2f23ad7f1a9c_43 := remaining .workday 7
theorem rule_2f23ad7f1a9c_43 (used : Nat) :
    (∃ r : Int, check_2f23ad7f1a9c_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2f23ad7f1a9c_43 .workday 6, check_2f23ad7f1a9c_43 .workday 7, check_2f23ad7f1a9c_43 .workday 8, check_2f23ad7f1a9c_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第五十七条　生产经营单位违反本条例第十三条、第十六条、第十九条、第二十一条规定的，责令限期改正，处2万元以上10万元以下的罚款；逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_2f23ad7f1a9c_57 := inBand 2000000 10000000
theorem rule_2f23ad7f1a9c_57 (fen : Nat) :
    check_2f23ad7f1a9c_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2f23ad7f1a9c_57 1999999, check_2f23ad7f1a9c_57 2000000, check_2f23ad7f1a9c_57 10000000, check_2f23ad7f1a9c_57 10000001) =
    (false, true, true, false) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第五十八条　生产经营单位的主要负责人未履行本条例第十七条规定职责的，责令限期改正，处2万元以上5万元以下的罚款；逾期未改正的，处5万元以上10万元以下的罚款，责令生产经营单位停产停业整顿；导致发生生产安全事故的，给予撤职处分，构成犯罪的，依法追究刑事责任。
依照前款规定受刑事处罚或者撤职处分的，自刑罚执行完毕或者受处分之日起，五年内不得担任任何生产经营单位的主要负责人；对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
生产经营单位的主要负责人未履行本条例第十七条规定职责，导致发生生产安全事故的，由应急管理部门依照下列规定处以罚款：
（一）发生一般事故的，处上一年年收入40%的罚款；
（二）发生较大事故的，处上一年年收入60%的罚款；
（三）发生重大事故的，处上一年年收入80%的罚款；
（四）发生特别重大事故的，处上一年年收入100%的罚款。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_2f23ad7f1a9c_58 := inBand 2000000 5000000
theorem rule_2f23ad7f1a9c_58 (fen : Nat) :
    check_2f23ad7f1a9c_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2f23ad7f1a9c_58 1999999, check_2f23ad7f1a9c_58 2000000, check_2f23ad7f1a9c_58 5000000, check_2f23ad7f1a9c_58 5000001) =
    (false, true, true, false) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第六十条　建设项目设计、施工、建设单位违反本条例第二十二条第二款、第三款、第四款规定的，责令限期改正，可以处1万元以上5万元以下的罚款；逾期未改正的，处5万元以上30万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处1万元以上2万元以下的罚款；情节严重的，责令停产停业整顿。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_2f23ad7f1a9c_60 := inBand 1000000 5000000
theorem rule_2f23ad7f1a9c_60 (fen : Nat) :
    check_2f23ad7f1a9c_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2f23ad7f1a9c_60 999999, check_2f23ad7f1a9c_60 1000000, check_2f23ad7f1a9c_60 5000000, check_2f23ad7f1a9c_60 5000001) =
    (false, true, true, false) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第六十一条　承担安全评价、认证、检测、检验职责的机构违反本条例第四十六条第一款规定出具失实报告的，责令停业整顿，并处3万元以上10万元以下的罚款；给他人造成损害的，依法承担赔偿责任。
承担安全评价、认证、检测、检验职责的机构租借资质、挂靠、出具虚假报告的，没收违法所得；违法所得在10万元以上的，并处违法所得2倍以上5倍以下的罚款；没有违法所得或者违法所得不足10万元的，单处或者并处10万元以上20万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下的罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任；构成犯罪的，依法追究刑事责任。
对有前款违法行为的机构及其直接责任人员，吊销其相应资质和资格，五年内不得从事安全评价、认证、检测、检验等工作，情节严重的，实行终身行业和职业禁入。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_2f23ad7f1a9c_61 := inBand 3000000 10000000
theorem rule_2f23ad7f1a9c_61 (fen : Nat) :
    check_2f23ad7f1a9c_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2f23ad7f1a9c_61 2999999, check_2f23ad7f1a9c_61 3000000, check_2f23ad7f1a9c_61 10000000, check_2f23ad7f1a9c_61 10000001) =
    (false, true, true, false) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第六十二条　其他为安全生产提供技术、培训和管理等服务的机构、行业协会、社会组织和有关人员违反本条例第四十六条第二款规定的，没收违法所得，并处5万元以上10万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下的罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_2f23ad7f1a9c_62 := inBand 5000000 10000000
theorem rule_2f23ad7f1a9c_62 (fen : Nat) :
    check_2f23ad7f1a9c_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2f23ad7f1a9c_62 4999999, check_2f23ad7f1a9c_62 5000000, check_2f23ad7f1a9c_62 10000000, check_2f23ad7f1a9c_62 10000001) =
    (false, true, true, false) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第六十四条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_2f23ad7f1a9c_64 := reached 20261101
theorem rule_2f23ad7f1a9c_64 (d : Nat) (h : check_2f23ad7f1a9c_64 d) (later : Nat) (le : d ≤ later) :
    check_2f23ad7f1a9c_64 later := reached_later h le
example : ¬ check_2f23ad7f1a9c_64 20261031 ∧ check_2f23ad7f1a9c_64 20261101 := by
  unfold check_2f23ad7f1a9c_64 reached
  decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文
第十五条　宗教团体和寺观教堂开展培养宗教教职人员的宗教教育培训，学习时间在3个月以上的，报培训所在地州（市）人民政府宗教事务部门审批。作出批准决定的，批准机关应当在批准之日起10日内报省人民政府宗教事务部门备案。学习时间不满3个月的，报培训所在地县级人民政府宗教事务部门备案。
日数余量 · 「10日内」
-/
def check_e4e4c62831a2_15 := remaining .day 10
theorem rule_e4e4c62831a2_15 (used : Nat) :
    (∃ r : Int, check_e4e4c62831a2_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e4e4c62831a2_15 .day 9, check_e4e4c62831a2_15 .day 10, check_e4e4c62831a2_15 .day 11, check_e4e4c62831a2_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_e4e4c62831a2_45 := reached 20220101
theorem rule_e4e4c62831a2_45 (d : Nat) (h : check_e4e4c62831a2_45 d) (later : Nat) (le : d ≤ later) :
    check_e4e4c62831a2_45 later := reached_later h le
example : ¬ check_e4e4c62831a2_45 20211231 ∧ check_e4e4c62831a2_45 20220101 := by
  unfold check_e4e4c62831a2_45 reached
  decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文
第三十七条　学校不得有下列行为：
（一）拒绝接收应当在本校接受义务教育的适龄儿童、少年就学；
（二）将测试成绩、竞赛成绩、奖励、资质证书、捐助等作为入学条件和编班依据；
（三）未按照本办法规定公布接收学生的情况；
（四）责令学生退学、强迫学生转学、开除学生；
（五）选用未经审定的教科书；
（六）违反课程设置规定、课时安排、课程标准和教育教学计划开展教学活动；
（七）剥夺学生参加初中学业水平考试和高中阶段入学考试资格；
（八）违反规定收取或者使用费用；
（九）组织学生参加商业性庆典或者有安全隐患的活动；
（十）向媒体提供升学率、升学考试平均成绩和高分数学生等情况。
禁止行为 · 「学校不得有下列行为：」
-/
def check_e8176409a317_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e8176409a317_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e8176409a317_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e8176409a317_37, and_assoc]
example : (check_e8176409a317_37 false false false false false false false false false false, check_e8176409a317_37 false false false false false false false false false true, check_e8176409a317_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文
第三十八条　教师不得有下列行为：
（一）体罚或者变相体罚学生；
（二）歧视学生；
（三）要求学生征订规定外的教辅读物；
（四）其他违背教育公平原则、素质教育要求和损害学生人格尊严、身心健康等言行。
禁止行为 · 「教师不得有下列行为：」
-/
def check_e8176409a317_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e8176409a317_38 (x1 x2 x3 x4 : Bool) :
    check_e8176409a317_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e8176409a317_38, and_assoc]
example : (check_e8176409a317_38 false false false false, check_e8176409a317_38 false false false true, check_e8176409a317_38 true false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文
第三十九条　任何单位和个人不得有下列行为：
（一）未履行对义务教育经费保障职责，侵占、挪用或者扣减义务教育经费；
（二）向学校、教师和学生非法收取、摊派费用，强制学校、教师和学生订购教辅读物、参考资料、报刊杂志和食品等；
（三）向教育行政部门、学校或者教师下达升学指标或者规定考试成绩提高幅度；
（四）组织或者要求学校组织学生参加与教育教学活动无关的集会、商业演出等活动；
（五）未经同级教育行政部门批准，抽调教师从事非教学活动。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_e8176409a317_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e8176409a317_39 (x1 x2 x3 x4 x5 : Bool) :
    check_e8176409a317_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e8176409a317_39, and_assoc]
example : (check_e8176409a317_39 false false false false false, check_e8176409a317_39 false false false false true, check_e8176409a317_39 true false false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第五十四条　违反本办法第三十四条第二款规定的，从事长途客运的网络预约出租汽车的业务经营者、服务提供者，由公安机关、交通运输行政部门给予警告；情节严重的，处10万元以上50万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处10万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_476f89d34f92_54 := inBand 10000000 50000000
theorem rule_476f89d34f92_54 (fen : Nat) :
    check_476f89d34f92_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_476f89d34f92_54 9999999, check_476f89d34f92_54 10000000, check_476f89d34f92_54 50000000, check_476f89d34f92_54 50000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第五十五条　违反本办法第三十五条规定的，由公安机关责令改正；拒不改正的，处10万元以上50万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处10万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_476f89d34f92_55 := inBand 10000000 50000000
theorem rule_476f89d34f92_55 (fen : Nat) :
    check_476f89d34f92_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_476f89d34f92_55 9999999, check_476f89d34f92_55 10000000, check_476f89d34f92_55 50000000, check_476f89d34f92_55 50000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第五十七条　违反本办法第三十七条规定的，由商务行政部门责令改正；拒不改正的，对单位处2万元以上10万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处2000元以上1万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_476f89d34f92_57 := inBand 2000000 10000000
theorem rule_476f89d34f92_57 (fen : Nat) :
    check_476f89d34f92_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_476f89d34f92_57 1999999, check_476f89d34f92_57 2000000, check_476f89d34f92_57 10000000, check_476f89d34f92_57 10000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第五十八条　违反本办法第三十八条第一款规定的，由公安机关给予警告，可以并处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_476f89d34f92_58 := inBand 200000 1000000
theorem rule_476f89d34f92_58 (fen : Nat) :
    check_476f89d34f92_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_476f89d34f92_58 199999, check_476f89d34f92_58 200000, check_476f89d34f92_58 1000000, check_476f89d34f92_58 1000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第六十条　本办法自2025年9月1日起施行。
施行日 · 「本办法自2025年9月1日起施行。」
-/
def check_476f89d34f92_60 := reached 20250901
theorem rule_476f89d34f92_60 (d : Nat) (h : check_476f89d34f92_60 d) (later : Nat) (le : d ≤ later) :
    check_476f89d34f92_60 later := reached_later h le
example : ¬ check_476f89d34f92_60 20250831 ∧ check_476f89d34f92_60 20250901 := by
  unfold check_476f89d34f92_60 reached
  decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第十三条　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的20日前，由其办事机构将专项工作报告送有关委员会征求意见；有关委员会应当在5个工作日内提出意见，由常务委员会办事机构回复人民政府、监察委员会、人民法院或者人民检察院。人民政府、监察委员会、人民法院或者人民检察院对报告修改后，在常务委员会举行会议的10日前送交常务委员会办事机构。
常务委员会办事机构应当在常务委员会举行会议的7日前，将专项工作报告发给常务委员会组成人员。
工作日数余量 · 「5个工作日内」
-/
def check_3bc990566fe4_13 := remaining .workday 5
theorem rule_3bc990566fe4_13 (used : Nat) :
    (∃ r : Int, check_3bc990566fe4_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3bc990566fe4_13 .workday 4, check_3bc990566fe4_13 .workday 5, check_3bc990566fe4_13 .workday 6, check_3bc990566fe4_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第六十二条　调查委员会应当在成立之日起60日内完成特定问题调查；涉及重大复杂问题的，经主任会议决定，可以延长30日。
调查委员会应当集体讨论问题。特定问题调查结束后，应当于15日内提出书面报告。调查报告的内容应当包括调查过程、调查结论及其依据和处理建议等。调查委员会成员应当在调查报告上署名。
调查委员会成员对调查结论、处理建议有不同意见的，应当在调查报告中写明。
特定问题调查报告由主任会议决定提请常务委员会会议审议。常务委员会根据调查报告，可以作出相应的决议、决定。
日数余量 · 「60日内」
-/
def check_3bc990566fe4_62 := remaining .day 60
theorem rule_3bc990566fe4_62 (used : Nat) :
    (∃ r : Int, check_3bc990566fe4_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3bc990566fe4_62 .day 59, check_3bc990566fe4_62 .day 60, check_3bc990566fe4_62 .day 61, check_3bc990566fe4_62 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第三十四条　妇女的人身自由不受侵犯。禁止下列行为：
（一）非法搜查妇女的身体；
（二）非法拘禁或者以其他方法非法限制、剥夺妇女的人身自由；
（三）绑架或者拐卖妇女；
（四）其他侵害妇女人身自由的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_8db231baf677_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8db231baf677_34 (x1 x2 x3 x4 : Bool) :
    check_8db231baf677_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8db231baf677_34, and_assoc]
example : (check_8db231baf677_34 false false false false, check_8db231baf677_34 false false false true, check_8db231baf677_34 true false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第三十五条　妇女的生命健康权不受侵犯。禁止下列行为：
（一）对胎儿进行非医学需要的性别鉴定和选择性别的人工终止妊娠；
（二）溺、弃、残害女婴；
（三）强迫妇女生育或者歧视、虐待生育女婴的妇女和不育妇女；
（四）虐待或者遗弃病、残妇女和老年妇女；
（五）招用女童工或者以各种手段摧残女性未成年人身心健康；
（六）其他侵害妇女生命健康权的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_8db231baf677_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8db231baf677_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8db231baf677_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8db231baf677_35, and_assoc]
example : (check_8db231baf677_35 false false false false false false, check_8db231baf677_35 false false false false false true, check_8db231baf677_35 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第三十六条　妇女的人格尊严不受侵犯。禁止下列行为：
（一）侮辱、诽谤妇女；
（二）在影视、音像、广播、书籍或者报刊等传播媒介中有损害妇女人格的内容；
（三）在广告、装潢、招贴中含有歧视或者侮辱妇女的内容；
（四）宣扬或者散布妇女的隐私；
（五）未经妇女本人同意，以营利为目的在商标、广告、出版物、橱窗装饰以及其他场合使用妇女的肖像；
（六）其他侵害妇女人格尊严的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_8db231baf677_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8db231baf677_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8db231baf677_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8db231baf677_36, and_assoc]
example : (check_8db231baf677_36 false false false false false false, check_8db231baf677_36 false false false false false true, check_8db231baf677_36 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第四十三条　夫妻离婚时，双方因子女抚养问题发生争执不能达成协议时，有下列情形之一，而且子女随母亲生活对成长无不利影响的，应当优先考虑女方的合理要求：
（一）子女在两周岁以下的；
（二）女方已做绝育手术或者因其他原因丧失生育能力的；
（三）子女随母亲单独生活时间较长的；
（四）女方无其他子女，而对方尚有其他子女的；
（五）子女随父亲生活对成长不利的；
（六）有其他应当优先考虑女方情形的。
任一情形 · 「夫妻离婚时，双方因子女抚养问题发生争执不能达成协议时，有下列情形之一，而且子女随母亲生活对成长无不利影响的，应当优先考虑女方的合理要求：」
-/
def check_8db231baf677_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8db231baf677_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8db231baf677_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8db231baf677_43, and_assoc]
example : (check_8db231baf677_43 false false false false false false, check_8db231baf677_43 false false false false false true, check_8db231baf677_43 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文
第三十五条　违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工代表大会和其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）阻挠工会帮助、指导职工签订劳动合同，阻挠上级工会帮助、指导下级工会平等协商、签订集体合同的，或者无正当理由拒绝进行平等协商的。
任一情形 · 「违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：」
-/
def check_422f3b11db0d_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_422f3b11db0d_35 (x1 x2 x3 x4 : Bool) :
    check_422f3b11db0d_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_422f3b11db0d_35, and_assoc]
example : (check_422f3b11db0d_35 false false false false, check_422f3b11db0d_35 false false false true, check_422f3b11db0d_35 true false false false) =
    (false, true, true) := by decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文
第四十七条　违反本办法第二十二条、第二十三条、第二十六条第二款规定的，由网信、市场监管、烟草专卖、新闻出版、文化和旅游、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处5万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销相关许可证，可以并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_56303d26da9f_47 := inBand 5000000 50000000
theorem rule_56303d26da9f_47 (fen : Nat) :
    check_56303d26da9f_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_56303d26da9f_47 4999999, check_56303d26da9f_47 5000000, check_56303d26da9f_47 50000000, check_56303d26da9f_47 50000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文
第三十九条　违反本办法第二十四条第二款规定，未经批准，擅自在河道管理范围内采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，并处1万元以上10万元以下的罚款；未按照批准的地点、范围、期限、数量和作业方式开采的，责令限期改正，可以处5000元以上5万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_69744c08ff10_39 := inBand 1000000 10000000
theorem rule_69744c08ff10_39 (fen : Nat) :
    check_69744c08ff10_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_69744c08ff10_39 999999, check_69744c08ff10_39 1000000, check_69744c08ff10_39 10000000, check_69744c08ff10_39 10000001) =
    (false, true, true, false) := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文
第十一条　申请《实验动物生产许可证》的单位和个人应当具备下列条件：
（一）实验动物种子来源于国家实验动物种子中心或者国家认可的保种单位、种源单位；
（二）实验动物的生产环境设施符合国家对不同等级实验动物的标准要求，具有保证实验动物及相关产品质量的基本检测手段；
（三）实验动物饲料、笼具、垫料、饮水等符合国家标准和相关要求；
（四）具有保证实验动物质量和正常生产的专业技术人员和技术工人；
（五）有健全的管理制度和相应的标准操作规程。
全部条件 · 「申请《实验动物生产许可证》的单位和个人应当具备下列条件：」
-/
def check_401aef5601ea_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_401aef5601ea_11 (x1 x2 x3 x4 x5 : Bool) :
    check_401aef5601ea_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_401aef5601ea_11, and_assoc]
example : (check_401aef5601ea_11 true true true true true, check_401aef5601ea_11 true true true true false, check_401aef5601ea_11 false true true true true) =
    (true, false, false) := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文
第十九条　申请《实验动物使用许可证》的单位和个人应当具备下列条件：
（一）实验动物的饲育、实验、观察及利用实验动物进行生产的环境及设施、设备符合国家标准和相关要求；
（二）实验动物饲料、笼具、垫料、饮用水等符合国家标准和相关要求；
（三）有经过专业培训合格的实验动物饲养人员和动物实验人员；
（四）有健全的管理制度和相应的标准操作规程；
（五）从事感染性、化学染毒、放射性实验及基因修饰研究、饲育、使用的，应当经有关主管部门认可。
全部条件 · 「申请《实验动物使用许可证》的单位和个人应当具备下列条件：」
-/
def check_401aef5601ea_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_401aef5601ea_19 (x1 x2 x3 x4 x5 : Bool) :
    check_401aef5601ea_19 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_401aef5601ea_19, and_assoc]
example : (check_401aef5601ea_19 true true true true true, check_401aef5601ea_19 true true true true false, check_401aef5601ea_19 false true true true true) =
    (true, false, false) := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文
第二十九条　申请实验动物生产、使用许可证的单位和个人，应当按照本条例第十条、第十一条、第十八条、第十九条的规定，向省科学技术行政主管部门提交申请材料。省科学技术行政主管部门在3日内作出受理或者不受理的书面决定。不受理的应当说明理由并书面答复申请人；受理的，应当在受理之日起45日内进行现场检查核验和组织专家评审；经专家评审合格的，应当在15日内作出行政许可决定并予以公示，不合格的，提出整改意见。
日数余量 · 「45日内」
-/
def check_401aef5601ea_29 := remaining .day 45
theorem rule_401aef5601ea_29 (used : Nat) :
    (∃ r : Int, check_401aef5601ea_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_401aef5601ea_29 .day 44, check_401aef5601ea_29 .day 45, check_401aef5601ea_29 .day 46, check_401aef5601ea_29 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文
第四十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_d0a85bb772f3_44 := reached 20250501
theorem rule_d0a85bb772f3_44 (d : Nat) (h : check_d0a85bb772f3_44 d) (later : Nat) (le : d ≤ later) :
    check_d0a85bb772f3_44 later := reached_later h le
example : ¬ check_d0a85bb772f3_44 20250430 ∧ check_d0a85bb772f3_44 20250501 := by
  unfold check_d0a85bb772f3_44 reached
  decide

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文
第二十二条　违反本条例规定，未经审定使用或者不规范使用少数民族语言文字的，由县级以上民族事务主管部门责令限期改正，逾期不改正或者造成不良影响的，处1000元以上1万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_8eb53944d164_22 := inBand 100000 1000000
theorem rule_8eb53944d164_22 (fen : Nat) :
    check_8eb53944d164_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8eb53944d164_22 99999, check_8eb53944d164_22 100000, check_8eb53944d164_22 1000000, check_8eb53944d164_22 1000001) =
    (false, true, true, false) := by decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文
第十八条　情况反映事项不属于工会劳动法律监督范围或者已经进入行政执法、仲裁、诉讼程序的，工会劳动法律监督委员会不予受理，并于5个工作日内书面告知情况反映者。
对应当通过劳动争议处理程序解决的事项，工会应当告知职工，并为其提供支持和帮助。
工作日数余量 · 「5个工作日内」
-/
def check_b1b055269ebd_18 := remaining .workday 5
theorem rule_b1b055269ebd_18 (used : Nat) :
    (∃ r : Int, check_b1b055269ebd_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b1b055269ebd_18 .workday 4, check_b1b055269ebd_18 .workday 5, check_b1b055269ebd_18 .workday 6, check_b1b055269ebd_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文
第二十九条　违反本条例第十一条第二款规定，专业广播频率、电视频道擅自转变为综合性广播频率、电视频道的，由县级以上人民政府广播电视行政主管部门责令改正，给予警告，可以并处一万元以上二万元以下罚款；情节严重的，由原批准机关吊销许可证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_729dd2e81900_29 := inBand 1000000 2000000
theorem rule_729dd2e81900_29 (fen : Nat) :
    check_729dd2e81900_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_729dd2e81900_29 999999, check_729dd2e81900_29 1000000, check_729dd2e81900_29 2000000, check_729dd2e81900_29 2000001) =
    (false, true, true, false) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文
第三十条　违反本条例第十四条规定，超过规定的时间、比例播放商业广告的，由县级以上人民政府广播电视行政主管部门给予警告，没收违法所得，可以并处五千元以上二万元以下罚款。播放虚假广告的，按《中华人民共和国广告法》的有关规定处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_729dd2e81900_30 := inBand 500000 2000000
theorem rule_729dd2e81900_30 (fen : Nat) :
    check_729dd2e81900_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_729dd2e81900_30 499999, check_729dd2e81900_30 500000, check_729dd2e81900_30 2000000, check_729dd2e81900_30 2000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第六条　省住房城乡建设行政主管部门应当自收到建设工程勘察、设计资质申请或者执业资格注册申请之日起5个工作日内决定是否受理。材料齐全、符合法定形式的，应予受理；材料不齐全或者不符合法定形式的，应当当场或者自收到申请之日起5个工作日内一次性告知申请人补齐或者补正；逾期不告知的，自收到材料之日起即为受理。
省住房城乡建设行政主管部门应当自决定受理申请之日起20日内完成审查工作。符合条件的，予以许可，核发资质证书或者注册证书、注册执业印章；不符合条件的，应当作出不予许可的书面决定，并向申请人说明理由。
依法应当由国务院住房城乡建设行政主管部门作出许可的，省住房城乡建设行政主管部门自决定受理之日起20日内完成转报的服务工作，并书面告知申请人。
工作日数余量 · 「自收到建设工程勘察、设计资质申请或者执业资格注册申请之日起5个工作日内」
-/
def check_15849bb47fa9_6 := remaining .workday 5
theorem rule_15849bb47fa9_6 (used : Nat) :
    (∃ r : Int, check_15849bb47fa9_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_15849bb47fa9_6 .workday 4, check_15849bb47fa9_6 .workday 5, check_15849bb47fa9_6 .workday 6, check_15849bb47fa9_6 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第十七条　有关行政主管部门应当自接到招标方式和发包方式核准申报材料之日起5个工作日内决定是否受理。申请材料齐全、符合法定形式的，应予受理；申报材料不齐全或者不符合法定形式的，应当当场或者自收到申请之日起5个工作日内一次性告知补齐或者补正，逾期不告知的，自收到材料之日起即为受理。有关行政主管部门应当自受理申请之日起10个工作日内完成审查工作。对符合条件的，核发核准通知书；不符合条件的，应当作出不予核准的书面决定，并向申请人说明理由。
工作日数余量 · 「自接到招标方式和发包方式核准申报材料之日起5个工作日内」
-/
def check_15849bb47fa9_17 := remaining .workday 5
theorem rule_15849bb47fa9_17 (used : Nat) :
    (∃ r : Int, check_15849bb47fa9_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_15849bb47fa9_17 .workday 4, check_15849bb47fa9_17 .workday 5, check_15849bb47fa9_17 .workday 6, check_15849bb47fa9_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第十八条　建设工程勘察、设计招标人或者其委托的招标代理机构，按照下列工作程序进行勘察、设计招标投标：
（一）填写建设工程招标投标备案登记表，编制招标文件，报住房城乡建设行政主管部门或者有关行政主管部门备案；
（二）在指定的相关媒体发布招标信息；
（三）向资格预审合格的投标人发出招标文件和有关资料，组织投标人进行现场踏勘，并对招标文件书面答疑；
（四）在招标文件规定的时间、地点受理投标人编制的投标书；
（五）依法成立评标委员会，组织开标、评标、定标；
（六）经公示后发出中标通知书；
（七）与中标人签订工程勘察、设计合同；
（八）在发出中标通知书后10个工作日内对达到招标文件要求而未中标的投标人进行补偿；
（九）在确定中标人之日起15日内，向住房城乡建设行政主管部门或者有关行政主管部门提交招标投标情况书面报告，住房城乡建设行政主管部门或者有关行政主管部门对符合备案条件的勘察、设计招标投标备案表给予登记并在15日内予以公示。
工作日数余量 · 「10个工作日内」
-/
def check_15849bb47fa9_18 := remaining .workday 10
theorem rule_15849bb47fa9_18 (used : Nat) :
    (∃ r : Int, check_15849bb47fa9_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_15849bb47fa9_18 .workday 9, check_15849bb47fa9_18 .workday 10, check_15849bb47fa9_18 .workday 11, check_15849bb47fa9_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第三十八条　建设工程勘察、设计单位未经注册执业人员同意，扣押和使用其注册证书、执业印章等法定执业凭证的，由住房城乡建设行政主管部门责令改正，处1000元以上1万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_15849bb47fa9_38 := inBand 100000 1000000
theorem rule_15849bb47fa9_38 (fen : Nat) :
    check_15849bb47fa9_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_15849bb47fa9_38 99999, check_15849bb47fa9_38 100000, check_15849bb47fa9_38 1000000, check_15849bb47fa9_38 1000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第三十九条　建设工程设计单位不依据经审查合格的建设工程勘察文件进行设计的，由住房城乡建设行政主管部门或者有关主管部门责令改正，处10万元以上30万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_15849bb47fa9_39 := inBand 10000000 30000000
theorem rule_15849bb47fa9_39 (fen : Nat) :
    check_15849bb47fa9_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_15849bb47fa9_39 9999999, check_15849bb47fa9_39 10000000, check_15849bb47fa9_39 30000000, check_15849bb47fa9_39 30000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第四十条　建设单位迫使建设工程勘察、设计单位以低于国家规定最低收费标准价格竞标的，由住房城乡建设行政主管部门或者有关主管部门责令改正，处20万元以上50万元以下的罚款。
承包方以低于国家建设工程勘察、设计收费标准等手段进行不正当竞争的，由住房城乡建设行政主管部门或者有关主管部门责令限期改正，给予警告，可以并处5000元以上3万元以下的罚款。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_15849bb47fa9_40 := inBand 20000000 50000000
theorem rule_15849bb47fa9_40 (fen : Nat) :
    check_15849bb47fa9_40 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_15849bb47fa9_40 19999999, check_15849bb47fa9_40 20000000, check_15849bb47fa9_40 50000000, check_15849bb47fa9_40 50000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第四十一条　建设工程施工图设计文件审查机构有下列行为之一的，由住房城乡建设行政主管部门责令改正，没收违法所得，并处1万元以上3万元以下的罚款；情节严重的，撤销对建设工程施工图设计文件审查机构的认定：
（一）超出认定的范围从事建设工程施工图审查的；
（二）使用不符合条件审查人员的；
（三）未按照规定上报审查过程中发现的违法违规行为的；
（四）未按照规定在审查合格书和施工图上签字盖章的；
（五）未按照规定的审查内容和标准进行审查的。
建设工程施工图设计文件审查机构出具虚假审查合格书的，由住房城乡建设行政主管部门没收违法所得，并处10万元以上30万元以下的罚款；撤销对审查机构的认定。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_15849bb47fa9_41 := inBand 1000000 3000000
theorem rule_15849bb47fa9_41 (fen : Nat) :
    check_15849bb47fa9_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_15849bb47fa9_41 999999, check_15849bb47fa9_41 1000000, check_15849bb47fa9_41 3000000, check_15849bb47fa9_41 3000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第四十三条　建设工程勘察、设计单位有下列行为之一的，由住房城乡建设行政主管部门或者有关主管部门依照有关法律、法规规定进行处罚：
（一）允许其他单位或者个人以本单位名义承揽建设工程勘察、设计业务的；
（二）聘请已经受聘于其他建设工程勘察、设计单位的注册执业人员和其他专业技术人员从事勘察设计业务的；
（三）未按照工程建设强制性标准进行勘察、设计的。
任一情形 · 「建设工程勘察、设计单位有下列行为之一的，由住房城乡建设行政主管部门或者有关主管部门依照有关法律、法规规定进行处罚：」
-/
def check_15849bb47fa9_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_15849bb47fa9_43 (x1 x2 x3 : Bool) :
    check_15849bb47fa9_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_15849bb47fa9_43, and_assoc]
example : (check_15849bb47fa9_43 false false false, check_15849bb47fa9_43 false false true, check_15849bb47fa9_43 true false false) =
    (false, true, true) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第二十九条　建设单位在组织工程竣工验收时，应当将建设工程是否符合抗震设防要求和抗震设计标准纳入竣工验收内容，并将工程竣工验收报告报相关主管部门备案，有关部门应当在20个工作日内将备案结果书面通报地震工作主管部门。其中，经过地震安全性评价的建设工程，组织竣工验收的单位应当将地震安全性评价内容作为竣工验收的内容，并应当有地震工作主管部门参加。
工作日数余量 · 「20个工作日内」
-/
def check_6f45621a6835_29 := remaining .workday 20
theorem rule_6f45621a6835_29 (used : Nat) :
    (∃ r : Int, check_6f45621a6835_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_6f45621a6835_29 .workday 19, check_6f45621a6835_29 .workday 20, check_6f45621a6835_29 .workday 21, check_6f45621a6835_29 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第四十四条　建设单位违反本条例第八条、第十条第二款和第三款、第十一条规定，建设工程未按规定进行抗震设防或者未办理抗震设防要求审核确认手续，以及未进行地震安全性评价或者未按照抗震设防要求进行抗震设防的，由地震工作主管部门责令改正，处1万元以上10万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_6f45621a6835_44 := inBand 1000000 10000000
theorem rule_6f45621a6835_44 (fen : Nat) :
    check_6f45621a6835_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f45621a6835_44 999999, check_6f45621a6835_44 1000000, check_6f45621a6835_44 10000000, check_6f45621a6835_44 10000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第四十五条　建设单位违反本条例第九条规定，有下列行为之一的，由地震工作主管部门责令改正，并要求采取相应的补救措施，对主管人员和其他直接责任人员，由其所在单位或者上级主管部门给予行政处分：
（一）未按照国家有关规定设置强震动监测设施的；
（二）擅自中止或者终止强震动监测设施运行的。
任一情形 · 「建设单位违反本条例第九条规定，有下列行为之一的，由地震工作主管部门责令改正，并要求采取相应的补救措施，对主管人员和其他直接责任人员，由其所在单位或者上级主管部门给予行政处分：」
-/
def check_6f45621a6835_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6f45621a6835_45 (x1 x2 : Bool) :
    check_6f45621a6835_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6f45621a6835_45]
example : (check_6f45621a6835_45 false false, check_6f45621a6835_45 false true, check_6f45621a6835_45 true false) =
    (false, true, true) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第四十七条　不具备地震安全性评价资质从事安全性评价的，由地震工作主管部门责令改正，没收违法所得，并处1万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_6f45621a6835_47 := inBand 1000000 5000000
theorem rule_6f45621a6835_47 (fen : Nat) :
    check_6f45621a6835_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6f45621a6835_47 999999, check_6f45621a6835_47 1000000, check_6f45621a6835_47 5000000, check_6f45621a6835_47 5000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第四十八条　地震安全性评价单位有下列行为之一的，由地震工作主管部门责令改正，没收违法所得，并处1万元以上5万元以下的罚款；情节严重的，由颁发资质证书的部门吊销资质证书；构成犯罪的，依法追究刑事责任：
（一）超越其资质许可的范围承揽地震安全性评价业务的；
（二）以其他地震安全性评价单位的名义承揽地震安全性评价业务的；
（三）允许其他单位以本单位名义承揽地震安全性评价业务的；
（四）违反国家有关法律、法规和强制性技术标准的规定，降低抗震设防要求的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_6f45621a6835_48 := inBand 1000000 5000000
theorem rule_6f45621a6835_48 (fen : Nat) :
    check_6f45621a6835_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6f45621a6835_48 999999, check_6f45621a6835_48 1000000, check_6f45621a6835_48 5000000, check_6f45621a6835_48 5000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第四十九条　建设单位明示或者暗示设计单位、施工单位降低工程抗震设防标准，违反工程抗震强制性标准，降低工程质量的，由建设行政主管部门或者其他有关部门责令改正，处20万元以上50万元以下的罚款。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_6f45621a6835_49 := inBand 20000000 50000000
theorem rule_6f45621a6835_49 (fen : Nat) :
    check_6f45621a6835_49 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_6f45621a6835_49 19999999, check_6f45621a6835_49 20000000, check_6f45621a6835_49 50000000, check_6f45621a6835_49 50000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第五十条　设计单位降低工程抗震设防标准，未按照工程抗震设计强制性标准进行设计的，由建设行政主管部门或者其他有关部门责令改正，处10万元以上30万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_6f45621a6835_50 := inBand 10000000 30000000
theorem rule_6f45621a6835_50 (fen : Nat) :
    check_6f45621a6835_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_6f45621a6835_50 9999999, check_6f45621a6835_50 10000000, check_6f45621a6835_50 30000000, check_6f45621a6835_50 30000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第五十一条　建设单位未按照规定申报工程抗震设计审查或者审查不合格，擅自施工的，由县级以上建设行政主管部门或者其他有关主管部门责令改正，处1万元以上10万元以下的罚款。
建设单位违反本条例第二十九条的规定，未将建设工程抗震设防要求纳入竣工验收内容的，由县级以上建设行政主管部门、地震工作主管部门责令改正。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_6f45621a6835_51 := inBand 1000000 10000000
theorem rule_6f45621a6835_51 (fen : Nat) :
    check_6f45621a6835_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f45621a6835_51 999999, check_6f45621a6835_51 1000000, check_6f45621a6835_51 10000000, check_6f45621a6835_51 10000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第五十三条　设计、施工单位未按照抗震设计审查意见修改设计或者擅自取消抗震措施的，由建设行政主管部门或者其他有关主管部门责令改正，处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_6f45621a6835_53 := inBand 1000000 10000000
theorem rule_6f45621a6835_53 (fen : Nat) :
    check_6f45621a6835_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f45621a6835_53 999999, check_6f45621a6835_53 1000000, check_6f45621a6835_53 10000000, check_6f45621a6835_53 10000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第五十四条　建设单位未委托具有相应资质的工程检测机构，对建设工程主体结构的隐蔽工程或者确实需要进行质量检测的工程部位进行抗震质量检测的，或者委托不具有相应资质的工程检测机构进行检测的，由建设行政主管部门责令改正，处1万元以上10万元以下的罚款。
未经审核批准的工程检测机构从事工程检测的，由建设行政主管部门责令停止违法行为，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_6f45621a6835_54 := inBand 1000000 10000000
theorem rule_6f45621a6835_54 (fen : Nat) :
    check_6f45621a6835_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f45621a6835_54 999999, check_6f45621a6835_54 1000000, check_6f45621a6835_54 10000000, check_6f45621a6835_54 10000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文
第八条　建设工程招标应当具备下列条件：
（一）建设项目已经批准；
（二）建设资金已基本落实；
（三）已完成建设征地；
（四）已列入年度建设计划；
（五）建设项目已办理报建手续。
全部条件 · 「建设工程招标应当具备下列条件：」
-/
def check_573adf6dec53_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_573adf6dec53_8 (x1 x2 x3 x4 x5 : Bool) :
    check_573adf6dec53_8 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_573adf6dec53_8, and_assoc]
example : (check_573adf6dec53_8 true true true true true, check_573adf6dec53_8 true true true true false, check_573adf6dec53_8 false true true true true) =
    (true, false, false) := by decide

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文
第十八条　在启封投标书时发现有下列情形之一的，应当宣布无效：
（一）未密封的；
（二）未按招标文件要求填写或者内容不全、字迹模糊、辨认不清的；
（三）无单位和法定代表人或者法定代表人委托的代理人印鉴的；
（四）逾期送达的；
（五）投标单位法定代表人或者法定代表人委托的代理人未参加开标会议的。
任一情形 · 「在启封投标书时发现有下列情形之一的，应当宣布无效：」
-/
def check_573adf6dec53_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_573adf6dec53_18 (x1 x2 x3 x4 x5 : Bool) :
    check_573adf6dec53_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_573adf6dec53_18, and_assoc]
example : (check_573adf6dec53_18 false false false false false, check_573adf6dec53_18 false false false false true, check_573adf6dec53_18 true false false false false) =
    (false, true, true) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文
第三十七条　建设单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按下列规定处罚：
（一）未办理工程质量监督手续、未按规定选择监理单位对建设工程质量进行监理的，责令限期改正，并处建设工程投资预算5‰以下罚款，对直接责任人员处二千元以下罚款；
（二）使用未经验收或者验收不合格工程的，处建设工程投资预算千分之五以上千分之十以下罚款，对直接负责的主管人员及其他责任人员并处二千元以下的罚款；
（三）不按规定解决用户投诉质量问题的，责令限期改正；逾期不改的，处二千元以上一万元以下罚款；
（四）不按规定退还质量保修保证金的，责令限期改正；逾期不改的，除按规定退还保修保证金外，并处一万元以上五万元以下罚款；
房地产开发企业有上述行为之一的，除给予上述处罚外，还可提请房地产主管部门降低其资质等级、吊销其资质证书。
任一情形 · 「建设单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按下列规定处罚：」
-/
def check_4b13c7f8c6f2_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4b13c7f8c6f2_37 (x1 x2 x3 x4 : Bool) :
    check_4b13c7f8c6f2_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4b13c7f8c6f2_37, and_assoc]
example : (check_4b13c7f8c6f2_37 false false false false, check_4b13c7f8c6f2_37 false false false true, check_4b13c7f8c6f2_37 true false false false) =
    (false, true, true) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文
第三十八条　勘察设计单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按照下列规定处罚：
（一）无证或者超越资质等级承接勘察、设计任务，转让、转借勘察、设计资质证书的，责令改正，没收全部勘察、设计费用，并处一万元以上五万元以下罚款；
（二）勘察设计文件不符合国家和省有关工程勘察设计标准、规程、规范的，责令改正，处以五千元以上一万元以下罚款；致使工程发生质量问题的，责令停业整顿，没收违法所得，并处三万元以上五万元以下罚款，由省建设行政主管部门降低资质等级或者吊销资质证书；
（三）未按规定向施工现场派驻设计代表的，责令改正，并处二千元以上一万元以下罚款。
任一情形 · 「勘察设计单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按照下列规定处罚：」
-/
def check_4b13c7f8c6f2_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4b13c7f8c6f2_38 (x1 x2 x3 : Bool) :
    check_4b13c7f8c6f2_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4b13c7f8c6f2_38, and_assoc]
example : (check_4b13c7f8c6f2_38 false false false, check_4b13c7f8c6f2_38 false false true, check_4b13c7f8c6f2_38 true false false) =
    (false, true, true) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文
第三十九条　施工单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按下列规定进行处罚：
（一）未取得资质证书承接施工任务的，予以取缔，并处承包工程造价百分之二以下的罚款，有违法所得的，没收违法所得；
（二）超越资质等级承接施工任务，转让、转借施工资质证书的，责令改正，没收违法所得，处承包工程造价百分之二以下的罚款，可以责令停业整顿，由省建设行政主管部门降低资质等级或者吊销资质证书；
（三）未按国家和省有关技术质量标准、规程、规范、设计文件及合同规定施工的，责令改正，没收违法所得，处承建工程造价百分之五以下罚款，对直接负责的主管人员和其他责任人员处二千元以上二万元以下罚款，由省建设行政主管部门降低资质等级或者吊销资质证书；
（四）使用不合格建筑材料、建筑构配件及设备的，责令改正，处所用材料价值一倍以上五倍以下罚款，情节严重的，责令停业整顿，由省建设行政主管部门降低资质等级或者吊销资质证书；
（五）转包、违法分包工程的，责令改正，没收违法所得，处转包、违法分包工程造价百分之五以上百分之十以下的罚款，责令停业整顿，由省建设行政主管部门降低资质等级或者吊销资质证书。
任一情形 · 「施工单位违反本条例，有下列行为之一的，由县以上建设行政主管部门按下列规定进行处罚：」
-/
def check_4b13c7f8c6f2_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4b13c7f8c6f2_39 (x1 x2 x3 x4 x5 : Bool) :
    check_4b13c7f8c6f2_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4b13c7f8c6f2_39, and_assoc]
example : (check_4b13c7f8c6f2_39 false false false false false, check_4b13c7f8c6f2_39 false false false false true, check_4b13c7f8c6f2_39 true false false false false) =
    (false, true, true) := by decide

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文
第十六条　县级以上人民政府应当根据经济社会发展情况，引导、规范和促进慈善信托发展。
设立慈善信托、确定受托人和监察人，应当采取信托合同等书面形式。受托人应当在慈善信托文件签订之日起7日内，依法向民政部门备案。受托人可以是信托公司或者慈善组织。信托公司担任慈善信托受托人的，向其登记注册地州（市）的民政部门备案；慈善组织担任慈善信托受托人的，向准予其登记或者予以认定的民政部门备案。
鼓励和支持以货币或者不动产、知识产权、有价证券、股权等非货币财产设立慈善信托。
鼓励公证处、律师事务所、会计师事务所等专业机构及从业人员担任慈善信托监察人。
慈善信托终止，没有信托财产权利归属人或者信托财产权利归属人是不特定的社会公众的，经备案的民政部门批准，受托人应当将信托财产用于与原慈善目的相同或者相近的目的，或者将信托财产转移给具有相同或者相近目的的其他慈善信托或者慈善组织。
日数余量 · 「7日内」
-/
def check_df51939f6279_16 := remaining .day 7
theorem rule_df51939f6279_16 (used : Nat) :
    (∃ r : Int, check_df51939f6279_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_df51939f6279_16 .day 6, check_df51939f6279_16 .day 7, check_df51939f6279_16 .day 8, check_df51939f6279_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文
第三十八条　本条例自2026年9月5日起施行。
施行日 · 「本条例自2026年9月5日起施行。」
-/
def check_df51939f6279_38 := reached 20260905
theorem rule_df51939f6279_38 (d : Nat) (h : check_df51939f6279_38 d) (later : Nat) (le : d ≤ later) :
    check_df51939f6279_38 later := reached_later h le
example : ¬ check_df51939f6279_38 20260904 ∧ check_df51939f6279_38 20260905 := by
  unfold check_df51939f6279_38 reached
  decide

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文
第四十一条　违反本条例第三十条规定的，由县级以上人民政府水行政主管部门责令限期改正，予以警告；拒不改正的，对单位处5000元以上3万元以下罚款；对个人处200元以上2000元以下罚款；违反治安管理规定的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_a6530fa5b52f_41 := inBand 500000 3000000
theorem rule_a6530fa5b52f_41 (fen : Nat) :
    check_a6530fa5b52f_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a6530fa5b52f_41 499999, check_a6530fa5b52f_41 500000, check_a6530fa5b52f_41 3000000, check_a6530fa5b52f_41 3000001) =
    (false, true, true, false) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第六十六条　违反本条例规定，在生态保护核心区有下列行为之一的，由有关县级人民政府湖泊管理机构或者有关部门责令改正，予以处罚：
（一）填湖、围湖造田造地等侵占水体、缩小水面的，责令停止违法行为、恢复原状或者采取其他补救措施，处2万元以上5万元以下罚款；
（二）在划定区域外搭棚、摆摊、设点经营的，限期清理、恢复原状，可以处500元以上2000元以下罚款；
（三）围堰、网箱、围网养殖或者暂养水生生物的，限期拆除养殖设施，可以处2000元以上5000元以下罚款；
（四）使用机动船、电动拖网或者污染水体的设施捕捞的，没收渔获物和违法所得，可以并处2000元以上5000元以下罚款；情节严重的，并处2万元以上5万元以下罚款；
（五）违反垂钓管理规定垂钓的，没收钓具和渔获物，可以并处200元以上1000元以下罚款；
（六）涂改、买卖、出租或者以其他形式非法转让渔船牌照的，未经登记、检验的渔船入湖捕捞作业的，没收违法所得，可以并处2000元以上5000元以下罚款；
（七）将蓄电池置入水中进行灯光诱捕的，没收蓄电池等渔具和渔获物，并处2000元以上5000元以下罚款；
（八）擅自采捞对净化水质有益的水草、底栖生物和其他水生植物的，处500元以上1000元以下罚款；
（九）损毁或者擅自移动水利、水文、航标、航道、渔政、科研、气象、测量、环境保护、执法船停靠码头等公共设施的，责令停止违法行为，依法查处；
（十）在抚仙湖水体、入湖河道、湿地清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品或者使用洗涤用品的，责令停止违法行为，处100元以上500元以下罚款；拒不改正的，处500元以上2000元以下罚款；
（十一）乱扔泡沫塑料餐饮具、塑料袋等生活垃圾的，处100元以上200元以下罚款；
（十二）露营、野炊、烧烤、篝火的，责令停止违法行为，可以处50元以上200元以下罚款；拒不改正的，处500元以上2000元以下罚款；
（十三）擅自设立广告牌、宣传牌的，没收违法所得，并处5万元以上10万元以下罚款；
（十四）使用泡沫制品、轮胎等简易浮动设施载人入湖的，可以处200元以上1000元以下罚款；
（十五）未经批准使用机动船和水上飞行器或者擅自改变机动船和水上飞行器使用用途的，处1万元以上5万元以下罚款，有违法所得的，没收违法所得；
（十六）未办理船舶入湖许可证擅自入湖的，处5000元以上1万元以下罚款；情节严重的，处1万元以上2万元以下罚款；
（十七）未经批准开展科研、考古等活动的，处1万元以上5万元以下罚款；
（十八）未经批准开展影视拍摄和大型水上体育等活动的，处5万元以上10万元以下罚款；
（十九）畜禽养殖、放牧的，予以警告，可以并处50元以上200元以下罚款；
（二十）破坏渔沟、渔洞的，责令恢复原状或者依法赔偿损失，可以处2000元以上5000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_825220ef7a38_66 := inBand 50000 100000
theorem rule_825220ef7a38_66 (fen : Nat) :
    check_825220ef7a38_66 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_825220ef7a38_66 49999, check_825220ef7a38_66 50000, check_825220ef7a38_66 100000, check_825220ef7a38_66 100001) =
    (false, true, true, false) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第六十八条　违反本条例规定，在抚仙湖流域内，有下列行为之一的，由有关部门按照管理职权责令改正，予以处罚：
（一）损毁或者擅自移动抚仙湖最高运行水位线、湖滨生态红线、湖泊生态黄线界桩的，由有关县级人民政府湖泊管理机构责令恢复原状或者依法赔偿损失，处2万元以上5万元以下罚款；
（二）损毁或者擅自移动抚仙湖保护相关标识标牌、环卫设施的，由有关县级人民政府湖泊管理机构责令恢复原状或者依法赔偿损失，可以处500元以上2000元以下罚款；
（三）生产、销售含磷洗涤用品的，由有关县级人民政府市场监管部门没收违法所得，可以并处2000元以上5000元以下罚款。
任一情形 · 「违反本条例规定，在抚仙湖流域内，有下列行为之一的，由有关部门按照管理职权责令改正，予以处罚：」
-/
def check_825220ef7a38_68 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_825220ef7a38_68 (x1 x2 x3 : Bool) :
    check_825220ef7a38_68 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_825220ef7a38_68, and_assoc]
example : (check_825220ef7a38_68 false false false, check_825220ef7a38_68 false false true, check_825220ef7a38_68 true false false) =
    (false, true, true) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第二十一条　招标人或者招标代理机构不得有下列行为：
（一）以不合理的条件限制、排斥潜在投标人或者投标人的；
（二）在开标前开启投标文件，并将投标文件内容告知其他投标人，或者开标后协助投标人撤换、更改投标文件的；
（三）直接或者间接向投标人泄露标底、评标委员会成员名单等应当保密信息的；
（四）与投标人商定投标时压低或者抬高标价，中标后再给投标人、招标人额外补偿的；
（五）预先内定中标人的；
（六）明示或者暗示投标人压低或者抬高投标报价，或者对投标文件的其他内容进行授意的；
（七）组织、授意或者暗示其他投标人为特定投标人中标创造条件或者提供方便的；
（八）授意或故意引导评标委员会对投标人进行区别对待的。
禁止行为 · 「招标人或者招标代理机构不得有下列行为：」
-/
def check_9f542fa7761f_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9f542fa7761f_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9f542fa7761f_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9f542fa7761f_21, and_assoc]
example : (check_9f542fa7761f_21 false false false false false false false false, check_9f542fa7761f_21 false false false false false false false true, check_9f542fa7761f_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第三十一条　有下列情形之一的，评标委员会可以否决所有投标人：
（一）评标委员会认定的合格投标人不足3个的；
（二）所有投标人均没有响应招标文件提出的实质性要求和条件的。
任一情形 · 「有下列情形之一的，评标委员会可以否决所有投标人：」
-/
def check_9f542fa7761f_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9f542fa7761f_31 (x1 x2 : Bool) :
    check_9f542fa7761f_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9f542fa7761f_31]
example : (check_9f542fa7761f_31 false false, check_9f542fa7761f_31 false true, check_9f542fa7761f_31 true false) =
    (false, true, true) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第三十七条　招标人应当自确定中标人之日起15日内，向有关行政主管部门提交招标投标情况的书面报告和电子文档。书面报告和电子文档应当包含以下主要内容：
（一）统一制作的含招标文件和中标人投标文件主要内容的表格；
（二）招标方式和组织形式等基本情况；
（三）投标人的资格审查情况；
（四）评标委员会的组成情况；
（五）评标报告；
（六）中标结果。
日数余量 · 「自确定中标人之日起15日内」
-/
def check_9f542fa7761f_37 := remaining .day 15
theorem rule_9f542fa7761f_37 (used : Nat) :
    (∃ r : Int, check_9f542fa7761f_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9f542fa7761f_37 .day 14, check_9f542fa7761f_37 .day 15, check_9f542fa7761f_37 .day 16, check_9f542fa7761f_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第四十一条　评标专家应当具备下列条件：
（一）从事相关专业领域工作满8年并具有高级职称或者同等专业水平；
（二）熟悉有关招标投标的法律、法规；
（三）能够认真、公正、诚实、廉洁地履行职责；
（四）身体状况能够承担评标工作。
全部条件 · 「评标专家应当具备下列条件：」
-/
def check_9f542fa7761f_41 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9f542fa7761f_41 (x1 x2 x3 x4 : Bool) :
    check_9f542fa7761f_41 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9f542fa7761f_41, and_assoc]
example : (check_9f542fa7761f_41 true true true true, check_9f542fa7761f_41 true true true false, check_9f542fa7761f_41 false true true true) =
    (true, false, false) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第四十四条　投标人认为招标投标活动不符合法律、法规规定的，在中标结果公示期内有权向招标人提出异议，可以依法向有关行政主管部门投诉或者举报。
有关行政主管部门应当自收到投诉或者举报后3日内，作出是否受理的决定。决定受理的，应当及时进行调查、核实和处理，并自受理投诉之日起30个工作日内作出书面处理决定，将结果及时告知投诉人；不受理的应当书面说明理由。需要检验、检测、鉴定、专家评审的，所需时间不计算在内。
日数余量 · 「3日内」
-/
def check_9f542fa7761f_44 := remaining .day 3
theorem rule_9f542fa7761f_44 (used : Nat) :
    (∃ r : Int, check_9f542fa7761f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9f542fa7761f_44 .day 2, check_9f542fa7761f_44 .day 3, check_9f542fa7761f_44 .day 4, check_9f542fa7761f_44 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第五十四条　评标委员会成员有下列情形之一的，由有关行政主管部门给予警告；情节严重的，取消担任评标委员会成员的资格，不得参加招标项目的评标，有违法所得的，没收违法所得，可以并处3000元以上1万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）无正当理由中途退出评标的；
（二）应当回避而未回避的；
（三）未按照招标文件规定的评标标准和方法评标的；
（四）在评标过程中有违法或者不公正行为的。
上述行为影响评标结果的，评标无效，招标人应当依法重新评标或者重新招标。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_9f542fa7761f_54 := inBand 300000 1000000
theorem rule_9f542fa7761f_54 (fen : Nat) :
    check_9f542fa7761f_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9f542fa7761f_54 299999, check_9f542fa7761f_54 300000, check_9f542fa7761f_54 1000000, check_9f542fa7761f_54 1000001) =
    (false, true, true, false) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第五十五条　评标委员会成员违反本条例规定收受招标人、投标人及其利害关系人财物或者其他利益的，由有关行政主管部门没收收受的财物，处3000元以上5万元以下的罚款，取消担任评标委员会成员的资格，不得再参加依法必须进行招标的项目的评标；构成犯罪的，依法追究刑事责任。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_9f542fa7761f_55 := inBand 300000 5000000
theorem rule_9f542fa7761f_55 (fen : Nat) :
    check_9f542fa7761f_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_9f542fa7761f_55 299999, check_9f542fa7761f_55 300000, check_9f542fa7761f_55 5000000, check_9f542fa7761f_55 5000001) =
    (false, true, true, false) := by decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文
第十条　禁止现场搅拌混凝土、砂浆范围外的基础设施建设工程以及政府投资的其他建设工程，应当使用散装水泥。有下列情形之一的，可以使用袋装水泥：
（一）散装水泥专用车辆无法到达施工现场的；
（二）需要使用特种水泥的；
（三）施工现场50公里范围内没有散装水泥供应的；
（四）水泥使用总量不超过50吨的。
任一情形 · 「有下列情形之一的，可以使用袋装水泥：」
-/
def check_8d5c6e2b6953_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8d5c6e2b6953_10 (x1 x2 x3 x4 : Bool) :
    check_8d5c6e2b6953_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8d5c6e2b6953_10, and_assoc]
example : (check_8d5c6e2b6953_10 false false false false, check_8d5c6e2b6953_10 false false false true, check_8d5c6e2b6953_10 true false false false) =
    (false, true, true) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第三十八条　旅行社、导游、旅游车辆驾驶员不得有下列行为：
（一）向旅游者索取包价旅游合同以外的费用；
（二）未经旅游者同意，擅自委托旅游业务或者转团、并团；
（三）擅自增加、减少或者变更旅游合同约定的服务项目；
（四）降低旅游服务质量标准或者提供的旅游服务不符合规范要求；
（五）强行滞留旅游团队或者在旅途中甩团、甩客。
禁止行为 · 「旅行社、导游、旅游车辆驾驶员不得有下列行为：」
-/
def check_2b4b74dd4243_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b4b74dd4243_38 (x1 x2 x3 x4 x5 : Bool) :
    check_2b4b74dd4243_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b4b74dd4243_38, and_assoc]
example : (check_2b4b74dd4243_38 false false false false false, check_2b4b74dd4243_38 false false false false true, check_2b4b74dd4243_38 true false false false false) =
    (false, true, true) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第四十八条　县级以上人民政府旅游行政主管部门所属的旅游执法质监机构依法履行旅游行政执法职责，负责旅游质量监督检查和旅游投诉统一受理，所需经费纳入同级财政预算。
旅游执法质监机构收到投诉申请后，对不符合受理条件的，应当在3个工作日内告知投诉者，并说明理由；投诉事项属于其他部门职责范围的，应当在3个工作日内转办，并将转办情况告知投诉者；对符合受理条件的，应当在45日内处理完毕并告知投诉者。因情况复杂在上述时限内不能办结的，经旅游行政主管部门主要负责人批准，可以适当延长办理期限。
日数余量 · 「45日内」
-/
def check_2b4b74dd4243_48 := remaining .day 45
theorem rule_2b4b74dd4243_48 (used : Nat) :
    (∃ r : Int, check_2b4b74dd4243_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_2b4b74dd4243_48 .day 44, check_2b4b74dd4243_48 .day 45, check_2b4b74dd4243_48 .day 46, check_2b4b74dd4243_48 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十二条　违反本条例第二十六条第一款规定未经等级评定接待旅游团队的，由旅游行政主管部门责令改正，对旅游经营者并处1万元以上5万元以下罚款，对旅游从业人员处2000元以上1万元以下罚款；拒不改正的，由旅游行政主管部门或者有关部门吊销业务经营许可证、从业许可证。
违反本条例第二十六条第二款、第三款规定的，由旅游行政主管部门予以警告，责令改正，并处5000元以上2万元以下罚款；拒不改正的，取消旅游经营者所评定的等级，或者吊销旅行社业务经营许可证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2b4b74dd4243_52 := inBand 1000000 5000000
theorem rule_2b4b74dd4243_52 (fen : Nat) :
    check_2b4b74dd4243_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b4b74dd4243_52 999999, check_2b4b74dd4243_52 1000000, check_2b4b74dd4243_52 5000000, check_2b4b74dd4243_52 5000001) =
    (false, true, true, false) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十五条　违反本条例第三十一条第一款规定的，由旅游行政主管部门责令改正，并处2000元以上1万元以下罚款。
违反本条例第三十一条第二款规定的，由旅游行政主管部门责令改正，并处500元以上2000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_2b4b74dd4243_55 := inBand 200000 1000000
theorem rule_2b4b74dd4243_55 (fen : Nat) :
    check_2b4b74dd4243_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2b4b74dd4243_55 199999, check_2b4b74dd4243_55 200000, check_2b4b74dd4243_55 1000000, check_2b4b74dd4243_55 1000001) =
    (false, true, true, false) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十六条　违反本条例第三十六条规定，未交纳质量保证金的，由旅游行政主管部门责令限期交纳；拒不交纳的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2b4b74dd4243_56 := inBand 1000000 5000000
theorem rule_2b4b74dd4243_56 (fen : Nat) :
    check_2b4b74dd4243_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b4b74dd4243_56 999999, check_2b4b74dd4243_56 1000000, check_2b4b74dd4243_56 5000000, check_2b4b74dd4243_56 5000001) =
    (false, true, true, false) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十八条　违反本条例第四十三条第二款规定，未参与云南旅游组合保险统保统筹的，由旅游行政主管部门责令改正，并处1万元以上5万元以下罚款；拒不改正的，由旅游行政主管部门或者有关部门吊销业务经营许可证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2b4b74dd4243_58 := inBand 1000000 5000000
theorem rule_2b4b74dd4243_58 (fen : Nat) :
    check_2b4b74dd4243_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b4b74dd4243_58 999999, check_2b4b74dd4243_58 1000000, check_2b4b74dd4243_58 5000000, check_2b4b74dd4243_58 5000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第三十五条　无线电管理机构在收到干扰投诉后，应当在5日内进行干扰排查，并将排查情况告知投诉人。在干扰排除前，无线电管理机构可以采取反干扰措施。
对航空导航等涉及人民生命财产安全的无线电台（站）造成干扰的，无线电管理机构应当立即进行排查。
无线电管理机构应当对干扰的原因、性质、程度、范围和后果等进行调查，并依法处理。
日数余量 · 「5日内」
-/
def check_7de1530649c5_35 := remaining .day 5
theorem rule_7de1530649c5_35 (used : Nat) :
    (∃ r : Int, check_7de1530649c5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7de1530649c5_35 .day 4, check_7de1530649c5_35 .day 5, check_7de1530649c5_35 .day 6, check_7de1530649c5_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第三十七条　无线电管理机构对无线电电磁环境保护工作进行监督检查时，有权采取下列措施：
（一）现场检查、勘验、检测和测试；
（二）询问当事人和证人，制作调查笔录；
（三）查阅有关资料；
（四）实施必要的技术性措施，制止非法无线电发射；
（五）经无线电管理机构负责人批准，封存或者暂扣相关设施、设备；
（六）法律、法规规定的其他措施。
采取前款第（五）项措施，对封存或者暂扣的设施、设备，应当在30日内作出处理。
日数余量 · 「30日内」
-/
def check_7de1530649c5_37 := remaining .day 30
theorem rule_7de1530649c5_37 (used : Nat) :
    (∃ r : Int, check_7de1530649c5_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7de1530649c5_37 .day 29, check_7de1530649c5_37 .day 30, check_7de1530649c5_37 .day 31, check_7de1530649c5_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第三十八条　违反本条例第十七条规定的，由无线电管理机构责令限期改正，可以并处1万元以上10万元以下罚款；逾期不改正的，无线电管理机构可以依法申请人民法院强制执行。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_7de1530649c5_38 := inBand 1000000 10000000
theorem rule_7de1530649c5_38 (fen : Nat) :
    check_7de1530649c5_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7de1530649c5_38 999999, check_7de1530649c5_38 1000000, check_7de1530649c5_38 10000000, check_7de1530649c5_38 10000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第四十条　违反本条例第二十三条第二款规定，维修无线电发射设备时，擅自改变已核准的技术指标的，由无线电管理机构责令改正，可以处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_7de1530649c5_40 := inBand 50000 100000
theorem rule_7de1530649c5_40 (fen : Nat) :
    check_7de1530649c5_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7de1530649c5_40 49999, check_7de1530649c5_40 50000, check_7de1530649c5_40 100000, check_7de1530649c5_40 100001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第四十一条　违反本条例第二十五条规定的，由无线电管理机构责令改正；拒不改正的，没收相关设备，可以并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_7de1530649c5_41 := inBand 20000 100000
theorem rule_7de1530649c5_41 (fen : Nat) :
    check_7de1530649c5_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7de1530649c5_41 19999, check_7de1530649c5_41 20000, check_7de1530649c5_41 100000, check_7de1530649c5_41 100001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第四十二条　违反本条例第三十一条第二款规定的，由无线电管理机构责令限期改正，可以处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_7de1530649c5_42 := inBand 100000 1000000
theorem rule_7de1530649c5_42 (fen : Nat) :
    check_7de1530649c5_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7de1530649c5_42 99999, check_7de1530649c5_42 100000, check_7de1530649c5_42 1000000, check_7de1530649c5_42 1000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第四十三条　违反本条例第三十二条规定的，由无线电管理机构予以公告，限期当事人自行拆除。当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，无线电管理机构可以依法强制拆除，并处1万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_7de1530649c5_43 := inBand 1000000 10000000
theorem rule_7de1530649c5_43 (fen : Nat) :
    check_7de1530649c5_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7de1530649c5_43 999999, check_7de1530649c5_43 1000000, check_7de1530649c5_43 10000000, check_7de1530649c5_43 10000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第八条　设置、使用无线电台应当具备下列条件：
（一）符合有关法律、法规的规定及国家标准、行业标准；
（二）无线电设备的技术指标符合国家标准并获得型号核准证；
（三）符合省无线电管理机构制定的无线电台址规划；
（四）操作人员熟悉无线电管理的有关规定，并具有相应的业务技能和无线电管理机构认可的操作资格；
（五）配备专职或者兼职管理人员并经无线电管理机构的法律和业务培训合格；
（六）有相应的管理制度；
（七）符合城市建设规划和风景名胜区、古建筑保护等规划。
全部条件 · 「设置、使用无线电台应当具备下列条件：」
-/
def check_aeea00442006_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_aeea00442006_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_aeea00442006_8 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_aeea00442006_8, and_assoc]
example : (check_aeea00442006_8 true true true true true true true, check_aeea00442006_8 true true true true true true false, check_aeea00442006_8 false true true true true true true) =
    (true, false, false) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第三十三条　违反本条例规定，有下列情形之一的，由无线电管理机构责令改正；拒不改正的，查封或者没收设备和违法所得，可并处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款，并吊销电台执照：
（一）无线电台设置手续和使用设备不符合无线电管理法律、法规及国家标准、行业标准的；
（二）未办理临时设置无线电台手续进行实效发射实验的；
（三）明知单位和个人非法设置、使用无线电台，仍为其提供场所的；
（四）擅自进行无线电监测的；
（五）伪造、变造、转让无线电台执照的；
（六）以指配频率入股参与经营的；
（七）拒不执行调整、收回和撤回指配频率决定的；
（八）非法占用无线电频率的。
上述违法行为造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_aeea00442006_33 := inBand 1000000 5000000
theorem rule_aeea00442006_33 (fen : Nat) :
    check_aeea00442006_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aeea00442006_33 999999, check_aeea00442006_33 1000000, check_aeea00442006_33 5000000, check_aeea00442006_33 5000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第三十四条　违反本条例规定，转让招标、拍卖取得无线电频率使用权未经变更登记的，由无线电管理机构没收违法所得，责令限期改正；逾期不改正的，由无线电管理机构收回频率，对出让者并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_aeea00442006_34 := inBand 1000000 5000000
theorem rule_aeea00442006_34 (fen : Nat) :
    check_aeea00442006_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aeea00442006_34 999999, check_aeea00442006_34 1000000, check_aeea00442006_34 5000000, check_aeea00442006_34 5000001) =
    (false, true, true, false) := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第二十二条　生态保护缓冲区禁止下列行为：
（一）新建除城镇污水集中处理设施排污口外的排污口；
（二）焚烧垃圾、秸秆；
（三）损毁或者擅自移动界桩、星云湖保护相关标识标牌、环卫设施；
（四）绿色发展区禁止的行为。
禁止行为 · 「生态保护缓冲区禁止下列行为：」
-/
def check_ca9129c41251_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca9129c41251_22 (x1 x2 x3 x4 : Bool) :
    check_ca9129c41251_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca9129c41251_22, and_assoc]
example : (check_ca9129c41251_22 false false false false, check_ca9129c41251_22 false false false true, check_ca9129c41251_22 true false false false) =
    (false, true, true) := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第六十七条　违反本条例规定，在生态保护核心区有下列行为之一的，由江川区人民政府湖泊管理机构予以处罚：
（一）擅自新建、改建、扩建建（构）筑物或者设施的，责令停止建设、限期拆除；逾期不拆除的，依法拆除，处5万元以上10万元以下罚款；
（二）填湖，围湖造田、造地、建鱼塘，侵占或者损毁湖堤、护岸等侵占水体、缩小水面的，责令停止违法行为，限期清除障碍、恢复原状或者采取其他补救措施，处2万元以上5万元以下罚款；
（三）网箱、围栏（网）养殖的，责令限期拆除，逾期不拆除的，依法拆除，处2000元以上5000元以下罚款；
（四）养殖畜禽的，责令改正，可以处200元以上1000元以下罚款；情节严重的，处3万元以上10万元以下罚款；
（五）爆破、打井的，责令停止违法行为，限期改正，处500元以上2000元以下罚款；情节严重的，处1万元以上10万元以下罚款；
（六）使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞的，没收装置、器具、有毒物质、渔获物和违法所得，并处20万元以下罚款；情节严重的，并处20万元以上200万元以下罚款，吊销捕捞许可证，可以没收船只；
（七）违反关于禁渔区、禁渔期的规定进行捕捞的，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞的，没收渔获物、违法所得和渔具，并处20万元以下罚款；情节严重的，并处20万元以上200万元以下罚款，吊销捕捞许可证，可以没收船只；
（八）违反规定垂钓的，责令改正，拒不改正的，没收渔获物和违法所得，可以并处200元以上1000元以下罚款；
（九）在星云湖水体、入湖河道、湿地清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品的，处100元以上500元以下罚款；情节严重的，处500元以上2000元以下罚款；
（十）在划定区域外搭棚、摆摊、设点经营，烧烤、野炊的，责令停止违法行为，限期清理污染物，可以处50元以上200元以下罚款；情节严重的，处500元以上2000元以下罚款；
（十一）燃放烟花爆竹和孔明灯、烧香烧纸的，给予警告，可以并处100元以上500元以下罚款；
（十二）使用泡沫制品、轮胎等简易浮动设施载人入湖的，责令改正，可以处200元以上1000元以下罚款；
（十三）擅自设立广告牌、宣传牌的，没收违法所得，并处5万元以上10万元以下罚款；
（十四）违反入湖许可制度的，处5000元以上2万元以下罚款；入湖船只未配备油污防渗、防漏、防溢和垃圾、污水收集设施的，责令限期改正，处5000元以上5万元以下罚款，逾期不改正的，责令船只临时停航；入湖船只违反水上交通安全管理规定，未配备安全设备或者超载的，处2000元以上5000元以下罚款；情节严重的，吊销许可证；
（十五）机动车、电动车擅自在生态廊道内通行、停放的，给予警告，可以并处50元以上200元以下罚款；
（十六）未经批准开展科研、考古、影视拍摄、大型水上体育活动的，责令改正，处1万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_ca9129c41251_67 := inBand 2000000 5000000
theorem rule_ca9129c41251_67 (fen : Nat) :
    check_ca9129c41251_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ca9129c41251_67 1999999, check_ca9129c41251_67 2000000, check_ca9129c41251_67 5000000, check_ca9129c41251_67 5000001) =
    (false, true, true, false) := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第六十九条　违反本条例规定，在星云湖流域内有下列违法行为之一的，由江川区人民政府有关主管部门予以处罚：
（一）在入湖河道、沟渠、水库最高水位线以下的滩地和岸坡倾倒、堆放、贮存、填埋固体废弃物或者其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处10万元以上100万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（二）在入湖河道、沟渠、水库最高水位线以下的滩地、岸坡丢弃或者填埋病死动物、病害动物产品的，由农业农村主管部门责令改正，处3000元以上5000元以下罚款；
（三）在入湖河道、沟渠、水库内丢弃农药、农药包装物，清洗施药器械的，由农业农村主管部门责令改正，对单位处5万元以上10万元以下罚款；对个人处500元以上2000元以下罚款，情节严重的，处2000元以上1万元以下罚款；
（四）擅自倾倒、堆放、填埋废弃菜叶等农业废弃物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，对单位和其他生产经营者处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；对个人处100元以上500元以下罚款；
（五）违反规定处置生活垃圾的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，处100元以上1000元以下罚款；
（六）生产、销售含磷洗涤用品的，服务业经营者、工业企业使用含磷洗涤用品的，由市场监督管理部门责令限期改正，没收违法所得，并处2000元以上5000元以下罚款；
（七）原建成的磷化工等工矿企业和其他项目，污染物排放未达到标准的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处10万元以上100万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（八）开山、采石、挖砂、取土的，由自然资源主管部门责令停止违法行为，没收违法所得，并处1万元以上10万元以下罚款；
（九）擅自取水或者违反取水许可规定取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处2万元以上10万元以下罚款；情节严重的，吊销取水许可证；
（十）擅自释放或者丢弃外来物种的，由县级以上人民政府有关主管部门根据职责分工，责令限期捕回、找回，处1万元以上5万元以下罚款。
罚款区间 · 「3000元以上5000元以下罚款」
-/
def check_ca9129c41251_69 := inBand 300000 500000
theorem rule_ca9129c41251_69 (fen : Nat) :
    check_ca9129c41251_69 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_ca9129c41251_69 299999, check_ca9129c41251_69 300000, check_ca9129c41251_69 500000, check_ca9129c41251_69 500001) =
    (false, true, true, false) := by decide

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文
第十九条　违反第十三条规定的，由水库管理机构或者有关行政主管部门责令停止违法行为，限期整改。对其中违反第七、八、九、十项规定的，可对单位处1万元以上5万元以下的罚款，对个人处1000元以下的罚款；违反第十一项规定的，责令恢复原状，可处200元以下的罚款；违反第十二项规定的，责令补种毁坏株数、面积或者种植面积1至3倍的树木、草地，可处毁坏林木、草地价值1倍至5倍的罚款；违反第十三项规定的，可按照非法种植土地面积处以每平方米1至2元的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_bd7f344690f6_19 := inBand 1000000 5000000
theorem rule_bd7f344690f6_19 (fen : Nat) :
    check_bd7f344690f6_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bd7f344690f6_19 999999, check_bd7f344690f6_19 1000000, check_bd7f344690f6_19 5000000, check_bd7f344690f6_19 5000001) =
    (false, true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第十四条　区城市管理综合行政执法部门对在建的违法建（构）筑物、设施，应当责令当事人立即停止建设、限期拆除；当事人不停止建设或者逾期不自行拆除的，区城市管理综合行政执法部门可以查封施工现场、扣押施工工具和依法强制拆除，并可以书面通知供水、供电单位不予提供施工用水、用电。对其中在建的存在安全隐患且危及公共安全的违法建（构）筑物、设施，应当立即组织拆除，消除安全隐患。
实施强制拆除违法建（构）筑物、设施的费用，由被执行人承担。
违法建设的建（构）筑物、设施投入经营使用的，或者违反规定擅自改变建（构）筑物、设施使用功能的，区城市管理综合行政执法部门作出行政处理决定时，应当书面通知有关行政管理部门和供水、供电单位，有关行政管理部门和供水、供电单位不予核发相关许可证照和提供经营用水、用电。
违反规定擅自改变建（构）筑物、设施使用功能的，区城市管理综合行政执法部门作出行政处理决定时，应当书面通知土地房屋登记机构，土地房屋登记机构不予办理房屋转移登记。违法状态消除后，经当事人申请，区城市管理综合行政执法部门应当在10日内核实并书面通知登记机构取消限制措施。
日数余量 · 「10日内」
-/
def check_9374027db797_14 := remaining .day 10
theorem rule_9374027db797_14 (used : Nat) :
    (∃ r : Int, check_9374027db797_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9374027db797_14 .day 9, check_9374027db797_14 .day 10, check_9374027db797_14 .day 11, check_9374027db797_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第十九条　园林、公共绿地应当保持完好整洁。居住区内公共绿地需要改造或者改变使用性质的，应当报经市城乡规划行政主管部门批准。
禁止下列破坏城市绿化的行为：
（一）擅自砍伐、挖掘、损毁树木；
（二）侵占绿地或者擅自改变绿地使用性质；
（三）擅自在绿地内挖坑、取土；
（四）在绿地内堆放物料、倾倒垃圾、废液；
（五）未经许可在绿地内摆摊设点；
（六）损坏草坪、绿篱、花坛，攀折花木、采摘果实。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_9374027db797_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9374027db797_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9374027db797_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9374027db797_19, and_assoc]
example : (check_9374027db797_19 false false false false false false, check_9374027db797_19 false false false false false true, check_9374027db797_19 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第三十条　城市道路、公共场地及其附属设施应当保持完好、整洁，有污损、缺失的，相关责任人应当及时清理和修复。
临时占用城市道路、公共场地举办各类公益、商业活动的，应当经区城市管理综合行政执法部门批准。活动结束或者占用期满后，应当及时清理现场，恢复原状。
禁止占用城市道路和公共场地从事下列行为：
（一）堆放物料，搭建建（构）筑物；
（二）摆摊设点，超出铺面门窗经营作业；
（三）停放遗体、搭建灵棚（堂）、游丧、扔撒及焚烧冥币等。
禁止行为 · 「禁止占用城市道路和公共场地从事下列行为：」
-/
def check_9374027db797_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9374027db797_30 (x1 x2 x3 : Bool) :
    check_9374027db797_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9374027db797_30, and_assoc]
example : (check_9374027db797_30 false false false, check_9374027db797_30 false false true, check_9374027db797_30 true false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第三十六条　城市建成区公共场所禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、玻璃瓶、塑料购物袋或者其他废弃物；
（二）饲养人不及时清理宠物粪便；
（三）在露天场所、生活垃圾收集容器内焚烧树叶、秸秆、生活垃圾等；
（四）乱倒污水、污油、粪便，乱扔生活垃圾、动物尸体等。
禁止行为 · 「城市建成区公共场所禁止下列影响环境卫生的行为：」
-/
def check_9374027db797_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9374027db797_36 (x1 x2 x3 x4 : Bool) :
    check_9374027db797_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9374027db797_36, and_assoc]
example : (check_9374027db797_36 false false false false, check_9374027db797_36 false false false true, check_9374027db797_36 true false false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第四十一条　在城市建成区内，禁止下列行为：
（一）酒吧、歌舞娱乐、音像店、棋牌室等经营场所及机动车修配厂、食品加工厂等产生超过国家规定的环境噪声排放标准的边界噪声；
（二）商业经营、健身、集会等活动，使用音响器材音量超标，临街门面、道路、公共场地使用发电设备噪声超标；
（三）夜市经营噪声超标；
（四）除抢修、抢险等工程及特殊需要必须连续作业的，夜间22时至凌晨6时在学校、医院和居住区等噪声敏感区域内进行产生噪声的施工、装修、加工等活动；
（五）从事食品加工、餐饮服务的单位和个人，使用高污染燃料，未配置废气（油烟）净化器和油烟排放管道。
禁止行为 · 「在城市建成区内，禁止下列行为：」
-/
def check_9374027db797_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9374027db797_41 (x1 x2 x3 x4 x5 : Bool) :
    check_9374027db797_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9374027db797_41, and_assoc]
example : (check_9374027db797_41 false false false false false, check_9374027db797_41 false false false false true, check_9374027db797_41 true false false false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第四十三条　在城市规划区内的水源地、水库、湖泊、河流管理和保护范围内禁止下列行为：
（一）建坟、开挖鱼塘或者擅自搭建建（构）筑物；
（二）餐饮、食品加工、摆摊设点和擅自种植、养殖等污染水体的生产、经营；
（三）弃置矿渣、石渣、煤灰、泥土、生活垃圾、动物尸体；
（四）排放、倾倒未经处理的污水、废水；
（五）电鱼、毒鱼、炸鱼；
（六）洗衣、洗车、野炊。
禁止行为 · 「在城市规划区内的水源地、水库、湖泊、河流管理和保护范围内禁止下列行为：」
-/
def check_9374027db797_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9374027db797_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9374027db797_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9374027db797_43, and_assoc]
example : (check_9374027db797_43 false false false false false false, check_9374027db797_43 false false false false false true, check_9374027db797_43 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第四十五条　在供排水设施及其保护范围内禁止下列行为：
（一）未采取隔油、滤渣等处理措施，直接排放污水、废水、油烟，倾倒杂物、垃圾；
（二）擅自安装管线或者其他设施；
（三）擅自挖沟、采石、取土、堆物或者修筑建（构）筑物。
禁止行为 · 「在供排水设施及其保护范围内禁止下列行为：」
-/
def check_9374027db797_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9374027db797_45 (x1 x2 x3 : Bool) :
    check_9374027db797_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9374027db797_45, and_assoc]
example : (check_9374027db797_45 false false false, check_9374027db797_45 false false true, check_9374027db797_45 true false false) =
    (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第五十四条　违反本条例下列规定的，由区城市管理综合行政执法部门予以处罚：
（一）违反第十二条规定的，责令改正，可以处1000元以上5000元以下罚款；
（二）违反第十三条第二款规定的，责令改正，可以处300元以上1000元以下罚款；情节严重的，处1000元以上5000元以下罚款；
（三）违反第十六条第二款规定的，责令限期改正，逾期不改正的，处1万元以上3万元以下罚款；
（四）违反第十九条第二款第一项、第二项和第二十条规定的，责令限期改正，恢复原状，处2000元以上1万元以下罚款；造成损失的，依法承担赔偿责任；
（五）违反第十九条第二款第三项、第四项、第五项规定的，责令限期改正，处1000元以上5000元以下罚款；造成损失的，依法承担赔偿责任；
（六）违反第十九条第二款第六项规定的，责令改正，可以处100元以上500元以下罚款；造成损失的，依法承担赔偿责任；
（七）违反第二十五条第一项、第二项规定的，责令限期改正，逾期不改正的，处100元以上500元以下罚款；
（八）违反第二十六条第一款规定的，责令限期改正，逾期不改正的，处1000元以上5000元以下罚款；
（九）违反第二十七条第二款规定的，责令限期改造或者拆除，逾期不改造或者不拆除的，经区人民政府批准后强制拆除，处500元以上1000元以下罚款；
（十）违反第二十八条第二款规定的，责令限期改正，逾期不改正的，处300元以上1000元以下罚款；情节严重的，处1000元以上5000元以下罚款；
（十一）违反第三十条第二款、第三款，第三十六条第三项、第四项规定的，责令改正，可以处600元以上3000元以下罚款；
（十二）违反第三十二条规定的，责令改正；
（十三）违反第三十四条规定的，责令限期改正，逾期不改正的，处2000元以上1万元以下罚款；
（十四）违反第三十五条第三项、第四项、第五项规定的，责令限期改正，逾期不改正的，对单位处2000元以上1万元以下罚款；对个人处200元罚款；
（十五）违反第三十六条第一项、第二项规定的，予以警告，可以并处10元以上50元以下罚款；
（十六）违反第三十九条第一款规定的，责令限期改正，处200元罚款；逾期不改正的，收容犬只。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_9374027db797_54 := inBand 1000000 3000000
theorem rule_9374027db797_54 (fen : Nat) :
    check_9374027db797_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9374027db797_54 999999, check_9374027db797_54 1000000, check_9374027db797_54 3000000, check_9374027db797_54 3000001) =
    (false, true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第五十五条　违反本条例下列规定的，由市水行政主管部门予以处罚：
（一）违反第四十三条第一项规定，在水源地、水库、湖泊、河流管理和保护范围内建坟的，责令限期恢复原状，每冢并处1000元以上3000元以下罚款；
（二）违反第四十三条第二项至第五项规定的，责令改正，可以处1万元以上5万元以下罚款；
（三）违反第四十三条第六项规定的，处100元以上500元以下罚款；
（四）违反第四十四条规定的，责令改正，可以处5000元以上1万元以下罚款；
（五）违反第四十五条第一项规定的，责令改正，对个人可以处200元罚款，对经营户可以处2000元以上1万元以下罚款；
（六）违反第四十五条第二项、第三项规定的，责令改正，可以处600元以上3000元以下罚款；情节严重的处6000元以上3万元以下罚款；造成设施、设备损坏的，依法承担赔偿责任。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_9374027db797_55 := inBand 100000 300000
theorem rule_9374027db797_55 (fen : Nat) :
    check_9374027db797_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9374027db797_55 99999, check_9374027db797_55 100000, check_9374027db797_55 300000, check_9374027db797_55 300001) =
    (false, true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第五十六条　违反本条例下列规定的，由区环境保护行政主管部门予以处罚：
（一）违反第三十三条规定的，责令改正；
（二）违反第四十一条第一项规定的，责令改正，可以处5000元以上2万元以下罚款；
（三）违反第四十一条第四项规定的，责令限期改正，逾期不改正的，处1000元以上5000元以下罚款；
（四）违反第四十一条第五项规定的，责令停止违法行为，限期改正，可以处6000元以上3万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_9374027db797_56 := inBand 500000 2000000
theorem rule_9374027db797_56 (fen : Nat) :
    check_9374027db797_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9374027db797_56 499999, check_9374027db797_56 500000, check_9374027db797_56 2000000, check_9374027db797_56 2000001) =
    (false, true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第五十八条　违反本条例第四十条第二款规定的，按照以下规定予以处罚：
（一）生产非降解塑料购物袋的，由区质量技术监督部门责令改正，没收违法生产的产品及违法所得，并处6000元以上3万元以下罚款；
（二）销售非降解塑料购物袋的，由区工商行政管理部门责令停止销售，没收违法销售的产品，对个人予以警告，可以并处50元以上200元以下罚款；对企业或者其他经济组织处1万元以上3万元以下罚款；
（三）在商品销售、商业服务等场所提供非降解塑料购物袋的，由区工商行政管理部门责令改正，没收违法提供的塑料购物袋，对个人予以警告，可以并处20元以上100元以下罚款；对企业或者其他经济组织处1000元以上5000元以下罚款。
罚款区间 · 「6000元以上3万元以下罚款」
-/
def check_9374027db797_58 := inBand 600000 3000000
theorem rule_9374027db797_58 (fen : Nat) :
    check_9374027db797_58 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (check_9374027db797_58 599999, check_9374027db797_58 600000, check_9374027db797_58 3000000, check_9374027db797_58 3000001) =
    (false, true, true, false) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文
第十六条　禁止下列危害市政公用设施的行为：
（一）擅自挖掘、拆除、移动、损坏市政公用设施；
（二）擅自接用城市道路照明电源，操作城市道路照明开关设施；
（三）在路灯专用地下电缆或者管道上挖掘、钻探、打桩、堆压物品；
（四）擅自修筑道路出入口；
（五）在给排水设施内装置管线、设闸堵水或者安泵抽水；
（六）占压、堵塞、损坏给排水管道及其附属设施；
（七）占用、堵塞、损坏城市防洪设施；
（八）移动、拆毁、盗窃窨井盖、路名牌等道路附属设施；
（九）盗窃、污损公共客运交通设施；
（十）危害市政公用设施的其他行为。
禁止行为 · 「禁止下列危害市政公用设施的行为：」
-/
def check_1b5e79f708cb_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1b5e79f708cb_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1b5e79f708cb_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1b5e79f708cb_16, and_assoc]
example : (check_1b5e79f708cb_16 false false false false false false false false false false, check_1b5e79f708cb_16 false false false false false false false false false true, check_1b5e79f708cb_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文
第二十七条　禁止下列影响市容环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、香口胶渣等；
（二）乱倒垃圾、污水、粪便，不及时清理宠物粪便，乱扔动物尸体等；
（三）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（四）在城市建成区公共场所非指定地点烧烤食品；
（五）有损市容环境卫生的其他行为。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_1b5e79f708cb_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1b5e79f708cb_27 (x1 x2 x3 x4 x5 : Bool) :
    check_1b5e79f708cb_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1b5e79f708cb_27, and_assoc]
example : (check_1b5e79f708cb_27 false false false false false, check_1b5e79f708cb_27 false false false false true, check_1b5e79f708cb_27 true false false false false) =
    (false, true, true) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文
第五十四条　违反本条例下列规定的，由城市管理综合行政执法部门予以处罚：
（一）违反第九条第一款规定，未取得或者未按照建设工程规划许可证的规定进行建设的，责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以处建设工程造价10%以下的罚款；
（二）违反第十一条规定，未取得施工许可证擅自施工的，责令改正，对不符合施工条件的责令停止施工，处工程合同价款1%以上2%以下的罚款；
（三）违反第十二条规定的，责令限期改正，可以处1万元以上5万元以下的罚款；逾期未改正的，处5万元以上20万元以下的罚款，对直接负责的主管人员和其他直接责任人员处1万元以上2万元以下的罚款；
（四）违反第十六条规定的，情节较轻的，给予批评教育，责令改正，没收违法所得，可以处200元以上1000元以下的罚款；情节严重的，处5000元以上2万元以下的罚款；构成犯罪的，依法追究刑事责任；
（五）违反第十七条第三款规定，建设单位未按规定建设再生水利用和雨水收集利用设施的，责令整改，可以处5万元以上10万元以下的罚款；
（六）违反第二十三条、第二十四条、第二十五条、第二十六条，第二十七条第四项，第二十九条、第三十条、第三十一条、第三十三条规定的，责令改正，对个人处50元以上200元以下的罚款，对单位处200元以上1000元以下的罚款；
（七）违反第二十七条第一项、第二项、第三项规定的，给予批评教育，责令改正，可以处20元以上100元以下的罚款；
（八）违反第二十八条规定的，责令改正，可以处1000元以上5000元以下的罚款；
（九）违反第三十四条规定的，责令改正，拒不改正的，处200元以上1000元以下的罚款；
（十）违反第三十六条第四款规定的，责令退还、恢复原状，处2000元以上1万元以下的罚款；
（十一）违反第三十八条第一款、第二款规定的，责令停止违法行为，处2000元以上1万元以下的罚款；违反第四款规定的，责令停止违法行为，处50元以上200元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_1b5e79f708cb_54 := inBand 1000000 5000000
theorem rule_1b5e79f708cb_54 (fen : Nat) :
    check_1b5e79f708cb_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1b5e79f708cb_54 999999, check_1b5e79f708cb_54 1000000, check_1b5e79f708cb_54 5000000, check_1b5e79f708cb_54 5000001) =
    (false, true, true, false) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第八条　国家机关的机构设置应当符合下列条件：
（一）有法律、法规的依据；
（二）有明确的职能和职责；
（三）有国家或者本省规定的机构数额。
全部条件 · 「国家机关的机构设置应当符合下列条件：」
-/
def check_9e3bf129cc3b_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_9e3bf129cc3b_8 (x1 x2 x3 : Bool) :
    check_9e3bf129cc3b_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_9e3bf129cc3b_8, and_assoc]
example : (check_9e3bf129cc3b_8 true true true, check_9e3bf129cc3b_8 true true false, check_9e3bf129cc3b_8 false true true) =
    (true, false, false) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第十三条　国家机关的机构有下列情形之一的，应当予以撤销：
（一）机构职能消失、下放或者转移的；
（二）机构性质改变不再履行公共事务管理职能的；
（三）其他依法应当撤销的。
任一情形 · 「国家机关的机构有下列情形之一的，应当予以撤销：」
-/
def check_9e3bf129cc3b_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9e3bf129cc3b_13 (x1 x2 x3 : Bool) :
    check_9e3bf129cc3b_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9e3bf129cc3b_13, and_assoc]
example : (check_9e3bf129cc3b_13 false false false, check_9e3bf129cc3b_13 false false true, check_9e3bf129cc3b_13 true false false) =
    (false, true, true) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第十七条　有下列情形之一的，国家机关的职能应当调整：
（一）公民、法人或者其他组织能够自主决定的；
（二）市场竞争机制能够有效调节的；
（三）行业组织或者中介组织能够自律管理的；
（四）实施了相对集中行政许可权、行政处罚权或者综合行政执法后机构职责作了调整的；
（五）上级国家机关及其职能作了调整或者其要求调整的；
（六）法律、法规规定调整的。
任一情形 · 「有下列情形之一的，国家机关的职能应当调整：」
-/
def check_9e3bf129cc3b_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e3bf129cc3b_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e3bf129cc3b_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e3bf129cc3b_17, and_assoc]
example : (check_9e3bf129cc3b_17 false false false false false false, check_9e3bf129cc3b_17 false false false false false true, check_9e3bf129cc3b_17 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第二十二条　事业单位的设置应当符合下列条件：
（一）以社会公益为目的；
（二）符合经济社会发展需要；
（三）机构名称规范；
（四）举办主体、隶属关系、职责任务、业务范围明确；
（五）法律、法规规定的其他条件。
全部条件 · 「事业单位的设置应当符合下列条件：」
-/
def check_9e3bf129cc3b_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_9e3bf129cc3b_22 (x1 x2 x3 x4 x5 : Bool) :
    check_9e3bf129cc3b_22 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_9e3bf129cc3b_22, and_assoc]
example : (check_9e3bf129cc3b_22 true true true true true, check_9e3bf129cc3b_22 true true true true false, check_9e3bf129cc3b_22 false true true true true) =
    (true, false, false) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第二十四条　事业单位有下列情形之一的，经省级机构编制管理机关审核或者审批，可以履行公共事务管理职能：
（一）法律、法规授权的；
（二）法律、法规、规章委托的；
（三）其他公共事务管理需要的。
任一情形 · 「事业单位有下列情形之一的，经省级机构编制管理机关审核或者审批，可以履行公共事务管理职能：」
-/
def check_9e3bf129cc3b_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9e3bf129cc3b_24 (x1 x2 x3 : Bool) :
    check_9e3bf129cc3b_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9e3bf129cc3b_24, and_assoc]
example : (check_9e3bf129cc3b_24 false false false, check_9e3bf129cc3b_24 false false true, check_9e3bf129cc3b_24 true false false) =
    (false, true, true) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第二十七条　事业单位有下列情形之一的，应当予以撤销：
（一）法律、法规或者章程规定的；
（二）举办主体决定的；
（三）性质改变，不再作为事业单位的；
（四）合并、分设的。
任一情形 · 「事业单位有下列情形之一的，应当予以撤销：」
-/
def check_9e3bf129cc3b_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9e3bf129cc3b_27 (x1 x2 x3 x4 : Bool) :
    check_9e3bf129cc3b_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9e3bf129cc3b_27, and_assoc]
example : (check_9e3bf129cc3b_27 false false false false, check_9e3bf129cc3b_27 false false false true, check_9e3bf129cc3b_27 true false false false) =
    (false, true, true) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第十三条　有下列情形之一的，不列入参加选举的选民名单：
（一）精神病患者不能行使选举权利的；
（二）本人以信函、邮件、短信等方式明确表示不参加选举的；
（三）登记期间不在本村居住，告知后在规定期限内未表示参加选举的。
任一情形 · 「有下列情形之一的，不列入参加选举的选民名单：」
-/
def check_b17795a7fa49_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b17795a7fa49_13 (x1 x2 x3 : Bool) :
    check_b17795a7fa49_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b17795a7fa49_13, and_assoc]
example : (check_b17795a7fa49_13 false false false, check_b17795a7fa49_13 false false true, check_b17795a7fa49_13 true false false) =
    (false, true, true) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第三十条　上一届村民委员会应当在新一届村民委员会产生之日起10日内向其移交村民委员会印章、账目、办公场所和办公用品、集体财务、工作档案等。
工作移交由村民选举委员会主持，乡级人民政府监督。未能按时移交的，乡级人民政府应当督促并组织移交。
日数余量 · 「10日内」
-/
def check_b17795a7fa49_30 := remaining .day 10
theorem rule_b17795a7fa49_30 (used : Nat) :
    (∃ r : Int, check_b17795a7fa49_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b17795a7fa49_30 .day 9, check_b17795a7fa49_30 .day 10, check_b17795a7fa49_30 .day 11, check_b17795a7fa49_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第三十一条　新一届村民委员会选举产生后，村民委员会主任应当在15日内主持召开村民委员会第一次会议。
日数余量 · 「15日内」
-/
def check_b17795a7fa49_31 := remaining .day 15
theorem rule_b17795a7fa49_31 (used : Nat) :
    (∃ r : Int, check_b17795a7fa49_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b17795a7fa49_31 .day 14, check_b17795a7fa49_31 .day 15, check_b17795a7fa49_31 .day 16, check_b17795a7fa49_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第三十二条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以向村务监督委员会提出罢免村民委员会成员的要求。罢免要求应当以书面形式提出，并写明罢免理由。
村务监督委员会应当向提交罢免要求的村民出具加盖印章的回执单，并在20日内主持召开村民会议，投票表决罢免要求。逾期不主持会议的，村民可以向乡级人民政府提出罢免要求，乡级人民政府应当在10日内组织召开村民会议，投票表决罢免要求。
被提出罢免要求的村民委员会成员有权出席村民会议，提出申辩意见。
日数余量 · 「20日内」
-/
def check_b17795a7fa49_32 := remaining .day 20
theorem rule_b17795a7fa49_32 (used : Nat) :
    (∃ r : Int, check_b17795a7fa49_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b17795a7fa49_32 .day 19, check_b17795a7fa49_32 .day 20, check_b17795a7fa49_32 .day 21, check_b17795a7fa49_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第二十三条　生态保护缓冲区禁止下列行为：
（一）新建、改建、扩建工业项目、商品住宅；
（二）新增除城镇污水集中处理设施排污口外的排污口；
（三）建设高污染、高耗水、高耗能项目；
（四）规模化畜禽养殖和屠宰；
（五）绿色发展区禁止的行为。
禁止行为 · 「生态保护缓冲区禁止下列行为：」
-/
def check_3987c82b6028_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3987c82b6028_23 (x1 x2 x3 x4 x5 : Bool) :
    check_3987c82b6028_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3987c82b6028_23, and_assoc]
example : (check_3987c82b6028_23 false false false false false, check_3987c82b6028_23 false false false false true, check_3987c82b6028_23 true false false false false) =
    (false, true, true) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十三条　县级以上人民政府林业主管部门应当自收到申请材料之日起5个工作日内提出审查意见。申请人提交的材料符合规定的，应当予以受理；不符合规定的，应当书面告知不予受理的理由。
工作日数余量 · 「自收到申请材料之日起5个工作日内」
-/
def check_728fa0ad8392_13 := remaining .workday 5
theorem rule_728fa0ad8392_13 (used : Nat) :
    (∃ r : Int, check_728fa0ad8392_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_728fa0ad8392_13 .workday 4, check_728fa0ad8392_13 .workday 5, check_728fa0ad8392_13 .workday 6, check_728fa0ad8392_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十五条　符合下列条件、公示期届满后无异议的，登记机关应当在自公示期满之日起7个工作日内予以登记，并核发林权证：
（一）申请登记的林地位置、四至界限、面积等真实准确；
（二）林地权属证明材料完备有效；
（三）林地权属无争议；
（四）附图中标明的界桩、地物标志与实地相符合。
对不符合上述条件的不予登记，并在10个工作日内书面告知申请人不予登记的理由。
工作日数余量 · 「自公示期满之日起7个工作日内」
-/
def check_728fa0ad8392_15 := remaining .workday 7
theorem rule_728fa0ad8392_15 (used : Nat) :
    (∃ r : Int, check_728fa0ad8392_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_728fa0ad8392_15 .workday 6, check_728fa0ad8392_15 .workday 7, check_728fa0ad8392_15 .workday 8, check_728fa0ad8392_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十八条　有下列情形之一的，林地权利人应当向原发证机关申请变更或者注销登记：
（一）因人民法院、仲裁委员会的法律文书导致林地权属变更或者消灭的；
（二）被依法占用、征收、征用造成林地权属变更或者消灭的；
（三）由于自然灾害等造成林地权属变更或者消灭的；
（四）法律、法规规定的导致或者造成林地权属变更、消灭的其他情形。
任一情形 · 「有下列情形之一的，林地权利人应当向原发证机关申请变更或者注销登记：」
-/
def check_728fa0ad8392_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_728fa0ad8392_18 (x1 x2 x3 x4 : Bool) :
    check_728fa0ad8392_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_728fa0ad8392_18, and_assoc]
example : (check_728fa0ad8392_18 false false false false, check_728fa0ad8392_18 false false false true, check_728fa0ad8392_18 true false false false) =
    (false, true, true) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第四十条　占用、征收、征用及临时占用林地的单位和个人应当按照国家有关规定缴纳森林植被恢复费。
有下列情形之一的，不收取森林植被恢复费：
（一）农村集体经济组织在其所有的林地上，使用扶贫资金、捐赠资金、自筹资金修建乡村学校、灌溉沟渠、乡村道路的；
（二）农村集体经济组织的农户按照规定标准建设住宅的。
任一情形 · 「有下列情形之一的，不收取森林植被恢复费：」
-/
def check_728fa0ad8392_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_728fa0ad8392_40 (x1 x2 : Bool) :
    check_728fa0ad8392_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_728fa0ad8392_40]
example : (check_728fa0ad8392_40 false false, check_728fa0ad8392_40 false true, check_728fa0ad8392_40 true false) =
    (false, true, true) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第四十二条　违反本条例规定，有下列情形之一的，由县级以上人民政府林业主管部门按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）伪造、变造、涂改林权证的，责令停止违法行为，收缴伪造、变造、涂改的林权证，并处1000元以上5000元以下罚款；
（二）擅自改变林地用途或者超批准范围使用林地的，责令改正，并处每平方米10元以上30元以下罚款；
（三）未履行森林防火责任的，责令改正，可以对个人处500元以上5000元以下罚款，对单位处1万元以上3万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_728fa0ad8392_42 := inBand 100000 500000
theorem rule_728fa0ad8392_42 (fen : Nat) :
    check_728fa0ad8392_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_728fa0ad8392_42 99999, check_728fa0ad8392_42 100000, check_728fa0ad8392_42 500000, check_728fa0ad8392_42 500001) =
    (false, true, true, false) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第九条　林木种质资源库、林木种质资源保护区或者林木种质资源保护地内禁止下列行为：
（一）擅自采集、采伐林木种质资源；
（二）擅自引进外来物种；
（三）采矿、倾倒废弃物、排放污水和有毒有害物质；
（四）狩猎、放牧、开垦、烧荒。
禁止行为 · 「林木种质资源库、林木种质资源保护区或者林木种质资源保护地内禁止下列行为：」
-/
def check_b940776861cd_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b940776861cd_9 (x1 x2 x3 x4 : Bool) :
    check_b940776861cd_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b940776861cd_9, and_assoc]
example : (check_b940776861cd_9 false false false false, check_b940776861cd_9 false false false true, check_b940776861cd_9 true false false false) =
    (false, true, true) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第二十九条　林木种子使用者在种植前认为林木种子有质量问题的，可以向当地林业主管部门投诉。投诉受理部门应当在5个工作日内组织林木种子质量鉴定。
林木种子使用者在种植后发现林木种子有质量问题的，可以向种植所在地的县级以上林业主管部门投诉。投诉受理部门应当在10个工作日内组织现场鉴定。
对鉴定结果有异议的，可以在收到鉴定书之日起15个工作日内，向原林业主管部门或者上一级林业主管部门申请重新鉴定。
工作日数余量 · 「10个工作日内」
-/
def check_b940776861cd_29 := remaining .workday 10
theorem rule_b940776861cd_29 (used : Nat) :
    (∃ r : Int, check_b940776861cd_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b940776861cd_29 .workday 9, check_b940776861cd_29 .workday 10, check_b940776861cd_29 .workday 11, check_b940776861cd_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，没收种质资源和违法所得，可以并处1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任：
（一）在林木种质资源库、林木种质资源保护区或者林木种子资源保护地擅自采集或者采伐林木种质资源的；
（二）擅自向林木种质资源库、林木种质资源保护区或者林木种子资源保护地引进外来物种的；
（三）在林木种质资源库、林木种质资源保护区或者林木种质资源保护地采矿或者倾倒废弃物、排放污水和有毒有害物质的。
违反本条例规定，在林木种质资源库、林木种质资源保护区或者林木种质资源保护地狩猎、放牧、开垦、烧荒的，由县级以上人民政府林业主管部门责令停止违法行为，可以并处200元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b940776861cd_34 := inBand 1000000 5000000
theorem rule_b940776861cd_34 (fen : Nat) :
    check_b940776861cd_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b940776861cd_34 999999, check_b940776861cd_34 1000000, check_b940776861cd_34 5000000, check_b940776861cd_34 5000001) =
    (false, true, true, false) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，没收种子和违法所得，并处2万元以上10万元以下罚款：
（一）作为良种推广、销售应当审定而未经审定通过的林木品种的；
（二）在审（认）定公告规定的适宜区域以外的区域推广、销售林木良种种子的；
（三）推广、销售应当停止推广、销售的林木良种的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，没收种子和违法所得，并处2万元以上10万元以下罚款：」
-/
def check_b940776861cd_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b940776861cd_35 (x1 x2 x3 : Bool) :
    check_b940776861cd_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b940776861cd_35, and_assoc]
example : (check_b940776861cd_35 false false false, check_b940776861cd_35 false false true, check_b940776861cd_35 true false false) =
    (false, true, true) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第三十六条　违反本条例规定，林木种子生产经营者未按照规定建立和保存林木种子生产经营档案的，由县级以上人民政府林业主管部门责令改正，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b940776861cd_36 := inBand 500000 2000000
theorem rule_b940776861cd_36 (fen : Nat) :
    check_b940776861cd_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b940776861cd_36 499999, check_b940776861cd_36 500000, check_b940776861cd_36 2000000, check_b940776861cd_36 2000001) =
    (false, true, true, false) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第十二条　对供电企业报送或者其他部门移送处理的窃电案件，电力行政管理部门应当在30日内按下列规定处理：
（一）窃电行为事实不清、证据不足的，予以撤销；
（二）窃电行为事实清楚、证据确凿的，作出行政处罚决定；
（三）窃电行为情节严重，构成犯罪的，交司法机关处理。
日数余量 · 「30日内」
-/
def check_14a00067ac08_12 := remaining .day 30
theorem rule_14a00067ac08_12 (used : Nat) :
    (∃ r : Int, check_14a00067ac08_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_14a00067ac08_12 .day 29, check_14a00067ac08_12 .day 30, check_14a00067ac08_12 .day 31, check_14a00067ac08_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第十五条　违反本条例第三条第二款规定，胁迫、指使、教唆、协助他人窃电，或者向他人传授窃电方法，不构成犯罪的，由电力行政管理部门责令停止违法行为，没收违法所得，并处二千元以上一万元以下的罚款。
违反本条例第三条第三款规定，生产、销售、提供窃电装置的，由电力行政管理部门或者有关部门责令停止违法行为，没收违法所得、窃电装置和生产窃电装置的设备；并处一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_14a00067ac08_15 := inBand 200000 1000000
theorem rule_14a00067ac08_15 (fen : Nat) :
    check_14a00067ac08_15 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_14a00067ac08_15 199999, check_14a00067ac08_15 200000, check_14a00067ac08_15 1000000, check_14a00067ac08_15 1000001) =
    (false, true, true, false) := by decide

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文
第五十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_771023c484ae_59 := reached 20260501
theorem rule_771023c484ae_59 (d : Nat) (h : check_771023c484ae_59 d) (later : Nat) (le : d ≤ later) :
    check_771023c484ae_59 later := reached_later h le
example : ¬ check_771023c484ae_59 20260430 ∧ check_771023c484ae_59 20260501 := by
  unfold check_771023c484ae_59 reached
  decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第三十八条　违反本条例第二十一条第一款规定，未经批准临时占用林地的，由县级以上林业行政主管部门责令改正，限期恢复，并处违法占用林地每平方米五元以上十五元以下罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
违反本条例第二十一条第二款规定的，由县级以上林业行政主管部门责令限期恢复；逾期不恢复的，由林业行政主管部门或者其委托单位代为恢复，所需费用由临时占用者承担，并处恢复林地每平方米十元以上二十元以下罚款。
罚款区间 · 「五元以上十五元以下罚款」
-/
def check_92400f06f3dc_38 := inBand 500 1500
theorem rule_92400f06f3dc_38 (fen : Nat) :
    check_92400f06f3dc_38 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 1000 :=
  offset_iff 500 1500 fen (by decide)
example : (check_92400f06f3dc_38 499, check_92400f06f3dc_38 500, check_92400f06f3dc_38 1500, check_92400f06f3dc_38 1501) =
    (false, true, true, false) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第三十九条　违反本条例第二十二条第一款规定的，由县级以上林业行政主管部门责令停止违法行为，没收移植的树木；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处五百元以上三千元以下罚款。
违反本条例第二十二条第二款规定的，由县级以上林业行政主管部门责令限期补种，逾期不补种的，由林业行政主管部门组织补种，所需费用由责任方承担，并处五百元以上三千元以下罚款。
违反本条例第二十二条第四款规定的，由县级以上林业行政主管部门责令限期恢复植被，并处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_92400f06f3dc_39 := inBand 500000 3000000
theorem rule_92400f06f3dc_39 (fen : Nat) :
    check_92400f06f3dc_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_92400f06f3dc_39 499999, check_92400f06f3dc_39 500000, check_92400f06f3dc_39 3000000, check_92400f06f3dc_39 3000001) =
    (false, true, true, false) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第四十条　违反本条例第二十三条第一款规定的，由县级以上林业行政主管部门责令将所哄抢的林木返还原主，没收违法所得和工具；对主要责任人处所哄抢的林木价值三倍以上五倍以下罚款；造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第二款规定的，由县级以上林业行政主管部门责令限期清除，并处五百元以上五千元以下罚款；造成林木损害的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_92400f06f3dc_40 := inBand 50000 500000
theorem rule_92400f06f3dc_40 (fen : Nat) :
    check_92400f06f3dc_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_92400f06f3dc_40 49999, check_92400f06f3dc_40 50000, check_92400f06f3dc_40 500000, check_92400f06f3dc_40 500001) =
    (false, true, true, false) := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文
第四十七条　违反本条例规定，森林防火期，在森林防火区内有下列行为之一，未引起森林火灾的，由县级以上人民政府林业行政主管部门责令停止违法行为，给予警告，对个人并处200元以上1000元以下罚款，对单位并处1万元以上2万元以下罚款；引起森林火灾的，责令限期更新造林，对个人并处1000元以上3000元以下罚款，对单位并处2万元以上5万元以下罚款，并应当依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任：
（一）架设输电线路、电信线路和铺设石油天然气输送管道等，产权单位未采取防火措施的；
（二）未经批准进行烧灰积肥，烧地（田）埂、甘蔗地、牧草地、秸秆，烧荒烧炭等野外农事用火的；
（三）经批准野外农事用火，但不符合相关要求的；
（四）未经批准实施计划烧除、炼山造林、勘察、开采矿藏和各项建设工程等野外用火的；
（五）吸烟、烧纸、烧香的；
（六）烧蜂、烧山狩猎的；
（七）烤火、野炊、使用火把照明的；
（八）燃放烟花爆竹和孔明灯的；
（九）焚烧垃圾的；
（十）携带火种和易燃易爆物品进入森林防火区的；
（十一）其他野外违规用火的。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_329dec0875f5_47 := inBand 20000 100000
theorem rule_329dec0875f5_47 (fen : Nat) :
    check_329dec0875f5_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_329dec0875f5_47 19999, check_329dec0875f5_47 20000, check_329dec0875f5_47 100000, check_329dec0875f5_47 100001) =
    (false, true, true, false) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第十二条　遗体应当在10日内火化。需延期火化的，应当经死亡所在地县级以上人民政府民政部门或者公安、司法机关批准。
患传染病死亡的，遗体按照《中华人民共和国传染病防治法》和有关规定处理。
日数余量 · 「10日内」
-/
def check_4491ad461c80_12 := remaining .day 10
theorem rule_4491ad461c80_12 (used : Nat) :
    (∃ r : Int, check_4491ad461c80_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4491ad461c80_12 .day 9, check_4491ad461c80_12 .day 10, check_4491ad461c80_12 .day 11, check_4491ad461c80_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第二十七条　违反本条例第九条、第十二条第一款规定的，由县级人民政府民政部门责令限期火化；逾期不火化的，对丧属或者责任人处200元以上1000元以下的罚款；违反治安管理规定的，由公安机关依法给予处罚。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_4491ad461c80_27 := inBand 20000 100000
theorem rule_4491ad461c80_27 (fen : Nat) :
    check_4491ad461c80_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4491ad461c80_27 19999, check_4491ad461c80_27 20000, check_4491ad461c80_27 100000, check_4491ad461c80_27 100001) =
    (false, true, true, false) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第二十八条　违反本条例第十七条第一、第二、第四款，第十九条第二款规定的，由民政部门责令限期改正，有违法所得的，没收其违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_4491ad461c80_28 := inBand 100000 300000
theorem rule_4491ad461c80_28 (fen : Nat) :
    check_4491ad461c80_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4491ad461c80_28 99999, check_4491ad461c80_28 100000, check_4491ad461c80_28 300000, check_4491ad461c80_28 300001) =
    (false, true, true, false) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第二十九条　违反本条例第二十条、第二十二条规定的，由县级人民政府民政部门予以公告限期拆除，丧属或者责任人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，县级人民政府可以依法强制拆除。
对违法提供墓地的单位处1000元以上3000元以下的罚款，并追究主管人员和直接责任人员的行政责任；对个人处200元以上1000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_4491ad461c80_29 := inBand 100000 300000
theorem rule_4491ad461c80_29 (fen : Nat) :
    check_4491ad461c80_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4491ad461c80_29 99999, check_4491ad461c80_29 100000, check_4491ad461c80_29 300000, check_4491ad461c80_29 300001) =
    (false, true, true, false) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文
第十九条　新生儿出生后40日内，其抚养人应当到新生儿居住地的医疗保健机构进行登记，由医疗保健机构按规定建立《儿童保健手册》或者《母子保健手册》。
日数余量 · 「40日内」
-/
def check_edad8907ec2f_19 := remaining .day 40
theorem rule_edad8907ec2f_19 (used : Nat) :
    (∃ r : Int, check_edad8907ec2f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_edad8907ec2f_19 .day 39, check_edad8907ec2f_19 .day 40, check_edad8907ec2f_19 .day 41, check_edad8907ec2f_19 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文
第三十条　医疗保健机构未取得《母婴保健技术服务执业许可证》擅自开展母婴保健业务的，由县级以上卫生健康行政主管部门责令停止，给予警告，没收违法所得，并处2000元以上5000元以下的罚款。
医疗保健人员未取得《母婴保健技术考核合格证书》，擅自开展母婴保健业务或从事盈利性家庭接生的，由县级以上卫生健康行政主管部门责令停止，没收违法所得，并处500元以上3000元以下的罚款。
罚款区间 · 「2000元以上5000元以下的罚款」
-/
def check_edad8907ec2f_30 := inBand 200000 500000
theorem rule_edad8907ec2f_30 (fen : Nat) :
    check_edad8907ec2f_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_edad8907ec2f_30 199999, check_edad8907ec2f_30 200000, check_edad8907ec2f_30 500000, check_edad8907ec2f_30 500001) =
    (false, true, true, false) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文
第三十二条　托幼机构违反本条例规定，有下列行为之一的，由县级以上卫生健康行政主管部门予以警告、责令其限期改正；逾期不改正的，处以500元以上2000元以下的罚款：
（一）未按规定建立卫生保健制度的；
（二）招收儿童入园入托，未按规定查验其《儿童入托儿所、幼儿园健康检查表》、《儿童保健手册》或者《母子保健手册》、《儿童计划免疫接种证》的；
（三）托幼机构工作人员未按规定进行健康检查，取得《健康体检合格证》的。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_edad8907ec2f_32 := inBand 50000 200000
theorem rule_edad8907ec2f_32 (fen : Nat) :
    check_edad8907ec2f_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_edad8907ec2f_32 49999, check_edad8907ec2f_32 50000, check_edad8907ec2f_32 200000, check_edad8907ec2f_32 200001) =
    (false, true, true, false) := by decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文
第三十七条　民办学校有下列行为之一的，由审批机关责令限期改正并予以警告；逾期未改正的，责令停止招生，退还所收取费用，有违法所得的，没收非法所得，并处1万元以上5万元以下罚款；情节严重并造成恶劣影响的，依法吊销其办学许可证；构成犯罪的，依法追究刑事责任：
（一）未经审批机关批准，将承担的教育教学任务转交给其他学校或者个人的；
（二）招生简章或者广告未报审批机关备案的；
（三）未按照学校章程、办学许可证核定的内容以及招生简章和广告的承诺开展教育教学活动的；
（四）委托个人进行招生活动的；
（五）举办者未按期办理验资过户手续的；
（六）以民办学校资产为其他单位或者个人提供担保的；
（七）校舍或者其他教育教学设施、设备经整改仍达不到设置标准，或者存在重大安全隐患未及时采取措施的；
（八）发生重大校园安全事故，学校负有主要责任的；
（九）擅自设立收费项目、提高收费标准以及其他违反教育收费规定的；
（十）年检不合格的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_3235798723b2_37 := inBand 1000000 5000000
theorem rule_3235798723b2_37 (fen : Nat) :
    check_3235798723b2_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3235798723b2_37 999999, check_3235798723b2_37 1000000, check_3235798723b2_37 5000000, check_3235798723b2_37 5000001) =
    (false, true, true, false) := by decide

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文
第四十八条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_2591f34581ed_48 := reached 20190501
theorem rule_2591f34581ed_48 (d : Nat) (h : check_2591f34581ed_48 d) (later : Nat) (le : d ≤ later) :
    check_2591f34581ed_48 later := reached_later h le
example : ¬ check_2591f34581ed_48 20190430 ∧ check_2591f34581ed_48 20190501 := by
  unfold check_2591f34581ed_48 reached
  decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第十八条　机场净空保护区域内，禁止下列行为：
（一）修建超过限制高度的建筑物、构筑物或者其他设施；
（二）施放飞艇、热气球、风筝、滑翔机、动力伞等升空物体；
（三）擅自放飞猎鹰等；
（四）擅自对空炮射或者施放高升、孔明灯等；
（五）焚烧产生大量烟雾的农作物秸秆、稻草及其他杂物；
（六）法律、法规规定的其他行为。
因举办民族重大节日活动，确需在净空保护区域内放飞猎鹰等或者施放高升、孔明灯等的，举办单位应当提前15日向机场管理机构提出书面申请。机场管理机构应当在收到申请之日起5日内作出书面答复。逾期未答复的，视为同意。举办单位应当严格按照答复的时间、地点、内容开展活动。
日数余量 · 「5日内」
-/
def check_bbc689f75d0d_18 := remaining .day 5
theorem rule_bbc689f75d0d_18 (used : Nat) :
    (∃ r : Int, check_bbc689f75d0d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_bbc689f75d0d_18 .day 4, check_bbc689f75d0d_18 .day 5, check_bbc689f75d0d_18 .day 6, check_bbc689f75d0d_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第二十九条　机场公共区禁止下列行为：
（一）堵塞值机、货运通道和其他公共通道；
（二）携带危险品进入机场公共区；
（三）破坏机场公共设施设备，毁损标志标识，堵塞排水管道；
（四）擅自举办展览、咨询、展销、募捐等活动；
（五）擅自进行影视拍摄或者组织文艺、体育活动；
（六）擅自设摊经营、兜售物品；
（七）擅自散发、张贴、喷绘广告、宣传资料；
（八）非法运营；
（九）违反规定招揽旅客；
（十）打架斗殴、酗酒、寻衅滋事；
（十一）法律、法规规定的其他行为。
禁止行为 · 「机场公共区禁止下列行为：」
-/
def check_bbc689f75d0d_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_bbc689f75d0d_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_bbc689f75d0d_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_bbc689f75d0d_29, and_assoc]
example : (check_bbc689f75d0d_29 false false false false false false false false false false false, check_bbc689f75d0d_29 false false false false false false false false false false true, check_bbc689f75d0d_29 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第三十五条　禁止下列危害航油油库、航油管道设施设备安全的行为：
（一）侵占、破坏、盗窃、哄抢或者移动、拆除、损毁航油设施设备及其安全警示标志、标识；
（二）航油管道中心线两侧各5米范围内，挖砂、采石、取土、挖塘、修渠、修建养殖场，排放腐蚀性物质，种植深根植物，堆放大宗物资，建盖房屋、温室、棚厩及其他建筑物、构筑物；
（三）在航油管道中心线两侧或者管道设施场区外各200米范围内，爆破、开山，50米范围内修筑大型建筑物、构筑物工程；
（四）堵塞油库通道，擅自进入油库警戒区；
（五）在油库围界500米范围内实施爆破作业，200米范围内燃放烟花爆竹、焚烧废弃农作物、垃圾等；
（六）法律、法规规定的其他行为。
禁止行为 · 「禁止下列危害航油油库、航油管道设施设备安全的行为：」
-/
def check_bbc689f75d0d_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bbc689f75d0d_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bbc689f75d0d_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bbc689f75d0d_35, and_assoc]
example : (check_bbc689f75d0d_35 false false false false false false, check_bbc689f75d0d_35 false false false false false true, check_bbc689f75d0d_35 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十三条　机场管理机构违反本条例规定的，由有关机场管理部门责令改正，违反第十四条、第十七条第一款规定的，处1000元以上1万元以下罚款；违反第二十七条、第三十八条规定的，处2万元以上10万元以下罚款；违反第三十七条规定的，处10万元以上50万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_bbc689f75d0d_43 := inBand 100000 1000000
theorem rule_bbc689f75d0d_43 (fen : Nat) :
    check_bbc689f75d0d_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bbc689f75d0d_43 99999, check_bbc689f75d0d_43 100000, check_bbc689f75d0d_43 1000000, check_bbc689f75d0d_43 1000001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十四条　违反本条例第十六条第一款规定的，由机场管理部门责令改正，可以处1000元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_bbc689f75d0d_44 := inBand 100000 1000000
theorem rule_bbc689f75d0d_44 (fen : Nat) :
    check_bbc689f75d0d_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bbc689f75d0d_44 99999, check_bbc689f75d0d_44 100000, check_bbc689f75d0d_44 1000000, check_bbc689f75d0d_44 1000001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十五条　违反本条例第十八条第一款规定情形之一的，由建设规划、气象或者机场管理部门按照规定职责责令改正，可以处1000元以上1万元以下罚款;情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_bbc689f75d0d_45 := inBand 100000 1000000
theorem rule_bbc689f75d0d_45 (fen : Nat) :
    check_bbc689f75d0d_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bbc689f75d0d_45 99999, check_bbc689f75d0d_45 100000, check_bbc689f75d0d_45 1000000, check_bbc689f75d0d_45 1000001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十七条　违反本条例第二十八条第一款规定的，由机场管理机构责令改正，违反第（一）项、第（二）项规定的，处100元以上1000元以下罚款；违反第（三）项规定的，依法承担赔偿责任，处1000元以上1万元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_bbc689f75d0d_47 := inBand 10000 100000
theorem rule_bbc689f75d0d_47 (fen : Nat) :
    check_bbc689f75d0d_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_bbc689f75d0d_47 9999, check_bbc689f75d0d_47 10000, check_bbc689f75d0d_47 100000, check_bbc689f75d0d_47 100001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十八条　违反本条例第二十九条规定的，由机场管理机构责令改正，违反第（一）项至第（五）项规定的，处1000元以上1万元以下罚款；违反第（六）项至第（九）项规定的，处100元以上500元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_bbc689f75d0d_48 := inBand 100000 1000000
theorem rule_bbc689f75d0d_48 (fen : Nat) :
    check_bbc689f75d0d_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bbc689f75d0d_48 99999, check_bbc689f75d0d_48 100000, check_bbc689f75d0d_48 1000000, check_bbc689f75d0d_48 1000001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十九条　违反本条例第三十五条规定情形之一的，由县级以上人民政府主管管道保护工作的部门责令改正，并处500元以上5000元以下罚款；情节严重的，处5000元以上5万元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_bbc689f75d0d_49 := inBand 50000 500000
theorem rule_bbc689f75d0d_49 (fen : Nat) :
    check_bbc689f75d0d_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bbc689f75d0d_49 49999, check_bbc689f75d0d_49 50000, check_bbc689f75d0d_49 500000, check_bbc689f75d0d_49 500001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第五十条　违反本条例第四十二条第（四）项至第（七）项规定的，由机场管理部门责令改正，并处1000元以上1万元以下罚款；情节严重的，处1万元以上10万元以下罚款；对第（四）、第（六）项、第（七）项违法设施，责令限期拆除；逾期未拆除的，由机场管理部门予以公告，限期当事人自行拆除。当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，机场管理部门可以依法强制拆除。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_bbc689f75d0d_50 := inBand 100000 1000000
theorem rule_bbc689f75d0d_50 (fen : Nat) :
    check_bbc689f75d0d_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bbc689f75d0d_50 99999, check_bbc689f75d0d_50 100000, check_bbc689f75d0d_50 1000000, check_bbc689f75d0d_50 1000001) =
    (false, true, true, false) := by decide

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文
第二十二条　从事气候可行性论证服务的专业技术组织在编制气候可行性论证报告时，不得有下列行为：
（一）伪造气象资料或者其他原始资料；
（二）对气候可行性论证报告作虚假记载、误导性陈述或者有重大遗漏；
（三）其他致使气候可行性论证报告失实的行为。
禁止行为 · 「从事气候可行性论证服务的专业技术组织在编制气候可行性论证报告时，不得有下列行为：」
-/
def check_4ee527aa9bcb_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4ee527aa9bcb_22 (x1 x2 x3 : Bool) :
    check_4ee527aa9bcb_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4ee527aa9bcb_22, and_assoc]
example : (check_4ee527aa9bcb_22 false false false, check_4ee527aa9bcb_22 false false true, check_4ee527aa9bcb_22 true false false) =
    (false, true, true) := by decide

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文
第三十四条　项目建设单位违反本条例第二十一条规定，对应当进行气候可行性论证的项目未开展论证，擅自施工建设的，由县级以上气象主管机构责令改正；逾期不改正的，给予警告，并处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_4ee527aa9bcb_34 := inBand 1000000 3000000
theorem rule_4ee527aa9bcb_34 (fen : Nat) :
    check_4ee527aa9bcb_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4ee527aa9bcb_34 999999, check_4ee527aa9bcb_34 1000000, check_4ee527aa9bcb_34 3000000, check_4ee527aa9bcb_34 3000001) =
    (false, true, true, false) := by decide

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_4ee527aa9bcb_36 := reached 20200101
theorem rule_4ee527aa9bcb_36 (d : Nat) (h : check_4ee527aa9bcb_36 d) (later : Nat) (le : d ≤ later) :
    check_4ee527aa9bcb_36 later := reached_later h le
example : ¬ check_4ee527aa9bcb_36 20191231 ∧ check_4ee527aa9bcb_36 20200101 := by
  unfold check_4ee527aa9bcb_36 reached
  decide

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文
第三十一条　违反本条例，有下列行为之一的，由县级以上气象主管部门责令改正，有违法所得的没收违法所得，可以处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）擅自移动、侵占气象探测场地、仪器、设施、标志、气象通信电路和信道的；
（二）擅自向社会公开发布公众气象预报和灾害性天气警报的；
（三）未经气象主管部门所属气象台（站）同意，传播其发布的气象信息进行营利性活动的；
（四）建设项目大气环境影响评价使用的气象资料，不符合国家气象技术标准的；
（五）向社会传播气象预报、灾害性天气警报，不使用气象主管部门所属气象台（站）提供的适时气象信息的；
（六）无资质或者超越资质等级从事雷电防护装置检测活动的；
（七）防雷装置设计图纸不符合国务院气象主管部门规定的要求或者防雷装置未经验收合格，擅自施工或者投入使用的；
（八）从事防雷装置检测和防雷工程的设计审核、竣工验收的单位，进行防雷工程专业设计或者施工的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c062fce615cc_31 := inBand 100000 1000000
theorem rule_c062fce615cc_31 (fen : Nat) :
    check_c062fce615cc_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c062fce615cc_31 99999, check_c062fce615cc_31 100000, check_c062fce615cc_31 1000000, check_c062fce615cc_31 1000001) =
    (false, true, true, false) := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文
第二十一条　县级以上气象主管机构应当指导农村地区做好雷电灾害防御工作，引导农民建设符合防雷要求的建筑设施。
新建农村学校和村民集中居住区在选址和规划审批前应当征求气象主管机构的意见或者进行雷电灾害风险评估。气象主管机构应当在15日内提出意见或者进行风险评估。
农村学校和雷电灾害风险等级较高的村民集中居住区应当安装雷电防护装置，并列入农村社会公益事业建设计划。
日数余量 · 「15日内」
-/
def check_f9edccf1ee61_21 := remaining .day 15
theorem rule_f9edccf1ee61_21 (used : Nat) :
    (∃ r : Int, check_f9edccf1ee61_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f9edccf1ee61_21 .day 14, check_f9edccf1ee61_21 .day 15, check_f9edccf1ee61_21 .day 16, check_f9edccf1ee61_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文
第四十一条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以并处3万元以下罚款；情节严重的，处3万元以上5万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：
（一）广播、电视、报纸、互联网等媒体未及时、准确、无偿播发或者刊载气象灾害预警信息，情况紧急时未按照规定的方式迅速播报预警信息及有关防范知识的；
（二）基础电信运营企业未按照政府及其有关部门的要求，及时向灾害预警区域手机用户免费发布预警信息的；
（三）编造或者传播有关重大气象灾害事态发展和应急处置工作的虚假信息的。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_f9edccf1ee61_41 := inBand 3000000 5000000
theorem rule_f9edccf1ee61_41 (fen : Nat) :
    check_f9edccf1ee61_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_f9edccf1ee61_41 2999999, check_f9edccf1ee61_41 3000000, check_f9edccf1ee61_41 5000000, check_f9edccf1ee61_41 5000001) =
    (false, true, true, false) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第三十条　在水利工程管理范围内，除执行本条例第二十九条规定外，还禁止下列行为：
（一）开沟、建窑；
（二）倾倒垃圾、秸秆、废碴，堆放杂物或者掩埋污染水体的物体；
（三）擅自蓄水、引水、放水、截流、堵塞；
（四）侵占、毁坏水利工程及其附属设施；
（五）擅自操作水闸、启闭机等设备；
（六）建设与水利工程管理无关的建筑物、构筑物；
（七）炸鱼、开垦、砍伐林木；
（八）在饮用水水源地一级保护区开展水产养殖；
（九）在港口、航道、行洪河道开展水产养殖；
（十）法律、法规规定的其他禁止性行为。
禁止行为 · 「在水利工程管理范围内，除执行本条例第二十九条规定外，还禁止下列行为：」
-/
def check_9b95c1a0a03f_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_9b95c1a0a03f_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_9b95c1a0a03f_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_9b95c1a0a03f_30, and_assoc]
example : (check_9b95c1a0a03f_30 false false false false false false false false false false, check_9b95c1a0a03f_30 false false false false false false false false false true, check_9b95c1a0a03f_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第三十五条　违反本条例第二十九条第一项至第三项规定的，由县级以上水行政主管部门责令停止违法行为，采取补救措施，处1万元以上3万元以下罚款。违法行为发生在水利工程管理范围内的，处3万元以上5万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_9b95c1a0a03f_35 := inBand 1000000 3000000
theorem rule_9b95c1a0a03f_35 (fen : Nat) :
    check_9b95c1a0a03f_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9b95c1a0a03f_35 999999, check_9b95c1a0a03f_35 1000000, check_9b95c1a0a03f_35 3000000, check_9b95c1a0a03f_35 3000001) =
    (false, true, true, false) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第三十六条　违反本条例第三十条规定的，由县级以上水行政主管部门按下列规定处罚，构成犯罪的，依法追究刑事责任：
（一）违反第一项、第三项规定的，责令停止违法行为，采取补救措施，处1万元以上3万元以下罚款；
（二）违反第二项规定的，责令停止违法行为，采取补救措施，处500元以上1000元以下罚款；
（三）违反第四项、第五项规定的，责令停止违法行为，采取补救措施，处3万元以上5万元以下罚款；
（四）违反第六项规定的，处5万元以上10万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_9b95c1a0a03f_36 := inBand 1000000 3000000
theorem rule_9b95c1a0a03f_36 (fen : Nat) :
    check_9b95c1a0a03f_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9b95c1a0a03f_36 999999, check_9b95c1a0a03f_36 1000000, check_9b95c1a0a03f_36 3000000, check_9b95c1a0a03f_36 3000001) =
    (false, true, true, false) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第三十九条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_9b95c1a0a03f_39 := reached 20180501
theorem rule_9b95c1a0a03f_39 (d : Nat) (h : check_9b95c1a0a03f_39 d) (later : Nat) (le : d ≤ later) :
    check_9b95c1a0a03f_39 later := reached_later h le
example : ¬ check_9b95c1a0a03f_39 20180430 ∧ check_9b95c1a0a03f_39 20180501 := by
  unfold check_9b95c1a0a03f_39 reached
  decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第十七条　有下列情形之一的，水土保持方案不予批准：
（一）不符合流域综合规划的；
（二）实行分期建设，其前期工程存在水土保持方案未编报、未落实和水土保持设施未验收等违法行为，尚未改正的；
（三）位于重要江河、湖泊水功能一级区内的保护区、保留区可能严重影响水质的；
（四）对饮用水水源区水质有影响的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，水土保持方案不予批准：」
-/
def check_abd02babb14d_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_abd02babb14d_17 (x1 x2 x3 x4 x5 : Bool) :
    check_abd02babb14d_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_abd02babb14d_17, and_assoc]
example : (check_abd02babb14d_17 false false false false false, check_abd02babb14d_17 false false false false true, check_abd02babb14d_17 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
