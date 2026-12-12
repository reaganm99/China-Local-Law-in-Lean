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

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文
第二十六条　禁止下列破坏历史建筑和传统风貌建筑的行为：
（一）生产、储存、经营易燃、易爆和腐蚀性物品；
（二）改变建筑外部造型、风格；
（三）在屋顶、露台或者利用房屋外墙搭建建（构）筑物；
（四）损坏建筑主体承重结构或者以其他方式危害建筑物主体安全；
（五）装修、装饰沿街建筑外立面时，擅自增设门窗，占用街巷道路空间、沿街建筑外墙空间和庭院公共空间；
（六）悬挂、安装、设置对历史建筑和传统风貌建筑空间环境或者景观风貌造成破坏的各类广告、招牌、设施设备等；
（七）法律、法规规定的其他破坏行为。
禁止行为 · 「禁止下列破坏历史建筑和传统风貌建筑的行为：」
-/
def check_44cd8f29d895_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_44cd8f29d895_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_44cd8f29d895_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_44cd8f29d895_26, and_assoc]
example : (check_44cd8f29d895_26 false false false false false false false, check_44cd8f29d895_26 false false false false false false true, check_44cd8f29d895_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文
第四十八条　违反本条例第十二条第三款规定的，由综合行政执法部门责令限期改正，逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_44cd8f29d895_48 := inBand 1000000 5000000
theorem rule_44cd8f29d895_48 (fen : Nat) :
    check_44cd8f29d895_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_44cd8f29d895_48 999999, check_44cd8f29d895_48 1000000, check_44cd8f29d895_48 5000000, check_44cd8f29d895_48 5000001) =
    (false, true, true, false) := by decide

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文
第四十九条　违反本条例规定，有下列行为之一的，由相关行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，并处以罚款，造成损失的，依法承担赔偿责任：
（一）生产、储存、经营易燃、易爆和腐蚀性物品；
（二）损坏建筑主体承重结构或者以其他方式危害建筑物主体安全。
有前款第一项行为的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；有前款第二项行为的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_44cd8f29d895_49 := inBand 50000000 100000000
theorem rule_44cd8f29d895_49 (fen : Nat) :
    check_44cd8f29d895_49 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_44cd8f29d895_49 49999999, check_44cd8f29d895_49 50000000, check_44cd8f29d895_49 100000000, check_44cd8f29d895_49 100000001) =
    (false, true, true, false) := by decide

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文
第五十条　违反本条例规定，国家机关及其工作人员有下列情形之一，尚不构成犯罪的，由市、县级人民政府或者有关行政主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未组织或者未按照法定程序组织编制、报批、修改、公布保护规划的；
（二）未按照法定程序履行审批职责的；
（三）未按照本条例第三十条、第三十一条的规定，制定保障方案、整治方案的；
（四）未按照规定对历史文化街区、名镇、名村开展日常巡查保护或者未履行对历史建筑和传统风貌建筑安全、消防安全监管职责的；
（五）未履行或者未按照要求履行其他相关职责，导致遵义历史文化名城保护工作受到严重影响，或者列入保护名录的保护对象的历史、艺术、文化等价值受到破坏性影响的。
任一情形 · 「违反本条例规定，国家机关及其工作人员有下列情形之一，尚不构成犯罪的，由市、县级人民政府或者有关行政主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_44cd8f29d895_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44cd8f29d895_50 (x1 x2 x3 x4 x5 : Bool) :
    check_44cd8f29d895_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44cd8f29d895_50, and_assoc]
