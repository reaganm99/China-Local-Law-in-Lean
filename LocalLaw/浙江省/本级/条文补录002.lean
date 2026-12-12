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

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第六十一条　违反本条例第四十四条第一款规定，露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级以上人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_54f0da2e9810_61 := inBand 1000000 10000000
theorem rule_54f0da2e9810_61 (fen : Nat) :
    check_54f0da2e9810_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_54f0da2e9810_61 999999, check_54f0da2e9810_61 1000000, check_54f0da2e9810_61 10000000, check_54f0da2e9810_61 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第六十二条　违反本条例第五十三条规定，在重污染天气拒不执行当地人民政府责令停产、限产决定的，由生态环境主管部门责令改正，处二万元以上十万元以下罚款；拒不执行扬尘管控措施的，由负责监督管理扬尘污染防治的主管部门按照职责责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_54f0da2e9810_62 := inBand 2000000 10000000
theorem rule_54f0da2e9810_62 (fen : Nat) :
    check_54f0da2e9810_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_54f0da2e9810_62 1999999, check_54f0da2e9810_62 2000000, check_54f0da2e9810_62 10000000, check_54f0da2e9810_62 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文
第十七条　禁止在遗产区和缓冲区内实施下列行为：
（一）擅自占用、填堵、围圈、覆盖大运河遗产河道水域；
（二）涂污、损毁或者擅自移动、拆除大运河遗产保护标识标志、界桩界标；
（三）破坏、侵占大运河遗产保护和监测设施；
（四）其他破坏或者妨碍大运河遗产保护的行为。
禁止行为 · 「禁止在遗产区和缓冲区内实施下列行为：」
-/
def check_eba578d8fae2_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eba578d8fae2_17 (x1 x2 x3 x4 : Bool) :
    check_eba578d8fae2_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eba578d8fae2_17, and_assoc]
example : (check_eba578d8fae2_17 false false false false, check_eba578d8fae2_17 false false false true, check_eba578d8fae2_17 true false false false) =
    (false, true, true) := by decide

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文
第三十三条　违反本条例第十条第一款、第十一条第一款规定，擅自在遗产区或者缓冲区内进行工程建设或者爆破、钻探、挖掘等作业，或者未按批准建设工程设计方案进行工程建设的，由文物行政部门责令改正，造成大运河遗产本体破坏等严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关依法吊销施工单位资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_eba578d8fae2_33 := inBand 5000000 50000000
theorem rule_eba578d8fae2_33 (fen : Nat) :
    check_eba578d8fae2_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_eba578d8fae2_33 4999999, check_eba578d8fae2_33 5000000, check_eba578d8fae2_33 50000000, check_eba578d8fae2_33 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文
第三十五条　违反本条例第十七条第一项规定，造成大运河遗产河道岸线改变或者破坏的，由文物行政部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，处五万元以上五十万元以下罚款。
违反本条例第十七条第二项至第四项规定，破坏或者妨碍大运河遗产保护的，由文物行政部门责令改正、限期恢复原状或者采取其他补救措施，给予警告，可以并处五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_eba578d8fae2_35 := inBand 5000000 50000000
theorem rule_eba578d8fae2_35 (fen : Nat) :
    check_eba578d8fae2_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_eba578d8fae2_35 4999999, check_eba578d8fae2_35 5000000, check_eba578d8fae2_35 50000000, check_eba578d8fae2_35 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文
第三十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_eba578d8fae2_36 := reached 20210101
theorem rule_eba578d8fae2_36 (d : Nat) (h : check_eba578d8fae2_36 d) (later : Nat) (le : d ≤ later) :
    check_eba578d8fae2_36 later := reached_later h le
example : ¬ check_eba578d8fae2_36 20201231 ∧ check_eba578d8fae2_36 20210101 := by
  unfold check_eba578d8fae2_36 reached
  decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第三十一条　失业人员再次就业后，缴费时间重新计算。失业人员前次失业领取保险金的期限有剩余的，应当与重新就业、缴费后的领取保险金的期限合并计算。合并后的领取保险金的期限不得超过二十四个月。
失业人员在领取失业保险金期间重新就业的，应当在就业之日起十五日内，到原经办机构办理停止领取失业保险金手续。
日数余量 · 「十五日内」
-/
def check_42b2993ab379_31 := remaining .day 15
theorem rule_42b2993ab379_31 (used : Nat) :
    (∃ r : Int, check_42b2993ab379_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_42b2993ab379_31 .day 14, check_42b2993ab379_31 .day 15, check_42b2993ab379_31 .day 16, check_42b2993ab379_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第三十二条　失业人员在领取失业保险金期间，有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：
（一）享受基本养老保险待遇的；
（二）重新就业的；
（三）应征服兵役的；
（四）移居境外的；
（五）无正当理由，累计三次不接受当地人民政府指定部门或者机构介绍的适当工作或者提供的培训的；
（六）有法律规定的其他情形的。
任一情形 · 「失业人员在领取失业保险金期间，有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：」
-/
def check_42b2993ab379_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_42b2993ab379_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_42b2993ab379_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_42b2993ab379_32, and_assoc]
example : (check_42b2993ab379_32 false false false false false false, check_42b2993ab379_32 false false false false false true, check_42b2993ab379_32 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第五十五条　幼儿园违反本条例规定，有下列行为之一的，由教育行政部门责令改正，拒不改正的，处五千元以上三万元以下的罚款，有违法所得的，没收违法所得；情节严重的，责令停止招生、吊销办学许可证，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）配备或者聘用工作人员不符合规定要求的；
（二）未按规定配备保育教育场所和设施设备的；
（三）保育教育场所和配置的设施设备、用品用具、玩具、教具等不符合国家和省规定的安全、卫生、环境保护要求的；
（四）招生、编班进行考试、测查或者超过规定班额的；
（五）使用未经省级教材审定委员会审定的课程资源和教师指导用书的；
（六）教授小学教育内容、进行其他超前教育或者强化训练的；
（七）组织学龄前儿童参加商业性活动或者无安全保障的活动的；
（八）擅自给学龄前儿童用药或者擅自组织学龄前儿童进行群体性用药的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_0c1cdcfae74b_55 := inBand 500000 3000000
theorem rule_0c1cdcfae74b_55 (fen : Nat) :
    check_0c1cdcfae74b_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0c1cdcfae74b_55 499999, check_0c1cdcfae74b_55 500000, check_0c1cdcfae74b_55 3000000, check_0c1cdcfae74b_55 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第五十六条　县级以上人民政府、有关部门及其工作人员有下列行为之一的，由有管理权限的机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按本条例规定组织编制、实施或者擅自变更幼儿园布局专项规划的；
（二）未按幼儿园布局专项规划预留幼儿园建设用地或者擅自改变其用途的；
（三）未按法定条件和程序核发民办幼儿园办学许可证的；
（四）发现违法行为不依法进行查处的；
（五）侵犯幼儿园合法权益的；
（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「县级以上人民政府、有关部门及其工作人员有下列行为之一的，由有管理权限的机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0c1cdcfae74b_56 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0c1cdcfae74b_56 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c1cdcfae74b_56 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0c1cdcfae74b_56, and_assoc]
example : (check_0c1cdcfae74b_56 false false false false false false, check_0c1cdcfae74b_56 false false false false false true, check_0c1cdcfae74b_56 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第五十八条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_0c1cdcfae74b_58 := reached 20170901
theorem rule_0c1cdcfae74b_58 (d : Nat) (h : check_0c1cdcfae74b_58 d) (later : Nat) (le : d ≤ later) :
    check_0c1cdcfae74b_58 later := reached_later h le
example : ¬ check_0c1cdcfae74b_58 20170831 ∧ check_0c1cdcfae74b_58 20170901 := by
  unfold check_0c1cdcfae74b_58 reached
  decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第五十六条　违反本条例第十四条规定，生产经营单位未按照规定设置安全生产管理机构、配备安全生产管理人员的，责令限期改正，处十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_b5167ffa0dff_56 := inBand 10000000 20000000
theorem rule_b5167ffa0dff_56 (fen : Nat) :
    check_b5167ffa0dff_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b5167ffa0dff_56 9999999, check_b5167ffa0dff_56 10000000, check_b5167ffa0dff_56 20000000, check_b5167ffa0dff_56 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第五十七条　违反本条例第二十一条第一款第一项、第四项、第五项规定，生产经营单位未落实相关安全措施的，责令限期改正，处二万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b5167ffa0dff_57 := inBand 2000000 10000000
theorem rule_b5167ffa0dff_57 (fen : Nat) :
    check_b5167ffa0dff_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b5167ffa0dff_57 1999999, check_b5167ffa0dff_57 2000000, check_b5167ffa0dff_57 10000000, check_b5167ffa0dff_57 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第五十八条　违反本条例第二十二条第一项、第三项、第四项规定，生产经营单位未落实相关安全措施的，责令限期改正，处二万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b5167ffa0dff_58 := inBand 2000000 10000000
theorem rule_b5167ffa0dff_58 (fen : Nat) :
    check_b5167ffa0dff_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b5167ffa0dff_58 1999999, check_b5167ffa0dff_58 2000000, check_b5167ffa0dff_58 10000000, check_b5167ffa0dff_58 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第五十九条　违反本条例第二十四条规定，取得不带储存的危险化学品经营许可证的单位违法储存危险化学品的，责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿直至吊销危险化学品经营许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b5167ffa0dff_59 := inBand 5000000 10000000
theorem rule_b5167ffa0dff_59 (fen : Nat) :
    check_b5167ffa0dff_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b5167ffa0dff_59 4999999, check_b5167ffa0dff_59 5000000, check_b5167ffa0dff_59 10000000, check_b5167ffa0dff_59 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第六十条　违反本条例第二十五条规定，使用危险化学品从事生产的企业未按照规定对其安全生产条件进行安全评价的，责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿直至吊销安全生产相关许可证件。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b5167ffa0dff_60 := inBand 5000000 10000000
theorem rule_b5167ffa0dff_60 (fen : Nat) :
    check_b5167ffa0dff_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b5167ffa0dff_60 4999999, check_b5167ffa0dff_60 5000000, check_b5167ffa0dff_60 10000000, check_b5167ffa0dff_60 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第六十一条　违反本条例第二十七条规定，经营高风险项目的单位未制定安全操作规程，每日投入运营前未对涉及人身安全的设施、设备进行试运行和例行安全检查，或者未对安全附件和安全保护装置进行检查确认的，责令限期改正；逾期未改正的，责令停止使用有关设施、设备或者停产停业整顿，并处二万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b5167ffa0dff_61 := inBand 2000000 10000000
theorem rule_b5167ffa0dff_61 (fen : Nat) :
    check_b5167ffa0dff_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b5167ffa0dff_61 1999999, check_b5167ffa0dff_61 2000000, check_b5167ffa0dff_61 10000000, check_b5167ffa0dff_61 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第六十二条　违反本条例第四十条第二款第三项至第六项规定的，处五千元以上二万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款；情节严重的，责令停业整顿，并处二万元以上五万元以下罚款，对其直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b5167ffa0dff_62 := inBand 100000 500000
theorem rule_b5167ffa0dff_62 (fen : Nat) :
    check_b5167ffa0dff_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b5167ffa0dff_62 99999, check_b5167ffa0dff_62 100000, check_b5167ffa0dff_62 500000, check_b5167ffa0dff_62 500001) =
    (false, true, true, false) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第六十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_b5167ffa0dff_64 := reached 20230301
theorem rule_b5167ffa0dff_64 (d : Nat) (h : check_b5167ffa0dff_64 d) (later : Nat) (le : d ≤ later) :
    check_b5167ffa0dff_64 later := reached_later h le
example : ¬ check_b5167ffa0dff_64 20230228 ∧ check_b5167ffa0dff_64 20230301 := by
  unfold check_b5167ffa0dff_64 reached
  decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第三十二条　违反本条例第二十三条规定，未经批准擅自举办非通常宗教活动的，由宗教事务部门责令停止活动，可以对举办者处一万元以上十万元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。其中，非通常宗教活动是宗教团体、宗教院校、宗教活动场所擅自举办的，登记管理机关还可以责令该宗教团体、宗教院校、宗教活动场所撤换直接负责的主管人员。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_438661073c0e_32 := inBand 1000000 10000000
theorem rule_438661073c0e_32 (fen : Nat) :
    check_438661073c0e_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_438661073c0e_32 999999, check_438661073c0e_32 1000000, check_438661073c0e_32 10000000, check_438661073c0e_32 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第三十三条　在广场、公园、旅游景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教的，由宗教事务部门责令改正，可以处五百元以上三千元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。
乡（镇）人民政府、街道办事处或者相关单位发现前款规定的行为，应当予以劝阻、制止，并及时向宗教事务部门报告。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_438661073c0e_33 := inBand 50000 300000
theorem rule_438661073c0e_33 (fen : Nat) :
    check_438661073c0e_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_438661073c0e_33 49999, check_438661073c0e_33 50000, check_438661073c0e_33 300000, check_438661073c0e_33 300001) =
    (false, true, true, false) := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第三十四条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_438661073c0e_34 := reached 20191101
theorem rule_438661073c0e_34 (d : Nat) (h : check_438661073c0e_34 d) (later : Nat) (le : d ≤ later) :
    check_438661073c0e_34 later := reached_later h le
example : ¬ check_438661073c0e_34 20191031 ∧ check_438661073c0e_34 20191101 := by
  unfold check_438661073c0e_34 reached
  decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文
第四十条　公共体育设施管理单位违反本办法规定，有下列情形之一的，由体育行政部门责令限期改正，情节严重的，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级机关依法给予行政处分：
（一）未按规定开放公共体育设施的；
（二）擅自改变公共体育设施使用性质的；
（三）将临时占用公共体育设施活动场地的收入挪作他用的；
（四）未按规定对公共体育设施进行维修、保养，影响其正常、安全使用的。
任一情形 · 「公共体育设施管理单位违反本办法规定，有下列情形之一的，由体育行政部门责令限期改正，情节严重的，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级机关依法给予行政处分：」
-/
def check_f0cabe18ee21_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f0cabe18ee21_40 (x1 x2 x3 x4 : Bool) :
    check_f0cabe18ee21_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f0cabe18ee21_40, and_assoc]
example : (check_f0cabe18ee21_40 false false false false, check_f0cabe18ee21_40 false false false true, check_f0cabe18ee21_40 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文
第四十二条　有关行政部门、体育社会团体及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反国家财政制度、财务制度，挪用、克扣体育资金的；
（二）在竞技体育中违反纪律和体育规则，弄虚作假的；
（三）未履行或者不认真履行对公共体育设施或者学校体育设施监督管理职能，造成体育设施损毁的；
（四）在体育运动中使用禁用的药物和方法的；
（五）违反本办法第十三条第一款规定，核发建设工程规划许可证的；
（六）其他违反体育法律、法规的行为。
任一情形 · 「有关行政部门、体育社会团体及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_f0cabe18ee21_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f0cabe18ee21_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f0cabe18ee21_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f0cabe18ee21_42, and_assoc]
example : (check_f0cabe18ee21_42 false false false false false false, check_f0cabe18ee21_42 false false false false false true, check_f0cabe18ee21_42 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文
第五十二条　代表有下列情形之一的，其代表资格终止：
（一）地方各级人民代表大会代表迁出或者调离本行政区域的；
（二）辞去代表职务被接受的；
（三）未经批准，两次不出席本级人民代表大会会议的；
（四）被罢免代表职务的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
任一情形 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_476f77a6b93b_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_476f77a6b93b_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_476f77a6b93b_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_476f77a6b93b_52, and_assoc]
example : (check_476f77a6b93b_52 false false false false false false false, check_476f77a6b93b_52 false false false false false false true, check_476f77a6b93b_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文
第三十三条　违反本条例规定，有下列行为之一，给农业技术应用者造成经济损失的，由当地人民政府或者有关部门责令赔偿损失，并对有关责任人员给予处分：
（一）推广未经审定、试验的农业技术的；
（二）强制农业劳动者应用农业技术，造成损失的；
（三）在技术推广和经营服务中玩忽职守、徇私舞弊、弄虚作假的。
任一情形 · 「违反本条例规定，有下列行为之一，给农业技术应用者造成经济损失的，由当地人民政府或者有关部门责令赔偿损失，并对有关责任人员给予处分：」
-/
def check_f05d2daff2d5_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f05d2daff2d5_33 (x1 x2 x3 : Bool) :
    check_f05d2daff2d5_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f05d2daff2d5_33, and_assoc]
