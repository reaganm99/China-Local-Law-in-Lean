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

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十七条　本条例自2006年9月1日起施行。
施行日 · 「本条例自2006年9月1日起施行。」
-/
def check_fe34fe33036a_47 := reached 20060901
theorem rule_fe34fe33036a_47 (d : Nat) (h : check_fe34fe33036a_47 d) (later : Nat) (le : d ≤ later) :
    check_fe34fe33036a_47 later := reached_later h le
example : ¬ check_fe34fe33036a_47 20060831 ∧ check_fe34fe33036a_47 20060901 := by
  unfold check_fe34fe33036a_47 reached
  decide

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文
第二十四条　本规定自2025年9月1日起施行。
施行日 · 「本规定自2025年9月1日起施行。」
-/
def check_e09639a590d7_24 := reached 20250901
theorem rule_e09639a590d7_24 (d : Nat) (h : check_e09639a590d7_24 d) (later : Nat) (le : d ≤ later) :
    check_e09639a590d7_24 later := reached_later h le
example : ¬ check_e09639a590d7_24 20250831 ∧ check_e09639a590d7_24 20250901 := by
  unfold check_e09639a590d7_24 reached
  decide

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文
第四十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_935fed87757d_43 := reached 20240301
theorem rule_935fed87757d_43 (d : Nat) (h : check_935fed87757d_43 d) (later : Nat) (le : d ≤ later) :
    check_935fed87757d_43 later := reached_later h le
example : ¬ check_935fed87757d_43 20240229 ∧ check_935fed87757d_43 20240301 := by
  unfold check_935fed87757d_43 reached
  decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第四十条　旅游经营者及其从业人员不得有下列行为：
（一）安排旅游者参观或者参与违反法律、法规，损害国家利益和民族尊严，含有民族、种族、宗教、性别等歧视内容，以及涉及淫秽色情、邪教、赌博、教唆吸毒的旅游项目或者活动；
（二）提供虚假旅游服务经营信息，误导旅游者；
（三）以不合理的低价等形式招徕旅游者；
（四）诱骗、胁迫旅游者接受服务或者购买商品；
（五）未经旅游者同意，转团、并团，强行滞留旅游团队，或者在旅游行程中甩团、甩客；
（六）法律、法规禁止的其他行为。
禁止行为 · 「旅游经营者及其从业人员不得有下列行为：」
-/
def check_950f5ebbbdd9_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_950f5ebbbdd9_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_950f5ebbbdd9_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_950f5ebbbdd9_40, and_assoc]
example : (check_950f5ebbbdd9_40 false false false false false false, check_950f5ebbbdd9_40 false false false false false true, check_950f5ebbbdd9_40 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十一条　违反本条例第三十五条规定，擅自进入未开发开放区域进行游览活动，擅自进行影响景区资源安全和人身安全的活动，由景区主管部门或者法律、法规授权的景区管理机构责令改正；拒不改正的，给予警告或者一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_950f5ebbbdd9_61 := inBand 100000 300000
theorem rule_950f5ebbbdd9_61 (fen : Nat) :
    check_950f5ebbbdd9_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_950f5ebbbdd9_61 99999, check_950f5ebbbdd9_61 100000, check_950f5ebbbdd9_61 300000, check_950f5ebbbdd9_61 300001) =
    (false, true, true, false) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十二条　旅游经营者违反本条例第四十条第一项规定，安排旅游者参观或者参与损害国家利益和民族尊严，含有民族、种族、宗教、地域、性别等歧视内容，以及涉及淫秽色情、邪教、赌博和教唆吸毒的项目或者活动的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处二万元以上二十万元以下罚款；主动消除或者减轻危害后果的，可以处二万元以上十万元以下罚款；情节严重的，吊销经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_950f5ebbbdd9_62 := inBand 2000000 20000000
theorem rule_950f5ebbbdd9_62 (fen : Nat) :
    check_950f5ebbbdd9_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_950f5ebbbdd9_62 1999999, check_950f5ebbbdd9_62 2000000, check_950f5ebbbdd9_62 20000000, check_950f5ebbbdd9_62 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十四条　旅游经营者违反本条例第四十条第五项规定，未经旅游者同意，擅自转团、并团，强行滞留旅游团队，或者在旅程中甩团、甩客的，由旅游主管部门责令改正，处三万元以上三十万元以下罚款，并责令停业整顿；主动消除或者减轻危害后果的，可以处三万元以上十五万元以下罚款；造成旅游者滞留等严重后果的，吊销经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_950f5ebbbdd9_64 := inBand 3000000 30000000
theorem rule_950f5ebbbdd9_64 (fen : Nat) :
    check_950f5ebbbdd9_64 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_950f5ebbbdd9_64 2999999, check_950f5ebbbdd9_64 3000000, check_950f5ebbbdd9_64 30000000, check_950f5ebbbdd9_64 30000001) =
    (false, true, true, false) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十五条　旅游经营者违反本条例第四十五条规定，强行出售多项联票、套票的，由旅游主管部门责令改正，没收违法所得，处违法所得一倍以上五倍以下罚款；没有违法所得的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_950f5ebbbdd9_65 := inBand 200000 1000000
theorem rule_950f5ebbbdd9_65 (fen : Nat) :
    check_950f5ebbbdd9_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_950f5ebbbdd9_65 199999, check_950f5ebbbdd9_65 200000, check_950f5ebbbdd9_65 1000000, check_950f5ebbbdd9_65 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十七条　网络交易平台违反本条例第四十九条第二款规定，未核实旅游经营者营业执照和经营许可，直接为其提供交易服务的，由履行工商行政管理职责的部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_950f5ebbbdd9_67 := inBand 1000000 3000000
theorem rule_950f5ebbbdd9_67 (fen : Nat) :
    check_950f5ebbbdd9_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_950f5ebbbdd9_67 999999, check_950f5ebbbdd9_67 1000000, check_950f5ebbbdd9_67 3000000, check_950f5ebbbdd9_67 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第七十条　本条例自2017年6月1日起施行。
施行日 · 「本条例自2017年6月1日起施行。」
-/
def check_950f5ebbbdd9_70 := reached 20170601
theorem rule_950f5ebbbdd9_70 (d : Nat) (h : check_950f5ebbbdd9_70 d) (later : Nat) (le : d ≤ later) :
    check_950f5ebbbdd9_70 later := reached_later h le
example : ¬ check_950f5ebbbdd9_70 20170531 ∧ check_950f5ebbbdd9_70 20170601 := by
  unfold check_950f5ebbbdd9_70 reached
  decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第十八条　设置、使用无线电台（站）的单位或者个人，应当向无线电管理机构提出书面申请。设置、使用有固定台址的无线电台（站），由无线电台（站）所在地的无线电管理机构实施许可。设置、使用没有固定台址的无线电台，由申请人住所地的无线电管理机构实施许可。
无线电管理机构应当自受理申请之日起三十个工作日内作出许可或者不予许可的决定。予以许可的，颁发无线电台执照，需要使用无线电台识别码（含呼号，下同）的，同时核发无线电台识别码；不予许可的，书面通知申请人并说明理由。
未经批准，禁止设置、使用无线电台（站）。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_679c8df46a00_18 := remaining .workday 30
theorem rule_679c8df46a00_18 (used : Nat) :
    (∃ r : Int, check_679c8df46a00_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_679c8df46a00_18 .workday 29, check_679c8df46a00_18 .workday 30, check_679c8df46a00_18 .workday 31, check_679c8df46a00_18 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第四十五条　无线电管理机构应当建立健全投诉、举报制度，公布投诉和举报电话、信箱或者电子邮箱。
任何单位或者个人有权投诉、举报非法占用无线电频谱资源、破坏电磁环境等扰乱无线电波秩序的行为。无线电管理机构应当在接到投诉、举报后十个工作日内进行调查处理，并将处理情况告知投诉、举报者。
工作日数余量 · 「十个工作日内」
-/
def check_679c8df46a00_45 := remaining .workday 10
theorem rule_679c8df46a00_45 (used : Nat) :
    (∃ r : Int, check_679c8df46a00_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_679c8df46a00_45 .workday 9, check_679c8df46a00_45 .workday 10, check_679c8df46a00_45 .workday 11, check_679c8df46a00_45 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第四十六条　违反本条例第二十三条第四款规定，故意发送、接收与其台（站）用途无关的信号，或者利用无线电设备非法截取涉及国家安全、国家秘密或者公共安全以及单位和个人信息的，由无线电管理机构责令限期改正，没收违法所得，可以并处五千元以上三万元以下的罚款；造成严重后果的，吊销无线电台执照，并处三万元以上十万元以下的罚款。
对于故意利用无线电设备接收或传播涉及国家安全、国家秘密或者公共安全以及单位和个人信息，除对其进行上述行政处罚外，由无线电管理机构及时通知国家安全机关、公安机关。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_679c8df46a00_46 := inBand 500000 3000000
theorem rule_679c8df46a00_46 (fen : Nat) :
    check_679c8df46a00_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_679c8df46a00_46 499999, check_679c8df46a00_46 500000, check_679c8df46a00_46 3000000, check_679c8df46a00_46 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第四十八条　违反本条例第二十七条第三款规定，维修无线电发射设备改变无线电发射设备型号核准证核定的技术指标的，由无线电管理机构责令改正；拒不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_679c8df46a00_48 := inBand 1000000 3000000
theorem rule_679c8df46a00_48 (fen : Nat) :
    check_679c8df46a00_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_679c8df46a00_48 999999, check_679c8df46a00_48 1000000, check_679c8df46a00_48 3000000, check_679c8df46a00_48 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第四十九条　违反本条例第三十五条规定，工业设备、科研设备、信息技术设备、医疗设备、电气化运输系统、高压电力线、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，干扰无线电业务正常进行的，由无线电管理机构责令改正，拒不改正的，没收产生有害干扰的设备，并处五万元以上二十万元以下的罚款；对船舶、航天器、航空器、铁路机车专用无线电导航、遇险救助和安全通信等涉及人身安全的无线电频率产生有害干扰的，并处二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_679c8df46a00_49 := inBand 5000000 20000000
theorem rule_679c8df46a00_49 (fen : Nat) :
    check_679c8df46a00_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_679c8df46a00_49 4999999, check_679c8df46a00_49 5000000, check_679c8df46a00_49 20000000, check_679c8df46a00_49 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第五十条　违反本条例第三十九条第一款、第二款规定，擅自设置、使用无线电压制、阻断、干扰设备或者未按照批准的发射频率、功率、时间、地点和屏蔽范围使用，由无线电管理机构责令改正，没收设备和违法所得，可以并处五万元以下的罚款；拒不改正的，并处五万元以上二十万元以下的罚款；擅自设置、使用无线电压制、阻断、干扰设备从事诈骗等违法活动，并处二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_679c8df46a00_50 := inBand 5000000 20000000
theorem rule_679c8df46a00_50 (fen : Nat) :
    check_679c8df46a00_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_679c8df46a00_50 4999999, check_679c8df46a00_50 5000000, check_679c8df46a00_50 20000000, check_679c8df46a00_50 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第五十一条　违反本条例规定，无线电管理机构、无线电监测机构和其他有关部门在无线电监督管理工作中，有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定条件和程序许可频率、批准设置和使用无线电台（站）的；
（二）未依法实施无线电监测或者检测的；
（三）未依法履行监督检查职责或者发现违法行为不及时查处的；
（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本条例规定，无线电管理机构、无线电监测机构和其他有关部门在无线电监督管理工作中，有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_679c8df46a00_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_679c8df46a00_51 (x1 x2 x3 x4 : Bool) :
    check_679c8df46a00_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_679c8df46a00_51, and_assoc]
example : (check_679c8df46a00_51 false false false false, check_679c8df46a00_51 false false false true, check_679c8df46a00_51 true false false false) =
    (false, true, true) := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文
第六十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_c64f875be52e_64 := reached 20240101
theorem rule_c64f875be52e_64 (d : Nat) (h : check_c64f875be52e_64 d) (later : Nat) (le : d ≤ later) :
    check_c64f875be52e_64 later := reached_later h le
example : ¬ check_c64f875be52e_64 20231231 ∧ check_c64f875be52e_64 20240101 := by
  unfold check_c64f875be52e_64 reached
  decide

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文
第三十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2aa9dca3357f_35 := reached 20260101
theorem rule_2aa9dca3357f_35 (d : Nat) (h : check_2aa9dca3357f_35 d) (later : Nat) (le : d ≤ later) :
    check_2aa9dca3357f_35 later := reached_later h le
example : ¬ check_2aa9dca3357f_35 20251231 ∧ check_2aa9dca3357f_35 20260101 := by
  unfold check_2aa9dca3357f_35 reached
  decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第十条　村民选举委员会的主要职责是：
（一）做好选举的宣传发动工作；
（二）依法制定选举工作方案和选举办法，经村民会议或者村民代表会议讨论通过，报乡、民族乡、镇村民委员会选举工作指导机构备案后公告；
（三）组织村民代表推选工作；
（四）登记、审核并公布参加选举的村民名单，发放选民证；
（五）组织村民委员会成员候选人的提名，审查村民委员会成员候选人的资格，公布候选人名单；
（六）确定并公布选举日期、投票时间、地点、投票方法；
（七）做好投票选举前的准备工作；
（八）主持召开选举大会，组织投票选举，公布并上报选举结果；
（九）处理选举工作中出现的问题；
（十）总结选举工作，填报有关数据、材料，整理、建立选举工作档案；
（十一）主持上一届村民委员会自新一届村民委员会产生之日起十日内向新一届村民委员会移交财物、公章、档案资料等。
村民选举委员会履行职责至上一届村民委员会与新一届村民委员会完成交接止。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_c9e3feb27a86_10 := remaining .day 10
theorem rule_c9e3feb27a86_10 (used : Nat) :
    (∃ r : Int, check_c9e3feb27a86_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c9e3feb27a86_10 .day 9, check_c9e3feb27a86_10 .day 10, check_c9e3feb27a86_10 .day 11, check_c9e3feb27a86_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第二十六条　村民委员会成员接受村民监督。
本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以向村民委员会或者所在乡、民族乡、镇人民政府提出罢免村民委员会成员的要求，并说明要求罢免的理由。村民委员会应当在收到罢免要求之日起三十日内召开村民会议，进行投票表决。
村民会议在讨论表决罢免要求时，被提出罢免的村民委员会成员有权提出申辩意见。
罢免村民委员会成员，须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。
村民委员会逾期不召开村民会议投票表决罢免要求的，由乡、民族乡、镇人民政府督促村民委员会召集村民会议投票表决。
日数余量 · 「三十日内」
-/
def check_c9e3feb27a86_26 := remaining .day 30
theorem rule_c9e3feb27a86_26 (used : Nat) :
    (∃ r : Int, check_c9e3feb27a86_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9e3feb27a86_26 .day 29, check_c9e3feb27a86_26 .day 30, check_c9e3feb27a86_26 .day 31, check_c9e3feb27a86_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第二十八条　村民委员会成员在职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）被村民会议或者村民代表会议民主评议连续两次不称职的。
任一情形 · 「村民委员会成员在职期间有下列情形之一的，其职务自行终止：」
-/
def check_c9e3feb27a86_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c9e3feb27a86_28 (x1 x2 x3 : Bool) :
    check_c9e3feb27a86_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c9e3feb27a86_28, and_assoc]
example : (check_c9e3feb27a86_28 false false false, check_c9e3feb27a86_28 false false true, check_c9e3feb27a86_28 true false false) =
    (false, true, true) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第三十一条　村民委员会选举工作中，有下列行为之一的，村民有权向乡、民族乡、镇的人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡级或者县级人民政府负责调查并依法处理：
（一）以暴力、威胁、欺骗、贿赂、诬告陷害、恶意举报、编造和传播不实信息、伪造选票、虚报选举票数等不正当手段，妨害村民行使选举权、被选举权，破坏村民委员会选举的；
（二）违反本办法规定进行选举的；
（三）违反本办法规定指定、调整、变更村民委员会成员候选人或者指定、委派、撤换村民委员会成员的；
（四）对检举村民委员会选举中违法行为的村民或者提出要求罢免村民委员会成员的村民打击报复的；
（五）破坏村民委员会选举的其他行为。
任一情形 · 「村民委员会选举工作中，有下列行为之一的，村民有权向乡、民族乡、镇的人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡级或者县级人民政府负责调查并依法处理：」
-/
def check_c9e3feb27a86_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c9e3feb27a86_31 (x1 x2 x3 x4 x5 : Bool) :
    check_c9e3feb27a86_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c9e3feb27a86_31, and_assoc]
example : (check_c9e3feb27a86_31 false false false false false, check_c9e3feb27a86_31 false false false false true, check_c9e3feb27a86_31 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第三十四条　本办法自2026年8月15日起施行。
施行日 · 「本办法自2026年8月15日起施行。」
-/
def check_c9e3feb27a86_34 := reached 20260815
theorem rule_c9e3feb27a86_34 (d : Nat) (h : check_c9e3feb27a86_34 d) (later : Nat) (le : d ≤ later) :
    check_c9e3feb27a86_34 later := reached_later h le
example : ¬ check_c9e3feb27a86_34 20260814 ∧ check_c9e3feb27a86_34 20260815 := by
  unfold check_c9e3feb27a86_34 reached
  decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第四十五条　县级以上人民政府林业行政主管部门及其林检机构和其他相关单位的工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法履行林业有害生物防治职责，造成严重后果的；
（二）迟报、漏报、虚报、瞒报或者违反规定向社会发布林业有害生物预报预警信息的；
（三）未按规定检疫或者违反规定核发《产地检疫合格证》或者《植物检疫证书》的；
（四）对暴发性、危险性林业有害生物灾害处置不力的；
（五）未及时报告新发现和新传入的林业有害生物或者未采取除治措施的；
（六）其他徇私舞弊、滥用职权、玩忽职守的行为。
任一情形 · 「县级以上人民政府林业行政主管部门及其林检机构和其他相关单位的工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_60c97001bf12_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_60c97001bf12_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_60c97001bf12_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_60c97001bf12_45, and_assoc]
example : (check_60c97001bf12_45 false false false false false false, check_60c97001bf12_45 false false false false false true, check_60c97001bf12_45 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第四十六条　违反本条例第十四条第一款规定，林业行政主管部门以外的单位和个人擅自向社会发布林业有害生物预报预警信息的，由县级以上人民政府林业行政主管部门责令改正，给予警告，可以处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_60c97001bf12_46 := inBand 100000 500000
theorem rule_60c97001bf12_46 (fen : Nat) :
    check_60c97001bf12_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_60c97001bf12_46 99999, check_60c97001bf12_46 100000, check_60c97001bf12_46 500000, check_60c97001bf12_46 500001) =
    (false, true, true, false) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第四十八条　违反本条例第二十一条规定，未取得《植物检疫证书》调运应检物品的，由县级以上人民政府林业行政主管部门所属的林检机构责令改正，没收违法所得，可以处五千元以上二万元以下罚款，可以封存、没收、销毁应检物品或者责令改变用途。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_60c97001bf12_48 := inBand 500000 2000000
theorem rule_60c97001bf12_48 (fen : Nat) :
    check_60c97001bf12_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_60c97001bf12_48 499999, check_60c97001bf12_48 500000, check_60c97001bf12_48 2000000, check_60c97001bf12_48 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第四十九条　违反本条例第二十三条规定，有下列行为之一的，由县级以上人民政府林业行政主管部门所属的林检机构封存、没收、销毁，或者责令停止调运、改变用途，处五千元以上二万元以下罚款：
（一）林业检疫性有害生物发生区和疫区内的应检物品，调往林业有害生物重点预防区和其他未发生疫情的寄主林区、风景名胜区和自然保护区的；
（二）松材线虫寄主植物及其制品调入松材线虫病重点预防区的；
（三）在每年的4月1日至10月31日将松材线虫寄主植物及其制品运经松材线虫病重点预防区的。
任一情形 · 「违反本条例第二十三条规定，有下列行为之一的，由县级以上人民政府林业行政主管部门所属的林检机构封存、没收、销毁，或者责令停止调运、改变用途，处五千元以上二万元以下罚款：」
-/
def check_60c97001bf12_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_60c97001bf12_49 (x1 x2 x3 : Bool) :
    check_60c97001bf12_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_60c97001bf12_49, and_assoc]