example : (check_44cd8f29d895_50 false false false false false, check_44cd8f29d895_50 false false false false true, check_44cd8f29d895_50 true false false false false) =
    (false, true, true) := by decide

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文
第十五条　在农村公路、农村公路用地范围内以及对农村公路附属设施，禁止下列行为：
（一）搭建临时棚屋、摆摊设点；
（二）堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品；
（三）损坏、擅自移动、涂改、遮挡公路附属设施或者利用公路附属设施架设管道、悬挂物品；
（四）利用公路边沟排放污物或者进行其他损坏、污染公路和影响公路畅通的行为；
（五）利用公路桥梁进行牵拉、吊装等危及公路桥梁安全的施工作业；
（六）利用公路桥梁（含桥下空间）、公路隧道、涵洞堆放物品，搭建设施以及铺设高压电线和输送易燃易爆或者其他有毒有害气体、液体的管道；
（七）将公路作为检验车辆制动性能的试车场地；
（八）在公路路肩边缘之外填土影响公路排水；
（九）法律法规禁止的其他行为。
禁止行为 · 「在农村公路、农村公路用地范围内以及对农村公路附属设施，禁止下列行为：」
-/
def check_be816bd445be_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_be816bd445be_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_be816bd445be_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_be816bd445be_15, and_assoc]
example : (check_be816bd445be_15 false false false false false false false false false, check_be816bd445be_15 false false false false false false false false true, check_be816bd445be_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文
第三十七条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_be816bd445be_37 := reached 20251001
theorem rule_be816bd445be_37 (d : Nat) (h : check_be816bd445be_37 d) (later : Nat) (le : d ≤ later) :
    check_be816bd445be_37 later := reached_later h le
example : ¬ check_be816bd445be_37 20250930 ∧ check_be816bd445be_37 20251001 := by
  unfold check_be816bd445be_37 reached
  decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第二十条　凤凰山公园内禁止下列不利于森林防火的行为：
（一）吸烟；
（二）燃放孔明灯、烟花爆竹，在非宗教活动场所焚烧香蜡纸烛；
（三）倾倒未熄灭的香灰、煤灰；
（四）燃烧枯枝落叶、秸秆、枯草等易燃物；
（五）户外烧烤等野炊活动；
（六）占用森林防火通道；
（七）其他野外用火行为。
禁止行为 · 「凤凰山公园内禁止下列不利于森林防火的行为：」
-/
def check_7f17e2c29315_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7f17e2c29315_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7f17e2c29315_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7f17e2c29315_20, and_assoc]
example : (check_7f17e2c29315_20 false false false false false false false, check_7f17e2c29315_20 false false false false false false true, check_7f17e2c29315_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第二十九条　凤凰山公园内禁止下列破坏生态环境的行为：
（一）攀折树枝、采摘果实、采挖花草或者药材；
（二）放生、种植外来入侵物种；
（三）随地便溺，乱扔瓜果皮核和纸屑；
（四）堆放生活、建筑垃圾；
（五）刻画树木、设施或者张贴广告；
（六）丢弃或者填埋畜禽尸体等废弃物；
（七）法律法规禁止的其他行为。
禁止行为 · 「凤凰山公园内禁止下列破坏生态环境的行为：」
-/
def check_7f17e2c29315_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7f17e2c29315_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7f17e2c29315_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7f17e2c29315_29, and_assoc]
example : (check_7f17e2c29315_29 false false false false false false false, check_7f17e2c29315_29 false false false false false false true, check_7f17e2c29315_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第三十七条　烈士陵园管理区域内禁止下列行为：
（一）大声喧哗、嬉戏打闹；
（二）倚靠、攀爬烈士纪念设施；
（三）污损、刻画、破坏烈士纪念设施；
（四）携带易燃易爆、有毒、危险物品进入烈士陵园；
（五）开展羽毛球、陀螺、广场舞等文化娱乐和体育健身活动；
（六）进行低俗庸俗的网络视频直播或者摄影摄像；
（七）穿戴违反法律规定或者有损公序良俗的奇装异服；
（八）在规定地点以外的区域燃烧香蜡纸烛；
（九）其他有损烈士陵园庄严、肃穆、优美环境和氛围的行为。
禁止行为 · 「烈士陵园管理区域内禁止下列行为：」
-/
def check_7f17e2c29315_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7f17e2c29315_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7f17e2c29315_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7f17e2c29315_37, and_assoc]
example : (check_7f17e2c29315_37 false false false false false false false false false, check_7f17e2c29315_37 false false false false false false false false true, check_7f17e2c29315_37 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第四十五条　违反本条例第二十一条第五项规定的，由凤凰山公园管理机构予以劝阻，责令驶出；拒不驶出的，由公安机关对非机动车驾驶人给予警告或者处以5元以上50元以下的罚款，对机动车驾驶人给予警告或者处以20元以上200元以下的罚款。
罚款区间 · 「5元以上50元以下的罚款」
-/
def check_7f17e2c29315_45 := inBand 500 5000
theorem rule_7f17e2c29315_45 (fen : Nat) :
    check_7f17e2c29315_45 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_7f17e2c29315_45 499, check_7f17e2c29315_45 500, check_7f17e2c29315_45 5000, check_7f17e2c29315_45 5001) =
    (false, true, true, false) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第四十七条　违反本条例第三十一条第二款规定的，由凤凰山公园管理机构责令停止违法行为，限期采取补救措施；拒不停止或者逾期未采取补救措施的，由综合行政执法部门处以5000元以上5万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_7f17e2c29315_47 := inBand 500000 5000000
