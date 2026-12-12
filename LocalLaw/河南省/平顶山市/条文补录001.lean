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

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文
第三十八条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_06d138934ef5_38 := reached 20220801
theorem rule_06d138934ef5_38 (d : Nat) (h : check_06d138934ef5_38 d) (later : Nat) (le : d ≤ later) :
    check_06d138934ef5_38 later := reached_later h le
example : ¬ check_06d138934ef5_38 20220731 ∧ check_06d138934ef5_38 20220801 := by
  unfold check_06d138934ef5_38 reached
  decide

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第十一条　经依法批准的传统村落保护发展规划不得擅自修改。
具有下列情形之一，确需修改保护发展规划的，应当按照原审批程序报送审批：
（一）保护发展规划所依据的法律、法规或者上位规划发生调整，影响原规划实施的；
（二）因自然灾害或者重大事故等原因，致使保护发展规划的内容需要作出重大调整的；
（三）因国家、省重大工程建设确需修改的；
（四）经县级以上人民政府评估确需修改的。
任一情形 · 「具有下列情形之一，确需修改保护发展规划的，应当按照原审批程序报送审批：」
-/
def check_de5ed7ab6582_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_de5ed7ab6582_11 (x1 x2 x3 x4 : Bool) :
    check_de5ed7ab6582_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_de5ed7ab6582_11, and_assoc]
example : (check_de5ed7ab6582_11 false false false false, check_de5ed7ab6582_11 false false false true, check_de5ed7ab6582_11 true false false false) =
    (false, true, true) := by decide

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第十六条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用传统村落保护发展规划确定保留的园林绿地、林地、湿地等；
（三）生产、加工、储存爆炸性、易燃性、放射性、毒害性、腐蚀性等物品；
（四）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设；
（五）擅自拆除、迁建传统建筑或者拆卸传统建筑构件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_de5ed7ab6582_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_de5ed7ab6582_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_de5ed7ab6582_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_de5ed7ab6582_16, and_assoc]
example : (check_de5ed7ab6582_16 false false false false false false, check_de5ed7ab6582_16 false false false false false true, check_de5ed7ab6582_16 true false false false false false) =
    (false, true, true) := by decide

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第二十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_de5ed7ab6582_27 := reached 20240301
theorem rule_de5ed7ab6582_27 (d : Nat) (h : check_de5ed7ab6582_27 d) (later : Nat) (le : d ≤ later) :
    check_de5ed7ab6582_27 later := reached_later h le
example : ¬ check_de5ed7ab6582_27 20240229 ∧ check_de5ed7ab6582_27 20240301 := by
  unfold check_de5ed7ab6582_27 reached
  decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第九条　电梯的安装，应当由电梯制造单位或者其委托、同意的依法取得相应许可的单位进行。电梯制造单位委托或者同意其他单位安装的，应当对其安装活动进行安全指导和监控。
安装施工单位应当在验收后三十日内将相关资料和文件移交电梯使用单位。电梯使用单位应当将其存入该电梯的安全技术档案。
日数余量 · 「三十日内」
-/
def check_9e69ad47517e_9 := remaining .day 30
theorem rule_9e69ad47517e_9 (used : Nat) :
    (∃ r : Int, check_9e69ad47517e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e69ad47517e_9 .day 29, check_9e69ad47517e_9 .day 30, check_9e69ad47517e_9 .day 31, check_9e69ad47517e_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第十六条　电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测机构开展安全评估，并根据评估报告对电梯进行修理、改造或者更新：
（一）整机投入使用满十五年；
（二）因故障导致人员死亡或者严重人身伤害；
（三）故障频率高或者投诉多；
（四）因人为因素造成电梯严重损坏；
（五）因受水灾、火灾、地震、雷击等灾害影响电梯安全运行；
（六）其他需要进行修理、改造或者更新的情形。
任一情形 · 「电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测机构开展安全评估，并根据评估报告对电梯进行修理、改造或者更新：」
-/
def check_9e69ad47517e_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e69ad47517e_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e69ad47517e_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e69ad47517e_16, and_assoc]
example : (check_9e69ad47517e_16 false false false false false false, check_9e69ad47517e_16 false false false false false true, check_9e69ad47517e_16 true false false false false false) =
    (false, true, true) := by decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第二十一条　电梯使用单位违反本条例第十二条第二款规定的，由市场监督管理主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9e69ad47517e_21 := inBand 1000000 10000000
theorem rule_9e69ad47517e_21 (fen : Nat) :
    check_9e69ad47517e_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9e69ad47517e_21 999999, check_9e69ad47517e_21 1000000, check_9e69ad47517e_21 10000000, check_9e69ad47517e_21 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第二十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_9e69ad47517e_25 := reached 20250301