example : (check_60c97001bf12_49 false false false, check_60c97001bf12_49 false false true, check_60c97001bf12_49 true false false) =
    (false, true, true) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第五十条　违反本条例第二十五条第二款规定，无《植物检疫证书》或者货证不符运递应检物品的，由县级以上人民政府林业行政主管部门所属的林检机构责令承运人改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_60c97001bf12_50 := inBand 100000 500000
theorem rule_60c97001bf12_50 (fen : Nat) :
    check_60c97001bf12_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_60c97001bf12_50 99999, check_60c97001bf12_50 100000, check_60c97001bf12_50 500000, check_60c97001bf12_50 500001) =
    (false, true, true, false) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第五十一条　违反本条例第二十六条第二款规定，施工单位未及时回收或者销毁松木材料，或者随意弃置的，由县级以上人民政府林业行政主管部门所属的林检机构责令限期回收或者销毁；拒不回收或者销毁的，处一万元以上五万元以下罚款；造成疫情扩散的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_60c97001bf12_51 := inBand 1000000 5000000
theorem rule_60c97001bf12_51 (fen : Nat) :
    check_60c97001bf12_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_60c97001bf12_51 999999, check_60c97001bf12_51 1000000, check_60c97001bf12_51 5000000, check_60c97001bf12_51 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第五十三条　违反本条例第三十五条第三款规定，疫木利用不符合安全定点利用管理规定的，由县级以上人民政府林业行政主管部门责令改正，没收违法所得；拒不改正或者造成疫木流失的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_60c97001bf12_53 := inBand 1000000 5000000
theorem rule_60c97001bf12_53 (fen : Nat) :
    check_60c97001bf12_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_60c97001bf12_53 999999, check_60c97001bf12_53 1000000, check_60c97001bf12_53 5000000, check_60c97001bf12_53 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第十二条　林权初始登记、变更登记、注销登记，县级以上人民政府应当自不动产登记机构受理之日起二个月内，对符合条件的颁发或者变更、注销林权证。
林权抵押登记，县级以上人民政府不动产登记机构应当自受理之日起十个工作日内，对符合条件的办理抵押登记，在林权证上附注，并向抵押权人出具他项权证书。
抵押合同期满或者抵押人与抵押权人协商同意提前解除抵押合同的，双方应当向原登记机关办理注销登记。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_bad1e7055965_12 := remaining .workday 10
theorem rule_bad1e7055965_12 (used : Nat) :
    (∃ r : Int, check_bad1e7055965_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bad1e7055965_12 .workday 9, check_bad1e7055965_12 .workday 10, check_bad1e7055965_12 .workday 11, check_bad1e7055965_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第十八条　有下列情形之一的，不得进行林权流转：
（一）依法抵押，未经抵押权人同意的；
（二）采伐迹地未完成更新造林任务的，或者未明确更新造林责任的；
（三）法律、行政法规规定其他不宜流转的。
任一情形 · 「有下列情形之一的，不得进行林权流转：」
-/
def check_bad1e7055965_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bad1e7055965_18 (x1 x2 x3 : Bool) :
    check_bad1e7055965_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bad1e7055965_18, and_assoc]
example : (check_bad1e7055965_18 false false false, check_bad1e7055965_18 false false true, check_bad1e7055965_18 true false false) =
    (false, true, true) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第三十三条　林权争议处理机构应当自收到申请之日起三个工作日内进行审查，对不符合规定的林权争议处理申请，决定不予受理，并说明理由，书面告知申请人；对符合规定但不属于本机关受理的林权争议处理申请，应当告知申请人向有关机关提出。
除前款规定外，林权争议处理申请自林权争议处理机构收到之日起即为受理。
林权争议处理机构无正当理由不受理林权争议处理申请的，上级行政机关应当责令其受理；必要时，上级行政机关可以直接受理。
工作日数余量 · 「自收到申请之日起三个工作日内」
-/
def check_bad1e7055965_33 := remaining .workday 3
theorem rule_bad1e7055965_33 (used : Nat) :
    (∃ r : Int, check_bad1e7055965_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bad1e7055965_33 .workday 2, check_bad1e7055965_33 .workday 3, check_bad1e7055965_33 .workday 4, check_bad1e7055965_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第十八条　林长违反本条例，有下列情形之一的，依法给予处分：
（一）未按规定履行职责，导致责任区内发生损害林业资源重大责任事故的；
（二）无正当理由，未落实约谈提出的整改要求和整改措施的；
（三）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「林长违反本条例，有下列情形之一的，依法给予处分：」
-/
def check_9cdf638a6ef6_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9cdf638a6ef6_18 (x1 x2 x3 : Bool) :
    check_9cdf638a6ef6_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9cdf638a6ef6_18, and_assoc]
example : (check_9cdf638a6ef6_18 false false false, check_9cdf638a6ef6_18 false false true, check_9cdf638a6ef6_18 true false false) =
    (false, true, true) := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第十九条　林长会议成员单位、林长制办事机构有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按规定履行监督检查或者处理、查处职责的；
（二）无正当理由，未落实整改要求和整改措施的。
任一情形 · 「林长会议成员单位、林长制办事机构有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_9cdf638a6ef6_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9cdf638a6ef6_19 (x1 x2 : Bool) :
    check_9cdf638a6ef6_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9cdf638a6ef6_19]
example : (check_9cdf638a6ef6_19 false false, check_9cdf638a6ef6_19 false true, check_9cdf638a6ef6_19 true false) =
    (false, true, true) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第十二条　申请设立省级森林公园，应当具备下列条件：
（一）符合本省森林公园发展规划；
（二）面积在100公顷以上，森林覆盖率70%以上；
（三）森林风景资源质量等级达到国家森林公园风景资源质量等级评定二级以上标准；
（四）森林、林木、林地权属清楚，林地界线明确；
（五）管理和经营机构健全，职责和制度明确，并具备相应的技术和管理人员；
（六）法律、法规规定的其他条件。
全部条件 · 「申请设立省级森林公园，应当具备下列条件：」
-/
def check_e7ee7db05ead_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_e7ee7db05ead_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e7ee7db05ead_12 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_e7ee7db05ead_12, and_assoc]
example : (check_e7ee7db05ead_12 true true true true true true, check_e7ee7db05ead_12 true true true true true false, check_e7ee7db05ead_12 false true true true true true) =
    (true, false, false) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十二条　违反本条例第九条规定，未经批准，使用森林公园名称从事经营活动的，由县级以上人民政府林业行政主管部门责令限期改正，没收违法所得；逾期不改正的，可以处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_e7ee7db05ead_42 := inBand 1000000 3000000
theorem rule_e7ee7db05ead_42 (fen : Nat) :
    check_e7ee7db05ead_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e7ee7db05ead_42 999999, check_e7ee7db05ead_42 1000000, check_e7ee7db05ead_42 3000000, check_e7ee7db05ead_42 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十四条　违反本条例第十九条规定，在施工中未采取保护措施，造成景观植被、山体和水体破坏的，由县级以上人民政府有关行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可处以2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_e7ee7db05ead_44 := inBand 2000000 10000000
theorem rule_e7ee7db05ead_44 (fen : Nat) :
    check_e7ee7db05ead_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e7ee7db05ead_44 1999999, check_e7ee7db05ead_44 2000000, check_e7ee7db05ead_44 10000000, check_e7ee7db05ead_44 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业行政主管部门按照下列规定给予处罚：
（一）采伐、损毁和擅自移植森林公园内古树名木的，责令采取补救措施或者赔偿损失，没收古树名木，并处以古树名木价值2倍以上5倍以下的罚款；
（二）在森林公园内的林木、公共设施上涂写、刻划的，责令采取补救措施，可处以100元以上500元以下的罚款；
（三）擅自采挖森林公园内花草、林木、种籽和药材的，责令改正；情节严重的，处以所采挖花草、林木、种籽和药材价值2倍以上5倍以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府林业行政主管部门按照下列规定给予处罚：」
-/
def check_e7ee7db05ead_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e7ee7db05ead_45 (x1 x2 x3 : Bool) :
    check_e7ee7db05ead_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e7ee7db05ead_45, and_assoc]
example : (check_e7ee7db05ead_45 false false false, check_e7ee7db05ead_45 false false true, check_e7ee7db05ead_45 true false false) =
    (false, true, true) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十六条　违反本条例第三十七条规定，森林公园经营者未在危险地段和游客可能遭受伤害的区域设置安全保护设施或者警示标识的，由县级以上人民政府林业行政主管部门责令限期改正；逾期不改正的，可以处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_e7ee7db05ead_46 := inBand 500000 1000000
theorem rule_e7ee7db05ead_46 (fen : Nat) :
    check_e7ee7db05ead_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e7ee7db05ead_46 499999, check_e7ee7db05ead_46 500000, check_e7ee7db05ead_46 1000000, check_e7ee7db05ead_46 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十八条　本条例自2007年3 月1 日起施行。
施行日 · 「本条例自2007年3月1日起施行。」
-/
def check_e7ee7db05ead_48 := reached 20070301
theorem rule_e7ee7db05ead_48 (d : Nat) (h : check_e7ee7db05ead_48 d) (later : Nat) (le : d ≤ later) :
    check_e7ee7db05ead_48 later := reached_later h le
example : ¬ check_e7ee7db05ead_48 20070228 ∧ check_e7ee7db05ead_48 20070301 := by
  unfold check_e7ee7db05ead_48 reached
  decide

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文
第四十七条　有下列行为之一的，由有关主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）违反本条例第十六条、第十八条规定，拒不接收能适应普通学校学习生活的残疾学生入学，或者拒绝接收符合国家规定录取要求的残疾学生的；
（二）违反本条例第二十八条规定，用人单位在福利待遇、晋职晋级、职称评定、社会保险等方面未给予残疾职工与其他职工享受同等待遇的。
任一情形 · 「有下列行为之一的，由有关主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_37b92f9c4313_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_37b92f9c4313_47 (x1 x2 : Bool) :
    check_37b92f9c4313_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_37b92f9c4313_47]
example : (check_37b92f9c4313_47 false false, check_37b92f9c4313_47 false true, check_37b92f9c4313_47 true false) =
    (false, true, true) := by decide

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文
第三十八条　本条例自2012年10月1日起施行。
施行日 · 「本条例自2012年10月1日起施行。」
-/
def check_0c2e78fc951c_38 := reached 20121001
theorem rule_0c2e78fc951c_38 (d : Nat) (h : check_0c2e78fc951c_38 d) (later : Nat) (le : d ≤ later) :
    check_0c2e78fc951c_38 later := reached_later h le
example : ¬ check_0c2e78fc951c_38 20120930 ∧ check_0c2e78fc951c_38 20121001 := by
  unfold check_0c2e78fc951c_38 reached
  decide

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文
第三十三条　违反本条例第三十一条第三款规定，进行气候可行性论证时，使用不符合国家气象技术标准的气象资料的，由县级以上气象主管机构责令改正，并可以处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_5c471251fbd6_33 := inBand 3000000 5000000
theorem rule_5c471251fbd6_33 (fen : Nat) :
    check_5c471251fbd6_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_5c471251fbd6_33 2999999, check_5c471251fbd6_33 3000000, check_5c471251fbd6_33 5000000, check_5c471251fbd6_33 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文
第三十三条　违反本条例第二十二条、第二十三条第二款规定，有下列行为之一的，由气象主管机构按照权限责令改正，给予警告，可以并处五千元以上二万元以下的罚款：
（一）非法向社会发布灾害性天气预报、警报和气象灾害预警信号的；
（二）广播、电视、报纸、网站等媒体以及通信运行企业向社会传播灾害性天气预报、警报和气象灾害预警信号，不使用气象主管机构所属气象台站提供的适时气象信息的。
任一情形 · 「违反本条例第二十二条、第二十三条第二款规定，有下列行为之一的，由气象主管机构按照权限责令改正，给予警告，可以并处五千元以上二万元以下的罚款：」
-/
def check_bbd810c42320_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bbd810c42320_33 (x1 x2 : Bool) :
    check_bbd810c42320_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bbd810c42320_33]
