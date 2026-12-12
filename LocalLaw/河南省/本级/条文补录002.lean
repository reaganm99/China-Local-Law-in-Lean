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

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第六十六条　违反本条例第十八条第一款、第二款规定，有下列情形之一，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治：
（一）未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门监控设备联网，并保证监测设备正常运行的；
（二）未按照规定开展大气污染物监测，并保存监测数据的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_770015c23e98_66 := inBand 2000000 20000000
theorem rule_770015c23e98_66 (fen : Nat) :
    check_770015c23e98_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_770015c23e98_66 1999999, check_770015c23e98_66 2000000, check_770015c23e98_66 20000000, check_770015c23e98_66 20000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第六十七条　有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）违反本条例第三十四条规定，排污单位未按照规定对不经过大气污染物排放口集中排放的大气污染物采取必要的污染防治措施的；
（二）违反本条例第三十五条规定，石化、重点有机化工等企业对无组织排放挥发性有机物废气未进行收集和有效处理，对有组织排放挥发性有机物废气未进行回收利用或者催化燃烧、热力焚烧的；
（三）违反本条例第三十六条第二款规定，在人口密集区域和其他需要特殊保护的区域及其周边，新建、改建和扩建石化、焦化、制药、油漆、塑料、橡胶、造纸、饲料等生产项目的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_770015c23e98_67 := inBand 2000000 20000000
theorem rule_770015c23e98_67 (fen : Nat) :
    check_770015c23e98_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_770015c23e98_67 1999999, check_770015c23e98_67 2000000, check_770015c23e98_67 20000000, check_770015c23e98_67 20000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第六十八条　有下列行为之一的，由生态环境主管部门或者其他负有监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治：
（一）违反本条例第三十六条第一款规定，向大气排放恶臭气体的排污单位以及垃圾处置场、污水处理厂，未按照规定设置合理防护距离，未安装净化装置或者采取其他措施有效防止恶臭气体排放的；
（二）违反本条例第三十六条第二款规定，在人口密集区和其他需要特殊保护的区域及其周边从事产生恶臭气体的生产经营活动的；
（三）违反本条例第三十七条规定，向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施运营单位，未按照规定采取有利于减少污染物排放的技术方法和工艺，配备净化装置并保持正常运行的；
（四）违反本条例第三十八条规定，未建立科学有效的回收利用和安全处置制度，随意排放、抛洒或者丢弃消耗臭氧层物质的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_770015c23e98_68 := inBand 2000000 10000000
theorem rule_770015c23e98_68 (fen : Nat) :
    check_770015c23e98_68 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_770015c23e98_68 1999999, check_770015c23e98_68 2000000, check_770015c23e98_68 10000000, check_770015c23e98_68 10000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十一条　违反本条例第四十七条规定，房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场未按照规定采取扬尘防治措施的，由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_770015c23e98_71 := inBand 2000000 10000000
theorem rule_770015c23e98_71 (fen : Nat) :
    check_770015c23e98_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_770015c23e98_71 1999999, check_770015c23e98_71 2000000, check_770015c23e98_71 10000000, check_770015c23e98_71 10000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十二条　违反本条例第四十八条规定，建设工程监理单位未将扬尘污染防治纳入工程监理细则；对发现的扬尘污染行为，未及时要求施工单位改正，并报告建设单位及有关主管部门的，由住房城乡建设、交通运输、水行政等扬尘监督管理部门按照职责分工，责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_770015c23e98_72 := inBand 1000000 5000000
theorem rule_770015c23e98_72 (fen : Nat) :
    check_770015c23e98_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_770015c23e98_72 999999, check_770015c23e98_72 1000000, check_770015c23e98_72 5000000, check_770015c23e98_72 5000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十三条　违反本条例第四十九条规定，矿产资源开采和加工企业未按照规定采取抑尘措施和落实矿山地质环境恢复治理有关规定的，由生态环境主管部门、自然资源主管部门依法按照各自职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_770015c23e98_73 := inBand 1000000 10000000
theorem rule_770015c23e98_73 (fen : Nat) :
    check_770015c23e98_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_770015c23e98_73 999999, check_770015c23e98_73 1000000, check_770015c23e98_73 10000000, check_770015c23e98_73 10000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十四条　违反本条例第五十条规定，有下列情形之一，由生态环境等部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未依法采取相应的围挡、覆盖、喷淋等抑尘措施的；
（三）装卸物料未采取密闭或者喷淋等抑尘措施，输送的物料未在装料、卸料处配备吸尘、喷淋等防尘设施的；
（四）码头、矿山、填埋场和消纳场，未按照相关标准和要求采取抑尘措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_770015c23e98_74 := inBand 1000000 10000000
theorem rule_770015c23e98_74 (fen : Nat) :
    check_770015c23e98_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_770015c23e98_74 999999, check_770015c23e98_74 1000000, check_770015c23e98_74 10000000, check_770015c23e98_74 10000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十六条　违反本条例第五十五条规定，在人口集中地区和其他依法需要特殊保护的区域焚烧电子废弃物、油毡、橡胶、塑料、皮革、沥青、垃圾等产生有毒有害烟尘和恶臭气体的物质的，由县级以上人民政府确定的监督管理部门责令改正，对单位处二万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_770015c23e98_76 := inBand 2000000 10000000
theorem rule_770015c23e98_76 (fen : Nat) :
    check_770015c23e98_76 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_770015c23e98_76 1999999, check_770015c23e98_76 2000000, check_770015c23e98_76 10000000, check_770015c23e98_76 10000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十七条　各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：
（一）对挂牌督办的重大大气环境违法案件和突出大气污染问题处置不力，造成严重社会影响的；
（二）违法审批环境影响评价文件和核发排污许可证的；
（三）应当依法公开大气环境信息而未公开的；
（四）篡改、伪造或者指使篡改、伪造监测数据的；
（五）截留、挪用大气污染防治专项资金的；
（六）未依法履行大气污染防治监督管理职责的；
（七）未依法查处大气污染违法行为的；
（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：」
-/
def check_770015c23e98_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_770015c23e98_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_770015c23e98_77 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_770015c23e98_77, and_assoc]
example : (check_770015c23e98_77 false false false false false false false false, check_770015c23e98_77 false false false false false false false true, check_770015c23e98_77 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第十三条　失业保险登记实行属地管理。用人单位在登记管理机关办理登记时同步办理失业保险登记。
用人单位的失业保险登记事项发生变更或者用人单位依法终止的，应当自变更或者终止之日起三十日内向社会保险经办机构办理变更或者注销失业保险登记。用人单位注销失业保险登记的，应当先结清欠缴的失业保险费、滞纳金、罚款。
社会保险经办机构应当及时向税务机关提供用人单位失业保险登记、变更登记、注销登记情况。
日数余量 · 「自变更或者终止之日起三十日内」
-/
def check_7cb307de9bd4_13 := remaining .day 30
theorem rule_7cb307de9bd4_13 (used : Nat) :
    (∃ r : Int, check_7cb307de9bd4_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7cb307de9bd4_13 .day 29, check_7cb307de9bd4_13 .day 30, check_7cb307de9bd4_13 .day 31, check_7cb307de9bd4_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第三十七条　用人单位不办理失业保险登记的，由人力资源社会保障部门责令限期改正；逾期不改正的，对用人单位处应缴失业保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_7cb307de9bd4_37 := inBand 50000 300000
theorem rule_7cb307de9bd4_37 (fen : Nat) :
    check_7cb307de9bd4_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_7cb307de9bd4_37 49999, check_7cb307de9bd4_37 50000, check_7cb307de9bd4_37 300000, check_7cb307de9bd4_37 300001) =
    (false, true, true, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第二十五条　有下列情形之一的，生产经营单位应当进行专项安全风险研判和事故隐患排查：
（一）有关安全生产的法律、法规、规章发布或者修改后安全生产标准发生变化；
（二）作业条件、设备设施、工艺技术改变；
（三）复工复产、发生事故或者险情；
（四）汛期、极端或者异常天气、重大节假日、大型活动；
（五）应当进行专项安全风险研判和事故隐患排查的其他情况。
任一情形 · 「有下列情形之一的，生产经营单位应当进行专项安全风险研判和事故隐患排查：」
-/
def check_7112b0c8b543_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7112b0c8b543_25 (x1 x2 x3 x4 x5 : Bool) :
    check_7112b0c8b543_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7112b0c8b543_25, and_assoc]
example : (check_7112b0c8b543_25 false false false false false, check_7112b0c8b543_25 false false false false true, check_7112b0c8b543_25 true false false false false) =
    (false, true, true) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第五十五条　生产经营单位有下列行为之一的，责令限期改正，处二万元以上十万元以下的罚款;逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未按照规定设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的;
（二）矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸、废弃处置以及使用危险物品的数量构成重大危险源的单位的主要负责人或者安全生产管理人员未按照有关规定经考核合格的;
（三）未按照规定对从业人员、被派遣劳动者、实习学生进行安全生产教育和培训的；
（四）未按照规定告知作业场所、工作岗位存在的危险、危害因素及防范和应急措施等有关安全生产事项的；
（五）未如实记录安全生产教育和培训情况的；
（六）未按照规定制定生产安全事故应急救援预案、建立应急救援组织、配备必要的应急救援物资装备、设置紧急避险救生设施的；
（七）未开展应急预案培训或者定期组织应急预案演练的;
（八）矿山、金属冶炼、建筑施工、危险物品的生产、经营、储存、装卸单位有关负责人未执行现场带班制度的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7112b0c8b543_55 := inBand 2000000 10000000
theorem rule_7112b0c8b543_55 (fen : Nat) :
    check_7112b0c8b543_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7112b0c8b543_55 1999999, check_7112b0c8b543_55 2000000, check_7112b0c8b543_55 10000000, check_7112b0c8b543_55 10000001) =
    (false, true, true, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第五十六条　生产经营单位的主要负责人未履行本条例规定的安全生产管理职责的，责令限期改正，处二万元以上五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，责令生产经营单位停产停业整顿。
生产经营单位的主要负责人有前款违法行为，导致发生生产安全事故的，给予撤职处分;构成犯罪的，依照刑法有关规定追究刑事责任。
生产经营单位的主要负责人依照前款规定受刑事处罚或者撤职处分的，自刑罚执行完毕或者受处分之日起，五年内不得担任任何生产经营单位的主要负责人;对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_7112b0c8b543_56 := inBand 2000000 5000000
theorem rule_7112b0c8b543_56 (fen : Nat) :
    check_7112b0c8b543_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7112b0c8b543_56 1999999, check_7112b0c8b543_56 2000000, check_7112b0c8b543_56 5000000, check_7112b0c8b543_56 5000001) =
    (false, true, true, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第五十八条　生产经营单位有下列行为之一的，责令限期改正，处一万元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款；逾期未改正的，责令停产停业整顿；构成犯罪的，依照刑法有关规定追究刑事责任：
（一）生产经营单位的生产区域、生活区域、储存区域之间的安全距离以及周边防护安全距离不符合国家标准或者行业标准的；
（二）生产经营场所未按照规定设置安全出口和应急疏散通道，或者有占用、锁闭、封堵疏散通道、安全出口、消防车通道行为的；
（三）人员密集场所的经营管理单位未采取播放安全告知、张贴安全须知或者设置安全警示标志等方式进行安全提示的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7112b0c8b543_58 := inBand 1000000 5000000
theorem rule_7112b0c8b543_58 (fen : Nat) :
    check_7112b0c8b543_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7112b0c8b543_58 999999, check_7112b0c8b543_58 1000000, check_7112b0c8b543_58 5000000, check_7112b0c8b543_58 5000001) =
    (false, true, true, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第六十条　生产经营单位有下列行为之一的，责令限期改正，处一万元以上五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；情节严重的，责令停产停业整顿；构成犯罪的，依照刑法有关规定追究刑事责任：
（一）未为从业人员提供符合国家标准或者行业标准的劳动防护用品或者以货币等形式替代发放劳动防护用品的；
（二）未在有较大危险因素的生产经营场所和有关设施、设备上设置明显的安全警示标志的；
（三）安全设备以及相关设施不符合国家标准或者行业标准的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7112b0c8b543_60 := inBand 1000000 5000000
theorem rule_7112b0c8b543_60 (fen : Nat) :
    check_7112b0c8b543_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7112b0c8b543_60 999999, check_7112b0c8b543_60 1000000, check_7112b0c8b543_60 5000000, check_7112b0c8b543_60 5000001) =
    (false, true, true, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第六十一条　生产经营单位有下列行为之一的，责令限期改正，处二万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依照刑法有关规定追究刑事责任：
（一）未落实重大危险源监测监控管理责任的；
（二）进行爆破、吊装、动火、临时用电以及国家规定的其他危险作业，未落实有关安全措施的；
（三）未建立实施安全生产风险分级管控和事故隐患排查治理制度的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7112b0c8b543_61 := inBand 2000000 10000000
theorem rule_7112b0c8b543_61 (fen : Nat) :
    check_7112b0c8b543_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7112b0c8b543_61 1999999, check_7112b0c8b543_61 2000000, check_7112b0c8b543_61 10000000, check_7112b0c8b543_61 10000001) =
    (false, true, true, false) := by decide

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文
第十五条　在安阳殷墟保护范围和建设控制地带内，禁止下列行为：
（一）刻划、涂污、损坏文物；
（二）损坏文物保护设施；
（三）擅自移动、拆除保护标志和界桩；
（四）擅自打井、深翻土地、平整土丘、种植危害安阳殷墟安全的植物；
（五）毁林、擅自开挖沟渠池塘、采砂、取土；
（六）建设污染安阳殷墟及其环境的设施或者违规排放污染物；
（七）其他影响安阳殷墟安全及其环境的行为。
禁止行为 · 「在安阳殷墟保护范围和建设控制地带内，禁止下列行为：」
-/
def check_76fb7f13717f_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_76fb7f13717f_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_76fb7f13717f_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_76fb7f13717f_15, and_assoc]
example : (check_76fb7f13717f_15 false false false false false false false, check_76fb7f13717f_15 false false false false false false true, check_76fb7f13717f_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第十一条　申请开展宗教教育培训，应当具备下列条件：
（一）有举办宗教教育培训的传统和宗旨；
（二）有固定的能够满足教育培训要求的场地；
（三）有合格的授课人员；
（四）有合法必要的资金；
（五）有管理组织和负责人，有健全的管理制度。
全部条件 · 「申请开展宗教教育培训，应当具备下列条件：」
-/
def check_8ac7202f8442_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8ac7202f8442_11 (x1 x2 x3 x4 x5 : Bool) :
    check_8ac7202f8442_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8ac7202f8442_11, and_assoc]
example : (check_8ac7202f8442_11 true true true true true, check_8ac7202f8442_11 true true true true false, check_8ac7202f8442_11 false true true true true) =
    (true, false, false) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第二十一条　宗教活动场所有下列情形之一的，由登记管理机关依法撤销或者注销登记：
（一）因自养困难或者缺乏宗教教职人员，无法举办集体宗教活动的；
（二）自取得《宗教活动场所登记证》之日起一年内未开展活动的；
（三）当地信教公民参加集体宗教活动的实际需求发生变化，已不具备设立宗教活动场所条件的。
任一情形 · 「宗教活动场所有下列情形之一的，由登记管理机关依法撤销或者注销登记：」
-/
def check_8ac7202f8442_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ac7202f8442_21 (x1 x2 x3 : Bool) :
    check_8ac7202f8442_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ac7202f8442_21, and_assoc]
example : (check_8ac7202f8442_21 false false false, check_8ac7202f8442_21 false false true, check_8ac7202f8442_21 true false false) =
    (false, true, true) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第六十四条　有下列情形之一的，由自然资源、住房城乡建设等有关部门或者有关乡镇人民政府、风景名胜区管理机构，按照职责权限依法予以处理：
（一）违反国土空间规划、未办理有关手续进行宗教活动场所建设的；
（二）经审批的宗教活动场所在建设过程中擅自更改建设规划、扩大建设规模、改变建筑风格的；
（三）未办理有关手续在宗教活动场所内改建或者新建建筑物的。
任一情形 · 「有下列情形之一的，由自然资源、住房城乡建设等有关部门或者有关乡镇人民政府、风景名胜区管理机构，按照职责权限依法予以处理：」
-/
def check_8ac7202f8442_64 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ac7202f8442_64 (x1 x2 x3 : Bool) :
    check_8ac7202f8442_64 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ac7202f8442_64, and_assoc]