theorem rule_9e69ad47517e_25 (d : Nat) (h : check_9e69ad47517e_25 d) (later : Nat) (le : d ≤ later) :
    check_9e69ad47517e_25 later := reached_later h le
example : ¬ check_9e69ad47517e_25 20250228 ∧ check_9e69ad47517e_25 20250301 := by
  unfold check_9e69ad47517e_25 reached
  decide

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文
第十四条　乡镇人民政府收到申请后，应当组织农业农村、自然资源、房屋建设管理等相关机构进行审查，涉及林业、电力、水利、交通等管理的，应当征求相关部门意见。对符合条件的，应当于收到申请之日起十个工作日内发放《农村宅基地批准书》和《乡村建设规划许可证》。对不符合条件的及时告知村民委员会。
村民取得《农村宅基地批准书》和《乡村建设规划许可证》后，应当在开工前到乡镇人民政府办事窗口提出建房开工申请。乡镇人民政府应当自接到申请之日起五个工作日内完成审核和现场开工查验。符合开工条件的，可以开工建设。
工作日数余量 · 「十个工作日内」
-/
def check_c797a636dfcc_14 := remaining .workday 10
theorem rule_c797a636dfcc_14 (used : Nat) :
    (∃ r : Int, check_c797a636dfcc_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c797a636dfcc_14 .workday 9, check_c797a636dfcc_14 .workday 10, check_c797a636dfcc_14 .workday 11, check_c797a636dfcc_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第二十六条　违法建设有下列情形之一的，属于应当拆除的情形：
（一）未取得建设工程规划许可证，并且不符合控制性详细规划的强制性内容或者超过规划条件确定的容积率、建筑密度、建筑高度的；
（二）超过建设工程规划许可证确定的建筑面积或者建筑高度，并且超出规定的合理误差范围的；
（三）在已经竣工验收的建设工程用地范围内擅自新建、改建、扩建的；
（四）侵占城镇道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；
（五）法律、法规规定应当拆除的其他情形。
任一情形 · 「违法建设有下列情形之一的，属于应当拆除的情形：」
-/
def check_fc9e81568cf3_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fc9e81568cf3_26 (x1 x2 x3 x4 x5 : Bool) :
    check_fc9e81568cf3_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fc9e81568cf3_26, and_assoc]
example : (check_fc9e81568cf3_26 false false false false false, check_fc9e81568cf3_26 false false false false true, check_fc9e81568cf3_26 true false false false false) =
    (false, true, true) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第二十七条　违法建设有下列情形之一的，属于不能拆除应当依法没收实物或者违法收入的情形：