example : (check_bbd810c42320_33 false false, check_bbd810c42320_33 false true, check_bbd810c42320_33 true false) =
    (false, true, true) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第十五条　船员应当遵守《中华人民共和国船员条例》规定，并不得有下列行为：
（一）驾驶不具备载客条件的船舶载运旅客；
（二）超限、超载、超速、超越航线或者航区驾驶船舶；
（三）在浓雾、暴雨、大风和其他达不到适航要求的条件下航行、作业；
（四）在不具备夜航的条件下夜间航行；
（五）在船在岗工作期间饮酒、服用国家管制的精神药品或者麻醉药品。
禁止行为 · 「船员应当遵守《中华人民共和国船员条例》规定，并不得有下列行为：」
-/
def check_43af8a84b3e8_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43af8a84b3e8_15 (x1 x2 x3 x4 x5 : Bool) :
    check_43af8a84b3e8_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43af8a84b3e8_15, and_assoc]
example : (check_43af8a84b3e8_15 false false false false false, check_43af8a84b3e8_15 false false false false true, check_43af8a84b3e8_15 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第二十二条　渡口经营人应当按照核定的渡船装载定额和规定的技术规范渡运，不得指使、强令船员违章操作。
有下列情形之一的，禁止渡运：
（一）非汽车渡船载运汽车、拖拉机的；
（二）机动渡船未配备人力助航工具的；
（三）未按照规定配备适任船员的；
（四）未按照规定配备救生、消防设备的；
（五）旅客与危险物品混载的；
（六）载运超限、超载车辆的；
（七）达不到适航要求条件的。
任一情形 · 「有下列情形之一的，禁止渡运：」
-/
def check_43af8a84b3e8_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_43af8a84b3e8_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_43af8a84b3e8_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_43af8a84b3e8_22, and_assoc]
example : (check_43af8a84b3e8_22 false false false false false false false, check_43af8a84b3e8_22 false false false false false false true, check_43af8a84b3e8_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第三十条　海事管理机构应当在立案之日起三个月内完成事故调查、取证；期限内不能完成的，经上一级海事管理机构批准可以延长三十日。但事故调查必须经过沉船沉物打捞、探摸，或者需要等待有关当事人员核实情况的时间不计算在内。
海事管理机构应当在水上交通事故调查、取证结束后三十日内，依据调查事实和证据作出调查结论，并书面告知水上交通事故当事人。
日数余量 · 「三十日内」
-/
def check_43af8a84b3e8_30 := remaining .day 30
theorem rule_43af8a84b3e8_30 (used : Nat) :
    (∃ r : Int, check_43af8a84b3e8_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_43af8a84b3e8_30 .day 29, check_43af8a84b3e8_30 .day 30, check_43af8a84b3e8_30 .day 31, check_43af8a84b3e8_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第三十九条　违反本条例第四条第一款、第六条、第三十三条第二款规定，各级人民政府和有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和直接责任人员依法给予处分：
（一）未建立水上交通安全管理责任制的；
（二）未制定应急预案或者未开展应急演练的；
（三）未定期组织对渡口和渡运安全检查的。
任一情形 · 「违反本条例第四条第一款、第六条、第三十三条第二款规定，各级人民政府和有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和直接责任人员依法给予处分：」
-/
def check_43af8a84b3e8_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_43af8a84b3e8_39 (x1 x2 x3 : Bool) :
    check_43af8a84b3e8_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_43af8a84b3e8_39, and_assoc]
example : (check_43af8a84b3e8_39 false false false, check_43af8a84b3e8_39 false false true, check_43af8a84b3e8_39 true false false) =
    (false, true, true) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第四十一条　违反本条例第十一条第二款规定，在航道内流动加油（气）的，由海事管理机构责令改正，没收违法所得，并可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_43af8a84b3e8_41 := inBand 200000 1000000
theorem rule_43af8a84b3e8_41 (fen : Nat) :
    check_43af8a84b3e8_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_43af8a84b3e8_41 199999, check_43af8a84b3e8_41 200000, check_43af8a84b3e8_41 1000000, check_43af8a84b3e8_41 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第四十三条　违反本条例第十五条第一项规定的，由海事管理机构责令改正，处二万元以上十万以下罚款，可以对责任船员给予暂扣适任证书或者其他适任证件六个月以上直至吊销船员适任证书或者其他适任证件。
违反本条例第十五条第二项、第三项、第四项、第五项规定的，由海事管理机构责令改正，处五千元以上三万元以下罚款；情节严重的，禁止船舶进出港口或者责令停航，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_43af8a84b3e8_43 := inBand 500000 3000000
theorem rule_43af8a84b3e8_43 (fen : Nat) :
    check_43af8a84b3e8_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_43af8a84b3e8_43 499999, check_43af8a84b3e8_43 500000, check_43af8a84b3e8_43 3000000, check_43af8a84b3e8_43 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第四十八条　本条例自2014年3月1日起施行。
施行日 · 「本条例自2014年3月1日起施行。」
-/
def check_43af8a84b3e8_48 := reached 20140301
theorem rule_43af8a84b3e8_48 (d : Nat) (h : check_43af8a84b3e8_48 d) (later : Nat) (le : d ≤ later) :
    check_43af8a84b3e8_48 later := reached_later h le
example : ¬ check_43af8a84b3e8_48 20140228 ∧ check_43af8a84b3e8_48 20140301 := by
  unfold check_43af8a84b3e8_48 reached
  decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第二十九条　违反本条例第十五条规定，未经批准擅自改变水工程原设计功能的，责令停止违法行为，采取补救措施；情节严重的，可处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_8c4a1da34f05_29 := inBand 1000000 3000000
theorem rule_8c4a1da34f05_29 (fen : Nat) :
    check_8c4a1da34f05_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8c4a1da34f05_29 999999, check_8c4a1da34f05_29 1000000, check_8c4a1da34f05_29 3000000, check_8c4a1da34f05_29 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第三十一条　违反本条例第二十条第一款规定的，责令停止违法行为，限期补办有关手续，逾期不补办或者补办未被批准的，责令限期拆除相关设施；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
违反本条例第二十条第一款规定，在长江流域内非法侵占长江流域河湖水域，或者违法利用、占用河湖岸线的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8c4a1da34f05_31 := inBand 1000000 10000000
theorem rule_8c4a1da34f05_31 (fen : Nat) :
    check_8c4a1da34f05_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8c4a1da34f05_31 999999, check_8c4a1da34f05_31 1000000, check_8c4a1da34f05_31 10000000, check_8c4a1da34f05_31 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第三十二条　违反本条例第二十六条第一款第一项至第四项规定的，责令停止违法行为，限期拆除违法建筑、清除障碍或者采取其他补救措施；逾期不拆除、不清障的，强行拆除、清障，所需费用由违法单位或者个人负担，并处以五万元以下的罚款；有违法所得的，没收违法所得。
在长江流域内违法本条例第二十六条第一款第一项至第四项规定，在长江流域内非法侵占长江流域河湖水域，或者违法利用、占用河湖岸线的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
违反本条例第二十六条第一款第五项、第二款规定的，责令停止违法行为，采取其他补救措施，并处以一万元以上五万元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
违反本条例第二十六条第一款第六项规定的，按照水污染防治法律法规的规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8c4a1da34f05_32 := inBand 1000000 5000000
theorem rule_8c4a1da34f05_32 (fen : Nat) :
    check_8c4a1da34f05_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c4a1da34f05_32 999999, check_8c4a1da34f05_32 1000000, check_8c4a1da34f05_32 5000000, check_8c4a1da34f05_32 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第二十一条　 
县级以上人民政府水行政主管部门应当根据经济社会发展需要，会同有关部门组织相关单位开展水资源调查评价工作。
从事水文、水资源调查评价的单位，应当具备下列条件：
（一）具有法人资格和固定的工作场所；
（二）具有与所从事水文活动相适应的专业技术人员；
（三）具有与所从事水文活动相适应的专业技术装备；
（四）具有健全的管理制度；
（五）符合国务院水行政主管部门规定的其他条件。
全部条件 · 「从事水文、水资源调查评价的单位，应当具备下列条件：」
-/
def check_bca1ff00ceb9_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_bca1ff00ceb9_21 (x1 x2 x3 x4 x5 : Bool) :
    check_bca1ff00ceb9_21 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_bca1ff00ceb9_21, and_assoc]
example : (check_bca1ff00ceb9_21 true true true true true, check_bca1ff00ceb9_21 true true true true false, check_bca1ff00ceb9_21 false true true true true) =
    (true, false, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第三十五条　违反本条例第十九条第二款规定，非法向社会发布水文情报预报，造成严重经济损失和不良影响的，由县级以上人民政府水行政主管部门责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bca1ff00ceb9_35 := inBand 1000000 5000000
theorem rule_bca1ff00ceb9_35 (fen : Nat) :
    check_bca1ff00ceb9_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bca1ff00ceb9_35 999999, check_bca1ff00ceb9_35 1000000, check_bca1ff00ceb9_35 5000000, check_bca1ff00ceb9_35 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第三十六条　 违反本条例第二十一条第二款规定，不具备法定条件从事水文活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bca1ff00ceb9_36 := inBand 5000000 10000000
theorem rule_bca1ff00ceb9_36 (fen : Nat) :
    check_bca1ff00ceb9_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bca1ff00ceb9_36 4999999, check_bca1ff00ceb9_36 5000000, check_bca1ff00ceb9_36 10000000, check_bca1ff00ceb9_36 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第四十一条　 违反本条例规定，有下列行为之一，尚未构成犯罪的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）错报水文监测信息造成严重经济损失的；
（二）汛期漏报、迟报水文监测信息的；
（三）擅自发布水文情报预报的；
（四）丢失、毁坏、伪造水文监测资料的；
（五）擅自转让、转借水文监测资料的；
（六）不依法履行职责的其他行为。
任一情形 · 「违反本条例规定，有下列行为之一，尚未构成犯罪的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_bca1ff00ceb9_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bca1ff00ceb9_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bca1ff00ceb9_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bca1ff00ceb9_41, and_assoc]
example : (check_bca1ff00ceb9_41 false false false false false false, check_bca1ff00ceb9_41 false false false false false true, check_bca1ff00ceb9_41 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二十二条　申请经营载客十二人以上的水路旅客运输、货物运输以及水路运输辅助业务的，应当符合国家规定的条件。
申请经营载客十二人及以下的客运船舶运输（以下简称小型客船运输）的，应当符合下列条件：
（一）取得企业法人资格；
（二）自有总客位五十个以上的安全适航船舶；
（三）具备船舶停靠、乘客上下船所必需的安全和服务设施、设备；
（四）管理层中专职负责安全管理工作的人员应当持有船长或者轮机长适任证书和客船特殊培训合格证，与企业签订一年以上劳动合同，且在合同期限内不得在其他企业兼职；
（五）国家规定的从事客运船舶运输的其他条件。
全部条件 · 「申请经营载客十二人及以下的客运船舶运输（以下简称小型客船运输）的，应当符合下列条件：」
-/
def check_ecdabc431c35_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ecdabc431c35_22 (x1 x2 x3 x4 x5 : Bool) :
    check_ecdabc431c35_22 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ecdabc431c35_22, and_assoc]
example : (check_ecdabc431c35_22 true true true true true, check_ecdabc431c35_22 true true true true false, check_ecdabc431c35_22 false true true true true) =
    (true, false, false) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二十三条　禁止下列小型客船运输行为：
（一）未经批准，擅自从事客运业务；
（二）小型客船运输经营者超越经营范围、超越航区和航线从事客运业务；
（三）小型客船运输经营者使用未取得船舶营运证件的船舶从事客运业务。
禁止行为 · 「禁止下列小型客船运输行为：」
-/
def check_ecdabc431c35_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ecdabc431c35_23 (x1 x2 x3 : Bool) :
    check_ecdabc431c35_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ecdabc431c35_23, and_assoc]
example : (check_ecdabc431c35_23 false false false, check_ecdabc431c35_23 false false true, check_ecdabc431c35_23 true false false) =
    (false, true, true) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二十四条　申请从事省内水路运输、省际普通货船运输、国内船舶管理业务经营许可的，应当向设区的市水路运输管理机构提交符合国务院《国内水路运输管理条例》和本条例规定条件的相关材料。