theorem rule_7f17e2c29315_47 (fen : Nat) :
    check_7f17e2c29315_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7f17e2c29315_47 499999, check_7f17e2c29315_47 500000, check_7f17e2c29315_47 5000000, check_7f17e2c29315_47 5000001) =
    (false, true, true, false) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第五十一条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_7f17e2c29315_51 := reached 20211201
theorem rule_7f17e2c29315_51 (d : Nat) (h : check_7f17e2c29315_51 d) (later : Nat) (le : d ≤ later) :
    check_7f17e2c29315_51 later := reached_later h le
example : ¬ check_7f17e2c29315_51 20211130 ∧ check_7f17e2c29315_51 20211201 := by
  unfold check_7f17e2c29315_51 reached
  decide

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文
第二十三条　本办法自2023年10月1日起施行。
施行日 · 「本办法自2023年10月1日起施行。」
-/
def check_ae4a7c487d4c_23 := reached 20231001
theorem rule_ae4a7c487d4c_23 (d : Nat) (h : check_ae4a7c487d4c_23 d) (later : Nat) (le : d ≤ later) :
    check_ae4a7c487d4c_23 later := reached_later h le
example : ¬ check_ae4a7c487d4c_23 20230930 ∧ check_ae4a7c487d4c_23 20231001 := by
  unfold check_ae4a7c487d4c_23 reached
  decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第四十九条　市人民代表大会及其常务委员会制定的地方性法规和常务委员会作出的法规解释，由常务委员会在会议通过后十五日内向省人民代表大会常务委员会提出报请批准的报告，并附送有关说明及参阅资料。
