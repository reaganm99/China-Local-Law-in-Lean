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

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文
第四十二条　违反环境卫生管理规定，有下列行为之一的，由城市市容环境卫生行政主管部门按照以下规定处理：
（一）擅自占用、封闭、损毁、迁移、拆除环境卫生设施的，责令恢复原状或者按价赔偿，并处以 1000 元以上 5000 元以下罚款。
（二）未经批准，擅自改变环境卫生设施用途的，责令限期改正，并处以环境卫生设施造价二倍的罚款。
（三）未按规定配套建设环境卫生设施的，处以应建设施工程造价五倍的罚款。
（四）车站、码头、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所未免费对外开放的，责令限期改正；逾期未改正的，处以 3000 元以上 5000 元以下罚款。
（五）在城市市区内饲养家禽家畜影响市容和环境卫生的，责令限期改正；逾期未改正的，处以每只 50 元的罚款。
（六）在公共空间搭建鸽舍的，责令限期改正；逾期未改正的，依法强制拆除。
（七）宠物在公共场所便溺，饲养人未即时清除的，责令改正；拒不改正的，处以 100 元罚款。
（八）占道经营的集贸市场未设置垃圾收集容器和公共厕所，或者不具备上下水设施从事店面餐饮经营的，责令限期改正；逾期未改正的，责令停业。
（九）未按规定收集、处置餐厨垃圾的，处以 100 元以上 500 元以下罚款。
（十）将工业固体废物或者危险废物混入生活垃圾的，处以 5000 元以上 10000 元以下罚款。
（十一）未申办建筑垃圾准运证运输建筑垃圾的，处以每车 500 元以上 2000 元以下罚款。
（十二）擅自倾倒建筑垃圾的，责令改正，按每车 2000 元以上 5000 元以下处以罚款，并可以滞留运输工具。
（ 十三 ） 居民装修房屋产生的垃圾未按规定运至指定场所处置的，责令改正；拒不改正的，处以每吨 200 元的罚款。
（ 十四 ） 乱扔果皮、纸屑、烟蒂、口香糖、塑料袋等废弃物的，责令自行清除。拒不清除的，或者随地吐痰、便溺的，处以 20 元以上 100 元以下罚款。
（ 十五 ） 不按规定的时间、地点倾倒垃圾、污水、粪便，乱扔动物尸体的，责令自行清除，并处以 50 元以上 200 元以下罚款；情节严重的，处以 200 元以上 1000 元以下罚款。
（ 十六 ） 未按批准的时间、地点从事露天烧烤经营的，处以 200 元以上 1000 元以下罚款。造成地面等处环境卫生污染的，责令恢复原状，并可以暂扣其烧烤设备。
（ 十七 ） 在露天场所或者垃圾收集容器内焚烧枝叶、垃圾或者其他废弃物的，处以 50 元以上 200 元以下罚款。对垃圾容器造成损毁的，责令按价赔偿。
（ 十八 ） 占用道路、广场经营性维修、清洗机动车辆，或者在室内清洗机动车辆向室外排放污水的，责令改正，并处以 500 元以上 2000 元以下罚款。
（十九）从事室外（不含集贸市场内）畜禽屠宰的，责令停止违法行为，没收屠宰工具及已屠宰的畜禽。有违法所得的，处以违法经营额一倍以下罚款；情节严重的，处以违法经营额一倍以上三倍以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_0de4efdd2590_42 := inBand 100000 500000
theorem rule_0de4efdd2590_42 (fen : Nat) :
    check_0de4efdd2590_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0de4efdd2590_42 99999, check_0de4efdd2590_42 100000, check_0de4efdd2590_42 500000, check_0de4efdd2590_42 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文
第二十四条　违反本条例规定，未取得资质等级证书或者超越资质等级从事房地产开发的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款；逾期不改正的，由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_cd1a5c8936f2_24 := inBand 5000000 10000000
theorem rule_cd1a5c8936f2_24 (fen : Nat) :
    check_cd1a5c8936f2_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cd1a5c8936f2_24 4999999, check_cd1a5c8936f2_24 5000000, check_cd1a5c8936f2_24 10000000, check_cd1a5c8936f2_24 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文
第二十一条　城市人民政府违反本条例规定，有下列情形之一的，按照有关法律、法规给予主要负责人、直接责任人行政处分：
（一）未制定城市清除冰雪工作实施方案和灾害性降雪应急预案的；
（二）灾害性降雪发生时，未及时启动应急预案或者未依法采取应急措施的；
（三）组织、督导、检查清除冰雪工作不力的；
（四）未按照规定指定集中处理含有融雪剂冰雪场所的；
（五）其他依法应当给予行政处分的情形。
任一情形 · 「城市人民政府违反本条例规定，有下列情形之一的，按照有关法律、法规给予主要负责人、直接责任人行政处分：」
-/
def check_b7c3712e1ee0_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7c3712e1ee0_21 (x1 x2 x3 x4 x5 : Bool) :
    check_b7c3712e1ee0_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7c3712e1ee0_21, and_assoc]