设区的市水路运输管理机构应当自受理申请之日起二十个工作日内审查完毕，作出许可或者不予许可的决定。予以许可的，向水路运输业务申请人发放水路运输业务经营许可证件，并为申请人投入运营的船舶配发船舶营运证件；向船舶管理业务申请人发放船舶管理业务经营许可证件。不予许可的，应当书面通知申请人并说明理由。
省际客船运输、省际危险品船运输以及国务院国有资产监督管理机构履行出资人职责的水路运输企业及其控股公司的经营许可，按照国务院交通运输主管部门规定的程序办理。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_ecdabc431c35_24 := remaining .workday 20
theorem rule_ecdabc431c35_24 (used : Nat) :
    (∃ r : Int, check_ecdabc431c35_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_ecdabc431c35_24 .workday 19, check_ecdabc431c35_24 .workday 20, check_ecdabc431c35_24 .workday 21, check_ecdabc431c35_24 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二十五条　水路运输经营者、国内船舶管理业务经营者需要延续依法取得的行政许可的，应当在该许可有效期届满三十日前向原许可机关提出申请。原许可机关应当在该许可有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。
前款规定的经营者终止经营的，应当自终止经营之日起十五个工作日内到原许可机关办理注销许可手续，交回经营许可证件、船舶营运证件。
工作日数余量 · 「自终止经营之日起十五个工作日内」
-/
def check_ecdabc431c35_25 := remaining .workday 15
theorem rule_ecdabc431c35_25 (used : Nat) :
    (∃ r : Int, check_ecdabc431c35_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ecdabc431c35_25 .workday 14, check_ecdabc431c35_25 .workday 15, check_ecdabc431c35_25 .workday 16, check_ecdabc431c35_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第四十条　县级以上水路运输管理机构应当建立投诉举报制度，公布投诉举报电话、信箱和电子邮件地址，及时受理公众的投诉举报。对属于本机构权限范围的，应当在二十个工作日内处理；对不属于本机构权限范围的，应当移交有权处理的部门并告知投诉举报人。
工作日数余量 · 「二十个工作日内」
-/
def check_ecdabc431c35_40 := remaining .workday 20
theorem rule_ecdabc431c35_40 (used : Nat) :
    (∃ r : Int, check_ecdabc431c35_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_ecdabc431c35_40 .workday 19, check_ecdabc431c35_40 .workday 20, check_ecdabc431c35_40 .workday 21, check_ecdabc431c35_40 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第四十三条　违反本条例规定，县级以上人民政府交通运输主管部门、水路运输管理机构的工作人员有下列行为之一的，依法给予处分：
（一）参与或者变相参与水路运输及水路运输辅助业务经营活动的；
（二）发现违法行为未及时查处的；
（三）对投诉举报应当移交有权处理部门未移交的；
（四）违反规定拦截、检查正在行驶的船舶的；
（五）违法扣留船舶，违法发放或者扣留船舶营运证件的；
（六）索取、收受他人财物或者谋取其他利益的；
（七）有其他滥用职权、玩忽职守、徇私舞弊情形的。
任一情形 · 「违反本条例规定，县级以上人民政府交通运输主管部门、水路运输管理机构的工作人员有下列行为之一的，依法给予处分：」
-/
def check_ecdabc431c35_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ecdabc431c35_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ecdabc431c35_43 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ecdabc431c35_43, and_assoc]
example : (check_ecdabc431c35_43 false false false false false false false, check_ecdabc431c35_43 false false false false false false true, check_ecdabc431c35_43 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第四十四条　违反本条例第二十三条规定，有下列情形之一的，由县级以上水路运输管理机构责令停止经营，没收违法所得，并处二千元以上一万元以下的罚款：
（一）未经批准，擅自从事客运业务的；
（二）小型客船运输经营者超越经营范围、超越航区和航线从事客运业务的；
（三）小型客船运输经营者使用未取得船舶营运证件的船舶从事客运业务的。
任一情形 · 「违反本条例第二十三条规定，有下列情形之一的，由县级以上水路运输管理机构责令停止经营，没收违法所得，并处二千元以上一万元以下的罚款：」
-/
def check_ecdabc431c35_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ecdabc431c35_44 (x1 x2 x3 : Bool) :
    check_ecdabc431c35_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ecdabc431c35_44, and_assoc]
example : (check_ecdabc431c35_44 false false false, check_ecdabc431c35_44 false false true, check_ecdabc431c35_44 true false false) =
    (false, true, true) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第四十六条　违反本条例第三十四条规定，水路运输辅助业务经营者为无运输经营资格或者超越经营范围的经营者及其船舶提供服务的，由县级以上水路运输管理机构责令改正，处二千元以上一万元以下的罚款；一年内累计三次以上的，处一万元以上三万以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ecdabc431c35_46 := inBand 200000 1000000
theorem rule_ecdabc431c35_46 (fen : Nat) :
    check_ecdabc431c35_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ecdabc431c35_46 199999, check_ecdabc431c35_46 200000, check_ecdabc431c35_46 1000000, check_ecdabc431c35_46 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第八条　货运源头单位不得有下列行为：
（一）超限超载装载货物；
（二）为无号牌或者无车辆行驶证、营运证的货运车辆装载货物；
（三）为未提供从业资格证的人员驾驶的货运车辆装载货物；
（四）为超限超载的货运车辆提供虚假装载证明。
禁止行为 · 「货运源头单位不得有下列行为：」
-/
def check_63873c4e4175_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_63873c4e4175_8 (x1 x2 x3 x4 : Bool) :
    check_63873c4e4175_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_63873c4e4175_8, and_assoc]
example : (check_63873c4e4175_8 false false false false, check_63873c4e4175_8 false false false true, check_63873c4e4175_8 true false false false) =
    (false, true, true) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第二十条　超限超载货运车辆需要固定超限超载检测站点、公路稽查站协助卸载或者保管货物的，承运人应当支付必要的劳务或者保管费用。
承运人应当在十日内对卸载的货物进行处置，逾期不处置的，依照国家和省有关规定处理。
日数余量 · 「十日内」
-/
def check_63873c4e4175_20 := remaining .day 10
theorem rule_63873c4e4175_20 (used : Nat) :
    (∃ r : Int, check_63873c4e4175_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_63873c4e4175_20 .day 9, check_63873c4e4175_20 .day 10, check_63873c4e4175_20 .day 11, check_63873c4e4175_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第三十四条　本条例自2014年6月1日起施行。
施行日 · 「本条例自2014年6月1日起施行。」
-/
def check_63873c4e4175_34 := reached 20140601
theorem rule_63873c4e4175_34 (d : Nat) (h : check_63873c4e4175_34 d) (later : Nat) (le : d ≤ later) :
    check_63873c4e4175_34 later := reached_later h le
example : ¬ check_63873c4e4175_34 20140531 ∧ check_63873c4e4175_34 20140601 := by
  unfold check_63873c4e4175_34 reached
  decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第十六条　人民法院、人民检察院、公安机关办理刑事案件，发现有《中华人民共和国法律援助法》第二十五条第一款和第二十八条规定情形的，应当自发现之日起三日内通知法律援助机构指派律师。人民法院决定开庭审理的，除适用简易程序或者速裁程序审理的以外，应当在开庭十五日前将相关法律文书送达法律援助机构。
日数余量 · 「自发现之日起三日内」
-/
def check_fedb2f4f837a_16 := remaining .day 3
theorem rule_fedb2f4f837a_16 (used : Nat) :
    (∃ r : Int, check_fedb2f4f837a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fedb2f4f837a_16 .day 2, check_fedb2f4f837a_16 .day 3, check_fedb2f4f837a_16 .day 4, check_fedb2f4f837a_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第十七条　被羁押的犯罪嫌疑人、被告人、服刑人员，以及强制隔离戒毒人员等提出法律援助申请的，办案机关、监管场所应当在二十四小时内将申请转交法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助将申请法律援助所需的相关证件和证明材料提供给法律援助机构。
日数余量 · 「三日内」
-/
def check_fedb2f4f837a_17 := remaining .day 3
theorem rule_fedb2f4f837a_17 (used : Nat) :
    (∃ r : Int, check_fedb2f4f837a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fedb2f4f837a_17 .day 2, check_fedb2f4f837a_17 .day 3, check_fedb2f4f837a_17 .day 4, check_fedb2f4f837a_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二十二条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。
对符合法律援助条件的，应当决定给予法律援助，并制作给予法律援助决定书；对不符合法律援助条件的，应当决定不予法律援助，并制作不予法律援助决定书。不予法律援助决定书应当载明不予法律援助的理由以及申请人提出异议的途径和方式。
申请人补正材料、作出说明所需的时间，法律援助机构请求异地法律援助机构协作核查的时间，不计入审查期限。
日数余量 · 「自收到法律援助申请之日起七日内」
-/
def check_fedb2f4f837a_22 := remaining .day 7
theorem rule_fedb2f4f837a_22 (used : Nat) :
    (∃ r : Int, check_fedb2f4f837a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fedb2f4f837a_22 .day 6, check_fedb2f4f837a_22 .day 7, check_fedb2f4f837a_22 .day 8, check_fedb2f4f837a_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二十六条　除《中华人民共和国法律援助法》规定的终止法律援助的情形外，有下列情形之一的，法律援助机构应当作出终止法律援助的决定：
（一）受援人不履行规定义务导致法律援助事项无法办理；
（二）受援人失去联系或者死亡，无法继续为其提供法律援助。
任一情形 · 「除《中华人民共和国法律援助法》规定的终止法律援助的情形外，有下列情形之一的，法律援助机构应当作出终止法律援助的决定：」
-/
def check_fedb2f4f837a_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fedb2f4f837a_26 (x1 x2 : Bool) :
    check_fedb2f4f837a_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fedb2f4f837a_26]
example : (check_fedb2f4f837a_26 false false, check_fedb2f4f837a_26 false true, check_fedb2f4f837a_26 true false) =
    (false, true, true) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二十八条　法律援助人员在法律援助过程中有下列情形之一的，法律援助机构应当更换法律援助人员，司法行政等有关部门应当依法予以处理：
（一）拖延办理法律援助事项；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助事项中知悉的国家秘密、商业秘密和个人隐私；
（四）向受援人索要、收取财物或者谋取其他不正当利益；
（五）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（六）与他人恶意串通侵害受援人合法权益；
（七）法律法规规定的其他情形。
任一情形 · 「法律援助人员在法律援助过程中有下列情形之一的，法律援助机构应当更换法律援助人员，司法行政等有关部门应当依法予以处理：」
-/
def check_fedb2f4f837a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fedb2f4f837a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fedb2f4f837a_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fedb2f4f837a_28, and_assoc]
example : (check_fedb2f4f837a_28 false false false false false false false, check_fedb2f4f837a_28 false false false false false false true, check_fedb2f4f837a_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二十九条　法律援助案件有下列情形之一的，法律援助人员应当及时向法律援助机构报告：
（一）刑事法律援助案件的受援人拒绝其辩护或者代理；
（二）有依法应当终止法律援助情形；
（三）主要证据认定、适用法律等方面存在重大异议；
（四）发现与本案存在利害关系或者因客观原因无法继续承办案件；
（五）可能涉及群体性事件；
（六）可能有重大社会影响；
（七）其他复杂、疑难情形。
任一情形 · 「法律援助案件有下列情形之一的，法律援助人员应当及时向法律援助机构报告：」
-/
def check_fedb2f4f837a_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fedb2f4f837a_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fedb2f4f837a_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fedb2f4f837a_29, and_assoc]
example : (check_fedb2f4f837a_29 false false false false false false false, check_fedb2f4f837a_29 false false false false false false true, check_fedb2f4f837a_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第三十三条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_fedb2f4f837a_33 := reached 20250701
theorem rule_fedb2f4f837a_33 (d : Nat) (h : check_fedb2f4f837a_33 d) (later : Nat) (le : d ≤ later) :
    check_fedb2f4f837a_33 later := reached_later h le
example : ¬ check_fedb2f4f837a_33 20250630 ∧ check_fedb2f4f837a_33 20250701 := by
  unfold check_fedb2f4f837a_33 reached
  decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第二十条　招标和政府采购的测绘地理信息项目，承包单位应当在合同签订之日起十五个工作日内，向测绘地理信息项目所在地自然资源主管部门备案登记；测绘地理信息项目分包的，应当附具分包合同文本复印件。
工作日数余量 · 「十五个工作日内」
-/
def check_90df118e1e40_20 := remaining .workday 15
theorem rule_90df118e1e40_20 (used : Nat) :
    (∃ r : Int, check_90df118e1e40_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_90df118e1e40_20 .workday 14, check_90df118e1e40_20 .workday 15, check_90df118e1e40_20 .workday 16, check_90df118e1e40_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第三十六条　违反本条例规定，县级以上人民政府自然资源等有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员，依法给予处分：
（一）未依法实施行政许可的；
（二）发现违法行为或者接到对违法行为的举报后，未按照规定处理的；
（三）利用职务上的便利收受他人财物的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，县级以上人民政府自然资源等有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_90df118e1e40_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_90df118e1e40_36 (x1 x2 x3 x4 : Bool) :
    check_90df118e1e40_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_90df118e1e40_36, and_assoc]
example : (check_90df118e1e40_36 false false false false, check_90df118e1e40_36 false false false true, check_90df118e1e40_36 true false false false) =
    (false, true, true) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第三十七条　违反本条例第二十五条规定，擅自发布本省行政区域内重要地理信息数据的，由县级以上人民政府自然资源主管部门责令改正，给予警告，可以并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_90df118e1e40_37 := inBand 2000000 10000000
theorem rule_90df118e1e40_37 (fen : Nat) :
    check_90df118e1e40_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_90df118e1e40_37 1999999, check_90df118e1e40_37 2000000, check_90df118e1e40_37 10000000, check_90df118e1e40_37 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第十五条　经营者提供商品或者服务，应当尊重消费者的人格尊严，不得有下列行为：
（一）恐吓、侮辱或者诽谤消费者；
（二）非法检查消费者的身体及其携带的物品；
（三）限制消费者人身自由；
（四）毁损消费者具有人格象征意义的特定纪念物品。
禁止行为 · 「经营者提供商品或者服务，应当尊重消费者的人格尊严，不得有下列行为：」
-/
def check_eb3019d1c5c5_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb3019d1c5c5_15 (x1 x2 x3 x4 : Bool) :
    check_eb3019d1c5c5_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb3019d1c5c5_15, and_assoc]
example : (check_eb3019d1c5c5_15 false false false false, check_eb3019d1c5c5_15 false false false true, check_eb3019d1c5c5_15 true false false false) =
    (false, true, true) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第二十二条　经营者提供的商品或者服务不符合质量要求的，消费者可以依照国家和本省规定、与经营者的约定退货，或者要求经营者履行更换、修理、重作等义务。没有规定、约定的，消费者可以自收到商品之日起七日内退货；七日后符合法定解除合同解除条件的，消费者可以及时退货，不符合法定解除合同条件的，可以要求经营者履行更换、修理、重作等义务。
日数余量 · 「自收到商品之日起七日内」
-/
def check_eb3019d1c5c5_22 := remaining .day 7
theorem rule_eb3019d1c5c5_22 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eb3019d1c5c5_22 .day 6, check_eb3019d1c5c5_22 .day 7, check_eb3019d1c5c5_22 .day 8, check_eb3019d1c5c5_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第二十三条　商品的包修理期限不少于三十日。商品房、汽车等商品，国家和省对其包修理期限另有规定的，从其规定，消费者与经营者对商品的包修理期限另有约定的，从其约定。
经营者履行修理责任的，应当向消费者出具修理记录。商品修理应当自收到商品之日起二十日内完成。无正当理由，到期未完成修理的，经营者应当负责退货或者更换。
日数余量 · 「自收到商品之日起二十日内」
-/
def check_eb3019d1c5c5_23 := remaining .day 20
theorem rule_eb3019d1c5c5_23 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb3019d1c5c5_23 .day 19, check_eb3019d1c5c5_23 .day 20, check_eb3019d1c5c5_23 .day 21, check_eb3019d1c5c5_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第三十七条　商品房买卖合同签订前，消费者放弃购买的，商品房开发经营者应当全额退还预收的费用。
商品房所在住宅小区规划、设计变更的，商品房开发经营者应当在批准变更之日起十日内，书面通知预定购买商品房的消费者。消费者有权自收到通知之日起十五日内作出是否继续购买的书面答复；未作答复的，视同接受变更。商品房开发经营者未在规定时限内通知消费者的，应当承担违约责任。
商品房交付时，商品房开发经营者应当向消费者提供其所购的商品房质量保证书、使用说明书、面积测绘报告、公摊构成和计算说明等材料。
商品房交付后，经依法确认主体结构质量不合格的，消费者可以退房。消费者退房的，商品房开发经营者应当全额退还购房费用，并承担给消费者造成损失的赔偿责任。
日数余量 · 「十日内」
-/
def check_eb3019d1c5c5_37 := remaining .day 10
theorem rule_eb3019d1c5c5_37 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb3019d1c5c5_37 .day 9, check_eb3019d1c5c5_37 .day 10, check_eb3019d1c5c5_37 .day 11, check_eb3019d1c5c5_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第三十九条　非公益性或者非学历培训教育服务经营者，应当如实告知消费者培训教育内容设置、师资状况、费用标准等情况。法律、行政法规对其有资质资格规定的，应当依法取得资质资格。
非公益性或者非学历培训教育服务经营者不得有下列情形：
（一）以虚假的培训教育成果、就业保证等，诱导消费者；
（二）安排不合格人员从事培训教育授课；
（三）擅自提高收费标准或者增加收费项目；
（四）培训教育场所、设施设备不符合安全规定；
（五）以不正当手段迫使消费者终止学业。
非公益性、非学历培训教育服务经营者有前款所列情形之一，消费者提出退学要求的，非公益性、非学历培训教育服务经营者应当自要求提出之日起五日内退还全部培训教育费用，并承担相应的赔偿责任。
日数余量 · 「自要求提出之日起五日内」
-/
def check_eb3019d1c5c5_39 := remaining .day 5
theorem rule_eb3019d1c5c5_39 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_eb3019d1c5c5_39 .day 4, check_eb3019d1c5c5_39 .day 5, check_eb3019d1c5c5_39 .day 6, check_eb3019d1c5c5_39 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第五十五条　消费者请求消费者权益保护委员会调解消费争议的，消费者权益保护委员会应当自收到申请之日起五个工作日内决定是否受理；不予受理的，应当说明理由。
消费者权益保护委员会应当自受理之日起五个工作日内进行调解。调解达成协议，争议双方要求出具调解协议书的，消费者权益保护委员会应当出具。调解不成的，消费者权益保护委员会应当终止调解，告知当事人其他解决途径，并可以应当事人的请求出具调解情况说明。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_eb3019d1c5c5_55 := remaining .workday 5
theorem rule_eb3019d1c5c5_55 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eb3019d1c5c5_55 .workday 4, check_eb3019d1c5c5_55 .workday 5, check_eb3019d1c5c5_55 .workday 6, check_eb3019d1c5c5_55 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第五十六条　消费者就消费争议向有关行政部门投诉的，接到投诉的行政部门应当在七个工作日内作出处理，并告知消费者。有关行政部门对节假日期间的消费争议投诉，应当启动快速处理机制，及时处理消费争议。
有关行政部门发现经营者有违法行为的，应当依法作出处理决定。
工作日数余量 · 「七个工作日内」
-/
def check_eb3019d1c5c5_56 := remaining .workday 7
theorem rule_eb3019d1c5c5_56 (used : Nat) :
    (∃ r : Int, check_eb3019d1c5c5_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_eb3019d1c5c5_56 .workday 6, check_eb3019d1c5c5_56 .workday 7, check_eb3019d1c5c5_56 .workday 8, check_eb3019d1c5c5_56 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第六十五条　本条例自2016年3月15日起施行。
施行日 · 「本条例自2016年3月15日起施行。」
-/
def check_eb3019d1c5c5_65 := reached 20160315
theorem rule_eb3019d1c5c5_65 (d : Nat) (h : check_eb3019d1c5c5_65 d) (later : Nat) (le : d ≤ later) :
    check_eb3019d1c5c5_65 later := reached_later h le
example : ¬ check_eb3019d1c5c5_65 20160314 ∧ check_eb3019d1c5c5_65 20160315 := by
  unfold check_eb3019d1c5c5_65 reached
  decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第四十五条　单位和个人应当做好火灾预防工作，禁止下列行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）埋压、圈占、遮挡消火栓；
（三）占用防火间距，破坏防火防烟分区；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（五）在人员密集场所的门窗上设置影响逃生和灭火救援的障碍物；
（六）指使、强令他人从事违反消防安全规定的生产和作业；
（七）在建筑物内的疏散通道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电。
禁止行为 · 「单位和个人应当做好火灾预防工作，禁止下列行为：」
-/
def check_797aea3f5e44_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_797aea3f5e44_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_797aea3f5e44_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_797aea3f5e44_45, and_assoc]
example : (check_797aea3f5e44_45 false false false false false false false, check_797aea3f5e44_45 false false false false false false true, check_797aea3f5e44_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第七十三条　违反本条例第三十四条第二款规定，建设单位修改经住房和城乡建设部门审查合格的建设工程消防设计，未经依法审查或者审查不合格擅自施工的，由住房和城乡建设部门责令停止施工，并处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_797aea3f5e44_73 := inBand 3000000 30000000
theorem rule_797aea3f5e44_73 (fen : Nat) :
    check_797aea3f5e44_73 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_797aea3f5e44_73 2999999, check_797aea3f5e44_73 3000000, check_797aea3f5e44_73 30000000, check_797aea3f5e44_73 30000001) =
    (false, true, true, false) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第七十四条　违反本条例第三十六条、第四十一条规定，有下列行为之一的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上五万元以下罚款：
（一）在人员密集场所室内外装修、装饰，未按照消防技术标准的要求使用不燃、难燃材料的；
（二）在商场、集贸市场、公共娱乐场所以及具有火灾危险的车间、仓库等违反规定设置员工集体宿舍的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_797aea3f5e44_74 := inBand 500000 5000000
theorem rule_797aea3f5e44_74 (fen : Nat) :
    check_797aea3f5e44_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_797aea3f5e44_74 499999, check_797aea3f5e44_74 500000, check_797aea3f5e44_74 5000000, check_797aea3f5e44_74 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第十九条　禁止下列行为：
（一）向水体排放或者倾倒油类、酸液、碱液和其他有毒有害液体；
（二）在水体中清洗装贮过有毒有害污染物的车辆、船舶和容器；
（三）向水体排放、倾倒含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废液或者将上述物质直接埋入地下；
（四）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（五）向水体排放、倾倒放射性固体废弃物或者放射性废水；
（六）利用渗井、渗坑、裂隙、溶洞、塌陷区和废弃矿坑排放、倾倒，或者利用无防渗措施的沟渠、坑塘输送或者存贮含毒污染物或者病原体的废水和其他废弃物；
（七）在河流、湖泊、运河、渠道、水库最高水位线以下的滩地和岸坡堆放、贮存固体废弃物和其他污染物；
（八）围湖和其他破坏水环境生态平衡的活动；
（九）引进不符合国家环境保护规定要求的技术和设备；
（十）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列行为：」
-/
def check_4cf22a455649_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4cf22a455649_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4cf22a455649_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4cf22a455649_19, and_assoc]
example : (check_4cf22a455649_19 false false false false false false false false false false, check_4cf22a455649_19 false false false false false false false false false true, check_4cf22a455649_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第三十七条　有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第二十六条规定，隐瞒水污染事故，不及时排除危害的；
（二）违反本条例第二十七条规定，未及时向本级人民政府报告，或者未做好相关工作的；
（三）违反本条例第二十八条规定，未责令排污单位采取停止排放水污染物措施，或者未通报相关人民政府、有关部门和单位的；
（四）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4cf22a455649_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4cf22a455649_37 (x1 x2 x3 x4 : Bool) :
    check_4cf22a455649_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4cf22a455649_37, and_assoc]
example : (check_4cf22a455649_37 false false false false, check_4cf22a455649_37 false false false true, check_4cf22a455649_37 true false false false) =
    (false, true, true) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第三十九条　违反本条例第十四条第三款规定，需配套建设的水污染防治设施未经验收或者验收不合格，即投入生产或者使用的，由县级以上生态环境行政主管部门责令限期改正，处以二十万元以上一百万元以下的罚款；逾期不改正的，处以一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他责任人员，处以五万元以上二十万元以下的罚款；造成重大环境污染或者生态破坏的，责令停止生产或者使用，或者报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4cf22a455649_39 := inBand 20000000 100000000
theorem rule_4cf22a455649_39 (fen : Nat) :
    check_4cf22a455649_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4cf22a455649_39 19999999, check_4cf22a455649_39 20000000, check_4cf22a455649_39 100000000, check_4cf22a455649_39 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第四十条　违反本条例第二十一条规定，有下列行为之一的，由交通运输部门责令停止违法行为，处以二万元以上十万元以下的罚款；造成水污染的,责令限期采取治理措施，消除污染，处以五万元以上二十万元以下的罚款；逾期不采取治理措施的，交通运输部门可以指定有治理能力的单位代为治理，所需费用由船舶承担：
（一）向水体排放残油、废油和不符合规定的船舱压载水的；
（二）向水体倾倒船舶垃圾的；
（三）船舶装载油类或者有毒货物，未按照规定采取污染防治措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_4cf22a455649_40 := inBand 2000000 10000000
theorem rule_4cf22a455649_40 (fen : Nat) :
    check_4cf22a455649_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4cf22a455649_40 1999999, check_4cf22a455649_40 2000000, check_4cf22a455649_40 10000000, check_4cf22a455649_40 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第四十一条　违反本条例第二十九条、第三十条、第三十一条规定，有下列行为之一的，由县级以上人民政府生态环境行政主管部门责令改正或者责令限制生产、停产整治，并处以二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）未依法取得排污许可证排放水污染物的；
（二）擅自拆除或者闲置水污染防治设施的；
（三）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4cf22a455649_41 := inBand 20000000 100000000
theorem rule_4cf22a455649_41 (fen : Nat) :
    check_4cf22a455649_41 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4cf22a455649_41 19999999, check_4cf22a455649_41 20000000, check_4cf22a455649_41 100000000, check_4cf22a455649_41 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文
第四十七条　违反本条例第二十一条第一款第二项规定，在湖泊管理范围内围（填）湖造地的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
违反本条例第二十一条第一款第二项规定，在长江流域内非法侵占长江流域河湖水域，或者违法利用、占用河湖岸线的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_859254ef0180_47 := inBand 1000000 5000000
theorem rule_859254ef0180_47 (fen : Nat) :
    check_859254ef0180_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_859254ef0180_47 999999, check_859254ef0180_47 1000000, check_859254ef0180_47 5000000, check_859254ef0180_47 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文
第四十八条　违反本条例第三十五条第二款规定，在湖泊管理范围内设置旅游景观、水上运动、餐饮、娱乐等设施妨碍行洪的，由有管辖权的水行政主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_859254ef0180_48 := inBand 2000000 10000000
theorem rule_859254ef0180_48 (fen : Nat) :
    check_859254ef0180_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_859254ef0180_48 1999999, check_859254ef0180_48 2000000, check_859254ef0180_48 10000000, check_859254ef0180_48 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文
第四十三条　违反第二十六条第二款规定，经营病死、毒死或者死亡原因不明的禽、畜、兽、水产动物肉类或者生产经营其制品，尚不构成犯罪的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证，并可以由公安机关对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_e5f7a5454c9e_43 := inBand 10000000 15000000
theorem rule_e5f7a5454c9e_43 (fen : Nat) :
    check_e5f7a5454c9e_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_e5f7a5454c9e_43 9999999, check_e5f7a5454c9e_43 10000000, check_e5f7a5454c9e_43 15000000, check_e5f7a5454c9e_43 15000001) =
    (false, true, true, false) := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文
第四十四条　违反第二十七条规定，有下列行为的，由县级以上人民政府市容环境卫生部门责令纠正违法行为，采取补救措施，可以给予警告，并可以按照下列规定处罚：
（一）随地吐痰、吐口香糖的，处五元以上二十五元以下罚款；
（二）随地便溺的，处十元以上五十元以下罚款。
罚款区间 · 「五元以上二十五元以下罚款」
-/
def check_e5f7a5454c9e_44 := inBand 500 2500
theorem rule_e5f7a5454c9e_44 (fen : Nat) :
    check_e5f7a5454c9e_44 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2000 :=
  offset_iff 500 2500 fen (by decide)
example : (check_e5f7a5454c9e_44 499, check_e5f7a5454c9e_44 500, check_e5f7a5454c9e_44 2500, check_e5f7a5454c9e_44 2501) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第十七条　业主筹备成立业主大会的，应当在街道办事处（乡镇人民政府）的指导下，成立业主大会会议筹备组。筹备组由业主代表、建设单位代表、街道办事处（乡镇人民政府）、居（村）民委员会代表组成，人数应当为单数，其中业主代表由街道办事处（乡镇人民政府）或者居（村）民委员会组织业主推荐，所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处（乡镇人民政府）代表担任。物业服务企业应当协助业主大会会议筹备组做好相关工作。
符合首次业主大会会议召开条件，但未及时召开大会会议的，街道办事处（乡镇人民政府）应当在接到建设单位、物业服务企业或者业主书面报告之日起四十五日内组建业主大会会议筹备组。
筹备组应当自成立之日起十五日内，将其成员名单和工作职责在物业管理区域内显著位置和智慧物业管理公共服务平台进行公告。
首次业主大会会议的筹备经费由建设单位承担。老旧住宅小区或者建设单位已经不存在的物业管理区域筹备首次业主大会会议的，县级人民政府可以给予补助。
日数余量 · 「四十五日内」
-/
def check_4e5abe519af4_17 := remaining .day 45
theorem rule_4e5abe519af4_17 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_4e5abe519af4_17 .day 44, check_4e5abe519af4_17 .day 45, check_4e5abe519af4_17 .day 46, check_4e5abe519af4_17 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第十八条　首次业主大会会议筹备组履行以下职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；
（三）确认业主身份，确定业主人数、所拥有的专有部分面积，以及业主在首次业主大会会议上的投票权数；
（四）提出业主委员会成员选举办法，确定候选人名单，候补成员递补办法；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业管理区域内显著位置和智慧物业管理公共服务平台公告，并将首次业主大会会议召开的时间、地点通知全体业主。业主对业主身份、投票权数和管理规约、业主大会议事规则、业主委员会工作规则草案等提出异议的，首次业主大会会议筹备组应当予以审核或者修改，并告知异议人。业主仍有异议的，可以向县级人民政府物业管理主管部门询问。县级人民政府物业管理主管部门自收到询问之日起五日内依据国家和省有关规定予以解答。
筹备组应当自组成之日起六个月内组织召开首次业主大会会议。筹备组在业主委员会成立后自行解散。
日数余量 · 「自收到询问之日起五日内」
-/
def check_4e5abe519af4_18 := remaining .day 5
theorem rule_4e5abe519af4_18 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4e5abe519af4_18 .day 4, check_4e5abe519af4_18 .day 5, check_4e5abe519af4_18 .day 6, check_4e5abe519af4_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第二十六条　业主委员会成员候选人由业主、社区（村）党组织、居（村）民委员会推荐或者业主自荐。鼓励符合条件的中国共产党党员、人大代表、政协委员、社区工作者等参选业主委员会成员。
业主委员会成员经业主大会会议选举产生。业主委员会一般由五至十一人的单数组成，每届任期一般不超过五年，成员可以连选连任。
业主委员会成员出现空缺，设立业主委员会候补成员的，由候补成员按照得票多少依次递补。经候补成员递补后仍低于业主大会议事规则约定组成人数的，业主委员会应当在三十日内组织召开业主大会会议补选。
业主委员会应当自选举产生之日起三日内召开首次会议，推选产生主任一人、副主任一至二人。经业主大会同意，业主委员会可以聘请执行秘书，负责处理业主委员会日常事务。
业主委员会应当自选举产生之日起三十日内，将业主大会会议的决定、管理规约、业主大会议事规则以及业主委员会组成人员名单等材料报县级人民政府物业管理主管部门和街道办事处（乡镇人民政府）备案，并书面告知相关居（村）民委员会。
业主委员会办理备案手续后，业主委员会持街道办事处（乡镇人民政府）备案证明申请刻制业主大会印章和业主委员会印章，申请办理社会信用代码登记，开设业主共有资金账户。
本条第五款规定的备案事项发生变更的，业主委员会应当在三十日内重新备案，并告知相关居（村）民委员会。
日数余量 · 「自选举产生之日起三日内」
-/
def check_4e5abe519af4_26 := remaining .day 3
theorem rule_4e5abe519af4_26 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4e5abe519af4_26 .day 2, check_4e5abe519af4_26 .day 3, check_4e5abe519af4_26 .day 4, check_4e5abe519af4_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第二十九条　业主委员会定期会议应当按照业主大会议事规则的规定召开。
业主委员会会议由主任召集和主持。主任因故不能履行职责时，由副主任召集和主持。经三分之一以上成员提议召开业主委员会会议的，应当在七日内召开。主任、副主任无正当理由不召集业主委员会会议的，经业主委员会其他成员请求，由街道办事处（乡镇人民政府）指定一名成员召集和主持业主委员会会议。
业主委员会应当在会议召开前将会议议题告知物业所在地的居（村）民委员会，居（村）民委员会可以派代表参加。
业主委员会会议应当有过半数成员出席，作出的决定应当经全体成员过半数通过，并在物业管理区域内显著位置公告。
业主委员会成员不得委托他人出席业主委员会会议。
业主委员会要求物业服务企业列席会议的，物业服务企业的负责人或者其书面委托的代理人应当列席会议。
日数余量 · 「七日内」
-/
def check_4e5abe519af4_29 := remaining .day 7
theorem rule_4e5abe519af4_29 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4e5abe519af4_29 .day 6, check_4e5abe519af4_29 .day 7, check_4e5abe519af4_29 .day 8, check_4e5abe519af4_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第三十条　业主委员会任期届满三个月前，应当召开业主大会会议进行业主委员会的换届选举；逾期未换届的，街道办事处（乡镇人民政府）应当责令其限期组织换届选举；逾期仍未组织的，可以由居（村）民委员会在街道办事处（乡镇人民政府）的指导和监督下，组织换届选举工作。
业主委员会应当自新一届业主委员会履职之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物予以移交；拒不移交的，新一届业主委员会可以请求街道办事处（乡镇人民政府）督促其移交。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章及其他属于全体业主所有的财物移交本届业主委员会；拒不移交的，业主委员会、业主或者居（村）民委员会可以请求街道办事处（乡镇人民政府）督促其移交。
移交过程中出现治安事件的，公安机关应当依法及时处理。
日数余量 · 「自新一届业主委员会履职之日起十日内」
-/
def check_4e5abe519af4_30 := remaining .day 10
theorem rule_4e5abe519af4_30 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e5abe519af4_30 .day 9, check_4e5abe519af4_30 .day 10, check_4e5abe519af4_30 .day 11, check_4e5abe519af4_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第五十二条　物业服务企业应当自物业交接后三十日内，持下列文件向县级人民政府物业管理主管部门、街道办事处（乡镇人民政府）办理备案手续：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验记录及复验情况；
（四）建设单位移交资料清单；
（五）交接记录；
（六）其他承接查验有关的文件。
日数余量 · 「三十日内」
-/
def check_4e5abe519af4_52 := remaining .day 30
theorem rule_4e5abe519af4_52 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4e5abe519af4_52 .day 29, check_4e5abe519af4_52 .day 30, check_4e5abe519af4_52 .day 31, check_4e5abe519af4_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第五十五条　物业服务企业承接物业服务项目，应当持物业服务合同副本报送物业项目所在地县级人民政府物业管理主管部门备案，其物业项目负责人应当在到岗之日起三日内，到物业项目所在地的居（村）民委员会报到。
物业服务企业应当为每一个物业管理区域的服务项目收支情况独立建账。
日数余量 · 「三日内」
-/
def check_4e5abe519af4_55 := remaining .day 3
theorem rule_4e5abe519af4_55 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4e5abe519af4_55 .day 2, check_4e5abe519af4_55 .day 3, check_4e5abe519af4_55 .day 4, check_4e5abe519af4_55 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第五十九条　物业服务企业不得有下列行为：
（一）擅自设置收费项目和提高收费标准；
（二）只收取费用不提供服务，或者所收取的费用与提供的服务质价不符；
（三）擅自利用业主共有部分开展经营活动；
（四）挪用、侵占、隐瞒业主共有资金；
（五）虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用，以及业主共同支付的其他费用；
（六）泄露业主信息；
（七）强制业主通过指纹、人脸识别等生物信息方式使用共用设施设备；
（八）与业主委员会成员串通，损害业主利益；
（九）其他损害业主合法权益的情形。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_4e5abe519af4_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_4e5abe519af4_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_4e5abe519af4_59 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_4e5abe519af4_59, and_assoc]
example : (check_4e5abe519af4_59 false false false false false false false false false, check_4e5abe519af4_59 false false false false false false false false true, check_4e5abe519af4_59 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第八十八条　新建住宅小区车位应当按照规划配建要求建设充电设施或者预留安装条件。
业主、物业使用人在既有住宅小区车位增设充电设施的，应当向供电企业申请报装，不得擅自增设。供电企业应当主动提供用电咨询服务，履行一次性告知义务，接收、查验用电申请资料，并于一个工作日内完成业务受理。符合条件的，供电企业应当及时完成供电方案答复；不符合的，应当向申请人做好解释工作。
鼓励充电运营企业等接受业主委托，为住宅小区充电设施统一提供建设、运营、维护等服务。鼓励将充电设施建设纳入老旧住宅小区基础设施改造范围，同步开展配套供配电设施建设。
街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会、物业服务企业应当配合业主依法安装充电设施，为现场勘察、线路安装、通电运行等环节提供便利条件。
工作日数余量 · 「一个工作日内」
-/
def check_4e5abe519af4_88 := remaining .workday 1
theorem rule_4e5abe519af4_88 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_88 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_4e5abe519af4_88 .workday 0, check_4e5abe519af4_88 .workday 1, check_4e5abe519af4_88 .workday 2, check_4e5abe519af4_88 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第九十六条　发生下列危及房屋安全和人身财产安全的紧急情况，需要立即进行维修、更新和改造的，由业主大会或者业主委员会提出资金使用申请，业主大会成立前的由相关业主提出资金使用申请：
（一）电梯故障；
（二）消防设施损坏，消防管理部门要求对消防设施维修、更新和改造的；
（三）屋面、外墙渗漏，严重影响房屋使用；
（四）二次供水水泵运行中断，但专业经营单位负责二次供水水泵设备维修、养护的除外；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍；
（六）楼顶、楼体外立面存在脱落危险；
（七）其他危及房屋安全和人身财产安全的紧急情况。
物业管理主管部门应当自收到专项维修资金应急使用书面申请之日起二个工作日内进行核实。应急维修工程竣工验收后，应当将使用专项维修资金总额及业主分摊情况在物业管理区域内显著位置公示。
物业管理主管部门应当方便快捷地处理应急维修事项，并加强监督管理，保障资金安全，对维修项目的方案制定、预算编制、工程实施、竣工验收、决算造价审核等环节实施全过程监管。前述事项可以委托第三方评估机构开展评估。
对本条第一款规定的应急维修情形相关主体未及时提出申请的，物业管理主管部门和街道办事处（乡镇人民政府）应当督促业主和业主委员会或者相关责任人限期维修。
工作日数余量 · 「自收到专项维修资金应急使用书面申请之日起二个工作日内」
-/
def check_4e5abe519af4_96 := remaining .workday 2
theorem rule_4e5abe519af4_96 (used : Nat) :
    (∃ r : Int, check_4e5abe519af4_96 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_4e5abe519af4_96 .workday 1, check_4e5abe519af4_96 .workday 2, check_4e5abe519af4_96 .workday 3, check_4e5abe519af4_96 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百零二条　违反本条例第十六条规定，建设单位未向物业管理主管部门或者街道办事处（乡镇人民政府）报送筹备首次业主大会会议所需文件资料的，由县级人民政府物业管理主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4e5abe519af4_102 := inBand 2000000 10000000
theorem rule_4e5abe519af4_102 (fen : Nat) :
    check_4e5abe519af4_102 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4e5abe519af4_102 1999999, check_4e5abe519af4_102 2000000, check_4e5abe519af4_102 10000000, check_4e5abe519af4_102 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百零三条　违反本条例第十七条第二款、第三款规定，街道办事处（乡镇人民政府）在收到筹备首次业主大会会议书面报告后，未按规定组建业主大会会议筹备组并公告的，由县级人民政府责令限期改正；逾期不改正的，对负有直接责任的主管人员和其他直接责任人员，依法给予处分。
违反本条例第十七条第四款规定，建设单位拒不承担首次业主大会会议筹备经费的，由县级人民政府物业管理主管部门责令限期改正；逾期不改正的，处五万元以上十五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_4e5abe519af4_103 := inBand 5000000 15000000
theorem rule_4e5abe519af4_103 (fen : Nat) :
    check_4e5abe519af4_103 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_4e5abe519af4_103 4999999, check_4e5abe519af4_103 5000000, check_4e5abe519af4_103 15000000, check_4e5abe519af4_103 15000001) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百零五条　物业服务企业有下列行为之一的，由县级人民政府物业管理主管部门予以处罚：
（一）违反本条例第五十条第一款规定，承接未经查验的物业，责令限期改正，逾期不改正的，给予通报批评，并处二万元以上十万元以下罚款，给业主造成损害的，依法承担侵权责任；
（二）违反本条例第五十七条第九项规定，未妥善保管承接查验有关的文件、资料和记录、建立档案，造成文件、资料和记录、档案遗失的，责令限期改正，逾期不改正的，给予通报批评，并处二万元以上十万元以下罚款；
（三）违反本条例第五十九条第四项、第五项、第八项规定，挪用、侵占、隐瞒业主共有资金，或者虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用以及业主共同支付的其他费用，或者与业主委员会成员串通、损害业主利益的，责令限期改正；
（四）违反本条例第六十条第一款规定，未按照规定公示相关信息的，责令限期改正，逾期不改正的，给予通报批评；
（五）违反本条例第六十五条第四款规定，擅自撤离、停止物业服务的，责令限期改正，逾期不改正的，处五万元以上二十万元以下罚款；
（六）违反本条例第七十三条第三款规定，采取停止供电、供水、供热、供燃气或者停止使用门禁卡、限制使用电梯等方式催交物业费的，责令限期改正，逾期不改正的，给予通报批评。
任一情形 · 「物业服务企业有下列行为之一的，由县级人民政府物业管理主管部门予以处罚：」
-/
def check_4e5abe519af4_105 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4e5abe519af4_105 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4e5abe519af4_105 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4e5abe519af4_105, and_assoc]
example : (check_4e5abe519af4_105 false false false false false false, check_4e5abe519af4_105 false false false false false true, check_4e5abe519af4_105 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百零七条　违反本条例第七十六条第二款规定，物业服务质量评估机构弄虚作假，出具的评估报告有虚假内容、误导性陈述、重大遗漏的，由县级人民政府物业管理主管部门责令限期改正，没收违法所得，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4e5abe519af4_107 := inBand 1000000 3000000
theorem rule_4e5abe519af4_107 (fen : Nat) :
    check_4e5abe519af4_107 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4e5abe519af4_107 999999, check_4e5abe519af4_107 1000000, check_4e5abe519af4_107 3000000, check_4e5abe519af4_107 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百零八条　违反本条例第八十三条第一款第四项规定，擅自改变住宅用途的，由业主委员会根据管理规约约定进行协调、处理；协调处理不成的，由物业管理主管部门或者其他依法行使监督管理权的部门责令限期改正、恢复原状；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4e5abe519af4_108 := inBand 500000 2000000
theorem rule_4e5abe519af4_108 (fen : Nat) :
    check_4e5abe519af4_108 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4e5abe519af4_108 499999, check_4e5abe519af4_108 500000, check_4e5abe519af4_108 2000000, check_4e5abe519af4_108 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第一百一十四条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_4e5abe519af4_114 := reached 20260301
theorem rule_4e5abe519af4_114 (d : Nat) (h : check_4e5abe519af4_114 d) (later : Nat) (le : d ≤ later) :
    check_4e5abe519af4_114 later := reached_later h le
example : ¬ check_4e5abe519af4_114 20260228 ∧ check_4e5abe519af4_114 20260301 := by
  unfold check_4e5abe519af4_114 reached
  decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文
第二十七条　未取得特种行业许可证，擅自经营旅馆业、公章刻制业的，由公安机关依法予以取缔，处十日以上十五日以下拘留，并处五百元以上一千元以下罚款；情节较轻的，处五日以下拘留或者两百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_87282fd196db_27 := inBand 50000 100000
theorem rule_87282fd196db_27 (fen : Nat) :
    check_87282fd196db_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_87282fd196db_27 49999, check_87282fd196db_27 50000, check_87282fd196db_27 100000, check_87282fd196db_27 100001) =
    (false, true, true, false) := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文