省人民代表大会常务委员会采取附审议意见方式批准的地方性法规，由法制工作机构按照所附审议意见修改。
日数余量 · 「十五日内」
-/
def check_125278d274f5_49 := remaining .day 15
theorem rule_125278d274f5_49 (used : Nat) :
    (∃ r : Int, check_125278d274f5_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_125278d274f5_49 .day 14, check_125278d274f5_49 .day 15, check_125278d274f5_49 .day 16, check_125278d274f5_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第五十三条　本市地方性法规规定由市人民政府或者有关机关制定具体规定的，应当在法规施行之日起一年内制定并公布，公布后三十日内报常务委员会备案。对配套的具体规定制定期限另有规定的，从其规定。
本市地方性法规规定市人民政府或者有关机关制定具体规定，因特殊原因不能在规定期限内制定并公布的，应当向常务委员会报告。
日数余量 · 「三十日内」
-/
def check_125278d274f5_53 := remaining .day 30
theorem rule_125278d274f5_53 (used : Nat) :
    (∃ r : Int, check_125278d274f5_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_125278d274f5_53 .day 29, check_125278d274f5_53 .day 30, check_125278d274f5_53 .day 31, check_125278d274f5_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第六十一条　市人民政府规章应当在公布后三十日内报市人民代表大会常务委员会备案。报送备案的资料包括备案报告、规章正式文本、说明和制定依据等。
日数余量 · 「三十日内」
-/
def check_125278d274f5_61 := remaining .day 30
theorem rule_125278d274f5_61 (used : Nat) :
    (∃ r : Int, check_125278d274f5_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_125278d274f5_61 .day 29, check_125278d274f5_61 .day 30, check_125278d274f5_61 .day 31, check_125278d274f5_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第六十四条　市人民政府规章有下列情形之一的，市人民代表大会常务委员会可以依法予以撤销：
（一）超越权限的；
（二）同宪法、法律、行政法规以及省、本市地方性法规相抵触的；
（三）没有法律、行政法规以及省、本市地方性法规的依据，减损公民、法人和其他组织权利或者增加其义务的；
（四）规章之间对同一事项的规定不一致，应当改变或者撤销其中一方规定的；
（五）规章的规定被认为不适当，应当予以改变或者撤销的；
（六）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，市人民代表大会常务委员会可以依法予以撤销：」
-/
def check_125278d274f5_64 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_125278d274f5_64 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_125278d274f5_64 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_125278d274f5_64, and_assoc]
example : (check_125278d274f5_64 false false false false false false, check_125278d274f5_64 false false false false false true, check_125278d274f5_64 true false false false false false) =
    (false, true, true) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文
第六十七条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_125278d274f5_67 := reached 20250401
theorem rule_125278d274f5_67 (d : Nat) (h : check_125278d274f5_67 d) (later : Nat) (le : d ≤ later) :
    check_125278d274f5_67 later := reached_later h le
example : ¬ check_125278d274f5_67 20250331 ∧ check_125278d274f5_67 20250401 := by
  unfold check_125278d274f5_67 reached
  decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第十条　任何单位和个人都有享受良好绿化环境的权利，有爱护绿地和绿化设施的义务。对破坏绿地和绿化设施的行为，有权劝阻、投诉和举报。
城市绿化行政主管部门接到投诉、举报后应当调查处理，并在受理之日起30日内将处理情况答复投诉人、举报人。
日数余量 · 「30日内」
-/
def check_1ee5a8e4eebe_10 := remaining .day 30
theorem rule_1ee5a8e4eebe_10 (used : Nat) :
    (∃ r : Int, check_1ee5a8e4eebe_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1ee5a8e4eebe_10 .day 29, check_1ee5a8e4eebe_10 .day 30, check_1ee5a8e4eebe_10 .day 31, check_1ee5a8e4eebe_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十一条　禁止下列损害居住区公共绿地的行为：
（一）擅自改变公共绿地使用性质；
（二）以栅栏、篱笆等形式占用公共绿地；
（三）种植蔬菜作物、粮食作物等方式破坏公共绿地；
（四）其他损害公共绿地的行为。
禁止行为 · 「禁止下列损害居住区公共绿地的行为：」
-/
def check_1ee5a8e4eebe_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1ee5a8e4eebe_31 (x1 x2 x3 x4 : Bool) :
    check_1ee5a8e4eebe_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1ee5a8e4eebe_31, and_assoc]
example : (check_1ee5a8e4eebe_31 false false false false, check_1ee5a8e4eebe_31 false false false true, check_1ee5a8e4eebe_31 true false false false) =
    (false, true, true) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十五条　禁止下列损害城市绿地、树木和绿化设施的行为：
（一）进入或者踩踏设有明示禁止标志的绿地；
（二）依树搭棚、架设天线，钉、拴树木，剥刮树皮，损害根系；
（三）以水泥、沥青等硬化树穴，向树穴倾倒热水、有害物质；
（四）在绿地内堆物、停车、挖坑取土、动用明火、开垦种植、倾倒废弃物；
（五）损毁花坛、绿篱等园林绿化设施；
（六）违反有关规定截除树木主干、去除树冠；
（七）其他损害城市绿地和绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿地、树木和绿化设施的行为：」
-/
def check_1ee5a8e4eebe_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1ee5a8e4eebe_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1ee5a8e4eebe_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1ee5a8e4eebe_35, and_assoc]
example : (check_1ee5a8e4eebe_35 false false false false false false false, check_1ee5a8e4eebe_35 false false false false false false true, check_1ee5a8e4eebe_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十七条　违反本条例第二十五条规定，城市绿化养护管理责任单位或者个人未履行养护管理责任或者养护管理不当造成城市绿地、树木和绿化设施损害的，由综合行政执法部门责令限期改正，恢复原状；逾期不改正的，按照下列规定给予处罚：
（一）违反第一项、第二项、第三项规定，处以500元以上2000元以下罚款；
（二）违反第四项规定，处以2000元以上5000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_1ee5a8e4eebe_37 := inBand 50000 200000
theorem rule_1ee5a8e4eebe_37 (fen : Nat) :
    check_1ee5a8e4eebe_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1ee5a8e4eebe_37 49999, check_1ee5a8e4eebe_37 50000, check_1ee5a8e4eebe_37 200000, check_1ee5a8e4eebe_37 200001) =
    (false, true, true, false) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十八条　违反本条例第三十条规定，未经批准临时占用城市绿地或者不按照批准的位置、面积和期限占用城市绿地的，由综合行政执法部门责令限期改正，恢复原状；逾期不改正的，按照违法占用的绿地面积处以每日每平方米30元以上100元以下罚款。
罚款区间 · 「30元以上100元以下罚款」
-/
def check_1ee5a8e4eebe_38 := inBand 3000 10000
theorem rule_1ee5a8e4eebe_38 (fen : Nat) :
    check_1ee5a8e4eebe_38 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (check_1ee5a8e4eebe_38 2999, check_1ee5a8e4eebe_38 3000, check_1ee5a8e4eebe_38 10000, check_1ee5a8e4eebe_38 10001) =
    (false, true, true, false) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十九条　违反本条例第三十一条规定，损害居住区公共绿地的，由综合行政执法部门责令限期改正，恢复原状；逾期不改正的，处以500元以上1000元以下罚款；情节严重的，处以1000元以上5000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_1ee5a8e4eebe_39 := inBand 50000 100000
theorem rule_1ee5a8e4eebe_39 (fen : Nat) :
    check_1ee5a8e4eebe_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1ee5a8e4eebe_39 49999, check_1ee5a8e4eebe_39 50000, check_1ee5a8e4eebe_39 100000, check_1ee5a8e4eebe_39 100001) =
    (false, true, true, false) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第四十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1ee5a8e4eebe_44 := reached 20230101