example : (check_8ac7202f8442_64 false false false, check_8ac7202f8442_64 false false true, check_8ac7202f8442_64 true false false) =
    (false, true, true) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第六十六条　在公共场所散发宗教类出版物、印刷品或者音像制品等的，由人民政府宗教事务部门责令改正，可以处五百元以上三千元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。乡镇人民政府、街道办事处或者相关单位发现违反本条例第四十五条第四款规定的行为，应当予以劝阻，并及时向人民政府宗教事务部门报告。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_8ac7202f8442_66 := inBand 50000 300000
theorem rule_8ac7202f8442_66 (fen : Nat) :
    check_8ac7202f8442_66 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_8ac7202f8442_66 49999, check_8ac7202f8442_66 50000, check_8ac7202f8442_66 300000, check_8ac7202f8442_66 300001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文
第二十九条　有下列行为之一的，由县级以上人民防空主管部门对当事人给予警告，并责令限期改正违法行为，可按照下列规定并处罚款；造成损失的，当事人应当依法赔偿损失：
（一）侵占人民防空工程，面积不足一百平方米的，对个人处以一千元以上二千元以下罚款，对单位处以一万元以上二万元以下罚款；面积在一百平方米以上的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款。
（二）不按照国家规定的防护标准和质量标准修建人民防空工程的，处以一万元以上五万元以下罚款。
（三）违反国家规定，改变人民防空工程的主体结构，拆除人民防空工程设备设施或者采用其他方法危害人民防空工程的安全和使用效能的，对个人处以一千元以上三千元以下罚款，对单位处以一万元以上五万元以下罚款。
（四）拆除人民防空工程后拒不补建，面积不足一百平方米的，对个人处以二千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；面积在一百平方米以上的，对个人处以三千元以上五千元以下罚款。对单位处以三万元以上五万元以下罚款。
（五）占用人民防空通信专用频率、使用与防空警报相同的音响信号或者擅自拆除人民防空通信、警报设施的，对个人处以二千元以上三千元以下罚款，情节严重的，处以三千元以上五千元以下罚款；对单位处以一万元以上三万元以下罚款，情节严重的，处以三万元以上五万元以下罚款。
（六）阻挠安装人民防空通信、警报设施，拒不改正的，对个人处以二千元以上五千元以下罚款，对单位处以一万元以上五万元以下罚款。
（七）向人民防空工程内排入废水、废气或者倾倒废弃物的，对个人处以三百元以上一千元以下的罚款，情节严重的，处以二千元以上三千元以下罚款；对单位处以五千元以上一万元以下罚款，情节严重的，处以一万元以上五万元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_d12e171e09d9_29 := inBand 100000 200000
theorem rule_d12e171e09d9_29 (fen : Nat) :
    check_d12e171e09d9_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_d12e171e09d9_29 99999, check_d12e171e09d9_29 100000, check_d12e171e09d9_29 200000, check_d12e171e09d9_29 200001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第十七条　地方各级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照《选举法》重新确定。
