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

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文
第六十八条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_6de1e1ec983d_68 := reached 20220801
theorem rule_6de1e1ec983d_68 (d : Nat) (h : check_6de1e1ec983d_68 d) (later : Nat) (le : d ≤ later) :
    check_6de1e1ec983d_68 later := reached_later h le
example : ¬ check_6de1e1ec983d_68 20220731 ∧ check_6de1e1ec983d_68 20220801 := by
  unfold check_6de1e1ec983d_68 reached
  decide

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文
第三十四条　人力资源服务机构开展人力资源服务，不得有下列行为：
（一）发布包含歧视性内容、虚假或者违法的求职、招聘信息；
（二）伪造、涂改、出借、出租、转让人力资源服务许可证；
（三）为无合法身份证件的求职者或者无合法证照的用人单位提供人力资源服务；
（四）介绍未满16周岁的未成年人及法律法规禁止招用的人员就业；
（五）介绍求职者从事法律法规禁止从事的职业；
（六）扣押求职者的居民身份证、毕业证、学历学位证等证件或者向求职者收取押金、保证金等财物；
（七）与用人单位串通，侵害求职者合法权益；
（八）以开展人力资源服务为名牟取不正当利益或者进行其他违法活动；
（九）采取暴力、胁迫、欺诈等不正当手段进行人力资源服务活动；
（十）泄露、违法使用在业务活动中收集或者知悉的用人单位商业秘密、求职者个人信息；
（十一）法律法规禁止的其他行为。
禁止行为 · 「人力资源服务机构开展人力资源服务，不得有下列行为：」
-/
def check_be873c80843f_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_be873c80843f_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_be873c80843f_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_be873c80843f_34, and_assoc]
example : (check_be873c80843f_34 false false false false false false false false false false false, check_be873c80843f_34 false false false false false false false false false false true, check_be873c80843f_34 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文
第四十三条　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（三）不依法履行监督职责或者监督不力，造成严重后果的；
（四）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_be873c80843f_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_be873c80843f_43 (x1 x2 x3 x4 : Bool) :
    check_be873c80843f_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_be873c80843f_43, and_assoc]
example : (check_be873c80843f_43 false false false false, check_be873c80843f_43 false false false true, check_be873c80843f_43 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文
第四十五条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_be873c80843f_45 := reached 20240801
theorem rule_be873c80843f_45 (d : Nat) (h : check_be873c80843f_45 d) (later : Nat) (le : d ≤ later) :
    check_be873c80843f_45 later := reached_later h le
example : ¬ check_be873c80843f_45 20240731 ∧ check_be873c80843f_45 20240801 := by
  unfold check_be873c80843f_45 reached
  decide

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文
第十三条　常委会组成人员应当严格执行廉洁从政从业规定，严格遵守纪律要求，始终保持清正廉洁。
常委会组成人员在履行职责过程中不得有下列行为：
（一）违反中央八项规定及其实施细则精神和自治区相关规定；
（二）违反整治形式主义为基层减负相关要求；
（三）违规干预行政机关、监察机关、司法机关、企事业单位、社会团体等组织的正常工作，违规干预、插手具体司法案件、干部选拔任用或者招标投标等活动；
（四）借助履行职责进行个人职业活动，谋取个人私利；
（五）其他违纪违法和违反履行职责规定的行为。
禁止行为 · 「常委会组成人员在履行职责过程中不得有下列行为：」
-/
def check_ab20a864266f_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ab20a864266f_13 (x1 x2 x3 x4 x5 : Bool) :
    check_ab20a864266f_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ab20a864266f_13, and_assoc]