（一）实施拆除可能损害无过错利害关系人合法权益或者对公共利益造成重大损害的；
（二）现有拆除技术或者地理环境不能实施拆除的；
（三）局部拆除会影响合法建筑物、构筑物主体结构安全或者整体拆除会严重影响相邻建筑物、构筑物主体结构安全的。
城乡规划主管部门在作出违法建筑物、构筑物属于不能拆除情形认定前，应当委托具有相应资质的机构进行鉴定，并组织有关专家、有关部门、利害关系人举行听证。
城乡规划主管部门应当参照鉴定结论和听证意见，依法作出行政处罚决定。城乡规划主管部门应当在行政处罚决定生效后十日内，将没收的实物移交同级财政部门处理。财政部门依法处置后，取得以上实物的当事人凭财政部门出具的证明，可以向有关行政主管部门申请办理用地、规划、不动产登记等手续。
日数余量 · 「十日内」
-/
def check_fc9e81568cf3_27 := remaining .day 10
theorem rule_fc9e81568cf3_27 (used : Nat) :
    (∃ r : Int, check_fc9e81568cf3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fc9e81568cf3_27 .day 9, check_fc9e81568cf3_27 .day 10, check_fc9e81568cf3_27 .day 11, check_fc9e81568cf3_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第三十二条　当事人未在强制拆除公告规定的期限内搬离财物的，处理机关应当邀请无利害关系人见证或者公证机关公证，将财物登记、制作物品清单并搬离。物品清单应当加盖行政机关印章，并载明下列事项：
（一）当事人姓名或者名称、地址；
（二）财物的名称、种类、规格、数量和完好程度；
（三）当事人取回财物的时间和途径；
（四）行政机关的名称和日期。
物品清单应当经当事人签名或者盖章，当场交付当事人。当事人不到场或者拒绝签名的，可以由无利害关系人见证或者由公证机关现场公证后，由处理机关临时代为保管相关财物；当事人应当在强制拆除之日起二十日内到指定地点领取财物；逾期不领取的，处理机关应当发布招领公告，当事人应当在发布招领公告之日起六十日内领取；当事人逾期不领取的，由处理机关依法办理提存；提存、保管费用和逾期不领取造成的损失，由当事人承担。
日数余量 · 「二十日内」
-/
def check_fc9e81568cf3_32 := remaining .day 20
theorem rule_fc9e81568cf3_32 (used : Nat) :
    (∃ r : Int, check_fc9e81568cf3_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fc9e81568cf3_32 .day 19, check_fc9e81568cf3_32 .day 20, check_fc9e81568cf3_32 .day 21, check_fc9e81568cf3_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第三十八条　处理机关、有关部门有下列情形之一的，由其上级人民政府主管部门、本级人民政府或者监察机关依据职权责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对依法应当编制城乡规划而未组织编制，或者未按照法定程序编制、审批、修改城乡规划的；
（二）未按照法律、法规和本条例规定履行城乡规划行政许可职责，对城乡规划行政许可实施情况未落实监督、检查、管理职责，情节严重的；
（三）未按照法律、法规和本条例规定履行监督检查、日常巡查职责，未及时发现违法建设或者发现后不报告、不制止、不及时处理，情节严重的；
（四）为违法建设项目批准核拨扶持资金的；
（五）未按照通知要求，仍为违法建设当事人办理相关证照、登记、备案的；
（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「处理机关、有关部门有下列情形之一的，由其上级人民政府主管部门、本级人民政府或者监察机关依据职权责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_fc9e81568cf3_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fc9e81568cf3_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fc9e81568cf3_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fc9e81568cf3_38, and_assoc]
example : (check_fc9e81568cf3_38 false false false false false false, check_fc9e81568cf3_38 false false false false false true, check_fc9e81568cf3_38 true false false false false false) =
    (false, true, true) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第四十一条　违反本条例第二十三条第一款规定的，由城乡规划主管部门责令改正；未按照要求改正的，没收违法所得，可处五万元以上二十万元以下罚款。
违反本条例第二十三条第二款规定的，由城乡规划主管部门责令改正；未按照要求改正的，处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_fc9e81568cf3_41 := inBand 5000000 20000000
theorem rule_fc9e81568cf3_41 (fen : Nat) :
    check_fc9e81568cf3_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_fc9e81568cf3_41 4999999, check_fc9e81568cf3_41 5000000, check_fc9e81568cf3_41 20000000, check_fc9e81568cf3_41 20000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十四条　违反本条例第十五条第二款、第三款，第十九条第二款规定的，由城市管理部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_93cc26c20709_24 := inBand 500000 1000000
theorem rule_93cc26c20709_24 (fen : Nat) :
    check_93cc26c20709_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_93cc26c20709_24 499999, check_93cc26c20709_24 500000, check_93cc26c20709_24 1000000, check_93cc26c20709_24 1000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十五条　违反本条例第二十条第一项至第三项规定的，由城市管理部门责令改正；拒不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_93cc26c20709_25 := inBand 200000 500000
theorem rule_93cc26c20709_25 (fen : Nat) :
    check_93cc26c20709_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_93cc26c20709_25 199999, check_93cc26c20709_25 200000, check_93cc26c20709_25 500000, check_93cc26c20709_25 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十六条　违反本条例第二十二条第四项规定的，由城市管理部门责令改正，没收违法所得；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第二十二条第五项、第六项规定的，由城市管理部门责令改正；拒不改正的，处一百元罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_93cc26c20709_26 := inBand 20000 200000
theorem rule_93cc26c20709_26 (fen : Nat) :
    check_93cc26c20709_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_93cc26c20709_26 19999, check_93cc26c20709_26 20000, check_93cc26c20709_26 200000, check_93cc26c20709_26 200001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第三十九条　禁止下列扰乱乘车秩序、妨害城市公共汽车客运安全的行为：
（一）辱骂、殴打、拉拽驾驶员，抢夺运营车辆方向盘、变速杆等操纵装置，以及其他妨害安全驾驶的行为；
（二）非法拦截、强行上下运营车辆；
（三）携带易燃、易爆、毒害性、放射性、腐蚀性以及管制刀具等其他危及人身和财产安全的物品；
（四）擅自操作有警示标识的车辆按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（五）在城市公共汽车客运场站及其出入口通道擅自停放非城市公共汽车客运车辆、堆放杂物或者摆摊设点等；
（六）违反规定进入公共汽车客运车辆专用道；
（七）擅自进入车辆调度中心、车辆基地或者其他明示禁入的区域；
（八）在公交站点前后三十米内停放其他社会车辆；
（九）其他扰乱乘车秩序、妨害客运安全的行为。
禁止行为 · 「禁止下列扰乱乘车秩序、妨害城市公共汽车客运安全的行为：」
-/
def check_010104d99d63_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_010104d99d63_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_010104d99d63_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_010104d99d63_39, and_assoc]
example : (check_010104d99d63_39 false false false false false false false false false, check_010104d99d63_39 false false false false false false false false true, check_010104d99d63_39 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十三条　违反第十九条第一款规定，未取得城市公共汽车客运线路特许经营协议从事城市公共汽车客运运营的，由交通运输主管部门责令改正，没收违法所得，并处以三万元以上五万元以下罚款；违反第十九条第二款规定，转让、出租或者变相转让、出租城市公共汽车客运线路运营权的，由交通运输主管部门责令改正，没收违法所得，并处以一万元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_010104d99d63_43 := inBand 3000000 5000000
theorem rule_010104d99d63_43 (fen : Nat) :
    check_010104d99d63_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_010104d99d63_43 2999999, check_010104d99d63_43 3000000, check_010104d99d63_43 5000000, check_010104d99d63_43 5000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十四条　违反第二十三条第二款规定，城市公共汽车客运经营者擅自调整线路的，由交通运输主管部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_010104d99d63_44 := inBand 1000000 3000000
theorem rule_010104d99d63_44 (fen : Nat) :
    check_010104d99d63_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_010104d99d63_44 999999, check_010104d99d63_44 1000000, check_010104d99d63_44 3000000, check_010104d99d63_44 3000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十五条　违反第二十七条规定，城市公共汽车客运经营者聘用不符合条件的人员担任驾驶员的，由交通运输主管部门责令改正，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_010104d99d63_45 := inBand 500000 1000000
theorem rule_010104d99d63_45 (fen : Nat) :
    check_010104d99d63_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_010104d99d63_45 499999, check_010104d99d63_45 500000, check_010104d99d63_45 1000000, check_010104d99d63_45 1000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十七条　违反第三十五条第一款规定，城市公共汽车客运经营者未按照规定对城市公共汽车客运设施进行定期维护或者及时抢修的，由交通运输主管部门责令改正，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_010104d99d63_47 := inBand 500000 2000000
theorem rule_010104d99d63_47 (fen : Nat) :
    check_010104d99d63_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_010104d99d63_47 499999, check_010104d99d63_47 500000, check_010104d99d63_47 2000000, check_010104d99d63_47 2000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十八条　违反第三十六条规定，未按照规定设置车辆安全警示标识或者配备安全应急设备的，由交通运输主管部门责令改正，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_010104d99d63_48 := inBand 500000 1000000
theorem rule_010104d99d63_48 (fen : Nat) :
    check_010104d99d63_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_010104d99d63_48 499999, check_010104d99d63_48 500000, check_010104d99d63_48 1000000, check_010104d99d63_48 1000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第四十九条　违反第四十条规定的，由交通运输主管部门责令停止违法行为，限期恢复原状或者赔偿损失，并处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_010104d99d63_49 := inBand 200000 500000
theorem rule_010104d99d63_49 (fen : Nat) :
    check_010104d99d63_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_010104d99d63_49 199999, check_010104d99d63_49 200000, check_010104d99d63_49 500000, check_010104d99d63_49 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第五十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_010104d99d63_51 := reached 20210101
theorem rule_010104d99d63_51 (d : Nat) (h : check_010104d99d63_51 d) (later : Nat) (le : d ≤ later) :
    check_010104d99d63_51 later := reached_later h le
example : ¬ check_010104d99d63_51 20201231 ∧ check_010104d99d63_51 20210101 := by
  unfold check_010104d99d63_51 reached
  decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第十五条　有下列行为之一的，应当经城市市容和环境卫生行政主管部门同意后，依法办理审批手续：
（一）在城市道路两侧或者公共场地设置商亭、候车站棚、固定摊点、宣传栏等；
（二）道路开口。
任一情形 · 「有下列行为之一的，应当经城市市容和环境卫生行政主管部门同意后，依法办理审批手续：」
-/
def check_f98936faa82b_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f98936faa82b_15 (x1 x2 : Bool) :
    check_f98936faa82b_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f98936faa82b_15]