依照前款规定重新确定设区的市和县级人民代表大会代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案；重新确定乡级人民代表大会代表名额的，设区的市人民代表大会常务委员会应当在二十日内将重新确定代表名额的情况报省人民代表大会常务委员会备案，省人民代表大会常务委员会应当在十日内将变动情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_e172c3ca7463_17 := remaining .day 30
theorem rule_e172c3ca7463_17 (used : Nat) :
    (∃ r : Int, check_e172c3ca7463_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e172c3ca7463_17 .day 29, check_e172c3ca7463_17 .day 30, check_e172c3ca7463_17 .day 31, check_e172c3ca7463_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第五十七条　对于选举中涉嫌违法行为的，选民可以向本级或者上一级选举委员会或者人民代表大会常务委员会检举、控告，选举委员会或者人民代表大会常务委员会在收到检举、控告后，应当在三个工作日内完成受理审查工作，及时依法调查处理。
对于选举中涉嫌违法行为的，选民可以直接向公安机关检举、控告，公安机关在收到检举、控告后，应当在三个工作日内完成受理审查工作，及时依法调查处理。
对于国家工作人员在选举中涉嫌违法行为的，选民可以直接向监察机关检举、控告，监察机关在收到检举、控告后，应当在五个工作日内完成受理审查工作，及时依法调查处理。
检举、控告经查证属实的，受理机关可以按照规定对检举控告人予以奖励。
工作日数余量 · 「五个工作日内」
-/
def check_e172c3ca7463_57 := remaining .workday 5
theorem rule_e172c3ca7463_57 (used : Nat) :
    (∃ r : Int, check_e172c3ca7463_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e172c3ca7463_57 .workday 4, check_e172c3ca7463_57 .workday 5, check_e172c3ca7463_57 .workday 6, check_e172c3ca7463_57 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第二十二条　农产品生产中禁止下列行为：
（一）使用国家禁止的农业投入品及其他物质；
（二）超标准、超范围使用国家限制的农业投入品；
（三）非法使用有毒有害物质生产、处理农产品；
（四）收获、屠宰、捕捞未达到安全间隔期、休药期的农产品；
（五）在特定农产品禁止生产区内生产禁止生产的农产品；
（六）法律、法规禁止的其他行为。
禁止行为 · 「农产品生产中禁止下列行为：」
-/
def check_b94ffa642ef2_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b94ffa642ef2_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b94ffa642ef2_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b94ffa642ef2_22, and_assoc]
example : (check_b94ffa642ef2_22 false false false false false false, check_b94ffa642ef2_22 false false false false false true, check_b94ffa642ef2_22 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十条　违反本办法第十四条规定，擅自变更无公害农产品、绿色食品、有机农产品标志证书，或者伪造、冒用、转让、超范围使用无公害农产品、绿色食品、有机农产品标志和农产品地理标志的，由县级以上人民政府农产品质量安全监督管理部门责令改正，没收违法所得，并处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b94ffa642ef2_40 := inBand 200000 2000000
theorem rule_b94ffa642ef2_40 (fen : Nat) :
    check_b94ffa642ef2_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b94ffa642ef2_40 199999, check_b94ffa642ef2_40 200000, check_b94ffa642ef2_40 2000000, check_b94ffa642ef2_40 2000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十一条　违反本办法第二十条规定，农业投入品销售者伪造或者未按照规定建立、保存农业投入品购销记录的，由县级以上人民政府农产品质量安全监督管理部门责令改正，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b94ffa642ef2_41 := inBand 50000 200000
theorem rule_b94ffa642ef2_41 (fen : Nat) :
    check_b94ffa642ef2_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b94ffa642ef2_41 49999, check_b94ffa642ef2_41 50000, check_b94ffa642ef2_41 200000, check_b94ffa642ef2_41 200001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十二条　违反本办法第二十二条第（一）、（二）项规定的，按照法律、行政法规的有关规定处罚。违反本办法第二十二条（三）、（四）、（五）、（六）项规定的，由县级以上人民政府农产品质量安全监督管理部门责令停止违法行为，对农产品进行无害化处理或者销毁，并没收其违禁农业投入品，对个人可并处五百元以上二千元以下罚款；对农产品生产企业、农民专业合作经济组织可并处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b94ffa642ef2_42 := inBand 50000 200000
theorem rule_b94ffa642ef2_42 (fen : Nat) :
    check_b94ffa642ef2_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b94ffa642ef2_42 49999, check_b94ffa642ef2_42 50000, check_b94ffa642ef2_42 200000, check_b94ffa642ef2_42 200001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十三条　违反本办法第二十八条规定，农产品销售企业和农产品批发经营者未建立或未按照规定保存购销台账的，由县级以上人民政府工商行政管理部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b94ffa642ef2_43 := inBand 50000 200000
theorem rule_b94ffa642ef2_43 (fen : Nat) :
    check_b94ffa642ef2_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b94ffa642ef2_43 49999, check_b94ffa642ef2_43 50000, check_b94ffa642ef2_43 200000, check_b94ffa642ef2_43 200001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十四条　违反本办法第二十九条、第三十条第一款的规定，销售的农产品未按照规定进行包装、标识的，责令限期改正；逾期不改正的，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b94ffa642ef2_44 := inBand 20000 200000
theorem rule_b94ffa642ef2_44 (fen : Nat) :
    check_b94ffa642ef2_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b94ffa642ef2_44 19999, check_b94ffa642ef2_44 20000, check_b94ffa642ef2_44 200000, check_b94ffa642ef2_44 200001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十五条　农产品生产企业、销售企业、农民专业合作经济组织及农产品批发市场中销售的农产品，有本办法第三十二条第（一）项至第（三）项或者第（五）项所列情形之一的，责令停止销售，追回已经销售的农产品，对违法销售的农产品进行无害化处理或者予以监督销毁；没收违法所得，并处二千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b94ffa642ef2_45 := inBand 200000 2000000
theorem rule_b94ffa642ef2_45 (fen : Nat) :
    check_b94ffa642ef2_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b94ffa642ef2_45 199999, check_b94ffa642ef2_45 200000, check_b94ffa642ef2_45 2000000, check_b94ffa642ef2_45 2000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第四十六条　违反本办法第三十二条第（四）项规定，使用保鲜剂、防腐剂、添加剂等材料不符合国家有关强制性的技术规范的，责令停止销售，对被污染的农产品进行无害化处理，对不能进行无害化处理的予以监督销毁；没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b94ffa642ef2_46 := inBand 200000 2000000
theorem rule_b94ffa642ef2_46 (fen : Nat) :
    check_b94ffa642ef2_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b94ffa642ef2_46 199999, check_b94ffa642ef2_46 200000, check_b94ffa642ef2_46 2000000, check_b94ffa642ef2_46 2000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文
第三十九条　违反本办法第三十二条规定，为从事屠宰、加工、贮存、经营染疫或者病死动物和动物产品者提供场所的，由动物防疫监督机构没收违法所得，并处违法所得5倍以下的罚款，没有违法所得的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_7cfaf9c5b680_39 := inBand 200000 500000
theorem rule_7cfaf9c5b680_39 (fen : Nat) :
    check_7cfaf9c5b680_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7cfaf9c5b680_39 199999, check_7cfaf9c5b680_39 200000, check_7cfaf9c5b680_39 500000, check_7cfaf9c5b680_39 500001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第四十一条　违反本办法第十九条、第二十条规定，机动车租赁、二手机动车交易业务经营者、服务提供者未按规定对客户身份进行查验，或者对身份不明、拒绝身份查验的客户提供服务的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0534e4eb8b9b_41 := inBand 10000000 50000000
theorem rule_0534e4eb8b9b_41 (fen : Nat) :
    check_0534e4eb8b9b_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0534e4eb8b9b_41 9999999, check_0534e4eb8b9b_41 10000000, check_0534e4eb8b9b_41 50000000, check_0534e4eb8b9b_41 50000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第四十二条　违反本办法第二十三条规定，民用无人驾驶航空器系统生产者未按照国家规定为其生产的无人驾驶航空器设置唯一产品识别码的，由县级以上人民政府工业和信息化主管部门责令改正，没收违法所得，并处三万元以上三十万元以下罚款；拒不改正的，责令停业整顿。
民用无人驾驶航空器未经实名登记实施飞行活动的，由公安机关责令改正，可以处二百元以下罚款；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_0534e4eb8b9b_42 := inBand 3000000 30000000
theorem rule_0534e4eb8b9b_42 (fen : Nat) :
    check_0534e4eb8b9b_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_0534e4eb8b9b_42 2999999, check_0534e4eb8b9b_42 3000000, check_0534e4eb8b9b_42 30000000, check_0534e4eb8b9b_42 30000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第四十四条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_0534e4eb8b9b_44 := reached 20240101
theorem rule_0534e4eb8b9b_44 (d : Nat) (h : check_0534e4eb8b9b_44 d) (later : Nat) (le : d ≤ later) :
    check_0534e4eb8b9b_44 later := reached_later h le
example : ¬ check_0534e4eb8b9b_44 20231231 ∧ check_0534e4eb8b9b_44 20240101 := by
  unfold check_0534e4eb8b9b_44 reached
  decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文
第七条　对台湾同胞投资者的投资不实行国有化和征收。在特殊情况下，根据社会公共利益需要必须征收的，经省人民政府批准，依照法律程序征收，并根据资产评估机构的评估价格，给予相应的补偿。
补偿款额的利息，从实施征收之日起计算。征收方应在实施征收之日起九十日内付清补偿本金和利息。
日数余量 · 「九十日内」
-/
def check_2ff30bc3e53e_7 := remaining .day 90
theorem rule_2ff30bc3e53e_7 (used : Nat) :
    (∃ r : Int, check_2ff30bc3e53e_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_2ff30bc3e53e_7 .day 89, check_2ff30bc3e53e_7 .day 90, check_2ff30bc3e53e_7 .day 91, check_2ff30bc3e53e_7 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文
第二十二条　县级以上人民政府台湾事务主管部门、对外经济贸易等有关主管部门负责台湾同胞投资者的投诉事项。其职责是：对投诉事项进行调查；组织、协调有关部门处理投诉事项；对侵害台湾同胞投资者合法权益的行政行为，有权建议有关部门对其负责人和直接责任人员追究行政责任；对重大事件，向同级人民政府或上级主管部门提出处理建议。
受理投诉的主管部门应在收到投诉状后的三十日内处理完毕。限期内不能处理完毕需延期处理的，应向投诉人说明情况。延期处理不得超过三十日。
日数余量 · 「三十日内」
-/
def check_2ff30bc3e53e_22 := remaining .day 30
theorem rule_2ff30bc3e53e_22 (used : Nat) :
    (∃ r : Int, check_2ff30bc3e53e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2ff30bc3e53e_22 .day 29, check_2ff30bc3e53e_22 .day 30, check_2ff30bc3e53e_22 .day 31, check_2ff30bc3e53e_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第二十条　在永久基本农田禁止从事下列行为：
（一）发展林果业、挖塘养鱼或者新建其他水产养殖设施；
（二）种植苗木、草皮以及其他破坏耕作层的植物；
（三）挖湖造景、违反规定建设绿化带；
（四）新建畜禽养殖设施和破坏耕作层的种植业设施；
（五）法律、法规规定的其他行为。
禁止行为 · 「在永久基本农田禁止从事下列行为：」
-/
def check_c587b7d92cc5_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c587b7d92cc5_20 (x1 x2 x3 x4 x5 : Bool) :
    check_c587b7d92cc5_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c587b7d92cc5_20, and_assoc]
example : (check_c587b7d92cc5_20 false false false false false, check_c587b7d92cc5_20 false false false false true, check_c587b7d92cc5_20 true false false false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第四十条　征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当在收到批准文件之日起十五个工作日内，在政府门户网站和拟征收土地所在的乡镇和村、村民小组范围内就征地批准机关、文号和征收时间、征收范围等发布土地征收公告并组织实施，公告可以采取拍照、录像等方式留存记录，并以有效方式送达未签订补偿协议的当事人。
工作日数余量 · 「十五个工作日内」
-/
def check_c587b7d92cc5_40 := remaining .workday 15
theorem rule_c587b7d92cc5_40 (used : Nat) :
    (∃ r : Int, check_c587b7d92cc5_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c587b7d92cc5_40 .workday 14, check_c587b7d92cc5_40 .workday 15, check_c587b7d92cc5_40 .workday 16, check_c587b7d92cc5_40 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第二十七条　城乡规划批准后，组织编制机关应当在三十日内向社会公布，并提供条件方便公众查询。法律、法规规定不得公开的内容除外。
各级人民政府应当建立城乡规划展示场所，免费向公众开放。
日数余量 · 「三十日内」
-/
def check_dfa23be1148e_27 := remaining .day 30
theorem rule_dfa23be1148e_27 (used : Nat) :
    (∃ r : Int, check_dfa23be1148e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dfa23be1148e_27 .day 29, check_dfa23be1148e_27 .day 30, check_dfa23be1148e_27 .day 31, check_dfa23be1148e_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第五十七条　经依法批准的城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划不得擅自修改。有下列情形之一的，组织编制机关可以依照法定权限进行修改：
（一）行政区划调整确需修改规划的；
（二）因国务院或者省人民政府批准重大建设工程确需修改规划的；
（三）经评估确需修改规划的。
任一情形 · 「有下列情形之一的，组织编制机关可以依照法定权限进行修改：」
-/
def check_dfa23be1148e_57 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dfa23be1148e_57 (x1 x2 x3 : Bool) :
    check_dfa23be1148e_57 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dfa23be1148e_57, and_assoc]
example : (check_dfa23be1148e_57 false false false, check_dfa23be1148e_57 false false true, check_dfa23be1148e_57 true false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第五十八条　经依法批准的控制性详细规划不得擅自修改。有下列情形之一的，组织编制机关可以依照法定权限进行修改：
（一）因总体规划发生变化，对城镇布局和功能产生重大影响的；
（二）因实施涉及公共利益的国家、省重大建设工程或者重点工程建设需要修改的。
任一情形 · 「有下列情形之一的，组织编制机关可以依照法定权限进行修改：」
-/
def check_dfa23be1148e_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dfa23be1148e_58 (x1 x2 : Bool) :
    check_dfa23be1148e_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dfa23be1148e_58]
example : (check_dfa23be1148e_58 false false, check_dfa23be1148e_58 false true, check_dfa23be1148e_58 true false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第五十九条　经依法批准的修建性详细规划不得擅自修改。有下列情形之一的，城乡规划主管部门可以依照法定权限进行修改：
（一）因控制性详细规划修改，致使无法按照修建性详细规划进行建设的；
（二）因文物保护、地质灾害等原因，致使无法按照修建性详细规划进行建设的。
任一情形 · 「有下列情形之一的，城乡规划主管部门可以依照法定权限进行修改：」
-/
def check_dfa23be1148e_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dfa23be1148e_59 (x1 x2 : Bool) :
    check_dfa23be1148e_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dfa23be1148e_59]
example : (check_dfa23be1148e_59 false false, check_dfa23be1148e_59 false true, check_dfa23be1148e_59 true false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第七十二条　城乡规划主管部门作出责令停止建设的决定后，当事人不停止建设的，城乡规划主管部门应当立即向本级城市、县人民政府报告。城市、县人民政府应当自收到报告之日起三日内书面责成有关部门采取查封施工现场、暂扣施工设备等措施。
城乡规划主管部门作出责令限期拆除、限期改正的决定后，当事人逾期不拆除或者逾期不改正的，城市、县人民政府应当在接到报告后六十日内组织有关部门强制拆除或者代为改正，强制拆除或者代为改正的费用由违法行为人承担。涉及司法诉讼程序的，按国家有关法律规定执行。
日数余量 · 「自收到报告之日起三日内」
-/
def check_dfa23be1148e_72 := remaining .day 3
theorem rule_dfa23be1148e_72 (used : Nat) :
    (∃ r : Int, check_dfa23be1148e_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_dfa23be1148e_72 .day 2, check_dfa23be1148e_72 .day 3, check_dfa23be1148e_72 .day 4, check_dfa23be1148e_72 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第十六条　经登记的选民名单应当在选举日的二十日前公布；采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
日数余量 · 「自名单公布之日起五日内」
-/
def check_d2dd28b37cc8_16 := remaining .day 5
theorem rule_d2dd28b37cc8_16 (used : Nat) :
    (∃ r : Int, check_d2dd28b37cc8_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d2dd28b37cc8_16 .day 4, check_d2dd28b37cc8_16 .day 5, check_d2dd28b37cc8_16 .day 6, check_d2dd28b37cc8_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第三十二条　工程建设招标项目有下列情形之一的，招标人应当组织潜在投标人踏勘项目现场：
（一）项目选址有特殊要求的；
（二）项目建设条件较为复杂的；
（三）多数潜在投标人要求踏勘现场的。
任一情形 · 「工程建设招标项目有下列情形之一的，招标人应当组织潜在投标人踏勘项目现场：」
-/
def check_25a91bd07b24_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_25a91bd07b24_32 (x1 x2 x3 : Bool) :
    check_25a91bd07b24_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_25a91bd07b24_32, and_assoc]
example : (check_25a91bd07b24_32 false false false, check_25a91bd07b24_32 false false true, check_25a91bd07b24_32 true false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第四十条　投标文件有下列情形之一的，由评标委员会按废标处理：
（一）未加盖投标人公章及未经法定代表人或者法定代表人委托的代理人签字的；
（二）超过招标文件规定的项目完成期限的；
（三）附有招标人不能接受的条件的；
（四）明显不符合技术规格、技术标准要求的；
（五）以联合体方式投标而无共同投标协议的；
（六）载明的货物包装方式、检验标准和方法等不符合招标文件要求的；
（七）以他人名义投标的；
（八）采取不正当手段谋取中标的；
（九）其他不符合招标文件实质性要求的。
任一情形 · 「投标文件有下列情形之一的，由评标委员会按废标处理：」
-/
def check_25a91bd07b24_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_25a91bd07b24_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_25a91bd07b24_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_25a91bd07b24_40, and_assoc]
example : (check_25a91bd07b24_40 false false false false false false false false false, check_25a91bd07b24_40 false false false false false false false false true, check_25a91bd07b24_40 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第四十二条　有下列情形之一的，不得担任评标委员会成员：
（一）投标人或者投标人主要负责人的近亲属；
（二）项目主管部门或者行政监督部门的人员；
（三）与投标人有经济利益关系，可能影响对投标公正评审的；
（四）在招标投标活动中因违法行为受过刑事处罚或行政处罚的。
任一情形 · 「有下列情形之一的，不得担任评标委员会成员：」
-/
def check_25a91bd07b24_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_25a91bd07b24_42 (x1 x2 x3 x4 : Bool) :
    check_25a91bd07b24_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_25a91bd07b24_42, and_assoc]
example : (check_25a91bd07b24_42 false false false false, check_25a91bd07b24_42 false false false true, check_25a91bd07b24_42 true false false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第四十七条　评标和定标应当在投标有效期结束日前完成。
评标应当在开标后进行。
评标委员会提出书面评标报告后十五日内，招标人应当确定中标人。
招标人应当在确定中标人之日起七日内向中标人发出中标通知书，并同时将中标结果通知所有未中标的投标人。
招标项目设有投标保证金的，应当在投标有效期满后五个工作日内向中标人和未中标的投标人退还投标保证金。在投标有效期满前确定中标人的，应当在确定中标人后五个工作日内退还。本办法第三十六条第二款规定情形的除外。
招标人应当在中标通知书发出之日起三十日内按照招标文件和中标人的投标文件与中标人签订合同。
招标人无正当理由不得终止招标活动。
日数余量 · 「十五日内」
-/
def check_25a91bd07b24_47 := remaining .day 15
theorem rule_25a91bd07b24_47 (used : Nat) :
    (∃ r : Int, check_25a91bd07b24_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_25a91bd07b24_47 .day 14, check_25a91bd07b24_47 .day 15, check_25a91bd07b24_47 .day 16, check_25a91bd07b24_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第五十五条　招标代理机构伪造、涂改、转让资格证书，或者超越资质等级从事招标代理业务的，由有关行政监督部门处以一万元以上三万元以下罚款；情节严重的，责令停止代理业务、降低资质等级或者收回资质证书，并在三年内不受理其资格申请。
前款所列行为影响中标结果的，中标无效。给招标人、投标人造成损失的，依法赔偿损失。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_25a91bd07b24_55 := inBand 1000000 3000000
theorem rule_25a91bd07b24_55 (fen : Nat) :
    check_25a91bd07b24_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_25a91bd07b24_55 999999, check_25a91bd07b24_55 1000000, check_25a91bd07b24_55 3000000, check_25a91bd07b24_55 3000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第五十六条　评标委员会成员违反第四十三条第二款规定的，没收其收受的财物，可处以三千元以上五万元以下的罚款，取消其担任评标委员会成员的资格，不得再参加任何依法必须进行招标的项目的评标；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_25a91bd07b24_56 := inBand 300000 5000000
theorem rule_25a91bd07b24_56 (fen : Nat) :
    check_25a91bd07b24_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_25a91bd07b24_56 299999, check_25a91bd07b24_56 300000, check_25a91bd07b24_56 5000000, check_25a91bd07b24_56 5000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第二十八条　文物行政部门应当在接到考古调查、勘探申请之日起七日内，组织考古发掘单位进行考古调查、勘探。考古发掘单位应当在三十日内完成考古调查、勘探。因工程规模巨大确需延长的，应当报请省文物行政部门批准。考古发掘单位应当在考古调查、勘探结束七日内出具考古调查、勘探报告，并对报告的真实性负责。
文物行政部门应当在接到考古调查、勘探报告后七日内作出考古调查、勘探结果处理书。对没有文物埋藏的，应当及时通知建设单位施工；有文物埋藏的，应当提出具体处理意见，送达建设单位。
日数余量 · 「三十日内」
-/
def check_25ba3f7da0ea_28 := remaining .day 30
theorem rule_25ba3f7da0ea_28 (used : Nat) :
    (∃ r : Int, check_25ba3f7da0ea_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25ba3f7da0ea_28 .day 29, check_25ba3f7da0ea_28 .day 30, check_25ba3f7da0ea_28 .day 31, check_25ba3f7da0ea_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第二十九条　在工程建设和生产活动中，任何单位和个人发现文物，应当保护现场，立即报告当地文物行政部门，不得哄抢、私分、藏匿或者损毁文物。文物行政部门接到报告后，应当在二十四小时内赶到现场，并在七日内提出处理意见。接到哄抢、私分或者损毁文物报告的文物行政部门或者公安机关应当立即赶到现场进行处理。
在依法批准的工程建设中有重大考古发现，需要实施原址保护的，县级以上人民政府经与建设单位协商后，可以另行置换土地或者收回土地使用权、退还出让金；给建设单位造成损失的，依法给予补偿。
日数余量 · 「七日内」
-/
def check_25ba3f7da0ea_29 := remaining .day 7
theorem rule_25ba3f7da0ea_29 (used : Nat) :
    (∃ r : Int, check_25ba3f7da0ea_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_25ba3f7da0ea_29 .day 6, check_25ba3f7da0ea_29 .day 7, check_25ba3f7da0ea_29 .day 8, check_25ba3f7da0ea_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第三十五条　文物收藏单位收藏、陈列、展出文物应当具备下列条件：
（一）有固定的场所和相应的展室、库房；
（二）有相应的文物保存设施，珍贵文物和价值贵重的藏品应当设有专柜；
（三）配备相应的专业技术人员和安全保卫人员；
（四）有符合标准的安全防范设施和防止文物遭受自然损害的条件和设施；
（五）法律、法规规定的其他条件。
全部条件 · 「文物收藏单位收藏、陈列、展出文物应当具备下列条件：」
-/
def check_25ba3f7da0ea_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_25ba3f7da0ea_35 (x1 x2 x3 x4 x5 : Bool) :
    check_25ba3f7da0ea_35 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_25ba3f7da0ea_35, and_assoc]
example : (check_25ba3f7da0ea_35 true true true true true, check_25ba3f7da0ea_35 true true true true false, check_25ba3f7da0ea_35 false true true true true) =
    (true, false, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第四十二条　文物商店销售的文物在销售前应当经省文物行政部门审核；对允许销售的，省文物行政部门应当作出标识。
拍卖企业拍卖的文物在拍卖前应当经省文物行政部门审核，并报国务院文物行政部门备案。
文物商店应当自购买、销售文物之日起六个月内，文物拍卖企业应当自文物拍卖成交之日起三十日内将购买、销售、拍卖的文物的相关资料报省文物行政部门备案。
日数余量 · 「自文物拍卖成交之日起三十日内」
-/
def check_25ba3f7da0ea_42 := remaining .day 30
theorem rule_25ba3f7da0ea_42 (used : Nat) :
    (∃ r : Int, check_25ba3f7da0ea_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25ba3f7da0ea_42 .day 29, check_25ba3f7da0ea_42 .day 30, check_25ba3f7da0ea_42 .day 31, check_25ba3f7da0ea_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第五十六条　人民法院、人民检察院以及公安机关、海关和工商行政管理等部门依法没收、扣押、追缴的文物，应当登记造册，妥善保管，并自没收、扣押、追缴之日起五日内移交同级文物行政部门指定的国有文物收藏单位暂存保管。结案后三十日内，人民法院、人民检察院以及公安机关、海关和工商行政管理等部门应当将依法没收的文物无偿移交同级文物行政部门，由文物行政部门指定的国有文物收藏单位收藏；属于公民、法人和其他组织所有的文物，应当无偿返还。
日数余量 · 「自没收、扣押、追缴之日起五日内」
-/
def check_25ba3f7da0ea_56 := remaining .day 5
theorem rule_25ba3f7da0ea_56 (used : Nat) :
    (∃ r : Int, check_25ba3f7da0ea_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_25ba3f7da0ea_56 .day 4, check_25ba3f7da0ea_56 .day 5, check_25ba3f7da0ea_56 .day 6, check_25ba3f7da0ea_56 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十条　违反本办法第十七条规定的，按照下列规定处罚:
（一）违反第（一）、（二）项规定，未造成严重后果的，由公安机关或者文物管理单位给予警告，可以并处一百元以上二百元以下罚款；
（二）违反第（三）项规定的，依法承担赔偿责任，文物行政部门可以处二百元以上二千元以下罚款；
（三）违反第（四）、（五）、（六）项规定的，由有关行政部门责令改正，拒不改正的，依法给予处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_25ba3f7da0ea_60 := inBand 10000 20000
theorem rule_25ba3f7da0ea_60 (fen : Nat) :
    check_25ba3f7da0ea_60 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_25ba3f7da0ea_60 9999, check_25ba3f7da0ea_60 10000, check_25ba3f7da0ea_60 20000, check_25ba3f7da0ea_60 20001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十一条　违反本办法第十九条规定，不可移动文物的所有人、管理人或者使用人对附属文物擅自进行彩绘、添建、改建、迁建、损毁，改变文物的结构和原状的，由文物行政部门责令限期改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_25ba3f7da0ea_61 := inBand 5000000 50000000
theorem rule_25ba3f7da0ea_61 (fen : Nat) :
    check_25ba3f7da0ea_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_25ba3f7da0ea_61 4999999, check_25ba3f7da0ea_61 5000000, check_25ba3f7da0ea_61 50000000, check_25ba3f7da0ea_61 50000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十二条　违反本办法第二十三条规定，不按照文物行政部门批准的文物保护方案进行施工的，由文物行政部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；造成严重后果的，处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_25ba3f7da0ea_62 := inBand 5000000 20000000
theorem rule_25ba3f7da0ea_62 (fen : Nat) :
    check_25ba3f7da0ea_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_25ba3f7da0ea_62 4999999, check_25ba3f7da0ea_62 5000000, check_25ba3f7da0ea_62 20000000, check_25ba3f7da0ea_62 20000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十三条　文物保护单位的所有人或者管理人、使用人未履行本办法第二十六条规定的义务，对危及文物保护单位安全的重大险情不及时向文物行政部门报告的，由县级以上人民政府通报批评；造成文物损坏的，文物行政部门可以处五万元以上二十万元以下罚款；造成文物灭失的，可以处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_25ba3f7da0ea_63 := inBand 5000000 20000000
theorem rule_25ba3f7da0ea_63 (fen : Nat) :
    check_25ba3f7da0ea_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_25ba3f7da0ea_63 4999999, check_25ba3f7da0ea_63 5000000, check_25ba3f7da0ea_63 20000000, check_25ba3f7da0ea_63 20000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十四条　违反本办法第二十七条规定，未经考古调查、勘探，擅自进行工程建设的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_25ba3f7da0ea_64 := inBand 5000000 50000000
theorem rule_25ba3f7da0ea_64 (fen : Nat) :
    check_25ba3f7da0ea_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_25ba3f7da0ea_64 4999999, check_25ba3f7da0ea_64 5000000, check_25ba3f7da0ea_64 50000000, check_25ba3f7da0ea_64 50000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十六条　违反本办法第四十三条规定，涂改、伪造或者转让文物销售专用标识的，由文物行政部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_25ba3f7da0ea_66 := inBand 500000 5000000
theorem rule_25ba3f7da0ea_66 (fen : Nat) :
    check_25ba3f7da0ea_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_25ba3f7da0ea_66 499999, check_25ba3f7da0ea_66 500000, check_25ba3f7da0ea_66 5000000, check_25ba3f7da0ea_66 5000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十七条　违反本办法第四十八条规定，未经文物行政部门批准擅自拍摄或者举办大型活动的，由文物行政部门责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_25ba3f7da0ea_67 := inBand 1000000 5000000
theorem rule_25ba3f7da0ea_67 (fen : Nat) :
    check_25ba3f7da0ea_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25ba3f7da0ea_67 999999, check_25ba3f7da0ea_67 1000000, check_25ba3f7da0ea_67 5000000, check_25ba3f7da0ea_67 5000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第六十八条　违反本办法第四十九条规定，未经文物行政部门批准擅自对考古发掘现场进行专题类拍摄或者电视直播的，由文物行政部门责令改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_25ba3f7da0ea_68 := inBand 200000 2000000
theorem rule_25ba3f7da0ea_68 (fen : Nat) :
    check_25ba3f7da0ea_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_25ba3f7da0ea_68 199999, check_25ba3f7da0ea_68 200000, check_25ba3f7da0ea_68 2000000, check_25ba3f7da0ea_68 2000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第二十二条　村民选举委员会应当在选举日的五日前将村民委员会成员候选人名单向村民公告。
候选人自愿放弃被选举权的，应当在候选人名单确定后三日内向村民选举委员会书面提出。
日数余量 · 「三日内」
-/
def check_d0c5150030bb_22 := remaining .day 3
theorem rule_d0c5150030bb_22 (used : Nat) :
    (∃ r : Int, check_d0c5150030bb_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d0c5150030bb_22 .day 2, check_d0c5150030bb_22 .day 3, check_d0c5150030bb_22 .day 4, check_d0c5150030bb_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第三十三条　村民委员会应当自接到罢免村民委员会成员要求之日起三十日内召开村民会议投票表决罢免事项。村民委员会逾期不召开村民会议的，村民或者村民代表可以向乡、民族乡、镇的人民政府提出罢免要求，由乡、民族乡、镇的人民政府督促村民委员会召开村民会议进行投票表决。
日数余量 · 「自接到罢免村民委员会成员要求之日起三十日内」
-/
def check_d0c5150030bb_33 := remaining .day 30
theorem rule_d0c5150030bb_33 (used : Nat) :
    (∃ r : Int, check_d0c5150030bb_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d0c5150030bb_33 .day 29, check_d0c5150030bb_33 .day 30, check_d0c5150030bb_33 .day 31, check_d0c5150030bb_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第三十八条　村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，由乡、民族乡、镇的人民政府监督。原村民委员会逾期拒不移交的，新一届村民委员会可以向乡、民族乡、镇的人民政府提出书面申诉，乡、民族乡、镇的人民政府应当自收到申诉书之日起五日内下达移交通知书，依法责令改正。
工作移交完成后，村民选举委员会即行解散。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_d0c5150030bb_38 := remaining .day 10
theorem rule_d0c5150030bb_38 (used : Nat) :
    (∃ r : Int, check_d0c5150030bb_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d0c5150030bb_38 .day 9, check_d0c5150030bb_38 .day 10, check_d0c5150030bb_38 .day 11, check_d0c5150030bb_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文
第三十九条　核发林木采伐许可证的部门和单位，对符合规定条件的，应当在接到采伐林木的申请之日起三十日内办理完毕。对不符合规定，不能办理林木采伐许可证的，应当向申请者说明理由。
日数余量 · 「三十日内」
-/
def check_e22dfacb51db_39 := remaining .day 30
theorem rule_e22dfacb51db_39 (used : Nat) :
    (∃ r : Int, check_e22dfacb51db_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e22dfacb51db_39 .day 29, check_e22dfacb51db_39 .day 30, check_e22dfacb51db_39 .day 31, check_e22dfacb51db_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文
第四十六条　有下列行为之一的，由县级以上人民政府及有关部门责令限期改正，对直接责任人员给予行政处分或者行政处罚：
（一）拒绝符合规定的残疾人报考、入学、就业或者在国家规定以外限制残疾人报考、入学、就业的；
（二）擅自辞退残疾职工的；
（三）损毁、侵占无障碍设施或者擅自改变无障碍设施用途的；
（四）拒不执行《残疾人保障法》和本办法规定的优惠政策的。
任一情形 · 「有下列行为之一的，由县级以上人民政府及有关部门责令限期改正，对直接责任人员给予行政处分或者行政处罚：」
-/
def check_69a281abd2c7_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_69a281abd2c7_46 (x1 x2 x3 x4 : Bool) :
    check_69a281abd2c7_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_69a281abd2c7_46, and_assoc]
example : (check_69a281abd2c7_46 false false false false, check_69a281abd2c7_46 false false false true, check_69a281abd2c7_46 true false false false) =
    (false, true, true) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文
第四十二条　违反本办法规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期清除障碍或者采取其他补救措施，并处罚款：
（一）在江河、湖泊、水库、运河、渠道内弃置、堆放阻碍行洪、排涝、灌溉、航运的物体的，种植阻碍行洪的林木和高秆作物的；
（二）在航道内弃置沉船、设置碍航渔具、种植水生植物的；
（三）未经批准在大中型渠道管理范围内修建建筑物的；
（四）在水库库区违法造地以及擅自围垦河道的；
（五）未经批准占用农业灌溉水源、灌排工程设施，或者对原有灌溉用水、供水水源有不利影响的；
（六）未经批准或者不按照采砂许可规定的区域、期限和作业方式进行采砂活动的；
（七）在地下水禁止开采区内取用地下水的；
（八）未经批准在地下水限制开采区内取用地下水的。
有前款（一）至（六）项规定行为之一的，处以一万元以上五万元以下罚款；有前款（七）、（八）项规定行为之一的，处以五万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3241d34b8d9a_42 := inBand 1000000 5000000
theorem rule_3241d34b8d9a_42 (fen : Nat) :
    check_3241d34b8d9a_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3241d34b8d9a_42 999999, check_3241d34b8d9a_42 1000000, check_3241d34b8d9a_42 5000000, check_3241d34b8d9a_42 5000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文
第四十三条　违反《矿山安全法》和本办法规定，有下列行为之一的，由劳动行政主管部门责令改正，情节严重的，提请县级以上人民政府决定责令停产整顿，对主管人员和直接责任人员由其所在单位或者上级主管机关给予行政处分，劳动行政主管部门并可按照下列数额处以罚款：
（一）未对职工进行安全教育、培训，分配职工上岗作业的，处以三千元以上三万元以下的罚款；
（二）使用不符合国家安全标准或者行业安全标准的设备、器材、防护用品、安全检测仪器的，处以三千元以上四万元以下的罚款；
（三）未按照规定提取或者使用安全技术措施专项费用的，处以五千元以上四万元以下的罚款；
（四）拒绝矿山安全监督人员现场检查或者在被检查时隐瞒事故隐患，不如实反映情况的，处以三千元以上二万元以下的罚款；
（五）未按照规定及时、如实报告矿山事故的，处以五千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_6ecc53321c72_43 := inBand 300000 3000000
theorem rule_6ecc53321c72_43 (fen : Nat) :
    check_6ecc53321c72_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_6ecc53321c72_43 299999, check_6ecc53321c72_43 300000, check_6ecc53321c72_43 3000000, check_6ecc53321c72_43 3000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文
第四十七条　依照《矿山安全法》的规定应当由县级以上人民政府决定的事项，该级人民政府在接到请示文件后，应当在十五日内作出决定；应当由劳动行政主管部门会同管理矿山企业的主管部门作出决定的事项，上述部门应当在七日内作出答复。
日数余量 · 「十五日内」
-/
def check_6ecc53321c72_47 := remaining .day 15
theorem rule_6ecc53321c72_47 (used : Nat) :
    (∃ r : Int, check_6ecc53321c72_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ecc53321c72_47 .day 14, check_6ecc53321c72_47 .day 15, check_6ecc53321c72_47 .day 16, check_6ecc53321c72_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文
第九条　主要农作物品种和主要林木品种在推广应用前，应当通过国家级或者省级审定。通过省级审定的主要农作物品种和主要林木品种由省农业、林业行政主管部门在审定通过之日起三十日内公告；在使用过程中发现有明显缺陷或者严重退化的，经省品种审定委员会审核确认后，由省农业、林业行政主管部门发布公告，终止使用。
种子经营者从相邻省份同一适宜生态区引进主要农作物种子或主要林木良种推广种植的，应当出示相邻省份农业、林业行政主管部门的审定证明，分别报经省农业、林业行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_58f859f8a158_9 := remaining .day 30
theorem rule_58f859f8a158_9 (used : Nat) :
    (∃ r : Int, check_58f859f8a158_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_58f859f8a158_9 .day 29, check_58f859f8a158_9 .day 30, check_58f859f8a158_9 .day 31, check_58f859f8a158_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文
第二十二条　农业、林业行政主管部门及其种子管理机构的执法人员依法查处种子生产、经营违法行为时，应当出示行政执法证件，可以对涉嫌违法行为的场所实施现场检查，包括对种子生产、经营、贮运场所实施现场检查；可以查阅、复印、摘录当事人有关的合同、发票、帐簿、出入库凭证、货运单、检验检疫结果、标签以及其他有关资料；在证据可能灭失或者以后难以取得的情况下，经农业、林业行政主管部门负责人批准，可以对涉嫌违法生产、经营、调运的种子先行登记保存，但应当在七日内作出相应处理，在此期间，当事人或者有关人员不得销毁或者转移证据。
工商行政管理部门，在查处种子违法案件时，对涉嫌无照经营行为的，可以依法采取查封、扣押的行政强制措施。
日数余量 · 「七日内」
-/
def check_58f859f8a158_22 := remaining .day 7
theorem rule_58f859f8a158_22 (used : Nat) :
    (∃ r : Int, check_58f859f8a158_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_58f859f8a158_22 .day 6, check_58f859f8a158_22 .day 7, check_58f859f8a158_22 .day 8, check_58f859f8a158_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文
第九十六条　违反本办法第三十一条规定，有下列情形之一的，由县级以上人民政府水行政主管部门、黄河河务部门或者其他主管部门责令停止违法行为、赔偿损失或者采取补救措施，按照以下规定处以罚款：
（一）在护堤地内挖筑鱼塘的，处一万元以上五万元以下的罚款；
（二）在堤（坝）身损毁草皮的，按照损毁面积，处每平方米三十元的罚款；
（三）擅自破堤（坝）引水、排水、埋设管道或者修建其他工程的，擅自在堤（坝）身、护堤地内爆破的，处五万元以上五十万元以下的罚款。
任一情形 · 「违反本办法第三十一条规定，有下列情形之一的，由县级以上人民政府水行政主管部门、黄河河务部门或者其他主管部门责令停止违法行为、赔偿损失或者采取补救措施，按照以下规定处以罚款：」
-/
def check_4cc19201a494_96 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4cc19201a494_96 (x1 x2 x3 : Bool) :
    check_4cc19201a494_96 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4cc19201a494_96, and_assoc]
example : (check_4cc19201a494_96 false false false, check_4cc19201a494_96 false false true, check_4cc19201a494_96 true false false) =
    (false, true, true) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第二十七条　采矿权申请人申请开采第二十条、第二十一条规定的矿产资源，在提出采矿权申请前，应当持合法取得的经批准的地质勘查储量报告，向登记管理机关申请划定矿区范围。
申请的矿区范围无争议的，地质矿产管理部门应在三十日内根据矿山建设规模与矿床储量相适应的原则，划定矿区范围。
需要申请立项、设立矿山企业的，应当根据划定的矿区范围，按照国家规定办理有关手续。
日数余量 · 「三十日内」
-/
def check_82a48a07c49f_27 := remaining .day 30
theorem rule_82a48a07c49f_27 (used : Nat) :
    (∃ r : Int, check_82a48a07c49f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82a48a07c49f_27 .day 29, check_82a48a07c49f_27 .day 30, check_82a48a07c49f_27 .day 31, check_82a48a07c49f_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第三十六条　采矿权人采用租赁经营方式、承包经营方式开采矿产资源的，应当签订书面协议。租赁经营合同、承包经营合同签订后，报颁发采矿许可证的地质矿产管理部门批准。地质矿产管理部门应在三十日内作出批复。租赁经营合同、承包经营合同自批准之日起生效。
未经批准采矿权人采用租赁经营方式、承包经营方式开采矿产资源的，视为擅自转让采矿权。
日数余量 · 「三十日内」
-/
def check_82a48a07c49f_36 := remaining .day 30
theorem rule_82a48a07c49f_36 (used : Nat) :
    (∃ r : Int, check_82a48a07c49f_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82a48a07c49f_36 .day 29, check_82a48a07c49f_36 .day 30, check_82a48a07c49f_36 .day 31, check_82a48a07c49f_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第三十八条　采用租赁经营方式、承包经营方式开采矿产资源的，应当具备下列条件：
（一）在采矿许可证的有效期限内；
（二）采矿权属无争议；
（三）承租人、承包人有与所开采的矿种和采矿规模相应的资金、技术条件；
（四）采矿权人投入采矿生产满一年；
（五）法律、法规规定的其他条件。
全部条件 · 「采用租赁经营方式、承包经营方式开采矿产资源的，应当具备下列条件：」
-/
def check_82a48a07c49f_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_82a48a07c49f_38 (x1 x2 x3 x4 x5 : Bool) :
    check_82a48a07c49f_38 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_82a48a07c49f_38, and_assoc]
example : (check_82a48a07c49f_38 true true true true true, check_82a48a07c49f_38 true true true true false, check_82a48a07c49f_38 false true true true true) =
    (true, false, false) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第四十条　抵押合同变更、解除、终止的，抵押双方当事人应当在事实发生之日起十日内，书面报告原抵押登记机关。
日数余量 · 「十日内」
-/
def check_82a48a07c49f_40 := remaining .day 10
theorem rule_82a48a07c49f_40 (used : Nat) :
    (∃ r : Int, check_82a48a07c49f_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82a48a07c49f_40 .day 9, check_82a48a07c49f_40 .day 10, check_82a48a07c49f_40 .day 11, check_82a48a07c49f_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第五十三条　将探矿权、采矿权倒卖牟利的，吊销其勘查许可证、采矿许可证，没收违法所得，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_82a48a07c49f_53 := inBand 1000000 10000000
theorem rule_82a48a07c49f_53 (fen : Nat) :
    check_82a48a07c49f_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_82a48a07c49f_53 999999, check_82a48a07c49f_53 1000000, check_82a48a07c49f_53 10000000, check_82a48a07c49f_53 10000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第五十四条　未取得采矿许可证擅自采矿的，责令停止开采，赔偿损失，没收采出的矿产品和违法所得，并处以违法所得百分之五十以下罚款。构成犯罪的，依法追究刑事责任。
超越批准的矿区范围采矿的，责令退回本矿区范围内开采，赔偿损失，没收越界开采的矿产品和违法所得，并处以违法所得百分之三十以下的罚款。构成犯罪的，依法追究刑事责任。
有本条第一、二款行为，没有违法所得的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_82a48a07c49f_54 := inBand 1000000 10000000
theorem rule_82a48a07c49f_54 (fen : Nat) :
    check_82a48a07c49f_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_82a48a07c49f_54 999999, check_82a48a07c49f_54 1000000, check_82a48a07c49f_54 10000000, check_82a48a07c49f_54 10000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第五十六条　不按规定闭坑的，责令其限期改正；逾期不改正的，处以五千元以上三万元以下的罚款，情节严重的，吊销采矿许可证。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_82a48a07c49f_56 := inBand 500000 3000000
theorem rule_82a48a07c49f_56 (fen : Nat) :
    check_82a48a07c49f_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_82a48a07c49f_56 499999, check_82a48a07c49f_56 500000, check_82a48a07c49f_56 3000000, check_82a48a07c49f_56 3000001) =
    (false, true, true, false) := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文
第四十六条　违反本条例规定，有下列情形之一，由县级以上人民政府责令改正，依法处理：
（一）非法撤销、分立、合并工会组织，或者随意将工会组织的机构撤销、合并、归属其他部门的；
（二）妨碍工会组织职工依法行使民主权利的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商、签订集体合同的；
（五）其他限制、妨碍工会依法行使职权的行为。
任一情形 · 「违反本条例规定，有下列情形之一，由县级以上人民政府责令改正，依法处理：」
-/
def check_7ed7c9915be5_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7ed7c9915be5_46 (x1 x2 x3 x4 x5 : Bool) :
    check_7ed7c9915be5_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7ed7c9915be5_46, and_assoc]
example : (check_7ed7c9915be5_46 false false false false false, check_7ed7c9915be5_46 false false false false true, check_7ed7c9915be5_46 true false false false false) =
    (false, true, true) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第十四条　职工有下列情形之一，应当认定为工伤：
（一）在工作时间和工作场所内，因工作原因受到事故伤害的；
（二）工作时间前后在工作场所内，从事与工作有关的预备性或者收尾性工作受到事故伤害的；
（三）在工作时间和工作场所内，因履行工作职责受到暴力等意外伤害的；
（四）患职业病的；
（五）因工外出期间，由于工作原因受到伤害或者发生事故下落不明的；
（六）在上下班途中，受到非本人主要责任的交通事故或者城市轨道交通、客运轮渡、火车事故伤害的；
（七）法律、行政法规规定应当认定为工伤的其他情形。
任一情形 · 「职工有下列情形之一，应当认定为工伤：」
-/
def check_8c347c7af640_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8c347c7af640_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8c347c7af640_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8c347c7af640_14, and_assoc]
example : (check_8c347c7af640_14 false false false false false false false, check_8c347c7af640_14 false false false false false false true, check_8c347c7af640_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第十七条　职工发生事故伤害或者按照《中华人民共和国职业病防治法》规定被诊断、鉴定为职业病的，用人单位应当自事故伤害发生之日或者被诊断、鉴定为职业病之日起三十日内，向社会保险行政部门提出工伤认定申请。遇有特殊情况，经报社会保险行政部门同意，申请时限可以适当延长。
用人单位未按照前款规定提出工伤认定申请的，职工或者其近亲属、工会组织在事故伤害发生之日或者被诊断、鉴定为职业病之日起一年内，可以直接向社会保险行政部门提出工伤认定申请；在提出工伤认定申请之前发生的符合国务院《工伤保险条例》和本条例规定的工伤保险待遇等有关费用，由用人单位承担。
日数余量 · 「自事故伤害发生之日或者被诊断、鉴定为职业病之日起三十日内」
-/
def check_8c347c7af640_17 := remaining .day 30
theorem rule_8c347c7af640_17 (used : Nat) :
    (∃ r : Int, check_8c347c7af640_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8c347c7af640_17 .day 29, check_8c347c7af640_17 .day 30, check_8c347c7af640_17 .day 31, check_8c347c7af640_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第二十二条　职工或者其近亲属、工会组织认为是工伤，用人单位不认为是工伤的，由用人单位承担举证责任。社会保险行政部门应当在受理工伤认定申请之日起十日内书面通知用人单位提供相关举证材料。用人单位在接到书面通知之日起二十日内不提供相关举证材料或者不履行其他举证义务的，社会保险行政部门可以根据职工或者其近亲属、工会组织提供的证据，依法作出工伤认定决定。
日数余量 · 「二十日内」
-/
def check_8c347c7af640_22 := remaining .day 20
theorem rule_8c347c7af640_22 (used : Nat) :
    (∃ r : Int, check_8c347c7af640_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8c347c7af640_22 .day 19, check_8c347c7af640_22 .day 20, check_8c347c7af640_22 .day 21, check_8c347c7af640_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第二十三条　符合本条例规定的认定工伤或者视同工伤情形的，社会保险行政部门应当自受理工伤认定申请之日起六十日内作出工伤认定决定，并于工伤认定决定作出之日起十五日内，书面通知申请工伤认定的职工或者其近亲属和该职工所在单位，同时送社会保险经办机构。
社会保险行政部门对受理的事实清楚、权利义务明确的工伤认定申请，应当自受理工伤认定申请之日起十五日内作出工伤认定决定。
日数余量 · 「自受理工伤认定申请之日起六十日内」
-/
def check_8c347c7af640_23 := remaining .day 60
theorem rule_8c347c7af640_23 (used : Nat) :
    (∃ r : Int, check_8c347c7af640_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8c347c7af640_23 .day 59, check_8c347c7af640_23 .day 60, check_8c347c7af640_23 .day 61, check_8c347c7af640_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第二十五条　有下列情形之一的，劳动者与具备用工主体资格的单位之间即使不存在劳动关系，社会保险行政部门也可以依据有关规定认定工伤：
（一）用工单位违反法律、法规规定将业务发包、转包、分包给不具备用工主体资格的组织或者个人，该组织或者个人聘用的职工从事承包业务时因工伤亡的，用工单位为承担工伤保险责任的单位；
（二）个人挂靠其他单位对外经营，其聘用的人员因工伤亡的，被挂靠单位为承担工伤保险责任的单位；
（三）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，劳动者与具备用工主体资格的单位之间即使不存在劳动关系，社会保险行政部门也可以依据有关规定认定工伤：」
-/
def check_8c347c7af640_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8c347c7af640_25 (x1 x2 x3 : Bool) :
    check_8c347c7af640_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8c347c7af640_25, and_assoc]
example : (check_8c347c7af640_25 false false false, check_8c347c7af640_25 false false true, check_8c347c7af640_25 true false false) =
    (false, true, true) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第五十一条　有下列情形之一，应当撤销已作出的工伤认定决定：
（一）违反法定程序的；
（二）因提供虚假证据、采取欺骗等不正当手段获得工伤认定的；
（三）社会保险行政部门工作人员滥用职权、玩忽职守、徇私舞弊作出错误工伤认定的；
（四）依法应当撤销工伤认定决定的其他情形。
任一情形 · 「有下列情形之一，应当撤销已作出的工伤认定决定：」
-/
def check_8c347c7af640_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8c347c7af640_51 (x1 x2 x3 x4 : Bool) :
    check_8c347c7af640_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8c347c7af640_51, and_assoc]
example : (check_8c347c7af640_51 false false false false, check_8c347c7af640_51 false false false true, check_8c347c7af640_51 true false false false) =
    (false, true, true) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第五十六条　用人单位不及时救治、隐瞒事实真相或者拒不履行举证责任的，由社会保险行政部门责令改正；拒不改正的，处以二千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8c347c7af640_56 := inBand 200000 2000000
theorem rule_8c347c7af640_56 (fen : Nat) :
    check_8c347c7af640_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8c347c7af640_56 199999, check_8c347c7af640_56 200000, check_8c347c7af640_56 2000000, check_8c347c7af640_56 2000001) =
    (false, true, true, false) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第四十六条　违反本条例规定，未经批准开办广播电台、电视台、有线广播电视站的，由省广播电视行政部门责令其停止播出，没收设备，并视情节轻重处以其投资总额一至二倍的罚款；对直接责任人处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_ea0cb3dc4372_46 := inBand 500000 1000000
theorem rule_ea0cb3dc4372_46 (fen : Nat) :
    check_ea0cb3dc4372_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ea0cb3dc4372_46 499999, check_ea0cb3dc4372_46 500000, check_ea0cb3dc4372_46 1000000, check_ea0cb3dc4372_46 1000001) =
    (false, true, true, false) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第四十七条　违反本条例规定，有下列行为之一的，由省广播电视行政部门责令改正、给予警告、没收违法所得，并视情节轻重处以五千元以上二万元以下的罚款；情节严重的，由原发证机关吊销证照。
（一）未经批准增加节目套数或开办专业频率、频道的；
（二）出租、转让本条例规定的证照的；
（三）出租、转让频率、频道或者播出时段的；
（四）擅自变更台名、台标的；
（五）擅自变更发射功率、天线高度、天线程式、台址等技术参数的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ea0cb3dc4372_47 := inBand 500000 2000000
theorem rule_ea0cb3dc4372_47 (fen : Nat) :
    check_ea0cb3dc4372_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ea0cb3dc4372_47 499999, check_ea0cb3dc4372_47 500000, check_ea0cb3dc4372_47 2000000, check_ea0cb3dc4372_47 2000001) =
    (false, true, true, false) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第四十八条　违反本条例规定，有下列行为之一的，由省辖市以上广播电视行政部门责令改正，给予警告，并视情节轻重可处以一万元以上五万元以下罚款。对直接责任人和其单位负责人由上级主管部门或监察部门给予行政处分：
（一）播出广播电视节目有禁放内容的；
（二）未按规定转播广播电视节目的；
（三）擅自播放境外广播电视节目或超出规定比例的；
（四）播放未取得广播电视节目制作经营许可证或电视剧许可证所制作的广播电视节目、电视剧的；
（五）制作和播放虚假新闻和有偿新闻的；
（六）违反规定在电视画面上叠加字幕广告的；
（七）违反规定开办自办节目的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ea0cb3dc4372_48 := inBand 1000000 5000000
theorem rule_ea0cb3dc4372_48 (fen : Nat) :
    check_ea0cb3dc4372_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ea0cb3dc4372_48 999999, check_ea0cb3dc4372_48 1000000, check_ea0cb3dc4372_48 5000000, check_ea0cb3dc4372_48 5000001) =
    (false, true, true, false) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第四十九条　对危害广播电台、电视台、有线广播电视站安全播出或破坏广播电视设施的行为，由县（市）以上广播电视行政部门责令停止违法行为，造成损失的，赔偿损失，并视情节轻重处以当事人一千元以上五万元以下的罚款。情节严重构成犯罪的，依法追究其刑事责任。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_ea0cb3dc4372_49 := inBand 100000 5000000
theorem rule_ea0cb3dc4372_49 (fen : Nat) :
    check_ea0cb3dc4372_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_ea0cb3dc4372_49 99999, check_ea0cb3dc4372_49 100000, check_ea0cb3dc4372_49 5000000, check_ea0cb3dc4372_49 5000001) =
    (false, true, true, false) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第五十条　对侵占、干扰广播电视专用频率、频道，擅自截留、接传、解扰广播电视信号的单位和个人，由县（市）以上广播电视行政部门责令停止违法行为，并视情节轻重处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ea0cb3dc4372_50 := inBand 500000 2000000
theorem rule_ea0cb3dc4372_50 (fen : Nat) :
    check_ea0cb3dc4372_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ea0cb3dc4372_50 499999, check_ea0cb3dc4372_50 500000, check_ea0cb3dc4372_50 2000000, check_ea0cb3dc4372_50 2000001) =
    (false, true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第十八条　建设工程招标人不得有下列行为：
（一）与投标人串通投标；
（二）依法应当招标而未招标或者规避招标；
（三）依法应当公开招标而采用邀请招标；
（四）以不合理的条件限制或者排斥潜在投标人；
（五）将工程发包给不具有相应资质的单位或者个人；
（六）迫使承包单位以低于成本的价格竞标；
（七）任意压缩合理工期；
（八）违反工程基本建设程序；
（九）中标通知书发出后无正当理由改变中标结果；
（十）与承包单位签订虚假合同规避建筑市场监管；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「建设工程招标人不得有下列行为：」
-/
def check_7e283fb819b8_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_7e283fb819b8_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_7e283fb819b8_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_7e283fb819b8_18, and_assoc]
example : (check_7e283fb819b8_18 false false false false false false false false false false false, check_7e283fb819b8_18 false false false false false false false false false false true, check_7e283fb819b8_18 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第十九条　建设工程投标人不得有下列行为：
（一）与招标人或者其他投标人串通投标；
（二）以低于成本的报价竞标或者以不正当手段排斥其他投标人；
（三）以他人名义投标或者以其他方式弄虚作假参与投标；
（四）向招标人、评标委员会成员行贿谋取中标；
（五）法律、法规禁止的其他行为。
禁止行为 · 「建设工程投标人不得有下列行为：」
-/
def check_7e283fb819b8_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7e283fb819b8_19 (x1 x2 x3 x4 x5 : Bool) :
    check_7e283fb819b8_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7e283fb819b8_19, and_assoc]
example : (check_7e283fb819b8_19 false false false false false, check_7e283fb819b8_19 false false false false true, check_7e283fb819b8_19 true false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第二十条　建设项目招标代理机构不得有下列行为：
（一）泄露应当保密的与招标投标活动有关的情况和资料；
（二）通过向招标人有关工作人员行贿、提供回扣或者给予其他不正当利益等手段承接招标代理业务；
（三）与招标人有关工作人员串通，规避招标、设置不合理条件限制、排斥潜在投标人或者投标人；
（四）在所代理的招标项目中投标、代理投标；
（五）为特定投标人和潜在投标人谋取中标创造条件或者提供方便；
（六）索要、收受除招标人委托费用以外其他相关人的费用；
（七）向评标委员会成员行贿；
（八）引导评标委员会成员作出倾向或者排斥特定投标人的评标意见；
（九）法律、法规禁止的其他行为。
禁止行为 · 「建设项目招标代理机构不得有下列行为：」
-/
def check_7e283fb819b8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7e283fb819b8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7e283fb819b8_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7e283fb819b8_20, and_assoc]
example : (check_7e283fb819b8_20 false false false false false false false false false, check_7e283fb819b8_20 false false false false false false false false true, check_7e283fb819b8_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第二十一条　评标委员会成员应当客观、公正地进行评标，遵守职业道德，对所提出的评审意见依法承担责任。评标委员会成员不得有下列行为：
（一）应当回避而不回避；
（二）与招标人、招标代理机构、投标人或者其他利害关系人私下接触或者相互串通；
（三）索取或者收受评标劳务报酬以外的财物；
（四）向招标人征询确定中标人的意向，或者接受任何单位、个人提出的倾向、排斥特定投标人要求；
（五）对其他评标委员会成员的独立评标施加不当影响；
（六）泄露评标过程中的保密信息；
（七）法律、法规禁止的其他行为。
禁止行为 · 「评标委员会成员不得有下列行为：」
-/
def check_7e283fb819b8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7e283fb819b8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7e283fb819b8_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7e283fb819b8_21, and_assoc]
example : (check_7e283fb819b8_21 false false false false false false false, check_7e283fb819b8_21 false false false false false false true, check_7e283fb819b8_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第二十八条　建设工程勘察、设计、监理、项目管理、造价咨询、工程担保、招标代理、质量检测等工程服务单位，不得有下列行为：
（一）通过回扣等不正当手段承揽业务；
（二）依法应当具有相应资质，但无资质或者超越资质等级范围承揽业务；
（三）允许其他单位、个人以本单位名义承揽业务，或者借用其他单位、个人名义承揽业务；
（四）违反工程基本建设程序；
（五）不执行工程建设强制性标准；
（六）出具虚假证明或者虚假报告；
（七）进行虚假或者引起误解的宣传；
（八）法律、法规禁止的其他行为。
禁止行为 · 「建设工程勘察、设计、监理、项目管理、造价咨询、工程担保、招标代理、质量检测等工程服务单位，不得有下列行为：」
-/
def check_7e283fb819b8_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7e283fb819b8_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7e283fb819b8_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7e283fb819b8_28, and_assoc]
example : (check_7e283fb819b8_28 false false false false false false false false, check_7e283fb819b8_28 false false false false false false false true, check_7e283fb819b8_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十六条　建设工程竣工后，发包单位和承包单位应当按照合同约定进行工程竣工结算。承包单位采用担保、保险等方式提供工程质量保证的，发包单位应当按照合同约定及时支付全部剩余工程款，合同未约定或者约定不明的，发包单位应当在竣工结算后十四日内，支付全部剩余工程款。
日数余量 · 「十四日内」
-/
def check_7e283fb819b8_36 := remaining .day 14
theorem rule_7e283fb819b8_36 (used : Nat) :
    (∃ r : Int, check_7e283fb819b8_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 14 :=
  remaining_iff .day 14 used
example : (check_7e283fb819b8_36 .day 13, check_7e283fb819b8_36 .day 14, check_7e283fb819b8_36 .day 15, check_7e283fb819b8_36 .workday 14) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十八条　建设工程实施过程中，建设单位不得有下列行为：
（一）对勘察、设计、施工、监理等单位提出不符合安全生产法律、法规和工程建设强制性标准的要求；
（二）违反合同约定，要求承包单位购入其指定的工程建筑材料、建筑构配件和设备或者指定生产厂、供应商；
（三）要求承包单位将建设工程转包或者分包给指定单位；
（四）未取得施工许可证要求承包单位开工建设；
（五）授意造价咨询单位提高或者降低计价标准编制造价成果文件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「建设工程实施过程中，建设单位不得有下列行为：」
-/
def check_7e283fb819b8_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7e283fb819b8_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7e283fb819b8_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7e283fb819b8_38, and_assoc]
example : (check_7e283fb819b8_38 false false false false false false, check_7e283fb819b8_38 false false false false false true, check_7e283fb819b8_38 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十九条　建设工程承包单位不得有下列行为：
（一）违反工程基本建设程序；
（二）不执行工程建设强制性标准；
（三）拖欠农民工工资；
（四）聘用不具备相应资格人员从事建筑活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「建设工程承包单位不得有下列行为：」
-/
def check_7e283fb819b8_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7e283fb819b8_39 (x1 x2 x3 x4 x5 : Bool) :
    check_7e283fb819b8_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7e283fb819b8_39, and_assoc]
example : (check_7e283fb819b8_39 false false false false false, check_7e283fb819b8_39 false false false false true, check_7e283fb819b8_39 true false false false false) =
    (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第五十六条　违反本条例第十二条第二款规定，建筑市场主体向省建筑市场公共服务平台提供虚假信息的，由县级以上人民政府住房和城乡建设主管部门或者其他有关部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7e283fb819b8_56 := inBand 1000000 3000000
theorem rule_7e283fb819b8_56 (fen : Nat) :
    check_7e283fb819b8_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7e283fb819b8_56 999999, check_7e283fb819b8_56 1000000, check_7e283fb819b8_56 3000000, check_7e283fb819b8_56 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第五十七条　违反本条例第十三条规定，建设单位未按照要求在建设工程施工现场进行公示的，由县级以上人民政府住房和城乡建设主管部门或者其他有关部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7e283fb819b8_57 := inBand 1000000 3000000
theorem rule_7e283fb819b8_57 (fen : Nat) :
    check_7e283fb819b8_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7e283fb819b8_57 999999, check_7e283fb819b8_57 1000000, check_7e283fb819b8_57 3000000, check_7e283fb819b8_57 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第五十八条　违反本条例第二十二条第一款规定，造价咨询机构就同一建设工程同时接受招标人和投标人或者两个以上投标人委托的，由县级以上人民政府住房和城乡建设主管部门或者其他有关部门责令限期改正，予以警告，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_7e283fb819b8_58 := inBand 3000000 10000000
theorem rule_7e283fb819b8_58 (fen : Nat) :
    check_7e283fb819b8_58 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_7e283fb819b8_58 2999999, check_7e283fb819b8_58 3000000, check_7e283fb819b8_58 10000000, check_7e283fb819b8_58 10000001) =
    (false, true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第五十九条　违反本条例规定，施工、监理等单位有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门或者其他有关部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）派驻的主要管理人员未按照国家有关规定和合同约定到岗履职；
（二）未经发包单位同意，擅自更换项目主要管理人员；
（三）利用照片、指纹膜等伪造生物识别信息进行实名制考勤或者使用其他方式制造虚假实名制考勤数据。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7e283fb819b8_59 := inBand 1000000 3000000
theorem rule_7e283fb819b8_59 (fen : Nat) :
    check_7e283fb819b8_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7e283fb819b8_59 999999, check_7e283fb819b8_59 1000000, check_7e283fb819b8_59 3000000, check_7e283fb819b8_59 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十四条　建设单位违反本条例规定，有下列行为之一的，由县级以上建设行政主管部门责令改正，可处以五千元以上三万元以下罚款。情节严重的，由有关部门对其主管责任人和直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：
（一）未依法招标或者将建设工程发包给不具有相应资质条件的勘察、设计、施工、监理单位的；
（二）将建设工程肢解发包的；
（三）必须实行监理的工程未委托监理或者要求监理单位降低质量标准进行工程监理的；
（四）未办理工程质量监督手续组织施工的；
（五）要求勘察、设计单位违反有关技术标准进行勘察、设计，或者要求施工单位在工程上使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件的。
建设单位将未经工程质量监督机构审核或者虽经审核但质量不合格的工程投入使用的，除按照前款规定追究法律责任外，造成损失的，还应当承担相应的赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_904001405ac8_44 := inBand 500000 3000000
theorem rule_904001405ac8_44 (fen : Nat) :
    check_904001405ac8_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_904001405ac8_44 499999, check_904001405ac8_44 500000, check_904001405ac8_44 3000000, check_904001405ac8_44 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十五条　监理单位违反本条例规定造成工程质量不合格或者交付使用的建设工程出现重大质量事故的，应当返还监理费用，依法或者按照合同约定赔偿经济损失；由县级以上建设行政主管部门责令停业整顿，降低资质等级或者吊销资质证书，可处以监理费用一倍以下的罚款。直接责任人员不得再从事监理业务；构成犯罪的，依法追究刑事责任。
监理单位与建设单位或者施工单位串通，弄虚作假、降低工程质量的，由县级以上建设行政主管部门责令改正，处以五千元以上三万元以下罚款，降低资质等级或者吊销资质证书；有违法所得的，予以没收；造成损失的，承担连带赔偿责任；构成犯罪的，依法追究刑事责任。
监理单位转让监理业务的，由县级以上建设行政主管部门责令改正，没收违法所得，可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_904001405ac8_45 := inBand 500000 3000000
theorem rule_904001405ac8_45 (fen : Nat) :
    check_904001405ac8_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_904001405ac8_45 499999, check_904001405ac8_45 500000, check_904001405ac8_45 3000000, check_904001405ac8_45 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十六条　施工单位在施工中偷工减料，使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件，转包或者违反规定分包工程的，由县级以上建设行政主管部门视情节轻重，责令限期改正，可处以一万元以上十万元以下罚款；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书；造成建设工程质量不符合规定的质量标准的，负责无偿修理或者返工、改建，并赔偿由此造成的损失；构成犯罪的，依法追究刑事责任。
转包或者违反规定分包工程，有违法所得的，予以没收。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_904001405ac8_46 := inBand 1000000 10000000
theorem rule_904001405ac8_46 (fen : Nat) :
    check_904001405ac8_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_904001405ac8_46 999999, check_904001405ac8_46 1000000, check_904001405ac8_46 10000000, check_904001405ac8_46 10000001) =
    (false, true, true, false) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十七条　违反本条例规定，有下列行为之一的，由县级以上建设行政主管部门视情节轻重，责令限期改正，停业整顿，降低资质等级或者吊销资质证书，可处以五千元以上三万元以下罚款；有违法所得的，予以没收；造成损失的，承担相应的赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自修改工程设计的；
（二）超越本单位资质等级承揽工程的；
（三）伪造、涂改、买卖、出借、借用资质证书或设计图签、图章、执业证章的；
（四）不按照有关工程勘察、设计的技术标准进行勘察、设计的；
（五）不履行保修义务或者拖延履行保修义务的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_904001405ac8_47 := inBand 500000 3000000
theorem rule_904001405ac8_47 (fen : Nat) :
    check_904001405ac8_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_904001405ac8_47 499999, check_904001405ac8_47 500000, check_904001405ac8_47 3000000, check_904001405ac8_47 3000001) =
    (false, true, true, false) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十八条　建设工程质量检测单位，未经省建设行政主管部门资质审查或者经审查不合格及超越其资质等级从事建设工程质量检测的，由县级以上建设行政主管部门责令停止检测，降低资质等级或者吊销资质证书，没收违法所得，可处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_904001405ac8_48 := inBand 1000000 3000000
theorem rule_904001405ac8_48 (fen : Nat) :
    check_904001405ac8_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_904001405ac8_48 999999, check_904001405ac8_48 1000000, check_904001405ac8_48 3000000, check_904001405ac8_48 3000001) =
    (false, true, true, false) := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文
第十四条　开封城墙保护范围内禁止下列行为：
（一）擅自在城墙墙体及附属建筑物上悬挂、张贴、书写广告或者标语；
（二）擅自在城墙墙体上取砖、取土、打桩、凿孔、刻划；
（三）损毁和擅自移动城墙保护标志；
（四）堆放垃圾、排放污水；
（五）架设、安装与保护城墙无关的设施、设备；
（六）存放易燃易爆物品；
（七）其他损毁城墙或者破坏城墙周边历史风貌的行为。
禁止行为 · 「开封城墙保护范围内禁止下列行为：」
-/
def check_56719b7be624_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_56719b7be624_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_56719b7be624_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_56719b7be624_14, and_assoc]
example : (check_56719b7be624_14 false false false false false false false, check_56719b7be624_14 false false false false false false true, check_56719b7be624_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文
第二十二条　鼓励公民、法人和其他组织参与开封城墙保护，有下列行为之一的，由开封市人民政府或者开封市文物行政部门给予奖励：
（一）积极收集上缴开封城墙墙砖、碑刻等文物，有突出贡献的；
（二）在修复、保养和维护开封城墙的科学技术研究中有重要贡献的；
（三）为保护开封城墙与违法犯罪行为作斗争，事迹突出的；
（四）其他为修复、保护开封城墙做出显著成绩的。
任一情形 · 「鼓励公民、法人和其他组织参与开封城墙保护，有下列行为之一的，由开封市人民政府或者开封市文物行政部门给予奖励：」
-/
def check_56719b7be624_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56719b7be624_22 (x1 x2 x3 x4 : Bool) :
    check_56719b7be624_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56719b7be624_22, and_assoc]
example : (check_56719b7be624_22 false false false false, check_56719b7be624_22 false false false true, check_56719b7be624_22 true false false false) =
    (false, true, true) := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文
第二十四条　有本条例第十四条第（一）、（三）项行为的，由开封市文物行政部门责令改正，可以处二百元以下罚款，造成损失的赔偿损失；有第（二）、（四）项行为的，由开封市有关主管部门责令改正，并依照有关法律、法规给予行政处罚；有第（五）项行为的，由开封市文物行政部门责令限期拆除，逾期不拆除的，依法强制拆除，拆除费用由违法单位承担，可以处三千元以上五千元以下罚款；有第（六）项行为的，由开封市文物行政部门责令限期移出，逾期不移出的，由公安机关强制移出，费用由存放者承担。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_56719b7be624_24 := inBand 300000 500000
theorem rule_56719b7be624_24 (fen : Nat) :
    check_56719b7be624_24 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_56719b7be624_24 299999, check_56719b7be624_24 300000, check_56719b7be624_24 500000, check_56719b7be624_24 500001) =
    (false, true, true, false) := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文
第二十六条　违反本条例第二十条规定的，责令停止拍摄活动，对开封城墙造成损坏的，责令赔偿损失，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_56719b7be624_26 := inBand 1000000 5000000
theorem rule_56719b7be624_26 (fen : Nat) :
    check_56719b7be624_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_56719b7be624_26 999999, check_56719b7be624_26 1000000, check_56719b7be624_26 5000000, check_56719b7be624_26 5000001) =
    (false, true, true, false) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第三十八条　义务兵入伍前有下列行为之一，作退回处理，作退回处理的期限不受四十五日限制，因被征集服现役而取得的相关荣誉、待遇、抚恤优待以及其他利益，由有关部门予以取消、追缴：
（一）入伍前有犯罪行为或者记录，故意隐瞒的；
（二）入伍前患有精神类疾病、神经系统疾病、艾滋病（含病毒携带者）、恶性肿瘤等影响服现役的严重疾病，故意隐瞒的；
（三）通过提供虚假入伍材料或者采取行贿等非法手段取得入伍资格的。
任一情形 · 「义务兵入伍前有下列行为之一，作退回处理，作退回处理的期限不受四十五日限制，因被征集服现役而取得的相关荣誉、待遇、抚恤优待以及其他利益，由有关部门予以取消、追缴：」
-/
def check_84b20201eed3_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_84b20201eed3_38 (x1 x2 x3 : Bool) :
    check_84b20201eed3_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_84b20201eed3_38, and_assoc]
example : (check_84b20201eed3_38 false false false, check_84b20201eed3_38 false false true, check_84b20201eed3_38 true false false) =
    (false, true, true) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第四十八条　机关、团体、企业事业组织有下列行为之一，由县级以上人民政府责令改正，并可以处以二万元以上十万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法予以处罚：
（一）拒不接受征兵工作任务或者未完成征兵工作任务的；
（二）阻挠适龄公民参加兵役登记、应征入伍，或者拒不配合有关部门开展征兵工作的；
（三）为拒绝、逃避征集的应征公民办理公务员或者参照《中华人民共和国公务员法》管理的工作人员录用，国有企业和事业单位工作人员招录、聘用，两年内出境或者升学复学手续的；
（四）弄虚作假、隐瞒真实情况或者采取其他手段为应征公民逃避服兵役提供帮助的；
（五）其他妨害征兵工作的行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_84b20201eed3_48 := inBand 2000000 10000000
theorem rule_84b20201eed3_48 (fen : Nat) :
    check_84b20201eed3_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_84b20201eed3_48 1999999, check_84b20201eed3_48 2000000, check_84b20201eed3_48 10000000, check_84b20201eed3_48 10000001) =
    (false, true, true, false) := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文
第四十五条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_e57ef731a3a7_45 := reached 20190301
theorem rule_e57ef731a3a7_45 (d : Nat) (h : check_e57ef731a3a7_45 d) (later : Nat) (le : d ≤ later) :
    check_e57ef731a3a7_45 later := reached_later h le
example : ¬ check_e57ef731a3a7_45 20190228 ∧ check_e57ef731a3a7_45 20190301 := by
  unfold check_e57ef731a3a7_45 reached
  decide

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文
第七十一条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_67d22869f36d_71 := reached 20180101
theorem rule_67d22869f36d_71 (d : Nat) (h : check_67d22869f36d_71 d) (later : Nat) (le : d ≤ later) :
    check_67d22869f36d_71 later := reached_later h le
example : ¬ check_67d22869f36d_71 20171231 ∧ check_67d22869f36d_71 20180101 := by
  unfold check_67d22869f36d_71 reached
  decide

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文
第十二条　鼓励举办各种形式的技术成果交流交易会、博览会，加快科学技术成果的推广。
举办技术成果交流交易会、博览会，主办单位应当事前向同级技术市场管理部门提出书面申请。技术市场管理部门应自收到申请之日起十日内作出书面答复，逾期不答复的，视为批准；经批准的，由主办单位报当地工商行政管理部门、公安部门备案。举办行业性的技术交易会，由行业主管部门批准，报同级技术市场主管部门备案。
日数余量 · 「自收到申请之日起十日内」
-/
def check_d08c58887238_12 := remaining .day 10
theorem rule_d08c58887238_12 (used : Nat) :
    (∃ r : Int, check_d08c58887238_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d08c58887238_12 .day 9, check_d08c58887238_12 .day 10, check_d08c58887238_12 .day 11, check_d08c58887238_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文
第十六条　技术合同成立后，当事人可以向所在地区技术合同登记机构申请登记。当事人不在同一地区的，向研究开发方、转让方、咨询方、服务方所在地的技术合同登记机构申请登记。
技术合同登记机构应当对申请登记的技术合同进行审查。经审查符合技术合同法规定的，应当在十五日内办理登记手续，发给申请人技术合同登记证明。
技术合同登记可以收取登记费，收费标准按国家和省的有关规定执行。
日数余量 · 「十五日内」
-/
def check_d08c58887238_16 := remaining .day 15
theorem rule_d08c58887238_16 (used : Nat) :
    (∃ r : Int, check_d08c58887238_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d08c58887238_16 .day 14, check_d08c58887238_16 .day 15, check_d08c58887238_16 .day 16, check_d08c58887238_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第十七条　审计机关委托的社会中介机构应当符合下列条件：
（一）依法成立，信誉良好，有健全的内部管理制度，近三年内未受过行业处理和相关行政处罚；
（二）具有与委托审计事项所需的相应资质；
（三）与委托审计的政府投资建设项目无利害关系。
全部条件 · 「审计机关委托的社会中介机构应当符合下列条件：」
-/
def check_53c7c4463d2e_17 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_53c7c4463d2e_17 (x1 x2 x3 : Bool) :
    check_53c7c4463d2e_17 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_53c7c4463d2e_17, and_assoc]
example : (check_53c7c4463d2e_17 true true true, check_53c7c4463d2e_17 true true false, check_53c7c4463d2e_17 false true true) =
    (true, false, false) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第十八条　审计机关聘请参加政府投资建设项目审计的人员应当符合下列条件：
（一）取得注册造价工程师、注册会计师资格证书或者相关专业资格（职称）证书；
（二）近三年内未受过行业处理和相关行政处罚；
（三）与参加审计的政府投资建设项目无利害关系。
全部条件 · 「审计机关聘请参加政府投资建设项目审计的人员应当符合下列条件：」
-/
def check_53c7c4463d2e_18 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_53c7c4463d2e_18 (x1 x2 x3 : Bool) :
    check_53c7c4463d2e_18 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_53c7c4463d2e_18, and_assoc]
example : (check_53c7c4463d2e_18 true true true, check_53c7c4463d2e_18 true true false, check_53c7c4463d2e_18 false true true) =
    (true, false, false) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第二十八条　审计机关授权下级审计机关进行政府投资建设项目审计的，被授权的审计机关应当在规定的期限内出具审计报告，并自出具审计报告之日起十个工作日内报授权审计机关备案。
工作日数余量 · 「自出具审计报告之日起十个工作日内」
-/
def check_53c7c4463d2e_28 := remaining .workday 10
theorem rule_53c7c4463d2e_28 (used : Nat) :
    (∃ r : Int, check_53c7c4463d2e_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_53c7c4463d2e_28 .workday 9, check_53c7c4463d2e_28 .workday 10, check_53c7c4463d2e_28 .workday 11, check_53c7c4463d2e_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第三十三条　被审计单位应当执行审计决定，并将应当缴纳的款项按照财政管理体制和国家有关规定缴入国库或财政专户；依法没收的违法所得和罚款，全部缴入国库。
被审计单位或者协助执行的有关主管部门应当自审计决定生效之日起三十日内将审计决定的执行情况书面报告审计机关。
日数余量 · 「自审计决定生效之日起三十日内」
-/
def check_53c7c4463d2e_33 := remaining .day 30
theorem rule_53c7c4463d2e_33 (used : Nat) :
    (∃ r : Int, check_53c7c4463d2e_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53c7c4463d2e_33 .day 29, check_53c7c4463d2e_33 .day 30, check_53c7c4463d2e_33 .day 31, check_53c7c4463d2e_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第三十八条　被审计单位在审计中拒绝、拖延提供与审计事项有关的资料，或者拒绝、阻挠审计的，由审计机关责令改正，并给予警告；拒不改正的，对被审计单位处以一万元以上五万元以下的罚款；对主要负责人、直接负责的主管人员和其他直接责任人员，由其所在单位、上级主管部门或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_53c7c4463d2e_38 := inBand 1000000 5000000
theorem rule_53c7c4463d2e_38 (fen : Nat) :
    check_53c7c4463d2e_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53c7c4463d2e_38 999999, check_53c7c4463d2e_38 1000000, check_53c7c4463d2e_38 5000000, check_53c7c4463d2e_38 5000001) =
    (false, true, true, false) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第三十九条　政府投资建设项目的建设单位以虚报、冒领、关联交易等手段骗取政府投资建设项目资金的，依法予以追回，没收违法所得，对单位给予警告或者通报批评。对其直接负责的主管人员和其他直接责任人员由其所在单位、上级主管部门或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任。
勘察、设计、施工、监理、采购、供货、咨询、代理等单位和个人以虚报、冒领、关联交易等手段骗取政府投资建设项目资金的，依法追回，给予警告，没收违法所得，并处骗取资金百分之十以上百分之五十以下的罚款；对其直接负责的主管人员和其他直接责任人员处以三千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_53c7c4463d2e_39 := inBand 300000 5000000
theorem rule_53c7c4463d2e_39 (fen : Nat) :
    check_53c7c4463d2e_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_53c7c4463d2e_39 299999, check_53c7c4463d2e_39 300000, check_53c7c4463d2e_39 5000000, check_53c7c4463d2e_39 5000001) =
    (false, true, true, false) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第四十一条　社会中介机构在政府投资建设项目审计中，出具虚假审计结果，违法收取费用、隐瞒审计中发现的违法、违规问题的，由审计机关责令限期改正，没收违法所得，并处一万元以上五万元以下的罚款，三年内不得委托其从事政府投资建设项目审计工作。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_53c7c4463d2e_41 := inBand 1000000 5000000
theorem rule_53c7c4463d2e_41 (fen : Nat) :
    check_53c7c4463d2e_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53c7c4463d2e_41 999999, check_53c7c4463d2e_41 1000000, check_53c7c4463d2e_41 5000000, check_53c7c4463d2e_41 5000001) =
    (false, true, true, false) := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文
第二十二条　政府非税收入有下列情形之一的，可以办理退付：
（一）发生技术性差错需要退付的；
（二）按照规定确认为误缴、多缴需要退付的；
（三）依法收取的待结算收入，符合有关规定需要退付的；
（四）因征收依据调整需要退付的；
（五）其他需要退付的情形。
任一情形 · 「政府非税收入有下列情形之一的，可以办理退付：」
-/
def check_f9862573d194_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9862573d194_22 (x1 x2 x3 x4 x5 : Bool) :
    check_f9862573d194_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9862573d194_22, and_assoc]
example : (check_f9862573d194_22 false false false false false, check_f9862573d194_22 false false false false true, check_f9862573d194_22 true false false false false) =
    (false, true, true) := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文
第三十一条　征收单位按照预算管理级次向同级财政部门领购政府非税收入票据。
征收单位应当严格执行政府非税收入票据领购、登记、保管、使用、核销、销毁等制度，确定专人负责，保证票据安全。
征收单位发现政府非税收入票据遗失、灭失的，应当在三个工作日内书面报告发放政府非税收入票据的财政部门，并在当地主要媒体上公告作废。
工作日数余量 · 「三个工作日内」
-/
def check_f9862573d194_31 := remaining .workday 3
theorem rule_f9862573d194_31 (used : Nat) :
    (∃ r : Int, check_f9862573d194_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_f9862573d194_31 .workday 2, check_f9862573d194_31 .workday 3, check_f9862573d194_31 .workday 4, check_f9862573d194_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文
第三十二条　任何单位和个人不得有下列行为：
（一）未经批准，擅自印制和使用政府非税收入票据；
（二）伪造、使用伪造的政府非税收入票据监制章或者票据防伪专用品；
（三）伪造、变造或者买卖、使用伪造、变造的政府非税收入票据；
（四）转借、转让、代开、买卖、涂改、擅自销毁政府非税收入票据；
（五）串用各种票据；
（六）其他未按规定使用政府非税收入票据的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_f9862573d194_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9862573d194_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9862573d194_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9862573d194_32, and_assoc]
example : (check_f9862573d194_32 false false false false false false, check_f9862573d194_32 false false false false false true, check_f9862573d194_32 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文
第三十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_7fe741706a5f_38 := reached 20220301
theorem rule_7fe741706a5f_38 (d : Nat) (h : check_7fe741706a5f_38 d) (later : Nat) (le : d ≤ later) :
    check_7fe741706a5f_38 later := reached_later h le
example : ¬ check_7fe741706a5f_38 20220228 ∧ check_7fe741706a5f_38 20220301 := by
  unfold check_7fe741706a5f_38 reached
  decide

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文
第七十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_377cd21f679c_76 := reached 20220301
theorem rule_377cd21f679c_76 (d : Nat) (h : check_377cd21f679c_76 d) (later : Nat) (le : d ≤ later) :
    check_377cd21f679c_76 later := reached_later h le
example : ¬ check_377cd21f679c_76 20220228 ∧ check_377cd21f679c_76 20220301 := by
  unfold check_377cd21f679c_76 reached
  decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第四十六条　有下列行为之一的，由城市管理部门处五十元以上二百元以下罚款：
（一）在建筑物、构筑物墙面、地面和其他公共设施上非法涂写、刻画、喷涂、粘贴的；
（二）随地吐痰、便溺，乱扔生活垃圾的；
（三）不即时清理犬只粪便的。
任一情形 · 「有下列行为之一的，由城市管理部门处五十元以上二百元以下罚款：」
-/
def check_ac54bbdeaf28_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ac54bbdeaf28_46 (x1 x2 x3 : Bool) :
    check_ac54bbdeaf28_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ac54bbdeaf28_46, and_assoc]
example : (check_ac54bbdeaf28_46 false false false, check_ac54bbdeaf28_46 false false true, check_ac54bbdeaf28_46 true false false) =
    (false, true, true) := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第四十八条　违反本条例规定，高空抛物的，由公安机关给予警告或者处一千元以上三千元以下罚款；造成他人损害的，依法承担法律责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_ac54bbdeaf28_48 := inBand 100000 300000
theorem rule_ac54bbdeaf28_48 (fen : Nat) :
    check_ac54bbdeaf28_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ac54bbdeaf28_48 99999, check_ac54bbdeaf28_48 100000, check_ac54bbdeaf28_48 300000, check_ac54bbdeaf28_48 300001) =
    (false, true, true, false) := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第四十九条　机动车驾驶人不按照规定礼让行人、从车辆内向外抛洒物品的，由公安机关交通管理部门处五十元以上二百元以下罚款。
行人闯红灯、跨越护栏或者非机动车驾驶人违反规定载人的，由公安机关交通管理部门处五十元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ac54bbdeaf28_49 := inBand 5000 20000
theorem rule_ac54bbdeaf28_49 (fen : Nat) :
    check_ac54bbdeaf28_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ac54bbdeaf28_49 4999, check_ac54bbdeaf28_49 5000, check_ac54bbdeaf28_49 20000, check_ac54bbdeaf28_49 20001) =
    (false, true, true, false) := by decide

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文
第十八条　在潞简王墓保护区域内，禁止下列行为：
（一）在设有禁止吸烟、禁火标志区域内吸烟、燃火；
（二）在文物、景物和保护设施上涂写、刻划、张贴和攀爬；
（三）未经许可，在设有禁止拍摄标志区域内进行拍摄活动；
（四）损坏保护设施；
（五）违规倾倒、堆放垃圾和排放粉尘、污水及有害气体；
（六）开山、采石及其他改变地形地貌的活动；
（七）其他损害文物、景物的行为。
禁止行为 · 「在潞简王墓保护区域内，禁止下列行为：」
-/
def check_380f58847a3a_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_380f58847a3a_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_380f58847a3a_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_380f58847a3a_18, and_assoc]
example : (check_380f58847a3a_18 false false false false false false false, check_380f58847a3a_18 false false false false false false true, check_380f58847a3a_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文
第二十一条　违反本条例第十八条规定的，由文物行政管理部门按照下列规定处罚：
（一）违反第（一）（二）（三）项规定的，责令改正，可以并处五十元以下罚款；
（二）违反第（四）项规定的，责令赔偿损失，可以并处二百元以上二千元以下罚款；
（三）违反第（六）项规定的，责令停止违法行为，可以并处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_380f58847a3a_21 := inBand 20000 200000
theorem rule_380f58847a3a_21 (fen : Nat) :
    check_380f58847a3a_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_380f58847a3a_21 19999, check_380f58847a3a_21 20000, check_380f58847a3a_21 200000, check_380f58847a3a_21 200001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第五十七条　经许可已经营业的旅游民宿，应当于正式营业后三十日内向当地县（市、区）人民政府文化和旅游主管部门备案。
日数余量 · 「三十日内」
-/
def check_3a12a0ee0679_57 := remaining .day 30
theorem rule_3a12a0ee0679_57 (used : Nat) :
    (∃ r : Int, check_3a12a0ee0679_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a12a0ee0679_57 .day 29, check_3a12a0ee0679_57 .day 30, check_3a12a0ee0679_57 .day 31, check_3a12a0ee0679_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十三条　违反本条例第二十八条第二款规定，进行非旅游开发活动、建设损害景观整体效果设施的，由县级以上人民政府文化和旅游主管部门责令停止建设、限期拆除、恢复原状；有违法所得的，没收违法所得；对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
在景区或者已经规划但尚未开发利用的旅游资源地域内，建设污染环境项目的，由县级以上人民政府生态环境主管部门责令停止建设、限期拆除、恢复原状，并处五十万元以上二百万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3a12a0ee0679_93 := inBand 1000000 5000000
theorem rule_3a12a0ee0679_93 (fen : Nat) :
    check_3a12a0ee0679_93 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3a12a0ee0679_93 999999, check_3a12a0ee0679_93 1000000, check_3a12a0ee0679_93 5000000, check_3a12a0ee0679_93 5000001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十四条　违反本条例第四十九条规定，毁坏具有特定历史价值建筑物或者构筑物的，由县级以上人民政府文化和旅游主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；对个人处十万元以上二十万元以下的罚款，对单位处二十万元以上五十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_3a12a0ee0679_94 := inBand 10000000 20000000
theorem rule_3a12a0ee0679_94 (fen : Nat) :
    check_3a12a0ee0679_94 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_3a12a0ee0679_94 9999999, check_3a12a0ee0679_94 10000000, check_3a12a0ee0679_94 20000000, check_3a12a0ee0679_94 20000001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十五条　违反本条例第六十六条第二项规定，在景区内随地便溺、吐痰、乱丢垃圾或者抽烟的，由县级以上人民政府文化和旅游主管部门处一百元以上三百元以下罚款。
违反第四项规定，攀爬、踩踏、刻划或者涂污文物的，由县级以上人民政府文化和旅游主管部门处一千元以上五千元以下罚款；造成损坏的，依法承担赔偿责任，并处五千元以上二万元以下罚款。
违反第六项规定，擅自进入未开放区域进行游览活动发生意外事故的，旅游活动组织者及被救助人应当承担实际产生的救援费用。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_3a12a0ee0679_95 := inBand 10000 30000
theorem rule_3a12a0ee0679_95 (fen : Nat) :
    check_3a12a0ee0679_95 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_3a12a0ee0679_95 9999, check_3a12a0ee0679_95 10000, check_3a12a0ee0679_95 30000, check_3a12a0ee0679_95 30001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十六条　违反本条例第七十条第一款规定，未经等级认定使用等级标志和称谓的，由县级以上人民政府文化和旅游主管部门责令改正，对旅游经营者处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3a12a0ee0679_96 := inBand 1000000 5000000
theorem rule_3a12a0ee0679_96 (fen : Nat) :
    check_3a12a0ee0679_96 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3a12a0ee0679_96 999999, check_3a12a0ee0679_96 1000000, check_3a12a0ee0679_96 5000000, check_3a12a0ee0679_96 5000001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十七条　违反本条例第八十条第二款规定，导游向游客索取小费的，由县级以上人民政府文化和旅游主管部门责令退还，处三千元以上一万元以下罚款；情节严重的，吊销导游证。
导游诱导、欺骗、强迫游客购物的，由县级以上人民政府文化和旅游主管部门责令改正，处五千元以上三万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销导游证。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_3a12a0ee0679_97 := inBand 300000 1000000
theorem rule_3a12a0ee0679_97 (fen : Nat) :
    check_3a12a0ee0679_97 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_3a12a0ee0679_97 299999, check_3a12a0ee0679_97 300000, check_3a12a0ee0679_97 1000000, check_3a12a0ee0679_97 1000001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十九条　违反本条例第八十三条规定，未在网站主页的显著位置标明旅游经营许可证和营业执照等信息的，由县级以上人民政府文化和旅游主管部门责令改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3a12a0ee0679_99 := inBand 500000 1000000
theorem rule_3a12a0ee0679_99 (fen : Nat) :
    check_3a12a0ee0679_99 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3a12a0ee0679_99 499999, check_3a12a0ee0679_99 500000, check_3a12a0ee0679_99 1000000, check_3a12a0ee0679_99 1000001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第一百条　违反本条例第八十五条规定，未取得旅行社业务经营许可从事经营性旅游业务的，由县级以上人民政府文化和旅游主管部门责令改正，没收违法所得，并处二万元以上十万元以下罚款，对有关责任人员，处五千元以上二万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3a12a0ee0679_100 := inBand 2000000 10000000
theorem rule_3a12a0ee0679_100 (fen : Nat) :
    check_3a12a0ee0679_100 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3a12a0ee0679_100 1999999, check_3a12a0ee0679_100 2000000, check_3a12a0ee0679_100 10000000, check_3a12a0ee0679_100 10000001) =
    (false, true, true, false) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第二十条　单位、业主或者暂住人员违反本条例有下列第（一）至（六）项行为之一的，由公安派出所处以五十元以下罚款或警告；有第（七）至（九）项行为之一，情节轻微、不构成犯罪的，由县（市、区）公安机关处以五十元以上二百元以下罚款：
（一）不按规定申报暂住户口登记、申领暂住证及暂住户口簿，经通知拒不办理的；
（二）冒用他人暂住证、暂住户口簿的；
（三）转让或出借暂住证的；
（四）故意涂改暂住证的；
（五）假报情况申领暂住证的；
（六）暂住证有效期满或住址变动，不按规定办理换领、缴销或变更登记手续的；
（七）非法买卖、窃取暂住证的；
（八）伪造、变造暂住证情节轻微的；
（九）妨碍或拒绝公安机关查验的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_97a24fc89460_20 := inBand 5000 20000
theorem rule_97a24fc89460_20 (fen : Nat) :
    check_97a24fc89460_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_97a24fc89460_20 4999, check_97a24fc89460_20 5000, check_97a24fc89460_20 20000, check_97a24fc89460_20 20001) =
    (false, true, true, false) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第二十一条　从事建筑、运输、采矿等行业和外来成建制务工单位以及个体工商业主违反本条例第十八条第（一）至（三）项规定之一的，由公安机关责令限期改正；逾期仍不改正的，由县（市、区）公安机关对单位或个体工商业主处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_97a24fc89460_21 := inBand 20000 200000
theorem rule_97a24fc89460_21 (fen : Nat) :
    check_97a24fc89460_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_97a24fc89460_21 19999, check_97a24fc89460_21 20000, check_97a24fc89460_21 200000, check_97a24fc89460_21 200001) =
    (false, true, true, false) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第二十三条　违反本条例第十八条第（四）项、第十九条第（四）、（五）项规定之一、情节轻微的，由县（市、区）公安机关对责任人处以一千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_97a24fc89460_23 := inBand 100000 500000
theorem rule_97a24fc89460_23 (fen : Nat) :
    check_97a24fc89460_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_97a24fc89460_23 99999, check_97a24fc89460_23 100000, check_97a24fc89460_23 500000, check_97a24fc89460_23 500001) =
    (false, true, true, false) := by decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文