第二十八条　经营特种行业的企业、事业单位有下列情形之一，存在治安隐患的，公安机关应当责令限期整改，并处警告；逾期不整改，造成公民人身伤害、公私财产损失，或者严重威胁公民人身安全、公私财产安全或者公共安全的，对单位处一万元以上五万元以下罚款，对单位主要负责人和其他直接责任人员处五百元以上五千元以下罚款；有关组织依法对单位主要负责人和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任。
1.  未按照规定采集、上传或者报送有关人员与物品信息的；
2.  未按照规定安装、使用视频监控设备，以及删改、传播或者非法使用视频监控录像资料的；
3.  未按照规定登记服务对象及相关物品信息的；
4.  发现涉嫌违法犯罪行为、违禁物品未向公安机关报告的。
经营特种行业的个体工商户，有前款规定四项情形之一的，依照法律、行政法规的规定处罚；法律、行政法规没有规定的，由公安机关处两百元以上五百元以下罚款。
旅馆业从业人员违反治安管理的行为，法律、行政法规有处罚规定的，依照其规定。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_87282fd196db_28 := inBand 1000000 5000000
theorem rule_87282fd196db_28 (fen : Nat) :
    check_87282fd196db_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87282fd196db_28 999999, check_87282fd196db_28 1000000, check_87282fd196db_28 5000000, check_87282fd196db_28 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第五十二条　违反本条例第十二条第二款、第四十条第二款规定，有下列情形之一的，由县级以上人民政府生态环境主管部门或者其他负有环境保护监督管理职责的部门责令停业整顿，有违法所得的，没收违法所得；对机构处十万元以上五十万元以下的罚款，对负有责任的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；情节严重的，禁止机构从事环境监测（调查）、参与污染源自动监测设施运行维护工作，有关责任人员五年内不得从事环境监测（调查）、参与污染源自动监测设施运行维护工作，法律、行政法规另有规定的，从其规定：