example : (check_f98936faa82b_15 false false, check_f98936faa82b_15 false true, check_f98936faa82b_15 true false) =
    (false, true, true) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第三十九条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶）、口香糖渣等废弃物；
（三）乱丢电池、荧光灯管、显示器等特殊废弃物；
（四）乱扔动物尸体；
（五）其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_f98936faa82b_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f98936faa82b_39 (x1 x2 x3 x4 x5 : Bool) :
    check_f98936faa82b_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f98936faa82b_39, and_assoc]
example : (check_f98936faa82b_39 false false false false false, check_f98936faa82b_39 false false false false true, check_f98936faa82b_39 true false false false false) =
    (false, true, true) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十一条　违反第十条第一项、第二项规定的，责令限期改正；逾期不改正的，对责任人处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_f98936faa82b_41 := inBand 20000 200000
theorem rule_f98936faa82b_41 (fen : Nat) :
    check_f98936faa82b_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f98936faa82b_41 19999, check_f98936faa82b_41 20000, check_f98936faa82b_41 200000, check_f98936faa82b_41 200001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十二条　违反第十一条第一款、第二款规定的，责令限期改正；逾期不改正的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。
违反第十一条第三款规定的，责令立即改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f98936faa82b_42 := inBand 100000 500000
theorem rule_f98936faa82b_42 (fen : Nat) :
    check_f98936faa82b_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f98936faa82b_42 99999, check_f98936faa82b_42 100000, check_f98936faa82b_42 500000, check_f98936faa82b_42 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十三条　违反第十三条、第二十条规定的，按照下列规定处罚：