theorem rule_1ee5a8e4eebe_44 (d : Nat) (h : check_1ee5a8e4eebe_44 d) (later : Nat) (le : d ≤ later) :
    check_1ee5a8e4eebe_44 later := reached_later h le
example : ¬ check_1ee5a8e4eebe_44 20221231 ∧ check_1ee5a8e4eebe_44 20230101 := by
  unfold check_1ee5a8e4eebe_44 reached
  decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文
第三十条　燃气用户不得有下列行为：
（一）横放、倒置、加热气瓶，倾倒残液，用气瓶相互转充或者将气瓶改充其他介质燃气；
（二）擅自安装、改装、拆除户内燃气管道设施和燃气计量装置；
（三）对室内燃气管道及设施进行包封和暗埋；
（四）将装有燃气设施的厨房改装为卧室、浴室和卫生间；
（五）在装有燃气设施的厨房、锅炉房内住人或者堆放易燃、易爆化学品；
（六）盗用燃气；
（七）其他危及燃气设施安全的行为。
禁止行为 · 「燃气用户不得有下列行为：」
-/
def check_4d130ce14541_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4d130ce14541_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4d130ce14541_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4d130ce14541_30, and_assoc]
example : (check_4d130ce14541_30 false false false false false false false, check_4d130ce14541_30 false false false false false false true, check_4d130ce14541_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文
第三十四条　违反本条例第二十七条第一款规定，燃气经营者向高层民用建筑及其地下部分的用户提供瓶装燃气的，由燃气管理部门责令限期改正，处二万元以上十万元以下的罚款。
违反本条例第二十七条第二款规定，燃气经营者利用机动车辆或者其他运输工具流动销售瓶装燃气的，由燃气管理部门责令限期改正，逾期未改正的，处三万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_4d130ce14541_34 := inBand 2000000 10000000
theorem rule_4d130ce14541_34 (fen : Nat) :
    check_4d130ce14541_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4d130ce14541_34 1999999, check_4d130ce14541_34 2000000, check_4d130ce14541_34 10000000, check_4d130ce14541_34 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文
第三十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_4d130ce14541_37 := reached 20241201
theorem rule_4d130ce14541_37 (d : Nat) (h : check_4d130ce14541_37 d) (later : Nat) (le : d ≤ later) :
    check_4d130ce14541_37 later := reached_later h le
example : ¬ check_4d130ce14541_37 20241130 ∧ check_4d130ce14541_37 20241201 := by
  unfold check_4d130ce14541_37 reached
  decide

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文
第三十四条　违反本条例第二十四条第六项、第七项行为之一的，由生态环境主管部门或者其他负有监督管理职责的部门责令停止违法行为，处一万元以上十万元以下罚款；情节较轻的，处警告或者一千元以上一万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_45ea263bbe27_34 := inBand 1000000 10000000
theorem rule_45ea263bbe27_34 (fen : Nat) :
    check_45ea263bbe27_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_45ea263bbe27_34 999999, check_45ea263bbe27_34 1000000, check_45ea263bbe27_34 10000000, check_45ea263bbe27_34 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文
第三十五条　各级人民政府及其有关主管部门，违反本条例规定有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分或者处理，并可以向社会公开：
（一）制定或者出台与市辖区集中式饮用水水源保护相违背的文件或者规划，造成重大损失的；
（二）不按照规定落实市辖区集中式饮用水水源保护各项规定，经督促整改仍不改正的；
（三）擅自变更市辖区集中式饮用水水源保护区范围或者在饮用水水源保护区范围内违规审批建设项目的；
（四）因监督管理失职，导致本辖区饮用水源水质不达标的；
（五）对饮用水水源保护区内的不能确定责任人的污染源，不及时清理的；
（六）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即采取应急措施并及时报告的；
（七）不正确履行属地监管职责，对市辖区集中式饮用水水源保护区、准保护区内的违法行为不制止、不报告、不查处，造成严重后果的；
（八）泄露举报人相关信息的；
（九）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府及其有关主管部门，违反本条例规定有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分或者处理，并可以向社会公开：」
-/
def check_45ea263bbe27_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_45ea263bbe27_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_45ea263bbe27_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_45ea263bbe27_35, and_assoc]
example : (check_45ea263bbe27_35 false false false false false false false false false, check_45ea263bbe27_35 false false false false false false false false true, check_45ea263bbe27_35 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文
第四十二条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_8fba0bbacc4f_42 := reached 20180701
theorem rule_8fba0bbacc4f_42 (d : Nat) (h : check_8fba0bbacc4f_42 d) (later : Nat) (le : d ≤ later) :
    check_8fba0bbacc4f_42 later := reached_later h le
example : ¬ check_8fba0bbacc4f_42 20180630 ∧ check_8fba0bbacc4f_42 20180701 := by
  unfold check_8fba0bbacc4f_42 reached
  decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文
第五十五条　违反本条例第三十条第二款规定，在湘江城区以及近郊河道内有清洗车辆、放任饲养的动物在河内游泳等污染水体行为的，由城市综合行政执法部门责令改正，拒不改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1c72648fcff6_55 := inBand 10000 50000
theorem rule_1c72648fcff6_55 (fen : Nat) :
    check_1c72648fcff6_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1c72648fcff6_55 9999, check_1c72648fcff6_55 10000, check_1c72648fcff6_55 50000, check_1c72648fcff6_55 50001) =
    (false, true, true, false) := by decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文