example : (check_b7c3712e1ee0_21 false false false false false, check_b7c3712e1ee0_21 false false false false true, check_b7c3712e1ee0_21 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第十一条　城乡规划主管部门依法对燃气设施建设工程进行规划许可审查时，应当征求同级燃气管理部门的意见，燃气管理部门应当自收到征求意见材料之日起五个工作日内反馈。
燃气管理部门发现燃气设施建设工程规划许可违反燃气发展规划的，应当通知城乡规划主管部门依法处理；城乡规划主管部门不依法处理的，燃气管理部门应当提请本级人民政府或者上一级城乡规划主管部门依法处理。
工作日数余量 · 「自收到征求意见材料之日起五个工作日内」
-/
def check_0a5e361c8c30_11 := remaining .workday 5
theorem rule_0a5e361c8c30_11 (used : Nat) :
    (∃ r : Int, check_0a5e361c8c30_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0a5e361c8c30_11 .workday 4, check_0a5e361c8c30_11 .workday 5, check_0a5e361c8c30_11 .workday 6, check_0a5e361c8c30_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第十二条　燃气发展规划范围内燃气设施建设工程的勘察、设计、施工和工程监理，应当遵守相关法律、法规，执行相关技术标准和规范，并按照国家有关规定进行安全评价。
燃气设施建设工程竣工后，建设单位应当依法组织竣工验收和安全设施验收；验收合格后，方可投入使用。
建设单位应当自验收合格之日起十五日内，将验收报告向所在地燃气管理部门备案，并按照规定将燃气设施建设工程档案移交城乡建设档案管理机构。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_0a5e361c8c30_12 := remaining .day 15
theorem rule_0a5e361c8c30_12 (used : Nat) :
    (∃ r : Int, check_0a5e361c8c30_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0a5e361c8c30_12 .day 14, check_0a5e361c8c30_12 .day 15, check_0a5e361c8c30_12 .day 16, check_0a5e361c8c30_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第十九条　管道燃气经营企业除应当遵守本条例第十八条的规定外，还应当遵守下列规定：
（一）管道燃气经营企业应当制定服务标准，公示营业网点和营业时间，采取网络、手机等多种方式方便用户交纳燃气费，并向用户提供合法收费凭证。对有特殊困难的用户，应当提供上门服务。
（二）管道燃气经营企业接到用户管道燃气设施故障报修后，应当在二十四小时内入户维修；管道燃气经营企业接到用户室内燃气泄漏报告的同时，应当提示用户采取常规应对措施，并立即赶到现场处置。
（三）管道燃气经营企业接到用户改装、拆除、迁移燃气设施的书面申请后，应当在三个工作日内予以答复。对受理的，应当与用户约定时间提供服务；对不予受理的，应当书面向用户说明理由。迁移、改装燃气设施的质量保证期应当符合国家有关规定。
（四）建立健全燃气用户档案。
（五）因施工、检修等非突发原因确需临时调整供气量或者暂停供气的，应当提前四十八小时将作业时间、影响区域、调整供气量或者暂停供气的时间，以及恢复供气的时间予以公告或者书面通知燃气用户；因突发原因影响供气的，应当立即采取紧急措施，及时通知燃气用户，并尽快恢复供气；恢复供气的时间应当安排在六时至二十二时之间。
（六）燃气用户室内燃气设施的设计应当符合有关技术标准和规范，并兼顾合理布局和合理使用的需要。
（七）居民住宅楼集中开栓后，符合条件的未开栓用户单独申请开栓，管道燃气经营企业应当在收到申请后十日内予以开栓。
工作日数余量 · 「三个工作日内」
-/
def check_0a5e361c8c30_19 := remaining .workday 3
theorem rule_0a5e361c8c30_19 (used : Nat) :
    (∃ r : Int, check_0a5e361c8c30_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0a5e361c8c30_19 .workday 2, check_0a5e361c8c30_19 .workday 3, check_0a5e361c8c30_19 .workday 4, check_0a5e361c8c30_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二十八条　管道燃气用户需要安装、改装、拆除、迁移室内燃气设施的，应当到所在区域管道燃气经营企业办理手续，按照国家有关工程建设标准实施作业，燃气用户不得擅自实施作业。作业所需费用，由燃气用户承担。
管道燃气经营企业不得拒绝经营区域内燃气用户提出的符合规定的安装、改装、拆除、迁移室内燃气设施申请；管道燃气经营企业不予办理的，燃气用户可以向所在地燃气管理部门投诉，燃气管理部门应当自接到投诉之日起五日内作出处理决定。
日数余量 · 「自接到投诉之日起五日内」
-/
def check_0a5e361c8c30_28 := remaining .day 5
theorem rule_0a5e361c8c30_28 (used : Nat) :
    (∃ r : Int, check_0a5e361c8c30_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0a5e361c8c30_28 .day 4, check_0a5e361c8c30_28 .day 5, check_0a5e361c8c30_28 .day 6, check_0a5e361c8c30_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二十九条　管道燃气用户需要更名、注销或者暂停用气的，应当到所在区域管道燃气经营企业办理手续，并结清燃气费。燃气费有剩余，用户要求退费的，管道燃气经营企业应当在五个工作日内退还。
工作日数余量 · 「五个工作日内」
-/
def check_0a5e361c8c30_29 := remaining .workday 5
theorem rule_0a5e361c8c30_29 (used : Nat) :
    (∃ r : Int, check_0a5e361c8c30_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0a5e361c8c30_29 .workday 4, check_0a5e361c8c30_29 .workday 5, check_0a5e361c8c30_29 .workday 6, check_0a5e361c8c30_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第四十五条　违反本条例第十七条规定，非燃气经营企业违法设置瓶装燃气分销站点的，由燃气管理部门责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0a5e361c8c30_45 := inBand 5000000 10000000
theorem rule_0a5e361c8c30_45 (fen : Nat) :
    check_0a5e361c8c30_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0a5e361c8c30_45 4999999, check_0a5e361c8c30_45 5000000, check_0a5e361c8c30_45 10000000, check_0a5e361c8c30_45 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第四十六条　违反本条例第十八条第三项至第五项规定之一的，由燃气管理部门责令限期改正，处二万元以上五万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_0a5e361c8c30_46 := inBand 2000000 5000000
theorem rule_0a5e361c8c30_46 (fen : Nat) :
    check_0a5e361c8c30_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0a5e361c8c30_46 1999999, check_0a5e361c8c30_46 2000000, check_0a5e361c8c30_46 5000000, check_0a5e361c8c30_46 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第四十七条　违反本条例第十九条第一项、第二项、第三项、第五项和第七项规定之一的，由燃气管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_0a5e361c8c30_47 := inBand 1000000 3000000
theorem rule_0a5e361c8c30_47 (fen : Nat) :
    check_0a5e361c8c30_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0a5e361c8c30_47 999999, check_0a5e361c8c30_47 1000000, check_0a5e361c8c30_47 3000000, check_0a5e361c8c30_47 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第四十八条　违反本条例第二十条第一项至第四项规定之一的，由燃气管理部门责令限期改正，处五千元以上一万元以下的罚款；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0a5e361c8c30_48 := inBand 500000 1000000
theorem rule_0a5e361c8c30_48 (fen : Nat) :
    check_0a5e361c8c30_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0a5e361c8c30_48 499999, check_0a5e361c8c30_48 500000, check_0a5e361c8c30_48 1000000, check_0a5e361c8c30_48 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第四十九条　违反本条例第二十一条第一项至第四项规定之一的，由燃气管理部门责令限期改正，处二万元以上五万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_0a5e361c8c30_49 := inBand 2000000 5000000
theorem rule_0a5e361c8c30_49 (fen : Nat) :
    check_0a5e361c8c30_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0a5e361c8c30_49 1999999, check_0a5e361c8c30_49 2000000, check_0a5e361c8c30_49 5000000, check_0a5e361c8c30_49 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第五十一条　违反本条例第三十三条第二款第三项至第五项规定之一的，由燃气管理部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0a5e361c8c30_51 := inBand 1000000 5000000
theorem rule_0a5e361c8c30_51 (fen : Nat) :
    check_0a5e361c8c30_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0a5e361c8c30_51 999999, check_0a5e361c8c30_51 1000000, check_0a5e361c8c30_51 5000000, check_0a5e361c8c30_51 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第五十二条　违反本条例第三十四条第一项至第四项规定之一的，由燃气管理部门责令限期改正，逾期未改正的，对个人处五百元以上一千元以下的罚款；对单位处五千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_0a5e361c8c30_52 := inBand 50000 100000
theorem rule_0a5e361c8c30_52 (fen : Nat) :
    check_0a5e361c8c30_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_0a5e361c8c30_52 49999, check_0a5e361c8c30_52 50000, check_0a5e361c8c30_52 100000, check_0a5e361c8c30_52 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第五十三条　违反本条例第三十七条第二款规定，损坏、覆盖、涂改、擅自拆除或者移动保护范围标志的，由燃气管理部门责令限期改正，恢复原状，可以处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_0a5e361c8c30_53 := inBand 50000 100000
theorem rule_0a5e361c8c30_53 (fen : Nat) :
    check_0a5e361c8c30_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_0a5e361c8c30_53 49999, check_0a5e361c8c30_53 50000, check_0a5e361c8c30_53 100000, check_0a5e361c8c30_53 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文
第六十三条　违反本条例规定，在禁止露天焚烧秸秆的区域和时段内露天焚烧秸秆的，由设区的市级以上人民政府生态环境主管部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_97badc8bd6e7_63 := inBand 50000 200000
theorem rule_97badc8bd6e7_63 (fen : Nat) :
    check_97badc8bd6e7_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_97badc8bd6e7_63 49999, check_97badc8bd6e7_63 50000, check_97badc8bd6e7_63 200000, check_97badc8bd6e7_63 200001) =
    (false, true, true, false) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文
第六十六条　违反本条例规定，施工单位有下列情形之一的，由县级以上住房城乡建设部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）违反本条例规定，未在施工工地设置硬质围挡并负责维护，或者未在施工工地出入口、主要通道、加工区等采取硬化处理措施，或者未对施工工地内堆存的建筑土方、工程渣土、建筑垃圾采取密闭式防尘网遮盖，或者未在施工工地建筑结构脚手架外侧设置有效抑尘密闭式防尘网的；
（二）违反本条例规定，未在施工工地公示扬尘污染防治措施、负责人、扬尘监督管理主管部门等信息，或者未在施工工地出口设置车辆冲洗设施，或者在施工工地通道以及出入口周边的道路存放建筑垃圾，或者未采取封闭方式及时清运建筑垃圾的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_97badc8bd6e7_66 := inBand 1000000 10000000
theorem rule_97badc8bd6e7_66 (fen : Nat) :
    check_97badc8bd6e7_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_97badc8bd6e7_66 999999, check_97badc8bd6e7_66 1000000, check_97badc8bd6e7_66 10000000, check_97badc8bd6e7_66 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文
第六十八条　违反本条例规定，重点区域内的煤炭经营者未将煤炭集中存放到经营性煤炭堆场的，由县级以上煤炭管理部门责令改正，对单位并处一万元以上三万元以下的罚款，对个人并处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_97badc8bd6e7_68 := inBand 1000000 3000000
theorem rule_97badc8bd6e7_68 (fen : Nat) :
    check_97badc8bd6e7_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_97badc8bd6e7_68 999999, check_97badc8bd6e7_68 1000000, check_97badc8bd6e7_68 3000000, check_97badc8bd6e7_68 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第七条　用人单位招用人员，不得有下列行为：
（一）未实行男女同工同酬；
（二）除国家规定不适合女性的工种或者岗位外，以性别为由拒绝录用女性或者提高对女性的录用标准；
（三）在劳动合同或者聘用合同中与女职工约定限制其结婚、生育等合法权益的内容；
（四）因女职工结婚、怀孕、生育、哺乳等情形降低工资、福利待遇，限制聘任、晋职、晋级、评定专业技术职务，单方解除劳动合同、聘用合同；
（五）歧视女职工的其他行为。
禁止行为 · 「用人单位招用人员，不得有下列行为：」
-/
def check_5fdd8cd342ff_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5fdd8cd342ff_7 (x1 x2 x3 x4 x5 : Bool) :
    check_5fdd8cd342ff_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5fdd8cd342ff_7, and_assoc]
example : (check_5fdd8cd342ff_7 false false false false false, check_5fdd8cd342ff_7 false false false false true, check_5fdd8cd342ff_7 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第二十二条　用人单位违反本条例规定，侵害女职工劳动保护权益的，工会组织应当提出意见书，要求其改正，用人单位应当及时改正；拒不改正的，县级以上地方总工会、妇女组织应当向有管辖权的人力资源和社会保障、卫生健康等主管部门提出建议书，有关主管部门应当按照各自权限依法处理，并在处理完毕之日起七日内书面反馈。
日数余量 · 「七日内」
-/
def check_5fdd8cd342ff_22 := remaining .day 7
theorem rule_5fdd8cd342ff_22 (used : Nat) :
    (∃ r : Int, check_5fdd8cd342ff_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5fdd8cd342ff_22 .day 6, check_5fdd8cd342ff_22 .day 7, check_5fdd8cd342ff_22 .day 8, check_5fdd8cd342ff_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第二十六条　用人单位违反本条例第十条第三项、第十一条、第十四条第二项规定的，县级以上人民政府人力资源和社会保障部门责令限期改正，按照受侵害女职工每人一千元以上五千元以下的标准，处以罚款。
用人单位违反本条例第六条第一款、第九条第一项规定的，县级以上人民政府卫生健康部门责令限期改正，按照受侵害女职工每人一千元以上五千元以下的标准，处以罚款。
用人单位违反本条例第十条第一项、第十四条第一项规定的，县级以上人民政府卫生健康部门责令限期改正，处以五万元以上三十万元以下的罚款；情节严重的，责令停止有关作业，或者提请有关人民政府按照国务院规定的权限责令关闭。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_5fdd8cd342ff_26 := inBand 5000000 30000000
theorem rule_5fdd8cd342ff_26 (fen : Nat) :
    check_5fdd8cd342ff_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_5fdd8cd342ff_26 4999999, check_5fdd8cd342ff_26 5000000, check_5fdd8cd342ff_26 30000000, check_5fdd8cd342ff_26 30000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第二十七条　用人单位违反本条例其他规定，县级以上人民政府人力资源和社会保障部门应当责令改正；拒不改正的，处以一千元以上五千元以下罚款。《中华人民共和国劳动法》《女职工劳动保护特别规定》等法律、法规另有规定的，从其规定。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5fdd8cd342ff_27 := inBand 100000 500000
theorem rule_5fdd8cd342ff_27 (fen : Nat) :
    check_5fdd8cd342ff_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5fdd8cd342ff_27 99999, check_5fdd8cd342ff_27 100000, check_5fdd8cd342ff_27 500000, check_5fdd8cd342ff_27 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第三十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_5fdd8cd342ff_30 := reached 20220101
theorem rule_5fdd8cd342ff_30 (d : Nat) (h : check_5fdd8cd342ff_30 d) (later : Nat) (le : d ≤ later) :
    check_5fdd8cd342ff_30 later := reached_later h le
example : ¬ check_5fdd8cd342ff_30 20211231 ∧ check_5fdd8cd342ff_30 20220101 := by
  unfold check_5fdd8cd342ff_30 reached
  decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第十七条　宗教教职人员有下列情形之一的，宗教团体应当到备案的宗教事务部门办理宗教教职人员资格注销手续，并以适当方式公告：
（一）被宗教事务部门依法建议宗教团体取消宗教教职人员资格的；
（二）被宗教团体依照本宗教的有关规定取消宗教教职人员资格的；
（三）因自愿放弃、死亡或者其他原因丧失宗教教职人员资格的。
任一情形 · 「宗教教职人员有下列情形之一的，宗教团体应当到备案的宗教事务部门办理宗教教职人员资格注销手续，并以适当方式公告：」
-/
def check_38e54e2cbd06_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_38e54e2cbd06_17 (x1 x2 x3 : Bool) :
    check_38e54e2cbd06_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_38e54e2cbd06_17, and_assoc]
example : (check_38e54e2cbd06_17 false false false, check_38e54e2cbd06_17 false false true, check_38e54e2cbd06_17 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第十八条　宗教教职人员担任或者离任宗教活动场所主要教职，应当在本宗教的宗教团体同意后十日内，由宗教活动场所报县级以上宗教事务部门备案。
日数余量 · 「十日内」
-/
def check_38e54e2cbd06_18 := remaining .day 10
theorem rule_38e54e2cbd06_18 (used : Nat) :
    (∃ r : Int, check_38e54e2cbd06_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_38e54e2cbd06_18 .day 9, check_38e54e2cbd06_18 .day 10, check_38e54e2cbd06_18 .day 11, check_38e54e2cbd06_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第四十五条　违反本条例规定，有下列情形之一的，由宗教事务部门予以警告，责令改正或者停止活动；拒不改正或者拒不停止活动的，可以处一千元以上五千元以下罚款；有违法所得、非法财物的，予以没收：
（一）违反规定设置宗教设施的；
（二）在殿堂内设置开放式燃香点的；
（三）宗教团体、宗教院校、宗教活动场所以外的组织和个人以宗教名义组织开展放生活动的；
（四）组织开展放生活动干扰当地居民正常生产、生活，或者利用放生活动开展商业性经营的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_38e54e2cbd06_45 := inBand 100000 500000
theorem rule_38e54e2cbd06_45 (fen : Nat) :
    check_38e54e2cbd06_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_38e54e2cbd06_45 99999, check_38e54e2cbd06_45 100000, check_38e54e2cbd06_45 500000, check_38e54e2cbd06_45 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第十六条　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办公厅（室）将专项工作报告送交有关专门委员会或者常务委员会有关工作部门征求意见。
有关专门委员会或者常务委员会有关工作部门收到人民政府、监察委员会、人民法院或者人民检察院专项工作报告的征求意见稿后，应当于五日内提出修改意见并反馈。
人民政府、监察委员会、人民法院或者人民检察院对报告修改后，在常务委员会举行会议的十日前送交常务委员会。
常务委员会办公厅（室）应当在常务委员会举行会议的七日前，将专项工作报告发给常务委员会组成人员。
日数余量 · 「五日内」
-/
def check_4c1bc09cc0a7_16 := remaining .day 5
theorem rule_4c1bc09cc0a7_16 (used : Nat) :
    (∃ r : Int, check_4c1bc09cc0a7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4c1bc09cc0a7_16 .day 4, check_4c1bc09cc0a7_16 .day 5, check_4c1bc09cc0a7_16 .day 6, check_4c1bc09cc0a7_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第十九条　常务委员会会议结束后，常务委员会办公厅（室）应当在十日内将常务委员会组成人员的审议意见和有关专题调查研究报告交由人民政府、监察委员会、人民法院或者人民检察院研究处理。除另有规定外，人民政府、监察委员会、人民法院或者人民检察院应当在收到审议意见后三个月内，将研究处理情况送交有关专门委员会或者常务委员会有关工作部门征求意见后，向常务委员会提出书面报告。
日数余量 · 「十日内」
-/
def check_4c1bc09cc0a7_19 := remaining .day 10
theorem rule_4c1bc09cc0a7_19 (used : Nat) :
    (∃ r : Int, check_4c1bc09cc0a7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c1bc09cc0a7_19 .day 9, check_4c1bc09cc0a7_19 .day 10, check_4c1bc09cc0a7_19 .day 11, check_4c1bc09cc0a7_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第三十九条　常务委员会组成人员对本章规定的有关报告的审议意见，应当由常务委员会办公厅（室）在常务委员会会议结束后十日内，交由本级人民政府研究处理。除另有规定外，人民政府应当在三个月内将研究处理情况由其办公厅（室）送交有关专门委员会或者常务委员会有关工作部门征求意见后，向常务委员会提出书面报告。常务委员会认为必要时，可以对有关报告作出决议；本级人民政府应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。必要时，常务委员会可以组织开展跟踪监督。
常务委员会听取的本章规定的有关报告及审议意见，人民政府关于审议意见研究处理情况或者执行决议情况的报告，在常务委员会会议结束后向本级人民代表大会代表通报并向社会公布。
日数余量 · 「十日内」
-/
def check_4c1bc09cc0a7_39 := remaining .day 10
theorem rule_4c1bc09cc0a7_39 (used : Nat) :
    (∃ r : Int, check_4c1bc09cc0a7_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c1bc09cc0a7_39 .day 9, check_4c1bc09cc0a7_39 .day 10, check_4c1bc09cc0a7_39 .day 11, check_4c1bc09cc0a7_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第四十八条　常务委员会组成人员对执法检查报告的审议意见及执法检查报告，应当由常务委员会办公厅（室）在常务委员会会议结束后十日内，交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。除另有规定外，人民政府、监察委员会、人民法院或者人民检察院应当在三个月内将研究处理情况由其办公厅（室）送交有关专门委员会或者常务委员会有关工作部门征求意见后，向常务委员会提出书面报告。常务委员会认为必要时，可以对执法检查报告作出决议；本级人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
主任会议可以决定将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。必要时，常务委员会可以组织跟踪检查，也可以委托有关专门委员会或者常务委员会有关工作部门组织跟踪检查。
常务委员会的执法检查报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对其研究处理情况或者执行决议情况的报告，在常务委员会会议结束后向本级人民代表大会代表通报并向社会公布。
日数余量 · 「十日内」
-/
def check_4c1bc09cc0a7_48 := remaining .day 10
theorem rule_4c1bc09cc0a7_48 (used : Nat) :
    (∃ r : Int, check_4c1bc09cc0a7_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c1bc09cc0a7_48 .day 9, check_4c1bc09cc0a7_48 .day 10, check_4c1bc09cc0a7_48 .day 11, check_4c1bc09cc0a7_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文
第二十九条　禁止任何单位或者个人的下列行为：
（一）非医学需要，鉴定胎儿性别或者因胎儿是女性人工终止妊娠；
（二）溺杀、遗弃、残害女婴；
（三）虐待生育女婴的妇女和不育的妇女；
（四）用迷信、暴力等手段残害妇女；
（五）虐待和遗弃病、残妇女与老年妇女；
（六）禁止以介绍婚姻等为名买卖妇女；
（七）其他侵害妇女生命健康权的行为。
禁止行为 · 「禁止任何单位或者个人的下列行为：」
-/
def check_2e9ac0e0265f_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e9ac0e0265f_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e9ac0e0265f_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e9ac0e0265f_29, and_assoc]
example : (check_2e9ac0e0265f_29 false false false false false false false, check_2e9ac0e0265f_29 false false false false false false true, check_2e9ac0e0265f_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文
第三十条　各级气象主管机构及气象台站的工作人员有下列行为之一的，依法给予行政处分：
（一）玩忽职守，出现重大漏报、错报公众气象预报、灾害性天气警报的；
（二）丢失或者毁坏原始气象探测资料、伪造气象资料、违反国家规定提供气象资料的；
（三）其他应当给予行政处分的行为。
任一情形 · 「各级气象主管机构及气象台站的工作人员有下列行为之一的，依法给予行政处分：」
-/
def check_7e0b5c96dda3_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7e0b5c96dda3_30 (x1 x2 x3 : Bool) :
    check_7e0b5c96dda3_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7e0b5c96dda3_30, and_assoc]
example : (check_7e0b5c96dda3_30 false false false, check_7e0b5c96dda3_30 false false true, check_7e0b5c96dda3_30 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第三十九条　取用水单位和个人不得有下列行为：
（一）损毁和擅自改动计量设施、计量自动监测设备，损坏计量设施铅封；
（二）直接排放间接冷却水；
（三）窃取水资源；
（四）擅自改变水资源用途；
（五）未及时修复用水设施，造成水漏失；
（六）未及时关闭用水阀门，造成水流失。
禁止行为 · 「取用水单位和个人不得有下列行为：」
-/
def check_abb45b412ec9_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_abb45b412ec9_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_abb45b412ec9_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_abb45b412ec9_39, and_assoc]
example : (check_abb45b412ec9_39 false false false false false false, check_abb45b412ec9_39 false false false false false true, check_abb45b412ec9_39 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十二条　违反本条例规定，在饮用水水源保护区内设置排污口的，由县级以上地方人民政府责令限期拆除，处二十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整顿。
未经水行政主管部门或者流域管理机构审查同意，擅自在江河、湖泊新建、改建或者扩大排污口的，由县级以上水行政主管部门或者流域管理机构依据职权，责令停止违法行为，限期恢复原状，处五万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处二十万元以上五十万元以下的罚款。私设暗管或者有其他严重情节的，由县级以上人民政府责令停产整顿。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_abb45b412ec9_42 := inBand 50000000 100000000
theorem rule_abb45b412ec9_42 (fen : Nat) :
    check_abb45b412ec9_42 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_abb45b412ec9_42 49999999, check_abb45b412ec9_42 50000000, check_abb45b412ec9_42 100000000, check_abb45b412ec9_42 100000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十三条　违反本条例规定，对未取得取水许可证擅自凿井取水的单位和个人，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，并处二万元以上五万元以下的罚款；为未取得取水许可证的单位和个人开凿取水井的施工单位，由县级以上水行政主管部门责令停止违法行为，没收违法所得，并处二千元罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_abb45b412ec9_43 := inBand 2000000 5000000
theorem rule_abb45b412ec9_43 (fen : Nat) :
    check_abb45b412ec9_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_abb45b412ec9_43 1999999, check_abb45b412ec9_43 2000000, check_abb45b412ec9_43 5000000, check_abb45b412ec9_43 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十四条　违反本条例规定，未经批准在地下水限制开采区新增取水的，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，并处三万元以上十万元以下的罚款；情节严重的，吊销其取水许可证。
违反本条例规定，在地下水禁止开采区取用地下水或者原有取水设施未按照水行政主管部门要求关停的，由县级以上水行政主管部门责令停止违法行为，限期拆除取水设施，并处五万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_abb45b412ec9_44 := inBand 3000000 10000000
theorem rule_abb45b412ec9_44 (fen : Nat) :
    check_abb45b412ec9_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_abb45b412ec9_44 2999999, check_abb45b412ec9_44 3000000, check_abb45b412ec9_44 10000000, check_abb45b412ec9_44 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上水行政主管部门责令停止违法行为，没收非法所得，并处五万元以上十万元以下的罚款：
（一）未取得河道采砂许可证采砂的；
（二）在禁采区、禁采期内采砂的；
（三）未按照河道采砂许可证规定的范围和作业方式采砂的。
违反前款第（二）项、第（三）项规定，情节严重的，吊销河道采砂许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_abb45b412ec9_45 := inBand 5000000 10000000
theorem rule_abb45b412ec9_45 (fen : Nat) :
    check_abb45b412ec9_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_abb45b412ec9_45 4999999, check_abb45b412ec9_45 5000000, check_abb45b412ec9_45 10000000, check_abb45b412ec9_45 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十七条　违反本条例规定，取用水单位有下列行为之一的，由县级以上水行政主管部门责令限期改正，并予以处罚：
（一）损毁和擅自改动计量自动监测设备的，处二万元以上五万元以下的罚款；
（二）直接排放间接冷却水的，处以直接排放总量水费的二倍罚款；
（三）窃取水资源的，补交水资源费，并处二万元以上十万元以下的罚款；
（四）擅自改变水资源用途的，处以售出总量或者改变用途后的用水总量水费的二倍罚款；
（五）未及时修复用水设施造成水漏失或者未及时关闭用水阀门造成水流失的，处一千元以上五千元以下的罚款。
任一情形 · 「违反本条例规定，取用水单位有下列行为之一的，由县级以上水行政主管部门责令限期改正，并予以处罚：」
-/
def check_abb45b412ec9_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_abb45b412ec9_47 (x1 x2 x3 x4 x5 : Bool) :
    check_abb45b412ec9_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_abb45b412ec9_47, and_assoc]
example : (check_abb45b412ec9_47 false false false false false, check_abb45b412ec9_47 false false false false true, check_abb45b412ec9_47 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十八条　水行政主管部门或者其他有关部门及其工作人员，有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分：
（一）不执行水资源规划的；
（二）违法核发许可证、签署审查意见的；
（三）不按照规定收取水资源费或者截留、挪用水资源费的；
（四）违反规定擅自供水的；
（五）不履行监督检查职责或者发现违法行为不予查处，造成严重后果的；
（六）利用职务上的便利收受财物或者其他好处的；
（七）有其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「水行政主管部门或者其他有关部门及其工作人员，有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_abb45b412ec9_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_abb45b412ec9_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_abb45b412ec9_48 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_abb45b412ec9_48, and_assoc]
example : (check_abb45b412ec9_48 false false false false false false false, check_abb45b412ec9_48 false false false false false false true, check_abb45b412ec9_48 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文
第二十五条　县级以上种子管理部门及其工作人员不得有下列行为：
（一）包庇、纵容生产销售假、劣种子；
（二）参与和从事种子生产经营活动；
（三）强迫种子使用者违背自身意愿购买、使用种子。
禁止行为 · 「县级以上种子管理部门及其工作人员不得有下列行为：」
-/
def check_9c206fe880b5_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9c206fe880b5_25 (x1 x2 x3 : Bool) :
    check_9c206fe880b5_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9c206fe880b5_25, and_assoc]
example : (check_9c206fe880b5_25 false false false, check_9c206fe880b5_25 false false true, check_9c206fe880b5_25 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文
第三十三条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_9c206fe880b5_33 := reached 20190201
theorem rule_9c206fe880b5_33 (d : Nat) (h : check_9c206fe880b5_33 d) (later : Nat) (le : d ≤ later) :
    check_9c206fe880b5_33 later := reached_later h le
example : ¬ check_9c206fe880b5_33 20190131 ∧ check_9c206fe880b5_33 20190201 := by
  unfold check_9c206fe880b5_33 reached
  decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第十三条　申请实验动物使用许可证的单位和个人应当具备下列条件：
（一）使用的实验动物及其相关产品应当来自有实验动物生产许可证的单位，质量符合国家标准；
（二）实验动物饲料、垫料、笼器具、饮用水等符合国家标准和有关规定；
（三）有符合国家标准的动物实验环境设施；
（四）从事感染性、化学染毒、放射性实验及基因修饰研究、饲育、应用的，应当经有关主管部门的认可；
（五）有健全的管理制度和标准的操作规程。
全部条件 · 「申请实验动物使用许可证的单位和个人应当具备下列条件：」
-/
def check_ba49bb382bdf_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ba49bb382bdf_13 (x1 x2 x3 x4 x5 : Bool) :
    check_ba49bb382bdf_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ba49bb382bdf_13, and_assoc]
example : (check_ba49bb382bdf_13 true true true true true, check_ba49bb382bdf_13 true true true true false, check_ba49bb382bdf_13 false true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第三十一条　违反本条例的规定，未取得实验动物许可证，擅自从事实验动物生产、使用等活动的，由省或者市级科学技术行政部门责令其停止违法活动；有违法所得的，没收违法所得，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ba49bb382bdf_31 := inBand 500000 3000000
theorem rule_ba49bb382bdf_31 (fen : Nat) :
    check_ba49bb382bdf_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ba49bb382bdf_31 499999, check_ba49bb382bdf_31 500000, check_ba49bb382bdf_31 3000000, check_ba49bb382bdf_31 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第三十二条　  从事实验动物工作的单位和个人有下列情形之一的，由省或者市级科学技术行政部门责令限期改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，并处暂扣实验动物生产或者使用许可证：
（一）从事实验动物工作未采取防护措施的；
（二）不同来源、品种、品系和不同实验目的的实验动物不分开饲养或者实验动物生产、使用活动在同一区域的；
（三）未使用具备有效合格证书的品种、品系的实验动物和标准的繁育方法的；
（四）未根据遗传学、寄生虫学、微生物学、营养学和生产环境设施方面的标准定期对实验动物进行质量检测或者委托检测的；
（五）操作过程和检测数据的记录不完整、不准确的；
（六）供应、出售实验动物及其相关产品时，不提供实验动物生产许可证和质量合格证的；
（七）不同品种、品系、性别和等级的实验动物，在同一笼器具内混合装运的；
（八）实验动物的环境设施不符合国家标准或者饲料、笼器具、垫料、饮水不合格的；
（九）在同一间实验室同时进行不同品种、等级或者互有干扰的动物实验的；
（十）在动物实验过程中虐待实验动物，未采取尽量减轻痛苦的方式处置不再使用的动物活体的；
（十一）买卖实验动物尸体及其附属物的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ba49bb382bdf_32 := inBand 200000 2000000
theorem rule_ba49bb382bdf_32 (fen : Nat) :
    check_ba49bb382bdf_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ba49bb382bdf_32 199999, check_ba49bb382bdf_32 200000, check_ba49bb382bdf_32 2000000, check_ba49bb382bdf_32 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文
第四十八条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_fce799a30c2e_48 := reached 20240701
theorem rule_fce799a30c2e_48 (d : Nat) (h : check_fce799a30c2e_48 d) (later : Nat) (le : d ≤ later) :
    check_fce799a30c2e_48 later := reached_later h le
example : ¬ check_fce799a30c2e_48 20240630 ∧ check_fce799a30c2e_48 20240701 := by
  unfold check_fce799a30c2e_48 reached
  decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文
第十六条　企业、事业单位、社会组织违反劳动法律、法规规定，有下列侵犯职工劳动权益情形之一，工会有权向企业、事业单位、社会组织发出劳动法律监督意见书，要求限期改正；企业、事业单位、社会组织在收到劳动法律监督意见书后应当予以研究处理，并于三十个工作日内书面答复工会；企业、事业单位、社会组织拒不改正的，地方各级总工会可以向当地人民政府有关部门发出劳动法律监督建议书：
（一）克扣、拖欠职工工资或者低于当地最低工资标准支付职工工资的；
（二）不提供劳动安全卫生条件的；
（三）随意延长劳动时间的；
（四）不依法为职工缴纳社会保险费的；
（五）侵犯女职工或者未成年工特殊权益的；
（六）不依法签订劳动合同、违法解除劳动合同、违反集体合同的；
（七）解除或者终止劳动合同时不依法支付经济补偿的；
（八）其他严重侵犯职工劳动权益的情形。
工作日数余量 · 「三十个工作日内」
-/
def check_d15cef4cd80c_16 := remaining .workday 30
theorem rule_d15cef4cd80c_16 (used : Nat) :
    (∃ r : Int, check_d15cef4cd80c_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_d15cef4cd80c_16 .workday 29, check_d15cef4cd80c_16 .workday 30, check_d15cef4cd80c_16 .workday 31, check_d15cef4cd80c_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文
第三十五条　违反本条例规定，用人单位有下列情形之一，由县级以上人民政府或者有关部门、单位责令改正，依法处理：
（一）无正当理由拒绝建立工会组织的；
（二）妨碍或者阻挠女职工委员会、女职工委员依法维护女职工合法权益的；
（三）妨碍或者阻挠工会帮助、指导职工依法签订劳动合同的；
（四）妨碍或者阻挠工会依法签订集体合同或者专项集体合同的；
（五）拒绝为工会办公、依法开展活动提供必要物质条件或者在工会办公、依法开展活动的物质条件需要改善时拒绝提供支持的；
（六）法律、法规规定的其他妨碍或者阻挠工会履行职责的情形。
任一情形 · 「违反本条例规定，用人单位有下列情形之一，由县级以上人民政府或者有关部门、单位责令改正，依法处理：」
-/
def check_d15cef4cd80c_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d15cef4cd80c_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d15cef4cd80c_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d15cef4cd80c_35, and_assoc]
example : (check_d15cef4cd80c_35 false false false false false false, check_d15cef4cd80c_35 false false false false false true, check_d15cef4cd80c_35 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第十四条　禁止下列违法分包行为：
（一）承包人将其承包的工程分包给个人；
（二）承包人将工程分包给不具备相应资质条件的单位；
（三）总承包合同中未有约定，又未经建设单位认可，承包人将其承包的部分工程交由其他单位完成；
（四）施工承包人将工程主体结构的施工分包给其他单位；
（五）分包单位将其承包的工程再分包；
（六）专业作业承包人将其承包的劳务作业再分包；
（七）法律、行政法规规定的其他行为。
禁止行为 · 「禁止下列违法分包行为：」
-/
def check_ad3088d52116_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ad3088d52116_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ad3088d52116_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ad3088d52116_14, and_assoc]
example : (check_ad3088d52116_14 false false false false false false false, check_ad3088d52116_14 false false false false false false true, check_ad3088d52116_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第十五条　监理单位不得有下列行为：
（一）将其承揽的全部或者部分监理业务转让给其他单位或者个人；
（二）未为派驻的总监理工程师、专业监理工程师、监理员实际发放工资且未缴纳社会保险，又不能进行合理解释并提供相应证明；
（三）派驻的总监理工程师、专业监理工程师、监理员未履行监理责任，又不能进行合理解释并提供相应证明；
（四）法律、行政法规规定的其他行为。
禁止行为 · 「监理单位不得有下列行为：」
-/
def check_ad3088d52116_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad3088d52116_15 (x1 x2 x3 x4 : Bool) :
    check_ad3088d52116_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad3088d52116_15, and_assoc]
example : (check_ad3088d52116_15 false false false false, check_ad3088d52116_15 false false false true, check_ad3088d52116_15 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第二十九条　评标委员会成员不得有下列行为：
（一）私下接触投标人；
（二）收受投标人给予的财物或者其他好处；
（三）向招标人征询确定中标人的意向；
（四）接受任何单位或者个人明示或者暗示提出的倾向或者排斥特定投标人的要求；
（五）其他不客观、不公正履行职务的行为。
禁止行为 · 「评标委员会成员不得有下列行为：」
-/
def check_ad3088d52116_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ad3088d52116_29 (x1 x2 x3 x4 x5 : Bool) :
    check_ad3088d52116_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ad3088d52116_29, and_assoc]
example : (check_ad3088d52116_29 false false false false false, check_ad3088d52116_29 false false false false true, check_ad3088d52116_29 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第三十四条　建设单位应当按照合同约定支付工程款，不得拖欠工程款。
全部使用国有资金投资或者以国有资金投资为主工程进度款的支付，应当不低于已完成工程价款的百分之八十。
建设单位应当根据确认的竣工结算报告，按照有关规定，在收到施工单位申请后十五日内向施工单位支付工程竣工结算款，到期没有支付的应当承担相应的法律责任。双方达成延期支付协议的，从其约定。
建设单位应当向施工单位提供工程款支付担保。
日数余量 · 「十五日内」
-/
def check_ad3088d52116_34 := remaining .day 15
theorem rule_ad3088d52116_34 (used : Nat) :
    (∃ r : Int, check_ad3088d52116_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ad3088d52116_34 .day 14, check_ad3088d52116_34 .day 15, check_ad3088d52116_34 .day 16, check_ad3088d52116_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第三十六条　审计机关、财政部门按照各自职责和有关规定对依法应当进行审计和财政投资评审的项目进行监督管理，不得超范围、超额度进行审计、评审。审计机关、财政部门应当资源共享、数据互通，优化工作流程。
财政部门对财政投资的评审不影响建设单位与施工单位的合同履行。建设单位不得以审计机关、财政部门未完成审计、评审为由延期工程结算、拖欠工程款，法律、行政法规另有规定或者合同另有约定的除外。审计机关、财政部门进行审计、评审应当遵守国家工程造价有关规定。
财政部门收到建设单位报送的评审项目资料后，应当在五个工作日内对补正材料一次性告知，逾期不告知的，自收到申请材料之日起即为受理。财政部门收到完整齐备的评审项目资料后，应当在规定的时限内完成评审工作。其中，工程结算评审工作应当在十五至四十个工作日内完成，特大型项目以及特殊项目，可根据实际适当延长评审时限，最长不超过三十日。
财政部门委托其所属财政投资评审机构或者经财政部门认可的中介服务机构进行评审的，不得以核减金额作为支付费用的依据。承担评审业务的机构，不得以任何形式再委托给其他机构。
工作日数余量 · 「五个工作日内」
-/
def check_ad3088d52116_36 := remaining .workday 5
theorem rule_ad3088d52116_36 (used : Nat) :
    (∃ r : Int, check_ad3088d52116_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ad3088d52116_36 .workday 4, check_ad3088d52116_36 .workday 5, check_ad3088d52116_36 .workday 6, check_ad3088d52116_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第五十二条　违反本条例规定，县级以上人民政府住房和城乡建设行政主管部门及其他有关部门工作人员有下列行为之一的，依法给予处分：
（一）在监督检查工作中索取、接受财物或者谋取其他利益的；
（二）泄露建筑市场主体相关商业秘密或者技术秘密的；
（三）利用职权指定勘察、设计、招标代理、施工、监理、造价咨询等单位的；
（四）利用职权指定工程材料或者设备的；
（五）拖延财政评审和财政资金拨付，导致拖欠农民工工资的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，县级以上人民政府住房和城乡建设行政主管部门及其他有关部门工作人员有下列行为之一的，依法给予处分：」
-/
def check_ad3088d52116_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ad3088d52116_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ad3088d52116_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ad3088d52116_52, and_assoc]
example : (check_ad3088d52116_52 false false false false false false, check_ad3088d52116_52 false false false false false true, check_ad3088d52116_52 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第五十三条　违反本条例规定，施工、监理单位在施工现场未按照有关规定配备与工程规模和复杂程度相适应的管理人员的，由工程所在地市、县级人民政府住房和城乡建设行政主管部门责令改正，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_ad3088d52116_53 := inBand 3000000 5000000
theorem rule_ad3088d52116_53 (fen : Nat) :
    check_ad3088d52116_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_ad3088d52116_53 2999999, check_ad3088d52116_53 3000000, check_ad3088d52116_53 5000000, check_ad3088d52116_53 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第五十四条　违反本条例规定，施工、监理单位擅自更换施工现场的施工、监理管理人员，或者更换的施工、监理管理人员不具备同等或者以上资格，或者更换人数超过三分之一的，由工程所在地市、县级人民政府住房和城乡建设行政主管部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ad3088d52116_54 := inBand 1000000 3000000
theorem rule_ad3088d52116_54 (fen : Nat) :
    check_ad3088d52116_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ad3088d52116_54 999999, check_ad3088d52116_54 1000000, check_ad3088d52116_54 3000000, check_ad3088d52116_54 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第八条　  申请勘察、设计资质证书，应当具备下列条件：
（一）有设立勘察、设计单位的申请文件；
（二）具有法人资格的营业执照；
（三）有符合规定的资产；
（四）有与其从事的勘察、设计活动相适应的专业技术人员和执业资格注册人员；
（五）有符合规定的固定工作场所和技术装备；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请勘察、设计资质证书，应当具备下列条件：」
-/
def check_c2c080fa5a85_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c2c080fa5a85_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c2c080fa5a85_8 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c2c080fa5a85_8, and_assoc]
example : (check_c2c080fa5a85_8 true true true true true true, check_c2c080fa5a85_8 true true true true true false, check_c2c080fa5a85_8 false true true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第二十条　  勘察、设计前，发包和承包双方应当签订勘察、设计合同，并使用国家和省制订的规范合同文本。
勘察、设计合同签订后15日内，建设单位应当将合同报送建设项目所在地建设行政主管部门登记备案。
日数余量 · 「15日内」
-/
def check_c2c080fa5a85_20 := remaining .day 15
theorem rule_c2c080fa5a85_20 (used : Nat) :
    (∃ r : Int, check_c2c080fa5a85_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c2c080fa5a85_20 .day 14, check_c2c080fa5a85_20 .day 15, check_c2c080fa5a85_20 .day 16, check_c2c080fa5a85_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第三十六条　建设行政主管部门或者有关部门有下列行为之一的，由其上级行政机关责令改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）为不具备法定条件的申请单位办理审查、批准手续的；
（二）对符合法定条件的申请不予受理，或者未在法定期限内审查完毕或者作出决定的；
（三）施工图设计文件未经审查或者审查不合格发放施工许可证的；
（四）未按照国家工程建设标准和规范对勘察、设计实行质量监督，未及时处理有关勘察、设计质量投诉，或者未依法履行其他监督管理职责的；
（五）不按照规定建立勘察、设计和施工图审查单位信用档案的；
（六）分割、垄断、封闭勘察、设计市场或者指定勘察、设计单位的；
（七）其他违反法律、法规、规章的行为。
任一情形 · 「建设行政主管部门或者有关部门有下列行为之一的，由其上级行政机关责令改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_c2c080fa5a85_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c2c080fa5a85_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c2c080fa5a85_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c2c080fa5a85_36, and_assoc]
example : (check_c2c080fa5a85_36 false false false false false false false, check_c2c080fa5a85_36 false false false false false false true, check_c2c080fa5a85_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第三十七条　  勘察、设计和施工图审查单位违反本条例规定，有下列行为之一的，由县以上建设行政主管部门责令停止违法行为，限期改正，没收违法所得，并按照以下规定给予处罚：
（一）转让、出借资质证书或者出图专用章的，处以一万元罚款；涂改、伪造资质证书或者出图专用章的，处以三万元以上五万元以下罚款；情节严重的，由发证机关吊销资质证书；
（二）未按规定的内容和标准进行施工图审查或者施工图违反强制性标准未指出的，处以五万元以上十万元以下罚款。
任一情形 · 「勘察、设计和施工图审查单位违反本条例规定，有下列行为之一的，由县以上建设行政主管部门责令停止违法行为，限期改正，没收违法所得，并按照以下规定给予处罚：」
-/
def check_c2c080fa5a85_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c2c080fa5a85_37 (x1 x2 : Bool) :
    check_c2c080fa5a85_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c2c080fa5a85_37]
example : (check_c2c080fa5a85_37 false false, check_c2c080fa5a85_37 false true, check_c2c080fa5a85_37 true false) =
    (false, true, true) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第十条　工程质量监督机构应当自接到建设单位报送的建设工程质量监督注册合格文件之日起一个工作日内办结建设工程质量监督注册手续。
未履行建设工程质量监督注册手续的，建设行政主管部门不予发放施工许可证，有关部门不得发放开工报告。
工作日数余量 · 「自接到建设单位报送的建设工程质量监督注册合格文件之日起一个工作日内」
-/
def check_751d72f078e2_10 := remaining .workday 1
theorem rule_751d72f078e2_10 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_751d72f078e2_10 .workday 0, check_751d72f078e2_10 .workday 1, check_751d72f078e2_10 .workday 2, check_751d72f078e2_10 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第十九条　监理单位应当在分部工程、单位建设工程完工后五个工作日内出具真实、完整的建设工程质量评估报告和其他监理文件。
对进入施工现场的建筑材料、建筑构配件和设备，未经监理人员签字同意的，不得使用。
监理单位对违反建设工程建设技术标准、质量标准的行为以及发现建设工程质量事故隐患，应当立即通知责任单位采取措施予以处理，并同时通报建设单位。
责任单位对建设工程质量事故隐患拒不处理的，监理单位应当报告工程质量监督机构。
工作日数余量 · 「五个工作日内」
-/
def check_751d72f078e2_19 := remaining .workday 5
theorem rule_751d72f078e2_19 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_751d72f078e2_19 .workday 4, check_751d72f078e2_19 .workday 5, check_751d72f078e2_19 .workday 6, check_751d72f078e2_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第二十五条　建设单位应当在接到施工单位所提交的建设工程竣工报告之日起十个工作日内组织有关单位进行建设工程竣工验收。
建设工程竣工验收开始前，建设单位应当书面报告工程质量监督机构。工程质量监督机构应当对建设工程竣工验收程序进行监督。
建设工程竣工验收未书面报告工程质量监督机构的，工程质量监督机构不予办理建设工程竣工验收备案手续。
工作日数余量 · 「十个工作日内」
-/
def check_751d72f078e2_25 := remaining .workday 10
theorem rule_751d72f078e2_25 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_751d72f078e2_25 .workday 9, check_751d72f078e2_25 .workday 10, check_751d72f078e2_25 .workday 11, check_751d72f078e2_25 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第二十六条　建设工程竣工验收合格后，建设单位应当自工程竣工验收合格之日起十五日内到建设工程所在地的工程质量监督机构办理备案手续。
建设单位申请办理备案手续时，应当同时提交下列文件：
（一）建设工程竣工验收报告；
（二）有关行政主管部门对专项建设工程的认可和准许使用文件；
（三）参与验收的业主代表签署的认可意见；
（四）监理单位出具的建设工程质量评估报告；
（五）建设工程质量保修书；
（六）设计单位和施工图审查单位出具的认可文件；
（七）法律、法规规定的其他文件。
住宅建设工程项目还应当提交《住宅质量保修书》、《住宅使用说明书》和《分户验收证明》。
建设单位提交的文件不符合本条第二款、第三款规定的，工程质量监督机构应当一次性告知；符合规定的，工程质量监督机构应当在五个工作日内向发放《建设工程竣工验收备案证书》。
日数余量 · 「自工程竣工验收合格之日起十五日内」
-/
def check_751d72f078e2_26 := remaining .day 15
theorem rule_751d72f078e2_26 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_751d72f078e2_26 .day 14, check_751d72f078e2_26 .day 15, check_751d72f078e2_26 .day 16, check_751d72f078e2_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第三十二条　工程质量监督机构应当自接到建设工程质量纠纷调解申请之日起三个工作日内出具是否受理通知。
工作日数余量 · 「自接到建设工程质量纠纷调解申请之日起三个工作日内」
-/
def check_751d72f078e2_32 := remaining .workday 3
theorem rule_751d72f078e2_32 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_751d72f078e2_32 .workday 2, check_751d72f078e2_32 .workday 3, check_751d72f078e2_32 .workday 4, check_751d72f078e2_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第三十五条　有关单位和个人就建设工程质量问题向工程质量监督机构投诉的，工程质量监督机构应当在三个工作日内作出是否受理的决定。
工作日数余量 · 「三个工作日内」
-/
def check_751d72f078e2_35 := remaining .workday 3
theorem rule_751d72f078e2_35 (used : Nat) :
    (∃ r : Int, check_751d72f078e2_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_751d72f078e2_35 .workday 2, check_751d72f078e2_35 .workday 3, check_751d72f078e2_35 .workday 4, check_751d72f078e2_35 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第四十条　建设单位违反本条例第二十四条规定的，由工程质量监督机构责令改正，并处以一万元以上三万元以下罚款；违反本条例第二十六条第一款规定的，由工程质量监督机构责令停止违法行为，限期改正。逾期未改正的，处以单位建设工程造价百分之五罚款，但最高不得超过五十万元。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_751d72f078e2_40 := inBand 1000000 3000000
theorem rule_751d72f078e2_40 (fen : Nat) :
    check_751d72f078e2_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_751d72f078e2_40 999999, check_751d72f078e2_40 1000000, check_751d72f078e2_40 3000000, check_751d72f078e2_40 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第四十一条　施工图审查单位未按规定进行施工图审查，或者出具虚假审查合格书的，由县级以上人民政府建设行政主管部门处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_751d72f078e2_41 := inBand 1000000 3000000
theorem rule_751d72f078e2_41 (fen : Nat) :
    check_751d72f078e2_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_751d72f078e2_41 999999, check_751d72f078e2_41 1000000, check_751d72f078e2_41 3000000, check_751d72f078e2_41 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第四十三条　建设行政主管部门及工程质量监督机构违反本条例，有下列行为之一的，由有关行政机关或者监察机关依法追究其主管人员和工作人员的行政责任：
（一）给未办理建设工程质量监督注册手续的建设工程发放施工许可证的；
（二）未按规定程序和条件办理建设工程质量监督注册手续的；
（三）未按规定程序和条件办理建设工程竣工验收备案手续的；
（四）未按规定程序和标准对建设工程实行质量监督的；
（五）未按规定程序和时限进行建设工程质量纠纷调解的；
（六）对有关建设工程质量举报投诉未及时处理的；
（七）其他以权谋私、滥用职权、徇私舞弊的。
任一情形 · 「建设行政主管部门及工程质量监督机构违反本条例，有下列行为之一的，由有关行政机关或者监察机关依法追究其主管人员和工作人员的行政责任：」
-/
def check_751d72f078e2_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_751d72f078e2_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_751d72f078e2_43 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_751d72f078e2_43, and_assoc]
example : (check_751d72f078e2_43 false false false false false false false, check_751d72f078e2_43 false false false false false false true, check_751d72f078e2_43 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第二十八条　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。
有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订志愿服务书面协议：
（一）有较大安全风险；
（二）连续一个月以上提供志愿服务；
（三）为大型活动提供志愿服务；
（四）组织志愿者在本行政区域以外开展志愿服务活动；
（五）开展涉外志愿服务活动。
任一情形 · 「有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订志愿服务书面协议：」
-/
def check_73d48fc7b4ed_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_73d48fc7b4ed_28 (x1 x2 x3 x4 x5 : Bool) :
    check_73d48fc7b4ed_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_73d48fc7b4ed_28, and_assoc]
example : (check_73d48fc7b4ed_28 false false false false false, check_73d48fc7b4ed_28 false false false false true, check_73d48fc7b4ed_28 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第五十五条　违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门依法查处：
（一）志愿服务组织、志愿者向志愿服务对象收取或者变相收取报酬；
（二）以志愿服务名义进行营利性活动；
（三）伪造、变造、出售或者使用伪造、变造、购买的志愿服务记录证明；
（四）私分、挪用或者侵占志愿服务资金、物资；
（五）法律、法规规定的其他情形。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门依法查处：」
-/
def check_73d48fc7b4ed_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_73d48fc7b4ed_55 (x1 x2 x3 x4 x5 : Bool) :
    check_73d48fc7b4ed_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_73d48fc7b4ed_55, and_assoc]
example : (check_73d48fc7b4ed_55 false false false false false, check_73d48fc7b4ed_55 false false false false true, check_73d48fc7b4ed_55 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第五十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_73d48fc7b4ed_59 := reached 20260501
theorem rule_73d48fc7b4ed_59 (d : Nat) (h : check_73d48fc7b4ed_59 d) (later : Nat) (le : d ≤ later) :
    check_73d48fc7b4ed_59 later := reached_later h le
example : ¬ check_73d48fc7b4ed_59 20260430 ∧ check_73d48fc7b4ed_59 20260501 := by
  unfold check_73d48fc7b4ed_59 reached
  decide

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_bd7007b3b854_38 := reached 20250501
theorem rule_bd7007b3b854_38 (d : Nat) (h : check_bd7007b3b854_38 d) (later : Nat) (le : d ≤ later) :
    check_bd7007b3b854_38 later := reached_later h le
example : ¬ check_bd7007b3b854_38 20250430 ∧ check_bd7007b3b854_38 20250501 := by
  unfold check_bd7007b3b854_38 reached
  decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文
第二十一条　任何单位和个人不得有下列行为：
（一）擅自印制政府非税收入票据；
（二）转借、串用、代开政府非税收入票据；
（三）伪造、变造、买卖、擅自销毁政府非税收入票据；
（四）伪造、使用伪造的财政收入票据监制章；
（五）违反政府非税收入票据管理的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_c6a58f4084db_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c6a58f4084db_21 (x1 x2 x3 x4 x5 : Bool) :
    check_c6a58f4084db_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c6a58f4084db_21, and_assoc]
example : (check_c6a58f4084db_21 false false false false false, check_c6a58f4084db_21 false false false false true, check_c6a58f4084db_21 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第九条　督学应当具备下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规、规章和方针政策，具有相应的专业知识和业务能力；
（三）坚持原则，敢于担当，依法办事，公道正派，廉洁自律；
（四）具有大学本科以上学历，从事教育管理、教学或者教育研究工作达到国家规定年限，工作实绩突出；
（五）具有较强的组织协调和表达能力；
（六）身体健康，能够胜任教育督导工作。
全部条件 · 「督学应当具备下列条件：」
-/
def check_48947e66ee34_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_48947e66ee34_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_48947e66ee34_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_48947e66ee34_9, and_assoc]
example : (check_48947e66ee34_9 true true true true true true, check_48947e66ee34_9 true true true true true false, check_48947e66ee34_9 false true true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第三十一条　县级以上教育督导机构应当在督导程序结束后30个工作日内向本级人民政府提交督导报告，并报上一级教育督导机构备案；督学应当在督导程序结束后10个工作日内向指派的教育督导机构提交报告。
工作日数余量 · 「30个工作日内」
-/
def check_48947e66ee34_31 := remaining .workday 30
theorem rule_48947e66ee34_31 (used : Nat) :
    (∃ r : Int, check_48947e66ee34_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_48947e66ee34_31 .workday 29, check_48947e66ee34_31 .workday 30, check_48947e66ee34_31 .workday 31, check_48947e66ee34_31 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第四十条　被督导的地方人民政府和相关职能部门及其相关责任人有下列情形之一的，应当进行问责：
（一）贯彻落实党和国家教育方针、政策和决策部署不力，对学校思想政治教育不重视，履行规划、建设、投入、人员编制、待遇保障、监督管理等教育职责不到位，严重影响本地区教育发展的；
（二）违反教育法律、法规、规章规定，学校办学行为不规范，整体教育教学质量持续下降、教育结构失衡、侵犯学校合法权益、群众满意度低的；
（三）教育攻坚任务完成严重滞后，未按时保质保量完成规定目标任务的；
（四）教育群体性事件多发高发、应对不力、群众反映强烈的；
（五）因履行教育职责严重失职、安全风险防控体系建设保障或者卫生防疫不力，导致发生重大安全事故或者重大涉校事件的；
（六）对教育督导发现问题整改不力或者整改后出现严重反弹的；
（七）阻挠、干扰或者不配合教育督导工作，提供虚假信息，威胁恐吓、打击报复教育督导人员的；
（八）法律、行政法规以及党和国家有关规定明确的其他情形。
任一情形 · 「被督导的地方人民政府和相关职能部门及其相关责任人有下列情形之一的，应当进行问责：」
-/
def check_48947e66ee34_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_48947e66ee34_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_48947e66ee34_40 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_48947e66ee34_40, and_assoc]
example : (check_48947e66ee34_40 false false false false false false false false, check_48947e66ee34_40 false false false false false false false true, check_48947e66ee34_40 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第四十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_48947e66ee34_44 := reached 20240101
theorem rule_48947e66ee34_44 (d : Nat) (h : check_48947e66ee34_44 d) (later : Nat) (le : d ≤ later) :
    check_48947e66ee34_44 later := reached_later h le
example : ¬ check_48947e66ee34_44 20231231 ∧ check_48947e66ee34_44 20240101 := by
  unfold check_48947e66ee34_44 reached
  decide

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文
第八十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_40d861e5aaf1_86 := reached 20250301
theorem rule_40d861e5aaf1_86 (d : Nat) (h : check_40d861e5aaf1_86 d) (later : Nat) (le : d ≤ later) :
    check_40d861e5aaf1_86 later := reached_later h le
example : ¬ check_40d861e5aaf1_86 20250228 ∧ check_40d861e5aaf1_86 20250301 := by
  unfold check_40d861e5aaf1_86 reached
  decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文
第三十六条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_199f3cada03f_36 := reached 20191201
theorem rule_199f3cada03f_36 (d : Nat) (h : check_199f3cada03f_36 d) (later : Nat) (le : d ≤ later) :
    check_199f3cada03f_36 later := reached_later h le
example : ¬ check_199f3cada03f_36 20191130 ∧ check_199f3cada03f_36 20191201 := by
  unfold check_199f3cada03f_36 reached
  decide

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文
第三十五条　违反本条例规定，各级机关有下列情形之一，由有权机关责令改正，对责任人员依法给予处分：
（一）违规建设、配置、使用、维修、处置办公用房，擅自出租、出借、租用、借用办公用房或者改变办公用房使用功能的；
（二）以特殊用途等理由变相超编制、超标准配备公务用车或者超标准租用车辆，为公务用车增加高档配置或者豪华内饰，以任何方式换用、借用、占用所属单位或者其他单位和个人的车辆，接受企事业单位和个人赠送的车辆的；
（三）采购奢侈品、超标准的服务或者购建豪华办公用房的；
（四）超出规定的项目或者标准提供后勤服务的；
（五）超预算、超标准开支公务接待费、公务用车购置和运行费、因公出国（境）费，或者挪用其他预算资金用于公务接待、公务用车购置和运行、因公出国（境）的；
（六）违反本条例规定的其他情形。
任一情形 · 「违反本条例规定，各级机关有下列情形之一，由有权机关责令改正，对责任人员依法给予处分：」
-/
def check_cfbe950072cf_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cfbe950072cf_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cfbe950072cf_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cfbe950072cf_35, and_assoc]
example : (check_cfbe950072cf_35 false false false false false false, check_cfbe950072cf_35 false false false false false true, check_cfbe950072cf_35 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文
第三十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_cfbe950072cf_38 := reached 20260101
theorem rule_cfbe950072cf_38 (d : Nat) (h : check_cfbe950072cf_38 d) (later : Nat) (le : d ≤ later) :
    check_cfbe950072cf_38 later := reached_later h le
example : ¬ check_cfbe950072cf_38 20251231 ∧ check_cfbe950072cf_38 20260101 := by
  unfold check_cfbe950072cf_38 reached
  decide

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文
第二十三条　各级林长、林长制协作部门、林长制办事机构有下列情形之一的，对林长和林长制协作部门、林长制办事机构直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行或者不正确履行职责，导致责任区域内发生损害林草资源重大责任事故的；
（二）无正当理由，未落实相关整改要求和整改措施的；
（三）不履行或者不正确履行监督检查或者处理、查处职责的；
（四）其他不依法履行职责的行为。
任一情形 · 「各级林长、林长制协作部门、林长制办事机构有下列情形之一的，对林长和林长制协作部门、林长制办事机构直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_08e2b34a6958_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_08e2b34a6958_23 (x1 x2 x3 x4 : Bool) :
    check_08e2b34a6958_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_08e2b34a6958_23, and_assoc]
example : (check_08e2b34a6958_23 false false false false, check_08e2b34a6958_23 false false false true, check_08e2b34a6958_23 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文
第二十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_08e2b34a6958_24 := reached 20250301
theorem rule_08e2b34a6958_24 (d : Nat) (h : check_08e2b34a6958_24 d) (later : Nat) (le : d ≤ later) :
    check_08e2b34a6958_24 later := reached_later h le
example : ¬ check_08e2b34a6958_24 20250228 ∧ check_08e2b34a6958_24 20250301 := by
  unfold check_08e2b34a6958_24 reached
  decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第七条　有下列情形之一的，由县级以上人民政府、档案主管部门或者本单位按照国家有关规定给予表彰、奖励：
（一）对档案收集、整理、保护、利用做出显著成绩的；
（二）对档案科学研究、技术创新、宣传教育、交流合作做出显著成绩的；
（三）在重大活动、突发事件应对活动相关档案工作中表现突出的；
（四）将重要或者珍贵档案捐献给国家的；
（五）同违反档案法律、法规的行为作斗争，表现突出的；
（六）长期从事档案工作，表现突出的。
任一情形 · 「有下列情形之一的，由县级以上人民政府、档案主管部门或者本单位按照国家有关规定给予表彰、奖励：」
-/
def check_ed81c7c294a7_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ed81c7c294a7_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ed81c7c294a7_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ed81c7c294a7_7, and_assoc]
example : (check_ed81c7c294a7_7 false false false false false false, check_ed81c7c294a7_7 false false false false false true, check_ed81c7c294a7_7 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第六十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ed81c7c294a7_61 := reached 20250101
theorem rule_ed81c7c294a7_61 (d : Nat) (h : check_ed81c7c294a7_61 d) (later : Nat) (le : d ≤ later) :
    check_ed81c7c294a7_61 later := reached_later h le
example : ¬ check_ed81c7c294a7_61 20241231 ∧ check_ed81c7c294a7_61 20250101 := by
  unfold check_ed81c7c294a7_61 reached
  decide

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文
第十八条　植物园管理机构及其工作人员有下列行为之一的，由植物园管理机构或者省林业草原主管部门对主管负责人和直接责任人依法给予处分：
（一）不严格执行植物园发展建设规划的；
（二）不认真履行植物园管理机构主要职责的；
（三）其他违反本条例的行为。
任一情形 · 「植物园管理机构及其工作人员有下列行为之一的，由植物园管理机构或者省林业草原主管部门对主管负责人和直接责任人依法给予处分：」
-/
def check_8ee4c4ac4371_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ee4c4ac4371_18 (x1 x2 x3 : Bool) :
    check_8ee4c4ac4371_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ee4c4ac4371_18, and_assoc]
example : (check_8ee4c4ac4371_18 false false false, check_8ee4c4ac4371_18 false false true, check_8ee4c4ac4371_18 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文
第二十七条　任何单位和个人不得有下列行为：
（一）占用森林防火通道、防火隔离带；
（二）破坏森林防火瞭望台（塔）、无线电通讯、视频监控、宣传警示牌等设施、设备；
（三）破坏航空护林设施、设备；
（四）干扰依法设置的森林防火专用电台频率的正常使用。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ca5fde6b4452_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca5fde6b4452_27 (x1 x2 x3 x4 : Bool) :
    check_ca5fde6b4452_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca5fde6b4452_27, and_assoc]
example : (check_ca5fde6b4452_27 false false false false, check_ca5fde6b4452_27 false false false true, check_ca5fde6b4452_27 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文
第四十二条　违反本条例规定，森林防火期内，在森林防火区有下列行为之一，未引起森林火灾的，由县级以上林业主管部门责令改正，给予警告，对个人并处二百元以上一千元以下罚款，对单位并处一万元以上二万元以下罚款；引起森林火灾尚未构成犯罪的，应当依法承担民事赔偿责任，县级以上林业主管部门可以责令限期补种树木，对个人处一千元以上三千元以下罚款，对单位处二万元以上五万元以下罚款:
（一）建设铁路公路、架设输电线路、电信线路和铺设石油天然气管道等未采取有效防火措施的；
（二）违反规定携带火种和易燃易爆物品进入森林防火区的；
（三）未经批准野外用火，或者虽经批准，但未按照批准要求野外用火的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ca5fde6b4452_42 := inBand 20000 100000
theorem rule_ca5fde6b4452_42 (fen : Nat) :
    check_ca5fde6b4452_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ca5fde6b4452_42 19999, check_ca5fde6b4452_42 20000, check_ca5fde6b4452_42 100000, check_ca5fde6b4452_42 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文
第四十四条　违反本条例规定，有下列行为之一的，由县级以上林业主管部门责令停止违法行为，依法赔偿损失，对个人处五百元以上二千元以下罚款，对单位处一万元以上二万元以下罚款：
（一）占用森林防火通道、防火隔离带的；
（二）破坏森林防火瞭望台（塔）、无线电通讯、视频监控、宣传警示牌等设施、设备的；
（三）破坏航空护林设施、设备的；
（四）干扰依法设置的森林防火专用电台频率的正常使用的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上林业主管部门责令停止违法行为，依法赔偿损失，对个人处五百元以上二千元以下罚款，对单位处一万元以上二万元以下罚款：」
-/
def check_ca5fde6b4452_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca5fde6b4452_44 (x1 x2 x3 x4 : Bool) :
    check_ca5fde6b4452_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca5fde6b4452_44, and_assoc]
example : (check_ca5fde6b4452_44 false false false false, check_ca5fde6b4452_44 false false false true, check_ca5fde6b4452_44 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第十七条　经产前诊断，有下列情形之一的，应当终止妊娠：
（一）胎儿患有遗传性疾病不宜出生的；
（二）胎儿有严重缺陷和发育异常的；
（三）因患严重疾病或者接触有毒、有害物质，继续妊娠可能危及孕妇生命安全或者严重影响孕妇健康和胎儿正常发育的。
任一情形 · 「经产前诊断，有下列情形之一的，应当终止妊娠：」
-/
def check_2faecfb8e650_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2faecfb8e650_17 (x1 x2 x3 : Bool) :
    check_2faecfb8e650_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2faecfb8e650_17, and_assoc]
example : (check_2faecfb8e650_17 false false false, check_2faecfb8e650_17 false false true, check_2faecfb8e650_17 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第二十一条　医疗保健机构从事助产工作的医务人员和从事家庭接生的人员，应当依法为新生儿出具出生医学记录单。新生儿法定监护人，应当持出生医学记录单于新生儿出生后15日内到卫生和计划生育行政部门指定的单位换取出生医学证明。公安机关凭出生医学证明给予落户。
日数余量 · 「15日内」
-/
def check_2faecfb8e650_21 := remaining .day 15
theorem rule_2faecfb8e650_21 (used : Nat) :
    (∃ r : Int, check_2faecfb8e650_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2faecfb8e650_21 .day 14, check_2faecfb8e650_21 .day 15, check_2faecfb8e650_21 .day 16, check_2faecfb8e650_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第三十四条　母婴保健医学技术鉴定委员会应当在收到鉴定申请之日起30日内作出医学技术鉴定结论。当事人对鉴定结论仍有异议的，可以在收到鉴定结论15日内，向上一级母婴保健医学技术鉴定委员会申请重新鉴定。
省母婴保健医学技术鉴定委员会的鉴定结论为最终鉴定。
日数余量 · 「30日内」
-/
def check_2faecfb8e650_34 := remaining .day 30
theorem rule_2faecfb8e650_34 (used : Nat) :
    (∃ r : Int, check_2faecfb8e650_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2faecfb8e650_34 .day 29, check_2faecfb8e650_34 .day 30, check_2faecfb8e650_34 .day 31, check_2faecfb8e650_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第四十五条　未取得母婴保健技术服务执业许可证，擅自开展母婴保健技术服务的，其出具的有关医学证明无效，由县级以上卫生和计划生育行政部门责令其停止违法活动，没收违法所得及药械，并处以5000元以上2万元以下罚款；对单位主要负责人处以1000元以上5000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_2faecfb8e650_45 := inBand 500000 2000000
theorem rule_2faecfb8e650_45 (fen : Nat) :
    check_2faecfb8e650_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2faecfb8e650_45 499999, check_2faecfb8e650_45 500000, check_2faecfb8e650_45 2000000, check_2faecfb8e650_45 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第四十六条　未取得母婴保健技术执业资格，擅自从事母婴保健技术工作或者从事家庭接生的，其出具的有关医学证明无效，由县级以上卫生和计划生育行政部门责令其停止违法活动，没收违法所得及药械，并处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_2faecfb8e650_46 := inBand 100000 500000
theorem rule_2faecfb8e650_46 (fen : Nat) :
    check_2faecfb8e650_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2faecfb8e650_46 99999, check_2faecfb8e650_46 100000, check_2faecfb8e650_46 500000, check_2faecfb8e650_46 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第四十七条　从事婚前医学检查时，少检、漏检、不检、不进行健康教育、擅自增加检查项目及出具虚假证明的，由市级、县级卫生和计划生育行政部门处以500元以上3000元以下罚款；情节严重的，吊销有关执业资格证书；对其所在单位主要负责人，由市级、县级卫生和计划生育行政部门处以500元以上2000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_2faecfb8e650_47 := inBand 50000 300000
theorem rule_2faecfb8e650_47 (fen : Nat) :
    check_2faecfb8e650_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_2faecfb8e650_47 49999, check_2faecfb8e650_47 50000, check_2faecfb8e650_47 300000, check_2faecfb8e650_47 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第四十九条　开展助产技术的单位和家庭接生人员，对新生儿出生、孕产妇死亡、婴儿死亡和出生缺陷儿未及时、准确上报的，由县级以上卫生和计划生育行政部门责令改正，并处以200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_2faecfb8e650_49 := inBand 20000 50000
theorem rule_2faecfb8e650_49 (fen : Nat) :
    check_2faecfb8e650_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2faecfb8e650_49 19999, check_2faecfb8e650_49 20000, check_2faecfb8e650_49 50000, check_2faecfb8e650_49 50001) =
    (false, true, true, false) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第五十四条　托儿所、幼儿园有下列行为之一的，由市级、县级卫生和计划生育行政部门责令限期整改；逾期未改正的，处以500元以上3000元以下罚款；情节严重的，吊销卫生保健合格证：
（一）托儿所、幼儿园未按规定建立健全卫生保健制度的；
（二）招收婴幼儿入托儿所、幼儿园，未按规定查验其保健手册（卡）和健康检查表的；
（三）托儿所、幼儿园工作人员未取得健康证明书的。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_2faecfb8e650_54 := inBand 50000 300000
theorem rule_2faecfb8e650_54 (fen : Nat) :
    check_2faecfb8e650_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_2faecfb8e650_54 49999, check_2faecfb8e650_54 50000, check_2faecfb8e650_54 300000, check_2faecfb8e650_54 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文
第十条　设立民办学校应当按照下列权限审批：
（一）普通高等本科学校和师范、医学类高等专科学校的设立，由国务院教育行政部门审批；
（二）高等职业学校的设立（不含师范、医学类），由省人民政府审批，并报国务院教育行政部门备案；
（三）民办助学高等学校以及非学历高等教育机构的设立，由省教育行政部门审批；
（四）实施中等及其以下学历教育的学校和学前教育学校的设立，由市、县级教育行政部门按照同级同类公办学校的规定审批；
（五）文化教育培训学校的设立，由县级教育行政部门审批；
（六）技工学校的设立，由省人力资源和社会保障行政部门审批；职业技能培训学校的设立，由市、县级人力资源和社会保障行政部门审批。
人力资源和社会保障行政部门审批的民办学校，人力资源和社会保障行政部门应当在批准后七个工作日内抄送同级教育行政部门备案。
工作日数余量 · 「七个工作日内」
-/
def check_22f965fc617c_10 := remaining .workday 7
theorem rule_22f965fc617c_10 (used : Nat) :
    (∃ r : Int, check_22f965fc617c_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_22f965fc617c_10 .workday 6, check_22f965fc617c_10 .workday 7, check_22f965fc617c_10 .workday 8, check_22f965fc617c_10 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文
第三十一条　民办学校应当建立与受教育者的沟通联系和调解制度，指定专人负责受理受教育者的建议、意见和申诉，并在受理之日起十五日内予以答复。
受教育者对学校不按规定予以答复或者对答复意见不服的，有权向审批机关申诉。审批机关应当在接到申诉后三十日内予以处理。不属于本部门管辖的，应当及时告知受教育者。
日数余量 · 「十五日内」
-/
def check_22f965fc617c_31 := remaining .day 15
theorem rule_22f965fc617c_31 (used : Nat) :
    (∃ r : Int, check_22f965fc617c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_22f965fc617c_31 .day 14, check_22f965fc617c_31 .day 15, check_22f965fc617c_31 .day 16, check_22f965fc617c_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文
第五十五条　民办学校有下列情形之一的，由人力资源和社会保障行政部门依法处理：
（一）未依法与教职工签订劳动合同的；
（二）未按时足额发放教职工工资的；
（三）民办学校未按规定为教职工缴纳社会保险费的。
任一情形 · 「民办学校有下列情形之一的，由人力资源和社会保障行政部门依法处理：」
-/
def check_22f965fc617c_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_22f965fc617c_55 (x1 x2 x3 : Bool) :
    check_22f965fc617c_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_22f965fc617c_55, and_assoc]
example : (check_22f965fc617c_55 false false false, check_22f965fc617c_55 false false true, check_22f965fc617c_55 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文
第八十二条　本条例自2026年5月20日起施行。
施行日 · 「本条例自2026年5月20日起施行。」
-/
def check_ed5cd00fb3b2_82 := reached 20260520
theorem rule_ed5cd00fb3b2_82 (d : Nat) (h : check_ed5cd00fb3b2_82 d) (later : Nat) (le : d ≤ later) :
    check_ed5cd00fb3b2_82 later := reached_later h le
example : ¬ check_ed5cd00fb3b2_82 20260519 ∧ check_ed5cd00fb3b2_82 20260520 := by
  unfold check_ed5cd00fb3b2_82 reached
  decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文
第十六条　违反本条例规定，未书面告知所在地气象主管机构探测活动的主体、探测范围、探测种类以及所使用的仪器、遵循的探测方法标准从事气候资源探测的，由县以上气象主管机构责令改正，没收违法所得，情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3fdf289c8f88_16 := inBand 5000000 10000000
theorem rule_3fdf289c8f88_16 (fen : Nat) :
    check_3fdf289c8f88_16 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3fdf289c8f88_16 4999999, check_3fdf289c8f88_16 5000000, check_3fdf289c8f88_16 10000000, check_3fdf289c8f88_16 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文
第十七条　违反本条例规定，有下列情形之一的，由县以上气象主管机构责令改正，可以处一万元以上三万元以下的罚款：
（一）气候资源探测所使用的仪器未按规定检定合格的；
（二）使用的探测仪器不在检定有效期内的；
（三）不执行规定的探测方法、标准和规范或者擅自变更探测方法、标准和规范的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县以上气象主管机构责令改正，可以处一万元以上三万元以下的罚款：」
-/
def check_3fdf289c8f88_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3fdf289c8f88_17 (x1 x2 x3 : Bool) :
    check_3fdf289c8f88_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3fdf289c8f88_17, and_assoc]
example : (check_3fdf289c8f88_17 false false false, check_3fdf289c8f88_17 false false true, check_3fdf289c8f88_17 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文
第十九条　违反本条例规定，有下列情形之一的，由县以上气象主管机构责令改正并给予警告，拒不改正的，处一千元以上五千元以下罚款：
（一）被检查单位人员拒不说明情况或者不提供有关的文件、记录和其他资料的；
（二）无正当理由阻止检查人员检查有关场所和设施的；
（三）转移、隐匿、销毁与违法行为有关的文件、记录、资料、仪器和设备的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县以上气象主管机构责令改正并给予警告，拒不改正的，处一千元以上五千元以下罚款：」
-/
def check_3fdf289c8f88_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3fdf289c8f88_19 (x1 x2 x3 : Bool) :
    check_3fdf289c8f88_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3fdf289c8f88_19, and_assoc]
example : (check_3fdf289c8f88_19 false false false, check_3fdf289c8f88_19 false false true, check_3fdf289c8f88_19 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文
第二十条　气象主管机构、有关主管部门行政执法人员有下列行为之一的，对主要负责人和直接责任人依法给予行政处分：
（一）不履行气候资源探测相关规定造成严重后果的；
（二）批准未经气候可行性论证或者无审查意见项目的；
（三）批准对环境造成不利影响或者存在气象灾害隐患项目的；
（四）不履行气候区划、气候可行性论证评估职责造成严重后果的；
（五）其他依法应当给予行政处分的。
任一情形 · 「气象主管机构、有关主管部门行政执法人员有下列行为之一的，对主要负责人和直接责任人依法给予行政处分：」
-/
def check_3fdf289c8f88_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3fdf289c8f88_20 (x1 x2 x3 x4 x5 : Bool) :
    check_3fdf289c8f88_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3fdf289c8f88_20, and_assoc]
example : (check_3fdf289c8f88_20 false false false false false, check_3fdf289c8f88_20 false false false false true, check_3fdf289c8f88_20 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文
第三十条　气象主管机构及其所属的气象台站和其他负有气象信息服务、管理职责的部门和机构有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分：
（一）漏发公众气象预报、灾害性天气警报和气象灾害预警信号的；
（二）擅自向社会提供非公开气象信息或者未经保密技术处理的涉密气象信息的；
（三）应当根据天气变化情况及时补充、订正而未及时补充、订正的；
（四）接到灾害性天气警报和气象灾害预警信号后，应当按照各自职责传播而未传播的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「气象主管机构及其所属的气象台站和其他负有气象信息服务、管理职责的部门和机构有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_c50aadf5543a_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c50aadf5543a_30 (x1 x2 x3 x4 x5 : Bool) :
    check_c50aadf5543a_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c50aadf5543a_30, and_assoc]
example : (check_c50aadf5543a_30 false false false false false, check_c50aadf5543a_30 false false false false true, check_c50aadf5543a_30 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文
第三十四条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_c50aadf5543a_34 := reached 20180101
theorem rule_c50aadf5543a_34 (d : Nat) (h : check_c50aadf5543a_34 d) (later : Nat) (le : d ≤ later) :
    check_c50aadf5543a_34 later := reached_later h le
example : ¬ check_c50aadf5543a_34 20171231 ∧ check_c50aadf5543a_34 20180101 := by
  unfold check_c50aadf5543a_34 reached
  decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文
第三十八条　承担水上搜寻救助和被确定为搜寻救助力量的部门和单位违反本条例规定，由其上级行政机关或者监察机关责令改正，有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未建立健全应急值班以及通信联络制度的；
（二）未按规定及时发布水上突发事件专业预警信息或者水上风险预警信息，导致损害发生的；
（三）接到水上搜救指挥中心指令后，无特殊情况未立即执行的；
（四）不服从水上搜救指挥中心现场指挥人员调度和指挥的；
（五）擅自退出水上搜寻救助行动的。
任一情形 · 「承担水上搜寻救助和被确定为搜寻救助力量的部门和单位违反本条例规定，由其上级行政机关或者监察机关责令改正，有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_918676760e8d_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_918676760e8d_38 (x1 x2 x3 x4 x5 : Bool) :
    check_918676760e8d_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_918676760e8d_38, and_assoc]
example : (check_918676760e8d_38 false false false false false, check_918676760e8d_38 false false false false true, check_918676760e8d_38 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文
第四十四条　本条例自2014年5月1日起施行。
施行日 · 「本条例自2014年5月1日起施行。」
-/
def check_918676760e8d_44 := reached 20140501
theorem rule_918676760e8d_44 (d : Nat) (h : check_918676760e8d_44 d) (later : Nat) (le : d ≤ later) :
    check_918676760e8d_44 later := reached_later h le
example : ¬ check_918676760e8d_44 20140430 ∧ check_918676760e8d_44 20140501 := by
  unfold check_918676760e8d_44 reached
  decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文
第十一条　水利工程管理范围内禁止下列行为：
（一）损毁堤坝、涵闸、抽水站、水电站等水利工程建筑物和防汛设施，水文、水工、地质监测设施以及通信照明等设施；
（二）扒口、取土、打井、钻探、挖掘、埋坟、建房、垦种和破坏林木、草皮等其他危害水利工程安全行为；
（三）堤顶、坝顶行驶重型车辆以及在堤顶、坝顶泥泞期间，行驶非防汛抢险车辆；
（四）非工程管理人员操作蓄水、输水、泄水等设施，强行放水、挖渠破闸、拦渠堵水等。
禁止行为 · 「水利工程管理范围内禁止下列行为：」
-/
def check_8db6c6f9919e_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8db6c6f9919e_11 (x1 x2 x3 x4 : Bool) :
    check_8db6c6f9919e_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8db6c6f9919e_11, and_assoc]
example : (check_8db6c6f9919e_11 false false false false, check_8db6c6f9919e_11 false false false true, check_8db6c6f9919e_11 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文
第四十七条　违反本条例规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上水行政主管部门责令停止违法行为，没收违法所得，按照下列标准处以罚款：
（一） 个人取土、挖砂、采石不足二十立方米的，处二千元以上五千元以下罚款；二十立方米以上的，处五千元以上一万元以下罚款。
（二） 单位取土、挖砂、采石不足二十立方米的，处五万元以上十万元以下罚款；二十立方米以上的，处十万元以上二十万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_6a7349b3b443_47 := inBand 200000 500000
theorem rule_6a7349b3b443_47 (fen : Nat) :
    check_6a7349b3b443_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_6a7349b3b443_47 199999, check_6a7349b3b443_47 200000, check_6a7349b3b443_47 500000, check_6a7349b3b443_47 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文
第四十九条　违反本条例规定，有下列行为之一的，由县级以上水行政主管部门责令停止违法行为，限期补办手续：
（一） 依法应当编制水土保持方案的，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二） 生产建设项目地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三） 水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
违反前款规定，逾期不补办手续的，按照下列标准处以罚款：
（一）征占地面积不足一万平方米的，处五万元以上十万元以下罚款；
（二）征占地面积一万平方米以上不足三万平方米的，处十万元以上二十万元以下罚款；
（三）征占地面积三万平方米以上不足十万平方米的，处二十万元以上三十万元以下罚款；
（四）征占地面积十万平方米以上的，处三十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6a7349b3b443_49 := inBand 5000000 10000000
theorem rule_6a7349b3b443_49 (fen : Nat) :
    check_6a7349b3b443_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6a7349b3b443_49 4999999, check_6a7349b3b443_49 5000000, check_6a7349b3b443_49 10000000, check_6a7349b3b443_49 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文
第四十三条　违反本条例规定，擅自拆除、覆盖、移动、改动，或者损坏饮用水水源保护区地理界标、警示标志、隔离防护设施的，由生态环境主管部门责令改正，对单位处五千元以上二万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2c25f6946a96_43 := inBand 500000 2000000
theorem rule_2c25f6946a96_43 (fen : Nat) :
    check_2c25f6946a96_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2c25f6946a96_43 499999, check_2c25f6946a96_43 500000, check_2c25f6946a96_43 2000000, check_2c25f6946a96_43 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第二十一条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）英雄烈士以及未评定为英雄烈士的因公牺牲的军人、人民警察、消防救援人员的父母、配偶、未成年子女主张人身损害赔偿；
（三）因见义勇为行为主张相关民事权益；
（四）再审改判无罪请求国家赔偿；
（五）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（六）遭受性侵害、拐卖、暴力伤害的未成年人、重度残疾人主张相关权益；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_f3f7af0b30d0_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f3f7af0b30d0_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f3f7af0b30d0_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f3f7af0b30d0_21, and_assoc]
example : (check_f3f7af0b30d0_21 false false false false false false false, check_f3f7af0b30d0_21 false false false false false false true, check_f3f7af0b30d0_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第二十三条　人民法院应当自发现被告人符合通知辩护情形之日起三日内，通知法律援助机构指派律师为其提供辩护，并在开庭十日前将法律援助通知文书和起诉书或者判决书副本等文书材料送交法律援助机构。
人民检察院和公安机关应当自发现犯罪嫌疑人符合通知辩护情形之日起三日内，通知法律援助机构指派律师为其提供辩护，并及时将法律援助通知文书和采取强制措施决定书、起诉意见书、起诉书副本等文书材料送交法律援助机构。
日数余量 · 「自发现被告人符合通知辩护情形之日起三日内」
-/
def check_f3f7af0b30d0_23 := remaining .day 3
theorem rule_f3f7af0b30d0_23 (used : Nat) :
    (∃ r : Int, check_f3f7af0b30d0_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3f7af0b30d0_23 .day 2, check_f3f7af0b30d0_23 .day 3, check_f3f7af0b30d0_23 .day 4, check_f3f7af0b30d0_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第二十七条　法律援助机构应当对法律援助申请进行审查，确定是否具备下列条件：
（一）申请人系公民或者符合法定条件的其他当事人；
（二）申请事项属于法律援助范围；
（三）符合经济困难标准或者其他法定条件。
法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。对不受经济困难条件限制或者免予核查经济困难状况的法律援助申请，法律援助机构应当自收到申请之日起三日内进行审查，作出是否给予法律援助的决定。
申请人补充材料、作出说明所需的时间，法律援助机构请求异地法律援助机构协作核查的时间，不计入审查期限。
日数余量 · 「自收到法律援助申请之日起七日内」
-/
def check_f3f7af0b30d0_27 := remaining .day 7
theorem rule_f3f7af0b30d0_27 (used : Nat) :
    (∃ r : Int, check_f3f7af0b30d0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f3f7af0b30d0_27 .day 6, check_f3f7af0b30d0_27 .day 7, check_f3f7af0b30d0_27 .day 8, check_f3f7af0b30d0_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第三十三条　法律援助人员在法律援助过程中未依法履行职责，有下列情形之一的，受援人可以申请法律援助机构更换法律援助人员：
（一）拖延办理法律援助事项；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助事项中知悉的国家秘密、商业秘密和个人隐私；
（四）向受援人索要财物或者谋取其他不正当利益；
（五）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（六）与他人恶意串通侵害受援人合法权益；
（七）法律、法规、规章规定的其他未依法履行职责的行为。
法律援助机构应当自受理申请之日起五日内决定是否更换法律援助人员，并告知受援人。决定更换的，应当在三日内指派新的法律援助人员接手案件，并做好工作交接。同一案件同一程序，法律援助人员更换一般不得超过两次。
日数余量 · 「自受理申请之日起五日内」
-/
def check_f3f7af0b30d0_33 := remaining .day 5
theorem rule_f3f7af0b30d0_33 (used : Nat) :
    (∃ r : Int, check_f3f7af0b30d0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f3f7af0b30d0_33 .day 4, check_f3f7af0b30d0_33 .day 5, check_f3f7af0b30d0_33 .day 6, check_f3f7af0b30d0_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第三十五条　申请人、受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，可以自收到不予法律援助决定书或者终止法律援助决定书之日起十五日内向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，按照有关规定，作出维持法律援助机构决定或者责令法律援助机构改正的决定。
申请人、受援人对司法行政部门维持法律援助机构决定不服的，可以依法申请行政复议或者提起行政诉讼。
日数余量 · 「自收到不予法律援助决定书或者终止法律援助决定书之日起十五日内」
-/
def check_f3f7af0b30d0_35 := remaining .day 15
theorem rule_f3f7af0b30d0_35 (used : Nat) :
    (∃ r : Int, check_f3f7af0b30d0_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f3f7af0b30d0_35 .day 14, check_f3f7af0b30d0_35 .day 15, check_f3f7af0b30d0_35 .day 16, check_f3f7af0b30d0_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第四十三条　法律援助机构应当自收到法律援助人员提交的结案归档文件材料之日起三十日内进行审查，对不符合规定的，要求及时补正，对审查符合要求的法律援助案件，依照有关规定向法律援助人员支付法律援助补贴。
法律援助机构安排本机构具有律师资格或者法律职业资格的工作人员为受援人提供法律援助，法律援助机构工作人员及其他承办法律援助事项具有公职身份的人员不得领取法律援助补贴。办理法律援助事项产生的成本费用，按有关规定据实报销。
法律援助补贴的标准，由省人民政府司法行政部门会同同级财政部门，根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用、办案质量等确定，并实行动态调整。设区的市、县级人民政府有关部门可以根据本地经济发展水平，在省人民政府司法行政部门制定的补贴标准的基础上适当提高。
法律援助补贴依法免征增值税和个人所得税。
日数余量 · 「自收到法律援助人员提交的结案归档文件材料之日起三十日内」
-/
def check_f3f7af0b30d0_43 := remaining .day 30
theorem rule_f3f7af0b30d0_43 (used : Nat) :
    (∃ r : Int, check_f3f7af0b30d0_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3f7af0b30d0_43 .day 29, check_f3f7af0b30d0_43 .day 30, check_f3f7af0b30d0_43 .day 31, check_f3f7af0b30d0_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第五十三条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f3f7af0b30d0_53 := reached 20260501
theorem rule_f3f7af0b30d0_53 (d : Nat) (h : check_f3f7af0b30d0_53 d) (later : Nat) (le : d ≤ later) :
    check_f3f7af0b30d0_53 later := reached_later h le
example : ¬ check_f3f7af0b30d0_53 20260430 ∧ check_f3f7af0b30d0_53 20260501 := by
  unfold check_f3f7af0b30d0_53 reached
  decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第三十五条　修理、加工、安装、装饰装修等行业的经营者不得有下列行为：
（一）谎报用工用料、偷工减料；
（二）故意损坏、偷换零部件或者材料；
（三）使用不符合国家质量标准或者与约定不相符的零部件、材料；
（四）更换不需要更换的零部件等过度修理行为；
（五）其他侵害消费者合法权益的行为。
禁止行为 · 「修理、加工、安装、装饰装修等行业的经营者不得有下列行为：」
-/
def check_5f56872ff003_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5f56872ff003_35 (x1 x2 x3 x4 x5 : Bool) :
    check_5f56872ff003_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5f56872ff003_35, and_assoc]
example : (check_5f56872ff003_35 false false false false false, check_5f56872ff003_35 false false false false true, check_5f56872ff003_35 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第五十二条　消费者协会认为经营者有侵害消费者合法权益的违法经营行为的，可以书面告知有关行政部门。有关行政部门应当及时处理，并将处理结果书面告知消费者协会。
有关行政部门、行业协会对消费者协会就消费者合法权益保护事项的反映、查询、建议，应当在十五个工作日内予以答复，超期不答复的，消费者协会可以向被查询单位的上级单位反映，也可以公开披露、批评。
工作日数余量 · 「十五个工作日内」
-/
def check_5f56872ff003_52 := remaining .workday 15
theorem rule_5f56872ff003_52 (used : Nat) :
    (∃ r : Int, check_5f56872ff003_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5f56872ff003_52 .workday 14, check_5f56872ff003_52 .workday 15, check_5f56872ff003_52 .workday 16, check_5f56872ff003_52 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第六十一条　消费者可以就消费者权益争议向工商行政管理、质量技术监督、食品药品监督管理、价格、卫生和计划生育、旅游、住房和城乡建设、民政、教育、文化、新闻出版广播影视、通信管理等部门投诉。有关行政部门应当自接到消费者投诉之日起七个工作日内，予以处理并告知消费者。
对消费者权益争议，当事人可以请求有关行政部门调解，有关行政部门应当予以调解。对事实清楚，争议双方没有异议的，有关行政部门应当在七个工作日内完成调解；对事实复杂或者争议双方意见分歧较大的，有关行政部门应当在受理投诉之日起六十日内完成调解。
达成调解协议的，有关行政部门应当制作调解书；经争议双方同意，调解协议可以采取口头形式，有关行政部门调解人员应当予以记录备查；未能达成调解协议的，终止调解，有关行政部门应当书面告知其他解决途径。
工作日数余量 · 「自接到消费者投诉之日起七个工作日内」
-/
def check_5f56872ff003_61 := remaining .workday 7
theorem rule_5f56872ff003_61 (used : Nat) :
    (∃ r : Int, check_5f56872ff003_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5f56872ff003_61 .workday 6, check_5f56872ff003_61 .workday 7, check_5f56872ff003_61 .workday 8, check_5f56872ff003_61 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第六十六条　违反本条例第十六条规定的，由工商行政管理部门或者其他有关行政部门责令改正，可以单处或者并处警告、没收违法所得、处以违法所得三倍以上十倍以下的罚款，没有违法所得的，处以两万元以上五十万元以下的罚款；情节严重的，并处责令停业整顿。
罚款区间 · 「两万元以上五十万元以下的罚款」
-/
def check_5f56872ff003_66 := inBand 2000000 50000000
theorem rule_5f56872ff003_66 (fen : Nat) :
    check_5f56872ff003_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 48000000 :=
  offset_iff 2000000 50000000 fen (by decide)
example : (check_5f56872ff003_66 1999999, check_5f56872ff003_66 2000000, check_5f56872ff003_66 50000000, check_5f56872ff003_66 50000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第六十七条　违反本条例第二十一条第四款规定的，由工商行政管理部门责令改正，可以处以五千元以上一万元以下的罚款；情节严重的，并处责令停业整顿。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_5f56872ff003_67 := inBand 500000 1000000
theorem rule_5f56872ff003_67 (fen : Nat) :
    check_5f56872ff003_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5f56872ff003_67 499999, check_5f56872ff003_67 500000, check_5f56872ff003_67 1000000, check_5f56872ff003_67 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第六十九条　违反本条例第四十条第一款规定的，由工商行政管理部门责令改正，可以处以两千元以上五千元以下的罚款。
罚款区间 · 「两千元以上五千元以下的罚款」
-/
def check_5f56872ff003_69 := inBand 200000 500000
theorem rule_5f56872ff003_69 (fen : Nat) :
    check_5f56872ff003_69 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_5f56872ff003_69 199999, check_5f56872ff003_69 200000, check_5f56872ff003_69 500000, check_5f56872ff003_69 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第七十条　违反本条例第四十四条规定的，由工商行政管理部门或者其他有关行政部门责令改正，可以单处或者并处警告，没收违法所得，处以违法所得一倍以上三倍以下但最高不超过三万元的罚款；没有违法所得的，处以三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_5f56872ff003_70 := inBand 300000 1000000
theorem rule_5f56872ff003_70 (fen : Nat) :
    check_5f56872ff003_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_5f56872ff003_70 299999, check_5f56872ff003_70 300000, check_5f56872ff003_70 1000000, check_5f56872ff003_70 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第五十一条　单位违反本条例规定，有下列行为之一，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的；
（二）损坏、挪用或者擅自拆除、停用消防设施、器材的；
（三）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；
（四）埋压、圈占、遮挡消火栓或者占用防火间距的；
（五）占用、堵塞、封闭消防车通道，妨碍消防车通行的；
（六）人员密集场所在门窗上设置影响逃生和灭火救援的障碍物的；
（七）对火灾隐患经消防救援机构通知后不及时采取措施消除的。
个人有前款第二项、第三项、第四项、第五项行为之一的，处警告或者五百元以下罚款。
有本条第一款第三项、第四项、第五项、第六项行为，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b3b514684164_51 := inBand 500000 5000000
theorem rule_b3b514684164_51 (fen : Nat) :
    check_b3b514684164_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b3b514684164_51 499999, check_b3b514684164_51 500000, check_b3b514684164_51 5000000, check_b3b514684164_51 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第五十四条　违反本条例规定，有下列行为之一，由消防救援机构责令改正；拒不改正，对高层民用建筑内经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款，对其他民用建筑内单位和个人处警告或者五百元以下罚款：
（一）在建筑物的公共门厅、共用走廊、楼梯间、疏散通道、安全出口等公共区域，消防车通道及其两侧影响通行的区域，国家规定禁止电动车停放、充电的室内区域停放、充电的；
（二）违反用电安全要求私拉电线和插座为电动车充电的；
（三）将电动车或者其蓄电池带入电梯轿厢的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b3b514684164_54 := inBand 200000 1000000
theorem rule_b3b514684164_54 (fen : Nat) :
    check_b3b514684164_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b3b514684164_54 199999, check_b3b514684164_54 200000, check_b3b514684164_54 1000000, check_b3b514684164_54 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第五十五条　违反本条例规定，在施工现场有下列行为之一，由消防救援机构责令限期改正；逾期不改正，责令停止施工，处一千元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款：
（一）未设置符合规定的临时消防给水设施的；
（二）未配备必要的灭火器材的；
（三）未设置消防车通道、未保持消防车通道畅通的；
（四）临时建筑物、构筑物不符合有关消防技术标准的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b3b514684164_55 := inBand 100000 500000
theorem rule_b3b514684164_55 (fen : Nat) :
    check_b3b514684164_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b3b514684164_55 99999, check_b3b514684164_55 100000, check_b3b514684164_55 500000, check_b3b514684164_55 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第五十六条　违反本条例规定，有下列情形之一，由消防救援机构责令限期改正；逾期不改正，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款：
（一）未按照规定设置消防控制室的；
（二）消防控制室值班人员数量不足的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b3b514684164_56 := inBand 200000 1000000
theorem rule_b3b514684164_56 (fen : Nat) :
    check_b3b514684164_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b3b514684164_56 199999, check_b3b514684164_56 200000, check_b3b514684164_56 1000000, check_b3b514684164_56 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第六十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b3b514684164_60 := reached 20250501
theorem rule_b3b514684164_60 (d : Nat) (h : check_b3b514684164_60 d) (later : Nat) (le : d ≤ later) :
    check_b3b514684164_60 later := reached_later h le
example : ¬ check_b3b514684164_60 20250430 ∧ check_b3b514684164_60 20250501 := by
  unfold check_b3b514684164_60 reached
  decide

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文
第十一条　违反本条例第九条规定，由县级以上民族事务行政主管部门对单位处以五千元以上一万元以下的罚款，对个人处以一千元以上三千元以下的罚款，并没收违法清真食品及原料。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_08b29f66ad82_11 := inBand 500000 1000000
theorem rule_08b29f66ad82_11 (fen : Nat) :
    check_08b29f66ad82_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_08b29f66ad82_11 499999, check_08b29f66ad82_11 500000, check_08b29f66ad82_11 1000000, check_08b29f66ad82_11 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第三十八条　违反本条例规定，建设项目的建设单位未为所有电信业务经营者提供配套电信设施平等接入和使用条件的，由省电信管理机构责令限期改正；逾期不改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dd381af9db56_38 := inBand 5000000 10000000
theorem rule_dd381af9db56_38 (fen : Nat) :
    check_dd381af9db56_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dd381af9db56_38 4999999, check_dd381af9db56_38 5000000, check_dd381af9db56_38 10000000, check_dd381af9db56_38 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第四十二条　电信设施建设单位或者电信设施产权人违反本条例规定，有下列行为之一的，由省电信管理机构按照下列规定给予处罚：
（一）未在电信设施上或者周围设置防护设施或者标志的，责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
（二）在电信设施建设和维护时，严重影响公民、法人或者其他组织正常生产生活的，责令改正；拒不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_dd381af9db56_42 := inBand 200000 1000000
theorem rule_dd381af9db56_42 (fen : Nat) :
    check_dd381af9db56_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_dd381af9db56_42 199999, check_dd381af9db56_42 200000, check_dd381af9db56_42 1000000, check_dd381af9db56_42 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第四十三条　违反本条例第二十九条规定，危害或者损坏电信设施安全的，由省通信管理机构按照下列规定给予处罚，并依法赔偿电信设施产权人的损失；涉嫌犯罪的，移送司法机关处理：
（一）违反第一项至第五项规定，责令改正；拒不改正的，对个人处以二千元以上五千元以下罚款，对单位处以五万元以上十万元以下罚款。
（二）违反第六项至第八项规定，责令改正；情节严重的，处以二千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_dd381af9db56_43 := inBand 200000 500000
theorem rule_dd381af9db56_43 (fen : Nat) :
    check_dd381af9db56_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_dd381af9db56_43 199999, check_dd381af9db56_43 200000, check_dd381af9db56_43 500000, check_dd381af9db56_43 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第十四条　电力线路需跨（穿）越铁路、公路、桥梁、航道（水道）、水利工程设施的，应当符合有关规程规范和技术要求，并采取安全防护措施。工程实施前，电力设施建设单位应当依法向有关行政管理部门或者单位办理相关手续。有关行政管理部门和单位应当在法定时限内予以书面答复；没有法定时限的，应当在收到申请之日起二十日内答复；逾期未答复的，视为同意。
因电力线路穿越，给铁路、公路、桥梁、航道（水道）、水利工程设施造成损坏的，电力设施建设单位应当依据有关法律、法规给予补偿。除法律、法规规定外，相关方面不得因电力线路跨（穿）越上述设施收取费用。
日数余量 · 「二十日内」
-/
def check_6609f2a8cf6b_14 := remaining .day 20
theorem rule_6609f2a8cf6b_14 (used : Nat) :
    (∃ r : Int, check_6609f2a8cf6b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6609f2a8cf6b_14 .day 19, check_6609f2a8cf6b_14 .day 20, check_6609f2a8cf6b_14 .day 21, check_6609f2a8cf6b_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第二十八条　禁止在电力电缆通道附近和电力电缆通道保护区内从事下列行为：
（一）电力电缆通道两侧各50米以内，倾倒酸、碱、盐及其他有害化学物品；
（二）电力电缆通道两侧各2米内机械挖掘；
（三）在水底电力电缆保护区内抛锚、拖锚、炸鱼、挖掘。
禁止行为 · 「禁止在电力电缆通道附近和电力电缆通道保护区内从事下列行为：」
-/
def check_6609f2a8cf6b_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6609f2a8cf6b_28 (x1 x2 x3 : Bool) :
    check_6609f2a8cf6b_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6609f2a8cf6b_28, and_assoc]
example : (check_6609f2a8cf6b_28 false false false, check_6609f2a8cf6b_28 false false true, check_6609f2a8cf6b_28 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第四十条　电力设施突发事件发生后，电力设施所有人或者其委托的管理人应当立即启动本单位电力设施突发事件应急预案，并采取下列措施：\
（一）消除危险源，控制事故扩大；\
（二）对遭受破坏的电力设施进行抢修，排除障碍；
（三）其他应急措施。
电力设施突发事件发生后，电力设施所有人或者其委托的管理人应当采取相应安全技术措施，必要时可以采取砍伐树木、临时占用土地等措施排除障碍，并应当在排除障碍后三日内及时告知有关部门，按规定补办手续。给他人造成损失的，依法给予补偿。
日数余量 · 「三日内」
-/
def check_6609f2a8cf6b_40 := remaining .day 3
theorem rule_6609f2a8cf6b_40 (used : Nat) :
    (∃ r : Int, check_6609f2a8cf6b_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6609f2a8cf6b_40 .day 2, check_6609f2a8cf6b_40 .day 3, check_6609f2a8cf6b_40 .day 4, check_6609f2a8cf6b_40 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第四十四条　违反本条例第十八条、第二十五条、第二十六条、第二十七条、第二十八条、第二十九条、第三十一条第一款、第三十二条、第三十四条规定的，由电力行政主管部门责令改正；拒不改正的，处五百元以上一千元以下罚款；造成严重后果的，处一千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6609f2a8cf6b_44 := inBand 50000 100000
theorem rule_6609f2a8cf6b_44 (fen : Nat) :
    check_6609f2a8cf6b_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6609f2a8cf6b_44 49999, check_6609f2a8cf6b_44 50000, check_6609f2a8cf6b_44 100000, check_6609f2a8cf6b_44 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第四十五条　违反本条例第三十五条规定，在架空电力线路保护区内种植乔木的，由电力行政主管部门责令其所有者自行移植或者砍伐，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6609f2a8cf6b_45 := inBand 50000 500000
theorem rule_6609f2a8cf6b_45 (fen : Nat) :
    check_6609f2a8cf6b_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6609f2a8cf6b_45 49999, check_6609f2a8cf6b_45 50000, check_6609f2a8cf6b_45 500000, check_6609f2a8cf6b_45 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第四十七条　违反本条例第三十条规定，在架空电力线路保护区内钓鱼的，由电力行政主管部门责令改正；拒不改正的，对钓鱼者处五百元以上一千元以下罚款；在架空电力线路保护区内从事钓鱼经营活动的，由电力行政主管部门责令改正，对鱼塘所有人或者其管理人处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6609f2a8cf6b_47 := inBand 50000 100000
theorem rule_6609f2a8cf6b_47 (fen : Nat) :
    check_6609f2a8cf6b_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6609f2a8cf6b_47 49999, check_6609f2a8cf6b_47 50000, check_6609f2a8cf6b_47 100000, check_6609f2a8cf6b_47 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文
第十二条　电动车经设区的市、县（市）人民政府公安机关交通管理部门登记后，方可上道路行驶。
电动自行车所有人应当在购买车辆后三十日内申请办理非机动车登记；登记前临时上道路行驶的，应当携带购车发票和合格证书。办理电动自行车登记，不收取费用。
电动摩托车、低速电动车所有人应当按照有关法律、法规、规章的规定，申请办理机动车登记。
省人民政府公安机关交通管理部门应当建立电动车登记管理信息系统，提高信息化管理水平。
日数余量 · 「三十日内」
-/
def check_687c4032369b_12 := remaining .day 30
theorem rule_687c4032369b_12 (used : Nat) :
    (∃ r : Int, check_687c4032369b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_687c4032369b_12 .day 29, check_687c4032369b_12 .day 30, check_687c4032369b_12 .day 31, check_687c4032369b_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文
第三十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_687c4032369b_30 := reached 20230501
theorem rule_687c4032369b_30 (d : Nat) (h : check_687c4032369b_30 d) (later : Nat) (le : d ≤ later) :
    check_687c4032369b_30 later := reached_later h le
example : ¬ check_687c4032369b_30 20230430 ∧ check_687c4032369b_30 20230501 := by
  unfold check_687c4032369b_30 reached
  decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第十五条　电梯安装、改造、重大修理过程，应当经特种设备检验机构按照安全技术规范要求进行监督检验，未经监督检验或者经监督检验不合格的，电梯安装、改造、修理的施工单位不得交付使用，并应当采取措施禁止电梯投入使用。
电梯安装、改造、修理的施工单位应当在验收后三十日内将相关技术资料和文件移交电梯使用单位。
日数余量 · 「三十日内」
-/
def check_d706d33accc0_15 := remaining .day 30
theorem rule_d706d33accc0_15 (used : Nat) :
    (∃ r : Int, check_d706d33accc0_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d706d33accc0_15 .day 29, check_d706d33accc0_15 .day 30, check_d706d33accc0_15 .day 31, check_d706d33accc0_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第十九条　电梯使用单位应当使用取得许可生产并经检验合格的电梯，禁止使用国家明令淘汰和已经报废的电梯。
用于户外使用的电梯，应当符合高寒地区的气候条件，或者采取防寒措施，保证电梯安全运行。
电梯使用单位应当在电梯投入使用前或者投入使用后三十日内，向负责特种设备安全监督管理的部门办理使用登记；登记信息变化的，电梯使用单位应当及时办理变更手续。
日数余量 · 「三十日内」
-/
def check_d706d33accc0_19 := remaining .day 30
theorem rule_d706d33accc0_19 (used : Nat) :
    (∃ r : Int, check_d706d33accc0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d706d33accc0_19 .day 29, check_d706d33accc0_19 .day 30, check_d706d33accc0_19 .day 31, check_d706d33accc0_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第二十五条　电梯拟停用一年以上的，使用单位应当采取有效的保护措施，设置停用标志，并在停用后三十日内告知登记机关。
电梯重新启用时，使用单位应当自行检查，到登记机关办理启用手续；超过定期检验有效期的，应当按照定期检验的有关要求进行检验。
日数余量 · 「三十日内」
-/
def check_d706d33accc0_25 := remaining .day 30
theorem rule_d706d33accc0_25 (used : Nat) :
    (∃ r : Int, check_d706d33accc0_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d706d33accc0_25 .day 29, check_d706d33accc0_25 .day 30, check_d706d33accc0_25 .day 31, check_d706d33accc0_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第四十四条　电梯使用单位违反本条例规定，有下列情形之一的，由负责特种设备安全监督管理的部门予以处罚：
（一）电梯使用单位变更，原使用单位未按照规定将电梯安全技术档案完整移交给新使用单位的，责令限期改正；逾期未改正的，处一万元以上二万元以下罚款；
（二）未按照规定保证电梯紧急报警装置立即应答的，责令改正，处一万元以上二万元以下罚款；
（三）未按照规定保证电梯轿厢照明、机房等设施设备正常使用的，或者未按照规定张贴有效的电梯使用标志、安全使用说明、安全注意事项和警示标志以及应急救援电话号码等电梯安全相关信息的，责令限期改正；逾期未改正的,处一万元以上二万元以下罚款；
（四）电梯出现故障、停电、发生异常情况或者遇水灾、火灾、地震等突发性事件时，未按照规定对电梯是否困人进行确认的，处一万元以上二万元以下罚款；
（五）未按照规定在居民住宅小区内公示电梯最近一次维护保养信息的，责令限期改正；逾期未改正的，处一万元以上二万元以下罚款；
（六）未按照规定处理居民住宅小区电梯安全投诉的，责令限期改正；逾期未改正的，处一万元以上二万元以下罚款；
（七）发现乘客被困电梯后，未按照规定立即通知电梯维护保养单位现场救援的，处一万元以上二万元以下罚款。
任一情形 · 「电梯使用单位违反本条例规定，有下列情形之一的，由负责特种设备安全监督管理的部门予以处罚：」
-/
def check_d706d33accc0_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d706d33accc0_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d706d33accc0_44 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d706d33accc0_44, and_assoc]
example : (check_d706d33accc0_44 false false false false false false false, check_d706d33accc0_44 false false false false false false true, check_d706d33accc0_44 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第四十五条　电梯维护保养单位违反本条例规定，有下列情形之一的，由负责特种设备安全监督管理的部门责令停止违法行为，予以处罚；有违法所得的，没收违法所得：
（一）将电梯日常维护保养业务转包、分包或者变相转包、分包的，处一万元以上十万元以下罚款；
（二）未按照安全技术规范、相关标准、使用维护保养说明要求，制订电梯维护保养计划与方案的，处一万元罚款；
（三）未按照维护保养计划与方案进行维护保养的，未按规定对电梯至少每十五天进行一次日常维护保养的，每年度未至少进行一次自行检查的，处三万元以上十万元以下罚款；
（四）未如实记录电梯维护保养、故障和自行检查情况的，并未按规定对记录予以保存的，处二万元罚款；
（五）实施电梯维护保养和救援时，现场维护保养作业人员少于二人的，处一万元罚款；
（六）维护保养人员在实施维护保养期间未落实现场安全防护措施的，处一万元罚款；
（七）未设立二十四小时值班电话，在接到故障通知后未及时予以排除的，或者在接到电梯困人故障报告后，维保人员未按规定时限到达现场实施救援的，处二万元罚款；
（八）对在用电梯更换的电梯零部件不满足设计、使用要求，不具有产品质量合格证书，或者安全部件不具有型式试验证书的，处二万元罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d706d33accc0_45 := inBand 1000000 10000000
theorem rule_d706d33accc0_45 (fen : Nat) :
    check_d706d33accc0_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d706d33accc0_45 999999, check_d706d33accc0_45 1000000, check_d706d33accc0_45 10000000, check_d706d33accc0_45 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第四十六条　负责特种设备安全监督管理的部门及其工作人员违反本条例规定，有下列情形之一的,对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未依法对电梯生产、经营、使用、维护保养单位和特种设备检验机构实施监督检查的；
（二）在接到电梯制造、维护保养以及特种设备检验机构等单位的报告后，未采取必要的措施及时予以处理的；
（三）对接到的投诉、举报未及时受理的，属于本部门职责未及时进行核实、处理、答复的，不属于本部门职责未及时移送有权处理的部门，并未将移送情况告知投诉举报人的；
（四）其他滥用职权、玩忽职守、徇私舞弊情形。
任一情形 · 「负责特种设备安全监督管理的部门及其工作人员违反本条例规定，有下列情形之一的,对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_d706d33accc0_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d706d33accc0_46 (x1 x2 x3 x4 : Bool) :
    check_d706d33accc0_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d706d33accc0_46, and_assoc]
example : (check_d706d33accc0_46 false false false false, check_d706d33accc0_46 false false false true, check_d706d33accc0_46 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第十一条　设立畜禽定点屠宰厂（场）应当具备下列条件：
（一）有与屠宰规模相适应，水质符合国家规定标准的水源条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间、检验室以及畜禽屠宰设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定要求的检验设备、消毒设施以及符合环境保护要求的污染防治设施；
（六）有病害畜禽及畜禽产品无害化处理设施或者无害化处理委托协议；
（七）依法取得动物防疫条件合格证；
（八）法律、法规规定的其他条件。
全部条件 · 「设立畜禽定点屠宰厂（场）应当具备下列条件：」
-/
def check_3ad135230c5a_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_3ad135230c5a_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3ad135230c5a_11 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_3ad135230c5a_11, and_assoc]
example : (check_3ad135230c5a_11 true true true true true true true true, check_3ad135230c5a_11 true true true true true true true false, check_3ad135230c5a_11 false true true true true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第十五条　畜禽定点屠宰厂（场）变更生产地址的，应当依法重新申请畜禽定点屠宰证书；变更屠宰厂（场）名称、法定代表人（负责人）的，应当在市场监督管理部门办理变更登记手续后十五个工作日内，向原发证机关办理变更畜禽定点屠宰证书。
工作日数余量 · 「十五个工作日内」
-/
def check_3ad135230c5a_15 := remaining .workday 15
theorem rule_3ad135230c5a_15 (used : Nat) :
    (∃ r : Int, check_3ad135230c5a_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3ad135230c5a_15 .workday 14, check_3ad135230c5a_15 .workday 15, check_3ad135230c5a_15 .workday 16, check_3ad135230c5a_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第三十七条　违反本条例规定，未经定点从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
冒用或者使用伪造的畜禽定点屠宰证书或者标志牌的，依照前款规定处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3ad135230c5a_37 := inBand 5000000 10000000
theorem rule_3ad135230c5a_37 (fen : Nat) :
    check_3ad135230c5a_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3ad135230c5a_37 4999999, check_3ad135230c5a_37 5000000, check_3ad135230c5a_37 10000000, check_3ad135230c5a_37 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第三十八条　出借、转让畜禽定点屠宰证书或者标志牌的，由市（地）人民政府（行署）吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3ad135230c5a_38 := inBand 5000000 10000000
theorem rule_3ad135230c5a_38 (fen : Nat) :
    check_3ad135230c5a_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3ad135230c5a_38 4999999, check_3ad135230c5a_38 5000000, check_3ad135230c5a_38 10000000, check_3ad135230c5a_38 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第三十九条　违反本条例规定，为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3ad135230c5a_39 := inBand 5000000 10000000
theorem rule_3ad135230c5a_39 (fen : Nat) :
    check_3ad135230c5a_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3ad135230c5a_39 4999999, check_3ad135230c5a_39 5000000, check_3ad135230c5a_39 10000000, check_3ad135230c5a_39 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第四十条　违反本条例规定，畜禽定点屠宰厂（场）有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由市（地）人民政府（行署）吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌：
（一）未按照规定建立并遵守畜禽进厂（场）查验登记制度、生猪产品出厂（场）记录制度的；
（二）屠宰畜禽不遵守国家和本条例规定的操作规程、技术要求和畜禽屠宰质量管理规范以及消毒技术规范的；
（三）未按照规定建立并遵守肉品品质检验制度的；
（四）对经肉品品质检验不合格的畜禽产品，未按照国家有关规定处理并如实记录处理情况的；
（五）未如实记录其屠宰的畜禽来源和畜禽产品流向的；
（六）未建立或者实行畜禽屠宰信息报送制度的；
（七）未按照规定签订、保存委托屠宰协议的。
发生动物疫情时，对定点屠宰厂（场）违法行为的处罚，按照国家规定执行。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3ad135230c5a_40 := inBand 500000 5000000
theorem rule_3ad135230c5a_40 (fen : Nat) :
    check_3ad135230c5a_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3ad135230c5a_40 499999, check_3ad135230c5a_40 500000, check_3ad135230c5a_40 5000000, check_3ad135230c5a_40 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第四十二条　违反本条例规定，畜禽定点屠宰厂（场）出厂（场）未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由市（地）人民政府（行署）吊销畜禽定点屠宰证书，收回畜禽屠宰定点标志牌。按照国家规定可以处以拘留的，由公安机关依法决定。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_3ad135230c5a_42 := inBand 10000000 15000000
theorem rule_3ad135230c5a_42 (fen : Nat) :
    check_3ad135230c5a_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_3ad135230c5a_42 9999999, check_3ad135230c5a_42 10000000, check_3ad135230c5a_42 15000000, check_3ad135230c5a_42 15000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第四十三条　违反本条例规定，畜禽定点屠宰厂（场）出厂（场）种猪、晚阉猪和奶公牛犊产品未加盖专用检验标志的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，没收其产品，并处五千元以上一万元以下的罚款。
销售种猪、晚阉猪和奶公牛犊产品，未在销售场所以明示的方式告知消费者的，由市场监督管理部门责令改正；拒不改正的，没收其产品，并处一千元以上二千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3ad135230c5a_43 := inBand 500000 1000000
theorem rule_3ad135230c5a_43 (fen : Nat) :
    check_3ad135230c5a_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3ad135230c5a_43 499999, check_3ad135230c5a_43 500000, check_3ad135230c5a_43 1000000, check_3ad135230c5a_43 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第四十四条　违反本条例规定，运输畜禽产品未使用国家或者省规定的专用运载工具的，由县级以上人民政府农业农村主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_3ad135230c5a_44 := inBand 500000 2000000
theorem rule_3ad135230c5a_44 (fen : Nat) :
    check_3ad135230c5a_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3ad135230c5a_44 499999, check_3ad135230c5a_44 500000, check_3ad135230c5a_44 2000000, check_3ad135230c5a_44 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第四十五条　违反本条例规定，冒用、出租、出借畜禽定点屠宰厂（场）出具的肉品品质检验合格验讫印章、肉品品质检验合格证（标志）的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上一万元以下的罚款；有违法所得的，没收违法所得；伪造、变造或者买卖畜禽定点屠宰厂（场）出具的肉品品质检验合格验讫印章、肉品品质检验合格证（标志）的，由公安机关依据《中华人民共和国治安管理处罚法》进行处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3ad135230c5a_45 := inBand 500000 1000000
theorem rule_3ad135230c5a_45 (fen : Nat) :
    check_3ad135230c5a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3ad135230c5a_45 499999, check_3ad135230c5a_45 500000, check_3ad135230c5a_45 1000000, check_3ad135230c5a_45 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第五十一条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_3ad135230c5a_51 := reached 20220201
theorem rule_3ad135230c5a_51 (d : Nat) (h : check_3ad135230c5a_51 d) (later : Nat) (le : d ≤ later) :
    check_3ad135230c5a_51 later := reached_later h le
example : ¬ check_3ad135230c5a_51 20220131 ∧ check_3ad135230c5a_51 20220201 := by
  unfold check_3ad135230c5a_51 reached
  decide

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文
第五十二条　有下列情形之一的，由负有知识产权管理职责的部门予以从重处罚：
（一）知识产权侵权纠纷行政裁决、司法判决生效之日起五年内，侵权人以相同行为再次侵犯同一知识产权的；
（二）五年内实施两次以上商标侵权行为的；
（三）侵权行为危害国家安全、社会公共利益或者人身健康的。
任一情形 · 「有下列情形之一的，由负有知识产权管理职责的部门予以从重处罚：」
-/
def check_7035628d2f11_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7035628d2f11_52 (x1 x2 x3 : Bool) :
    check_7035628d2f11_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7035628d2f11_52, and_assoc]
example : (check_7035628d2f11_52 false false false, check_7035628d2f11_52 false false true, check_7035628d2f11_52 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文
第五十三条　本条例自2025年4月26日起施行。
施行日 · 「本条例自2025年4月26日起施行。」
-/
def check_7035628d2f11_53 := reached 20250426
theorem rule_7035628d2f11_53 (d : Nat) (h : check_7035628d2f11_53 d) (later : Nat) (le : d ≤ later) :
    check_7035628d2f11_53 later := reached_later h le
example : ¬ check_7035628d2f11_53 20250425 ∧ check_7035628d2f11_53 20250426 := by
  unfold check_7035628d2f11_53 reached
  decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第八条　油气勘探开发单位在区域开发施工作业前，应当根据国家和省有关规定，对钻井、试油等作业污染物排放进行申报登记，并按规定提供必要的资料。
油气勘探开发单位排放污染物情况需要作重大改变或者发生紧急重大改变的，应当在改变前或者改变后的三日内履行变更申报手续。
日数余量 · 「三日内」
-/
def check_e1b3c5ba3ab0_8 := remaining .day 3
theorem rule_e1b3c5ba3ab0_8 (used : Nat) :
    (∃ r : Int, check_e1b3c5ba3ab0_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e1b3c5ba3ab0_8 .day 2, check_e1b3c5ba3ab0_8 .day 3, check_e1b3c5ba3ab0_8 .day 4, check_e1b3c5ba3ab0_8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第十条　油气勘探开发单位应当保证污染防治设施的正常使用。有下列情形之一的，应当报所在地环保部门审查批准：
（一）暂时停止运行的；
（二）改造、更新的；
（三）拆除或者闲置的。
环保部门自接到报告之日起，应当在七日内作出批复。逾期未批复的，视为同意。
因停电、设备损坏等突发原因导致污染防治设施停止运行的，应当立即向所在地环保部门报告。环保部门应当及时赶赴现场，监督油气勘探开发单位采取有效措施恢复设施运行。
日数余量 · 「七日内」
-/
def check_e1b3c5ba3ab0_10 := remaining .day 7
theorem rule_e1b3c5ba3ab0_10 (used : Nat) :
    (∃ r : Int, check_e1b3c5ba3ab0_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e1b3c5ba3ab0_10 .day 6, check_e1b3c5ba3ab0_10 .day 7, check_e1b3c5ba3ab0_10 .day 8, check_e1b3c5ba3ab0_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第二十六条　油气勘探开发单位应当加强油气运输管线和油气储存设备的巡查、检测、维修，采取有效的防腐、防裂等措施，防止渗漏、溢流事故发生。
发生井喷、管道破裂、穿孔等突发性事件，或者因盗窃事件致使原油泄漏的，应当采取应急措施，排除故障，防止污染面积扩大；落地污油污物应当在排除故障后五日内予以清除，居民区内污油污物应当在二日内清除，清除时不得扩大污染面积。
日数余量 · 「五日内」
-/
def check_e1b3c5ba3ab0_26 := remaining .day 5
theorem rule_e1b3c5ba3ab0_26 (used : Nat) :
    (∃ r : Int, check_e1b3c5ba3ab0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e1b3c5ba3ab0_26 .day 4, check_e1b3c5ba3ab0_26 .day 5, check_e1b3c5ba3ab0_26 .day 6, check_e1b3c5ba3ab0_26 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第二十八条　禁止任何单位和个人从事下列行为：
（一）非法炼油；
（二）为非法炼油提供原料、设备、厂房等；
（三）非法运输、收购、储存、销售原油及非法炼油产品。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_e1b3c5ba3ab0_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e1b3c5ba3ab0_28 (x1 x2 x3 : Bool) :
    check_e1b3c5ba3ab0_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e1b3c5ba3ab0_28, and_assoc]
example : (check_e1b3c5ba3ab0_28 false false false, check_e1b3c5ba3ab0_28 false false true, check_e1b3c5ba3ab0_28 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第三十六条　违反本条例第十条、第十六条、第十七条第一款和第二款、第十九条、第二十三条第二款规定的，由环保部门责令停止违法行为，限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e1b3c5ba3ab0_36 := inBand 1000000 3000000
theorem rule_e1b3c5ba3ab0_36 (fen : Nat) :
    check_e1b3c5ba3ab0_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e1b3c5ba3ab0_36 999999, check_e1b3c5ba3ab0_36 1000000, check_e1b3c5ba3ab0_36 3000000, check_e1b3c5ba3ab0_36 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第四十一条　违反本条例规定，有下列行为之一的，由环保部门责令停止违法行为，限期改正；逾期未改正的，处以一万元以上五万元以下罚款：
（一）随意排放废弃钻井液、废水、岩屑、污油的；
（二）随意排放井下作业和测试时产生的废液、废水的；
（三）随意排放油气集输过程中产生的废水和油沙、污泥的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e1b3c5ba3ab0_41 := inBand 1000000 5000000
theorem rule_e1b3c5ba3ab0_41 (fen : Nat) :
    check_e1b3c5ba3ab0_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e1b3c5ba3ab0_41 999999, check_e1b3c5ba3ab0_41 1000000, check_e1b3c5ba3ab0_41 5000000, check_e1b3c5ba3ab0_41 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