（一）环境监测机构未使用符合国家标准的设备的；
（二）环境监测机构、环境监测设备和防治污染设施运营维护机构、建设项目竣工环境保护验收监测（调查）机构未遵守监测规范进行监测活动，或者在环境监测（调查）活动中弄虚作假或者篡改、伪造监测数据的。
前款机构在有关环境监测（调查）活动中弄虚作假，对造成的环境污染和生态破坏负有责任的，还应当与造成环境污染和生态破坏的其他责任者承担连带责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_9818ce7a0287_52 := inBand 10000000 50000000
theorem rule_9818ce7a0287_52 (fen : Nat) :
    check_9818ce7a0287_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_9818ce7a0287_52 9999999, check_9818ce7a0287_52 10000000, check_9818ce7a0287_52 50000000, check_9818ce7a0287_52 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第五十三条　违反本条例第三十八条第一款规定，重点排污单位有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装污染物排放自动监测设备并保障其正常运行，或者未与生态环境主管部门的监控设备联网的；
（二）未按照规定保存原始监测记录的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_9818ce7a0287_53 := inBand 2000000 20000000
theorem rule_9818ce7a0287_53 (fen : Nat) :
    check_9818ce7a0287_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9818ce7a0287_53 1999999, check_9818ce7a0287_53 2000000, check_9818ce7a0287_53 20000000, check_9818ce7a0287_53 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第五十四条　违反本条例第四十四条第二款规定，未采取措施，未提前四十八小时通知下游地区，排放泥沙造成下游饮用水水源污染的，由县级以上人民政府生态环境主管部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_9818ce7a0287_54 := inBand 2000000 10000000
theorem rule_9818ce7a0287_54 (fen : Nat) :
    check_9818ce7a0287_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9818ce7a0287_54 1999999, check_9818ce7a0287_54 2000000, check_9818ce7a0287_54 10000000, check_9818ce7a0287_54 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第五十六条　违反本条例第四十九条第一项至第三项规定，有下列行为之一的，由县级以上人民政府城市管理部门责令停止违法行为，并可按照下列规定给予处罚：
（一）午间和夜间在噪声敏感建筑物集中区域内进行产生环境噪声污染，影响居民正常休息的施工、娱乐等活动的，对单位处五千元以上二万元以下的罚款，对个人处五百元以上二千元以下的罚款；
（二）中考、高考等特殊期间，违反所在地生态环境主管部门的限制性规定，进行产生环境噪声污染的活动的，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款；
（三）在噪声敏感建筑物集中区域内从事切割、敲打、锤击等产生严重噪声污染的活动的，对单位处五千元以上二万元以下的罚款，对个人处五百元以上二千元以下的罚款。
任一情形 · 「违反本条例第四十九条第一项至第三项规定，有下列行为之一的，由县级以上人民政府城市管理部门责令停止违法行为，并可按照下列规定给予处罚：」
-/
def check_9818ce7a0287_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9818ce7a0287_56 (x1 x2 x3 : Bool) :
    check_9818ce7a0287_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9818ce7a0287_56, and_assoc]
example : (check_9818ce7a0287_56 false false false, check_9818ce7a0287_56 false false true, check_9818ce7a0287_56 true false false) =
    (false, true, true) := by decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文
第四十三条　违反本条例第二十一条第二款规定，单位、个人未在指定的地点分类投放生活垃圾的，由县级以上人民政府生活垃圾分类监督管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_10eb88f5813f_43 := inBand 5000000 50000000
theorem rule_10eb88f5813f_43 (fen : Nat) :
    check_10eb88f5813f_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_10eb88f5813f_43 4999999, check_10eb88f5813f_43 5000000, check_10eb88f5813f_43 50000000, check_10eb88f5813f_43 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第四十六条　本条例自2007年12月1日起施行。
施行日 · 「本条例自2007年12月1日起施行。」
-/
def check_d623e5a040e0_46 := reached 20071201
theorem rule_d623e5a040e0_46 (d : Nat) (h : check_d623e5a040e0_46 d) (later : Nat) (le : d ≤ later) :
    check_d623e5a040e0_46 later := reached_later h le
example : ¬ check_d623e5a040e0_46 20071130 ∧ check_d623e5a040e0_46 20071201 := by
  unfold check_d623e5a040e0_46 reached
  decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第三十七条　违反本条例第十一条第一款规定，从事拼装、加装、改装电动自行车经营性活动的，由市场监督管理部门责令改正，处二千元以上二万元以下罚款；有违法所得的，没收违法所得。
违反本条例第十一条第二款规定，驾驶拼装、改装、加装的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处二百元罚款；公安机关交通管理部门可以依法收缴拼装的电动自行车。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8b0b2a698710_37 := inBand 200000 2000000
theorem rule_8b0b2a698710_37 (fen : Nat) :
    check_8b0b2a698710_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8b0b2a698710_37 199999, check_8b0b2a698710_37 200000, check_8b0b2a698710_37 2000000, check_8b0b2a698710_37 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第三十九条　违反本条例第二十一条第一款规定，未按照规定在指定位置悬挂号牌或者临时通行标识的，由公安机关交通管理部门责令改正；拒不改正的，处警告或者二十元罚款。