第五十六条　违反本条例第三十一条规定，在湘江河道控制线内除河道保护工程、绿化景观工程外，新建建筑物、构筑物的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，依法强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1c72648fcff6_56 := inBand 1000000 10000000
theorem rule_1c72648fcff6_56 (fen : Nat) :
    check_1c72648fcff6_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1c72648fcff6_56 999999, check_1c72648fcff6_56 1000000, check_1c72648fcff6_56 10000000, check_1c72648fcff6_56 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文
第五十八条　违反本条例第四十条规定，在城镇污水收集管网覆盖的区域，排水单位和个人违规向湘江水体设置直排生活污水的或者未按照国家有关规定将污水排入城镇排水设施，在雨水污水分流地区将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_1c72648fcff6_58 := inBand 10000000 20000000
theorem rule_1c72648fcff6_58 (fen : Nat) :
    check_1c72648fcff6_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_1c72648fcff6_58 9999999, check_1c72648fcff6_58 10000000, check_1c72648fcff6_58 20000000, check_1c72648fcff6_58 20000001) =
    (false, true, true, false) := by decide

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文
第三十二条　本条例自2026年9月23日起施行。
施行日 · 「本条例自2026年9月23日起施行。」
-/
def check_6e353f3c5383_32 := reached 20260923
theorem rule_6e353f3c5383_32 (d : Nat) (h : check_6e353f3c5383_32 d) (later : Nat) (le : d ≤ later) :
    check_6e353f3c5383_32 later := reached_later h le