第六十六条　违反本条例第二十八条第二款规定的，由卫生健康部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；拒不改正或者造成严重后果的，并处五万元以上三十万元以下罚款，对有关医务人员可以责令暂停一个月以上六个月以下执业活动。未依法取得医疗机构执业许可证，向未成年人提供医疗美容服务的，按照国家有关规定处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fdb00678f43a_66 := inBand 1000000 5000000
theorem rule_fdb00678f43a_66 (fen : Nat) :
    check_fdb00678f43a_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fdb00678f43a_66 999999, check_fdb00678f43a_66 1000000, check_fdb00678f43a_66 5000000, check_fdb00678f43a_66 5000001) =
    (false, true, true, false) := by decide

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文
第四十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_adac27b83a11_40 := reached 20230101
theorem rule_adac27b83a11_40 (d : Nat) (h : check_adac27b83a11_40 d) (later : Nat) (le : d ≤ later) :
    check_adac27b83a11_40 later := reached_later h le
example : ¬ check_adac27b83a11_40 20221231 ∧ check_adac27b83a11_40 20230101 := by
  unfold check_adac27b83a11_40 reached
  decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第二十五条　申请使用林地进行建设的单位和个人应当向县级以上人民政府林业主管部门提交下列文件：
（一）建设项目的批准文件；
（二）经批准的建设项目总平面布置图和地理位置图；
（三）被占用、征收、征用林地的图面资料；
（四）占用、征收、征用林地的协议以及被占用、征收、征用林地单位和个人的林权证复印件；
（五）如需采伐林木，还应当提交采伐林木的书面申请；
（六）其他应当提供的证明文件。
县级以上人民政府林业主管部门，应当于本部门受理之日起三十日内审核办理完毕。
日数余量 · 「三十日内」
-/
def check_d27e3fa95473_25 := remaining .day 30
theorem rule_d27e3fa95473_25 (used : Nat) :
    (∃ r : Int, check_d27e3fa95473_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d27e3fa95473_25 .day 29, check_d27e3fa95473_25 .day 30, check_d27e3fa95473_25 .day 31, check_d27e3fa95473_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第三十二条　未经审核批准，非法占用林地的，由县级以上人民政府林业主管部门责令退还非法占用的林地，依法赔偿损失，限期拆除或者没收在非法占用林地上的新建建筑物和其他设施，并处以每平方米五元以上十五元以下的罚款。
使用伪造、涂改的批准文件占用林地的，按照前款规定处理。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五元以上十五元以下的罚款」
-/
def check_d27e3fa95473_32 := inBand 500 1500
theorem rule_d27e3fa95473_32 (fen : Nat) :
    check_d27e3fa95473_32 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 1000 :=
  offset_iff 500 1500 fen (by decide)
example : (check_d27e3fa95473_32 499, check_d27e3fa95473_32 500, check_d27e3fa95473_32 1500, check_d27e3fa95473_32 1501) =
    (false, true, true, false) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第三十八条　未经批准擅自将林地改变为非林地，由县级以上人民政府林业主管部门责令限期恢复原状，并处以每平方米十元以上三十元以下罚款。
在林地内进行开垦、采矿、采石、采砂、取土、造墓、修筑工程设施、违反操作技术规程采脂、采种、挖笋、掘根、剥树皮、过度修枝及其他毁坏森林、林木、林地的行为，依法赔偿损失；由林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款；拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门组织代为补种，所需费用由违法者支付。
违法擅自开垦林地，对森林、林木未造成毁坏或者林地上没有森林、林木的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状，可以处非法毁坏林地每平方米十元以下的罚款。
被破坏的林地属于防护林林地和特种用途林林地的，依照本条例第三十六条的规定处理。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_d27e3fa95473_38 := inBand 1000 3000
theorem rule_d27e3fa95473_38 (fen : Nat) :
    check_d27e3fa95473_38 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_d27e3fa95473_38 999, check_d27e3fa95473_38 1000, check_d27e3fa95473_38 3000, check_d27e3fa95473_38 3001) =
    (false, true, true, false) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第二十五条　鼓励在生产、经营、管理和服务中采用推荐性标准。