（一）擅自挖掘城市道路、未按照批准要求进行挖掘或者经批准挖掘城市道路竣工后不及时清理现场、恢复原状的，由市政工程行政主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款；
（二）擅自在城市道路设置斜坡、台阶等影响城市市容的，或者设置地桩、地锁等障碍物圈占道路、公共场地的，由城市市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处以一百元以上五百元以下罚款；
（三）擅自改变、移动地桩等市政设施的，由城市市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款；造成损失的，照价赔偿。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f98936faa82b_43 := inBand 500000 2000000
theorem rule_f98936faa82b_43 (fen : Nat) :
    check_f98936faa82b_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f98936faa82b_43 499999, check_f98936faa82b_43 500000, check_f98936faa82b_43 2000000, check_f98936faa82b_43 2000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十四条　违反第十四条第一款、第二款规定的，责令立即改正；拒不改正的，处以二百元以上二千元以下罚款。
违反本条例第十四条第三款规定的，责令立即改正；拒不改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_f98936faa82b_44 := inBand 20000 200000
theorem rule_f98936faa82b_44 (fen : Nat) :
    check_f98936faa82b_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f98936faa82b_44 19999, check_f98936faa82b_44 20000, check_f98936faa82b_44 200000, check_f98936faa82b_44 200001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十五条　违反第十五条第一项规定的，责令停止违法行为，限期清理、拆除、恢复原状，并处五百元以上一千元以下罚款；逾期未拆除的，依法强制拆除。
违反第十五条第二项规定的，责令停止违法行为，限期恢复原状，并处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f98936faa82b_45 := inBand 50000 100000
theorem rule_f98936faa82b_45 (fen : Nat) :
    check_f98936faa82b_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f98936faa82b_45 49999, check_f98936faa82b_45 50000, check_f98936faa82b_45 100000, check_f98936faa82b_45 100001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十七条　违反第十八条第一款规定，在当地人民政府禁止的时段和区域进行露天烧烤或者为露天烧烤提供场所的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_f98936faa82b_47 := inBand 50000 500000
theorem rule_f98936faa82b_47 (fen : Nat) :
    check_f98936faa82b_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f98936faa82b_47 49999, check_f98936faa82b_47 50000, check_f98936faa82b_47 500000, check_f98936faa82b_47 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十八条　违反第十九条规定的，责令限期改正；逾期不改正的，按照下列规定处罚：
（一）在主要街道和重点区域上空新建架空管线设施的，处以二千元以上二万元以下罚款；
（二）对暂不能入地的架空管线，未采取有效措施进行规范致使凌乱悬挂的，处以一千元以上五千元以下罚款；
（三）废弃的杆、管、箱、井、线等设施，其所有权人或者管理人拒不清除的，依法强制拆除，并处一千元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f98936faa82b_48 := inBand 200000 2000000
theorem rule_f98936faa82b_48 (fen : Nat) :
    check_f98936faa82b_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f98936faa82b_48 199999, check_f98936faa82b_48 200000, check_f98936faa82b_48 2000000, check_f98936faa82b_48 2000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十九条　违反第二十二条规定的，责令立即改正；拒不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f98936faa82b_49 := inBand 50000 200000
theorem rule_f98936faa82b_49 (fen : Nat) :
    check_f98936faa82b_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f98936faa82b_49 49999, check_f98936faa82b_49 50000, check_f98936faa82b_49 200000, check_f98936faa82b_49 200001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第五十一条　违反第二十四条第一款规定，擅自设置大型户外广告的，责令限期改正；逾期不改正的，依法强制拆除，并处一万元以上十万元以下罚款。