example : (check_f05d2daff2d5_33 false false false, check_f05d2daff2d5_33 false false true, check_f05d2daff2d5_33 true false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第三十条　以家庭承包方式承包农村土地的，发包方应当自承包合同签订之日起三十日内，将土地承包方案决议、承包合同等材料报乡（镇）人民政府；乡（镇）人民政府对报送的材料进行审核，符合规定要求的，报县级以上人民政府颁发土地承包经营权证。
以其他方式承包农村土地的，经依法登记，由县级以上人民政府颁发土地承包经营权证。
颁发土地承包经营权证等证书，除按规定收取证书工本费外，不得收取其他费用。
日数余量 · 「自承包合同签订之日起三十日内」
-/
def check_368ae3638870_30 := remaining .day 30
theorem rule_368ae3638870_30 (used : Nat) :
    (∃ r : Int, check_368ae3638870_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_368ae3638870_30 .day 29, check_368ae3638870_30 .day 30, check_368ae3638870_30 .day 31, check_368ae3638870_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第三十五条　承包方应当办理但拒不申请办理权证变更登记手续的，发包方有权提出申请办理权证变更登记。
原发证机关收到变更申请及相关材料后，经审核符合规定要求的，应当在十五日内将拟变更内容在承包地所在的集体经济组织内进行公示，公示期为十日。公示期内无异议或者异议不成立的，原发证机关应当办理变更登记或者另发新证，并在承包地所在的集体经济组织内公告变更情况。
日数余量 · 「十五日内」
-/
def check_368ae3638870_35 := remaining .day 15
theorem rule_368ae3638870_35 (used : Nat) :
    (∃ r : Int, check_368ae3638870_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_368ae3638870_35 .day 14, check_368ae3638870_35 .day 15, check_368ae3638870_35 .day 16, check_368ae3638870_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第四十八条　发包方有下列情形之一的，其组织的发包行为无效：
（一）未经法定程序调整承包土地的；
（二）采取招标、拍卖、公开协商等方式承包，承包方案未在本集体经济组织内公示的；
（三）以公开协商方式承包农村土地，其承包底价及支付方式未经本集体经济组织成员会议（村民会议）或者成员代表会议（村民代表会议）三分之二以上成员同意的。
任一情形 · 「发包方有下列情形之一的，其组织的发包行为无效：」
-/
def check_368ae3638870_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_368ae3638870_48 (x1 x2 x3 : Bool) :
    check_368ae3638870_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_368ae3638870_48, and_assoc]
example : (check_368ae3638870_48 false false false, check_368ae3638870_48 false false true, check_368ae3638870_48 true false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第五十条　发包方扣留、强制代保管、涂改土地承包经营权证或者擅自更改办理土地承包经营权证的申报材料，由县级人民政府农业、林业行政主管部门责令限期改正；逾期不改正的，对直接责任人员处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_368ae3638870_50 := inBand 100000 1000000
theorem rule_368ae3638870_50 (fen : Nat) :
    check_368ae3638870_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_368ae3638870_50 99999, check_368ae3638870_50 100000, check_368ae3638870_50 1000000, check_368ae3638870_50 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第四十四条　违反本办法第二十五条规定，散装汽油、瓶装燃气的销售者未查验并登记购买者身份信息的，由商务部门、燃气主管部门按照规定职责责令改正；拒不改正的，处二万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_e6d1aa177d08_44 := inBand 2000000 20000000
theorem rule_e6d1aa177d08_44 (fen : Nat) :
    check_e6d1aa177d08_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e6d1aa177d08_44 1999999, check_e6d1aa177d08_44 2000000, check_e6d1aa177d08_44 20000000, check_e6d1aa177d08_44 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第四十五条　违反本办法第二十六条第二款规定，互联网服务提供者发现购买特定物品的行为明显异常，未及时报告的，由公安机关责令改正；拒不改正的，处五万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e6d1aa177d08_45 := inBand 5000000 20000000
theorem rule_e6d1aa177d08_45 (fen : Nat) :
    check_e6d1aa177d08_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e6d1aa177d08_45 4999999, check_e6d1aa177d08_45 5000000, check_e6d1aa177d08_45 20000000, check_e6d1aa177d08_45 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第四十七条　电信业务经营者、互联网服务提供者有下列情形之一的，按照反恐怖主义法第八十四条规定的情节严重的情形予以处罚：
（一）
未依照规定为公安机关、国家安全机关依法进行防范、调查恐怖活动提供技术接口和解密等技术支持和协助，造成涉嫌恐怖活动调查重大延误、恐怖活动危害后果扩大，或者一年内两次以上未依照规定提供技术支持和协助的；
（二）未按照主管部门的要求，停止传输、删除含有恐怖主义、极端主义内容的信息，保存相关记录，关闭相关网站或者关停相关服务，造成恐怖活动发生、涉嫌恐怖活动调查重大延误，或者造成含有恐怖主义、极端主义内容的信息广泛传播、引起社会恐慌的；
（三）未落实网络安全、信息内容监督制度和安全技术防范措施，造成含有恐怖主义、极端主义内容的信息传播，情节严重且拒不按照有关部门的要求改正的；
（四）其他依法属于情节严重的情形。
任一情形 · 「电信业务经营者、互联网服务提供者有下列情形之一的，按照反恐怖主义法第八十四条规定的情节严重的情形予以处罚：」
-/
def check_e6d1aa177d08_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e6d1aa177d08_47 (x1 x2 x3 x4 : Bool) :
    check_e6d1aa177d08_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e6d1aa177d08_47, and_assoc]
example : (check_e6d1aa177d08_47 false false false false, check_e6d1aa177d08_47 false false false true, check_e6d1aa177d08_47 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第四十八条　本办法自2019年5月1日起施行。
施行日 · 「本办法自2019年5月1日起施行。」
-/
def check_e6d1aa177d08_48 := reached 20190501
theorem rule_e6d1aa177d08_48 (d : Nat) (h : check_e6d1aa177d08_48 d) (later : Nat) (le : d ≤ later) :
    check_e6d1aa177d08_48 later := reached_later h le
example : ¬ check_e6d1aa177d08_48 20190430 ∧ check_e6d1aa177d08_48 20190501 := by
  unfold check_e6d1aa177d08_48 reached
  decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文
第四十一条　违反本办法第十八条第一款规定，医院、宾馆、酒店、网吧等场所的管理者未对非法安装、使用外联设备进行排查，或者发现非法安装、使用外联设备可疑情形未及时报告，造成电话线路被盗用实施诈骗的，给予警告；情节严重的，由公安机关处一万元以上五万元以下罚款。
违反本办法第十八条第二款规定，电信业务经营者未按规定对非法安装、使用外联设备进行定期排查，或者对发现的非法安装、使用的外联设备未立即采取处置措施的，由电信主管部门责令改正，给予警告；拒不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_45d0e196758b_41 := inBand 1000000 5000000
theorem rule_45d0e196758b_41 (fen : Nat) :
    check_45d0e196758b_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_45d0e196758b_41 999999, check_45d0e196758b_41 1000000, check_45d0e196758b_41 5000000, check_45d0e196758b_41 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文
第四十三条　本办法自2025年12月1日起施行。
施行日 · 「本办法自2025年12月1日起施行。」
-/
def check_45d0e196758b_43 := reached 20251201
theorem rule_45d0e196758b_43 (d : Nat) (h : check_45d0e196758b_43 d) (later : Nat) (le : d ≤ later) :
    check_45d0e196758b_43 later := reached_later h le
example : ¬ check_45d0e196758b_43 20251130 ∧ check_45d0e196758b_43 20251201 := by
  unfold check_45d0e196758b_43 reached
  decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文
第四十六条　违反工会法和本办法的规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工大会或者职工代表大会和其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商的。
任一情形 · 「违反工会法和本办法的规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：」
-/
def check_685ed0246023_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_685ed0246023_46 (x1 x2 x3 x4 : Bool) :
    check_685ed0246023_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_685ed0246023_46, and_assoc]
example : (check_685ed0246023_46 false false false false, check_685ed0246023_46 false false false true, check_685ed0246023_46 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文
第十三条　慈善组织开展公开募捐，应当按照慈善法和国家有关规定制定募捐方案，并按照规定通过国家统一的慈善信息平台报送办理其登记的民政部门备案。
采取慈善法第二十三条第一款第一项、第二项规定的方式开展公开募捐，确有必要在办理其登记的民政部门管辖区域外进行的，还应当在开展募捐活动七日前，报其开展募捐活动所在地的县（市、区）人民政府民政部门备案。
慈善组织为应对重大自然灾害、事故灾难和公共卫生事件等突发事件，无法在开展公开募捐前报备募捐方案的，应当在募捐活动开始后十日内补办备案手续。
慈善组织通过举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐，属于大型群众性活动的，还应当按照有关法律、法规的规定办理审批手续。
日数余量 · 「十日内」
-/
def check_1d33ab4920b9_13 := remaining .day 10
theorem rule_1d33ab4920b9_13 (used : Nat) :
    (∃ r : Int, check_1d33ab4920b9_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1d33ab4920b9_13 .day 9, check_1d33ab4920b9_13 .day 10, check_1d33ab4920b9_13 .day 11, check_1d33ab4920b9_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文
第十九条　设立慈善信托、确定受托人和监察人，应当采取信托合同、遗嘱或者法律、行政法规规定的其他书面形式。
受托人应当在慈善信托文件签订之日起七日内，按照下列规定进行备案：
（一）慈善组织担任受托人的，向办理其登记的民政部门备案；
（二）信托公司担任受托人的，向办理其登记注册地的设区的市人民政府民政部门备案。
日数余量 · 「七日内」
-/
def check_1d33ab4920b9_19 := remaining .day 7
theorem rule_1d33ab4920b9_19 (used : Nat) :
    (∃ r : Int, check_1d33ab4920b9_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1d33ab4920b9_19 .day 6, check_1d33ab4920b9_19 .day 7, check_1d33ab4920b9_19 .day 8, check_1d33ab4920b9_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第三十六条　村务监督委员会、村民代表五人以上或者十分之一以上有选举权的村民联名，可以对村民委员会成员履行职责情况提出质询。质询应当以书面形式提出，写明质询对象、质询的问题和内容。
村民委员会应当在接到质询之日起十五日内决定受质询人员进行书面答复或者在村民代表会议上进行口头答复。
日数余量 · 「十五日内」
-/
def check_d911870738d1_36 := remaining .day 15
theorem rule_d911870738d1_36 (used : Nat) :
    (∃ r : Int, check_d911870738d1_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d911870738d1_36 .day 14, check_d911870738d1_36 .day 15, check_d911870738d1_36 .day 16, check_d911870738d1_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第四十三条　违反本办法规定，有下列情形之一的，村民有权向有关村级组织提出询问，并可以向乡、镇人民政府或者县级人民政府及其有关主管部门反映；有关人民政府或者主管部门应当在二十日内调查核实，并予以答复；经查证确有违法行为的，责令改正，依法追究有关人员的责任：
（一）应当经村民会议或者村民代表会议讨论决定的事项，未经村民会议或者村民代表会议讨论就作出决定或者处理的；
（二）无正当理由擅自变更或者不执行村民会议和村民代表会议决定的；
（三）村务公开不及时或者公布的事项不真实的；
（四）村民委员会不依照法律、法规的规定履行法定职责的。
村民委员会或者村民委员会成员作出的决定侵害村民合法权益的，受侵害的村民可以申请人民法院予以撤销，责任人依法承担法律责任。
日数余量 · 「二十日内」
-/
def check_d911870738d1_43 := remaining .day 20
theorem rule_d911870738d1_43 (used : Nat) :
    (∃ r : Int, check_d911870738d1_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d911870738d1_43 .day 19, check_d911870738d1_43 .day 20, check_d911870738d1_43 .day 21, check_d911870738d1_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第四十五条　乡、镇人民政府及其工作人员有下列行为之一的，由县级人民政府或者相关部门责令改正，并追究有关人员的责任：
（一）违反法律法规规定，停止村民委员会成员职务的；
（二）以不正当手段妨碍村民委员会成员履行职责的；
（三）其他干预依法属于村民自治事项的行为。
任一情形 · 「乡、镇人民政府及其工作人员有下列行为之一的，由县级人民政府或者相关部门责令改正，并追究有关人员的责任：」
-/
def check_d911870738d1_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d911870738d1_45 (x1 x2 x3 : Bool) :
    check_d911870738d1_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d911870738d1_45, and_assoc]
example : (check_d911870738d1_45 false false false, check_d911870738d1_45 false false true, check_d911870738d1_45 true false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第十一条　经营者应当在发放预付凭证的合同中明确下列事项：
（一）企业经营者的名称、住所地、联系人及联系方式，个体工商户经营者的姓名及身份证明、住址和联系方式；
（二）提供商品或者服务的名称、价格、地点、期限等；
（三）预付款缴存方式、金额、优惠措施；有第三方支付平台的，应当明确第三方支付平台的单位及联系人、扣付方式、退款条件等。
在设定的使用期限内不限制消费次数的年卡、季卡等记名预付凭证，消费者因居住地变化、身体健康等客观原因需要转让预付凭证的，经营者应当允许，并不得收取额外费用。消费者因预付凭证遗失要求挂失的，经营者不得拒绝。
以消费者实际购买的商品或者接受的服务扣付费用并设定使用期限的预付凭证，在设定的使用期限届满后，经营者应当退还预付款余额或者延长期限，并不得收取额外费用。
经营者未按约定提供商品或者服务的，消费者有权要求退还预付款余额，并要求依法赔偿损失；消费者已享受的折扣等优惠，经营者不得在消费者的预付款余额中扣减。
经营者终止经营活动的，应当提前三十日发布告示，并以电话、短信、电子邮件等形式告知消费者，消费者有权要求退还预付款余额。经营者终止经营活动后，承受其权利义务的经营者应当继续向持有预付凭证的消费者提供商品或者服务，不得对消费者增设新的条件或者减损消费者的权利。
消费者要求退还预付款余额的，经营者应当自消费者要求退款之日起五日内予以退还。
本办法所称预付凭证，不包括城市公共交通的月票或者月卡。
日数余量 · 「自消费者要求退款之日起五日内」
-/
def check_6e24f15f4f76_11 := remaining .day 5
theorem rule_6e24f15f4f76_11 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6e24f15f4f76_11 .day 4, check_6e24f15f4f76_11 .day 5, check_6e24f15f4f76_11 .day 6, check_6e24f15f4f76_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第十二条　考试培训、兴趣班或者辅导班、驾驶员培训等营利性培训经营者应当与消费者订立书面合同，明确培训项目、课程内容和课时数量、教师资格资质、教学培训地点、设施设备、收费项目和标准等内容。
国家和省对培训资格、预收费用最高限额、资金存管和扣付方式等有规定的，应当遵守该规定。
经营者及其工作人员有辱骂、体罚学员等严重违反教育规范行为或者经营者有违反合同约定行为，导致消费者无法继续接受培训或者继续培训无法达到预期效果的，消费者有权要求经营者退还相应费用，并要求依法赔偿损失，经营者应当自消费者要求退费之日起五日内予以退还。
日数余量 · 「自消费者要求退费之日起五日内」
-/
def check_6e24f15f4f76_12 := remaining .day 5
theorem rule_6e24f15f4f76_12 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6e24f15f4f76_12 .day 4, check_6e24f15f4f76_12 .day 5, check_6e24f15f4f76_12 .day 6, check_6e24f15f4f76_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第十八条　供水、供电、供气、电信、有线电视等公用事业经营者应当公示提供商品或者服务的质量标准和收费标准；提供的商品或者服务未达到公示标准的，应当根据消费者的要求采取补救措施，并依法赔偿损失。
经营者应当配备和使用符合规定的计量器具，保证计量准确；对消费者有关计量的投诉，应当自接到投诉之日起三日内核查，并在查明原因后及时告知消费者。水、电、气、通话时间、网络流量等计量异常增加，经营者没有证据证明是消费者责任的，不得要求消费者承担由此产生的费用。消费者对计量有异议的，应当自收到费用账单之日起六个月内提出。
电信、有线电视等经营者提供收费服务或者免费使用服务的，应当在合同期满前十五日内向消费者作出明确提示，由消费者确认是否延续服务。未经消费者确认延续提供服务的，经营者对延续提供的服务不得收取费用。终止服务后，消费者需要退还设有押金、保证金的设备的，有权要求经营者提供免费上门服务。
日数余量 · 「自接到投诉之日起三日内」
-/
def check_6e24f15f4f76_18 := remaining .day 3
theorem rule_6e24f15f4f76_18 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6e24f15f4f76_18 .day 2, check_6e24f15f4f76_18 .day 3, check_6e24f15f4f76_18 .day 4, check_6e24f15f4f76_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第二十六条　国家和省规定实行三包的商品不符合质量要求的，自商品交付之日起七日内，经营者应当根据消费者的要求予以退货、更换或者修理；自商品交付之日起十五日内，经营者应当根据消费者的要求予以更换或者修理。
经营者按照三包规定承担退货责任的，应当根据商品的发票价格一次性退清货款，不得收取折旧费、使用补偿费等任何费用。
经营者按照三包规定承担更换责任的，应当免费为消费者调换同型号的商品。无同型号商品的，经营者应当根据消费者的要求予以退货，退货时不得收取折旧费、使用补偿费等任何费用。
经营者按照三包规定承担修理责任的，应当自收到消费者要求修理的商品之日起五日内修复，并不得收取材料费、人工费等任何费用。经营者应当在三包凭证上如实记录每次接受修理的日期、维修所占时间、修理部位、故障原因等情况，在三包有效期限内不得删除修理记录。经营者未在五日内修复的，应当为消费者提供同类相应规格的商品在维修期间使用。
商品在三包有效期限内经两次修理仍不能正常使用、全部修理时间累计超过三十五日，或者因经营者原因无法提供维修服务的，经营者应当根据消费者的要求予以退货或者更换。消费者选择退货的，按照本条第二款规定执行。商品在三包有效期限内修理或者部件更换的，其修理部位或者更换部件自商品交付消费者之日起重新执行原规定的包修期；其他部位的包修期应当扣除维修占用的时间。
家用汽车产品三包有效期限内更换或者退货的条件，按照本办法第二十七条规定执行。
日数余量 · 「自商品交付之日起七日内」
-/
def check_6e24f15f4f76_26 := remaining .day 7
theorem rule_6e24f15f4f76_26 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6e24f15f4f76_26 .day 6, check_6e24f15f4f76_26 .day 7, check_6e24f15f4f76_26 .day 8, check_6e24f15f4f76_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第二十七条　家用汽车产品自销售者开具机动车销售统一发票之日起六十日内或者行驶里程三千公里内（以先到者为准），出现转向系统失效、制动系统失效、车身开裂、燃油泄漏、安全装置失效、车辆自燃或者因其他质量问题引起车辆失控，或者发动机、变速器的主要零件出现产品质量问题的，家用汽车产品销售者或者生产者应当根据消费者的要求予以整车更换或者退货，并依法赔偿损失。
家用汽车产品自销售者开具机动车销售统一发票之日起两年内或者行驶里程五万公里内（以先到者为准），发生下列情况之一的，家用汽车产品销售者或者生产者应当根据消费者的要求予以整车更换或者退货，并依法赔偿损失：
（一）因严重安全性能故障累计进行两次修理，严重安全性能故障仍未排除或者又出现新的严重安全性能故障的；
（二）因质量问题，发动机整体或者其主要零件分别或者合计更换两次后、变速器整体或者其主要零件分别或者合计更换两次后、发动机和变速器整体合计更换两次后，仍不能正常使用的；
（三）转向系统、制动系统、悬架系统、车桥、车身的主要零件因质量问题，分别更换两次后仍不能正常使用的。
发动机、变速器、转向系统、制动系统、悬架系统、车桥、车身的主要零件，经营者应当根据国家相关标准在三包凭证上明示。
家用汽车产品三包有效期限内，除经营者能够证明出现产品故障与消费者使用、维护或者改装有直接因果关系外，经营者不能免除三包责任。
日数余量 · 「自销售者开具机动车销售统一发票之日起六十日内」
-/
def check_6e24f15f4f76_27 := remaining .day 60
theorem rule_6e24f15f4f76_27 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6e24f15f4f76_27 .day 59, check_6e24f15f4f76_27 .day 60, check_6e24f15f4f76_27 .day 61, check_6e24f15f4f76_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第二十八条　家用二手汽车销售经营者应当对二手汽车的来源是否合法、行驶里程、维修记录、交易记录、车辆存在问题等重要信息在出售前进行全面核查、检测，并将核查、检测的准确结果以书面或者其他可以确认的方式告知消费者。二手汽车的行驶里程、维修等情况无法核查的，应当将无法核查的事实和可能存在的隐患以书面或者其他可以核查的方式告知消费者。
经营者应当保证其销售的二手汽车安全性能良好；自开具二手车销售统一发票之日起六十日内或者行驶里程三千公里内（以先到者为准），二手汽车发生安全性能故障的，经营者应当承担包修责任。
经营者未按本条第一款的规定对二手汽车进行核查、检测或者隐瞒、谎报核查、检测结果，造成消费者损失的，消费者有权依照《中华人民共和国消费者权益保护法》第五十五条的规定向经营者要求赔偿。
日数余量 · 「自开具二手车销售统一发票之日起六十日内」
-/
def check_6e24f15f4f76_28 := remaining .day 60
theorem rule_6e24f15f4f76_28 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6e24f15f4f76_28 .day 59, check_6e24f15f4f76_28 .day 60, check_6e24f15f4f76_28 .day 61, check_6e24f15f4f76_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第三十一条　经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，应当按照规定或者约定履行义务，不得故意拖延或者无理拒绝。
前款所称的故意拖延或者无理拒绝是指：
（一）经营者以故意变更联系电话或者拒绝接听电话等方式，致使消费者无法有效联系；
（二）经营者自接到消费者向其提出履行义务的要求或者行政管理部门、消费者权益保护委员会要求处理争议的通知之日起五日内不作答复；
（三）经营者自承诺履行义务后三日内或者在消费者同意的期限内仍不实际履行承诺的义务；
（四）不履行行政管理部门作出的生效决定或者消费者权益保护委员会依法作出的调解协议；
（五）国家规定的其他故意拖延或者无理拒绝的情形。
日数余量 · 「自接到消费者向其提出履行义务的要求或者行政管理部门、消费者权益保护委员会要求处理争议的通知之日起五日内」
-/
def check_6e24f15f4f76_31 := remaining .day 5
theorem rule_6e24f15f4f76_31 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6e24f15f4f76_31 .day 4, check_6e24f15f4f76_31 .day 5, check_6e24f15f4f76_31 .day 6, check_6e24f15f4f76_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第三十三条　行政管理部门对消费者的投诉或者消费者权益保护委员会转交的投诉，应当自收到投诉之日起七个工作日内作出是否受理的决定，并以可以核查的方式告知投诉人或者消费者权益保护委员会。对以书面方式投诉的，行政管理部门可以对投诉人是否为消费者本人或者其委托代理人予以核实。
行政管理部门决定不予受理的，应当书面说明理由。行政管理部门决定受理的，应当及时处理。确属经营者责任的，行政管理部门可以责令其负责修理、重作、更换、退货、补足商品数量、退还货款和服务费用。
工作日数余量 · 「自收到投诉之日起七个工作日内」
-/
def check_6e24f15f4f76_33 := remaining .workday 7
theorem rule_6e24f15f4f76_33 (used : Nat) :
    (∃ r : Int, check_6e24f15f4f76_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_6e24f15f4f76_33 .workday 6, check_6e24f15f4f76_33 .workday 7, check_6e24f15f4f76_33 .workday 8, check_6e24f15f4f76_33 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第三十七条　经营者提供商品或者服务侵害消费者人身权益，给消费者造成精神损害的，应当停止侵害、恢复名誉、消除影响、赔礼道歉，并给予精神损害赔偿；有下列情形之一的，应当给予五千元以上的精神损害赔偿：
（一）侮辱或者捏造事实诽谤消费者，情节严重的；
（二）搜查消费者的身体或者其携带物品的；
（三）侵犯消费者人身自由的；
（四）其他给消费者造成严重精神损害的。
任一情形 · 「有下列情形之一的，应当给予五千元以上的精神损害赔偿：」
-/
def check_6e24f15f4f76_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6e24f15f4f76_37 (x1 x2 x3 x4 : Bool) :
    check_6e24f15f4f76_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6e24f15f4f76_37, and_assoc]
example : (check_6e24f15f4f76_37 false false false false, check_6e24f15f4f76_37 false false false true, check_6e24f15f4f76_37 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第三十八条　经营者有违反本办法第十条、第十一条规定行为的，由商务主管部门责令改正；经营者拒不改正的，处一万元以上十万元以下的罚款。
经营者有违反本办法第十二条规定行为的，由教育、人力资源、工商、道路运输等主管部门或者管理机构按照各自职责责令改正；拒不改正的，处一万元以上十万元以下的罚款。
房地产经营者违反本办法第二十条第三款规定，未按规定提供交付样板房或者未按规定时间保留交付样板房的，由建设行政主管部门处十万元以上五十万元以下的罚款。
第三方网络交易平台提供者违反本办法第二十四条第一款规定，未按规定要求建立并实施平台交易规则、交易安全保障、消费者投诉快速处理、信用评价、商品或者服务质量监控等管理制度的，由工商行政管理部门或者商务主管部门按照各自职责责令改正，处五万元以上五十万元以下的罚款。
经营者有违反法律、法规规定情形的，除依法予以处罚外，处罚机关应当将对经营者的处罚决定等信息记入信用档案，向社会公布。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_6e24f15f4f76_38 := inBand 10000000 50000000
theorem rule_6e24f15f4f76_38 (fen : Nat) :
    check_6e24f15f4f76_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_6e24f15f4f76_38 9999999, check_6e24f15f4f76_38 10000000, check_6e24f15f4f76_38 50000000, check_6e24f15f4f76_38 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第四十一条　本办法自 2017年5月1日起施行。
施行日 · 「本办法自2017年5月1日起施行。」
-/
def check_6e24f15f4f76_41 := reached 20170501
theorem rule_6e24f15f4f76_41 (d : Nat) (h : check_6e24f15f4f76_41 d) (later : Nat) (le : d ≤ later) :
    check_6e24f15f4f76_41 later := reached_later h le
example : ¬ check_6e24f15f4f76_41 20170430 ∧ check_6e24f15f4f76_41 20170501 := by
  unfold check_6e24f15f4f76_41 reached
  decide

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文
第二十八条　卫生健康主管部门、献血管理机构及其工作人员有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定管理、使用献血工作经费的；
（二）泄露献血者个人信息的；
（三）不依法履行监督管理职责的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「卫生健康主管部门、献血管理机构及其工作人员有下列行为之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_652dc64df345_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_652dc64df345_28 (x1 x2 x3 x4 : Bool) :
    check_652dc64df345_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_652dc64df345_28, and_assoc]
example : (check_652dc64df345_28 false false false false, check_652dc64df345_28 false false false true, check_652dc64df345_28 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文
第四十一条　矿山建设工程安全设施未经验收或者验收不合格擅自投入生产的，由安全生产监督管理部门会同矿山企业主管部门责令停止生产，并由安全生产监督管理部门处以五万元以上十万元以下罚款；拒不停止生产的，由安全生产监督管理部门提请县级以上人民政府决定由地质矿产主管部门吊销其采矿许可证，由工商行政管理部门吊销其营业执照。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_faaa796157c7_41 := inBand 5000000 10000000
theorem rule_faaa796157c7_41 (fen : Nat) :
    check_faaa796157c7_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_faaa796157c7_41 4999999, check_faaa796157c7_41 5000000, check_faaa796157c7_41 10000000, check_faaa796157c7_41 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文
第十八条　有下列情形之一的固定资产投资项目，节能审查不予通过：
（一）使用国家和省明令淘汰的用能产品、设备和生产工艺的；
（二）用能产品、设备不符合强制性能源效率标准的；
（三）单位产品能耗超过国家、行业或者地方限额标准的；
（四）不符合国家和省其他节能规定的。
任一情形 · 「有下列情形之一的固定资产投资项目，节能审查不予通过：」
-/
def check_c8c53797ea94_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c8c53797ea94_18 (x1 x2 x3 x4 : Bool) :
    check_c8c53797ea94_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c8c53797ea94_18, and_assoc]
example : (check_c8c53797ea94_18 false false false false, check_c8c53797ea94_18 false false false true, check_c8c53797ea94_18 true false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文
第四十九条　建设单位、有关机构不负责任或者弄虚作假，致使节能报告严重失实的，由县级以上人民政府节能、住房城乡建设主管部门按照各自职责责令改正，没收违法所得，处五万元以上十万元以下罚款，并将其违法信息依法记入信用档案；有关机构及其负有责任的工作人员三年内所编制或者参与编制的节能报告不能作为节能审查的依据。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c8c53797ea94_49 := inBand 5000000 10000000
theorem rule_c8c53797ea94_49 (fen : Nat) :
    check_c8c53797ea94_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c8c53797ea94_49 4999999, check_c8c53797ea94_49 5000000, check_c8c53797ea94_49 10000000, check_c8c53797ea94_49 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文
第五十一条　节能主管部门和有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：
（一）违反规定进行固定资产投资项目节能审查的；
（二）对未依法进行节能审查或者未通过节能审查的政府投资项目予以批准建设的；
（三）不依法实施监督检查和行政处罚的；
（四）违反专项资金使用和管理规定的；
（五）对能源利用违法行为的举报、投诉不依法处理的；
6.  其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「节能主管部门和有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：」
-/
def check_c8c53797ea94_51 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c8c53797ea94_51 (x1 x2 x3 x4 x5 : Bool) :
    check_c8c53797ea94_51 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c8c53797ea94_51, and_assoc]
example : (check_c8c53797ea94_51 false false false false false, check_c8c53797ea94_51 false false false false true, check_c8c53797ea94_51 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第七条　已注册登记的机动车所有权发生转移的，机动车买受人应当于机动车交付之日起三十日内到公安机关交通管理部门办理转移登记。
日数余量 · 「三十日内」
-/
def check_8466f6c8c5a3_7 := remaining .day 30
theorem rule_8466f6c8c5a3_7 (used : Nat) :
    (∃ r : Int, check_8466f6c8c5a3_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8466f6c8c5a3_7 .day 29, check_8466f6c8c5a3_7 .day 30, check_8466f6c8c5a3_7 .day 31, check_8466f6c8c5a3_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第二十五条　公安机关交通管理部门发现机动车驾驶人取得驾驶证不符合国家规定的条件，应当予以调查或者对其道路驾驶技能进行测试。经调查或者测试证明其不符合国家规定条件的，公安机关交通管理部门应当收缴其机动车驾驶证，并转递原发证机关予以撤销。测试不得收取任何费用。
本省国家机关、企事业单位、其他组织及个人招用持有外省驾驶证的驾驶人从事机动车驾驶工作的，应当在招用之日起五日内报所在地公安机关交通管理部门备案。
日数余量 · 「五日内」
-/
def check_8466f6c8c5a3_25 := remaining .day 5
theorem rule_8466f6c8c5a3_25 (used : Nat) :
    (∃ r : Int, check_8466f6c8c5a3_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8466f6c8c5a3_25 .day 4, check_8466f6c8c5a3_25 .day 5, check_8466f6c8c5a3_25 .day 6, check_8466f6c8c5a3_25 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第四十九条　机动车所有人、管理人或者驾驶人不得有下列行为：
（一）将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者暂扣等不具备驾驶机动车资格的人驾驶；
（二）赤脚、穿拖鞋或者穿高跟鞋驾驶机动车；
（三）驾驶机动车时以手持方式使用电话；
（四）驾驶二轮摩托车、轻便摩托车时互相追逐，攀扶其他车辆，曲折竞驶，驾驶人身前载人；
（五）驾驶牵引车所牵引挂车的总质量超过牵引车的准牵引总质量。
禁止行为 · 「机动车所有人、管理人或者驾驶人不得有下列行为：」
-/
def check_8466f6c8c5a3_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8466f6c8c5a3_49 (x1 x2 x3 x4 x5 : Bool) :
    check_8466f6c8c5a3_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8466f6c8c5a3_49, and_assoc]
example : (check_8466f6c8c5a3_49 false false false false false, check_8466f6c8c5a3_49 false false false false true, check_8466f6c8c5a3_49 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第五十七条　公安机关交通管理部门在调查取证完毕后，应当在十日内明确当事人的事故责任，制作交通事故认定书。
交通事故当事人的事故责任分为全部责任、主要责任、同等责任、次要责任、无责任：
（一）一方当事人有过错，其他当事人无过错的，有过错的一方为全部责任，无过错方为无责任；
（二）两方以上的当事人均有过错的，按照作用及过错的大小分担责任；
（三）属于交通意外事故的，各方均为无责任；
（四）发生交通事故后逃逸的，逃逸的当事人承担全部责任，但有证据证明对方当事人有过错的，可以减轻责任；
（五）发生交通事故的车辆驾驶人不按照公安机关交通管理部门的要求，拒绝或者躲避酒精、国家管制的精神药品、麻醉药品检测，有其他相关证据证明的，可以认定驾驶人饮酒、服用国家管制的精神药品或者麻醉药品后驾驶机动车，承担与此相应的责任；
（六）故意破坏、伪造现场、毁灭证据的，承担全部责任。
日数余量 · 「十日内」
-/
def check_8466f6c8c5a3_57 := remaining .day 10
theorem rule_8466f6c8c5a3_57 (used : Nat) :
    (∃ r : Int, check_8466f6c8c5a3_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8466f6c8c5a3_57 .day 9, check_8466f6c8c5a3_57 .day 10, check_8466f6c8c5a3_57 .day 11, check_8466f6c8c5a3_57 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第七十八条　机动车驾驶人在高速公路上驾驶机动车有下列行为之一的，处二百元罚款：
（一）发生故障或者交通事故后，不按规定使用危险报警闪光灯、设置警告标志或者不按规定拖曳故障车、事故车的；
（二）从匝道进入或者驶离高速公路时不按规定使用转向灯或者从匝道进入时妨碍已在高速公路内机动车正常行驶的；
（三）非紧急情况下在应急车道上行驶或者停车的；
（四）骑、轧车行道分界线或者在路肩上行驶的；
（五）在匝道、加速车道或者减速车道上超车的；
（六）驾驶设计最高时速低于七十公里的机动车驶入的；
（七）正常情况下低于规定最低时速行驶的；
（八）低能见度气象条件下不按规定行驶的；
（九）倒车、穿越中央分隔带掉头或者在车道内停车的；
（十）试车或者学习驾驶机动车的；
（十一）违反本办法第四十八条规定的。
任一情形 · 「机动车驾驶人在高速公路上驾驶机动车有下列行为之一的，处二百元罚款：」
-/
def check_8466f6c8c5a3_78 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_8466f6c8c5a3_78 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_8466f6c8c5a3_78 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_8466f6c8c5a3_78, and_assoc]
example : (check_8466f6c8c5a3_78 false false false false false false false false false false false, check_8466f6c8c5a3_78 false false false false false false false false false false true, check_8466f6c8c5a3_78 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第八十五条　机动车维修单位违反本办法第十八条第二款规定的，由交通、农业（农业机械）管理部门责令限期改正，并处一千元以上一万元以下罚款。
报废机动车回收单位违反本办法第十九条第二款、第三款规定的，由公安机关交通管理部门责令限期改正，并处一千元以上一万元以下罚款。
违反本办法第二十五条第二款规定的，由公安机关交通管理部门责令限期改正，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8466f6c8c5a3_85 := inBand 50000 500000
theorem rule_8466f6c8c5a3_85 (fen : Nat) :
    check_8466f6c8c5a3_85 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8466f6c8c5a3_85 49999, check_8466f6c8c5a3_85 50000, check_8466f6c8c5a3_85 500000, check_8466f6c8c5a3_85 500001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第八十六条　违反本办法第三十二条第三款规定，擅自在城市道路两侧设置平面交叉口、通道、出入口的，由城市道路行政管理部门责令限期改正，并处一千元以上一万元以下罚款。
违反本办法第三十四条第二款、第三款规定的，由规划行政管理部门责令限期改正，对擅自停用停车场（库）或者改变其用途的，并可处五千元以上五万元以下罚款。
违反本办法第三十五条第一款规定，擅自设置、占用、撤除道路停车泊位或者违反本办法第三十六条第三款规定的，由公安机关交通管理部门责令限期改正，并可处五百元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8466f6c8c5a3_86 := inBand 100000 1000000
theorem rule_8466f6c8c5a3_86 (fen : Nat) :
    check_8466f6c8c5a3_86 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8466f6c8c5a3_86 99999, check_8466f6c8c5a3_86 100000, check_8466f6c8c5a3_86 1000000, check_8466f6c8c5a3_86 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第二十三条　审计机关对政府投资项目进行审计时，可以对直接有关的代建、勘察、设计、施工、监理、工程咨询、供货等单位取得建设项目资金的真实性、合法性开展调查。对有关单位已取得的不符合真实性、合法性要求的建设项目资金，建设单位应当依法予以追回。
政府投资项目列入审计项目计划的，建设单位可以在招标文件中载明并与承接项目的单位在合同中约定将审计结果作为工程结算最终核减或者核增的依据；约定将审计结果作为工程结算最终核减或者核增的依据的，建设单位应当按照合同约定的付款期限、方式及时支付工程价款，不得以审计结果未出具为由拒绝或者迟延支付应当支付的工程价款。
建设单位应当在工程交工验收或者竣工验收后三十日内向审计机关提请工程结算或者竣工决算审计。审计机关应当自收到完整的送审材料之日起九十日内向建设单位和承接项目的单位出具审计报告；因特殊情况需要延长审计期限的，应当经审计机关负责人批准。
日数余量 · 「三十日内」
-/
def check_0c47ceb99515_23 := remaining .day 30
theorem rule_0c47ceb99515_23 (used : Nat) :
    (∃ r : Int, check_0c47ceb99515_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c47ceb99515_23 .day 29, check_0c47ceb99515_23 .day 30, check_0c47ceb99515_23 .day 31, check_0c47ceb99515_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第三十一条　被审计单位承担落实审计整改的主体责任，被审计单位主要负责人是落实审计整改的第一责任人。
被审计单位应当建立健全审计整改责任制，及时组织研究审计发现的问题和提出的审计建议，并落实整改，对整改结果的真实性、完整性、合规性负责。
被审计单位应当自收到审计报告、审计决定等审计文书之日起六十日内，将审计整改情况、审计建议采纳情况和审计决定执行情况书面报告审计机关，同时报告本级人民政府或者有关主管机关、单位，并按照规定向社会公布审计整改情况。
日数余量 · 「自收到审计报告、审计决定等审计文书之日起六十日内」
-/
def check_0c47ceb99515_31 := remaining .day 60
theorem rule_0c47ceb99515_31 (used : Nat) :
    (∃ r : Int, check_0c47ceb99515_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0c47ceb99515_31 .day 59, check_0c47ceb99515_31 .day 60, check_0c47ceb99515_31 .day 61, check_0c47ceb99515_31 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第五十五条　审计机关和审计人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）不按照规定职责、权限、程序进行审计的；
（二）泄露或者非法提供审计工作中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息的；
（三）违反规定行使处理、处罚权的；
（四）收受、索取贿赂的；
（五）有其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「审计机关和审计人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_0c47ceb99515_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0c47ceb99515_55 (x1 x2 x3 x4 x5 : Bool) :
    check_0c47ceb99515_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0c47ceb99515_55, and_assoc]
example : (check_0c47ceb99515_55 false false false false false, check_0c47ceb99515_55 false false false false true, check_0c47ceb99515_55 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第五十七条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_0c47ceb99515_57 := reached 20230901
theorem rule_0c47ceb99515_57 (d : Nat) (h : check_0c47ceb99515_57 d) (later : Nat) (le : d ≤ later) :
    check_0c47ceb99515_57 later := reached_later h le
example : ¬ check_0c47ceb99515_57 20230831 ∧ check_0c47ceb99515_57 20230901 := by
  unfold check_0c47ceb99515_57 reached
  decide

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文
第三十三条　学校有下列情形之一的，教育行政部门应当责令改正：
（一）未设立家长学校，或者家长学校未按照要求开展家庭教育指导工作；
（二）违反有关规定收取家庭教育指导费用；
（三）其他不履行或者不当履行家庭教育指导工作职责的行为。
任一情形 · 「学校有下列情形之一的，教育行政部门应当责令改正：」
-/
def check_454992841977_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_454992841977_33 (x1 x2 x3 : Bool) :
    check_454992841977_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_454992841977_33, and_assoc]
example : (check_454992841977_33 false false false, check_454992841977_33 false false true, check_454992841977_33 true false false) =
    (false, true, true) := by decide

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文
第三十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_454992841977_35 := reached 20200101
theorem rule_454992841977_35 (d : Nat) (h : check_454992841977_35 d) (later : Nat) (le : d ≤ later) :
    check_454992841977_35 later := reached_later h le
example : ¬ check_454992841977_35 20191231 ∧ check_454992841977_35 20200101 := by
  unfold check_454992841977_35 reached
  decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第八条　家政服务机构应当自从事家政服务经营活动之日起十日内，将单位名称、住所或者主要经营场所、法定代表人或者主要负责人、联系方式、统一社会信用代码等信息录入“浙里家政”并动态更新，保证信息的真实、准确。
对拟指派或者居间介绍但尚未取得家政服务人员码的人员，家政服务机构应当将其姓名、身份证号码、性别、户籍地址、健康证明、技能等级状况、从业经历等信息，录入“浙里家政”并动态更新，保证信息的真实、准确。家政服务机构应当对其指派的家政服务人员发放附有家政服务人员码的服务工号牌。
家政服务人员本人也可以将其姓名、身份证号码、性别、户籍地址、健康证明、技能等级状况、从业经历等信息直接录入“浙里家政”并动态更新，保证信息的真实、准确。
日数余量 · 「自从事家政服务经营活动之日起十日内」
-/
def check_78ffd45f68da_8 := remaining .day 10
theorem rule_78ffd45f68da_8 (used : Nat) :
    (∃ r : Int, check_78ffd45f68da_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_78ffd45f68da_8 .day 9, check_78ffd45f68da_8 .day 10, check_78ffd45f68da_8 .day 11, check_78ffd45f68da_8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第二十三条　家政服务机构不得有下列行为：
（一）指派或者居间介绍未取得家政服务人员码的人员从事家政服务；
（二）指派或者居间介绍未按照规定参加相应类别体检或者体检不合格的家政服务人员从事家政服务；
（三）隐瞒家政服务用户、家政服务人员应当知晓的重要事实或者提供虚假情况；
（四）泄露或者向他人非法提供家政服务用户、家政服务人员的隐私和个人信息；
（五）其他违反法律、法规的行为。
禁止行为 · 「家政服务机构不得有下列行为：」
-/
def check_78ffd45f68da_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_78ffd45f68da_23 (x1 x2 x3 x4 x5 : Bool) :
    check_78ffd45f68da_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_78ffd45f68da_23, and_assoc]
example : (check_78ffd45f68da_23 false false false false false, check_78ffd45f68da_23 false false false false true, check_78ffd45f68da_23 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第二十五条　家政服务人员不得有下列行为：
（一）谩骂、恐吓、侮辱、诽谤、虐待、殴打家政服务对象；
（二）盗窃、侵占、骗取、擅自处置或者故意损毁家政服务用户、家政服务对象的财物；
（三）隐瞒与其所提供家政服务有重大影响的背景情况和健康状况；
（四）向家政服务用户重复收费、编造服务项目收费、虚构家用设施物品故障或者谎报用工用料；
（五）泄露或者向他人非法提供家政服务用户、家政服务对象的隐私和个人信息；
（六）其他违反法律、法规或者违背公序良俗、职业道德的行为。
禁止行为 · 「家政服务人员不得有下列行为：」
-/
def check_78ffd45f68da_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_78ffd45f68da_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_78ffd45f68da_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_78ffd45f68da_25, and_assoc]
example : (check_78ffd45f68da_25 false false false false false false, check_78ffd45f68da_25 false false false false false true, check_78ffd45f68da_25 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第二十六条　家政服务用户不得有下列行为：
（一）谩骂、侮辱、诽谤、诬陷、虐待、殴打家政服务人员；
（二）强迫家政服务人员提供约定以外的或者可能对家政服务人员人身、财产安全造成损害的服务；
（三）泄露或者向他人非法提供家政服务人员的隐私和个人信息；
（四）其他违反法律、法规或者违背公序良俗的行为。
禁止行为 · 「家政服务用户不得有下列行为：」
-/
def check_78ffd45f68da_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_78ffd45f68da_26 (x1 x2 x3 x4 : Bool) :
    check_78ffd45f68da_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_78ffd45f68da_26, and_assoc]
example : (check_78ffd45f68da_26 false false false false, check_78ffd45f68da_26 false false false true, check_78ffd45f68da_26 true false false false) =
    (false, true, true) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第三十九条　家政服务机构违反本条例第八条第一款规定，未按照规定在“浙里家政”录入信息的，由商务主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_78ffd45f68da_39 := inBand 200000 1000000
theorem rule_78ffd45f68da_39 (fen : Nat) :
    check_78ffd45f68da_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_78ffd45f68da_39 199999, check_78ffd45f68da_39 200000, check_78ffd45f68da_39 1000000, check_78ffd45f68da_39 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第四十条　家政服务机构违反本条例第二十二条第二款和第二十四条规定，对家政服务用户提出的退还服务费、居间介绍费等相关费用的要求，故意拖延或者无理拒绝的，由市场监督管理部门责令改正，可以给予警告或者处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_78ffd45f68da_40 := inBand 200000 2000000
theorem rule_78ffd45f68da_40 (fen : Nat) :
    check_78ffd45f68da_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_78ffd45f68da_40 199999, check_78ffd45f68da_40 200000, check_78ffd45f68da_40 2000000, check_78ffd45f68da_40 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第四十一条　家政服务机构违反本条例第二十三条第一项、第二项规定，指派或者居间介绍未取得家政服务人员码、未按照规定参加相应类别体检或者体检不合格的人员从事家政服务的，由商务主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
家政服务机构违反本条例第二十三条第三项规定，隐瞒家政服务用户、家政服务人员应当知晓的重要事实或者提供虚假情况的，由商务主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_78ffd45f68da_41 := inBand 200000 1000000
theorem rule_78ffd45f68da_41 (fen : Nat) :
    check_78ffd45f68da_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_78ffd45f68da_41 199999, check_78ffd45f68da_41 200000, check_78ffd45f68da_41 1000000, check_78ffd45f68da_41 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第四十二条　家政服务机构指派的家政服务人员违反本条例第二十五条第四项规定，向家政服务用户重复收费、编造服务项目收费、虚构家用设施物品故障或者谎报用工用料的，由市场监督管理部门责令改正；拒不改正的，对家政服务机构处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_78ffd45f68da_42 := inBand 200000 1000000
theorem rule_78ffd45f68da_42 (fen : Nat) :
    check_78ffd45f68da_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_78ffd45f68da_42 199999, check_78ffd45f68da_42 200000, check_78ffd45f68da_42 1000000, check_78ffd45f68da_42 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第四十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_78ffd45f68da_43 := reached 20240701
theorem rule_78ffd45f68da_43 (d : Nat) (h : check_78ffd45f68da_43 d) (later : Nat) (le : d ≤ later) :
    check_78ffd45f68da_43 later := reached_later h le
example : ¬ check_78ffd45f68da_43 20240630 ∧ check_78ffd45f68da_43 20240701 := by
  unfold check_78ffd45f68da_43 reached
  decide

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文
第七十一条　广播、电视、报纸、网站等媒体违反本条例第三十二条第二款规定，为无法提供相关材料的用人单位、机构发布招聘信息，或者发布的招聘信息含有歧视等违法内容的，由人力资源社会保障部门责令改正；拒不改正的，处一万元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_14fe127ce9b8_71 := inBand 1000000 2000000
theorem rule_14fe127ce9b8_71 (fen : Nat) :
    check_14fe127ce9b8_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_14fe127ce9b8_71 999999, check_14fe127ce9b8_71 1000000, check_14fe127ce9b8_71 2000000, check_14fe127ce9b8_71 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文
第七十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_14fe127ce9b8_74 := reached 20240701
theorem rule_14fe127ce9b8_74 (d : Nat) (h : check_14fe127ce9b8_74 d) (later : Nat) (le : d ≤ later) :
    check_14fe127ce9b8_74 later := reached_later h le
example : ¬ check_14fe127ce9b8_74 20240630 ∧ check_14fe127ce9b8_74 20240701 := by
  unfold check_14fe127ce9b8_74 reached
  decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第十七条　工会劳动法律监督委员会接到劳动者关于用人单位违反劳动法律法规、侵害劳动者合法权益行为的投诉，应当及时受理。
劳动者投诉事项不属于工会劳动法律监督范围或者已经由行政机关、仲裁机构或者人民法院受理、立案的，工会劳动法律监督委员会不予受理，并于五个工作日内书面告知劳动者。
工会在日常工作中发现用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的，应当予以登记，并按照有关规定及时处理。
工作日数余量 · 「五个工作日内」
-/
def check_27b8b8410cb3_17 := remaining .workday 5
theorem rule_27b8b8410cb3_17 (used : Nat) :
    (∃ r : Int, check_27b8b8410cb3_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_27b8b8410cb3_17 .workday 4, check_27b8b8410cb3_17 .workday 5, check_27b8b8410cb3_17 .workday 6, check_27b8b8410cb3_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第二十三条　有下列情形之一的，地方总工会可以向同级人民政府人力资源和社会保障等有关部门发出工会劳动法律监督建议书，并移交相关材料：
（一）用人单位拒绝接收工会劳动法律监督意见书的；
（二）用人单位接到工会劳动法律监督意见书后未在规定期限内答复的；
（三）用人单位接到工会劳动法律监督意见书后无正当理由不改正的。
任一情形 · 「有下列情形之一的，地方总工会可以向同级人民政府人力资源和社会保障等有关部门发出工会劳动法律监督建议书，并移交相关材料：」
-/
def check_27b8b8410cb3_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_27b8b8410cb3_23 (x1 x2 x3 : Bool) :
    check_27b8b8410cb3_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_27b8b8410cb3_23, and_assoc]
example : (check_27b8b8410cb3_23 false false false, check_27b8b8410cb3_23 false false true, check_27b8b8410cb3_23 true false false) =
    (false, true, true) := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第二十七条　违反本条例第二十条第三款规定，用人单位拒绝提供或者提供虚假资料，以及隐匿、毁灭资料的，由人力资源和社会保障等部门按照职责责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_27b8b8410cb3_27 := inBand 200000 2000000
theorem rule_27b8b8410cb3_27 (fen : Nat) :
    check_27b8b8410cb3_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_27b8b8410cb3_27 199999, check_27b8b8410cb3_27 200000, check_27b8b8410cb3_27 2000000, check_27b8b8410cb3_27 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文
第十一条　用人单位参加工伤保险，应当按照规范要求及时向市、县社会保险经办机构报送本单位参保职工名册、参保职工增减表；参保职工符合条件的，其工伤保险自社会保险经办机构收到参保职工名册或者参保职工增减表次日起生效。
市、县社会保险经办机构不得限定用人单位报送参保职工名册、参保职工增减表的具体时间，不得增设用人单位报送参保职工名册、参保职工增减表的条件。
用人单位应当自参保缴费后三十日内或者参保缴费情况变更后十五日内，将参加工伤保险的人员名单、参保时间、缴费等有关情况在本单位内公示。
日数余量 · 「三十日内」
-/
def check_01e6c2befb13_11 := remaining .day 30
theorem rule_01e6c2befb13_11 (used : Nat) :
    (∃ r : Int, check_01e6c2befb13_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01e6c2befb13_11 .day 29, check_01e6c2befb13_11 .day 30, check_01e6c2befb13_11 .day 31, check_01e6c2befb13_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文
第二十二条　工伤职工有下列情形之一的，工伤保险关系终止，劳动能力鉴定委员会不再受理复查鉴定申请：
（一）一级至四级工伤职工，按照规定已经一次性领取工伤保险长期待遇的；
（二）五级至十级工伤职工，依法与用人单位解除或者终止劳动关系，且按照规定已经享受工伤保险待遇的；
（三）未构成伤残等级，依法与用人单位解除或者终止劳动关系的。
任一情形 · 「工伤职工有下列情形之一的，工伤保险关系终止，劳动能力鉴定委员会不再受理复查鉴定申请：」
-/
def check_01e6c2befb13_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_01e6c2befb13_22 (x1 x2 x3 : Bool) :
    check_01e6c2befb13_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_01e6c2befb13_22, and_assoc]
example : (check_01e6c2befb13_22 false false false, check_01e6c2befb13_22 false false true, check_01e6c2befb13_22 true false false) =
    (false, true, true) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第七条　广告中不得使用"国家级""最高级""最佳"以及其他词义相同的用语直接或者间接地介绍所推销的商品或者服务。
广告有下列情形之一的，不认定为违反前款规定：
（一）使用"最早""首家"以及其他表示时空顺序的用语；
（二）使用"本公司最新产品""本产品顶配款式"以及其他表示自我比较的用语；
（三）使用"消费者满意第一""顾客至上""力求最好"以及其他表示经营理念和目标诉求的用语；
（四）使用的按照法律、法规和国家有关规定评定的奖项、称号或者按照国家标准、行业标准认定的商品或者服务分级用语中，含有"国家级""最高级""最佳"以及其他词义相同的用语。
任一情形 · 「广告有下列情形之一的，不认定为违反前款规定：」
-/
def check_f88a3c505d39_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f88a3c505d39_7 (x1 x2 x3 x4 : Bool) :
    check_f88a3c505d39_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f88a3c505d39_7, and_assoc]
example : (check_f88a3c505d39_7 false false false false, check_f88a3c505d39_7 false false false true, check_f88a3c505d39_7 true false false false) =
    (false, true, true) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第二十三条　任何单位或者个人不得以公益广告名义变相发布商业广告。
商品经营者或者服务提供者出资设计、制作、发布或者冠名的公益广告，有下列情形之一的，应当认定为以公益广告名义变相发布商业广告：
（一）标注商品或者服务的名称以及其他与宣传、推销商品或者服务有关的内容，包括商品经营者或者服务提供者的地址、网址、电话号码等联系方式；
（二）平面作品标注商品经营者或者服务提供者名称（字号）和商标标识的面积超过广告面积的五分之一；
（三）音频、视频作品显示商品经营者或者服务提供者名称（字号）和商标标识的时间超过五秒或者总时长的五分之一，使用标版形式标注商品经营者或者服务提供者名称（字号）和商标标识的时间超过三秒或者总时长的五分之一。
任一情形 · 「商品经营者或者服务提供者出资设计、制作、发布或者冠名的公益广告，有下列情形之一的，应当认定为以公益广告名义变相发布商业广告：」
-/
def check_f88a3c505d39_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f88a3c505d39_23 (x1 x2 x3 : Bool) :
    check_f88a3c505d39_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f88a3c505d39_23, and_assoc]
example : (check_f88a3c505d39_23 false false false, check_f88a3c505d39_23 false false true, check_f88a3c505d39_23 true false false) =
    (false, true, true) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第三十五条　有下列行为之一的，由市场监督管理部门责令改正，可以处五万元以下罚款：
（一）违反本条例第十四条第一款规定，广告经营者、广告发布者未核验广告主相应资质的；
（二）违反本条例第十六条规定，广告业务档案的保存期限少于两年的；
（三）违反本条例第二十一条第一款规定，互联网广告经营者、广告发布者在审核含有链接页面的广告内容时，未审核所链接的下一级页面中与前端广告相关内容的；
（四）违反本条例第二十一条第二款规定，下一级页面广告的广告主、广告发布者修改相关内容后未告知前端页面广告的广告经营者、广告发布者的；
（五）违反本条例第二十二条第一款规定，互联网信息服务提供者未标明广告发布者名称的。
任一情形 · 「有下列行为之一的，由市场监督管理部门责令改正，可以处五万元以下罚款：」
-/
def check_f88a3c505d39_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f88a3c505d39_35 (x1 x2 x3 x4 x5 : Bool) :
    check_f88a3c505d39_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f88a3c505d39_35, and_assoc]
example : (check_f88a3c505d39_35 false false false false false, check_f88a3c505d39_35 false false false false true, check_f88a3c505d39_35 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第三十六条　违反本条例第十九条规定，利用电视以开机画面、弹出页面等形式发布广告，未显著标明关闭标志或者设置关闭功能，确保一键立即关闭的，由市场监督管理部门责令改正，对广告发布者处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_f88a3c505d39_36 := inBand 500000 3000000
theorem rule_f88a3c505d39_36 (fen : Nat) :
    check_f88a3c505d39_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f88a3c505d39_36 499999, check_f88a3c505d39_36 500000, check_f88a3c505d39_36 3000000, check_f88a3c505d39_36 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第三十八条　违反本条例第二十二条第二款规定，互联网信息服务提供者明知或者应知通过其平台发布的广告存在违法行为，未采取措施予以制止的，由市场监督管理部门没收违法所得，违法所得五万元以上的，并处违法所得一倍以上三倍以下罚款，违法所得不足五万元的，并处一万元以上五万元以下罚款；情节严重的,由市场监督管理部门提请通信管理部门对经营性互联网信息服务提供者，责令停业整顿直至吊销经营许可证，对非经营性互联网信息服务提供者，责令暂时关闭网站直至关闭网站。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f88a3c505d39_38 := inBand 1000000 5000000
theorem rule_f88a3c505d39_38 (fen : Nat) :
    check_f88a3c505d39_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f88a3c505d39_38 999999, check_f88a3c505d39_38 1000000, check_f88a3c505d39_38 5000000, check_f88a3c505d39_38 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第四十条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_f88a3c505d39_40 := reached 20200901
theorem rule_f88a3c505d39_40 (d : Nat) (h : check_f88a3c505d39_40 d) (later : Nat) (le : d ≤ later) :
    check_f88a3c505d39_40 later := reached_later h le
example : ¬ check_f88a3c505d39_40 20200831 ∧ check_f88a3c505d39_40 20200901 := by
  unfold check_f88a3c505d39_40 reached
  decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第十条　广播电视台（站）是指制作、播放广播或者电视节目的机构。
设立广播电视台（站）应当具备下列条件：
（一）符合广播电视事业的建设发展规划；
（二）有符合国务院广播电视主管部门规定的广播电视专业人员；
（三）有符合国家标准和行业标准的广播电视技术设备；
（四）有稳定的广播电视事业经费；
（五）有固定的用于节目采编、制作及播出的工作场所；
（六）法律、法规规定的其他条件。
全部条件 · 「设立广播电视台（站）应当具备下列条件：」
-/
def check_572cf33c114c_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_572cf33c114c_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_572cf33c114c_10 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_572cf33c114c_10, and_assoc]
example : (check_572cf33c114c_10 true true true true true true, check_572cf33c114c_10 true true true true true false, check_572cf33c114c_10 false true true true true true) =
    (true, false, false) := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第四十条　违反本条例第二十五条第一款规定，新闻报道失实造成后果的，由县级以上人民政府广播电视主管部门责令其改正，消除影响，并可以对直接责任人员给予处分。
违反本条例第二十五条第二款规定的，由县级以上人民政府广播电视主管部门予以通报批评，没收违法所得，并可以对直接责任人员处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_572cf33c114c_40 := inBand 20000 200000
theorem rule_572cf33c114c_40 (fen : Nat) :
    check_572cf33c114c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_572cf33c114c_40 19999, check_572cf33c114c_40 20000, check_572cf33c114c_40 200000, check_572cf33c114c_40 200001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文
第三十六条　业主有下列行为之一的，由县级以上建设行政主管部门或者会同有关部门责令其限期改正，予以警告，没收其违法所得，并可处以一万元以上十万元以下的罚款：
（一）委托无证单位或者个人承接工程勘察设计业务的；
（二）擅自修改工程勘察、设计文件的。
业主有前款规定的第（一）项行为的，其委托行为无效，并依法承担民事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_9a4dde59e5ff_36 := inBand 1000000 10000000
theorem rule_9a4dde59e5ff_36 (fen : Nat) :
    check_9a4dde59e5ff_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a4dde59e5ff_36 999999, check_9a4dde59e5ff_36 1000000, check_9a4dde59e5ff_36 10000000, check_9a4dde59e5ff_36 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文
第三十七条　工程勘察设计单位有下列行为之一的，由县级以上建设行政主管部门或者会同有关部门责令其限期改正，予以警告，没收其违法所得，情节严重的，可按规定的权限吊销其资质证书，并可处以一万元以上十万元以下的罚款；对单位负责人及有关责任人员视情节轻重给予行政处分：
（一）转让、出租、出借资格证书、图签、印章或者为其他单位和个人编制的工程勘察、设计文件代盖图签、印章的；
（二）违反规定擅自修改设计文件的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_9a4dde59e5ff_37 := inBand 1000000 10000000
theorem rule_9a4dde59e5ff_37 (fen : Nat) :
    check_9a4dde59e5ff_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a4dde59e5ff_37 999999, check_9a4dde59e5ff_37 1000000, check_9a4dde59e5ff_37 10000000, check_9a4dde59e5ff_37 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第二十五条　违反本条例第七条规定的，由县级以上建设行政主管部门或者会同有关部门责令监理单位限期改正，处五万元以上十万元以下的罚款，降低资质等级或者吊销资质证书；有违法所得的，予以没收。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7de2d199d388_25 := inBand 5000000 10000000
theorem rule_7de2d199d388_25 (fen : Nat) :
    check_7de2d199d388_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7de2d199d388_25 4999999, check_7de2d199d388_25 5000000, check_7de2d199d388_25 10000000, check_7de2d199d388_25 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第二十八条　违反本条例第十一条第一款规定的，由县级以上建设行政主管部门或者会同有关部门责令停止建设，限期补办委托监理手续，处二十万元以上五十万元以下的罚款。
业主对必须委托监理的建设工程进行虚假委托的，按照前款规定予以处理。
建设行政主管部门违反本条例第十一条第二款规定发放施工许可证的，应当予以收回或者注销；对有关责任人员按照有关规定予以处理。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_7de2d199d388_28 := inBand 20000000 50000000
theorem rule_7de2d199d388_28 (fen : Nat) :
    check_7de2d199d388_28 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7de2d199d388_28 19999999, check_7de2d199d388_28 20000000, check_7de2d199d388_28 50000000, check_7de2d199d388_28 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第三十一条　监理单位指令错误，给被监理单位造成损失的，应当承担相应的赔偿责任。
监理单位与被监理单位串通，谋取非法利益，给业主造成损失的，应当与被监理单位承担连带赔偿责任。
监理单位与业主或者被监理单位串通，弄虚作假、降低工程质量的，由县级以上建设行政主管部门或者会同有关部门对监理单位责令限期改正，没收违法所得，处五十万元以上一百万元以下的罚款，并可由有关部门按照规定权限责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，承担连带赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_7de2d199d388_31 := inBand 50000000 100000000
theorem rule_7de2d199d388_31 (fen : Nat) :
    check_7de2d199d388_31 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_7de2d199d388_31 49999999, check_7de2d199d388_31 50000000, check_7de2d199d388_31 100000000, check_7de2d199d388_31 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文
第十一条　竣工的建设工程，业主应当组织勘察、设计、施工、监理等单位按照国家和省规定的工程竣工验收条件进行竣工验收。
未经竣工验收或验收不合格的工程，不得擅自使用。
业主应当在工程竣工验收合格之日起十五日内将工程竣工验收报告报建设行政主管部门或其他有关部门备案。工程竣工验收备案文件作为房屋产权登记或工程移交的依据之一。
日数余量 · 「十五日内」
-/
def check_8ef5f872e704_11 := remaining .day 15
theorem rule_8ef5f872e704_11 (used : Nat) :
    (∃ r : Int, check_8ef5f872e704_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8ef5f872e704_11 .day 14, check_8ef5f872e704_11 .day 15, check_8ef5f872e704_11 .day 16, check_8ef5f872e704_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第三十八条　应征公民拒绝、逃避征集的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其履行兵役义务，并可处一万元以上五万元以下的罚款；拒不改正的，在两年内不得录用为国家公务员、国有企业和事业单位职工，不得办理出国出境、升学手续；是机关、团体、企业事业单位及其他组织职工的，两年内不予晋级、晋职，并由所在单位或者主管部门给予相应处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_639556777e20_38 := inBand 1000000 5000000
theorem rule_639556777e20_38 (fen : Nat) :
    check_639556777e20_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_639556777e20_38 999999, check_639556777e20_38 1000000, check_639556777e20_38 5000000, check_639556777e20_38 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第三十九条　应征公民入伍后拒绝服兵役被部队退兵的，由县（市、区）人民政府处以一万元以上五万元以下的罚款，在两年内不得录用为国家公务员、国有企业和事业单位职工，不得办理出国出境、升学手续；原是机关、团体、企业事业单位及其他组织职工的，不予复工、复职；原是全日制高等学校学生的，不得恢复学籍。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_639556777e20_39 := inBand 1000000 5000000
theorem rule_639556777e20_39 (fen : Nat) :
    check_639556777e20_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_639556777e20_39 999999, check_639556777e20_39 1000000, check_639556777e20_39 5000000, check_639556777e20_39 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第四十条　公民有下列行为之一的，依照治安管理有关法律规定予以处罚：
（一）阻碍征兵工作人员依法执行公务的；
（二）用殴打、限制人身自由等方法阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
（三）其他扰乱征兵工作秩序行为的。
任一情形 · 「公民有下列行为之一的，依照治安管理有关法律规定予以处罚：」
-/
def check_639556777e20_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_639556777e20_40 (x1 x2 x3 : Bool) :
    check_639556777e20_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_639556777e20_40, and_assoc]
example : (check_639556777e20_40 false false false, check_639556777e20_40 false false true, check_639556777e20_40 true false false) =
    (false, true, true) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第四十一条　机关、团体、企业事业单位及其他组织有下列行为之一的，由县（市、区）人民政府责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员，可处以二千元以上一万元以下的罚款，并由主管部门或者所在单位给予相应处分：
（一）拒不接受征兵工作任务的；
（二）拒不配合有关部门对适龄公民进行兵役登记、政治审查和体格检查的；
（三）阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
（四）隐瞒真实情况、弄虚作假以及采用其他手段庇护应征公民拒绝、逃避征集的；
（五）拒绝或者不按规定落实有关义务兵优待安置政策的；
（六）违反本条例规定，为拒绝、逃避征集或者入伍后拒绝服兵役被部队退兵的应征公民办理录用、出国出境、升学、晋级、晋职、复工、复职、复学手续的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_639556777e20_41 := inBand 1000000 5000000
theorem rule_639556777e20_41 (fen : Nat) :
    check_639556777e20_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_639556777e20_41 999999, check_639556777e20_41 1000000, check_639556777e20_41 5000000, check_639556777e20_41 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第四十二条　征兵工作人员在征兵工作中有下列行为之一的，由所在单位或者主管部门依法给予行政处分：
（一）在体格检查、政治审查工作中弄虚作假或者要求他人弄虚作假的；
（二）违反规定擅自办理入伍手续的；
（三）收受贿赂的；
（四）其他违反兵役法律、法规和有关规定行为的。
任一情形 · 「征兵工作人员在征兵工作中有下列行为之一的，由所在单位或者主管部门依法给予行政处分：」
-/
def check_639556777e20_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_639556777e20_42 (x1 x2 x3 x4 : Bool) :
    check_639556777e20_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_639556777e20_42, and_assoc]
example : (check_639556777e20_42 false false false false, check_639556777e20_42 false false false true, check_639556777e20_42 true false false false) =
    (false, true, true) := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文
第三十七条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_9333a2f21fd9_37 := reached 20180901
theorem rule_9333a2f21fd9_37 (d : Nat) (h : check_9333a2f21fd9_37 d) (later : Nat) (le : d ≤ later) :
    check_9333a2f21fd9_37 later := reached_later h le
example : ¬ check_9333a2f21fd9_37 20180831 ∧ check_9333a2f21fd9_37 20180901 := by
  unfold check_9333a2f21fd9_37 reached
  decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第四十六条　违反本条例第十五条第一款第一项规定的，由邮政管理机构责令限期改正；逾期不改正的，对快递经营企业处二百元以上二千元以下罚款。
违反本条例第十五条第一款第二项规定的，由公安机关交通管理部门责令改正，对快件收派人员可以处二十元以上五十元以下罚款。
违反本条例第十五条第一款第三项、第四项规定的，由公安机关交通管理部门责令改正，对快件收派人员处五十元以上二百元以下罚款。
违反本条例第十五条第二款规定的，由公安机关交通管理部门按照违法驾驶机动车予以处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8621638f3179_46 := inBand 20000 200000
theorem rule_8621638f3179_46 (fen : Nat) :
    check_8621638f3179_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8621638f3179_46 19999, check_8621638f3179_46 20000, check_8621638f3179_46 200000, check_8621638f3179_46 200001) =
    (false, true, true, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第四十七条　快递经营企业违反本条例第三十一条第二款规定，未按快递运单上注明要求上门投递，或者未按收件人电话或者信息回复要求上门投递的，由邮政管理机构责令改正，可以处五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8621638f3179_47 := inBand 50000 200000
theorem rule_8621638f3179_47 (fen : Nat) :
    check_8621638f3179_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8621638f3179_47 49999, check_8621638f3179_47 50000, check_8621638f3179_47 200000, check_8621638f3179_47 200001) =
    (false, true, true, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第四十八条　快递经营企业违反本条例第三十七条第一款规定，未按规定时限处理投诉的，由邮政管理机构责令限期改正，可以处一千元以下罚款；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8621638f3179_48 := inBand 100000 1000000
theorem rule_8621638f3179_48 (fen : Nat) :
    check_8621638f3179_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8621638f3179_48 99999, check_8621638f3179_48 100000, check_8621638f3179_48 1000000, check_8621638f3179_48 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第四十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_8621638f3179_49 := reached 20220301
theorem rule_8621638f3179_49 (d : Nat) (h : check_8621638f3179_49 d) (later : Nat) (le : d ≤ later) :
    check_8621638f3179_49 later := reached_later h le
example : ¬ check_8621638f3179_49 20220228 ∧ check_8621638f3179_49 20220301 := by
  unfold check_8621638f3179_49 reached
  decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第十五条　房屋使用安全责任人应当按照下列规定委托房屋安全鉴定机构进行房屋安全鉴定：
（一）房屋明显倾斜、变形，或者房屋基础、梁、柱、楼板、承重墙、外墙等建筑主体或者承重结构发生明显结构裂缝、变形、腐蚀的，应当自发现之日起五日内委托房屋安全鉴定；
（二）教育用房、医疗卫生用房、文化场馆、体育场馆、养老服务用房、交通站场、商场等公共建筑实际使用年限达到设计使用年限三分之二的，应当在达到设计使用年限三分之二的当年委托房屋安全鉴定；
（三）房屋设计使用年限届满后需要继续使用的，应当在达到设计使用年限的当年委托房屋安全鉴定；其中第二项规定的公共建筑设计使用年限届满的，还应当每五年进行一次房屋安全鉴定；
（四）设计图纸未标明设计使用年限或者设计图纸灭失的房屋实际使用年限满三十年需要继续使用的，应当在达到三十年的当年委托房屋安全鉴定；
（五）利用未依法取得建筑工程施工许可证的农（居）民自建住宅房屋从事民宿、农家乐等生产经营或者养老服务、学前教育、村居文化等公益事业，或者出租未依法取得建筑工程施工许可证的农（居）民自建住宅房屋给他人居住的，应当在从事生产经营、公益事业或者出租前委托房屋安全鉴定。
前款第五项规定的农（居）民自建住宅房屋经房屋安全鉴定符合安全要求，再次用于生产经营、公益事业或者出租的，无需依照前款第五项规定委托房屋安全鉴定。
本条例实施前未依法取得建筑工程施工许可证的农（居）民自建住宅房屋已经用于本条第一款第五项规定的生产经营、公益事业或者出租，且该生产经营、公益事业活动或者出租行为延续到本条例实施后的，应当自本条例实施之日起六个月内委托房屋安全鉴定。
区分所有权的房屋依照本条第一款规定应当进行房屋安全鉴定的，应当由相关房屋的使用安全责任人共同委托鉴定；未共同委托鉴定的，部分房屋的使用安全责任人可以委托鉴定。房屋安全鉴定费用由房屋使用安全责任人按照管理规约的约定共同承担，没有约定或者约定不明的，按照房屋专有部分建筑面积分摊。
日数余量 · 「自发现之日起五日内」
-/
def check_3386188d33d6_15 := remaining .day 5
theorem rule_3386188d33d6_15 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3386188d33d6_15 .day 4, check_3386188d33d6_15 .day 5, check_3386188d33d6_15 .day 6, check_3386188d33d6_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第十九条　房屋安全鉴定机构应当自接受委托之日起十五日内出具房屋安全鉴定报告。情况紧急的，应当在五日内出具房屋安全鉴定报告；房屋结构复杂、鉴定难度较大，在规定期限内不能鉴定完毕的，应当在三十日内提出阶段性鉴定意见，并在六十日内出具房屋安全鉴定报告。当事人对鉴定时限另有约定的，从其约定。
房屋安全鉴定机构依法根据国家标准、行业标准和地方标准开展房屋安全鉴定。
房屋安全鉴定机构进行现场查勘、检测时，应当有两名以上鉴定人员参加，房屋所有权人和房屋使用人应当予以配合。
房屋安全鉴定机构对其出具的房屋安全鉴定报告的真实性和准确性负责。房屋安全鉴定报告应当由一级注册结构工程师签章；涉及地基基础的，应当同时由注册岩土工程师签章。
日数余量 · 「自接受委托之日起十五日内」
-/
def check_3386188d33d6_19 := remaining .day 15
theorem rule_3386188d33d6_19 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3386188d33d6_19 .day 14, check_3386188d33d6_19 .day 15, check_3386188d33d6_19 .day 16, check_3386188d33d6_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第二十条　房屋安全鉴定机构应当根据国家标准、行业标准和地方标准在房屋安全鉴定报告中确定房屋危险性等级。经鉴定为危险房屋的，房屋安全鉴定报告应当提出维修加固或者拆除的处理意见；有发生房屋安全事故现实危险的，应当提出立即停止使用的意见。
经鉴定为危险房屋的，房屋安全鉴定机构应当自出具房屋安全鉴定报告之日起三日内，将房屋安全鉴定报告送达委托人，并报住房城乡建设主管部门备案。房屋安全鉴定报告提出立即停止使用意见的，房屋安全鉴定机构应当立即告知委托人，并报告住房城乡建设主管部门。
委托人与房屋使用人不一致的，委托人应当将房屋安全鉴定报告的内容告知房屋使用人。
日数余量 · 「自出具房屋安全鉴定报告之日起三日内」
-/
def check_3386188d33d6_20 := remaining .day 3
theorem rule_3386188d33d6_20 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3386188d33d6_20 .day 2, check_3386188d33d6_20 .day 3, check_3386188d33d6_20 .day 4, check_3386188d33d6_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第二十一条　经鉴定为危险房屋的，住房城乡建设主管部门应当自收到房屋安全鉴定报告之日起三日内，向房屋使用安全责任人发出督促解危通知书，提出对危险房屋的处理意见和解危期限。督促解危通知书提出立即停止使用意见的，住房城乡建设主管部门应当立即提请本级人民政府按照本条例规定采取应急处置措施。
房屋使用安全责任人应当按照督促解危通知书提出的处理意见和解危期限，采取维修加固、拆除等解危措施。督促解危通知书提出立即停止使用意见的，房屋使用安全责任人应当及时撤离或者组织人员撤离。
住房城乡建设主管部门应当跟踪督促、指导、协调房屋使用安全责任人采取解危措施，其他有关部门和乡镇人民政府、街道办事处应当予以协助。
日数余量 · 「自收到房屋安全鉴定报告之日起三日内」
-/
def check_3386188d33d6_21 := remaining .day 3
theorem rule_3386188d33d6_21 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3386188d33d6_21 .day 2, check_3386188d33d6_21 .day 3, check_3386188d33d6_21 .day 4, check_3386188d33d6_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第二十二条　对危险房屋实施维修加固的，房屋使用安全责任人应当委托原设计单位或者具有相应资质等级的设计单位出具设计方案，并委托具有相应资质的施工单位施工。
维修加固施工完成后，房屋使用安全责任人应当委托出具维修加固设计方案的设计单位或者其他房屋安全鉴定机构进行复核鉴定，房屋安全鉴定机构应当自接受委托之日起十五日内出具复核鉴定报告，当事人对复核鉴定时限另有约定的，从其约定。经复核鉴定不再属于危险房屋的，房屋安全鉴定机构应当自出具复核鉴定报告之日起三日内，将复核鉴定报告送达委托人，并报住房城乡建设主管部门备案。
日数余量 · 「自接受委托之日起十五日内」
-/
def check_3386188d33d6_22 := remaining .day 15
theorem rule_3386188d33d6_22 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3386188d33d6_22 .day 14, check_3386188d33d6_22 .day 15, check_3386188d33d6_22 .day 16, check_3386188d33d6_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第三十条　县级以上人民政府教育、卫生健康、文化旅游、体育、民政、交通运输、民族宗教部门和乡镇人民政府、街道办事处发现房屋存在安全隐患的，应当督促房屋使用安全责任人委托房屋安全鉴定，并自发现之日起三日内书面告知住房城乡建设主管部门。
日数余量 · 「自发现之日起三日内」
-/
def check_3386188d33d6_30 := remaining .day 3
theorem rule_3386188d33d6_30 (used : Nat) :
    (∃ r : Int, check_3386188d33d6_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3386188d33d6_30 .day 2, check_3386188d33d6_30 .day 3, check_3386188d33d6_30 .day 4, check_3386188d33d6_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第三十七条　房屋使用安全责任人和房屋装修经营者违反本条例第十条规定进行房屋装修的，由县（市、区）住房城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3386188d33d6_37 := inBand 5000000 10000000
theorem rule_3386188d33d6_37 (fen : Nat) :
    check_3386188d33d6_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3386188d33d6_37 4999999, check_3386188d33d6_37 5000000, check_3386188d33d6_37 10000000, check_3386188d33d6_37 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第三十八条　违反本条例第十四条第二款规定，房屋使用安全责任人未按照规定对建筑幕墙进行安全性检测的，由县级以上人民政府住房城乡建设主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3386188d33d6_38 := inBand 1000000 5000000
theorem rule_3386188d33d6_38 (fen : Nat) :
    check_3386188d33d6_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3386188d33d6_38 999999, check_3386188d33d6_38 1000000, check_3386188d33d6_38 5000000, check_3386188d33d6_38 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第三十九条　违反本条例第十五条第一款至第三款规定，房屋使用安全责任人未委托房屋安全鉴定机构进行房屋安全鉴定的，由县级以上人民政府住房城乡建设主管部门责令限期委托房屋安全鉴定；逾期不委托的，处一千元以上一万元以下罚款，情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3386188d33d6_39 := inBand 100000 1000000
theorem rule_3386188d33d6_39 (fen : Nat) :
    check_3386188d33d6_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3386188d33d6_39 99999, check_3386188d33d6_39 100000, check_3386188d33d6_39 1000000, check_3386188d33d6_39 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第四十条　违反本条例第十七条规定，建设单位有下列行为之一的，由县级以上人民政府住房城乡建设主管部门责令停止施工，限期改正，处五万元以上十万元以下罚款；导致周边房屋成为危险房屋的，处十万元以上五十万元以下罚款：
（一）未按照规定进行房屋安全影响评估或者未根据评估结果制定相应的安全防护方案的；
（二）未按照规定进行周边房屋安全影响跟踪监测或者未根据监测结果采取安全防护措施的；
（三）未按照规定进行房屋安全鉴定的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3386188d33d6_40 := inBand 5000000 10000000
theorem rule_3386188d33d6_40 (fen : Nat) :
    check_3386188d33d6_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3386188d33d6_40 4999999, check_3386188d33d6_40 5000000, check_3386188d33d6_40 10000000, check_3386188d33d6_40 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第四十一条　不具备本条例第十八条规定条件从事房屋安全鉴定的，由县级以上人民政府住房城乡建设主管部门没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3386188d33d6_41 := inBand 5000000 10000000
theorem rule_3386188d33d6_41 (fen : Nat) :
    check_3386188d33d6_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3386188d33d6_41 4999999, check_3386188d33d6_41 5000000, check_3386188d33d6_41 10000000, check_3386188d33d6_41 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第四十二条　房屋安全鉴定机构未按照本条例第十九条第二款至第四款和第二十条第一款、第二款规定从事房屋安全鉴定活动的，由县级以上人民政府住房城乡建设主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上三十万元以下罚款。
房屋安全鉴定机构出具虚假鉴定报告的，由县级以上人民政府住房城乡建设主管部门责令改正，没收违法所得，并处十万元以上三十万元以下罚款；情节严重的，并处三十万元以上五十万元以下罚款。房屋安全鉴定机构和负有责任的鉴定人员自受处罚后三年内，不得从事房屋安全鉴定活动。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3386188d33d6_42 := inBand 5000000 10000000
theorem rule_3386188d33d6_42 (fen : Nat) :
    check_3386188d33d6_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3386188d33d6_42 4999999, check_3386188d33d6_42 5000000, check_3386188d33d6_42 10000000, check_3386188d33d6_42 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第四十三条　违反本条例第二十一条第二款规定，房屋使用安全责任人未及时采取维修加固、拆除等解危措施的，由县级以上人民政府住房城乡建设主管部门责令限期采取解危措施；逾期不采取解危措施的，处五千元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3386188d33d6_43 := inBand 500000 5000000
theorem rule_3386188d33d6_43 (fen : Nat) :
    check_3386188d33d6_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3386188d33d6_43 499999, check_3386188d33d6_43 500000, check_3386188d33d6_43 5000000, check_3386188d33d6_43 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第四十四条　违反本条例第三十三条第一款规定，出租危险房屋或者将危险房屋用于生产经营、公益事业活动的，由县级以上人民政府住房城乡建设主管部门责令停产停业整顿，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3386188d33d6_44 := inBand 5000000 10000000
theorem rule_3386188d33d6_44 (fen : Nat) :
    check_3386188d33d6_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3386188d33d6_44 4999999, check_3386188d33d6_44 5000000, check_3386188d33d6_44 10000000, check_3386188d33d6_44 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文
第十四条　在技术交易活动中，禁止下列行为：
（一）非法垄断技术和妨碍技术进步的；
（二）侵犯他人知识产权以及其他技术权益的；
（三）冒充专利技术的；
（四）作虚假广告宣传的；
（五）以欺诈、胁迫、贿赂等不正当手段签订技术合同的；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_ab5d506e1e08_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ab5d506e1e08_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ab5d506e1e08_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ab5d506e1e08_14, and_assoc]
example : (check_ab5d506e1e08_14 false false false false false false, check_ab5d506e1e08_14 false false false false false true, check_ab5d506e1e08_14 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文
第十六条　技术合同生效后，申请认定登记的技术交易当事人应当持中文书面合同和有关附件，向技术合同认定登记机构申请认定登记。技术合同认定登记机构应当在受理认定登记申请之日起十日内作出认定登记决定，并发给认定登记证明。
日数余量 · 「十日内」
-/
def check_ab5d506e1e08_16 := remaining .day 10
theorem rule_ab5d506e1e08_16 (used : Nat) :
    (∃ r : Int, check_ab5d506e1e08_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ab5d506e1e08_16 .day 9, check_ab5d506e1e08_16 .day 10, check_ab5d506e1e08_16 .day 11, check_ab5d506e1e08_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文
第二十六条　技术合同认定登记机构有下列行为之一的，科技主管部门应当予以警告，责令其限期改正，并可处以五千元以上二万元以下的罚款；情节严重的，取消其认定登记职能并予以公告：
（一）违反规定开展技术合同认定登记工作的；
（二）擅自提高收费标准的；
（三）其他违反技术合同认定登记的行为。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ab5d506e1e08_26 := inBand 500000 2000000
theorem rule_ab5d506e1e08_26 (fen : Nat) :
    check_ab5d506e1e08_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ab5d506e1e08_26 499999, check_ab5d506e1e08_26 500000, check_ab5d506e1e08_26 2000000, check_ab5d506e1e08_26 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文
第二十三条　本规定自2022年10月1日起施行。
施行日 · 「本规定自2022年10月1日起施行。」
-/
def check_5b730631ccdc_23 := reached 20221001
theorem rule_5b730631ccdc_23 (d : Nat) (h : check_5b730631ccdc_23 d) (later : Nat) (le : d ≤ later) :
    check_5b730631ccdc_23 later := reached_later h le
example : ¬ check_5b730631ccdc_23 20220930 ∧ check_5b730631ccdc_23 20221001 := by
  unfold check_5b730631ccdc_23 reached
  decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第二十九条　执收单位发现政府非税收入票据遗失、被盗、灭失的，应当在五个工作日内书面报告发放政府非税收入票据的财政部门，经财政部门审查确认后在当地主要媒体上公告声明作废。
工作日数余量 · 「五个工作日内」
-/
def check_bfbeabfd8dc9_29 := remaining .workday 5
theorem rule_bfbeabfd8dc9_29 (used : Nat) :
    (∃ r : Int, check_bfbeabfd8dc9_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bfbeabfd8dc9_29 .workday 4, check_bfbeabfd8dc9_29 .workday 5, check_bfbeabfd8dc9_29 .workday 6, check_bfbeabfd8dc9_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第三十一条　任何单位和个人不得有下列行为：
（一）伪造、变造或者擅自销毁政府非税收入票据；
（二）伪造或者使用伪造的政府非税收入票据监（印）制章；
（三）转借、代开、串用、买卖政府非税收入票据；
（四）使用非法票据。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_bfbeabfd8dc9_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bfbeabfd8dc9_31 (x1 x2 x3 x4 : Bool) :
    check_bfbeabfd8dc9_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bfbeabfd8dc9_31, and_assoc]
example : (check_bfbeabfd8dc9_31 false false false false, check_bfbeabfd8dc9_31 false false false true, check_bfbeabfd8dc9_31 true false false false) =
    (false, true, true) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第三十五条　任何单位和个人有权举报、投诉政府非税收入执收、使用和监督管理中的违法行为。
财政、价格、审计等部门和人民银行以及有关单位应当按照各自职责，受理和调查有关举报、投诉，并及时予以答复、处理；认为举报、投诉的事项不属于本部门、本单位管辖的，应当在五个工作日内移送有权处理的部门、单位办理。有关部门、单位及其工作人员应当为举报人保密。
工作日数余量 · 「五个工作日内」
-/
def check_bfbeabfd8dc9_35 := remaining .workday 5
theorem rule_bfbeabfd8dc9_35 (used : Nat) :
    (∃ r : Int, check_bfbeabfd8dc9_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bfbeabfd8dc9_35 .workday 4, check_bfbeabfd8dc9_35 .workday 5, check_bfbeabfd8dc9_35 .workday 6, check_bfbeabfd8dc9_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第三十九条　印制企业有下列违反政府非税收入票据管理规定行为之一的，由县级以上人民政府财政部门或者法律、法规规定的其他部门收缴并销毁非法印制的票据，没收违法所得和作案工具，对单位处五千元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处三千元以上五万元以下罚款：
（一）违反规定印制政府非税收入票据的；
（二）违反规定向财政部门以外的单位或者个人提供政府非税收入票据的；
（三）伪造、变造或者擅自销毁政府非税收入票据的；
（四）伪造或者使用伪造的政府非税收入票据监（印）制章的；
（五）违反政府非税收入票据管理规定的其他行为。
印制企业以外的单位和个人有下列行为之一的，按照前款规定处罚：
（一）伪造、变造或者擅自销毁政府非税收入票据的；
（二）转借、代开、串用、买卖政府非税收入票据的；
（三）使用非法票据的。
罚款区间 · 「五千元以上十万元以下罚款」
-/
def check_bfbeabfd8dc9_39 := inBand 500000 10000000
theorem rule_bfbeabfd8dc9_39 (fen : Nat) :
    check_bfbeabfd8dc9_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_bfbeabfd8dc9_39 499999, check_bfbeabfd8dc9_39 500000, check_bfbeabfd8dc9_39 10000000, check_bfbeabfd8dc9_39 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文
第二十三条　教育督导机构应当在综合督导或者专项督导结束后三十日内向本级人民政府提交督导报告，并报上一级教育督导机构备案。
日数余量 · 「三十日内」
-/
def check_2c00c8acf75e_23 := remaining .day 30
theorem rule_2c00c8acf75e_23 (used : Nat) :
    (∃ r : Int, check_2c00c8acf75e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2c00c8acf75e_23 .day 29, check_2c00c8acf75e_23 .day 30, check_2c00c8acf75e_23 .day 31, check_2c00c8acf75e_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文
第三十条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_2c00c8acf75e_30 := reached 20190901
theorem rule_2c00c8acf75e_30 (d : Nat) (h : check_2c00c8acf75e_30 d) (later : Nat) (le : d ≤ later) :
    check_2c00c8acf75e_30 later := reached_later h le
example : ¬ check_2c00c8acf75e_30 20190831 ∧ check_2c00c8acf75e_30 20190901 := by
  unfold check_2c00c8acf75e_30 reached
  decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第十七条　尚未核定公布为文物保护单位的不可移动文物，由所在地县（市、区）人民政府文物行政部门予以登记，并作为文物保护点予以公布。
在城镇房屋拆迁、危房改造等过程中，发现尚未登记公布的不可移动文物及其附属物，应当立即停止施工，保护现场，及时报告当地文物行政部门。文物行政部门应当在二十四个小时内赶到现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_50e39c7537f2_17 := remaining .day 7
theorem rule_50e39c7537f2_17 (used : Nat) :
    (∃ r : Int, check_50e39c7537f2_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_50e39c7537f2_17 .day 6, check_50e39c7537f2_17 .day 7, check_50e39c7537f2_17 .day 8, check_50e39c7537f2_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第三十二条　在地下文物埋藏区内进行工程建设的，建设单位在建设项目划定勘察设计红线前，应当报请省文物行政部门或者其委托的设区的市人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探。
在地下文物埋藏区以外进行占地五万平方米以上的大型基本建设工程，建设单位在建设项目划定勘察设计红线前，应当报请省文物行政部门或者其委托的设区的市人民政府文物行政部门在工程范围内组织从事考古发掘的单位进行考古调查、勘探；但属于下列情形之一的区域，不需进行考古调查和勘探：
（一）1949年以后经围垦形成的原为海洋滩涂的土地；
（二）大中型河流的河漫滩；
（三）历史上无人类活动重要痕迹的无居民海岛；
（四）土层已取尽的石矿开采区域；
（五）海拔八百米以上的山区或者海拔四百米至八百米之间、坡度达六十度以上的山区；
（六）城镇区域内已实施桩基建设且地基开挖深度达三米以上的地块；
（七）已经考古单位证实无地下古文化遗址和遗存的区域。
文物行政部门应当自接到申请之日起三十日内，组织力量在工程范围内进行考古调查、勘探，并将考古调查、勘探的处理意见告知申请人。
日数余量 · 「自接到申请之日起三十日内」
-/
def check_50e39c7537f2_32 := remaining .day 30
theorem rule_50e39c7537f2_32 (used : Nat) :
    (∃ r : Int, check_50e39c7537f2_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_50e39c7537f2_32 .day 29, check_50e39c7537f2_32 .day 30, check_50e39c7537f2_32 .day 31, check_50e39c7537f2_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第四十一条　县级以上人民政府应当鼓励社会力量投资举办博物馆。
社会力量投资举办博物馆应当具备下列条件：
（一）有自己的名称、组织机构；
（二）有与其功能相适应的场馆；
（三）有一定数量具有代表性、成系统的文物和其他藏品；
（四）有与其业务活动相适应的专业人员；
（五）有与其业务活动相适应的经费或者财产；
（六）有符合国家规定的安全设施；
（七）法律、法规规定的其他条件。
全部条件 · 「社会力量投资举办博物馆应当具备下列条件：」
-/
def check_50e39c7537f2_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_50e39c7537f2_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_50e39c7537f2_41 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_50e39c7537f2_41, and_assoc]
example : (check_50e39c7537f2_41 true true true true true true true, check_50e39c7537f2_41 true true true true true true false, check_50e39c7537f2_41 false true true true true true true) =
    (true, false, false) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第五十六条　违反本条例第二十条第二款规定，擅自变更工程设计方案的重要内容进行施工的，由县级以上人民政府文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_50e39c7537f2_56 := inBand 5000000 50000000
theorem rule_50e39c7537f2_56 (fen : Nat) :
    check_50e39c7537f2_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_50e39c7537f2_56 4999999, check_50e39c7537f2_56 5000000, check_50e39c7537f2_56 50000000, check_50e39c7537f2_56 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第五十七条　违反本条例第三十二条、第三十三条规定，未经考古调查、勘探或者发掘擅自进行工程建设，或者阻挠考古发掘单位进行考古工作的，由县级以上人民政府文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_50e39c7537f2_57 := inBand 5000000 50000000
theorem rule_50e39c7537f2_57 (fen : Nat) :
    check_50e39c7537f2_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_50e39c7537f2_57 4999999, check_50e39c7537f2_57 5000000, check_50e39c7537f2_57 50000000, check_50e39c7537f2_57 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第六十二条　文物行政部门、其他行政管理部门及有关负责文物管理协调、执法、咨询、日常保护的管理机构，有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：
（一）违反本条例规定实施审批的；
（二）不履行文物保护管理职责的；
（三）非法借用、侵占文物的；
（四）其他依法应当给予行政处分的情形。
任一情形 · 「文物行政部门、其他行政管理部门及有关负责文物管理协调、执法、咨询、日常保护的管理机构，有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_50e39c7537f2_62 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50e39c7537f2_62 (x1 x2 x3 x4 : Bool) :
    check_50e39c7537f2_62 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50e39c7537f2_62, and_assoc]
example : (check_50e39c7537f2_62 false false false false, check_50e39c7537f2_62 false false false true, check_50e39c7537f2_62 true false false false) =
    (false, true, true) := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文
第三十二条　鼓励旅游经营者实行旅游购物七天无理由退货承诺制度。旅游行业组织可以根据需要，制定旅游购物七天无理由退货指引。
旅行社有下列情形之一的，旅游者有权在旅游行程结束后三十日内，要求旅行社为其办理退货并先行垫付退货货款或者退还另行付费旅游项目的费用：
（一）未经旅游者同意安排购物场所或者另行付费旅游项目的；
（二）安排的购物场所或者另行付费旅游项目属于非法营业的；
（三）明知或者应知安排的购物场所销售商品掺杂、掺假，以假充真，以次充好，以不合格商品冒充合格商品，或者销售失效、变质的商品的；
（四）明知或者应知安排的购物场所或者另行付费旅游项目的经营者有严重损害旅游者权益记录的。
旅游者与旅行社安排的购物场所和另行付费旅游项目的经营者发生消费纠纷，旅行社应当提供必要便利，协助解决纠纷。
日数余量 · 「三十日内」
-/
def check_41aaf2065c3f_32 := remaining .day 30
theorem rule_41aaf2065c3f_32 (used : Nat) :
    (∃ r : Int, check_41aaf2065c3f_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_41aaf2065c3f_32 .day 29, check_41aaf2065c3f_32 .day 30, check_41aaf2065c3f_32 .day 31, check_41aaf2065c3f_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文
第五十条　旅行社以外的其他经营者违反本条例第二十八条第一款规定，未事先取得组团社的委托进行招徕，或者未在招徕时向旅游者明示组团社信息、招徕委托书以及包价旅游服务产品的内容和标准的，由旅游主管部门责令改正，可以处一千元以上一万元以下罚款。
组团社违反本条例第二十八条第二款规定，拒绝将受托经营者承诺的包价旅游服务产品的内容和标准作为包价旅游合同内容的，由旅游主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_41aaf2065c3f_50 := inBand 100000 1000000
theorem rule_41aaf2065c3f_50 (fen : Nat) :
    check_41aaf2065c3f_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_41aaf2065c3f_50 99999, check_41aaf2065c3f_50 100000, check_41aaf2065c3f_50 1000000, check_41aaf2065c3f_50 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文
第二十一条　违反本条例第九条规定，伪造、变造、转让、出租、出借无线电频率使用许可证或者无线电台执照的，由省无线电管理机构处二千元以上一万元以下罚款；情节严重的，吊销无线电频率使用许可证、无线电台执照，可以并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_733d5bc98035_21 := inBand 200000 1000000
theorem rule_733d5bc98035_21 (fen : Nat) :
    check_733d5bc98035_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_733d5bc98035_21 199999, check_733d5bc98035_21 200000, check_733d5bc98035_21 1000000, check_733d5bc98035_21 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文
第二十二条　违反本条例第十条第二款规定，设置、使用无线电台（站）的单位或者个人未建立自检制度的，或者未按照规定报告上一年度无线电频率使用和自检等情况的，由省无线电管理机构责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_733d5bc98035_22 := inBand 100000 500000
theorem rule_733d5bc98035_22 (fen : Nat) :
    check_733d5bc98035_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_733d5bc98035_22 99999, check_733d5bc98035_22 100000, check_733d5bc98035_22 500000, check_733d5bc98035_22 500001) =
    (false, true, true, false) := by decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文
第二十四条　违反本条例第十九条第二款规定，未与已建成的固定无线电监测台（站）保持国家规定的安全间距的，由省无线电管理机构责令改正；拒不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_733d5bc98035_24 := inBand 100000 1000000
theorem rule_733d5bc98035_24 (fen : Nat) :
    check_733d5bc98035_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_733d5bc98035_24 99999, check_733d5bc98035_24 100000, check_733d5bc98035_24 1000000, check_733d5bc98035_24 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第二十二条　绍兴市及流域有关县级人民政府水行政、交通运输主管部门应当定期对曹娥江流域内河道、航道组织疏浚、清障，并建立健全管理制度。有下列情形之一的，应当及时组织疏浚、清障：
（一）有效行洪断面或者蓄水容量减少百分之二十以上的；
（二）因淤积导致河道水位小于最低通航水深要求的；
（三）河道淤积物污染严重，影响水体自净能力的；
（四）有其他应当进行疏浚、清障情形的。
任一情形 · 「有下列情形之一的，应当及时组织疏浚、清障：」
-/
def check_cd402b52b1fa_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd402b52b1fa_22 (x1 x2 x3 x4 : Bool) :
    check_cd402b52b1fa_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd402b52b1fa_22, and_assoc]
example : (check_cd402b52b1fa_22 false false false false, check_cd402b52b1fa_22 false false false true, check_cd402b52b1fa_22 true false false false) =
    (false, true, true) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第三十三条　违反本条例第十三条第一款第五项规定，在河道内种植农作物的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下罚款；在河道内进行投饵式水产养殖的，由县级以上人民政府渔业主管部门责令停止违法行为，限期采取补救措施，可处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cd402b52b1fa_33 := inBand 1000000 5000000
theorem rule_cd402b52b1fa_33 (fen : Nat) :
    check_cd402b52b1fa_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cd402b52b1fa_33 999999, check_cd402b52b1fa_33 1000000, check_cd402b52b1fa_33 5000000, check_cd402b52b1fa_33 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第三十四条　违反本条例第十五条第二款规定，明知或者应当知道生产经营活动会产生严重水污染，仍然提供生产经营项目、场所、设施或者设备的，由生态环境主管部门责令停止违法行为，有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cd402b52b1fa_34 := inBand 500000 2000000
theorem rule_cd402b52b1fa_34 (fen : Nat) :
    check_cd402b52b1fa_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cd402b52b1fa_34 499999, check_cd402b52b1fa_34 500000, check_cd402b52b1fa_34 2000000, check_cd402b52b1fa_34 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第三十五条　违反本条例第二十四条第一款规定，未取得河道采砂许可证擅自在曹娥江流域河道采砂、轧砂、洗砂的，由县级以上人民政府水行政主管部门责令停止违法行为、恢复被损地貌和植被，没收违法所得和非法采砂机具，并处十万元以上三十万元以下罚款；情节严重的，没收非法采砂船舶。
违反本条例第十三条第一款第五项规定，在曹娥江流域水环境重点保护区河道内洗砂的，按照前款规定从重处罚。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_cd402b52b1fa_35 := inBand 10000000 30000000
theorem rule_cd402b52b1fa_35 (fen : Nat) :
    check_cd402b52b1fa_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_cd402b52b1fa_35 9999999, check_cd402b52b1fa_35 10000000, check_cd402b52b1fa_35 30000000, check_cd402b52b1fa_35 30000001) =
    (false, true, true, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第十九条　学校、教师基于教育目的，可以按照国家和省有关规定对违反学校纪律的未成年学生予以教育惩戒。学校应当结合本校学生特点，依法制定、完善校规校纪和教育惩戒规则，明确学生行为规范和实施教育惩戒的具体情形。
学校按照规定对未成年学生予以处分或者实施相应教育惩戒措施前，应当与未成年学生及其父母或者其他监护人沟通，告知其申辩的权利，并对申辩的内容予以书面答复。学校不得因未成年学生及其父母或者其他监护人的申辩加重对未成年学生的处分。
受处分、受教育惩戒学生或者其父母、其他监护人对学校决定不服的，可以向学校申诉；对学校申诉处理决定不服的，可以向教育行政部门申请复核。教育行政部门应当在收到复核申请之日起十五个工作日内作出复核决定。
工作日数余量 · 「十五个工作日内」
-/
def check_ccccba7c81f0_19 := remaining .workday 15
theorem rule_ccccba7c81f0_19 (used : Nat) :
    (∃ r : Int, check_ccccba7c81f0_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ccccba7c81f0_19 .workday 14, check_ccccba7c81f0_19 .workday 15, check_ccccba7c81f0_19 .workday 16, check_ccccba7c81f0_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第六十六条　违反本条例第三十二条第一款规定，住宿经营者未落实安全巡查和访客管理的，由公安机关责令改正，给予警告；拒不改正或者造成严重后果的，责令停业整顿，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ccccba7c81f0_66 := inBand 2000000 10000000
theorem rule_ccccba7c81f0_66 (fen : Nat) :
    check_ccccba7c81f0_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ccccba7c81f0_66 1999999, check_ccccba7c81f0_66 2000000, check_ccccba7c81f0_66 10000000, check_ccccba7c81f0_66 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第六十八条　违反本条例第三十六条规定，剧本娱乐场所经营者未标明适龄范围或者未在显著位置予以提示的，由文化广电旅游部门责令改正，可以处三千元以上二万元以下罚款；接纳未成年人进入的，没收违法所得，并处二万元以上五万元以下罚款；情节严重的，没收违法所得，并处五万元以上三十万元以下罚款，可以并处三个月以下停业整顿。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_ccccba7c81f0_68 := inBand 300000 2000000
theorem rule_ccccba7c81f0_68 (fen : Nat) :
    check_ccccba7c81f0_68 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_ccccba7c81f0_68 299999, check_ccccba7c81f0_68 300000, check_ccccba7c81f0_68 2000000, check_ccccba7c81f0_68 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第六十九条　医疗卫生机构以外的单位和个人违反本条例第三十七条第一款规定，未在显著位置标明不向未成年人提供文身服务的，由市场监督管理部门责令改正，可以处三千元以上二万元以下罚款；向未成年人提供文身服务的，没收违法所得，处二万元以上十万元以下罚款，情节严重的，并处三个月以下停业整顿。
医疗卫生机构违反本条例第三十七条第一款、第二款规定，向未成年人提供文身服务或者未经监护人同意向未成年人提供医疗美容服务的，由卫生健康主管部门依照前款规定予以处罚。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_ccccba7c81f0_69 := inBand 300000 2000000
theorem rule_ccccba7c81f0_69 (fen : Nat) :
    check_ccccba7c81f0_69 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_ccccba7c81f0_69 299999, check_ccccba7c81f0_69 300000, check_ccccba7c81f0_69 2000000, check_ccccba7c81f0_69 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第七十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ccccba7c81f0_71 := reached 20250101
theorem rule_ccccba7c81f0_71 (d : Nat) (h : check_ccccba7c81f0_71 d) (later : Nat) (le : d ≤ later) :
    check_ccccba7c81f0_71 later := reached_later h le
example : ¬ check_ccccba7c81f0_71 20241231 ∧ check_ccccba7c81f0_71 20250101 := by
  unfold check_ccccba7c81f0_71 reached
  decide

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文
第四十二条　违反本条例规定，有下列情形之一的，由有权机关对负有责任的领导人员和其他直接责任人员依法给予处理：
（一）违反国家和省有关规定使用机关运行经费的；
（二）违反国家和省有关规定建设、配置、使用、维修和处置办公用房或者擅自改变办公用房的使用功能的；
（三）违反国家和省有关规定配备、使用、处置公务用车的；
（四）违反国家和省有关规定，超规格、超标准公务接待的；
（五）违反国家和省有关规定，超出开支范围或者标准举办会议、组织活动的；
（六）违反国家和省有关规定使用能源资源的；
（七）违反法律、法规和国家、省规定的其他行为。
任一情形 · 「违反本条例规定，有下列情形之一的，由有权机关对负有责任的领导人员和其他直接责任人员依法给予处理：」
-/
def check_85e494e48f28_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_85e494e48f28_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_85e494e48f28_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_85e494e48f28_42, and_assoc]
example : (check_85e494e48f28_42 false false false false false false false, check_85e494e48f28_42 false false false false false false true, check_85e494e48f28_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文
第四十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_85e494e48f28_43 := reached 20240101
theorem rule_85e494e48f28_43 (d : Nat) (h : check_85e494e48f28_43 d) (later : Nat) (le : d ≤ later) :
    check_85e494e48f28_43 later := reached_later h le
example : ¬ check_85e494e48f28_43 20231231 ∧ check_85e494e48f28_43 20240101 := by
  unfold check_85e494e48f28_43 reached
  decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第三十一条　违反本条例第十四条第一款规定，在本省注册登记的重型柴油车、重型燃气车未按照规定配置远程排放管理车载终端的，由生态环境主管部门责令改正；机动车所有人或者使用人拒不改正的，处一千元以上五千元以下罚款。
违反本条例第十四条第三款规定，擅自拆除、闲置、破坏车载排放诊断系统、远程排放管理车载终端、机动车排气污染控制装置，或者删除、修改远程排放管理车载终端数据的，由生态环境主管部门责令改正，对机动车所有人处每辆机动车五千元罚款；对机动车维修单位处每辆机动车五千元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_77ad534b25e0_31 := inBand 100000 500000
theorem rule_77ad534b25e0_31 (fen : Nat) :
    check_77ad534b25e0_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_77ad534b25e0_31 99999, check_77ad534b25e0_31 100000, check_77ad534b25e0_31 500000, check_77ad534b25e0_31 500001) =
    (false, true, true, false) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第三十二条　违反本条例第十五条规定，驾驶排气污染检测不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
违反本条例第二十六条第三款规定，机动车逾期后未重新检测合格，上道路行驶的，由公安机关交通管理部门对柴油车所有人或者使用人处五百元以上三千元以下罚款，对其他机动车所有人或者使用人处二百元罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_77ad534b25e0_32 := inBand 50000 300000
theorem rule_77ad534b25e0_32 (fen : Nat) :
    check_77ad534b25e0_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_77ad534b25e0_32 49999, check_77ad534b25e0_32 50000, check_77ad534b25e0_32 300000, check_77ad534b25e0_32 300001) =
    (false, true, true, false) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第三十五条　在机动车排气污染防治监督管理工作中，有关部门及其工作人员有下列行为之一的，由有权机关按照管理权限责令改正，并对负有责任的领导人员和直接责任人员依法给予处分：
（一）对不符合国家和省规定的机动车污染物排放标准的机动车办理注册登记、转入登记的；
（二）未按照规定核发机动车安全技术检验合格标志的；
（三）要求机动车所有人或者使用人到其指定的场所接受排气污染检测或者机动车维修服务的；
（四）不履行监督管理职责，对应当查处的行为不予查处的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「在机动车排气污染防治监督管理工作中，有关部门及其工作人员有下列行为之一的，由有权机关按照管理权限责令改正，并对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_77ad534b25e0_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_77ad534b25e0_35 (x1 x2 x3 x4 x5 : Bool) :
    check_77ad534b25e0_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_77ad534b25e0_35, and_assoc]
example : (check_77ad534b25e0_35 false false false false false, check_77ad534b25e0_35 false false false false true, check_77ad534b25e0_35 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第二十七条　当选人数不足应选名额的，不足的名额另行选举。
另行选举按第一次投票未当选人得票多少为序确定正式候选人。
另行选举以得票多的当选，但所得票数不得少于已投选票总数的三分之一。
已选出的村民委员会成员中没有妇女成员的，另行选举时选票应当继续单列妇女委员职位。
另行选举应当在选举投票日当日或者在选举投票日后的三十日内举行。
日数余量 · 「三十日内」
-/
def check_0a37f9b61e1a_27 := remaining .day 30
theorem rule_0a37f9b61e1a_27 (used : Nat) :
    (∃ r : Int, check_0a37f9b61e1a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0a37f9b61e1a_27 .day 29, check_0a37f9b61e1a_27 .day 30, check_0a37f9b61e1a_27 .day 31, check_0a37f9b61e1a_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三十一条　村民委员会应当在新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，乡、镇人民政府负责监督。
日数余量 · 「十日内」
-/
def check_0a37f9b61e1a_31 := remaining .day 10
theorem rule_0a37f9b61e1a_31 (used : Nat) :
    (∃ r : Int, check_0a37f9b61e1a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0a37f9b61e1a_31 .day 9, check_0a37f9b61e1a_31 .day 10, check_0a37f9b61e1a_31 .day 11, check_0a37f9b61e1a_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三十三条　村民委员会应当在接到罢免要求之日起三十日内组织选民投票表决。被提出罢免的村民委员会成员有权提出申辩意见。罢免理由已经乡、镇人民政府调查核实的，应当向村民通报调查核实的情况。
村民委员会逾期不组织选民投票表决的，乡、镇人民政府应当在三十日期满后的六十日内指导、帮助组织选民进行投票表决。县级基层群众自治指导监督部门应当予以指导。
日数余量 · 「三十日内」
-/
def check_0a37f9b61e1a_33 := remaining .day 30
theorem rule_0a37f9b61e1a_33 (used : Nat) :
    (∃ r : Int, check_0a37f9b61e1a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0a37f9b61e1a_33 .day 29, check_0a37f9b61e1a_33 .day 30, check_0a37f9b61e1a_33 .day 31, check_0a37f9b61e1a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第三十五条　村民委员会成员要求辞去职务的，应当由本人向村民委员会提出书面报告。村民委员会应当自收到辞职报告之日起三十日内召集村民会议或者村民代表会议进行讨论，决定是否接受其辞职，并在作出决定后五日内公告。
村民委员会成员出现承诺的辞职情形的，应当按照规定程序辞去职务。
日数余量 · 「自收到辞职报告之日起三十日内」
-/
def check_0a37f9b61e1a_35 := remaining .day 30
theorem rule_0a37f9b61e1a_35 (used : Nat) :
    (∃ r : Int, check_0a37f9b61e1a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0a37f9b61e1a_35 .day 29, check_0a37f9b61e1a_35 .day 30, check_0a37f9b61e1a_35 .day 31, check_0a37f9b61e1a_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第十条　村经济合作社应当具备下列条件：
（一）有符合本条例规定的社员；
（二）有符合本条例规定的章程；
（三）有符合本条例规定的组织机构；
（四）有符合法律、法规规定的名称和章程确定的住所；
（五）有集体资产。
全部条件 · 「村经济合作社应当具备下列条件：」
-/
def check_edb23f184acc_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_edb23f184acc_10 (x1 x2 x3 x4 x5 : Bool) :
    check_edb23f184acc_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_edb23f184acc_10, and_assoc]
example : (check_edb23f184acc_10 true true true true true, check_edb23f184acc_10 true true true true false, check_edb23f184acc_10 false true true true true) =
    (true, false, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十一条　违反本条例第十一条第一款、第二款规定，未办理植物检疫证书的，由防治检疫机构进行补检，补检合格的，补发植物检疫证书，并可以处二千元以上一万元以下的罚款；补检不合格的，应当按照本条例第十九条的规定进行除害处理，并处二千元以上二万元以下的罚款。
违反本条例第十一条第三款规定，未向调入地县级以上防治检疫机构备案的，由防治检疫机构责令限期改正；逾期不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_8c7969bfd8c5_31 := inBand 200000 1000000
theorem rule_8c7969bfd8c5_31 (fen : Nat) :
    check_8c7969bfd8c5_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8c7969bfd8c5_31 199999, check_8c7969bfd8c5_31 200000, check_8c7969bfd8c5_31 1000000, check_8c7969bfd8c5_31 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十二条　违反本条例第十二条规定调运疫木的，由防治检疫机构处以一千元以上二万元以下的罚款；造成危害的，处以二万元以上五万元以下的罚款。对调运的疫木，应当按照本条例第十九条的规定进行除害处理。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_8c7969bfd8c5_32 := inBand 100000 2000000
theorem rule_8c7969bfd8c5_32 (fen : Nat) :
    check_8c7969bfd8c5_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_8c7969bfd8c5_32 99999, check_8c7969bfd8c5_32 100000, check_8c7969bfd8c5_32 2000000, check_8c7969bfd8c5_32 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十四条　违反本条例第十五条第一款规定，未经许可利用疫木加工的，由防治检疫机构责令停止违法行为，没收疫木、加工剩余物和违法所得，并处二千元以上二万元以下的罚款。
违反本条例第十五条第二款规定，未在安全期内完成对病死松木加工和加工剩余物除害处理的，由防治检疫机构责令限期进行除害处理或者销毁，并处二千元以上二万元以下的罚款；情节严重的，由林业行政主管部门吊销疫木加工许可证。
违反本条例第十五条第三款规定，存放、使用染疫松科植物及其制品的，由防治检疫机构没收染疫松科植物及其制品，并可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8c7969bfd8c5_34 := inBand 100000 1000000
theorem rule_8c7969bfd8c5_34 (fen : Nat) :
    check_8c7969bfd8c5_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8c7969bfd8c5_34 99999, check_8c7969bfd8c5_34 100000, check_8c7969bfd8c5_34 1000000, check_8c7969bfd8c5_34 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十五条　违反本条例第十六条第三款规定，施工单位未进行清理、除害处理或者销毁松木材料的，由防治检疫机构予以销毁，并可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8c7969bfd8c5_35 := inBand 200000 2000000
theorem rule_8c7969bfd8c5_35 (fen : Nat) :
    check_8c7969bfd8c5_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8c7969bfd8c5_35 199999, check_8c7969bfd8c5_35 200000, check_8c7969bfd8c5_35 2000000, check_8c7969bfd8c5_35 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十六条　违反本条例第二十四条第二款规定，未按照松材线虫病防治技术规程对病死松树进行清理的，由防治检疫机构责令改正，并可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8c7969bfd8c5_36 := inBand 100000 1000000
theorem rule_8c7969bfd8c5_36 (fen : Nat) :
    check_8c7969bfd8c5_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8c7969bfd8c5_36 99999, check_8c7969bfd8c5_36 100000, check_8c7969bfd8c5_36 1000000, check_8c7969bfd8c5_36 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