有下列情形之一的，推荐性标准可以作为质量判定依据：
（一）合同约定采用的；
（二）企业明示采用的；
（三）没有强制性标准，且企业未声明执行其他标准或者作出质量承诺的。
任一情形 · 「有下列情形之一的，推荐性标准可以作为质量判定依据：」
-/
def check_e1751eec006a_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e1751eec006a_25 (x1 x2 x3 : Bool) :
    check_e1751eec006a_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e1751eec006a_25, and_assoc]
example : (check_e1751eec006a_25 false false false, check_e1751eec006a_25 false false true, check_e1751eec006a_25 true false false) =
    (false, true, true) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第三十一条　省、设区的市人民政府标准化行政主管部门应当定期组织地方标准复审，复审周期一般不超过五年。
复审周期届满六个月前，省、设区的市人民政府有关行政主管部门应当向同级标准化行政主管部门提出继续有效、修订或者废止的复审建议，由省、设区的市人民政府标准化行政主管部门确认后向社会公告。地方标准需要修订的，应当按照本条例规定的地方标准制定程序执行。
有下列情形之一的，应当及时复审：
（一）所依据的法律、法规或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准、地方标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）应当及时复审的其他情形。
任一情形 · 「有下列情形之一的，应当及时复审：」
-/
def check_e1751eec006a_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e1751eec006a_31 (x1 x2 x3 x4 : Bool) :
    check_e1751eec006a_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e1751eec006a_31, and_assoc]