违反本条例第二十一条第二款规定，伪造、变造、买卖号牌或者临时通行标识的，由公安机关交通管理部门处二千元以上二万元以下罚款，收缴伪造、变造、买卖的号牌或者临时通行标识；使用伪造、变造的号牌或者临时通行标识，使用其他车辆号牌或者临时通行标识的，由公安机关交通管理部门对驾驶人处二百元以上五百元以下罚款，收缴伪造、变造的号牌或者临时通行标识，可以依法扣留车辆。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8b0b2a698710_39 := inBand 200000 2000000
theorem rule_8b0b2a698710_39 (fen : Nat) :
    check_8b0b2a698710_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8b0b2a698710_39 199999, check_8b0b2a698710_39 200000, check_8b0b2a698710_39 2000000, check_8b0b2a698710_39 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第四十条　违反本条例第二十二条规定的，由公安机关交通管理部门处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_8b0b2a698710_40 := inBand 500 5000
theorem rule_8b0b2a698710_40 (fen : Nat) :
    check_8b0b2a698710_40 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_8b0b2a698710_40 499, check_8b0b2a698710_40 500, check_8b0b2a698710_40 5000, check_8b0b2a698710_40 5001) =
    (false, true, true, false) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第四十三条　违反本条例第二十六条第一款规定，擅自停放电动自行车或者为电动自行车充电的，由消防救援机构责令改正；妨碍安全疏散或者消防车通行的，对单位处五千元以上五万元以下罚款，对个人处警告或者一百元以上五百元以下罚款；违反用电安全要求的，按照有关法律、法规规定处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8b0b2a698710_43 := inBand 500000 5000000
theorem rule_8b0b2a698710_43 (fen : Nat) :
    check_8b0b2a698710_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8b0b2a698710_43 499999, check_8b0b2a698710_43 500000, check_8b0b2a698710_43 5000000, check_8b0b2a698710_43 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第四十四条　违反本条例第三十一条第三款规定，对违规停放车辆未及时清理的，由城市管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8b0b2a698710_44 := inBand 100000 1000000
theorem rule_8b0b2a698710_44 (fen : Nat) :
    check_8b0b2a698710_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8b0b2a698710_44 99999, check_8b0b2a698710_44 100000, check_8b0b2a698710_44 1000000, check_8b0b2a698710_44 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第四十九条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_8b0b2a698710_49 := reached 20230301
theorem rule_8b0b2a698710_49 (d : Nat) (h : check_8b0b2a698710_49 d) (later : Nat) (le : d ≤ later) :
    check_8b0b2a698710_49 later := reached_later h le
example : ¬ check_8b0b2a698710_49 20230228 ∧ check_8b0b2a698710_49 20230301 := by
  unfold check_8b0b2a698710_49 reached
  decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第十四条　   饲养畜禽禁止下列行为： 
（一）使用瘦肉精、氯霉素等食品动物禁用的药品及其他化合物；
（二）超限量使用兽药、饲料添加剂或者违反畜禽休药期用药；
（三）给未经强制免疫的猪、牛、羊加施畜禽标识；
（四）使用危害人体健康或者在畜禽体内产生有害残留的清洗、消毒物品；
（五）国家规定的其他禁止行为。
禁止行为 · 「饲养畜禽禁止下列行为：」
-/
def check_5bf7acbd44e9_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5bf7acbd44e9_14 (x1 x2 x3 x4 x5 : Bool) :
    check_5bf7acbd44e9_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5bf7acbd44e9_14, and_assoc]
example : (check_5bf7acbd44e9_14 false false false false false, check_5bf7acbd44e9_14 false false false false true, check_5bf7acbd44e9_14 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第十七条　   经营性屠宰、加工活动中禁止下列行为：
（一）屠宰、加工病死、毒死或死因不明的畜禽；
（二）屠宰、加工无检疫证明的畜禽；
（三）注水或注入其他物质；
（四）使用有毒有害物质屠宰、加工畜产品；
（五）国家规定的其他禁止行为。
禁止行为 · 「经营性屠宰、加工活动中禁止下列行为：」
-/
def check_5bf7acbd44e9_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5bf7acbd44e9_17 (x1 x2 x3 x4 x5 : Bool) :
    check_5bf7acbd44e9_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5bf7acbd44e9_17, and_assoc]