违反第二十四条第二款规定的，责令限期改正；逾期不改正的，依法强制拆除，并处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f98936faa82b_51 := inBand 1000000 10000000
theorem rule_f98936faa82b_51 (fen : Nat) :
    check_f98936faa82b_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f98936faa82b_51 999999, check_f98936faa82b_51 1000000, check_f98936faa82b_51 10000000, check_f98936faa82b_51 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第五十二条　违反第二十五条第三款、第二十九条第一款规定的，按照下列规定处罚：
（一）擅自移动、损坏灯光设施或者环境卫生设施的，责令恢复原状，并处五百元以上三千元以下罚款；造成损失的，照价赔偿；
（二）擅自拆除灯光设施的，责令限期改正，并处一千元以上一万元以下罚款；
（三）擅自关闭、闲置、拆除生活垃圾处置设施的，责令改正，没收违法所得，并处十万元以上一百万元以下罚款；擅自关闭、闲置、拆除生活垃圾处置设施以外的其他环境卫生设施的，处以三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_f98936faa82b_52 := inBand 50000 300000
theorem rule_f98936faa82b_52 (fen : Nat) :
    check_f98936faa82b_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_f98936faa82b_52 49999, check_f98936faa82b_52 50000, check_f98936faa82b_52 300000, check_f98936faa82b_52 300001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第五十三条　违反第三十五条规定的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_f98936faa82b_53 := inBand 200000 2000000
theorem rule_f98936faa82b_53 (fen : Nat) :
    check_f98936faa82b_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f98936faa82b_53 199999, check_f98936faa82b_53 200000, check_f98936faa82b_53 2000000, check_f98936faa82b_53 2000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第五十四条　违反第三十八条、第三十九条第一项至第四项规定的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_f98936faa82b_54 := inBand 10000 100000
theorem rule_f98936faa82b_54 (fen : Nat) :
    check_f98936faa82b_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f98936faa82b_54 9999, check_f98936faa82b_54 10000, check_f98936faa82b_54 100000, check_f98936faa82b_54 100001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第十八条　城市绿化行政主管部门应当加强对附属绿化工程建设情况的监督检查，并给予技术指导。
建设工程项目竣工验收后三十日内，建设单位应当将附属绿化工程的竣工资料报城市绿化行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_64d87ce544c6_18 := remaining .day 30
theorem rule_64d87ce544c6_18 (used : Nat) :
    (∃ r : Int, check_64d87ce544c6_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_64d87ce544c6_18 .day 29, check_64d87ce544c6_18 .day 30, check_64d87ce544c6_18 .day 31, check_64d87ce544c6_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第三十三条　电力、通讯、照明、有线电视、交通等单位因架设线路或者线路安全需要修剪树木的，应当经树木管护责任人同意，并在城市绿化专业单位指导下修剪，或者支付费用，由城市绿化专业单位修剪。因建设工程施工确需修剪城市树木的，应当经树木管护责任人同意后，由城市绿化专业单位修剪，修剪的费用由建设单位承担。
有下列情形之一，确需扶正或者砍伐城市树木的，有关单位和个人可以先行处理，但应当在事后三个工作日内向城市绿化行政主管部门报告；砍伐树木的，按照规定补办相关手续：
（一）因不可抗力造成树木倾斜危及管线、交通设施、建筑物、构筑物安全；
（二）因抢险救灾、突发事件处置等紧急情况；
（三）法律、法规规定的其他情形。
工作日数余量 · 「三个工作日内」
-/
def check_64d87ce544c6_33 := remaining .workday 3
theorem rule_64d87ce544c6_33 (used : Nat) :
    (∃ r : Int, check_64d87ce544c6_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_64d87ce544c6_33 .workday 2, check_64d87ce544c6_33 .workday 3, check_64d87ce544c6_33 .workday 4, check_64d87ce544c6_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第四十条　违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反第十一条规定，未按照批准的绿地率建设附属绿地的，责令限期改正；逾期不改正的，按照所缺绿地面积，处以每平方米五千元以上三万元以下罚款；
（二）违反第十五条规定，未按时完成绿化任务的，责令限期完成；逾期未完成的，按照未完成的绿地面积，处以每日每平方米十元以上三十元以下罚款；
（三）违反第十八条第二款规定，建设单位未及时备案的，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定予以处罚：」
-/
def check_64d87ce544c6_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_64d87ce544c6_40 (x1 x2 x3 : Bool) :
    check_64d87ce544c6_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_64d87ce544c6_40, and_assoc]
example : (check_64d87ce544c6_40 false false false, check_64d87ce544c6_40 false false true, check_64d87ce544c6_40 true false false) =
    (false, true, true) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第四十三条　违反本条例规定，有下列行为之一的，按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第二十六条第一款规定，擅自改变城市绿化规划用地性质或者破坏城市绿化规划用地地形、地貌、水体和植被的，责令限期恢复原状；逾期不恢复的，处以每平方米一千元以上五千元以下罚款；
（二）违反第二十七条第一款规定，擅自占用城市绿地的，责令限期退还、恢复原状；逾期不改正的，处以每平方米一千元以上五千元以下罚款；
（三）违反第二十七条第三款规定，临时占用城市绿地期满后未按照规定期限恢复绿地原状，从逾期之日起，处以每日每平方米五十元以上一百元以下罚款；
（四）违反第二十九条第一款规定，对不服从公园绿地管理单位管理的商业、服务摊点，给予警告，可以并处一百元以上五百元以下罚款；
（五）违反第二十九条第二款、第三款规定之一的，责令限期改正；拒不改正的，处以一千元以上五千元以下罚款；
（六）违反第三十一条规定，擅自移植、砍伐城市树木的，处以每株二千元以上二万元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_64d87ce544c6_43 := inBand 5000 10000
theorem rule_64d87ce544c6_43 (fen : Nat) :
    check_64d87ce544c6_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_64d87ce544c6_43 4999, check_64d87ce544c6_43 5000, check_64d87ce544c6_43 10000, check_64d87ce544c6_43 10001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第四十四条　违反本条例第三十四条规定，有下列行为之一的，责令停止侵害，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项、第二项、第四项、第五项规定的，责令改正；逾期不改正的，处以一百元以上一千元以下罚款；
（二）违反第六项规定的，责令限期恢复原状；逾期不恢复的，处以每平方米五百元以上一千元以下罚款；
（三）违反第七项规定的，责令限期拆除；逾期不拆除的，处以每处五千元以上一万元以下罚款；
（四）违反第八项规定的，责令限期迁出或者拆除；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_64d87ce544c6_44 := inBand 10000 100000
theorem rule_64d87ce544c6_44 (fen : Nat) :
    check_64d87ce544c6_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_64d87ce544c6_44 9999, check_64d87ce544c6_44 10000, check_64d87ce544c6_44 100000, check_64d87ce544c6_44 100001) =
    (false, true, true, false) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第三十条　违反本条例第十二条第一款第一项、第三项至第六项规定的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_9665922ead78_30 := inBand 200000 500000