example : (check_e1751eec006a_31 false false false false, check_e1751eec006a_31 false false false true, check_e1751eec006a_31 true false false false) =
    (false, true, true) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第五十条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_e1751eec006a_50 := reached 20240301
theorem rule_e1751eec006a_50 (d : Nat) (h : check_e1751eec006a_50 d) (later : Nat) (le : d ≤ later) :
    check_e1751eec006a_50 later := reached_later h le
example : ¬ check_e1751eec006a_50 20240229 ∧ check_e1751eec006a_50 20240301 := by
  unfold check_e1751eec006a_50 reached
  decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第十条　有下列情形之一的，按照国家和本省有关规定给予表彰、奖励：
（一）对档案收集、整理、保护、利用、信息化建设做出显著成绩的；
（二）对档案科学研究、技术创新、宣传教育、交流合作做出显著成绩的；
（三）在重大活动、突发事件应对活动相关档案工作中表现突出的；
（四）将重要或者珍贵档案捐献给国家的；
（五）同违反档案法律、法规的行为作斗争，表现突出的；
（六）长期从事档案工作，表现突出的。
任一情形 · 「有下列情形之一的，按照国家和本省有关规定给予表彰、奖励：」
-/
def check_072672fd3846_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_072672fd3846_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_072672fd3846_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_072672fd3846_10, and_assoc]
example : (check_072672fd3846_10 false false false false false false, check_072672fd3846_10 false false false false false true, check_072672fd3846_10 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第三十六条　档案馆应当为社会利用档案创造便利条件。
档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉；档案主管部门应当及时调查处理，并在接到投诉之日起六十日内将处理结果告知投诉人。
向档案馆移交、捐献、寄存档案的单位和个人，对该档案享有优先利用权，并可以对档案中不宜向社会公开的部分提出限制利用的意见，档案馆应当予以支持，提供便利。
日数余量 · 「六十日内」
-/
def check_072672fd3846_36 := remaining .day 60
theorem rule_072672fd3846_36 (used : Nat) :
    (∃ r : Int, check_072672fd3846_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_072672fd3846_36 .day 59, check_072672fd3846_36 .day 60, check_072672fd3846_36 .day 61, check_072672fd3846_36 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第六十二条　单位或者个人利用档案馆的档案，存在下列违法行为之一的，由县级以上档案主管部门给予警告，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款：
（一）丢失属于国家所有的档案的；
（二）擅自提供、抄录、复制、公布属于国家所有的档案的；
（三）篡改、损毁、伪造档案或者擅自销毁档案的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_072672fd3846_62 := inBand 1000000 10000000
theorem rule_072672fd3846_62 (fen : Nat) :
    check_072672fd3846_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_072672fd3846_62 999999, check_072672fd3846_62 1000000, check_072672fd3846_62 10000000, check_072672fd3846_62 10000001) =
    (false, true, true, false) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第四十四条　违反本条例规定，有下列行为之一未造成火灾事故的，由森林防灭火人员当场责令改正，并由县级以上人民政府林业主管部门给予警告，对个人并处三百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款；造成森林火灾的，责令其限期更新造林，赔偿损失，并处以损失额的一至三倍罚款；构成犯罪的，依法追究刑事责任：
（一）森林防火紧要期内经批准野外用火，而未按照本条例规定的操作要求用火的；
（二）森林防火紧要期内在林区使用枪械、电击狩猎的；
（三）森林高火险期内在林区及其边缘吸烟、烧荒、野炊、燃放烟花爆竹、销售燃放孔明灯、上坟烧纸、祭祀送灯、使用明火照明等野外用火的；
（四）林区经营宾馆、饭店、娱乐场所及各种旅游观光项目的单位和个人未配备必要的防火设施、器材的。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_af5eaa2da33e_44 := inBand 30000 300000
theorem rule_af5eaa2da33e_44 (fen : Nat) :
    check_af5eaa2da33e_44 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_af5eaa2da33e_44 29999, check_af5eaa2da33e_44 30000, check_af5eaa2da33e_44 300000, check_af5eaa2da33e_44 300001) =
    (false, true, true, false) := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文