example : (check_5bf7acbd44e9_17 false false false false false, check_5bf7acbd44e9_17 false false false false true, check_5bf7acbd44e9_17 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第三十一条　 
 对畜产品质量安全问题的举报和投诉实行首问负责制。行政管理部门接到举报、投诉应当受理，对属于职责范围内的举报、投诉，应当立即派人赶赴现场，及时调查处理，并在结案后三日内将处理结果告知举报、投诉人；对不属于职责范围的，应当立即移送有管辖权的行政管理部门调查处理，并告知举报、投诉人。
接受移送的行政管理部门应当在接到移送的举报、投诉后二日内告知举报、投诉人，并在结案后三日内将处理结果告知举报、投诉人和移送部门。
日数余量 · 「二日内」
-/
def check_5bf7acbd44e9_31 := remaining .day 2
theorem rule_5bf7acbd44e9_31 (used : Nat) :
    (∃ r : Int, check_5bf7acbd44e9_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_5bf7acbd44e9_31 .day 1, check_5bf7acbd44e9_31 .day 2, check_5bf7acbd44e9_31 .day 3, check_5bf7acbd44e9_31 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第三十三条　  
有下列情形之一的，由农业农村主管部门或者市场监督管理部门根据职责分工，按照以下规定给予处罚：
（一）非法生产、销售猪、牛、羊畜禽标识的，没收违法所得和畜禽标识，并处二千元以上五千元以下的罚款；违法所得超过五千元的，并处违法所得一倍以上三倍以下的罚款； 
（二）非法使用猪、牛、羊畜禽标识的，没收违法所得和畜禽标识，并处三千元以上三万元以下罚款；
（三）畜禽饲养场、养殖专业户未按照规定建立畜禽饲养档案或者记录的，责令限期改正，可以处二千元以上一万元以下的罚款；
（四）畜禽屠宰场（厂、点）和肉类加工企业、畜产品市场举办者未按照规定履行查验义务的，责令改正，并处三千元以上五千元以下的罚款；
（五）运输和销售的猪、牛、羊未加施畜禽标识的，责令改正，可以处五百元以上二千元以下罚款。
任一情形 · 「有下列情形之一的，由农业农村主管部门或者市场监督管理部门根据职责分工，按照以下规定给予处罚：」
-/
def check_5bf7acbd44e9_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5bf7acbd44e9_33 (x1 x2 x3 x4 x5 : Bool) :
    check_5bf7acbd44e9_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5bf7acbd44e9_33, and_assoc]
example : (check_5bf7acbd44e9_33 false false false false false, check_5bf7acbd44e9_33 false false false false true, check_5bf7acbd44e9_33 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文
第四十条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_ba9d82092c0d_40 := reached 20260801
theorem rule_ba9d82092c0d_40 (d : Nat) (h : check_ba9d82092c0d_40 d) (later : Nat) (le : d ≤ later) :
    check_ba9d82092c0d_40 later := reached_later h le
example : ¬ check_ba9d82092c0d_40 20260731 ∧ check_ba9d82092c0d_40 20260801 := by
  unfold check_ba9d82092c0d_40 reached
  decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第十三条　勘查登记管理机关应当自收到勘查登记申请之日起40日内，作出准予登记或不准予登记的决定，并书面通知申请人。准予登记的，申请人应当自收到准予登记通知之日起30日内，按照国务院《矿产资源勘查区块登记管理办法》的规定，到登记管理机关缴纳探矿权使用费和国家出资勘查形成的探矿权价款，办理登记手续，领取勘查许可证，成为探矿权人；逾期不办理的，视为放弃申请。不准予登记的，登记管理机关应当告之理由。
探矿权人不具有地质勘查资格的，应当委托具有地质勘查资格的单位进行地质勘查。
日数余量 · 「自收到勘查登记申请之日起40日内」
-/
def check_a5e857bb1b65_13 := remaining .day 40
theorem rule_a5e857bb1b65_13 (used : Nat) :
    (∃ r : Int, check_a5e857bb1b65_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_a5e857bb1b65_13 .day 39, check_a5e857bb1b65_13 .day 40, check_a5e857bb1b65_13 .day 41, check_a5e857bb1b65_13 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第十五条　有下列行为之一的，在勘查许可证有效期满30日前，探矿权人应当向勘查登记管理机关申请办理变更登记手续，换领勘查许可证：
（一）变更勘查区块范围的；
（二）变更勘查工作对象的；
（三）探矿权人改变名称或地址的；
（四）依法转让探矿权的；
（五）其他应当办理变更登记的。
任一情形 · 「有下列行为之一的，在勘查许可证有效期满30日前，探矿权人应当向勘查登记管理机关申请办理变更登记手续，换领勘查许可证：」
-/
def check_a5e857bb1b65_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a5e857bb1b65_15 (x1 x2 x3 x4 x5 : Bool) :
    check_a5e857bb1b65_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a5e857bb1b65_15, and_assoc]
example : (check_a5e857bb1b65_15 false false false false false, check_a5e857bb1b65_15 false false false false true, check_a5e857bb1b65_15 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十条　按照本办法第十九条第二款、第三款的规定审批、颁发采矿许可证的，县级以上人民政府地质矿产主管部门应当于颁发采矿许可证之日起20日内，逐级向上一级人民政府地质矿产主管部门备案。
日数余量 · 「20日内」
-/
def check_a5e857bb1b65_20 := remaining .day 20
theorem rule_a5e857bb1b65_20 (used : Nat) :
    (∃ r : Int, check_a5e857bb1b65_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a5e857bb1b65_20 .day 19, check_a5e857bb1b65_20 .day 20, check_a5e857bb1b65_20 .day 21, check_a5e857bb1b65_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十一条　采矿出资人为采矿权申请人。采矿权申请人在设立矿山企业或申请立项之前，应当持依法取得的经矿产储量审批机构批准的地质勘查报告及拟开采的矿产资源储量规模大小的证明材料，按照本办法第十九条规定的权限向地质矿产主管部门提出矿产资源预申请，申请划定矿区范围，确定开采矿种和占有储量。
地质矿产主管部门应当自收到申请之日起40日内，根据矿产资源规划和国家产业政策进行审查，作出是否同意的批复文件。
日数余量 · 「自收到申请之日起40日内」
-/
def check_a5e857bb1b65_21 := remaining .day 40
theorem rule_a5e857bb1b65_21 (used : Nat) :
    (∃ r : Int, check_a5e857bb1b65_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_a5e857bb1b65_21 .day 39, check_a5e857bb1b65_21 .day 40, check_a5e857bb1b65_21 .day 41, check_a5e857bb1b65_21 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十四条　地质矿产主管部门应当自收到采矿登记申请之日起40日内，作出准予或不准予登记的决定，并书面通知采矿权申请人。采矿权申请人应当自收到准予登记通知之日起30日内，按照国务院《矿产资源开采管理办法》的规定，到登记管理机关缴纳采矿权使用费和国家出资勘查形成的采矿权价款，办理登记手续，领取采矿许可证，成为采矿权人；逾期不办理的，视为放弃申请。
日数余量 · 「自收到采矿登记申请之日起40日内」
-/
def check_a5e857bb1b65_24 := remaining .day 40
theorem rule_a5e857bb1b65_24 (used : Nat) :
    (∃ r : Int, check_a5e857bb1b65_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_a5e857bb1b65_24 .day 39, check_a5e857bb1b65_24 .day 40, check_a5e857bb1b65_24 .day 41, check_a5e857bb1b65_24 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十七条　有下列情形之一的，采矿权人应当在变更前40日内，向登记管理机关申请办理采矿许可证变更登记：
（一）变更矿区范围的；
（二）变更主要开采矿种的；
（三）变更开采方式的；
（四）变更矿山企业名称的；
（五）转让采矿权的。
任一情形 · 「有下列情形之一的，采矿权人应当在变更前40日内，向登记管理机关申请办理采矿许可证变更登记：」
-/
def check_a5e857bb1b65_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a5e857bb1b65_27 (x1 x2 x3 x4 x5 : Bool) :
    check_a5e857bb1b65_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a5e857bb1b65_27, and_assoc]
example : (check_a5e857bb1b65_27 false false false false false, check_a5e857bb1b65_27 false false false false true, check_a5e857bb1b65_27 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十八条　登记管理机关在颁布发采矿许可证后，应当通知或报告矿区范围所在地的有关县级人民政府。有关县级人民政府应当自接到通知或报告之日起90日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
日数余量 · 「自接到通知或报告之日起90日内」
-/
def check_a5e857bb1b65_28 := remaining .day 90
theorem rule_a5e857bb1b65_28 (used : Nat) :
    (∃ r : Int, check_a5e857bb1b65_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a5e857bb1b65_28 .day 89, check_a5e857bb1b65_28 .day 90, check_a5e857bb1b65_28 .day 91, check_a5e857bb1b65_28 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第四十三条　有下列行为之一的，由县级以上人民政府地质矿产主管部门予以处罚，其中给予吊销勘查许可证、采矿许可证处罚的，由原发证机关决定：
（一）违反本办法第三十条第二款规定的，责令限期改正；逾期不改正的，处以5万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证；
（二）开采回采率、采矿贫化率和选（洗）矿回收率连续2年达不到规定指标的，责令限期改正；逾期不改正的，按照国家规定予以处罚；
（三）不按规定报销矿产资源储量或违法闭坑的，分别给予警告、5万元以下的罚款；情节严重的，吊销采矿许可证；
（四）勘查、开采矿产资源造成矿山地质环境破坏或者地质灾害的，责令限期恢复和治理，并处1万元以上5万元以下的罚款；逾期不恢复和治理的，处以5万元以上10万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
任一情形 · 「有下列行为之一的，由县级以上人民政府地质矿产主管部门予以处罚，其中给予吊销勘查许可证、采矿许可证处罚的，由原发证机关决定：」
-/
def check_a5e857bb1b65_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a5e857bb1b65_43 (x1 x2 x3 x4 : Bool) :
    check_a5e857bb1b65_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a5e857bb1b65_43, and_assoc]
example : (check_a5e857bb1b65_43 false false false false, check_a5e857bb1b65_43 false false false true, check_a5e857bb1b65_43 true false false false) =
    (false, true, true) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第五十条　本办法自1998年5月1日起施行。
施行日 · 「本办法自1998年5月1日起施行。」
-/
def check_a5e857bb1b65_50 := reached 19980501
theorem rule_a5e857bb1b65_50 (d : Nat) (h : check_a5e857bb1b65_50 d) (later : Nat) (le : d ≤ later) :
    check_a5e857bb1b65_50 later := reached_later h le
example : ¬ check_a5e857bb1b65_50 19980430 ∧ check_a5e857bb1b65_50 19980501 := by
  unfold check_a5e857bb1b65_50 reached
  decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文
第二十七条　违反本条例规定，县级以上人民政府自然资源和其他有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）未依法公开矿区生态保护修复信息的；
（二）未依法组织审查相关矿区生态保护修复方案的；
（三）未依法组织矿区生态保护修复验收的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，县级以上人民政府自然资源和其他有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_113bc7058f59_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_113bc7058f59_27 (x1 x2 x3 x4 : Bool) :
    check_113bc7058f59_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_113bc7058f59_27, and_assoc]
example : (check_113bc7058f59_27 false false false false, check_113bc7058f59_27 false false false true, check_113bc7058f59_27 true false false false) =
    (false, true, true) := by decide

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文
第六条　学校或教师不得有下列行为：
（一）跨学期收费；
（二）强制或变相强制学生家长捐资助学；
（三）向符合转学条件的学生收取额外费用；
（四）利用课外活动、节假日、双休日组织学生有偿补课、收费上课；
（五）对学生进行经济处罚；
（六）向学生推销学习用具、报刊、书籍、资料和其他商品；
（七）向学生收钱、收物充当勤工俭学收入；
（八）为学生代办各类保险；
（九）其他擅立项目或者超标准收费。
禁止行为 · 「学校或教师不得有下列行为：」
-/
def check_6a0d08999792_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6a0d08999792_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6a0d08999792_6 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6a0d08999792_6, and_assoc]
example : (check_6a0d08999792_6 false false false false false false false false false, check_6a0d08999792_6 false false false false false false false false true, check_6a0d08999792_6 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十条　娱乐场所、旅馆、酒吧、会所、洗浴店、互联网上网服务营业场所的经营者、管理者，违反本条例第十九条规定，未按规定张贴禁毒警示标志和警语、公布公安机关禁毒举报电话的，由公安机关责令限期改正，给予警告。未按规定对从业人员进行毒品预防教育培训或者未落实毒品违法犯罪防范措施的，由公安机关责令限期改正，给予警告；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_5438c35b5889_50 := inBand 500000 3000000
theorem rule_5438c35b5889_50 (fen : Nat) :
    check_5438c35b5889_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5438c35b5889_50 499999, check_5438c35b5889_50 500000, check_5438c35b5889_50 3000000, check_5438c35b5889_50 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十一条　邮政、快递、物流企业，违反本条例第二十四条规定，对寄递、托运的物品未实行检查、验视、实名登记，发生涉毒案件的，由相关主管部门责令改正；拒不改正的，对邮政企业直接负责的主管人员和其他直接责任人员给予处分，对快递、物流企业可以责令停业整顿直至吊销其快递业务经营许可证。发现寄递、托运疑似毒品或者非法寄递、托运麻醉药品、精神药品或者易制毒化学品，未向公安机关报告的，由公安机关给予警告，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5438c35b5889_51 := inBand 1000000 5000000
theorem rule_5438c35b5889_51 (fen : Nat) :
    check_5438c35b5889_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5438c35b5889_51 999999, check_5438c35b5889_51 1000000, check_5438c35b5889_51 5000000, check_5438c35b5889_51 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十二条　娱乐场所、旅馆、酒吧、会所、洗浴店、互联网上网服务营业场所，违反本条例第二十五条第一款规定，为进入本场所人员实施毒品违法犯罪行为提供条件的，由公安机关没收违法所得和非法财物，责令停业整顿三个月至六个月；情节严重的，由原发证机关依法吊销经营许可证，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款。
娱乐场所、旅馆、酒吧、会所、洗浴店、互联网上网服务营业场所，违反本条例第二十五条第二款规定，未建立内部巡查制度或者不履行巡查职责的，由公安机关责令限期改正，给予警告；逾期未改正的，处五千元以上二万元以下罚款。发现本场所内有毒品违法犯罪活动，未按规定报告的，由公安机关责令改正，给予警告；情节严重的，责令停业整顿一个月至三个月。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_5438c35b5889_52 := inBand 1000000 2000000
theorem rule_5438c35b5889_52 (fen : Nat) :
    check_5438c35b5889_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5438c35b5889_52 999999, check_5438c35b5889_52 1000000, check_5438c35b5889_52 2000000, check_5438c35b5889_52 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十三条　房屋出租人、管理人、物业服务企业，违反本条例第二十六条规定，发现出租房屋内有涉毒违法犯罪活动，未立即向公安机关报告的，对个人按照治安管理处罚法的相关规定予以处罚；对物业服务企业由公安机关予以警告，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5438c35b5889_53 := inBand 1000000 5000000
theorem rule_5438c35b5889_53 (fen : Nat) :
    check_5438c35b5889_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5438c35b5889_53 999999, check_5438c35b5889_53 1000000, check_5438c35b5889_53 5000000, check_5438c35b5889_53 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十四条　违反本条例第二十八条第二款规定，制作、发布、传播、转载、链接涉毒违法有害信息的，由公安机关给予警告；有违法所得的，没收违法所得；违法经营额不足一万元的，并处一万元以上二万元以下的罚款；违法经营额一万元以上的，并处违法经营额二倍以上五倍以下的罚款；情节严重的，责令停业整顿，依法吊销经营许可证。
互联网服务提供者以及网络空间的创建者、管理者，违反本条例第二十八条第三款规定，发现他人利用其提供的互联网服务或者网络空间进行涉毒违法活动、传播涉毒违法有害信息，未向公安机关报告并立即采取停止传输、保存记录等措施的，由公安机关给予警告，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款，责令停业整顿。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_5438c35b5889_54 := inBand 1000000 2000000
theorem rule_5438c35b5889_54 (fen : Nat) :
    check_5438c35b5889_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5438c35b5889_54 999999, check_5438c35b5889_54 1000000, check_5438c35b5889_54 2000000, check_5438c35b5889_54 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第五十五条　交通运输经营单位，违反本条例第二十九条规定，未将吸毒筛查纳入本单位驾驶人员体检项目的，由公安机关责令改正，给予警告。发现驾驶人员有吸毒行为，未责令其停止驾驶并向公安机关报告的，由公安机关责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5438c35b5889_55 := inBand 1000000 5000000
theorem rule_5438c35b5889_55 (fen : Nat) :
    check_5438c35b5889_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5438c35b5889_55 999999, check_5438c35b5889_55 1000000, check_5438c35b5889_55 5000000, check_5438c35b5889_55 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文
第二十四条　本条例自2000年5月1日起施行。
施行日 · 「本条例自2000年5月1日起施行。」
-/
def check_ac090430a75e_24 := reached 20000501
theorem rule_ac090430a75e_24 (d : Nat) (h : check_ac090430a75e_24 d) (later : Nat) (le : d ≤ later) :
    check_ac090430a75e_24 later := reached_later h le
example : ¬ check_ac090430a75e_24 20000430 ∧ check_ac090430a75e_24 20000501 := by
  unfold check_ac090430a75e_24 reached
  decide

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文
第四十五条　本条例自2010年1月1日起施行。
施行日 · 「本条例自2010年1月1日起施行。」
-/
def check_253f3f6f4997_45 := reached 20100101
theorem rule_253f3f6f4997_45 (d : Nat) (h : check_253f3f6f4997_45 d) (later : Nat) (le : d ≤ later) :
    check_253f3f6f4997_45 later := reached_later h le
example : ¬ check_253f3f6f4997_45 20091231 ∧ check_253f3f6f4997_45 20100101 := by
  unfold check_253f3f6f4997_45 reached
  decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文
第三十七条　各级人民政府和县级以上人民政府有关部门违反本条例规定，不履行法定职责的，由其上级行政机关或者监察机关责令改正；有下列情形之一的，根据情节轻重，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未制定应急预案或者开展应急演练的；
（二）未执行二十四小时值守制度的；
（三）未规划、建设、维护应急避难场所和设置应急避难场所标识，并向社会公布应急避难场所的；
（四）未对本行政区域内危险源、危险区域进行排查，并采取防范措施的；
（五）未对公民、法人或者其他组织报告的突发事件信息立即进行调查核实的；
（六）未向社会公开抢险救灾、救济、社会捐助等款物的管理、分配和使用等情况的；
（七）不履行法定职责的其他行为。
任一情形 · 「有下列情形之一的，根据情节轻重，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_afac3910cb48_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_afac3910cb48_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_afac3910cb48_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_afac3910cb48_37, and_assoc]
example : (check_afac3910cb48_37 false false false false false false false, check_afac3910cb48_37 false false false false false false true, check_afac3910cb48_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文
第三十八条　有关单位违反本条例规定，有下列情形之一的，由县级以上人民政府及其有关部门责令改正，根据情节轻重，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未制定应急预案或者开展应急演练的；
（二）未落实安全防范措施，及时消除隐患的；
（三）未及时、客观、真实报告本单位突发事件信息的。
任一情形 · 「有关单位违反本条例规定，有下列情形之一的，由县级以上人民政府及其有关部门责令改正，根据情节轻重，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_afac3910cb48_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_afac3910cb48_38 (x1 x2 x3 : Bool) :
    check_afac3910cb48_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_afac3910cb48_38, and_assoc]
example : (check_afac3910cb48_38 false false false, check_afac3910cb48_38 false false true, check_afac3910cb48_38 true false false) =
    (false, true, true) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文
第四十条　本条例自2013年3月1日起施行。
施行日 · 「本条例自2013年3月1日起施行。」
-/
def check_afac3910cb48_40 := reached 20130301
theorem rule_afac3910cb48_40 (d : Nat) (h : check_afac3910cb48_40 d) (later : Nat) (le : d ≤ later) :
    check_afac3910cb48_40 later := reached_later h le
example : ¬ check_afac3910cb48_40 20130228 ∧ check_afac3910cb48_40 20130301 := by
  unfold check_afac3910cb48_40 reached
  decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文
第五十一条　违反本条例第十二条第三款、第十八条第一款规定，有下列行为之一的，由县级以上人民政府文化和旅游主管部门责令限期改正，给予警告，可以并处二百元以下罚款：
（一）擅自设置、移动、涂污、损毁红色资源纪念标识或者保护标识的；
（二）刻划、涂污、损坏旧址、遗址、纪念设施或者场所，未造成严重损害的。
任一情形 · 「违反本条例第十二条第三款、第十八条第一款规定，有下列行为之一的，由县级以上人民政府文化和旅游主管部门责令限期改正，给予警告，可以并处二百元以下罚款：」
-/
def check_e62c607305a7_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e62c607305a7_51 (x1 x2 : Bool) :
    check_e62c607305a7_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e62c607305a7_51]
example : (check_e62c607305a7_51 false false, check_e62c607305a7_51 false true, check_e62c607305a7_51 true false) =
    (false, true, true) := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文
第三十五条　县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关依法给予处分：
（一）未依法组织编制绿色建筑发展专项规划的；
（二）国有建设用地使用权出让合同或者国有建设用地划拨决定书未按规定注明绿色建筑标准等级要求的；
（三）对政府投资的公共建筑未按照一星级以上绿色建筑标准等级进行建设的；
（四）其他玩忽职守、徇私舞弊、滥用职权的。
任一情形 · 「县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关依法给予处分：」
-/
def check_f0a440e9a47d_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f0a440e9a47d_35 (x1 x2 x3 x4 : Bool) :
    check_f0a440e9a47d_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f0a440e9a47d_35, and_assoc]
example : (check_f0a440e9a47d_35 false false false false, check_f0a440e9a47d_35 false false false true, check_f0a440e9a47d_35 true false false false) =
    (false, true, true) := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文
第三十六条　违反本条例第十一条第二款规定，建设单位在开展咨询、设计、施工、监理、检验检测、材料设备购置以及相关招标活动时，未明示建筑工程绿色建筑标准等级或者参数要求的，由县级以上人民政府城市管理部门责令改正，可并处二十万元以上三十万元以下的罚款。
违反本条例第十七条规定，建设单位未对建筑是否符合绿色建筑标准等级进行验收，或者将不符合绿色建筑标准等级相关要求的建筑工程通过竣工验收的，由县级以上人民政府城市管理部门责令限期改正，处三十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上三十万元以下的罚款」
-/
def check_f0a440e9a47d_36 := inBand 20000000 30000000
theorem rule_f0a440e9a47d_36 (fen : Nat) :
    check_f0a440e9a47d_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_f0a440e9a47d_36 19999999, check_f0a440e9a47d_36 20000000, check_f0a440e9a47d_36 30000000, check_f0a440e9a47d_36 30000001) =
    (false, true, true, false) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第二十五条　违反本条例第十条第一款规定，自建房屋安全责任人拒不进行安全性鉴定，可能影响他人或者公共安全的，由县级以上人民政府住房城乡建设主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_79468768a60d_25 := inBand 100000 1000000
theorem rule_79468768a60d_25 (fen : Nat) :
    check_79468768a60d_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_79468768a60d_25 99999, check_79468768a60d_25 100000, check_79468768a60d_25 1000000, check_79468768a60d_25 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第二十六条　违反本条例第十一条规定，自建房屋安全责任人未及时采取维修、加固、停用、拆除等处置措施，可能影响他人或者公共安全的，由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门责令改正；拒不改正的，处二千元以上二万元以下罚款，情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_79468768a60d_26 := inBand 200000 2000000
theorem rule_79468768a60d_26 (fen : Nat) :
    check_79468768a60d_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_79468768a60d_26 199999, check_79468768a60d_26 200000, check_79468768a60d_26 2000000, check_79468768a60d_26 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第二十七条　违反本条例第十二条规定，出租危险房屋或者将危险房屋用于生产经营、公益事业及其他涉及公共安全活动的，由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门责令改正；拒不改正的，责令停产停业整顿，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_79468768a60d_27 := inBand 1000000 5000000
theorem rule_79468768a60d_27 (fen : Nat) :
    check_79468768a60d_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_79468768a60d_27 999999, check_79468768a60d_27 1000000, check_79468768a60d_27 5000000, check_79468768a60d_27 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第三十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_79468768a60d_33 := reached 20230101
theorem rule_79468768a60d_33 (d : Nat) (h : check_79468768a60d_33 d) (later : Nat) (le : d ≤ later) :
    check_79468768a60d_33 later := reached_later h le
example : ¬ check_79468768a60d_33 20221231 ∧ check_79468768a60d_33 20230101 := by
  unfold check_79468768a60d_33 reached
  decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文
第三十四条　违反本条例第二十四条规定，在自然保护区进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的自然人、法人和非法人组织，由县级以上人民政府林业主管部门、生态环境部门按照职责责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_49216ee8e179_34 := inBand 200000 1000000
theorem rule_49216ee8e179_34 (fen : Nat) :
    check_49216ee8e179_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_49216ee8e179_34 199999, check_49216ee8e179_34 200000, check_49216ee8e179_34 1000000, check_49216ee8e179_34 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文
第四十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_49216ee8e179_40 := reached 20240501
theorem rule_49216ee8e179_40 (d : Nat) (h : check_49216ee8e179_40 d) (later : Nat) (le : d ≤ later) :
    check_49216ee8e179_40 later := reached_later h le
example : ¬ check_49216ee8e179_40 20240430 ∧ check_49216ee8e179_40 20240501 := by
  unfold check_49216ee8e179_40 reached
  decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文
第四十六条　违反本条例第二十四条、第二十六条规定，有下列行为之一的，由县级以上人民政府有关部门责令停止使用，限期整改，处五万元以上十万元以下的罚款：
（一）新建、改建、扩建建设项目没有按照规定配套建设、验收节约用水设施，建设项目擅自投产使用的；
（二）工业生产的设备冷却水、空调冷却水、锅炉冷凝水等未循环使用或者未回收利用的。
任一情形 · 「违反本条例第二十四条、第二十六条规定，有下列行为之一的，由县级以上人民政府有关部门责令停止使用，限期整改，处五万元以上十万元以下的罚款：」
-/
def check_bbd6fd231906_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bbd6fd231906_46 (x1 x2 : Bool) :
    check_bbd6fd231906_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bbd6fd231906_46]
example : (check_bbd6fd231906_46 false false, check_bbd6fd231906_46 false true, check_bbd6fd231906_46 true false) =
    (false, true, true) := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文
第四十七条　违反本条例第三十七条规定，在再生水输配管线覆盖区域内，工业生产用水拒绝使用符合用水水质要求的再生水，或者园林绿化、环境卫生和住宅小区、单位内部景观绿化以及施工、洗车等拒绝使用再生水的，由县级以上人民政府水行政主管部门或者其他有关行业主管部门责令限期改正，处一万元以上五万元以下罚款；拒不改正的，责令停止取水或者吊销取水许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bbd6fd231906_47 := inBand 1000000 5000000
theorem rule_bbd6fd231906_47 (fen : Nat) :
    check_bbd6fd231906_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bbd6fd231906_47 999999, check_bbd6fd231906_47 1000000, check_bbd6fd231906_47 5000000, check_bbd6fd231906_47 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文
第二十二条　用能单位不得有下列行为：
（一）新建、扩建技术落后、严重浪费能源的项目；
（二）使用国家明令淘汰的用能设备、生产工艺；
（三）将淘汰的用能设备、生产工艺转让给他人使用；
（四）引进落后的用能技术、设备和材料；
（五）超过单位产品能耗限额用能；
（六）其他违反节能法律、法规、国家用能规定的行为。
禁止行为 · 「用能单位不得有下列行为：」
-/
def check_2b082d3eb167_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2b082d3eb167_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2b082d3eb167_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2b082d3eb167_22, and_assoc]
example : (check_2b082d3eb167_22 false false false false false false, check_2b082d3eb167_22 false false false false false true, check_2b082d3eb167_22 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