example : ¬ check_6e353f3c5383_32 20260922 ∧ check_6e353f3c5383_32 20260923 := by
  unfold check_6e353f3c5383_32 reached
  decide

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文
第十五条　不可移动红色文化遗存保护区域禁止实施下列行为：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）擅自修缮、迁移、拆除不可移动红色文化遗存；
（三）刻划、涂污、破坏、损毁不可移动红色文化遗存本体及其附属设施；
（四）擅自存放易燃、易爆、易腐蚀等物品；
（五）损毁或者擅自移动、拆除红色文化遗存保护标识；
（六）违规使用水、电、气、火等；
（七）设置与红色文化遗存主题明显不符的门店招牌、标志标识、广告等；
（八）开展与红色文化遗存主题明显不符的销售、游艺、表演等活动；
（九）有损红色文化遗存环境和氛围、违反公序良俗的其他行为。
禁止行为 · 「不可移动红色文化遗存保护区域禁止实施下列行为：」
-/
def check_450d4ff73c7e_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_450d4ff73c7e_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_450d4ff73c7e_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_450d4ff73c7e_15, and_assoc]
example : (check_450d4ff73c7e_15 false false false false false false false false false, check_450d4ff73c7e_15 false false false false false false false false true, check_450d4ff73c7e_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文
第二十八条　本条例自2026年1月15日起施行。
施行日 · 「本条例自2026年1月15日起施行。」
-/
def check_450d4ff73c7e_28 := reached 20260115
theorem rule_450d4ff73c7e_28 (d : Nat) (h : check_450d4ff73c7e_28 d) (later : Nat) (le : d ≤ later) :
    check_450d4ff73c7e_28 later := reached_later h le
example : ¬ check_450d4ff73c7e_28 20260114 ∧ check_450d4ff73c7e_28 20260115 := by
  unfold check_450d4ff73c7e_28 reached
  decide

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文
第十七条　禁止在红高粱生产环境保护区实施下列行为：
（一）侵占、毁坏基础设施或者标识标牌；
（二）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；
（三）使用剧毒、高毒或者高残留农药；
（四）使用不符合国家强制性标准的灌溉用水；
（五）使用生活垃圾作为肥料；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止在红高粱生产环境保护区实施下列行为：」
-/
def check_784c67c78cf2_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_784c67c78cf2_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_784c67c78cf2_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_784c67c78cf2_17, and_assoc]
example : (check_784c67c78cf2_17 false false false false false false, check_784c67c78cf2_17 false false false false false true, check_784c67c78cf2_17 true false false false false false) =
    (false, true, true) := by decide

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文
第十八条　禁止在红高粱收购、贮运中实施下列行为：
（一）掺杂掺假、以假充真、以次充好；
（二）未向收购地县级人民政府粮食和储备主管部门备案或者提供虚假备案信息的企业擅自开展红高粱收购；
（三）与可能对红高粱产生污染的有毒有害物质混存；
（四）使用国家禁止使用的化学药剂或者超量使用化学药剂；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止在红高粱收购、贮运中实施下列行为：」
-/
def check_784c67c78cf2_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_784c67c78cf2_18 (x1 x2 x3 x4 x5 : Bool) :
    check_784c67c78cf2_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_784c67c78cf2_18, and_assoc]
example : (check_784c67c78cf2_18 false false false false false, check_784c67c78cf2_18 false false false false true, check_784c67c78cf2_18 true false false false false) =
    (false, true, true) := by decide

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文
第二十条　违反本规定第十八条第一项规定的，由市场监督管理部门责令改正，没收收购、贮运的红高粱，并处以违法收购、贮运红高粱货值金额50%以上3倍以下罚款；有违法所得的，并处没收违法所得；情节严重的，吊销营业执照。
违反本规定第十八条第二项规定的，红高粱收购企业未按照规定备案或者提供虚假备案信息的，由有权处理的主管部门责令改正，给予警告，拒不改正的，处以2万元以上5万元以下罚款。
违反本规定第十八条第三项、第四项规定的，由有权处理的主管部门责令改正，给予警告；被污染的红高粱不得非法销售、加工；销售出库的，由综合行政执法部门没收违法所得，并责令召回被污染的红高粱；违法销售出库的红高粱货值金额不足1万元的，并处以1万元以上5万元以下罚款，货值金额1万元以上的，并处以货值金额1倍以上5倍以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_784c67c78cf2_20 := inBand 2000000 5000000
theorem rule_784c67c78cf2_20 (fen : Nat) :
    check_784c67c78cf2_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_784c67c78cf2_20 1999999, check_784c67c78cf2_20 2000000, check_784c67c78cf2_20 5000000, check_784c67c78cf2_20 5000001) =
    (false, true, true, false) := by decide

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文
第二十三条　本规定自2023年11月1日起施行。
施行日 · 「本规定自2023年11月1日起施行。」
-/
def check_784c67c78cf2_23 := reached 20231101
theorem rule_784c67c78cf2_23 (d : Nat) (h : check_784c67c78cf2_23 d) (later : Nat) (le : d ≤ later) :
    check_784c67c78cf2_23 later := reached_later h le
example : ¬ check_784c67c78cf2_23 20231031 ∧ check_784c67c78cf2_23 20231101 := by
  unfold check_784c67c78cf2_23 reached
  decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第十四条　不动产权属登记部门对未取得或者不符合建设工程规划条件核实意见的建（构）筑物，当事人申请办理不动产权属登记的，不予登记，但法律、行政法规另有规定的除外。