第十五条　调运应施检疫的植物、植物产品，按下列程序办理植物检疫手续：
（一）从省外调入种子、苗木等繁殖材料和其他应施检疫的植物、植物产品时，调入单位或个人必须事先征得省植物检疫机构同意，并向调出单位或个人提出检疫要求，经调出地省级植物检疫机构或其委托的植物检疫机构根据检疫要求检疫合格，并出具植物检疫证书后，方准调入。对调入的种子、苗木等繁殖材料和其他应施检疫的植物、植物产品，调入地植物检疫机构应当查验植物检疫证书，必要时可以复检。
（二）调运出省的种子、苗木等繁殖材料和其他应施检疫的植物、植物产品，由省植物检疫机构或其委托的植物检疫机构根据调入单位和个人提出的检疫要求实施检疫。签发的《植物检疫证书》应加盖省植物检疫机构的检疫专用印章。
（三）省内县（市、区）间调运种子、苗木等繁殖材料和其他应施检疫的植物、植物产品时，调出单位或个人必须向所在地的植物检疫机构报检，经检疫合格并取得植物检疫证书后，方可调运。调入地植物检疫机构应当查验植物检疫证书，必要时可以复检。
植物检疫机构自受理调运检疫申请之日起，应当于七日内实施检疫，并核发检疫证书。情况特殊的，经省农业、林业行政主管部门批准，可以延长七日。
日数余量 · 「七日内」
-/
def check_1dfc8830a085_15 := remaining .day 7
theorem rule_1dfc8830a085_15 (used : Nat) :
    (∃ r : Int, check_1dfc8830a085_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1dfc8830a085_15 .day 6, check_1dfc8830a085_15 .day 7, check_1dfc8830a085_15 .day 8, check_1dfc8830a085_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文
第二十二条　从国外引进种子、苗木等繁殖材料（国家禁止进境的除外）的单位或个人，必须在对外签订贸易合同、协议三十日前向省植物检疫机构提出申请，并提供下列材料：
（一）引进植物在原产地的病虫发生情况；
（二）引进后的种植计划；
（三）种植地植物检疫机构出具的种植地点审核表；
（四）从同一原产地再次引进相同种苗时，应同时提供前次引进种苗种植期间疫情监测报告。
植物检疫机构应当在收到引进申请后十五日内进行审批。引进单位或个人应将对外检疫要求，列入贸易合同或科技合作、赠送、交换等协议。
日数余量 · 「十五日内」
-/
def check_1dfc8830a085_22 := remaining .day 15
theorem rule_1dfc8830a085_22 (used : Nat) :
    (∃ r : Int, check_1dfc8830a085_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1dfc8830a085_22 .day 14, check_1dfc8830a085_22 .day 15, check_1dfc8830a085_22 .day 16, check_1dfc8830a085_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文
第二十五条　有下列行为之一的，由农业植物检疫机构、森林植物检疫机构按照职责分工，责令改正，并可处以一千元以上一万元以下罚款；造成损失的，应当依法赔偿；构成犯罪的，依法追究刑事责任：
（一）未按照本条例规定办理检疫事项或者在报检过程中弄虚作假的；
（二）伪造、涂改、买卖、转让植物检疫单证、印章、标志、编号、封识的；
（三）未按照本条例规定调运、隔离试种或者生产应施检疫的植物、植物产品的；
（四）违反规定，擅自开拆植物、植物产品包装，调换植物、植物产品的；
（五）违反规定，加工、经营、试种未经检疫的种子、苗木等繁殖材料或者擅自种植未经审批的国外引进或从省外转口引进的种子、苗木等繁殖材料的；
（六）违反规定，承运、收寄无检疫证书的种子、苗木等繁殖材料和其他应施检疫的植物、植物产品的。
有前款第（一）、（二）、（三）、（四）项所列情形之一，尚不构成犯罪的，植物检疫机构可以没收非法所得。
对违反本条例规定调运的植物和植物产品，植物检疫机构有权予以扣留、封存、没收、销毁或者责令改变用途。销毁所需费用由责任人承担。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1dfc8830a085_25 := inBand 100000 1000000
theorem rule_1dfc8830a085_25 (fen : Nat) :
    check_1dfc8830a085_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1dfc8830a085_25 99999, check_1dfc8830a085_25 100000, check_1dfc8830a085_25 1000000, check_1dfc8830a085_25 1000001) =
    (false, true, true, false) := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文
第四十条　有下列行为之一的，由民政部门予以制止，责令改正：
（一）农村的公益性墓地对村民以外的人提供墓穴用地的；
（二）建造或恢复宗族墓地的。
任一情形 · 「有下列行为之一的，由民政部门予以制止，责令改正：」
-/
def check_64bafba1d763_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_64bafba1d763_40 (x1 x2 : Bool) :
    check_64bafba1d763_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_64bafba1d763_40]