theorem rule_9665922ead78_30 (fen : Nat) :
    check_9665922ead78_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_9665922ead78_30 199999, check_9665922ead78_30 200000, check_9665922ead78_30 500000, check_9665922ead78_30 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第三十二条　违反本条例第二十七条第二项规定的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处一百元以上五百元以下罚款。
违反本条例第二十七条第三项规定的，由消防救援机构或者公安派出所责令改正；拒不改正的，处二百元罚款。
违反本条例第二十七条第七项规定的，由住房城乡建设部门或者消防救援机构责令限期改正，恢复原状，对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9665922ead78_32 := inBand 500000 5000000
theorem rule_9665922ead78_32 (fen : Nat) :
    check_9665922ead78_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9665922ead78_32 499999, check_9665922ead78_32 500000, check_9665922ead78_32 5000000, check_9665922ead78_32 5000001) =
    (false, true, true, false) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第三十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_9665922ead78_35 := reached 20240101
theorem rule_9665922ead78_35 (d : Nat) (h : check_9665922ead78_35 d) (later : Nat) (le : d ≤ later) :
    check_9665922ead78_35 later := reached_later h le
example : ¬ check_9665922ead78_35 20231231 ∧ check_9665922ead78_35 20240101 := by
  unfold check_9665922ead78_35 reached
  decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第二十一条　违反本条例第十二条、第十三条、第十四条、第十五条、第十六条、第十七条规定，由住房城乡建设、城市管理、交通运输、水利等负有扬尘污染防治监督管理职责的部门责令改正，处以二万元以上十万元以下罚款；拒不改正的，责令停工整治；作出处罚决定的部门可以依法按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a44181cdb2bd_21 := inBand 2000000 10000000
theorem rule_a44181cdb2bd_21 (fen : Nat) :
    check_a44181cdb2bd_21 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a44181cdb2bd_21 1999999, check_a44181cdb2bd_21 2000000, check_a44181cdb2bd_21 10000000, check_a44181cdb2bd_21 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第二十二条　违反本条例第十九条第二款规定，以拒绝进入现场等方式拒不接受监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处以五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_a44181cdb2bd_22 := inBand 5000000 20000000
theorem rule_a44181cdb2bd_22 (fen : Nat) :
    check_a44181cdb2bd_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a44181cdb2bd_22 4999999, check_a44181cdb2bd_22 5000000, check_a44181cdb2bd_22 20000000, check_a44181cdb2bd_22 20000001) =
    (false, true, true, false) := by decide

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文
第三十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_501c16c9925d_38 := reached 20230101
theorem rule_501c16c9925d_38 (d : Nat) (h : check_501c16c9925d_38 d) (later : Nat) (le : d ≤ later) :
    check_501c16c9925d_38 later := reached_later h le