正在接受调查处理的违法建（构）筑物，查处机关应当书面告知不动产权属登记部门，由不动产权属登记部门暂缓办理权属登记。违法情形消除后，查处机关应当在5个工作日内书面告知不动产权属登记部门。
工作日数余量 · 「5个工作日内」
-/
def check_a47651b214d0_14 := remaining .workday 5
theorem rule_a47651b214d0_14 (used : Nat) :
    (∃ r : Int, check_a47651b214d0_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a47651b214d0_14 .workday 4, check_a47651b214d0_14 .workday 5, check_a47651b214d0_14 .workday 6, check_a47651b214d0_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第十七条　任何单位和个人均有权投诉、举报违法建设。
自然资源主管部门、乡镇人民政府应当建立投诉、举报制度，向社会公布违法建设投诉、举报电话、电子邮箱，对投诉、举报及时调查处理，并对投诉、举报人的信息保密。
有关行政机关接到投诉、举报后，应当在20个工作日内将是否立案调查的情况书面告知举报、投诉人；举报、投诉内容属于其他行政机关管辖的，应当在5个工作日内移交其他行政机关处理，相关行政机关收到移交后应当在20个工作日内予以处理，并将是否立案调查的情况书面告知举报、投诉人和移交机关。匿名举报、投诉属实的，有关行政机关应当在其网站上公开处理情况。
工作日数余量 · 「5个工作日内」
-/
def check_a47651b214d0_17 := remaining .workday 5
theorem rule_a47651b214d0_17 (used : Nat) :
    (∃ r : Int, check_a47651b214d0_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a47651b214d0_17 .workday 4, check_a47651b214d0_17 .workday 5, check_a47651b214d0_17 .workday 6, check_a47651b214d0_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第三十三条　对无法采取改正措施消除对规划实施影响，又不能拆除的违法建（构）筑物，自然资源主管部门应当按照下列程序实施：
（一）依照本条例第二十六条规定，对违法建（构）筑物不能拆除情形进行认定并公示；
（二）委托有资质的机构对违法建（构）筑物进行测绘和房屋质量安全鉴定；
（三）向当事人送达行政处罚告知书，告知当事人拟作出处罚的事实、理由和依据，并告知当事人依法享有的权利。当事人在规定期限内提出陈述、申辩的，应当在10个工作日内进行复核；当事人要求听证的，应当依法组织听证；
（四）依法作出行政处罚决定，并送达当事人；
（五）没收实物的，向违法建（构）筑物所在地的同级财政部门移交违法建（构）筑物以及相关资料；没收违法收入的，依法收缴违法收入；并处罚款的，依法收缴罚款。没收违法收入按照处分违法建（构）筑物所得价款计算，尚未处分、无偿处分或者处分价格明显低于同类建（构）筑物市场价格的，应当委托有资质的中介机构评估确定。
工作日数余量 · 「10个工作日内」
-/
def check_a47651b214d0_33 := remaining .workday 10
theorem rule_a47651b214d0_33 (used : Nat) :
    (∃ r : Int, check_a47651b214d0_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a47651b214d0_33 .workday 9, check_a47651b214d0_33 .workday 10, check_a47651b214d0_33 .workday 11, check_a47651b214d0_33 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第三十五条　违反本条例第十八条规定的，由有关主管部门责令停止服务；拒不停止服务的，没收违法所得；对供水、供电等生产经营企业可并处以1万元以上10万元以下罚款；对其他单位和个人处以2000元以上1万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_a47651b214d0_35 := inBand 1000000 10000000
theorem rule_a47651b214d0_35 (fen : Nat) :
    check_a47651b214d0_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a47651b214d0_35 999999, check_a47651b214d0_35 1000000, check_a47651b214d0_35 10000000, check_a47651b214d0_35 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第三十八条　国家机关及其工作人员在违法建设治理工作中，有下列情形之一尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照本条例规定履行日常巡查、制止、报告职责，未能及时发现违法建设的；
（二）接到违法建设举报或者投诉后不受理、不及时查处，不向举报、投诉人反馈违法建设处理情况，或者对依法应当查处的违法建设行为不予查处，对依法应当拆除的违法建（构）筑物不予拆除，情节严重或者造成严重后果的；
（三）不依照本条例规定履行协助义务，情节严重或者造成严重后果的；
（四）拒绝向负有违法建设治理职责的部门提供违法建设的相关资料和证据，阻碍调查，导致违法建设查处工作受阻，情节严重或者造成严重后果的；
（五）在违法建设治理工作中有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「国家机关及其工作人员在违法建设治理工作中，有下列情形之一尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a47651b214d0_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a47651b214d0_38 (x1 x2 x3 x4 x5 : Bool) :
    check_a47651b214d0_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a47651b214d0_38, and_assoc]
example : (check_a47651b214d0_38 false false false false false, check_a47651b214d0_38 false false false false true, check_a47651b214d0_38 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