example : (check_64bafba1d763_40 false false, check_64bafba1d763_40 false true, check_64bafba1d763_40 true false) =
    (false, true, true) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文
第十三条　经孕期检查，发现孕妇有下列情形之一的，应当进行产前诊断，并提出医学指导意见：
（一）羊水过多或过少的；
（二）胎儿发育异常或胎儿可能有畸形的；
（三）孕早期接触过有可能导致胎儿先天性缺陷物质的；
（四）曾经分娩过有先天性严重缺陷婴儿的；
（五）有血友病家族史的；
（六）省级以上卫生行政部门规定的其他情形。
任一情形 · 「经孕期检查，发现孕妇有下列情形之一的，应当进行产前诊断，并提出医学指导意见：」
-/
def check_e2026acef7d8_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e2026acef7d8_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e2026acef7d8_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e2026acef7d8_13, and_assoc]
example : (check_e2026acef7d8_13 false false false false false false, check_e2026acef7d8_13 false false false false false true, check_e2026acef7d8_13 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文
第十五条　经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）因患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：」
-/
def check_e2026acef7d8_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e2026acef7d8_15 (x1 x2 x3 : Bool) :
    check_e2026acef7d8_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e2026acef7d8_15, and_assoc]
example : (check_e2026acef7d8_15 false false false, check_e2026acef7d8_15 false false true, check_e2026acef7d8_15 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