example : ¬ check_501c16c9925d_38 20221231 ∧ check_501c16c9925d_38 20230101 := by
  unfold check_501c16c9925d_38 reached
  decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第三十六条　违反本条例第二十条第二款、第二十一条第一款规定的，由水行政主管部门责令其限期改正，赔偿损失，处五百元以上一千元以下罚款；情节严重的，处经济损失三倍以上五倍以下的罚款，最高罚款不得超过五万元。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_64c74ade5b74_36 := inBand 50000 100000
theorem rule_64c74ade5b74_36 (fen : Nat) :
    check_64c74ade5b74_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_64c74ade5b74_36 49999, check_64c74ade5b74_36 50000, check_64c74ade5b74_36 100000, check_64c74ade5b74_36 100001) =
    (false, true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第三十七条　违反本条例第二十三条第四项、第五项规定的，由水行政主管部门责令停止违法行为，限期拆除；逾期不拆除的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_64c74ade5b74_37 := inBand 50000 500000
theorem rule_64c74ade5b74_37 (fen : Nat) :
    check_64c74ade5b74_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_64c74ade5b74_37 49999, check_64c74ade5b74_37 50000, check_64c74ade5b74_37 500000, check_64c74ade5b74_37 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第三十八条　违反本条例第二十九条规定，跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建筑物及其设施的建设单位、产权单位或者使用单位发现危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况，未及时进行整改、消除隐患的，由水行政主管部门责令限期改正；逾期不改正的，由水行政主管部门代为消除隐患，所需费用由违法者承担，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_64c74ade5b74_38 := inBand 2000000 5000000
theorem rule_64c74ade5b74_38 (fen : Nat) :
    check_64c74ade5b74_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_64c74ade5b74_38 1999999, check_64c74ade5b74_38 2000000, check_64c74ade5b74_38 5000000, check_64c74ade5b74_38 5000001) =
    (false, true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第三十九条　违反本条例第三十条第一款规定，未经许可擅自从事河道采砂活动的，由水行政主管部门责令停止违法行为，没收违法所得和所采砂石；违法采砂一百吨以下的，并处五万元以上十万元以下罚款；违法采砂超过一百吨的，并处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_64c74ade5b74_39 := inBand 5000000 10000000
theorem rule_64c74ade5b74_39 (fen : Nat) :
    check_64c74ade5b74_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_64c74ade5b74_39 4999999, check_64c74ade5b74_39 5000000, check_64c74ade5b74_39 10000000, check_64c74ade5b74_39 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第四十条　违反本条例第三十一条第一项规定的，由水行政主管部门责令停止违法行为，没收违法所得和所采砂石，并处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款，并吊销河道采砂许可证。
违反本条例第三十一条第二项规定的，由水行政主管部门吊销河道采砂许可证，没收违法所得，并处五万元以上十万元以下罚款。
违反本条例第三十一条第三项规定的，由水行政主管部门责令限期改正；逾期不改正的，由水行政主管部门组织现场清理、平整、修复，处所需费用二至三倍罚款。
违反本条例第三十一条第四项规定的，由水行政主管部门责令停止违法行为，并限期改正；拒不改正的，吊销河道采砂许可证。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_64c74ade5b74_40 := inBand 10000000 30000000
theorem rule_64c74ade5b74_40 (fen : Nat) :
    check_64c74ade5b74_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_64c74ade5b74_40 9999999, check_64c74ade5b74_40 10000000, check_64c74ade5b74_40 30000000, check_64c74ade5b74_40 30000001) =
    (false, true, true, false) := by decide

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文
第十三条　纳入计划用水管理的取用水单位和个人因建设、生产、经营等原因需要增加用水计划指标的，应当向水行政主管部门提出书面申请，水行政主管部门应当在收到申请之日起五个工作日内予以书面答复。
具有下列情形之一的，不得增加用水计划指标：
（一）内部管网泄漏，未及时采取有效措施的；
（二）用水单耗、重复利用率等主要用水指标未达到行业标准的；
（三）使用国家明令淘汰的用水器具的；
（四）法律、法规规定的其他情形。
任一情形 · 「具有下列情形之一的，不得增加用水计划指标：」
-/
def check_e66fd5f03f7b_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e66fd5f03f7b_13 (x1 x2 x3 x4 : Bool) :
    check_e66fd5f03f7b_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e66fd5f03f7b_13, and_assoc]
example : (check_e66fd5f03f7b_13 false false false false, check_e66fd5f03f7b_13 false false false true, check_e66fd5f03f7b_13 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