example : (check_ab20a864266f_13 false false false false false, check_ab20a864266f_13 false false false false true, check_ab20a864266f_13 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文
第四十七条　本规则自2023年3月1日起施行。
施行日 · 「本规则自2023年3月1日起施行。」
-/
def check_fa0928595963_47 := reached 20230301
theorem rule_fa0928595963_47 (d : Nat) (h : check_fa0928595963_47 d) (later : Nat) (le : d ≤ later) :
    check_fa0928595963_47 later := reached_later h le
example : ¬ check_fa0928595963_47 20230228 ∧ check_fa0928595963_47 20230301 := by
  unfold check_fa0928595963_47 reached
  decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第三十二条　人民调解组织对于符合受理条件的民间纠纷，应当及时受理并进行登记；疑难复杂以及接受有关部门委派或者委托调解的纠纷，应当在三个工作日内决定是否受理，并告知当事人和委派或者委托调解的部门。
不符合受理条件的纠纷，人民调解组织应当向当事人说明理由，并告知其依法通过其他途径解决；发现纠纷有可能激化的，应当采取有针对性的预防措施，并及时提交有关机关处理。
工作日数余量 · 「三个工作日内」
-/
def check_396b79cd5006_32 := remaining .workday 3
theorem rule_396b79cd5006_32 (used : Nat) :
    (∃ r : Int, check_396b79cd5006_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_396b79cd5006_32 .workday 2, check_396b79cd5006_32 .workday 3, check_396b79cd5006_32 .workday 4, check_396b79cd5006_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第四十一条　人民调解组织调解民间纠纷，一般应当在受理之日起三十日内调解完结。因特殊情况需要延长的，人民调解员和当事人可以约定延长调解期限。
日数余量 · 「三十日内」
-/
def check_396b79cd5006_41 := remaining .day 30
theorem rule_396b79cd5006_41 (used : Nat) :
    (∃ r : Int, check_396b79cd5006_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_396b79cd5006_41 .day 29, check_396b79cd5006_41 .day 30, check_396b79cd5006_41 .day 31, check_396b79cd5006_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第四十二条　有下列情形之一的，人民调解组织应当终止调解，并告知当事人：
（一）经调解不能达成调解协议的；
（二）当事人拒绝继续接受调解的；
（三）纠纷情况发生变化，不宜继续采用调解方式解决的；
（四）当事人或者委托代理人不遵守调解现场秩序的；
（五）其他应当终止调解的情形。
任一情形 · 「有下列情形之一的，人民调解组织应当终止调解，并告知当事人：」
-/
def check_396b79cd5006_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_396b79cd5006_42 (x1 x2 x3 x4 x5 : Bool) :
    check_396b79cd5006_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_396b79cd5006_42, and_assoc]
example : (check_396b79cd5006_42 false false false false false, check_396b79cd5006_42 false false false false true, check_396b79cd5006_42 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第五十四条　违反本条例规定，有下列情形之一的，由县级以上人民政府司法行政部门责令改正：
（一）人民调解组织的设立、变更不符合规定的；
（二）人民调解组织的名称、标牌标识或者印章不符合规定的；
（三）人民调解员的选聘、解聘和罢免不符合规定的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府司法行政部门责令改正：」
-/
def check_396b79cd5006_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_396b79cd5006_54 (x1 x2 x3 : Bool) :
    check_396b79cd5006_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_396b79cd5006_54, and_assoc]
example : (check_396b79cd5006_54 false false false, check_396b79cd5006_54 false false true, check_396b79cd5006_54 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第五十七条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_396b79cd5006_57 := reached 20231201
theorem rule_396b79cd5006_57 (d : Nat) (h : check_396b79cd5006_57 d) (later : Nat) (le : d ≤ later) :
    check_396b79cd5006_57 later := reached_later h le
example : ¬ check_396b79cd5006_57 20231130 ∧ check_396b79cd5006_57 20231201 := by
  unfold check_396b79cd5006_57 reached
  decide

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文
第五十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_dcc6233eef38_57 := reached 20250101
theorem rule_dcc6233eef38_57 (d : Nat) (h : check_dcc6233eef38_57 d) (later : Nat) (le : d ≤ later) :
    check_dcc6233eef38_57 later := reached_later h le
example : ¬ check_dcc6233eef38_57 20241231 ∧ check_dcc6233eef38_57 20250101 := by
  unfold check_dcc6233eef38_57 reached
  decide

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文
第五十一条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_f0133d5db50e_51 := reached 20230301
theorem rule_f0133d5db50e_51 (d : Nat) (h : check_f0133d5db50e_51 d) (later : Nat) (le : d ≤ later) :
    check_f0133d5db50e_51 later := reached_later h le
example : ¬ check_f0133d5db50e_51 20230228 ∧ check_f0133d5db50e_51 20230301 := by
  unfold check_f0133d5db50e_51 reached
  decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文
第十二条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌违法犯罪尚未查清的；
（二）编造、散布有损中国共产党的领导和社会主义制度，损害国家统一、民族团结的信息或者言论的；
（三）因吸毒、嫖娼、赌博受到行政处罚的；
（四）被行政拘留、司法拘留的；
（五）被吊销律师、公证员执业证书的；
（六）被开除公职、开除军籍或者因违纪违法被辞退解聘的；
（七）从事警务辅助工作合同期未满擅自离职的；
（八）有较为严重的个人不良信用记录的；
（九）国家和自治区规定的其他不宜从事警务辅助工作的。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_07d966e92372_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_07d966e92372_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_07d966e92372_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_07d966e92372_12, and_assoc]
example : (check_07d966e92372_12 false false false false false false false false false, check_07d966e92372_12 false false false false false false false false true, check_07d966e92372_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文
第三十七条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_07d966e92372_37 := reached 20220901
theorem rule_07d966e92372_37 (d : Nat) (h : check_07d966e92372_37 d) (later : Nat) (le : d ≤ later) :
    check_07d966e92372_37 later := reached_later h le
example : ¬ check_07d966e92372_37 20220831 ∧ check_07d966e92372_37 20220901 := by
  unfold check_07d966e92372_37 reached
  decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第二十条　具备开工条件的公路建设项目，由项目法人办理公路工程质量监督手续后,向有管辖权的交通主管部门提出公路施工许可申请，经批准后方可开工建设；有管辖权的交通主管部门收到施工许可申请后，应当在15个工作日内作出是否批准的决定，并予以书面答复。
工作日数余量 · 「15个工作日内」
-/
def check_e82a8b2dd0b1_20 := remaining .workday 15
theorem rule_e82a8b2dd0b1_20 (used : Nat) :
    (∃ r : Int, check_e82a8b2dd0b1_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e82a8b2dd0b1_20 .workday 14, check_e82a8b2dd0b1_20 .workday 15, check_e82a8b2dd0b1_20 .workday 16, check_e82a8b2dd0b1_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第四十七条　在公路及公路用地范围内禁止下列行为：
（一）破坏、损坏、污染公路路基、路面、桥梁、隧道、渡口及附属设施；
（二）非法设置路障，占道摆摊，设点修车、洗车，堆放杂物，打谷晒粮，积肥制坯或者其他影响公路畅通的；
（三）倾倒垃圾淤泥，利用公路排水设施排污，车辆装载的泥砂石、杂物抛落路面；
（四）毁坏、擅自移动、涂改、遮挡公路附属设施或利用公路附属设施架设管线、悬挂物品；
（五）利用公路桥梁、隧道、涵洞铺设输送易燃、易爆和有害气体、液体的管道和高压线；
（六）堵塞公路排水系统，利用公路桥梁、隧道、涵洞堆放物品或搭建设施；
（七）利用公路桥梁进行带缆、牵拉、吊装等施工作业；
（八）其他侵占、破坏、损坏公路，影响公路完好、安全、畅通的行为。
禁止行为 · 「在公路及公路用地范围内禁止下列行为：」
-/
def check_e82a8b2dd0b1_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e82a8b2dd0b1_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e82a8b2dd0b1_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e82a8b2dd0b1_47, and_assoc]
example : (check_e82a8b2dd0b1_47 false false false false false false false false, check_e82a8b2dd0b1_47 false false false false false false false true, check_e82a8b2dd0b1_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第五十八条　违反本条例第十七条规定，指定分包或指定采购的，由交通主管部门责令改正，可处20万元以上50万元以下的罚款；后果严重的，可暂停项目执行或暂缓资金拨付。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_e82a8b2dd0b1_58 := inBand 20000000 50000000
theorem rule_e82a8b2dd0b1_58 (fen : Nat) :
    check_e82a8b2dd0b1_58 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_e82a8b2dd0b1_58 19999999, check_e82a8b2dd0b1_58 20000000, check_e82a8b2dd0b1_58 50000000, check_e82a8b2dd0b1_58 50000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十一条　违反本条例第二十条规定，未办理质量监督手续的，由质量监督机构责令限期补办，可并处20万元以上50万元以下的罚款；未经批准擅自开工的，由交通主管部门责令停止施工，并可处5万元以下的罚款。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_e82a8b2dd0b1_61 := inBand 20000000 50000000
theorem rule_e82a8b2dd0b1_61 (fen : Nat) :
    check_e82a8b2dd0b1_61 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_e82a8b2dd0b1_61 19999999, check_e82a8b2dd0b1_61 20000000, check_e82a8b2dd0b1_61 50000000, check_e82a8b2dd0b1_61 50000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十二条　违反本条例第二十二条第二款规定的，由质量监督机构责令改正；情节严重的，处50万元以上100万元以下的罚款；有违法所得的，予以没收；造成损失的，承担赔偿责任。
罚款区间 · 「50万元以上100万元以下的罚款」
-/
def check_e82a8b2dd0b1_62 := inBand 50000000 100000000
theorem rule_e82a8b2dd0b1_62 (fen : Nat) :
    check_e82a8b2dd0b1_62 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_e82a8b2dd0b1_62 49999999, check_e82a8b2dd0b1_62 50000000, check_e82a8b2dd0b1_62 100000000, check_e82a8b2dd0b1_62 100000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十五条　违反本条例第二十七条规定的，由交通主管部门责令改正，可处10万元以上20万元以下的罚款；造成损失的，承担赔偿责任。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_e82a8b2dd0b1_65 := inBand 10000000 20000000
theorem rule_e82a8b2dd0b1_65 (fen : Nat) :
    check_e82a8b2dd0b1_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e82a8b2dd0b1_65 9999999, check_e82a8b2dd0b1_65 10000000, check_e82a8b2dd0b1_65 20000000, check_e82a8b2dd0b1_65 20000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十六条　违反本条例第四十六条规定的，由交通主管部门或公路管理机构处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_e82a8b2dd0b1_66 := inBand 1000000 3000000
theorem rule_e82a8b2dd0b1_66 (fen : Nat) :
    check_e82a8b2dd0b1_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e82a8b2dd0b1_66 999999, check_e82a8b2dd0b1_66 1000000, check_e82a8b2dd0b1_66 3000000, check_e82a8b2dd0b1_66 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十七条　违反本条例第四十七条规定的，由交通主管部门或公路管理机构责令停止违法行为，并可处500元以上5000元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_e82a8b2dd0b1_67 := inBand 50000 500000
theorem rule_e82a8b2dd0b1_67 (fen : Nat) :
    check_e82a8b2dd0b1_67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e82a8b2dd0b1_67 49999, check_e82a8b2dd0b1_67 50000, check_e82a8b2dd0b1_67 500000, check_e82a8b2dd0b1_67 500001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十八条　违反本条例第五十条规定的，由交通主管部门或公路管理机构责令停止违法行为，恢复原状；不予恢复的，由公路管理机构负责恢复，所需费用由责任人承担，并可处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_e82a8b2dd0b1_68 := inBand 500000 2000000
theorem rule_e82a8b2dd0b1_68 (fen : Nat) :
    check_e82a8b2dd0b1_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e82a8b2dd0b1_68 499999, check_e82a8b2dd0b1_68 500000, check_e82a8b2dd0b1_68 2000000, check_e82a8b2dd0b1_68 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第六十九条　违反本条例第五十一条、第五十二条第一款规定的，由交通主管部门或公路管理机构处1000元以上3万元以下的罚款；造成损失的按照自治区有关公路赔（补）偿标准赔（补）偿。
罚款区间 · 「1000元以上3万元以下的罚款」
-/
def check_e82a8b2dd0b1_69 := inBand 100000 3000000
theorem rule_e82a8b2dd0b1_69 (fen : Nat) :
    check_e82a8b2dd0b1_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_e82a8b2dd0b1_69 99999, check_e82a8b2dd0b1_69 100000, check_e82a8b2dd0b1_69 3000000, check_e82a8b2dd0b1_69 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第七十条　违反本条例第五十四条规定的，由交通主管部门或公路管理机构责令清除，可处50元以上200元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_e82a8b2dd0b1_70 := inBand 5000 20000
theorem rule_e82a8b2dd0b1_70 (fen : Nat) :
    check_e82a8b2dd0b1_70 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e82a8b2dd0b1_70 4999, check_e82a8b2dd0b1_70 5000, check_e82a8b2dd0b1_70 20000, check_e82a8b2dd0b1_70 20001) =
    (false, true, true, false) := by decide

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文
第二十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_3f3efb4dc3c9_29 := reached 20241001
theorem rule_3f3efb4dc3c9_29 (d : Nat) (h : check_3f3efb4dc3c9_29 d) (later : Nat) (le : d ≤ later) :
    check_3f3efb4dc3c9_29 later := reached_later h le
example : ¬ check_3f3efb4dc3c9_29 20240930 ∧ check_3f3efb4dc3c9_29 20241001 := by
  unfold check_3f3efb4dc3c9_29 reached
  decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文
第三十二条　违反本条例规定，从事动物、动物产品运输的单位、个人未按照动物检疫合格证明载明的目的地和时限运输动物和动物产品的，由县级以上人民政府农业农村主管部门处一千元以上三千元以下罚款；情节严重的，处三千元以上三万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9996afb87eda_32 := inBand 100000 300000
theorem rule_9996afb87eda_32 (fen : Nat) :
    check_9996afb87eda_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9996afb87eda_32 99999, check_9996afb87eda_32 100000, check_9996afb87eda_32 300000, check_9996afb87eda_32 300001) =
    (false, true, true, false) := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文
第三十三条　违反本条例规定，接收未经指定通道动物防疫监督检查站查验的动物和动物产品的，由县级以上人民政府农业农村主管部门给予警告，并处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_9996afb87eda_33 := inBand 500000 1000000
theorem rule_9996afb87eda_33 (fen : Nat) :
    check_9996afb87eda_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9996afb87eda_33 499999, check_9996afb87eda_33 500000, check_9996afb87eda_33 1000000, check_9996afb87eda_33 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文
第三十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_2e27e3878e01_32 := reached 20210101
theorem rule_2e27e3878e01_32 (d : Nat) (h : check_2e27e3878e01_32 d) (later : Nat) (le : d ≤ later) :
    check_2e27e3878e01_32 later := reached_later h le
example : ¬ check_2e27e3878e01_32 20201231 ∧ check_2e27e3878e01_32 20210101 := by
  unfold check_2e27e3878e01_32 reached
  decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第九条　法人或者其他组织申请从事司法鉴定业务的，应当具备下列条件：
（一）有明确的业务范围；
（二）有在业务范围内进行司法鉴定所必需的仪器、设备；
（三）有在业务范围内进行司法鉴定所必需的依法通过计量认证或者实验室认可的检测实验室；
（四）每项司法鉴定业务有三名以上鉴定人。
全部条件 · 「法人或者其他组织申请从事司法鉴定业务的，应当具备下列条件：」
-/
def check_81acc089d611_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_81acc089d611_9 (x1 x2 x3 x4 : Bool) :
    check_81acc089d611_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_81acc089d611_9, and_assoc]
example : (check_81acc089d611_9 true true true true, check_81acc089d611_9 true true true false, check_81acc089d611_9 false true true true) =
    (true, false, false) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第十一条　申请从事司法鉴定业务的个人、法人或者其他组织，应当向所在地地（市）行署（人民政府）司法行政部门申请并提交相关材料。受理申请的部门应当自受理之日起七日内进行审查，将审查意见和全部申请材料报送自治区人民政府司法行政部门。
自治区人民政府司法行政部门应当自收到报送材料之日起二十日内予以审核，作出是否准予登记的决定。符合条件准予登记的，自作出决定之日起十日内向申请人颁发《司法鉴定许可证》或者《司法鉴定人执业证》，编入司法鉴定机构和司法鉴定人名册并公告；不符合条件不准予登记的，应当书面通知申请人并说明理由。
日数余量 · 「自受理之日起七日内」
-/
def check_81acc089d611_11 := remaining .day 7
theorem rule_81acc089d611_11 (used : Nat) :
    (∃ r : Int, check_81acc089d611_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_81acc089d611_11 .day 6, check_81acc089d611_11 .day 7, check_81acc089d611_11 .day 8, check_81acc089d611_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第十三条　《司法鉴定许可证》和《司法鉴定人执业证》自颁发之日起五年内有效。有效期届满需要延续的，司法鉴定机构或者司法鉴定人应当在有效期届满三十日前，向原负责登记的司法行政部门提出延续申请，司法行政部门应当在二十日内依法审核办理。
《司法鉴定许可证》和《司法鉴定人执业证》不得涂改、出借、出租、转让。
日数余量 · 「二十日内」
-/
def check_81acc089d611_13 := remaining .day 20
theorem rule_81acc089d611_13 (used : Nat) :
    (∃ r : Int, check_81acc089d611_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_81acc089d611_13 .day 19, check_81acc089d611_13 .day 20, check_81acc089d611_13 .day 21, check_81acc089d611_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第十九条　司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续并公告：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者停业的；
（三）登记事项发生变化，不符合设立条件的；
（四）《司法鉴定许可证》有效期届满未申请延续的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续并公告：」
-/
def check_81acc089d611_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_81acc089d611_19 (x1 x2 x3 x4 x5 : Bool) :
    check_81acc089d611_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_81acc089d611_19, and_assoc]
example : (check_81acc089d611_19 false false false false false, check_81acc089d611_19 false false false false true, check_81acc089d611_19 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第二十条　司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续并公告：
（一）依法申请终止司法鉴定活动的；
（二）死亡或者丧失行为能力的；
（三）所在司法鉴定机构注销或者被撤销的；
（四）《司法鉴定人执业证》有效期届满未申请延续的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续并公告：」
-/
def check_81acc089d611_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_81acc089d611_20 (x1 x2 x3 x4 x5 : Bool) :
    check_81acc089d611_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_81acc089d611_20, and_assoc]
example : (check_81acc089d611_20 false false false false false, check_81acc089d611_20 false false false false true, check_81acc089d611_20 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第二十四条　具有下列情形之一的鉴定委托，司法鉴定机构不得受理：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不能满足鉴定需要或者取得方式不合法的；
（三）鉴定的用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）其他不符合法律、法规规定的情形。
任一情形 · 「具有下列情形之一的鉴定委托，司法鉴定机构不得受理：」
-/
def check_81acc089d611_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_81acc089d611_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_81acc089d611_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_81acc089d611_24, and_assoc]
example : (check_81acc089d611_24 false false false false false false false, check_81acc089d611_24 false false false false false false true, check_81acc089d611_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第二十九条　司法鉴定机构应当自司法鉴定委托书生效之日起三十个工作日内完成鉴定。
鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经本机构负责人批准，完成鉴定的时限可以延长，延长时限一般不得超过三十个工作日。鉴定时限延长的，应当及时告知委托人。
司法鉴定机构与委托人对完成鉴定的时限另有约定的，从其约定。
在司法鉴定过程中补充或者重新提取鉴定材料所需的时间，不计入司法鉴定时限。
工作日数余量 · 「自司法鉴定委托书生效之日起三十个工作日内」
-/
def check_81acc089d611_29 := remaining .workday 30
theorem rule_81acc089d611_29 (used : Nat) :
    (∃ r : Int, check_81acc089d611_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_81acc089d611_29 .workday 29, check_81acc089d611_29 .workday 30, check_81acc089d611_29 .workday 31, check_81acc089d611_29 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第三十二条　有下列情形之一的，委托人可以委托司法鉴定机构重新鉴定：
（一）原司法鉴定机构、司法鉴定人不具备司法鉴定资质、资格的；
（二）原司法鉴定机构、司法鉴定人超出登记的业务范围进行鉴定的；
（三）原司法鉴定人应当回避而未回避的；
（四）原司法鉴定严重违反规定程序、技术操作规范或者适用技术标准明显不当的；
（五）当事人对原鉴定意见有异议，并能提出合法依据和合理理由的；
（六）办案机关认为需要重新鉴定的；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，委托人可以委托司法鉴定机构重新鉴定：」
-/
def check_81acc089d611_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_81acc089d611_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_81acc089d611_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_81acc089d611_32, and_assoc]
example : (check_81acc089d611_32 false false false false false false false, check_81acc089d611_32 false false false false false false true, check_81acc089d611_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第四十三条　投诉事项具有下列情形之一的，司法行政部门不予受理：
（一）投诉事项已经司法行政部门处理，或者经行政复议、行政诉讼结案，没有新的事实和证据；
（二）对人民法院采信或者不予采信鉴定意见有异议；
（三）仅对鉴定意见有异议；
（四）投诉事项不属于违反司法鉴定管理规定的其他情形。
任一情形 · 「投诉事项具有下列情形之一的，司法行政部门不予受理：」
-/
def check_81acc089d611_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_81acc089d611_43 (x1 x2 x3 x4 : Bool) :
    check_81acc089d611_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_81acc089d611_43, and_assoc]
example : (check_81acc089d611_43 false false false false, check_81acc089d611_43 false false false true, check_81acc089d611_43 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第四十四条　涉及司法鉴定机构和司法鉴定人登记的投诉，由自治区人民政府司法行政部门负责处理；其他投诉事项由被投诉人所在地的地（市）行署（人民政府）司法行政部门负责处理。
司法行政部门应当及时审查投诉材料，对属于本部门管辖范围并符合受理条件的，应当在七个工作日内作出是否受理的书面决定，情况复杂的，可以适当延长作出受理决定的时间，但延长期限不得超过七个工作日，并在六十日内将处理结果书面答复投诉人。对于不属于本部门管辖范围内的投诉，应当在五个工作日内移送有管辖权的司法行政部门并告知投诉人。
工作日数余量 · 「七个工作日内」
-/
def check_81acc089d611_44 := remaining .workday 7
theorem rule_81acc089d611_44 (used : Nat) :
    (∃ r : Int, check_81acc089d611_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_81acc089d611_44 .workday 6, check_81acc089d611_44 .workday 7, check_81acc089d611_44 .workday 8, check_81acc089d611_44 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第四十六条　违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门、地（市）行署（人民政府）司法行政部门根据情节轻重给予警告、停止执业一个月以上三个月以下的处罚，可以并处五千元以上三万元以下罚款；有违法所得的，没收违法所得：
（一）超出登记的司法鉴定业务范围开展司法鉴定活动的；
（二）未依法办理变更登记的；
（三）涂改、出借、出租、转让《司法鉴定许可证》的；
（四）违反司法鉴定业务档案管理规定，导致司法鉴定档案损毁、丢失或者造成其他不良后果的；
（五）组织未取得《司法鉴定人执业证》的人员从事司法鉴定业务的；
（六）无正当理由在司法鉴定活动中无故拖延鉴定时限的；
（七）支付回扣、介绍费，进行虚假宣传等不正当手段招揽司法鉴定业务的；
（八）组织司法鉴定人违反司法鉴定程序、标准和技术规范进行鉴定的；
（九）拒绝接受司法行政部门监督、检查或者向其提供虚假材料的；
（十）法律、法规规定的其他情形。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_81acc089d611_46 := inBand 500000 3000000
theorem rule_81acc089d611_46 (fen : Nat) :
    check_81acc089d611_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_81acc089d611_46 499999, check_81acc089d611_46 500000, check_81acc089d611_46 3000000, check_81acc089d611_46 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第四十七条　违反本条例规定，司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门、地（市）行署（人民政府）司法行政部门根据情节轻重给予警告、停止执业一个月以上三个月以下的处罚，可以并处两千元以上一万元以下罚款；有违法所得的，没收违法所得：
（一）超出登记的执业类别开展司法鉴定活动的；
（二）涂改、出借、出租、转让《司法鉴定人执业证》的；
（三）私自接受司法鉴定委托或者收取鉴定费用的；
（四）不按照委托事项进行鉴定或者擅自变更鉴定事项的；
（五）违反保密、回避规定的；
（六）违反司法鉴定程序、标准和技术规范进行鉴定的；
（七）同时在两个以上司法鉴定机构执业的；
（八）拒绝接受司法行政部门监督、检查或者向其提供虚假材料的；
（九）法律、法规规定的其他情形。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_81acc089d611_47 := inBand 200000 1000000
theorem rule_81acc089d611_47 (fen : Nat) :
    check_81acc089d611_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_81acc089d611_47 199999, check_81acc089d611_47 200000, check_81acc089d611_47 1000000, check_81acc089d611_47 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文
第四十七条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_8ec04bb8721f_47 := reached 20260901
theorem rule_8ec04bb8721f_47 (d : Nat) (h : check_8ec04bb8721f_47 d) (later : Nat) (le : d ≤ later) :
    check_8ec04bb8721f_47 later := reached_later h le
example : ¬ check_8ec04bb8721f_47 20260831 ∧ check_8ec04bb8721f_47 20260901 := by
  unfold check_8ec04bb8721f_47 reached
  decide

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文
第五十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a6a525d62e0b_56 := reached 20260101
theorem rule_a6a525d62e0b_56 (d : Nat) (h : check_a6a525d62e0b_56 d) (later : Nat) (le : d ≤ later) :
    check_a6a525d62e0b_56 later := reached_later h le
example : ¬ check_a6a525d62e0b_56 20251231 ∧ check_a6a525d62e0b_56 20260101 := by
  unfold check_a6a525d62e0b_56 reached
  decide

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文
第六十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_a6481f2fc140_68 := reached 20210501
theorem rule_a6481f2fc140_68 (d : Nat) (h : check_a6481f2fc140_68 d) (later : Nat) (le : d ≤ later) :
    check_a6481f2fc140_68 later := reached_later h le
example : ¬ check_a6481f2fc140_68 20210430 ∧ check_a6481f2fc140_68 20210501 := by
  unfold check_a6481f2fc140_68 reached
  decide

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文
第四十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c4abc0ad9c84_41 := reached 20250101
theorem rule_c4abc0ad9c84_41 (d : Nat) (h : check_c4abc0ad9c84_41 d) (later : Nat) (le : d ≤ later) :
    check_c4abc0ad9c84_41 later := reached_later h le
example : ¬ check_c4abc0ad9c84_41 20241231 ∧ check_c4abc0ad9c84_41 20250101 := by
  unfold check_c4abc0ad9c84_41 reached
  decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文
第六十三条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_c565314c7ae0_63 := reached 20240601
theorem rule_c565314c7ae0_63 (d : Nat) (h : check_c565314c7ae0_63 d) (later : Nat) (le : d ≤ later) :
    check_c565314c7ae0_63 later := reached_later h le
example : ¬ check_c565314c7ae0_63 20240531 ∧ check_c565314c7ae0_63 20240601 := by
  unfold check_c565314c7ae0_63 reached
  decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第十六条　宗教院校根据本宗教健康传承需要、办学条件和核定的办学规模，制定招生简章，经自治区宗教团体同意后报自治区宗教事务部门备案。招生简章应当包括招生名额、招生对象、报考录取程序、课程设置、学制学衔等内容。
学员应当具备下列条件：
（一）一般为自治区内的宗教教职人员；
（二）拥护中国共产党的领导，拥护社会主义制度，拥护民族区域自治制度，爱国爱教，遵守法律法规，维护祖国统一，反对民族分裂；
（三）服从宗教事务部门、宗教团体、宗教院校和宗教活动场所的管理；
（四）有宗教学修的意愿，并有一定的宗教和文化基础；
（五）严守教规戒律，品行端正、尊师重教、自重自爱。
全部条件 · 「学员应当具备下列条件：」
-/
def check_72b689561d53_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_72b689561d53_16 (x1 x2 x3 x4 x5 : Bool) :
    check_72b689561d53_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_72b689561d53_16, and_assoc]
example : (check_72b689561d53_16 true true true true true, check_72b689561d53_16 true true true true false, check_72b689561d53_16 false true true true true) =
    (true, false, false) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文
第七十七条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_72b689561d53_77 := reached 20260501
theorem rule_72b689561d53_77 (d : Nat) (h : check_72b689561d53_77 d) (later : Nat) (le : d ≤ later) :
    check_72b689561d53_77 later := reached_later h le
example : ¬ check_72b689561d53_77 20260430 ∧ check_72b689561d53_77 20260501 := by
  unfold check_72b689561d53_77 reached
  decide

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文
第五十七条　有下列情形之一的，依照有关法律、法规的规定给予处罚：
（一）利用宗教进行妨碍义务教育实施的；
（二）非法招用或变相招用应当接受义务教育的适龄儿童、少年的；
（三）胁迫或者诱骗应当接受义务教育的适龄儿童、少年失学、辍学的；
（四）违反本办法第十七条规定的；
（五）出版未经依法审定的教科书的。
任一情形 · 「有下列情形之一的，依照有关法律、法规的规定给予处罚：」
-/
def check_b7c3d480147a_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7c3d480147a_57 (x1 x2 x3 x4 x5 : Bool) :
    check_b7c3d480147a_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7c3d480147a_57, and_assoc]
example : (check_b7c3d480147a_57 false false false false false, check_b7c3d480147a_57 false false false false true, check_b7c3d480147a_57 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文
第十二条　有下列情形之一的单位和个人，由县级以上人民政府和军事机关给予奖励：
（一）执行《人民防空法》和本办法成绩显著的；
（二）对人民防空工程建设、维护、管理作出突出贡献的；
（三）积极开发利用人民防空设施，取得显著社会效益和经济效益的；
（四）人民防空宣传、教育取得显著成效的；
（五）在人防建设中有其他重要贡献的。
任一情形 · 「有下列情形之一的单位和个人，由县级以上人民政府和军事机关给予奖励：」
-/
def check_06ea8b6e57bf_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_06ea8b6e57bf_12 (x1 x2 x3 x4 x5 : Bool) :
    check_06ea8b6e57bf_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_06ea8b6e57bf_12, and_assoc]
example : (check_06ea8b6e57bf_12 false false false false false, check_06ea8b6e57bf_12 false false false false true, check_06ea8b6e57bf_12 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文
第三十条　本办法自2026年8月1日起施行。
施行日 · 「本办法自2026年8月1日起施行。」
-/
def check_0dd80e945d31_30 := reached 20260801
theorem rule_0dd80e945d31_30 (d : Nat) (h : check_0dd80e945d31_30 d) (later : Nat) (le : d ≤ later) :
    check_0dd80e945d31_30 later := reached_later h le
example : ¬ check_0dd80e945d31_30 20260731 ∧ check_0dd80e945d31_30 20260801 := by
  unfold check_0dd80e945d31_30 reached
  decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第十三条　设区的市、市辖区、县、乡、民族乡、镇人民代表大会代表的名额，按照便于召开会议，讨论问题和解决问题的原则，确定如下：
（一）设区的市人民代表大会的代表名额基数为二百四十名，每二万五千人可以增加一名代表；
（二）不设区的市、市辖区、县人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一万不足五万的为一百一十五名至一百四十名，人口在一万以下的为九十五名至一百一十五名；
（三）乡、民族乡、镇人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表，人口不足二千的，代表总名额可以少于四十五名；并由县级人民代表大会常务委员会依照《选举法》确定。重新确定代表名额的，县级人民代表大会常务委员会应当在十日内将确定的代表名额报上一级人民代表大会常务委员会备案。
日数余量 · 「十日内」
-/
def check_758e72528b0c_13 := remaining .day 10
theorem rule_758e72528b0c_13 (used : Nat) :
    (∃ r : Int, check_758e72528b0c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_758e72528b0c_13 .day 9, check_758e72528b0c_13 .day 10, check_758e72528b0c_13 .day 11, check_758e72528b0c_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第十四条　设区的市、市辖区、县、乡、民族乡、镇人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额应当依照《选举法》的规定重新确定。
乡、民族乡、镇人民代表大会代表名额重新确定后，设区的市人民代表大会常务委员会应当在二十日内将重新确定代表名额的情况报自治区人民代表大会常务委员会备案。
日数余量 · 「二十日内」
-/
def check_758e72528b0c_14 := remaining .day 20
theorem rule_758e72528b0c_14 (used : Nat) :
    (∃ r : Int, check_758e72528b0c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_758e72528b0c_14 .day 19, check_758e72528b0c_14 .day 20, check_758e72528b0c_14 .day 21, check_758e72528b0c_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第四十一条　选民直接选举人民代表大会代表的，选区可以召开选举大会进行选举，也可以设立投票站、流动票箱进行选举。
选举委员会应当根据各选区分布状况，按照方便选民投票的原则设立投票站，进行选举。选民居住比较集中的，可以召开选举大会，进行选举。对因患有疾病等原因行动不便或者居住分散交通不便的选民，选举委员会可以组织二名以上工作人员用流动票箱上门就选。流动票箱的投票应当在本选区计票前完成。
县、乡两级同时选举时，可以在同一投票站分别进行投票选举。
选民直接选举的投票时间一般为一日，在流动性大、居住分散、交通不便的选区可以在选举之日起三日内完成，因特殊情况需要延长的，由选举委员会决定。投票需要两日以上的，已投选票应当由监票人封存并妥善保管。
日数余量 · 「三日内」
-/
def check_758e72528b0c_41 := remaining .day 3
theorem rule_758e72528b0c_41 (used : Nat) :
    (∃ r : Int, check_758e72528b0c_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_758e72528b0c_41 .day 2, check_758e72528b0c_41 .day 3, check_758e72528b0c_41 .day 4, check_758e72528b0c_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文
第十四条　农牧民专业合作社应当按照国家有关规定，通过国家企业信用信息公示系统向市场监督管理部门报送年度报告，并向社会公示。
农牧民专业合作社有下列情形之一的，县级以上人民政府市场监督管理部门应当依法将其列入经营异常名录，并通报同级农业农村等部门：
（一）未按照法律法规规章规定的期限公示年度报告或者未按照市场监督管理部门责令的期限公示有关信息的；
（二）公示信息隐瞒真实情况、弄虚作假的；
（三）通过登记的住所或者经营场所无法取得联系的；
（四）依据法律法规规章应当列入经营异常名录的其他情形。
任一情形 · 「农牧民专业合作社有下列情形之一的，县级以上人民政府市场监督管理部门应当依法将其列入经营异常名录，并通报同级农业农村等部门：」
-/
def check_d65b11640eb8_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d65b11640eb8_14 (x1 x2 x3 x4 : Bool) :
    check_d65b11640eb8_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d65b11640eb8_14, and_assoc]
example : (check_d65b11640eb8_14 false false false false, check_d65b11640eb8_14 false false false true, check_d65b11640eb8_14 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文
第四十二条　本办法自2025年6月1日起施行。
施行日 · 「本办法自2025年6月1日起施行。」
-/
def check_d65b11640eb8_42 := reached 20250601
theorem rule_d65b11640eb8_42 (d : Nat) (h : check_d65b11640eb8_42 d) (later : Nat) (le : d ≤ later) :
    check_d65b11640eb8_42 later := reached_later h le
example : ¬ check_d65b11640eb8_42 20250531 ∧ check_d65b11640eb8_42 20250601 := by
  unfold check_d65b11640eb8_42 reached
  decide

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文
第五十三条　本办法自2026年2月1日起施行。
施行日 · 「本办法自2026年2月1日起施行。」
-/
def check_f88e84215aea_53 := reached 20260201
theorem rule_f88e84215aea_53 (d : Nat) (h : check_f88e84215aea_53 d) (later : Nat) (le : d ≤ later) :
    check_f88e84215aea_53 later := reached_later h le
example : ¬ check_f88e84215aea_53 20260131 ∧ check_f88e84215aea_53 20260201 := by
  unfold check_f88e84215aea_53 reached
  decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文
第三十九条　本办法自2025年1月1日起施行。
施行日 · 「本办法自2025年1月1日起施行。」
-/
def check_c64de994d8bc_39 := reached 20250101
theorem rule_c64de994d8bc_39 (d : Nat) (h : check_c64de994d8bc_39 d) (later : Nat) (le : d ≤ later) :
    check_c64de994d8bc_39 later := reached_later h le
example : ¬ check_c64de994d8bc_39 20241231 ∧ check_c64de994d8bc_39 20250101 := by
  unfold check_c64de994d8bc_39 reached
  decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第五十条　各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）违反法定权限、程序，擅自批准或者修改国土空间规划的；
（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准使用土地的；
（三）违反法定权限和程序征收土地的；
（四）违法减免土地有偿使用费等土地费用的；
（五）未依法全面履行土地监督检查职责、对发现的违反土地管理法律法规行为不依法查处的；
（六）因故意或者重大过失造成土地闲置的；
（七）贪污、截留或者挪用与土地资源保护、开发、利用和征收土地有关费用的；
（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_b0e19c782bc7_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b0e19c782bc7_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b0e19c782bc7_50 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b0e19c782bc7_50, and_assoc]
example : (check_b0e19c782bc7_50 false false false false false false false false, check_b0e19c782bc7_50 false false false false false false false true, check_b0e19c782bc7_50 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第五十五条　本办法自2024年4月1日起施行。
施行日 · 「本办法自2024年4月1日起施行。」
-/
def check_b0e19c782bc7_55 := reached 20240401
theorem rule_b0e19c782bc7_55 (d : Nat) (h : check_b0e19c782bc7_55 d) (later : Nat) (le : d ≤ later) :
    check_b0e19c782bc7_55 later := reached_later h le
example : ¬ check_b0e19c782bc7_55 20240331 ∧ check_b0e19c782bc7_55 20240401 := by
  unfold check_b0e19c782bc7_55 reached
  decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第四十九条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）超出许可范围经营；
（三）介绍未满十六周岁的未成年人就业；
（四）为无合法证照的用人单位提供中介服务；
（五）以暴力、欺诈、胁迫等方式进行职业中介活动；
（六）与用人单位恶意串通损害求职者合法权益；
（七）伪造、涂改、转让职业中介许可证；
（八）扣押劳动者的居民身份证和其他证件或者向劳动者收取押金；
（九）其他违反法律、法规的职业中介活动。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_c2c340bb3ca0_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c2c340bb3ca0_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c2c340bb3ca0_49 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c2c340bb3ca0_49, and_assoc]
example : (check_c2c340bb3ca0_49 false false false false false false false false false, check_c2c340bb3ca0_49 false false false false false false false false true, check_c2c340bb3ca0_49 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第七十三条　违反本办法规定，职业中介机构有下列行为之一的，按照以下规定予以处罚；情节严重的，人力资源和社会保障行政部门可以并处吊销职业中介许可证：
（一）提供虚假就业信息和伪造、涂改、转让职业中介许可证的，由人力资源和社会保障行政部门责令改正，没收违法所得，并处以1万元以上2万元以下罚款。
（二）以暴力、欺诈、胁迫等方式进行职业中介活动的，由人力资源和社会保障行政部门责令改正，没收违法所得，并处以1万元以上3万元以下罚款；违反治安管理的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
（三）与用人单位恶意串通损害求职者合法权益的，由人力资源和社会保障行政部门责令改正，没收违法所得，并分别处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_c2c340bb3ca0_73 := inBand 1000000 2000000
theorem rule_c2c340bb3ca0_73 (fen : Nat) :
    check_c2c340bb3ca0_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_c2c340bb3ca0_73 999999, check_c2c340bb3ca0_73 1000000, check_c2c340bb3ca0_73 2000000, check_c2c340bb3ca0_73 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第七十五条　违反本办法第五十八条第一款规定，企业未按照有关规定提取职工教育经费的，由人力资源和社会保障行政部门责令改正，并处以5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_c2c340bb3ca0_75 := inBand 500000 2000000
theorem rule_c2c340bb3ca0_75 (fen : Nat) :
    check_c2c340bb3ca0_75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c2c340bb3ca0_75 499999, check_c2c340bb3ca0_75 500000, check_c2c340bb3ca0_75 2000000, check_c2c340bb3ca0_75 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文
第三十九条　本办法自2024年2月1日起施行。
施行日 · 「本办法自2024年2月1日起施行。」
-/
def check_6b3e1c481ee2_39 := reached 20240201
theorem rule_6b3e1c481ee2_39 (d : Nat) (h : check_6b3e1c481ee2_39 d) (later : Nat) (le : d ≤ later) :
    check_6b3e1c481ee2_39 later := reached_later h le
example : ¬ check_6b3e1c481ee2_39 20240131 ∧ check_6b3e1c481ee2_39 20240201 := by
  unfold check_6b3e1c481ee2_39 reached
  decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第六十八条　违反本办法规定，相关经营者在学校、幼儿园周边设置烟、酒、彩票销售网点，或者设置不适宜未成年人活动的场所的，由文化、市场监督管理、烟草专卖、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_4bf38e4a815f_68 := inBand 5000000 50000000
theorem rule_4bf38e4a815f_68 (fen : Nat) :
    check_4bf38e4a815f_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4bf38e4a815f_68 4999999, check_4bf38e4a815f_68 5000000, check_4bf38e4a815f_68 50000000, check_4bf38e4a815f_68 50000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第六十九条　违反本办法规定，未经未成年人的父母或者其他监护人同意，向未成年人提供医疗美容服务的，由卫生健康部门责令改正，并处一万元以上十万元以下罚款；拒不改正或者造成严重后果的，处十万元以上三十万元以下罚款，对有关医务人员可以责令暂停一个月以上六个月以下执业活动。未依法取得医疗机构执业许可证，向未成年人提供医疗美容服务的，按照国家有关规定处理。
违反本办法规定，向未成年人提供文身服务的，由市场监督管理部门责令改正，并处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，可以并处三万元以上十万元以下罚款；医疗美容机构向未成年人提供文身服务的，由卫生健康部门按照上述规定予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4bf38e4a815f_69 := inBand 1000000 10000000
theorem rule_4bf38e4a815f_69 (fen : Nat) :
    check_4bf38e4a815f_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4bf38e4a815f_69 999999, check_4bf38e4a815f_69 1000000, check_4bf38e4a815f_69 10000000, check_4bf38e4a815f_69 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第七十三条　本办法自2024年4月1日起施行。
施行日 · 「本办法自2024年4月1日起施行。」
-/
def check_4bf38e4a815f_73 := reached 20240401
theorem rule_4bf38e4a815f_73 (d : Nat) (h : check_4bf38e4a815f_73 d) (later : Nat) (le : d ≤ later) :
    check_4bf38e4a815f_73 later := reached_later h le
example : ¬ check_4bf38e4a815f_73 20240331 ∧ check_4bf38e4a815f_73 20240401 := by
  unfold check_4bf38e4a815f_73 reached
  decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文
第十六条　登记参加选举的村民提名村民委员会候选人，可以单独提名，也可以联名提名。村民选举委员会在统计候选人提名时应当确保候选人名额中至少有一名妇女候选人。
村民委员会候选人应当具备下列条件：
（一）拥护中国共产党的领导，热爱社会主义祖国，维护祖国统一和民族团结，反对分裂；
（二）遵守法律、法规，认真贯彻执行党和国家的路线、方针、政策；
（三）品行良好，公道正派，作风民主，廉洁自律，热心为村民服务；
（四）身体健康，熟悉村情，具有一定文化水平和组织带领村民共同致富的工作能力。
全部条件 · 「村民委员会候选人应当具备下列条件：」
-/
def check_d25459ebc595_16 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_d25459ebc595_16 (x1 x2 x3 x4 : Bool) :
    check_d25459ebc595_16 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_d25459ebc595_16, and_assoc]
example : (check_d25459ebc595_16 true true true true, check_d25459ebc595_16 true true true false, check_d25459ebc595_16 false true true true) =
    (true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文
第五十一条　违反本办法规定有下列行为之一的，由县级以上人民政府档案行政部门及其有关部门对其直接负责的主管人员或者其他直接责任人员依法给予处分；根据有关档案的价值和数量，对单位处以1万元以上10万元以下罚款，对个人处以500元以上5000元以下罚款：
（一）伪造、变造、篡改档案的；
（二）擅自提供、抄录、公布、销毁属于国家所有的档案的；
（三）擅自出卖、转让档案或者将档案出卖或者赠送给外国人和外国组织的；
（四）勾抹、描摹、涂改或者剪裁、抽取档案的。
企业事业组织或个人违反前款第三项，有违法所得的，没收违法所得。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_2baa97a9bbce_51 := inBand 1000000 10000000
theorem rule_2baa97a9bbce_51 (fen : Nat) :
    check_2baa97a9bbce_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2baa97a9bbce_51 999999, check_2baa97a9bbce_51 1000000, check_2baa97a9bbce_51 10000000, check_2baa97a9bbce_51 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文
第三十九条　有下列情形之一的，不得核发林木采伐许可证：
（一）采伐封山育林期、封山育林区内的林木；
（二）上年度采伐后未按照规定完成更新造林任务；
（三）上年度发生重大滥伐案件、森林火灾或者林业有害生物灾害，未采取预防和改进措施；
（四）法律法规和国务院林业草原主管部门规定的禁止采伐的其他情形。
任一情形 · 「有下列情形之一的，不得核发林木采伐许可证：」
-/
def check_e48b5233847f_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e48b5233847f_39 (x1 x2 x3 x4 : Bool) :
    check_e48b5233847f_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e48b5233847f_39, and_assoc]
example : (check_e48b5233847f_39 false false false false, check_e48b5233847f_39 false false false true, check_e48b5233847f_39 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文
第五十条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_e48b5233847f_50 := reached 20260901
theorem rule_e48b5233847f_50 (d : Nat) (h : check_e48b5233847f_50 d) (later : Nat) (le : d ≤ later) :
    check_e48b5233847f_50 later := reached_later h le
example : ¬ check_e48b5233847f_50 20260831 ∧ check_e48b5233847f_50 20260901 := by
  unfold check_e48b5233847f_50 reached
  decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文
第六条　经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出施行终止妊娠或者结扎手术的医学意见：
（一）育龄夫妻一方或双方患有严重遗传性疾病的；
（二）胎儿患严重遗传性疾病的；
（三）胎儿有严重缺陷的；
（四）因患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出施行终止妊娠或者结扎手术的医学意见：」
-/
def check_2d3f842df26e_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2d3f842df26e_6 (x1 x2 x3 x4 : Bool) :
    check_2d3f842df26e_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2d3f842df26e_6, and_assoc]
example : (check_2d3f842df26e_6 false false false false, check_2d3f842df26e_6 false false false true, check_2d3f842df26e_6 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文
第二十二条　各级人民政府或者卫生健康行政部门对有下列情形之一的单位和个人给予表彰和奖励：
（一）在母婴保健的组织领导、监督管理和服务工作中做出显著成绩的；
（二）在研究推广母婴保健先进实用技术、普及母婴保健知识和开展有关宣传教育中做出突出贡献的；
（三）在边远、高寒、贫困的县乡（镇）、村从事母婴保健工作10年以上或在县以上从事母婴保健工作15年以上，并做出成绩的。
任一情形 · 「各级人民政府或者卫生健康行政部门对有下列情形之一的单位和个人给予表彰和奖励：」
-/
def check_2d3f842df26e_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2d3f842df26e_22 (x1 x2 x3 : Bool) :
    check_2d3f842df26e_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2d3f842df26e_22, and_assoc]
example : (check_2d3f842df26e_22 false false false, check_2d3f842df26e_22 false false true, check_2d3f842df26e_22 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十五条　违反本办法规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石、采矿等可能造成水土流失的活动，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对个人处1000元以上1万元以下的罚款，对单位处2万元以上20万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_e236ca883642_45 := inBand 100000 1000000
theorem rule_e236ca883642_45 (fen : Nat) :
    check_e236ca883642_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e236ca883642_45 99999, check_e236ca883642_45 100000, check_e236ca883642_45 1000000, check_e236ca883642_45 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十六条　违反本办法规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期60日内补办手续；逾期不补办手续的，处5万元以上50万元以下的罚款；对生产建设单位的主管人员和直接责任人员依法给予处分：
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_e236ca883642_46 := inBand 5000000 50000000
theorem rule_e236ca883642_46 (fen : Nat) :
    check_e236ca883642_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e236ca883642_46 4999999, check_e236ca883642_46 5000000, check_e236ca883642_46 50000000, check_e236ca883642_46 50000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十八条　本办法第四十六条、第四十七条规定的罚款，按照以下标准进行处罚：
（一）征占地面积在1万平方米以下或者挖填土石方总量在1万立方米以下的生产建设项目，处5万元罚款；
（二）征占地面积在1万平方米以上5万平方米以下或者挖填土石方总量在1万立方米以上5万立方米以下的生产建设项目，处5万元以上10万元以下罚款；
（三）征占地面积在5万平方米以上20万平方米以下或者挖填土石方总量在5万立方米以上20万立方米以下的生产建设项目，处10万元以上20万元以下罚款；
（四）征占地面积在20万平方米以上或者挖填土石方总量在20万立方米以上的生产建设项目，处20万元以上50万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_e236ca883642_48 := inBand 5000000 10000000
theorem rule_e236ca883642_48 (fen : Nat) :
    check_e236ca883642_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e236ca883642_48 4999999, check_e236ca883642_48 5000000, check_e236ca883642_48 10000000, check_e236ca883642_48 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十九条　违反本办法规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，按照倾倒数量处每立方米10元以上20元以下的罚款；逾期仍不清理的，县级以上人民政府水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「10元以上20元以下的罚款」
-/
def check_e236ca883642_49 := inBand 1000 2000
theorem rule_e236ca883642_49 (fen : Nat) :
    check_e236ca883642_49 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_e236ca883642_49 999, check_e236ca883642_49 1000, check_e236ca883642_49 2000, check_e236ca883642_49 2001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文
第五十条　违反本办法第二十五条规定，未经批准扩大取水规模的，由有管辖权的水行政主管部门责令停止违法行为，限期采取补救措施，并处2万元以上10万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_2a384ddce6c1_50 := inBand 2000000 10000000
theorem rule_2a384ddce6c1_50 (fen : Nat) :
    check_2a384ddce6c1_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2a384ddce6c1_50 1999999, check_2a384ddce6c1_50 2000000, check_2a384ddce6c1_50 10000000, check_2a384ddce6c1_50 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第二十一条　经营者提供的商品或者服务不符合质量要求的，消费者可以依照国家规定、当事人约定退货，或者要求经营者履行更换、修理等义务。没有国家规定和当事人约定的，消费者可以自收到商品之日起七日内退货；七日后符合法定解除合同条件的，消费者可以及时退货，不符合法定解除合同条件的，可以要求经营者履行更换、修理等义务。
依照前款规定进行退货、更换、修理的，经营者应当承担运输、装卸等必要费用。
日数余量 · 「自收到商品之日起七日内」
-/
def check_eb986fca3ed3_21 := remaining .day 7
theorem rule_eb986fca3ed3_21 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eb986fca3ed3_21 .day 6, check_eb986fca3ed3_21 .day 7, check_eb986fca3ed3_21 .day 8, check_eb986fca3ed3_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第二十二条　经营者以网络、电视、电话、邮购等方式销售商品的，应当保证商品的质量、性能、规格等与广告的内容相符，并按照约定的时限提供商品。经营者违反约定，应当按照消费者的要求履行约定或者退回货款，并承担消费者因此而产生的合理费用。
未约定提供商品时限的，应当在收到消费者的汇款之日起三日内交寄商品。
日数余量 · 「三日内」
-/
def check_eb986fca3ed3_22 := remaining .day 3
theorem rule_eb986fca3ed3_22 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_eb986fca3ed3_22 .day 2, check_eb986fca3ed3_22 .day 3, check_eb986fca3ed3_22 .day 4, check_eb986fca3ed3_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第二十三条　经营者采用网络、电视、电话、邮购等方式销售商品，除法律规定不宜退货的商品外，消费者有权自收到商品之日起七日内退货，且无需说明理由。
消费者退货的商品应当完好，经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款，消费者应当同时返还该次消费获得的奖品、赠品或者等值价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，按照约定履行。
日数余量 · 「自收到商品之日起七日内」
-/
def check_eb986fca3ed3_23 := remaining .day 7
theorem rule_eb986fca3ed3_23 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eb986fca3ed3_23 .day 6, check_eb986fca3ed3_23 .day 7, check_eb986fca3ed3_23 .day 8, check_eb986fca3ed3_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第三十四条　经营者以发放预付凭证方式提供商品或者服务的，消费者有权自付款之日起十五日内无理由要求退款，经营者可以扣除其为提供商品或者服务已经产生的合理费用。
经营者未按照约定提供商品或者服务的，应当按照消费者的要求履行约定或者退回预付款。未消费的，应当全额退款；已经消费的，应当按照原约定的优惠方案扣除已经消费的金额，予以退款。
经营者停业、歇业或者变更经营场所的，应当提前三十日通知消费者，消费者有权要求退还预付款余额。
日数余量 · 「自付款之日起十五日内」
-/
def check_eb986fca3ed3_34 := remaining .day 15
theorem rule_eb986fca3ed3_34 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb986fca3ed3_34 .day 14, check_eb986fca3ed3_34 .day 15, check_eb986fca3ed3_34 .day 16, check_eb986fca3ed3_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第三十八条　经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，应当按规定或者约定履行义务，不得故意拖延或者无理拒绝。
以下情形为前款所称的故意拖延或者无理拒绝：
（一）经营者自接到消费者向其提出履行义务的要求或者行政管理部门、消费者协会要求处理争议的通知之日起五日内不作答复或者十五日内不履行义务的；
（二）经营者在允诺履行义务后三日内或者在消费者同意的期限内仍不履行义务的；
（三）不履行行政部门作出的决定或者消费者协会作出的调解协议的。
日数余量 · 「自接到消费者向其提出履行义务的要求或者行政管理部门、消费者协会要求处理争议的通知之日起五日内」
-/
def check_eb986fca3ed3_38 := remaining .day 5
theorem rule_eb986fca3ed3_38 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_eb986fca3ed3_38 .day 4, check_eb986fca3ed3_38 .day 5, check_eb986fca3ed3_38 .day 6, check_eb986fca3ed3_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第六十一条　有关行政部门应当在各自职责范围内，依法处理消费者投诉,并在投诉之日起七个工作日内，作出是否受理的决定。
行政部门决定受理的，应当及时处理。不予受理的，应当书面说明理由，并告知其他解决争议的途径。
工作日数余量 · 「七个工作日内」
-/
def check_eb986fca3ed3_61 := remaining .workday 7
theorem rule_eb986fca3ed3_61 (used : Nat) :
    (∃ r : Int, check_eb986fca3ed3_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_eb986fca3ed3_61 .workday 6, check_eb986fca3ed3_61 .workday 7, check_eb986fca3ed3_61 .workday 8, check_eb986fca3ed3_61 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第六十五条　违反本办法第四十六条规定的，由旅游主管部门责令改正，处3万元以上30万元以下罚款，并责令停业整顿；造成旅游者滞留等严重后果的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处2000元以上2万元以下罚款，并暂扣或者吊销导游证、领队证。
罚款区间 · 「3万元以上30万元以下罚款」
-/
def check_eb986fca3ed3_65 := inBand 3000000 30000000
theorem rule_eb986fca3ed3_65 (fen : Nat) :
    check_eb986fca3ed3_65 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_eb986fca3ed3_65 2999999, check_eb986fca3ed3_65 3000000, check_eb986fca3ed3_65 30000000, check_eb986fca3ed3_65 30000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第六十六条　违反本办法第四十八条规定的，由交通运输管理机构处以警告或者暂扣15日以内道路运输证，并处以200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_eb986fca3ed3_66 := inBand 20000 50000
theorem rule_eb986fca3ed3_66 (fen : Nat) :
    check_eb986fca3ed3_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_eb986fca3ed3_66 19999, check_eb986fca3ed3_66 20000, check_eb986fca3ed3_66 50000, check_eb986fca3ed3_66 50001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第三十五条　未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，可以没收渔具、渔船。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_aa2f8c3a4e9c_35 := inBand 20000000 200000000
theorem rule_aa2f8c3a4e9c_35 (fen : Nat) :
    check_aa2f8c3a4e9c_35 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_aa2f8c3a4e9c_35 19999999, check_aa2f8c3a4e9c_35 20000000, check_aa2f8c3a4e9c_35 200000000, check_aa2f8c3a4e9c_35 200000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第三十六条　违反捕捞许可证关于作业类型、场所、时限、渔具数量和捕捞限额等规定进行捕捞的，没收渔获物和违法所得，并处十万元以下的罚款，可以暂扣捕捞许可证六个月以下；情节严重的，并处十万元以上一百万元以下的罚款，可以没收渔具、吊销捕捞许可证。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_aa2f8c3a4e9c_36 := inBand 10000000 100000000
theorem rule_aa2f8c3a4e9c_36 (fen : Nat) :
    check_aa2f8c3a4e9c_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_aa2f8c3a4e9c_36 9999999, check_aa2f8c3a4e9c_36 10000000, check_aa2f8c3a4e9c_36 100000000, check_aa2f8c3a4e9c_36 100000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文
第二十一条　无偿献血的血液必须用于临床，不得买卖。
禁止任何单位和个人有下列行为：
（一）非法采供血；
（二）血站、医疗机构非法出售无偿献血的血液；
（三）非法组织他人出卖血液。
禁止行为 · 「禁止任何单位和个人有下列行为：」
-/
def check_942944ab0fa6_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_942944ab0fa6_21 (x1 x2 x3 : Bool) :
    check_942944ab0fa6_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_942944ab0fa6_21, and_assoc]
example : (check_942944ab0fa6_21 false false false, check_942944ab0fa6_21 false false true, check_942944ab0fa6_21 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文
第四十九条　本办法自2026年10月1日起施行。
施行日 · 「本办法自2026年10月1日起施行。」
-/
def check_ba9b2324490a_49 := reached 20261001
theorem rule_ba9b2324490a_49 (d : Nat) (h : check_ba9b2324490a_49 d) (later : Nat) (le : d ≤ later) :
    check_ba9b2324490a_49 later := reached_later h le
example : ¬ check_ba9b2324490a_49 20260930 ∧ check_ba9b2324490a_49 20261001 := by
  unfold check_ba9b2324490a_49 reached
  decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第五条　各级人民政府及有关部门或者企业、事业单位对有下列情形之一的单位或个人，按照国家有关规定给予奖励：
（一）在矿山安全管理和监督工作中，忠于职守，作出显著成绩的；
（二）防止矿山事故或者抢险救护有功的；
（三）在推广矿山安全技术，改进矿山安全设施方面，作出显著成绩的；
（四）在矿山安全生产方面提出合理化建议，效果显著的；
（五）在改善矿山劳动条件或者预防矿山事故方面有发明创造或科研成果，效果显著的。
任一情形 · 「各级人民政府及有关部门或者企业、事业单位对有下列情形之一的单位或个人，按照国家有关规定给予奖励：」
-/
def check_6dd67b2d6b66_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6dd67b2d6b66_5 (x1 x2 x3 x4 x5 : Bool) :
    check_6dd67b2d6b66_5 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6dd67b2d6b66_5, and_assoc]
example : (check_6dd67b2d6b66_5 false false false false false, check_6dd67b2d6b66_5 false false false false true, check_6dd67b2d6b66_5 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第五十五条　当事人收到罚款通知书后，应在15日内到指定的金融机构缴纳罚款；逾期不缴纳的，自逾期之日起每日加收3‰的滞纳金。
日数余量 · 「15日内」
-/
def check_6dd67b2d6b66_55 := remaining .day 15
theorem rule_6dd67b2d6b66_55 (used : Nat) :
    (∃ r : Int, check_6dd67b2d6b66_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6dd67b2d6b66_55 .day 14, check_6dd67b2d6b66_55 .day 15, check_6dd67b2d6b66_55 .day 16, check_6dd67b2d6b66_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第六十一条　凡需提请县级以上人民政府决定的事项，提请单位应以书面文件请示县级以上人民政府，县级以上人民政府接到文件后应在15日内作出决定。
日数余量 · 「15日内」
-/
def check_6dd67b2d6b66_61 := remaining .day 15
theorem rule_6dd67b2d6b66_61 (used : Nat) :
    (∃ r : Int, check_6dd67b2d6b66_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6dd67b2d6b66_61 .day 14, check_6dd67b2d6b66_61 .day 15, check_6dd67b2d6b66_61 .day 16, check_6dd67b2d6b66_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第六十二条　凡由劳动行政主管部门会同矿山企业主管部门执行的事项，矿山企业主管部门在接到劳动行政主管部门的通知后，应在15日内作出答复。
日数余量 · 「15日内」
-/
def check_6dd67b2d6b66_62 := remaining .day 15
theorem rule_6dd67b2d6b66_62 (used : Nat) :
    (∃ r : Int, check_6dd67b2d6b66_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6dd67b2d6b66_62 .day 14, check_6dd67b2d6b66_62 .day 15, check_6dd67b2d6b66_62 .day 16, check_6dd67b2d6b66_62 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文
第五十八条　本办法自2026年4月1日起施行。
施行日 · 「本办法自2026年4月1日起施行。」
-/
def check_54079843570b_58 := reached 20260401
theorem rule_54079843570b_58 (d : Nat) (h : check_54079843570b_58 d) (later : Nat) (le : d ≤ later) :
    check_54079843570b_58 later := reached_later h le
example : ¬ check_54079843570b_58 20260331 ∧ check_54079843570b_58 20260401 := by
  unfold check_54079843570b_58 reached
  decide

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文
第三十九条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_6a78d5be8e88_39 := reached 20260101
theorem rule_6a78d5be8e88_39 (d : Nat) (h : check_6a78d5be8e88_39 d) (later : Nat) (le : d ≤ later) :
    check_6a78d5be8e88_39 later := reached_later h le
example : ¬ check_6a78d5be8e88_39 20251231 ∧ check_6a78d5be8e88_39 20260101 := by
  unfold check_6a78d5be8e88_39 reached
  decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第二十五条　县级以上人民政府统计机构应当建立以从事经济和社会活动的所有法人单位、产业活动单位为基本信息的基本单位名录库，并及时核实更新。各项统计调查应当使用统一的基本单位名录库作为调查抽样框。
编制、民政、税务、工商、质监等部门应当定期向本级人民政府统计机构提供基本单位行政记录。
县级以上人民政府统计机构在获取基本单位名录库资料后，应当及时告知统计调查对象领取统计调查表。统计调查对象应当自告知之日起30日内，到当地人民政府统计机构领取统计调查表。
日数余量 · 「自告知之日起30日内」
-/
def check_e43192586c54_25 := remaining .day 30
theorem rule_e43192586c54_25 (used : Nat) :
    (∃ r : Int, check_e43192586c54_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e43192586c54_25 .day 29, check_e43192586c54_25 .day 30, check_e43192586c54_25 .day 31, check_e43192586c54_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第四十四条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其直接负责的主管人员和其他直接责任人属于国家工作人员的，由任免机关或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款违法行为之一的，可以并处5万元以下的罚款；情节严重的，并处5万元以上20万元以下的罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_e43192586c54_44 := inBand 5000000 20000000
theorem rule_e43192586c54_44 (fen : Nat) :
    check_e43192586c54_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e43192586c54_44 4999999, check_e43192586c54_44 5000000, check_e43192586c54_44 20000000, check_e43192586c54_44 20000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第四十七条　县级以上人民政府及其统计机构、有关部门和各单位的负责人有下列行为之一的，由任免机关或监察机关依法处分，并由县级以上人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假统计数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复的；
（四）对本地方、本部门、本单位发生的严重统计违法行为失察的。
任一情形 · 「县级以上人民政府及其统计机构、有关部门和各单位的负责人有下列行为之一的，由任免机关或监察机关依法处分，并由县级以上人民政府统计机构予以通报：」
-/
def check_e43192586c54_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e43192586c54_47 (x1 x2 x3 x4 : Bool) :
    check_e43192586c54_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e43192586c54_47, and_assoc]
example : (check_e43192586c54_47 false false false false, check_e43192586c54_47 false false false true, check_e43192586c54_47 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文
第十七条　有下列情形之一的，可以依法变更或者终止草原承包经营权：
（一）因国家建设征收、征用草原改变草原用途的；
（二）因维护草原生物多样性、保护生态安全需要建立自然保护区的；
（三）承包方自愿放弃或全家迁入设区的市，转为非农业户口的；
（四）由于重大自然灾害等特殊情况需要调整的；
（五）承包经营者不按承包经营合同履行约定义务，造成草原生态环境严重破坏的；
（六）因其他原因不能管理、利用草原的。
任一情形 · 「有下列情形之一的，可以依法变更或者终止草原承包经营权：」
-/
def check_8d22e6f31869_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8d22e6f31869_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d22e6f31869_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8d22e6f31869_17, and_assoc]
example : (check_8d22e6f31869_17 false false false false false false, check_8d22e6f31869_17 false false false false false true, check_8d22e6f31869_17 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文
第七十一条　违反本办法第二十四条第一款规定，有下列行为之一的，由县级以上人民政府负责管理地震工作的部门或者机构责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任：
（一）侵占、毁损、拆除或者擅自移动地震监测设施的；
（二）危害地震观测环境的。
单位有前款所列违法行为，情节严重的，处2万元以上20万元以下的罚款；个人有前款所列违法行为，情节严重的，处2000元以下的罚款。构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_c8a4fd7ea7a5_71 := inBand 2000000 20000000
theorem rule_c8a4fd7ea7a5_71 (fen : Nat) :
    check_c8a4fd7ea7a5_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c8a4fd7ea7a5_71 1999999, check_c8a4fd7ea7a5_71 2000000, check_c8a4fd7ea7a5_71 20000000, check_c8a4fd7ea7a5_71 20000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文
第七十三条　违反本办法第四十条第一款规定，未取得地震安全性评价资质的单位擅自从事地震安全性评价活动的，由县级以上人民政府负责管理地震工作的部门或者机构责令停止违法行为，没收违法所得，并处1万元以上5万元以下的罚款。
违反本办法第四十条第三款规定，区外地震安全性评价单位来我区从事地震安全性评价活动未到自治区人民政府负责管理地震工作的部门办理登记备案手续的，由自治区人民政府负责管理地震工作的部门责令改正。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_c8a4fd7ea7a5_73 := inBand 1000000 5000000
theorem rule_c8a4fd7ea7a5_73 (fen : Nat) :
    check_c8a4fd7ea7a5_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c8a4fd7ea7a5_73 999999, check_c8a4fd7ea7a5_73 1000000, check_c8a4fd7ea7a5_73 5000000, check_c8a4fd7ea7a5_73 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文
第五十条　本办法自2025年8月1日起施行。
施行日 · 「本办法自2025年8月1日起施行。」
-/
def check_ded72bf6e466_50 := reached 20250801
theorem rule_ded72bf6e466_50 (d : Nat) (h : check_ded72bf6e466_50 d) (later : Nat) (le : d ≤ later) :
    check_ded72bf6e466_50 later := reached_later h le
example : ¬ check_ded72bf6e466_50 20250731 ∧ check_ded72bf6e466_50 20250801 := by
  unfold check_ded72bf6e466_50 reached
  decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第二十三条　县级以上人民政府文化主管部门应当将经过专家评审委员会审议通过的拟列入本级非物质文化遗产代表性项目名录的代表性项目予以公示，征求公众意见。公示期不得少于二十日。
公示期间，公民、法人和其他组织可以向县级以上人民政府文化主管部门提出书面异议。县级以上人民政府文化主管部门经过调查，认为异议不成立的，应当在30日内书面告知提出异议人并说明理由；异议成立的，应当重新组织专家按照规定程序进行评审。
公示期满后，文化主管部门应当根据专家评审委员会的评审意见和公示结果，拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级文化主管部门备案。
日数余量 · 「30日内」
-/
def check_2f78473c90f6_23 := remaining .day 30
theorem rule_2f78473c90f6_23 (used : Nat) :
    (∃ r : Int, check_2f78473c90f6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2f78473c90f6_23 .day 29, check_2f78473c90f6_23 .day 30, check_2f78473c90f6_23 .day 31, check_2f78473c90f6_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第二十九条　非物质文化遗产代表性项目的代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动。
全部条件 · 「非物质文化遗产代表性项目的代表性传承人应当符合下列条件：」
-/
def check_2f78473c90f6_29 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_2f78473c90f6_29 (x1 x2 x3 : Bool) :
    check_2f78473c90f6_29 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_2f78473c90f6_29, and_assoc]
example : (check_2f78473c90f6_29 true true true, check_2f78473c90f6_29 true true false, check_2f78473c90f6_29 false true true) =
    (true, false, false) := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第三十条　非物质文化遗产代表性项目保护单位应当符合下列条件：
（一）有该项目代表性传承人或者相对完整的资料；
（二）有实施该项目保护计划的能力；
（三）有开展传承、展示活动的场所和条件。
全部条件 · 「非物质文化遗产代表性项目保护单位应当符合下列条件：」
-/
def check_2f78473c90f6_30 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_2f78473c90f6_30 (x1 x2 x3 : Bool) :
    check_2f78473c90f6_30 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_2f78473c90f6_30, and_assoc]
example : (check_2f78473c90f6_30 true true true, check_2f78473c90f6_30 true true false, check_2f78473c90f6_30 false true true) =
    (true, false, false) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第十一条　县级以上人民政府住房和城乡建设主管部门应当自收到申请之日起七个工作日内，对符合条件的，颁发施工许可证；对不符合条件的，应当书面说明理由。
工作日数余量 · 「自收到申请之日起七个工作日内」
-/
def check_06ac4c5cfcec_11 := remaining .workday 7
theorem rule_06ac4c5cfcec_11 (used : Nat) :
    (∃ r : Int, check_06ac4c5cfcec_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_06ac4c5cfcec_11 .workday 6, check_06ac4c5cfcec_11 .workday 7, check_06ac4c5cfcec_11 .workday 8, check_06ac4c5cfcec_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第十四条　依法必须进行招标发包的项目应当实行公开招标或者邀请招标。
全部使用国有资金投资或者国有资金占控股或者主导地位的依法必须进行招标的房屋建筑工程、市政基础设施工程及装饰装修工程项目，应当进入公共资源交易中心，依法公开招标；但有下列情形之一的，可以依法邀请招标：
（一）技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择；
（二）采用公开招标方式的费用占项目合同金额的比例过大。
任一情形 · 「但有下列情形之一的，可以依法邀请招标：」
-/
def check_06ac4c5cfcec_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_06ac4c5cfcec_14 (x1 x2 : Bool) :
    check_06ac4c5cfcec_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_06ac4c5cfcec_14]
example : (check_06ac4c5cfcec_14 false false, check_06ac4c5cfcec_14 false true, check_06ac4c5cfcec_14 true false) =
    (false, true, true) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第四十二条　违反本条例规定，未与务工人员签订劳动合同、克扣或者无故拖欠务工人员工资的，由人力资源社会保障行政部门会同住房和城乡建设主管部门依法处理，并作为不良记录载入该企业信用档案；对涉及其他部门职能的违法问题或者案件线索，应当按照职责分工移送处理。
违反本条例规定有下列情形之一的，由人力资源社会保障行政部门、住房和城乡建设主管部门按照职责责令限期改正；逾期未改正的，责令项目停工，并处五万元以上十万元以下的罚款；情节严重的，给予施工单位限制承接新工程、降低资质等级、吊销资质证书等处罚：
（一）施工总承包单位未按照规定设立或者使用务工人员工资专户；
（二）施工总承包单位未按照规定存储工资保证金或者未提供金融机构保函；
（三）施工总承包单位、分包单位未实行劳动用工实名制管理。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_06ac4c5cfcec_42 := inBand 5000000 10000000
theorem rule_06ac4c5cfcec_42 (fen : Nat) :
    check_06ac4c5cfcec_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_06ac4c5cfcec_42 4999999, check_06ac4c5cfcec_42 5000000, check_06ac4c5cfcec_42 10000000, check_06ac4c5cfcec_42 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第四十三条　违反本条例规定有下列情形之一的，由人力资源社会保障行政部门、住房和城乡建设主管部门按照职责责令限期改正；逾期未改正的，责令项目停工，并处五万元以上十万元以下的罚款：
（一）建设单位未依法提供工程款支付担保；
（二）建设单位未按照约定及时足额向务工人员工资专户拨付工程款中的人工费用；
（三）建设单位或者施工总承包单位拒不提供或者无法提供工程施工合同、务工人员工资专户有关资料。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_06ac4c5cfcec_43 := inBand 5000000 10000000
theorem rule_06ac4c5cfcec_43 (fen : Nat) :
    check_06ac4c5cfcec_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_06ac4c5cfcec_43 4999999, check_06ac4c5cfcec_43 5000000, check_06ac4c5cfcec_43 10000000, check_06ac4c5cfcec_43 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第四十五条　工程质量检测机构违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门责令改正，可并处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）超出资质范围从事检测活动的；
（二）涂改、倒卖、出租、出借、转让资质证书的；
（三）使用不符合执业条件的检测人员的；
（四）未按照规定上报发现的违法违规行为和检测到的不合格事项或者未按照规定在检测报告上签字盖章的；
（五）未按照国家有关工程建设强制性标准进行检测的；
（六）档案资料管理混乱，造成检测数据无法追溯的；
（七）转包检测业务的。
工程质量检测机构伪造检测数据，出具虚假检测报告或者鉴定结论的，由住房和城乡建设主管部门给予警告，并处三万元罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_06ac4c5cfcec_45 := inBand 1000000 3000000
theorem rule_06ac4c5cfcec_45 (fen : Nat) :
    check_06ac4c5cfcec_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_06ac4c5cfcec_45 999999, check_06ac4c5cfcec_45 1000000, check_06ac4c5cfcec_45 3000000, check_06ac4c5cfcec_45 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第四十六条　委托方有下列行为之一的，由住房和城乡建设主管部门责令改正，并处一万元以上三万元以下的罚款：
（一）委托未取得相应资质的工程质量检测机构进行检测；
（二）明示或者暗示检测机构出具虚假检测报告，篡改或者伪造检测报告；
（三）弄虚作假送检试样。
任一情形 · 「委托方有下列行为之一的，由住房和城乡建设主管部门责令改正，并处一万元以上三万元以下的罚款：」
-/
def check_06ac4c5cfcec_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_06ac4c5cfcec_46 (x1 x2 x3 : Bool) :
    check_06ac4c5cfcec_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_06ac4c5cfcec_46, and_assoc]
example : (check_06ac4c5cfcec_46 false false false, check_06ac4c5cfcec_46 false false true, check_06ac4c5cfcec_46 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文
第四十八条　违反本条例第十八条、第十九条、第二十条规定，勘察、设计单位有下列行为之一的，责令限期改正;逾期不改的，处以5万元以上10万元以下的罚款；情节严重的，责令停业整顿，降低资质等级，直至吊销资质证书；造成损失的，依法承担赔偿责任；涉嫌犯罪的，移送司法机关处理：
（一）勘察单位未按照法律法规以及工程建设强制性标准从事勘察活动、其提供的勘察资料和文件不真实、准确，不能满足建设工程安全生产的需要的；
（二）设计单位未就有关建设工程安全生产事项向建设、施工、工程监理等单位作出说明，并完成技术交底的；
（三）设计单位在设计文件中未对防范安全生产事故提出指导意见的；
（四）勘察、设计单位在发生安全事故后不配合调查，并在勘察、设计的后续方案中未提出防范、补救措施的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_0fc350cb0dbe_48 := inBand 5000000 10000000
theorem rule_0fc350cb0dbe_48 (fen : Nat) :
    check_0fc350cb0dbe_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0fc350cb0dbe_48 4999999, check_0fc350cb0dbe_48 5000000, check_0fc350cb0dbe_48 10000000, check_0fc350cb0dbe_48 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文
第五十条　违反本条例第二十八条规定，施工人员未经安全生产教育培训或者考核不合格上岗作业的、特种作业人员未取得特种作业操作资格上岗作业的、电（气）焊工和油漆工未进行岗前消防安全培训上岗作业的，责令限期改正;逾期不改的，处以5000元以上2万元以下的罚款；造成建设工程安全生产事故，涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_0fc350cb0dbe_50 := inBand 500000 2000000
theorem rule_0fc350cb0dbe_50 (fen : Nat) :
    check_0fc350cb0dbe_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0fc350cb0dbe_50 499999, check_0fc350cb0dbe_50 500000, check_0fc350cb0dbe_50 2000000, check_0fc350cb0dbe_50 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文
第五十一条　违反本条例第三十条规定，专职安全生产管理人员发现建设工程安全生产存在事故隐患，未及时向项目负责人和建设工程安全管理机构报告，未立即制止违章指挥、违章操作的，或者在建设工程实施期间脱岗、同时承担两个以及两个以上建设工程项目的现场安全监督工作的，责令限期改正;逾期不改的，处以3万元以上5万元以下的罚款；造成建设工程安全生产事故的，暂扣或者吊销专职安全生产管理人员考核证书；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def check_0fc350cb0dbe_51 := inBand 3000000 5000000
theorem rule_0fc350cb0dbe_51 (fen : Nat) :
    check_0fc350cb0dbe_51 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0fc350cb0dbe_51 2999999, check_0fc350cb0dbe_51 3000000, check_0fc350cb0dbe_51 5000000, check_0fc350cb0dbe_51 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文
第二十四条　志愿服务活动有下列情形之一的，志愿者组织与志愿者、志愿者组织与志愿服务对象之间应当签订书面协议：
（一）对人身安全、身心健康有风险的；
（二）连续三个月以上专职服务的；
（三）为大型赛（展）会或大型社会公益活动提供志愿服务的；
（四）组织志愿者在本行政区域以外开展志愿服务活动的；
（五）涉及外籍人员的；
（六）任何一方要求签订书面协议的。
任一情形 · 「志愿服务活动有下列情形之一的，志愿者组织与志愿者、志愿者组织与志愿服务对象之间应当签订书面协议：」
-/
def check_4981980315b6_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4981980315b6_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4981980315b6_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4981980315b6_24, and_assoc]
example : (check_4981980315b6_24 false false false false false false, check_4981980315b6_24 false false false false false true, check_4981980315b6_24 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文
第四十条　本条例自2017年8月1日起施行。
施行日 · 「本条例自2017年8月1日起施行。」
-/
def check_cc96109000b4_40 := reached 20170801
theorem rule_cc96109000b4_40 (d : Nat) (h : check_cc96109000b4_40 d) (later : Nat) (le : d ≤ later) :
    check_cc96109000b4_40 later := reached_later h le
example : ¬ check_cc96109000b4_40 20170731 ∧ check_cc96109000b4_40 20170801 := by
  unfold check_cc96109000b4_40 reached
  decide

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文
第二十七条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_c480ad08e44b_27 := reached 20261001
theorem rule_c480ad08e44b_27 (d : Nat) (h : check_c480ad08e44b_27 d) (later : Nat) (le : d ≤ later) :
    check_c480ad08e44b_27 later := reached_later h le
example : ¬ check_c480ad08e44b_27 20260930 ∧ check_c480ad08e44b_27 20261001 := by
  unfold check_c480ad08e44b_27 reached
  decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文
第三十三条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_23ef6a56e9fa_33 := reached 20200601
theorem rule_23ef6a56e9fa_33 (d : Nat) (h : check_23ef6a56e9fa_33 d) (later : Nat) (le : d ≤ later) :
    check_23ef6a56e9fa_33 later := reached_later h le
example : ¬ check_23ef6a56e9fa_33 20200531 ∧ check_23ef6a56e9fa_33 20200601 := by
  unfold check_23ef6a56e9fa_33 reached
  decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第十三条　个体演员和民间游散艺人从事营业性演出的，应当向县级人民政府文化行政主管部门提交节目内容。
县级人民政府文化行政主管部门应当在3个工作日内对其节目内容进行审查，并作出答复。
工作日数余量 · 「3个工作日内」
-/
def check_b62d991f8e76_13 := remaining .workday 3
theorem rule_b62d991f8e76_13 (used : Nat) :
    (∃ r : Int, check_b62d991f8e76_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b62d991f8e76_13 .workday 2, check_b62d991f8e76_13 .workday 3, check_b62d991f8e76_13 .workday 4, check_b62d991f8e76_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第十六条　从事文化经营活动的单位或者个人依法取得营业执照和相关批准文件、许可证后，应当在15日内向所在地县级公安部门备案。
从事文化经营活动的单位或者个人异地演出的，应当到演出地人民政府文化行政主管部门备案。
日数余量 · 「15日内」
-/
def check_b62d991f8e76_16 := remaining .day 15
theorem rule_b62d991f8e76_16 (used : Nat) :
    (∃ r : Int, check_b62d991f8e76_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b62d991f8e76_16 .day 14, check_b62d991f8e76_16 .day 15, check_b62d991f8e76_16 .day 16, check_b62d991f8e76_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第二十三条　歌舞娱乐场所、互联网上网服务营业场所不得有下列行为：
（一）携带枪支、弹药、管制刀具；
（二）携带易燃易爆、剧毒、腐蚀、放射性等危险物品；
（三）赌博及贩卖、吸食、注射毒品；
（四）接纳未成年人进入营业场所；
（五）招用未成年人；
（六）以恐怖、残忍、低俗方式表演；
（七）包庇、纵容卖淫、嫖娼活动或者提供色情服务；
（八）安装固定的封闭式门窗栅栏或者营业期间封堵锁闭门窗；
（九）播放、演奏、演唱含有本条例第二十二条所列内容的节目；
（十）其他法律、法规禁止的行为。
禁止行为 · 「歌舞娱乐场所、互联网上网服务营业场所不得有下列行为：」
-/
def check_b62d991f8e76_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b62d991f8e76_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b62d991f8e76_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b62d991f8e76_23, and_assoc]
example : (check_b62d991f8e76_23 false false false false false false false false false false, check_b62d991f8e76_23 false false false false false false false false false true, check_b62d991f8e76_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第三十七条　从事文化经纪活动的单位或者个人不得有下列行为：
（一）隐瞒与经纪活动有关的真实信息；
（二）签订虚假合同；
（三）采取胁迫、欺诈、贿赂和恶意串通等手段促成交易；
（四）伪造、涂改、买卖各种证照、合同、凭证等；
（五）法律、法规禁止的其他行为。
禁止行为 · 「从事文化经纪活动的单位或者个人不得有下列行为：」
-/
def check_b62d991f8e76_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b62d991f8e76_37 (x1 x2 x3 x4 x5 : Bool) :
    check_b62d991f8e76_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b62d991f8e76_37, and_assoc]
example : (check_b62d991f8e76_37 false false false false false, check_b62d991f8e76_37 false false false false true, check_b62d991f8e76_37 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十二条　县级以上人民政府文化市场主管部门及其工作人员不得有下列行为：
（一）从事、参与或者变相从事、参与文化经营活动；
（二）违法办理文化经营有关证照；
（三）违反规定收取文化经营单位费用；
（四）无偿使用、占有文化经营单位的经营场所、器材和设备；
（五）刁难、报复文化经营单位；
（六）对他人举报的文化经营违法行为不受理、不办理或者拖延、推诿；
（七）法律、法规禁止的其他行为。
禁止行为 · 「县级以上人民政府文化市场主管部门及其工作人员不得有下列行为：」
-/
def check_b62d991f8e76_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b62d991f8e76_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b62d991f8e76_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b62d991f8e76_52, and_assoc]
example : (check_b62d991f8e76_52 false false false false false false false, check_b62d991f8e76_52 false false false false false false true, check_b62d991f8e76_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十六条　违反本条例第十四条规定，兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所经营单位未向所在地县级人民政府文化行政主管部门备案的，由所在地县级人民政府文化行政主管部门责令停止演出，没收违法所得；情节严重的，处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_b62d991f8e76_56 := inBand 500000 1000000
theorem rule_b62d991f8e76_56 (fen : Nat) :
    check_b62d991f8e76_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b62d991f8e76_56 499999, check_b62d991f8e76_56 500000, check_b62d991f8e76_56 1000000, check_b62d991f8e76_56 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十七条　违反本条例规定，未经批准举办营业性演出的，由县级以上人民政府文化行政主管部门责令停止演出，没收违法所得，违法所得超过1万元的，并处以违法所得8倍以上10倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以5万元以上7万元以下的罚款；情节严重的，由原发证机关吊销营业性演出许可证。
罚款区间 · 「5万元以上7万元以下的罚款」
-/
def check_b62d991f8e76_57 := inBand 5000000 7000000
theorem rule_b62d991f8e76_57 (fen : Nat) :
    check_b62d991f8e76_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 2000000 :=
  offset_iff 5000000 7000000 fen (by decide)
example : (check_b62d991f8e76_57 4999999, check_b62d991f8e76_57 5000000, check_b62d991f8e76_57 7000000, check_b62d991f8e76_57 7000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十八条　违反本条例规定，擅自设立互联网上网服务营业场所或者擅自从事互联网上网服务经营活动的，由所在地县级人民政府市场监督管理部门或者市场监督管理部门会同公安机关依法予以取缔，查封经营场所，扣押从事违法经营活动的专用工具、设备；尚不构成刑事处罚的，由市场监督管理部门没收违法所得及其从事违法经营活动的专用工具、设备；违法所得超过1万元的，并处以违法所得5倍以上7倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_b62d991f8e76_58 := inBand 1000000 3000000
theorem rule_b62d991f8e76_58 (fen : Nat) :
    check_b62d991f8e76_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b62d991f8e76_58 999999, check_b62d991f8e76_58 1000000, check_b62d991f8e76_58 3000000, check_b62d991f8e76_58 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十条　歌舞娱乐场所的经营单位或者个人违反本条例第二十二条规定的，由县级以上人民政府文化行政主管部门没收违法所得和非法财物；违法所得超过1万元的，并处以违法所得1倍以上3倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以1万元以上3万元以下的罚款；情节严重的责令停业整顿1个月至3个月。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_b62d991f8e76_60 := inBand 1000000 3000000
theorem rule_b62d991f8e76_60 (fen : Nat) :
    check_b62d991f8e76_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b62d991f8e76_60 999999, check_b62d991f8e76_60 1000000, check_b62d991f8e76_60 3000000, check_b62d991f8e76_60 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十一条　营业性演出单位或者个人违反本条例第二十二条规定的，由县级以上人民政府文化行政主管部门责令停止演出，没收违法所得；违法所得超过1万元的，并处以违法所得8倍以上10倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以5万元以上8万元以下的罚款；情节严重的，由原发证机关吊销营业性演出许可证；违反治安管理规定的，由公安部门依法予以处罚。
罚款区间 · 「5万元以上8万元以下的罚款」
-/
def check_b62d991f8e76_61 := inBand 5000000 8000000
theorem rule_b62d991f8e76_61 (fen : Nat) :
    check_b62d991f8e76_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (check_b62d991f8e76_61 4999999, check_b62d991f8e76_61 5000000, check_b62d991f8e76_61 8000000, check_b62d991f8e76_61 8000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十二条　互联网上网服务营业场所的经营单位或者个人违反本条例第二十二条规定的，由公安部门予以警告，没收违法所得；违法所得超过1万元的，并处以违法所得2倍以上5倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以1万元以上2万元以下的罚款；情节严重的，责令停业整顿1个月至3个月，拒不改正的，由县级以上人民政府文化行政主管部门吊销网络经营许可证。
罚款区间 · 「1万元以上2万元以下的罚款」
-/
def check_b62d991f8e76_62 := inBand 1000000 2000000
theorem rule_b62d991f8e76_62 (fen : Nat) :
    check_b62d991f8e76_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b62d991f8e76_62 999999, check_b62d991f8e76_62 1000000, check_b62d991f8e76_62 2000000, check_b62d991f8e76_62 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十五条　互联网上网服务营业场所违反本条例第二十八条第一款规定，在禁止营业时间营业的，由县级以上人民政府文化行政主管部门予以警告，可以并处以3000元以上1万元以下的罚款；情节严重的，可以处以1万元以上1.5万元以下的罚款，并责令停业整顿7日至30日，直至吊销网络文化经营许可证。
歌舞娱乐场所违反本条例第二十八条第一款规定，在禁止营业时间营业的，由县级以上人民政府文化行政主管部门予以警告，责令改正；情节严重的，责令停业整顿1个月。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_b62d991f8e76_65 := inBand 300000 1000000
theorem rule_b62d991f8e76_65 (fen : Nat) :
    check_b62d991f8e76_65 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_b62d991f8e76_65 299999, check_b62d991f8e76_65 300000, check_b62d991f8e76_65 1000000, check_b62d991f8e76_65 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十七条　互联网上网服务营业场所违反本条例规定，接纳未成年人的，由县级以上人民政府文化行政主管部门按每接纳1名未成年人处以2000元的标准罚款，罚款总额不得超过1.5万元；第二次接纳未成年人或者一次接纳3名以上未成年人的，除按上述规定处罚外，责令停业整顿1个月至3个月；第三次接纳未成年人或者一次接纳8名以上未成年人的，除按上述规定处罚外，可以吊销其网络文化经营许可证。
歌舞娱乐场所违反本条例规定，接纳未成年人的，由县级以上人民政府文化行政主管部门没收违法所得；违法所得超过1万元的，并处以违法所得1倍以上3倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以1万元以上2万元以下的罚款，责令停业整顿1个月至3个月。
罚款区间 · 「1万元以上2万元以下的罚款」
-/
def check_b62d991f8e76_67 := inBand 1000000 2000000
theorem rule_b62d991f8e76_67 (fen : Nat) :
    check_b62d991f8e76_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b62d991f8e76_67 999999, check_b62d991f8e76_67 1000000, check_b62d991f8e76_67 2000000, check_b62d991f8e76_67 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第六十九条　演出举办单位违反本条例第三十四条规定的，由县级以上人民政府文化行政主管部门予以警告，并责令改正；拒不改正的，可以并处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_b62d991f8e76_69 := inBand 100000 500000
theorem rule_b62d991f8e76_69 (fen : Nat) :
    check_b62d991f8e76_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b62d991f8e76_69 99999, check_b62d991f8e76_69 100000, check_b62d991f8e76_69 500000, check_b62d991f8e76_69 500001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第七十条　举办文艺演出和艺术展览的单位或者个人违反本条例第三十六条第一款规定的，由县级以上人民政府文化行政主管部门责令停止演出，没收违法所得；违法所得超过1万元的，并处以违法所得8倍以上10倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以1万元以上1.5万元以下的罚款；情节严重的，由原发证机关吊销营业性演出许可证。
违反本条例第三十六条第二款规定造成严重后果的，由县级以上人民政府文化行政主管部门和公安部门依照有关法律法规予以处罚。
违反本条例第三十六条第三款规定的，由县级以上人民政府文化行政主管部门责令改正，没收违法所得；违法所得超过1万元的，并处以违法所得3倍以上5倍以下的罚款；没有违法所得或者违法所得不足1万元的，并处以3万元以上5万元以下的罚款。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def check_b62d991f8e76_70 := inBand 3000000 5000000
theorem rule_b62d991f8e76_70 (fen : Nat) :
    check_b62d991f8e76_70 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_b62d991f8e76_70 2999999, check_b62d991f8e76_70 3000000, check_b62d991f8e76_70 5000000, check_b62d991f8e76_70 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第七十一条　从事文化经纪活动的单位或者个人违反本条例第三十七条规定的，由县级以上人民政府文化行政主管部门予以警告，并责令改正；情节严重的，处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_b62d991f8e76_71 := inBand 500000 1000000
theorem rule_b62d991f8e76_71 (fen : Nat) :
    check_b62d991f8e76_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b62d991f8e76_71 499999, check_b62d991f8e76_71 500000, check_b62d991f8e76_71 1000000, check_b62d991f8e76_71 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文
第五十六条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_51bd77633b37_56 := reached 20260901
theorem rule_51bd77633b37_56 (d : Nat) (h : check_51bd77633b37_56 d) (later : Nat) (le : d ≤ later) :
    check_51bd77633b37_56 later := reached_later h le
example : ¬ check_51bd77633b37_56 20260831 ∧ check_51bd77633b37_56 20260901 := by
  unfold check_51bd77633b37_56 reached
  decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第四十八条　旅游经营者及其从业人员不得有下列行为：
（一）破坏民族团结，违反社会公德；
（二）侵害当地风俗习惯、文化传统和宗教信仰；
（三）诱导、欺骗、强迫旅游者购买商品或者接受服务；
（四）向旅游者索取合同约定以外的费用；
（五）制作、发布虚假旅游信息，对服务范围、内容、标准等作虚假宣传，误导旅游者；
（六）擅自改变旅游合同，增加、减少旅游项目或者中止服务；
（七）提供质价不符的服务；
（八）法律、法规规定的其他行为。
禁止行为 · 「旅游经营者及其从业人员不得有下列行为：」
-/
def check_88912db05c36_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_88912db05c36_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_88912db05c36_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_88912db05c36_48, and_assoc]
example : (check_88912db05c36_48 false false false false false false false false, check_88912db05c36_48 false false false false false false false true, check_88912db05c36_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第七十六条　县级以上人民政府旅游主管部门及有关部门的工作人员不得有下列行为：
(一)利用职务之便谋取利益；
(二)擅自收取费用；
(三)对他人举报的违法行为不受理、不办理，拖延、推诿；
(四)法律、法规规定的其他行为。
禁止行为 · 「县级以上人民政府旅游主管部门及有关部门的工作人员不得有下列行为：」
-/
def check_88912db05c36_76 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88912db05c36_76 (x1 x2 x3 x4 : Bool) :
    check_88912db05c36_76 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88912db05c36_76, and_assoc]
example : (check_88912db05c36_76 false false false false, check_88912db05c36_76 false false false true, check_88912db05c36_76 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十二条　旅游经营者及其从业人员违反本条例第四十八条第（一）项、第（二）项规定的，由县级以上人民政府旅游主管部门予以警告，责令改正；情节严重的，吊销旅游经营许可证或者导游证。
旅游经营者违反本条例第四十八条第（三）、（四）、（五）、（六）项规定的，由县级以上人民政府旅游主管部门依照《中华人民共和国旅游法》的规定给予处罚。
旅游从业人员违反本条例第四十八条第（三）项规定的，由县级以上人民政府旅游主管部门责令改正，处一千元以上二万元以下的罚款；有违法所得的，没收违法所得；情节严重的，由自治区人民政府旅游主管部门吊销导游证并予以公告。
旅游从业人员违反本条例第四十八条第（四）项规定的，由县级以上人民政府旅游主管部门责令退还，处一千元以上一万元以下罚款；情节严重的，由自治区人民政府旅游主管部门暂扣或者吊销导游证。
旅游从业人员违反本条例第四十八条第（六）项规定的，由县级以上人民政府旅游主管部门责令改正，暂扣导游证三至六个月；情节严重的，由自治区人民政府旅游主管部门吊销导游证并予以公告。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_88912db05c36_82 := inBand 100000 2000000
theorem rule_88912db05c36_82 (fen : Nat) :
    check_88912db05c36_82 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_88912db05c36_82 99999, check_88912db05c36_82 100000, check_88912db05c36_82 2000000, check_88912db05c36_82 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十三条　导游人员违反本条例第四十九条第三款规定私自承揽业务的，由县级以上人民政府旅游主管部门责令改正，没收违法所得，并处一千元以上一万元以下的罚款，由自治区人民政府旅游主管部门暂扣或者吊销导游证；导游人员进行导游活动时未佩戴导游证的，由县级以上人民政府旅游主管部门责令改正；拒不改正的，处500元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_88912db05c36_83 := inBand 100000 1000000
theorem rule_88912db05c36_83 (fen : Nat) :
    check_88912db05c36_83 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_88912db05c36_83 99999, check_88912db05c36_83 100000, check_88912db05c36_83 1000000, check_88912db05c36_83 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十四条　旅行社违反本条例第五十二条第二、三款规定的，由旅游主管部门责令改正，并处五千元以上五万元以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证，对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_88912db05c36_84 := inBand 500000 5000000
theorem rule_88912db05c36_84 (fen : Nat) :
    check_88912db05c36_84 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_88912db05c36_84 499999, check_88912db05c36_84 500000, check_88912db05c36_84 5000000, check_88912db05c36_84 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十六条　违反本条例第五十四条规定的，由县级以上人民政府旅游主管部门责令限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_88912db05c36_86 := inBand 1000000 5000000
theorem rule_88912db05c36_86 (fen : Nat) :
    check_88912db05c36_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_88912db05c36_86 999999, check_88912db05c36_86 1000000, check_88912db05c36_86 5000000, check_88912db05c36_86 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十七条　违反本条例第五十八条规定，未参与西藏高原旅游组合保险统保统筹的，由旅游主管部门责令改正，并处一万元以上五万元以下罚款；拒不改正的，由旅游主管部门或者有关部门吊销相关业务经营许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_88912db05c36_87 := inBand 1000000 5000000
theorem rule_88912db05c36_87 (fen : Nat) :
    check_88912db05c36_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_88912db05c36_87 999999, check_88912db05c36_87 1000000, check_88912db05c36_87 5000000, check_88912db05c36_87 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第二十一条　无线电台执照的有效期不得超过无线电频率使用许可规定的期限。依法不需要取得无线电频率使用许可的，其无线电台执照有效期不得超过五年。
无线电台执照使用期限届满需要延续的，应当在期限届满三十个工作日前向作出许可决定的无线电主管部门提出申请。作出许可决定的无线电主管部门应当自受理之日起三十个工作日内依法作出准予延续或者不予延续的决定。不予延续的，应当书面说明理由。申请未获延续批准或者逾期未申请的，作出许可决定的无线电主管部门应当注销无线电台执照。
工作日数余量 · 「自受理之日起三十个工作日内」
-/
def check_0bb85db506d1_21 := remaining .workday 30
theorem rule_0bb85db506d1_21 (used : Nat) :
    (∃ r : Int, check_0bb85db506d1_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_0bb85db506d1_21 .workday 29, check_0bb85db506d1_21 .workday 30, check_0bb85db506d1_21 .workday 31, check_0bb85db506d1_21 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第三十条　销售无线电发射设备不得有下列行为：
（一）销售未标注型号核准代码的无线电发射设备；
（二）为未取得无线电频率使用许可的无线电发射设备设置频率；
（三）超过无线电频率使用许可的范围为无线电发射设备设置频率；
（四）法律、法规禁止的其他行为。
禁止行为 · 「销售无线电发射设备不得有下列行为：」
-/
def check_0bb85db506d1_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0bb85db506d1_30 (x1 x2 x3 x4 : Bool) :
    check_0bb85db506d1_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0bb85db506d1_30, and_assoc]
example : (check_0bb85db506d1_30 false false false false, check_0bb85db506d1_30 false false false true, check_0bb85db506d1_30 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第五十条　违反本条例规定，销售无线电发射设备有下列行为之一的，由自治区人民政府无线电主管部门责令改正，没收违法所得；拒不改正的，并处五千元以上二万元以下罚款：
（一）为未取得无线电频率使用许可的无线电发射设备设置频率的；
（二）超过无线电频率使用许可的范围为无线电发射设备设置频率的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0bb85db506d1_50 := inBand 500000 2000000
theorem rule_0bb85db506d1_50 (fen : Nat) :
    check_0bb85db506d1_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0bb85db506d1_50 499999, check_0bb85db506d1_50 500000, check_0bb85db506d1_50 2000000, check_0bb85db506d1_50 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第五十二条　违反本条例规定，为蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备加装发射天线或者射频功率放大器对依法设置、使用的无线电台（站）产生有害干扰的，由自治区人民政府无线电主管部门责令改正，没收违法所得；拒不改正的，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0bb85db506d1_52 := inBand 20000 100000
theorem rule_0bb85db506d1_52 (fen : Nat) :
    check_0bb85db506d1_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0bb85db506d1_52 19999, check_0bb85db506d1_52 20000, check_0bb85db506d1_52 100000, check_0bb85db506d1_52 100001) =
    (false, true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第五十四条　违反本条例规定，损坏、擅自拆除无线电监测设施的，由自治区人民政府无线电主管部门责令改正，没收违法所得；情节严重的，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0bb85db506d1_54 := inBand 500000 3000000
theorem rule_0bb85db506d1_54 (fen : Nat) :
    check_0bb85db506d1_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0bb85db506d1_54 499999, check_0bb85db506d1_54 500000, check_0bb85db506d1_54 3000000, check_0bb85db506d1_54 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第五十五条　违反本条例规定，擅自使用无线电信号阻断（压制）设备或者未按限制的发射频率、功率、时间、区域使用无线电阻断（压制）设备的，由自治区人民政府无线电主管部门责令改正，没收无线电阻断（压制）设备；拒不改正的，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0bb85db506d1_55 := inBand 500000 2000000
theorem rule_0bb85db506d1_55 (fen : Nat) :
    check_0bb85db506d1_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0bb85db506d1_55 499999, check_0bb85db506d1_55 500000, check_0bb85db506d1_55 2000000, check_0bb85db506d1_55 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第十二条　具有选举资格的村民在户籍所在地的村进行选民登记。有下列情形之一的，已在户籍所在地取得选民资格证明，经居住地村民选举委员会确认后，可以在居住地进行选民登记：
(一)结婚后居住在配偶所在地的村，户口未迁移的；
(二)在居住地工作，不能在户籍所在地的村进行选民登记的。
任一情形 · 「有下列情形之一的，已在户籍所在地取得选民资格证明，经居住地村民选举委员会确认后，可以在居住地进行选民登记：」
-/
def check_86caae73d734_12 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_86caae73d734_12 (x1 x2 : Bool) :
    check_86caae73d734_12 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_86caae73d734_12]
example : (check_86caae73d734_12 false false, check_86caae73d734_12 false true, check_86caae73d734_12 true false) =
    (false, true, true) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第三十三条　村民委员会的工作受村民监督。本村五分之一以上有选举权的村民联名，可以提出罢免村民委员会成员的要求。罢免要求应当以书面形式向村民委员会或者乡、民族乡、镇人民政府提出，并写明罢免理由。
村民提出的罢免要求，村民委员会或者乡、民族乡、镇人民政府应当在30日内召开村民会议或者村民代表会议进行投票表决。
村民会议或者村民代表会议在讨论表决罢免要求时，被提出罢免的村民委员会成员有权提出申辩意见。罢免村民委员会成员须经有选举权的村民过半数通过。
日数余量 · 「30日内」
-/
def check_86caae73d734_33 := remaining .day 30
theorem rule_86caae73d734_33 (used : Nat) :
    (∃ r : Int, check_86caae73d734_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_86caae73d734_33 .day 29, check_86caae73d734_33 .day 30, check_86caae73d734_33 .day 31, check_86caae73d734_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文
第五十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_a8e2555458c8_50 := reached 20250301
theorem rule_a8e2555458c8_50 (d : Nat) (h : check_a8e2555458c8_50 d) (later : Nat) (le : d ≤ later) :
    check_a8e2555458c8_50 later := reached_later h le
example : ¬ check_a8e2555458c8_50 20250228 ∧ check_a8e2555458c8_50 20250301 := by
  unfold check_a8e2555458c8_50 reached
  decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第二十八条　国土资源主管部门审核民用机场规划用地保护区域内的建设项目用地计划时，应当书面征求民航管理机构的意见。
发展和改革、住房和城乡建设等主管部门审批民用机场规划用地保护区域内的建设项目时，应当书面征求民航管理机构的意见。
民航管理机构应当自收到征求意见书之日起20个工作日内作出书面答复。民航管理机构作出不予同意的书面意见时，应当说明不同意的理由。
工作日数余量 · 「自收到征求意见书之日起20个工作日内」
-/
def check_655d09f74285_28 := remaining .workday 20
theorem rule_655d09f74285_28 (used : Nat) :
    (∃ r : Int, check_655d09f74285_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_655d09f74285_28 .workday 19, check_655d09f74285_28 .workday 20, check_655d09f74285_28 .workday 21, check_655d09f74285_28 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第六十七条　违反本条例第三十六条第（一）项、第（二）项、第（三）项、第（四）项、第（五）项、第（六）项、第（七）项、第（八）项、第（九）项规定的由民用机场所在地县（市、区）人民政府相关部门责令改正；情节严重的，处2万元以上8万元以下罚款。
罚款区间 · 「2万元以上8万元以下罚款」
-/
def check_655d09f74285_67 := inBand 2000000 8000000
theorem rule_655d09f74285_67 (fen : Nat) :
    check_655d09f74285_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_655d09f74285_67 1999999, check_655d09f74285_67 2000000, check_655d09f74285_67 8000000, check_655d09f74285_67 8000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第六十八条　违反本条例第二十九条、第三十六条第（十）项规定的，由民用机场所在地县（市、区）人民政府相关部门责令改正，并处1000元以上1万元以下罚款；情节严重的，处2万元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_655d09f74285_68 := inBand 100000 1000000
theorem rule_655d09f74285_68 (fen : Nat) :
    check_655d09f74285_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_655d09f74285_68 99999, check_655d09f74285_68 100000, check_655d09f74285_68 1000000, check_655d09f74285_68 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第六十九条　违反本条例第四十九条规定的，由民用机场所在地县级以上人民政府相关部门责令改正；情节严重的，处2万元以上8万元以下罚款。
罚款区间 · 「2万元以上8万元以下罚款」
-/
def check_655d09f74285_69 := inBand 2000000 8000000
theorem rule_655d09f74285_69 (fen : Nat) :
    check_655d09f74285_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_655d09f74285_69 1999999, check_655d09f74285_69 2000000, check_655d09f74285_69 8000000, check_655d09f74285_69 8000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第七十条　违反本条例规定，因建设施工损毁民航设施设备的，由民航管理机构责令改正，并处1万元以上5万元以下罚款；情节严重的，处5万元以上8万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_655d09f74285_70 := inBand 1000000 5000000
theorem rule_655d09f74285_70 (fen : Nat) :
    check_655d09f74285_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_655d09f74285_70 999999, check_655d09f74285_70 1000000, check_655d09f74285_70 5000000, check_655d09f74285_70 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第七十一条　违反本条例六十三条规定的，由民航管理机构责令改正；情节严重的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_655d09f74285_71 := inBand 100000 1000000
theorem rule_655d09f74285_71 (fen : Nat) :
    check_655d09f74285_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_655d09f74285_71 99999, check_655d09f74285_71 100000, check_655d09f74285_71 1000000, check_655d09f74285_71 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第三十八条　需要进行气候可行性论证的规划或者建设项目，在报送项目可行性研究报告审批时，应当将气候可行性论证报告以及专家评审意见一并报送审批部门。
未报送气候可行性论证报告和专家评审意见的，规划和建设项目单位应当在10个工作日内补报，逾期未报的不予受理。
工作日数余量 · 「10个工作日内」
-/
def check_94a51d5fa0e1_38 := remaining .workday 10
theorem rule_94a51d5fa0e1_38 (used : Nat) :
    (∃ r : Int, check_94a51d5fa0e1_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_94a51d5fa0e1_38 .workday 9, check_94a51d5fa0e1_38 .workday 10, check_94a51d5fa0e1_38 .workday 11, check_94a51d5fa0e1_38 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文
第四十五条　在饮用水水源一级保护区内，禁止从事下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动。
禁止行为 · 「在饮用水水源一级保护区内，禁止从事下列行为：」
-/
def check_1b3607fc53e0_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1b3607fc53e0_45 (x1 x2 : Bool) :
    check_1b3607fc53e0_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1b3607fc53e0_45]
example : (check_1b3607fc53e0_45 false false, check_1b3607fc53e0_45 false true, check_1b3607fc53e0_45 true false) =
    (false, true, true) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文
第四十六条　在饮用水水源二级保护区内，禁止从事下列行为：
（一）新建、改建、扩建排放水污染物的建设项目；
（二）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（三）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（四）建设畜禽养殖场；
（五）法律法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，禁止从事下列行为：」
-/
def check_1b3607fc53e0_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1b3607fc53e0_46 (x1 x2 x3 x4 x5 : Bool) :
    check_1b3607fc53e0_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1b3607fc53e0_46, and_assoc]
example : (check_1b3607fc53e0_46 false false false false false, check_1b3607fc53e0_46 false false false false true, check_1b3607fc53e0_46 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文
第四十七条　在饮用水水源准保护区内，禁止从事下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）倾倒、堆放、贮存固体废物；
（三）法律法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止从事下列行为：」
-/
def check_1b3607fc53e0_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1b3607fc53e0_47 (x1 x2 x3 : Bool) :
    check_1b3607fc53e0_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1b3607fc53e0_47, and_assoc]
example : (check_1b3607fc53e0_47 false false false, check_1b3607fc53e0_47 false false true, check_1b3607fc53e0_47 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文
第四十四条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_ea614c42eb4b_44 := reached 20211201
theorem rule_ea614c42eb4b_44 (d : Nat) (h : check_ea614c42eb4b_44 d) (later : Nat) (le : d ≤ later) :
    check_ea614c42eb4b_44 later := reached_later h le
example : ¬ check_ea614c42eb4b_44 20211130 ∧ check_ea614c42eb4b_44 20211201 := by
  unfold check_ea614c42eb4b_44 reached
  decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第三十二条　流动人口申领居住证，应当如实向居住地县级公安机关或者派出机构提供本人居民身份证和相关证明材料。申请人及相关证明材料出具人应当对证明材料的真实性、合法性负责。
符合居住证申领条件的，公安机关应当在接到申请材料后的十五日内发放居住证。偏远地区或者因特殊情况不能按期办理的，最长不得超过三十日。
日数余量 · 「十五日内」
-/
def check_485bb695aa8b_32 := remaining .day 15
theorem rule_485bb695aa8b_32 (used : Nat) :
    (∃ r : Int, check_485bb695aa8b_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_485bb695aa8b_32 .day 14, check_485bb695aa8b_32 .day 15, check_485bb695aa8b_32 .day 16, check_485bb695aa8b_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第三十九条　流动人口承租房屋，应当如实说明租住人数，出示身份证件，填写承租人员信息登记表；共同居住人员发生变更的，应当在三个工作日内告知房屋出租人。
工作日数余量 · 「三个工作日内」
-/
def check_485bb695aa8b_39 := remaining .workday 3
theorem rule_485bb695aa8b_39 (used : Nat) :
    (∃ r : Int, check_485bb695aa8b_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_485bb695aa8b_39 .workday 2, check_485bb695aa8b_39 .workday 3, check_485bb695aa8b_39 .workday 4, check_485bb695aa8b_39 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第四十三条　违反本条例第三十六条第一款规定，骗领、出租、出借、转让居住证的，由公安机关给予警告，责令限期改正，并处以200元以下罚款，有违法所得的，没收违法所得；冒用居住证的，由公安机关处以200元以上1000元以下罚款，有违法所得的，没收违法所得；伪造、变造、买卖居住证的按照《中华人民共和国治安管理处罚法》的有关规定处罚。
伪造、变造、骗领的居住证，由公安机关予以收缴。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_485bb695aa8b_43 := inBand 20000 100000
theorem rule_485bb695aa8b_43 (fen : Nat) :
    check_485bb695aa8b_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_485bb695aa8b_43 19999, check_485bb695aa8b_43 20000, check_485bb695aa8b_43 100000, check_485bb695aa8b_43 100001) =
    (false, true, true, false) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第四十四条　违反本条例规定，旅店业经营者、房屋出租人或者委托代理人不按规定登记流动人口基本信息或者未报告与流动人口解除、中止房屋租赁合同情况的，由公安机关责令限期改正；逾期不改正的，处以200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_485bb695aa8b_44 := inBand 20000 50000
theorem rule_485bb695aa8b_44 (fen : Nat) :
    check_485bb695aa8b_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_485bb695aa8b_44 19999, check_485bb695aa8b_44 20000, check_485bb695aa8b_44 50000, check_485bb695aa8b_44 50001) =
    (false, true, true, false) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文
第三十条　测绘项目完成后，应当自测绘项目验收完成之日起三个月内按照有关规定汇交测绘成果资料。
使用财政资金完成的测绘项目，由承担测绘项目的单位向自治区人民政府测绘地理信息主管部门汇交测绘成果副本；使用其他资金完成的测绘项目，由测绘项目出资人向自治区人民政府测绘地理信息主管部门汇交测绘成果目录。测绘地理信息主管部门应当出具测绘成果汇交凭证，并在十个工作日内将测绘成果副本或者目录移交给测绘成果保管单位。
自治区人民政府测绘地理信息主管部门应当及时编制测绘成果目录，并向社会公布。
工作日数余量 · 「十个工作日内」
-/
def check_b60c080c7ac0_30 := remaining .workday 10
theorem rule_b60c080c7ac0_30 (used : Nat) :
    (∃ r : Int, check_b60c080c7ac0_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b60c080c7ac0_30 .workday 9, check_b60c080c7ac0_30 .workday 10, check_b60c080c7ac0_30 .workday 11, check_b60c080c7ac0_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b60c080c7ac0_45 := reached 20260101
theorem rule_b60c080c7ac0_45 (d : Nat) (h : check_b60c080c7ac0_45 d) (later : Nat) (le : d ≤ later) :
    check_b60c080c7ac0_45 later := reached_later h le
example : ¬ check_b60c080c7ac0_45 20251231 ∧ check_b60c080c7ac0_45 20260101 := by
  unfold check_b60c080c7ac0_45 reached
  decide

end LocalLaw.Supplement
