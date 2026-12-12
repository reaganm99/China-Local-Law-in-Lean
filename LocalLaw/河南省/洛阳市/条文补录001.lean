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

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文
第四十五条　有下列行为之一的，以盗窃罪论处：
（一）盗窃馆藏或私人收藏文物的；
（二）盗窃古墓葬、古文化遗址的；
（三）私分、私留施工、生产中出土的文物的。
任一情形 · 「有下列行为之一的，以盗窃罪论处：」
-/
def check_12c9344db151_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_12c9344db151_45 (x1 x2 x3 : Bool) :
    check_12c9344db151_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_12c9344db151_45, and_assoc]
example : (check_12c9344db151_45 false false false, check_12c9344db151_45 false false true, check_12c9344db151_45 true false false) =
    (false, true, true) := by decide

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文
第四十八条　有下列行为之一的，以盗运珍贵文物出口罪论处：
（一）逃避海关监督，运输、携带、邮寄珍贵文物出口的；
（二）以走私出口为目的而收购珍贵文物的；
（三）明知他人走私珍贵文物出口，而向其出卖珍贵文物的，或者为其介绍收购珍贵文物的，或者为其偷运、偷带、偷寄珍贵文物的，或者为其提供中转场所的；
（四）将珍贵文物私自卖给外国人或者境外居民的。
任一情形 · 「有下列行为之一的，以盗运珍贵文物出口罪论处：」
-/
def check_12c9344db151_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_12c9344db151_48 (x1 x2 x3 x4 : Bool) :
    check_12c9344db151_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_12c9344db151_48, and_assoc]
example : (check_12c9344db151_48 false false false false, check_12c9344db151_48 false false false true, check_12c9344db151_48 true false false false) =
    (false, true, true) := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第二十七条　有下列情形之一造成的伤害事故，学生或者其监护人应当依法承担相应的责任：
（一）学生违反法律、法规或者违反社会公共行为准则、学校依法制定的管理制度，实施了危及自身及他人人身安全行为的；
（二）学生行为具有危险性，学校已尽告诫、制止等义务，但学生不听劝阻、拒不改正的；
（三）学生或者其监护人知道学生有特异体质、特定疾病而未书面告知学校的；
（四）学生的身体状况、行为、情绪等有异常情况，其监护人知道或者应当知道，但未履行相应监护职责的；
（五）学生擅自离校，自行上学、放学途中发生的；
（六）学生或者其监护人有其他过错的。
任一情形 · 「有下列情形之一造成的伤害事故，学生或者其监护人应当依法承担相应的责任：」
-/
def check_86f0be16c33f_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_86f0be16c33f_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_86f0be16c33f_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_86f0be16c33f_27, and_assoc]
example : (check_86f0be16c33f_27 false false false false false false, check_86f0be16c33f_27 false false false false false true, check_86f0be16c33f_27 true false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文
第十一条　在二里头遗址保护范围内，禁止下列行为：
（一）刻划、涂污、损坏文物；
（二）损坏文物保护设施；
（三）损毁或者擅自移动保护标志和界桩；
（四）擅自打井、挖塘、挖渠、采砂、取土、建坟、立碑、深翻土地、平整土丘等活动；
（五）种植危害遗址安全的植物；
（六）建设污染遗址及其环境的设施或者违规倾倒建筑垃圾、排放污染物；
（七）其他影响遗址安全及其环境的行为。
禁止行为 · 「在二里头遗址保护范围内，禁止下列行为：」
-/
def check_025ef944d995_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_025ef944d995_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_025ef944d995_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_025ef944d995_11, and_assoc]
example : (check_025ef944d995_11 false false false false false false false, check_025ef944d995_11 false false false false false false true, check_025ef944d995_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文
第三十八条　违反本条例第十一条规定，建设单位施工结束后未及时清理施工场地、恢复原状的，由水行政主管部门责令限期改正；逾期未改正的，由水行政主管部门依法代为清理和恢复，所需费用由建设单位承担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_935c4c01bb83_38 := inBand 1000000 10000000
theorem rule_935c4c01bb83_38 (fen : Nat) :
    check_935c4c01bb83_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_935c4c01bb83_38 999999, check_935c4c01bb83_38 1000000, check_935c4c01bb83_38 10000000, check_935c4c01bb83_38 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第二十二条　除业主自行管理外，物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当及时组织成立物业管理委员会，代行业主委员会的职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处、乡镇人民政府指导后仍不能成立的；
（三）未能选举产生业主委员会或者业主委员会未完成换届选举，经街道办事处、乡镇人民政府组织仍未能选举产生业主委员会或者新一届业主委员会的。
任一情形 · 「除业主自行管理外，物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当及时组织成立物业管理委员会，代行业主委员会的职责：」
-/
def check_f5f9713e0230_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f5f9713e0230_22 (x1 x2 x3 : Bool) :
    check_f5f9713e0230_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f5f9713e0230_22, and_assoc]
example : (check_f5f9713e0230_22 false false false, check_f5f9713e0230_22 false false true, check_f5f9713e0230_22 true false false) =
    (false, true, true) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第二十五条　物业管理委员会会议由主任召集，会议应当有过半数成员参加且参加成员中业主过半数。三分之一以上成员提出召开物业管理委员会会议的，主任应当组织召开会议。
物业管理委员会作出决定应当经全体组成人员半数以上同意。会议结束后三日内，物业管理委员会应当将会议情况以及决定的事项在物业管理区域内显著位置公示，公示期不少于十日。
日数余量 · 「三日内」
-/
def check_f5f9713e0230_25 := remaining .day 3
theorem rule_f5f9713e0230_25 (used : Nat) :
    (∃ r : Int, check_f5f9713e0230_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f5f9713e0230_25 .day 2, check_f5f9713e0230_25 .day 3, check_f5f9713e0230_25 .day 4, check_f5f9713e0230_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第三十条　物业承接查验后，建设单位应当与前期物业服务人签订承接查验协议，并向业主公布承接查验的结果。对于承接查验发现的问题，建设单位应当在签订承接查验协议之日起三十日内自行或者委托前期物业服务人整改。
日数余量 · 「三十日内」
-/
def check_f5f9713e0230_30 := remaining .day 30
theorem rule_f5f9713e0230_30 (used : Nat) :
    (∃ r : Int, check_f5f9713e0230_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f5f9713e0230_30 .day 29, check_f5f9713e0230_30 .day 30, check_f5f9713e0230_30 .day 31, check_f5f9713e0230_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第四十一条　物业服务人不得有下列行为：
（一）在物业管理招投标活动中提供虚假信息，骗取中标；
（二）将一个物业管理区域内的全部物业管理整体转让；
（三）骗取、挪用或者侵占建筑物及其附属设施的维修资金、公共收益等业主共有财产；
（四）擅自利用公共场地、共用部位、共用设施设备进行经营，占用业主共有停车位；
（五）未将利用公共场地、共用部位、共用设施设备开展经营性活动的收益列入公共收益；
（六）将应当由物业服务人或者他人承担的用水、用电等费用列入业主公摊费用；
（七）出售、泄露或者非法提供业主信息；
（八）采取停电、停水、停热、限制使用电梯或者变相限制出入等方式催交物业服务费；
（九）发现业主实施违法建设、装修或者违反管理规约的行为，不制止、不报告；
（十）违法占用消防通道和消防车登高操作场地；
（十一）无正当理由限制业主自由选择公共服务的权利；
（十二）其他违反法律、法规规定、合同约定以及损害业主权益的行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_f5f9713e0230_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_f5f9713e0230_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_f5f9713e0230_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_f5f9713e0230_41, and_assoc]
example : (check_f5f9713e0230_41 false false false false false false false false false false false false, check_f5f9713e0230_41 false false false false false false false false false false false true, check_f5f9713e0230_41 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第四十二条　物业管理区域内除法律、法规规定禁止性行为外，还禁止下列行为：
（一）擅自摆摊设点，无序停放车辆，堵塞车辆出入口；
（二）私拉电线、电缆为电动车辆充电；
（三）在窗户、窗台户外部分和空调室外机上摆放、悬挂可能造成他人人身或者财产损害的物品；
（四）占用住宅楼顶种植、养殖；
（五）改变建筑物防火分隔设施；
（六）挖掘地下空间；
（七）管理规约禁止的其他行为。
禁止行为 · 「物业管理区域内除法律、法规规定禁止性行为外，还禁止下列行为：」
-/
def check_f5f9713e0230_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f5f9713e0230_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f5f9713e0230_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f5f9713e0230_42, and_assoc]
example : (check_f5f9713e0230_42 false false false false false false false, check_f5f9713e0230_42 false false false false false false true, check_f5f9713e0230_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第五十三条　县、区人民政府物业管理行政主管部门应当会同街道办事处、乡镇人民政府在物业服务区域内显著位置公布有关部门的职能、投诉受理方式。
有关部门接到投诉后应当登记，属于本部门职权范围的事项，应当受理，并在五个工作日内予以回复，已有法定期限的，从其规定。
工作日数余量 · 「五个工作日内」
-/
def check_f5f9713e0230_53 := remaining .workday 5
theorem rule_f5f9713e0230_53 (used : Nat) :
    (∃ r : Int, check_f5f9713e0230_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f5f9713e0230_53 .workday 4, check_f5f9713e0230_53 .workday 5, check_f5f9713e0230_53 .workday 6, check_f5f9713e0230_53 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第五十七条　违反本条例第十二条第二款规定，建设单位不提供筹备费用的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_f5f9713e0230_57 := inBand 5000000 15000000
theorem rule_f5f9713e0230_57 (fen : Nat) :
    check_f5f9713e0230_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_f5f9713e0230_57 4999999, check_f5f9713e0230_57 5000000, check_f5f9713e0230_57 15000000, check_f5f9713e0230_57 15000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第五十八条　违反本条例第三十七条规定，物业服务人未按照要求在物业管理区域内显著位置公示有关信息的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f5f9713e0230_58 := inBand 1000000 3000000
theorem rule_f5f9713e0230_58 (fen : Nat) :
    check_f5f9713e0230_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f5f9713e0230_58 999999, check_f5f9713e0230_58 1000000, check_f5f9713e0230_58 3000000, check_f5f9713e0230_58 3000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第五十九条　违反本条例第四十一条第四项、第五项规定，擅自利用公共场地、共用部位、共用设施设备进行经营，占用业主共有停车位，未将利用公共场地、共用部位、共用设施设备开展经营性活动的收益等列入公共收益的，由物业管理行政主管部门给予警告，责令限期改正，并处五万元以上二十万元以下罚款。违反本条例第四十一条第六项、第九项规定，将应当由物业服务人或者他人承担的用水、用电等费用列入业主公摊费用，发现业主实施违法建设、装修或者违反管理规约的行为不制止、不报告的，由物业管理行政主管部门给予警告，责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_f5f9713e0230_59 := inBand 5000000 20000000
theorem rule_f5f9713e0230_59 (fen : Nat) :
    check_f5f9713e0230_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f5f9713e0230_59 4999999, check_f5f9713e0230_59 5000000, check_f5f9713e0230_59 20000000, check_f5f9713e0230_59 20000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第六十条　违反本条例第四十三条第一款，物业服务人未按照约定时间撤出物业管理区域的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f5f9713e0230_60 := inBand 5000000 10000000
theorem rule_f5f9713e0230_60 (fen : Nat) :
    check_f5f9713e0230_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f5f9713e0230_60 4999999, check_f5f9713e0230_60 5000000, check_f5f9713e0230_60 10000000, check_f5f9713e0230_60 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第六十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_f5f9713e0230_62 := reached 20231101
theorem rule_f5f9713e0230_62 (d : Nat) (h : check_f5f9713e0230_62 d) (later : Nat) (le : d ≤ later) :
    check_f5f9713e0230_62 later := reached_later h le
example : ¬ check_f5f9713e0230_62 20231031 ∧ check_f5f9713e0230_62 20231101 := by
  unfold check_f5f9713e0230_62 reached
  decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第三十九条　违反本条例第二十二条规定未向城市管理部门备案的、第二十五条第二款规定未接入智慧停车综合管理服务平台的，由城市管理主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_baf0b35fe86c_39 := inBand 500000 1000000
theorem rule_baf0b35fe86c_39 (fen : Nat) :
    check_baf0b35fe86c_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_baf0b35fe86c_39 499999, check_baf0b35fe86c_39 500000, check_baf0b35fe86c_39 1000000, check_baf0b35fe86c_39 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第四十一条　违反本条例第三十条第四项、第五项规定的，由城市管理主管部门责令改正，处二百元以上五百元以下罚款。
违反本条例第三十条第六项、第七项规定的，由城市管理主管部门责令改正，没收违法所得，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_baf0b35fe86c_41 := inBand 20000 50000
theorem rule_baf0b35fe86c_41 (fen : Nat) :
    check_baf0b35fe86c_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_baf0b35fe86c_41 19999, check_baf0b35fe86c_41 20000, check_baf0b35fe86c_41 50000, check_baf0b35fe86c_41 50001) =
    (false, true, true, false) := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第四十二条　违反本条例第三十五条规定，在禁止性区域停放非机动车的，由城市管理主管部门责令改正，可以处二十元以上五十元以下罚款；情节严重的，由城市管理主管部门将非机动车拖离现场。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_baf0b35fe86c_42 := inBand 2000 5000
theorem rule_baf0b35fe86c_42 (fen : Nat) :
    check_baf0b35fe86c_42 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_baf0b35fe86c_42 1999, check_baf0b35fe86c_42 2000, check_baf0b35fe86c_42 5000, check_baf0b35fe86c_42 5001) =
    (false, true, true, false) := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第四十三条　违反本条例第三十六条第二款规定的，由城市管理主管部门责令限期改正；逾期不改正的，可以将违法停放的互联网租赁非机动车拖离现场，对运营企业处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_baf0b35fe86c_43 := inBand 500000 1000000
theorem rule_baf0b35fe86c_43 (fen : Nat) :
    check_baf0b35fe86c_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_baf0b35fe86c_43 499999, check_baf0b35fe86c_43 500000, check_baf0b35fe86c_43 1000000, check_baf0b35fe86c_43 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第四十五条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_baf0b35fe86c_45 := reached 20240901
theorem rule_baf0b35fe86c_45 (d : Nat) (h : check_baf0b35fe86c_45 d) (later : Nat) (le : d ≤ later) :
    check_baf0b35fe86c_45 later := reached_later h le
example : ¬ check_baf0b35fe86c_45 20240831 ∧ check_baf0b35fe86c_45 20240901 := by
  unfold check_baf0b35fe86c_45 reached
  decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第二十八条　违反本条例第二十三条规定，车辆未经同意进入公园和广场，或者经同意进入的车辆未按规定的速度和路线行驶、未在指定的地点停放的，由公园和广场主管部门责令改正；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9884e0b93c7b_28 := inBand 20000 50000
theorem rule_9884e0b93c7b_28 (fen : Nat) :
    check_9884e0b93c7b_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9884e0b93c7b_28 19999, check_9884e0b93c7b_28 20000, check_9884e0b93c7b_28 50000, check_9884e0b93c7b_28 50001) =
    (false, true, true, false) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第二十九条　违反本条例第二十四条规定，有下列行为之一的，由公园和广场主管部门责令改正；拒不改正的，按照下列规定予以处罚：
（一）违反第一项规定，随地吐痰、便溺的，处以五十元以上二百元以下罚款；违反第二项、第三项、第七项规定的，处以五十元以上二百元以下罚款；
（二）违反第五项、第六项规定的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9884e0b93c7b_29 := inBand 20000 50000
theorem rule_9884e0b93c7b_29 (fen : Nat) :
    check_9884e0b93c7b_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9884e0b93c7b_29 19999, check_9884e0b93c7b_29 20000, check_9884e0b93c7b_29 50000, check_9884e0b93c7b_29 50001) =
    (false, true, true, false) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第三十条　违反本条例第二十四条第四项规定的，由人民政府指定的部门说服教育，责令改正；拒不改正的，给予警告，对个人可处以二百元以上一千元以下罚款，对单位可处以二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9884e0b93c7b_30 := inBand 20000 100000
theorem rule_9884e0b93c7b_30 (fen : Nat) :
    check_9884e0b93c7b_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9884e0b93c7b_30 19999, check_9884e0b93c7b_30 20000, check_9884e0b93c7b_30 100000, check_9884e0b93c7b_30 100001) =
    (false, true, true, false) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第八条　在关林保护范围内，禁止下列行为：
（一）擅自移动、破坏关林保护标志和界桩；
（二）涂污、刻划、损坏文物；
（三）擅自拓印关林古建筑群石刻；
（四）在规定地点以外燃香焚箔；
（五）燃放烟花爆竹、孔明灯等；
（六）损毁古树名木；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在关林保护范围内，禁止下列行为：」
-/
def check_d1fe0527a545_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d1fe0527a545_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d1fe0527a545_8 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d1fe0527a545_8, and_assoc]
example : (check_d1fe0527a545_8 false false false false false false false, check_d1fe0527a545_8 false false false false false false true, check_d1fe0527a545_8 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第十九条　违反本条例第八条第一项、第二项、第四项、第五项规定，有下列行为之一的，由文物主管部门或者有关部门责令改正，并按照下列规定予以处罚；构成犯罪的，依法追究刑事责任。
（一）擅自移动、破坏关林保护标志和界桩的，给予警告，可以并处二百元罚款；
（二）涂污、刻划、损坏文物，尚不严重的，给予警告，可以并处二百元罚款；
（三）燃放烟花爆竹、孔明灯，或者在规定地点以外燃香焚箔的，责令停止燃放，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_d1fe0527a545_19 := inBand 10000 50000
theorem rule_d1fe0527a545_19 (fen : Nat) :
    check_d1fe0527a545_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d1fe0527a545_19 9999, check_d1fe0527a545_19 10000, check_d1fe0527a545_19 50000, check_d1fe0527a545_19 50001) =
    (false, true, true, false) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第二十条　违反本条例第八条第三项规定，未经批准擅自拓印关林古建筑群石刻的，由文物主管部门给予警告；造成严重后果的，处二千元以上二万元以下的罚款；对直接负责的主管人员和其他直接责任人员依法给予处分。
未取得资质证书，擅自从事拓印关林古建筑群石刻活动的，由文物主管部门责令停止违法活动，没收违法所得和从事违法活动的专用工具、设备；造成严重后果的，并处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_d1fe0527a545_20 := inBand 200000 2000000
theorem rule_d1fe0527a545_20 (fen : Nat) :
    check_d1fe0527a545_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d1fe0527a545_20 199999, check_d1fe0527a545_20 200000, check_d1fe0527a545_20 2000000, check_d1fe0527a545_20 2000001) =
    (false, true, true, false) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第二十二条　违反本条例第十条规定，工程设计方案未经批准擅自在关林建设控制地带内进行工程建设，破坏关林历史风貌，造成严重后果的，由市文物主管部门处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d1fe0527a545_22 := inBand 5000000 50000000
theorem rule_d1fe0527a545_22 (fen : Nat) :
    check_d1fe0527a545_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d1fe0527a545_22 4999999, check_d1fe0527a545_22 5000000, check_d1fe0527a545_22 50000000, check_d1fe0527a545_22 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第二十五条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_d1fe0527a545_25 := reached 20240901
theorem rule_d1fe0527a545_25 (d : Nat) (h : check_d1fe0527a545_25 d) (later : Nat) (le : d ≤ later) :
    check_d1fe0527a545_25 later := reached_later h le
example : ¬ check_d1fe0527a545_25 20240831 ∧ check_d1fe0527a545_25 20240901 := by
  unfold check_d1fe0527a545_25 reached
  decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第十三条　个人在重点管理区内申请饲养犬只，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有本市重点管理区常住户口或者居住证；
（三）独户居住；
（四）犬只有合法有效的免疫证；
（五）一年内无犬只被没收或者养犬登记证被吊销的记录；
（六）法律、法规规定的其他条件。
全部条件 · 「个人在重点管理区内申请饲养犬只，应当符合下列条件：」
-/
def check_9b3fd1a20095_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_9b3fd1a20095_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9b3fd1a20095_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_9b3fd1a20095_13, and_assoc]
example : (check_9b3fd1a20095_13 true true true true true true, check_9b3fd1a20095_13 true true true true true false, check_9b3fd1a20095_13 false true true true true true) =
    (true, false, false) := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第二十二条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第十一条第一款规定，在重点管理区内未经登记养犬的，责令限期改正，处二百元罚款；逾期不改正的，没收犬只；
（二）违反本条例第十一条第二款规定，养犬超过限养数量的，责令限期改正，处二百元罚款；逾期不改正的，没收超过限养数量的犬只；
（三）违反本条例第十一条第三款规定，个人在重点管理区内销售、饲养禁养犬只的，没收犬只，并处五千元以上一万元以下罚款；
（四）违反本条例第十二条第二款规定的，责令改正；拒不改正的，对单位处一千元罚款；
（五）违反本条例第十六条第二至五项规定的，责令改正，可以处五十元以上二百元以下罚款；
（六）违反本条例第十六条第八至十项规定的，责令改正，可以处二百元罚款；
（七）违反本条例第十八条规定的，责令限期改正，处二百元罚款；逾期不改正的，没收犬只，吊销养犬登记证；
（八）违反本条例第十九条规定，寄养犬只数量超过一只或者寄养期限超过三十日的，责令限期改正，对接收人处二百元罚款；逾期不改正的，没收犬只，吊销寄养人养犬登记证。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关予以处罚：」
-/
def check_9b3fd1a20095_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9b3fd1a20095_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9b3fd1a20095_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9b3fd1a20095_22, and_assoc]
example : (check_9b3fd1a20095_22 false false false false false false false false, check_9b3fd1a20095_22 false false false false false false false true, check_9b3fd1a20095_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文
第四十三条　违反本条例第二十三条第一至三项规定的，由自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由责任人承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_1729a8f7a203_43 := inBand 50000000 100000000
theorem rule_1729a8f7a203_43 (fen : Nat) :
    check_1729a8f7a203_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_1729a8f7a203_43 49999999, check_1729a8f7a203_43 50000000, check_1729a8f7a203_43 100000000, check_1729a8f7a203_43 100000001) =
    (false, true, true, false) := by decide

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文
第四十五条　违反本条例第二十六条第六项规定的，由自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由责任人承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_1729a8f7a203_45 := inBand 20000000 50000000
theorem rule_1729a8f7a203_45 (fen : Nat) :
    check_1729a8f7a203_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_1729a8f7a203_45 19999999, check_1729a8f7a203_45 20000000, check_1729a8f7a203_45 50000000, check_1729a8f7a203_45 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文
第五十条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_1729a8f7a203_50 := reached 20210301
theorem rule_1729a8f7a203_50 (d : Nat) (h : check_1729a8f7a203_50 d) (later : Nat) (le : d ≤ later) :
    check_1729a8f7a203_50 later := reached_later h le
example : ¬ check_1729a8f7a203_50 20210228 ∧ check_1729a8f7a203_50 20210301 := by
  unfold check_1729a8f7a203_50 reached
  decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文
第二十二条　在县乡公路、公路用地范围（边沟外缘1.5米）内，禁止下列行为：
（一）车辆的轴载质量或总质量超出公路工程技术标准要求的超载运输；
（二）设置棚屋、摆摊设点及各类经营场所；
（三）倾倒、堆放垃圾、杂物及其他非公路养护施工材料；
（四）采石、取土、沤肥、排放污水、损坏公路的引水灌溉；
（五）打场、晒粮、打煤球；
（六）设置非公路标志、标牌、电杆、通信杆；
（七）擅自设置路障；
（八）毁坏树木、标志、交通安全设施；
（九）挖掘、损坏公路路面及构造物。
禁止行为 · 「在县乡公路、公路用地范围（边沟外缘1.5米）内，禁止下列行为：」
-/
def check_488d2070ba75_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_488d2070ba75_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_488d2070ba75_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_488d2070ba75_22, and_assoc]
example : (check_488d2070ba75_22 false false false false false false false false false, check_488d2070ba75_22 false false false false false false false false true, check_488d2070ba75_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文
第二十九条　违反本条例第二十二条第（二）项至第（九）项规定的，交通行政主管部门或乡（镇）人民政府责令限期改正；逾期不改的，由交通行政主管部门对其处以100元以上1000元以下罚款；造成损坏的，由交通行政主管部门追索损失；违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_488d2070ba75_29 := inBand 10000 100000
theorem rule_488d2070ba75_29 (fen : Nat) :
    check_488d2070ba75_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_488d2070ba75_29 9999, check_488d2070ba75_29 10000, check_488d2070ba75_29 100000, check_488d2070ba75_29 100001) =
    (false, true, true, false) := by decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文
第三十条　违反本条例第二十三条规定的，由县（市、区）交通行政主管部门责令限期拆除，并处以100元以上1000元以下罚款；逾期不拆除的，由交通行政主管部门拆除，有关费用由设置者负担；违法审批建设项目、办理土地使用和营业证照的，由县级人民政府追究审批者的责任。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_488d2070ba75_30 := inBand 10000 100000
theorem rule_488d2070ba75_30 (fen : Nat) :
    check_488d2070ba75_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_488d2070ba75_30 9999, check_488d2070ba75_30 10000, check_488d2070ba75_30 100000, check_488d2070ba75_30 100001) =
    (false, true, true, false) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文
第十三条　禁止下列损毁古树名木的行为：
（一）砍伐；
（二）擅自移植、非法买卖；
（三）剥皮、挖根、攀树、折枝、刻划、钉钉或者将古树名木作为支撑物；
（四）在古树名木树冠垂直投影向外五米范围内进行建筑施工、挖坑取土、动用明火、排放烟气、倾倒污水垃圾、堆放易燃物、堆放倾倒有毒有害物品；
（五）硬化固化地面影响古树名木正常生长；
（六）其他损毁古树名木的行为。
禁止行为 · 「禁止下列损毁古树名木的行为：」
-/
def check_e841f9f58b3b_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e841f9f58b3b_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e841f9f58b3b_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e841f9f58b3b_13, and_assoc]
example : (check_e841f9f58b3b_13 false false false false false false, check_e841f9f58b3b_13 false false false false false true, check_e841f9f58b3b_13 true false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文
第二十四条　违反本条例第十三条第（一）项、第（二）项和第二十一条第二款规定的，由市、县（市、区）林业、城市绿化行政管理部门责令停止违法行为，没收违法砍伐、擅自移植、非法买卖的古树名木和违法所得，赔偿损失，处每株一万元以上五万元以下罚款；造成古树名木死亡的，并处每株六万元以上十万元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e841f9f58b3b_24 := inBand 1000000 5000000
theorem rule_e841f9f58b3b_24 (fen : Nat) :
    check_e841f9f58b3b_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e841f9f58b3b_24 999999, check_e841f9f58b3b_24 1000000, check_e841f9f58b3b_24 5000000, check_e841f9f58b3b_24 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文
第二十五条　违反本条例第十三条第（三）项、第（四）项、第（五）项、第（六）项规定的，由市、县（市、区）林业、城市绿化行政管理部门责令停止违法行为、恢复原状或者采取补救措施，并处五百元以上五千元以下罚款。
违法行为造成古树名木死亡的，依照本条例第二十四条的规定实施处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e841f9f58b3b_25 := inBand 50000 500000
theorem rule_e841f9f58b3b_25 (fen : Nat) :
    check_e841f9f58b3b_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e841f9f58b3b_25 49999, check_e841f9f58b3b_25 50000, check_e841f9f58b3b_25 500000, check_e841f9f58b3b_25 500001) =
    (false, true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第二十条　经依法批准的控制性详细规划不得擅自修改。有下列情形之一的，组织编制机关可以依照法定权限进行修改：
（一）因总体规划发生变化，对城镇布局和功能产生重大影响的；
（二）因实施涉及公共利益的国家、省、市重大建设工程或者重点工程建设需要修改的；
（三）基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（四）其他经评估确需修改规划的。
任一情形 · 「有下列情形之一的，组织编制机关可以依照法定权限进行修改：」
-/
def check_a3a759068a4b_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3a759068a4b_20 (x1 x2 x3 x4 : Bool) :
    check_a3a759068a4b_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3a759068a4b_20, and_assoc]
example : (check_a3a759068a4b_20 false false false false, check_a3a759068a4b_20 false false false true, check_a3a759068a4b_20 true false false false) =
    (false, true, true) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第四十三条　在城市、镇规划区内的建设工程竣工验收前，建设单位或者个人应当持下列材料向城乡规划主管部门提出规划核实申请：
（一）现状竣工图及成果报告书；
（二）建设工程规划许可证；
（三）其他需要提交的材料。
城乡规划主管部门应当自受理申请之日起十五日内，根据建设工程规划许可证的要求进行现场核实，对符合要求的，发放建设工程规划核实证明；对不符合要求的，不予发放核实证明并书面说明理由。
建设工程未经规划核实或者经规划核实不符合规划许可内容的，建设单位不得组织竣工验收，建设主管部门不得办理竣工备案手续，房产管理部门不得办理产权登记手续。
在建设工程竣工验收后六个月内，建设单位或者个人应当向城乡规划主管部门报送竣工验收资料。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_a3a759068a4b_43 := remaining .day 15
theorem rule_a3a759068a4b_43 (used : Nat) :
    (∃ r : Int, check_a3a759068a4b_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a3a759068a4b_43 .day 14, check_a3a759068a4b_43 .day 15, check_a3a759068a4b_43 .day 16, check_a3a759068a4b_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第六十二条　建设单位或者个人有下列行为之一的，由市、县人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由市、县人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_a3a759068a4b_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a3a759068a4b_62 (x1 x2 x3 : Bool) :
    check_a3a759068a4b_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a3a759068a4b_62, and_assoc]
example : (check_a3a759068a4b_62 false false false, check_a3a759068a4b_62 false false true, check_a3a759068a4b_62 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第六十四条　建设单位或者个人隐瞒真实情况、提供虚假材料或者以其他非法手段骗取规划许可的，经查实，由城乡规划主管部门撤销许可，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a3a759068a4b_64 := inBand 5000000 10000000
theorem rule_a3a759068a4b_64 (fen : Nat) :
    check_a3a759068a4b_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a3a759068a4b_64 4999999, check_a3a759068a4b_64 5000000, check_a3a759068a4b_64 10000000, check_a3a759068a4b_64 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第十七条　禁止下列损害公交设施或者影响其使用功能的行为：
（一）擅自迁移、拆除、毁坏、挤占、污损、遮盖公交设施的；
（二）在公交车站前后三十米路段内停放其他车辆、设置摊点、摆放物品的；
（三）在距电车架线杆、拉线、馈线安全保护范围内建造构筑物、堆放物品、擅自挖掘及其他有碍维修作业或者安全行车的；
（四）其他损害公交设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害公交设施或者影响其使用功能的行为：」
-/
def check_f26ccb379476_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f26ccb379476_17 (x1 x2 x3 x4 : Bool) :
    check_f26ccb379476_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f26ccb379476_17, and_assoc]
example : (check_f26ccb379476_17 false false false false, check_f26ccb379476_17 false false false true, check_f26ccb379476_17 true false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第二十二条　从事城市公共交通服务的驾驶人员应当具备下列条件：
（一）身体健康，无职业禁忌症；
（二）取得相应的机动车驾驶证；
（三）经过公交主管部门的岗前培训。
全部条件 · 「从事城市公共交通服务的驾驶人员应当具备下列条件：」
-/
def check_f26ccb379476_22 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_f26ccb379476_22 (x1 x2 x3 : Bool) :
    check_f26ccb379476_22 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_f26ccb379476_22, and_assoc]
example : (check_f26ccb379476_22 true true true, check_f26ccb379476_22 true true false, check_f26ccb379476_22 false true true) =
    (true, false, false) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第四十二条　违反本条例规定，有下列行为之一的，由公交主管部门责令改正或者责令恢复原状、赔偿损失，并可处以五百元以上三千元以下罚款：
（一）公交企业未按规定对公交设施进行定期维护或者及时抢修，造成严重后果的；
（二）擅自迁移、拆除、毁坏、挤占、污损、遮盖公交设施的；
（三）在距电车架线杆、拉线、馈线安全保护范围内建造构筑物、堆放物品、擅自挖掘及其他有碍维修作业或安全行车的。
任一情形 · 「违反本条例规定，有下列行为之一的，由公交主管部门责令改正或者责令恢复原状、赔偿损失，并可处以五百元以上三千元以下罚款：」
-/
def check_f26ccb379476_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f26ccb379476_42 (x1 x2 x3 : Bool) :
    check_f26ccb379476_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f26ccb379476_42, and_assoc]
example : (check_f26ccb379476_42 false false false, check_f26ccb379476_42 false false true, check_f26ccb379476_42 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第四十三条　未取得特许经营权擅自从事城市公共交通营运的，由公交主管部门没收违法所得，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f26ccb379476_43 := inBand 1000000 3000000
theorem rule_f26ccb379476_43 (fen : Nat) :
    check_f26ccb379476_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f26ccb379476_43 999999, check_f26ccb379476_43 1000000, check_f26ccb379476_43 3000000, check_f26ccb379476_43 3000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文
第三十八条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺、倾倒污水；
（二）乱扔果皮、纸屑、烟头等废弃物；
（三）在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、枯草、废旧物品等产生烟尘污染的物质；
（四）占用道路、广场从事经营性车辆清洗活动；
（五）有损环境卫生的其他行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_093afb1bf54f_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_093afb1bf54f_38 (x1 x2 x3 x4 x5 : Bool) :
    check_093afb1bf54f_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_093afb1bf54f_38, and_assoc]
example : (check_093afb1bf54f_38 false false false false false, check_093afb1bf54f_38 false false false false true, check_093afb1bf54f_38 true false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文
第四十一条　违反本条例规定，有下列行为之一的，由市、县、区人民政府市容环境卫生行政主管部门或者其委托的单位责令改正，采取补救措施，并可处以警告、罚款。处以罚款的，按下列规定执行：
（一）违反第十六条，第三十七条第二款，第三十八条第一项规定，随地吐痰、便溺的，每次处以十元以上五十元以下罚款；违反第三十八条第四项规定的，每车次处以一百元罚款；
（二）违反第十七条第一款，第二十一条第二款规定的，处以一千元以上五千元以下罚款；
（三）违反第十九条第一款、第二十一条第一款规定的，每处处以一百元以上五百元以下罚款；违反第二十八条规定，不能保证公共厕所正常使用的，处以一百元以上五百元以下罚款；
（四）违反第二十条第三款规定的，处以五十元以上二百元以下罚款；
（五）违反第二十二条第一款、第三款规定的，每处处以一百元以上五百元以下罚款；
（六）违反第二十三条规定，开挖道路施工作业未设立明显标志、公布施工期限并采取安全措施的，每处处以二百元以上一千元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_093afb1bf54f_41 := inBand 1000 5000
theorem rule_093afb1bf54f_41 (fen : Nat) :
    check_093afb1bf54f_41 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_093afb1bf54f_41 999, check_093afb1bf54f_41 1000, check_093afb1bf54f_41 5000, check_093afb1bf54f_41 5001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文
第四十二条　违反本条例第二十七条规定，未按照建设规划及设计方案配套建设环境卫生设施的，由市、县、区人民政府市容环境卫生行政主管部门或者其委托的单位责令限期改正，可以并处该设施造价一倍以下的罚款。
违反本条例第二十九条规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款。损坏、擅自拆除或者未按照批准的拆迁方案拆迁生活垃圾处理设施以外的其他环境卫生及其附属设施的，责令限期恢复原状或者采取其他补救措施，可以并处二千元以上二万元以下罚款；造成损失的，违法行为人应当承担赔偿责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_093afb1bf54f_42 := inBand 10000000 100000000
theorem rule_093afb1bf54f_42 (fen : Nat) :
    check_093afb1bf54f_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_093afb1bf54f_42 9999999, check_093afb1bf54f_42 10000000, check_093afb1bf54f_42 100000000, check_093afb1bf54f_42 100000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文
第二十七条　在城市河渠管理范围内，禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）侵占或者损毁堤防、护岸、闸坝等水工程建筑物、构筑物和防汛、水文监测、通讯、照明设备，以及其他附属设备与设施；
（三）损毁、涂改或者擅自移动边界标识和警示标志；
（四）利用船舶、船坞等水上设施侵占水域，从事餐饮、住宿、休闲娱乐等经营性活动或者其他影响河渠功能的活动；
（五）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（六）非法采挖河道砂石，利用涉河建设工程、城市河渠治理工程、清淤疏浚等活动采挖河道砂石谋取非法利益；
（七）非管理人员开启、关闭城市河渠工程设备与设施；
（八）炸鱼、毒鱼、电鱼等破坏城市河渠渔业资源和生态环境的捕捞活动；
（九）法律、法规规定的其他情形。
禁止行为 · 「在城市河渠管理范围内，禁止下列行为：」
-/
def check_cb13cb02385b_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cb13cb02385b_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cb13cb02385b_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cb13cb02385b_27, and_assoc]
example : (check_cb13cb02385b_27 false false false false false false false false false, check_cb13cb02385b_27 false false false false false false false false true, check_cb13cb02385b_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第十七条　城市居住区绿化工程竣工后，建设单位应当依法组织验收，并在验收合格之日起十五日内，将绿化工程竣工验收资料报市、县、区城市绿化行政主管部门备案。
建设单位应当制作绿地平面图标牌，在居住区的显著位置进行永久公示。
日数余量 · 「十五日内」
-/
def check_c00ed16539d1_17 := remaining .day 15
theorem rule_c00ed16539d1_17 (used : Nat) :
    (∃ r : Int, check_c00ed16539d1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c00ed16539d1_17 .day 14, check_c00ed16539d1_17 .day 15, check_c00ed16539d1_17 .day 16, check_c00ed16539d1_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第二十六条　不得擅自砍伐、移植或者拆除城市绿化植物和绿化设施。确需砍伐、移植或者拆除的，由市、县、区城市绿化行政主管部门审批。一处一次砍伐树木超过二十株以上的，由市、县、区城市绿化行政主管部门审核，报同级人民政府批准。
因抢险、突发事故等紧急情况需砍伐、修剪城市树木的，砍伐、修剪单位可以先行砍伐修剪，并及时报知管理单位和市、县、区城市绿化行政主管部门；在险情消除后十日内，到市、县、区城市绿化行政主管部门补办手续。
经批准砍伐的，申请人应当对树木所有权人进行补偿，并按照伐一补三的原则补植树木。补植的树木胸径不得小于八厘米。拆除绿化设施的，应当按照定额标准给予补偿。
日数余量 · 「十日内」
-/
def check_c00ed16539d1_26 := remaining .day 10
theorem rule_c00ed16539d1_26 (used : Nat) :
    (∃ r : Int, check_c00ed16539d1_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c00ed16539d1_26 .day 9, check_c00ed16539d1_26 .day 10, check_c00ed16539d1_26 .day 11, check_c00ed16539d1_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第二十七条　禁止下列损害城市绿化及其设施的行为：
（一）依树或者圈树盖房、搭棚，擅自设置广告牌；
（二）在绿地内擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾、生活垃圾和有害物体，倾倒污水、堆放杂物、停放车辆、取土；
（三）在树冠下或者绿地上设置直接影响植物生长的设施；
（四）剥刮树皮、填封树坑，在树上钉钉、拴铁丝、刻划、架电线；
（五）擅自采摘花果、采收种条、采挖中草药或者种苗；
（六）挖掘、损毁花木；
（七）损坏绿篱、草坪及其设施；
（八）损坏城市绿地的地形、地貌；
（九）在公园绿地内擅自设置商业、服务摊点等经营性设施及项目；
（十）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_c00ed16539d1_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c00ed16539d1_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c00ed16539d1_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c00ed16539d1_27, and_assoc]
example : (check_c00ed16539d1_27 false false false false false false false false false false, check_c00ed16539d1_27 false false false false false false false false false true, check_c00ed16539d1_27 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第三十六条　新建居住区、单位违反本条例第十一条第一款第四、五项和第二款规定的，由市、县、区城市绿化行政主管部门责令限期改正，并处每平方米一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c00ed16539d1_36 := inBand 1000000 5000000
theorem rule_c00ed16539d1_36 (fen : Nat) :
    check_c00ed16539d1_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c00ed16539d1_36 999999, check_c00ed16539d1_36 1000000, check_c00ed16539d1_36 5000000, check_c00ed16539d1_36 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第四十条　违反本条例第二十条规定的，由市、县、区城市绿化行政主管部门责令限期改正；造成绿地严重损害的，按照损害绿地面积处以每平方米五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_c00ed16539d1_40 := inBand 5000 10000
theorem rule_c00ed16539d1_40 (fen : Nat) :
    check_c00ed16539d1_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_c00ed16539d1_40 4999, check_c00ed16539d1_40 5000, check_c00ed16539d1_40 10000, check_c00ed16539d1_40 10001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第四十一条　违反本条例第二十五条规定，有下列行为之一的，由市、县、区城市绿化行政主管部门按照下列规定予以处罚：
（一）擅自占用城市绿地的，责令恢复绿地原状，并处每平方米一千元以上五千元以下罚款；
（二）未按照规定在占用绿地现场设置公示牌的，责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款；
（三）临时占用绿地期满后，未按照规定期限恢复绿地的，从逾期之日起，处以每日每平方米五十元以上一百元以下罚款。
任一情形 · 「违反本条例第二十五条规定，有下列行为之一的，由市、县、区城市绿化行政主管部门按照下列规定予以处罚：」
-/
def check_c00ed16539d1_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c00ed16539d1_41 (x1 x2 x3 : Bool) :
    check_c00ed16539d1_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c00ed16539d1_41, and_assoc]
example : (check_c00ed16539d1_41 false false false, check_c00ed16539d1_41 false false true, check_c00ed16539d1_41 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第四十二条　违反本条例规定，有下列行为之一的，由市、县、区城市绿化行政主管部门责令停止侵害、赔偿损失，并按照下列规定予以处罚：
（一）违反第二十六条规定，擅自砍伐、移植树木的，处以每株一千元以上一万元以下罚款；
（二）违反第二十八条规定，擅自修剪树木的，处以每株五百元以上一千元以下罚款；
（三）违反第二十九条规定，砍伐、擅自移植古树名木的，处以每株五万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市、县、区城市绿化行政主管部门责令停止侵害、赔偿损失，并按照下列规定予以处罚：」
-/
def check_c00ed16539d1_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c00ed16539d1_42 (x1 x2 x3 : Bool) :
    check_c00ed16539d1_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c00ed16539d1_42, and_assoc]
example : (check_c00ed16539d1_42 false false false, check_c00ed16539d1_42 false false true, check_c00ed16539d1_42 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第四十三条　违反本条例第二十七条规定，有下列行为之一的，由市、县、区城市绿化行政主管部门责令改正，并按照下列规定予以处罚：
（一）违反第一项、第三项至第七项规定的，可处以二百元以上二千元以下罚款；造成树木花草损伤或者绿化设施损坏的，应当按照规定赔偿；
（二）违反第二项规定，在绿地内擅自堆放杂物、停放车辆、取土的，可处以二百元以上二千元以下罚款；造成树木花草损伤或者绿化设施损坏的，应当按照规定赔偿；
（三）违反第八项规定的，处以每平方米五百元以上一千元以下罚款；
（四）违反第九项规定的，处以每处一千元以上五千元以下罚款。
任一情形 · 「违反本条例第二十七条规定，有下列行为之一的，由市、县、区城市绿化行政主管部门责令改正，并按照下列规定予以处罚：」
-/
def check_c00ed16539d1_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c00ed16539d1_43 (x1 x2 x3 x4 : Bool) :
    check_c00ed16539d1_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c00ed16539d1_43, and_assoc]
example : (check_c00ed16539d1_43 false false false false, check_c00ed16539d1_43 false false false true, check_c00ed16539d1_43 true false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文
第二十条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_5c446d6390f4_20 := reached 20180601
theorem rule_5c446d6390f4_20 (d : Nat) (h : check_5c446d6390f4_20 d) (later : Nat) (le : d ≤ later) :
    check_5c446d6390f4_20 later := reached_later h le
example : ¬ check_5c446d6390f4_20 20180531 ∧ check_5c446d6390f4_20 20180601 := by
  unfold check_5c446d6390f4_20 reached
  decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第二十五条　特别保护区内禁止下列行为：
（一）干扰城市轨道交通的专用通信频率，损坏或者干扰城市轨道交通通信、信号等系统及相关设备；
（二）擅自利用城市轨道交通桥墩或者桥梁进行施工，在过河、湖隧道特别保护区范围水域内抛锚、拖锚；
（三）擅自在城市轨道交通线路上铺设平（立）交道口；
（四）在城市轨道交通线路轨道两侧，修建影响行车视线的建筑物、构筑物或者种植影响行车视线及行车安全的植物；
（五）焚烧废弃物，放养牲畜，排放污水，倾倒垃圾、渣土及其他有害物质；
（六）堆放爆炸性、易燃性、毒害性、腐蚀性、放射性及传染病的病原体等危险物品；
（七）其他危害城市轨道交通设施设备的行为。
禁止行为 · 「特别保护区内禁止下列行为：」
-/
def check_cbeff2c52096_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cbeff2c52096_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cbeff2c52096_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cbeff2c52096_25, and_assoc]
example : (check_cbeff2c52096_25 false false false false false false false, check_cbeff2c52096_25 false false false false false false true, check_cbeff2c52096_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第四十六条　禁止下列危害城市轨道交通运营设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、风亭、冷却塔、变电站、管线、护栏护网等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）损坏、移动、遮盖安全标志、监测设施以及安全防护设备；
（四）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（五）其他危害城市轨道交通运营设施设备安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通运营设施设备安全的行为：」
-/
def check_cbeff2c52096_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cbeff2c52096_46 (x1 x2 x3 x4 x5 : Bool) :
    check_cbeff2c52096_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cbeff2c52096_46, and_assoc]
example : (check_cbeff2c52096_46 false false false false false, check_cbeff2c52096_46 false false false false true, check_cbeff2c52096_46 true false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第四十七条　禁止下列危害或者可能危害城市轨道交通运营安全的行为：
（一）拦截列车，在列车车门或者站台门提示警铃鸣响时强行上下列车，车门或者站台门关闭后扒门；
（二）擅自进入隧道、轨道或者其他禁入区域；
（三）攀爬或者跨越围栏、护栏、护网、站台门等；
（四）擅自操作有警示标志的按钮和开关装置，在非紧急状态下动用紧急或者安全装置；
（五）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（六）在城市轨道交通车站出入口五米范围内停放车辆、摆设摊点等，妨碍乘客通行和救援疏散；
（七）在出入口、风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品等；
（八）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（九）其他危害或者可能危害城市轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害或者可能危害城市轨道交通运营安全的行为：」
-/
def check_cbeff2c52096_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cbeff2c52096_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cbeff2c52096_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cbeff2c52096_47, and_assoc]
example : (check_cbeff2c52096_47 false false false false false false false false false, check_cbeff2c52096_47 false false false false false false false false true, check_cbeff2c52096_47 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第五十八条　违反本条例第二十四条第一款规定，作业单位未按照规范制订专项施工方案和安全防护方案的，由市住房和城乡建设主管部门、城市管理主管部门或者相关管理部门责令限期改正，拒不改正的，处以五千元以上三万元以下罚款；
违反本条例第二十四条第二款规定，作业单位未立即停止作业、并且未采取补救措施的，由市住房和城乡建设主管部门、城市管理主管部门或者相关管理部门责令限期改正，对单位处以二万元以上二十万元以下罚款，对个人处以一千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_cbeff2c52096_58 := inBand 500000 3000000
theorem rule_cbeff2c52096_58 (fen : Nat) :
    check_cbeff2c52096_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_cbeff2c52096_58 499999, check_cbeff2c52096_58 500000, check_cbeff2c52096_58 3000000, check_cbeff2c52096_58 3000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第五十九条　违反本条例第二十五条规定的，由市住房和城乡建设主管部门、城市管理主管部门或者相关管理部门责令改正；拒不改正的，对单位处以二千元以上二万元以下的罚款，对个人处以五百元以上二千元以下的罚款。
违反本条例第二十六条第一款规定的，由市住房和城乡建设主管部门、城市管理主管部门或者相关管理部门责令停止施工，恢复原状，消除影响，处以五万元以上二十万元以下罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_cbeff2c52096_59 := inBand 200000 2000000
theorem rule_cbeff2c52096_59 (fen : Nat) :
    check_cbeff2c52096_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cbeff2c52096_59 199999, check_cbeff2c52096_59 200000, check_cbeff2c52096_59 2000000, check_cbeff2c52096_59 2000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第六十一条　违反本条例规定，有下列行为之一的，由城市轨道交通经营单位按照下列规定进行处罚：
（一）违反第三十九条第一款第一项、第四项至七项规定的，责令改正；拒不改正的，可处一百元以上五百元以下罚款；情节严重的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；
（二）违反第三十九条第一款第二项、第三项,第四十六条,第四十七条规定的，进行劝阻和制止，情节严重的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；
（三）违反第四十一条规定的，责令改正，给予警告，拒不改正的，处以一百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市轨道交通经营单位按照下列规定进行处罚：」
-/
def check_cbeff2c52096_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cbeff2c52096_61 (x1 x2 x3 : Bool) :
    check_cbeff2c52096_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cbeff2c52096_61, and_assoc]
example : (check_cbeff2c52096_61 false false false, check_cbeff2c52096_61 false false true, check_cbeff2c52096_61 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第六十二条　城市轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输主管部门责令限期改正，逾期不改正的，予以警告，处以一万元以上三万元以下罚款，并依法追究直接负责的主管人员和其他直接责任人员的责任：
（一）违反第四十四条第一款规定，未设置专门安全生产管理机构的；
（二）违反第四十八条第一款规定，未按照有关规定配置器材和设备的；
（三）违反第五十二条第一款规定，未按照规定采取限制客流、暂停运营等临时措施的。
任一情形 · 「城市轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输主管部门责令限期改正，逾期不改正的，予以警告，处以一万元以上三万元以下罚款，并依法追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_cbeff2c52096_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cbeff2c52096_62 (x1 x2 x3 : Bool) :
    check_cbeff2c52096_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cbeff2c52096_62, and_assoc]
example : (check_cbeff2c52096_62 false false false, check_cbeff2c52096_62 false false true, check_cbeff2c52096_62 true false false) =
    (false, true, true) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第六十四条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_cbeff2c52096_64 := reached 20201001
theorem rule_cbeff2c52096_64 (d : Nat) (h : check_cbeff2c52096_64 d) (later : Nat) (le : d ≤ later) :
    check_cbeff2c52096_64 later := reached_later h le
example : ¬ check_cbeff2c52096_64 20200930 ∧ check_cbeff2c52096_64 20201001 := by
  unfold check_cbeff2c52096_64 reached
  decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文
第四十四条　违反本条例第三十一条规定的，由市、县、区人民政府住房城乡建设部门或者其他负有监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_93b9ec6be6c3_44 := inBand 2000000 10000000
theorem rule_93b9ec6be6c3_44 (fen : Nat) :
    check_93b9ec6be6c3_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_93b9ec6be6c3_44 1999999, check_93b9ec6be6c3_44 2000000, check_93b9ec6be6c3_44 10000000, check_93b9ec6be6c3_44 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文
第二十二条　在市政设施管理范围内，禁止下列行为：
（一）在桥梁上架设（或通过隧道）压力在0.4兆帕以上的煤气管道、10千伏以上的高压电力线和其他易燃易爆管线；
（二）在路面上拌和、存放混凝土、水泥沙浆、石灰，冲洗砂石、车辆，焚烧杂物，晾晒碾打农作物；
（三）在桥涵管理范围内修建影响桥涵功能与安全的建（构）筑物、从事爆破、挖砂取土（含在沟渠范围内）等作业；
（四）将垃圾、渣土、泥沙或水泥浆、含有腐蚀性、剧毒、易燃易爆性等物质倒入或排入管道（沟渠）、进水口、检查井；
（五）占压各种窨井、通道口，阻塞排水管道、沟渠及出水口；
（六）当街排放生活污水；
（七）其他损害市政设施的行为。
禁止行为 · 「在市政设施管理范围内，禁止下列行为：」
-/
def check_9ed1898c7425_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9ed1898c7425_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9ed1898c7425_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9ed1898c7425_22, and_assoc]
example : (check_9ed1898c7425_22 false false false false false false false, check_9ed1898c7425_22 false false false false false false true, check_9ed1898c7425_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文
第四十五条　违反本条例第二十七条第二款规定的，由旅游主管部门责令改正；拒不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e01f23aefe45_45 := inBand 100000 500000
theorem rule_e01f23aefe45_45 (fen : Nat) :
    check_e01f23aefe45_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e01f23aefe45_45 99999, check_e01f23aefe45_45 100000, check_e01f23aefe45_45 500000, check_e01f23aefe45_45 500001) =
    (false, true, true, false) := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第二十条　在村级道路及其边沟外缘一点五米内，禁止下列行为：
（一）超载超限车辆行驶；
（二）堆放、焚烧秸杆；
（三）毁坏路树、道路交通标志、道路安全设施；
（四）倾倒垃圾、堆放杂物、打场、晒粮、打煤球；
（五）采石、取土、沤肥、排放污水、损坏道路的引水灌溉；
（六）擅自设置路障；
（七）占道经营；
（八）其他侵占、毁坏村级道路的行为。
禁止行为 · 「在村级道路及其边沟外缘一点五米内，禁止下列行为：」
-/
def check_51c67d151935_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_51c67d151935_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_51c67d151935_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_51c67d151935_20, and_assoc]
example : (check_51c67d151935_20 false false false false false false false false, check_51c67d151935_20 false false false false false false false true, check_51c67d151935_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文
第三十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_b15aa76890a7_31 := reached 20251001
theorem rule_b15aa76890a7_31 (d : Nat) (h : check_b15aa76890a7_31 d) (later : Nat) (le : d ≤ later) :
    check_b15aa76890a7_31 later := reached_later h le
example : ¬ check_b15aa76890a7_31 20250930 ∧ check_b15aa76890a7_31 20251001 := by
  unfold check_b15aa76890a7_31 reached
  decide

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文
第十二条　在汉魏故城重要遗址上禁止下列行为：
（一）对设有禁止拍摄标志的区域或者文物进行拍摄；
（二）在文物建筑物、构筑物上涂污、刻画、攀爬、张贴；
（三）违规倾倒、堆放垃圾和排污、排水；
（四）修建墓地、立碑；
（五）擅自建房、建窑；打井、挖塘、挖洞、挖渠、取土、垦荒等；
（六）存放易燃、易爆、腐蚀性等危害遗址安全的物品；
（七）擅自采集文物；
（八）其他危害遗址安全的违法行为。
禁止行为 · 「在汉魏故城重要遗址上禁止下列行为：」
-/
def check_2788ff0531ad_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2788ff0531ad_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2788ff0531ad_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2788ff0531ad_12, and_assoc]
example : (check_2788ff0531ad_12 false false false false false false false false, check_2788ff0531ad_12 false false false false false false false true, check_2788ff0531ad_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文
第三十四条　公园河道内禁止下列行为：
（一）汛期在两岸堤防之间行洪区域内逗留、玩耍；
（二）建设妨碍行洪的建筑物、构筑物，倾倒垃圾、渣土，从事影响河道行洪安全的活动；
（三）排放污水及一切影响水体水质的有害物质；
（四）清洗装储油类或者有毒污染物的车辆、容器等；
（五）非工作人员及船只进入禁区；
（六）漂流、游泳；
（七）燃油船只擅自进入水面；
（八）电网捕鱼、炸药炸鱼、药物毒鱼。
禁止行为 · 「公园河道内禁止下列行为：」
-/
def check_2c8faa8e105d_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2c8faa8e105d_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2c8faa8e105d_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2c8faa8e105d_34, and_assoc]
example : (check_2c8faa8e105d_34 false false false false false false false false, check_2c8faa8e105d_34 false false false false false false false true, check_2c8faa8e105d_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文
第四十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_7028c42ba2d4_48 := reached 20240101
theorem rule_7028c42ba2d4_48 (d : Nat) (h : check_7028c42ba2d4_48 d) (later : Nat) (le : d ≤ later) :
    check_7028c42ba2d4_48 later := reached_later h le
example : ¬ check_7028c42ba2d4_48 20231231 ∧ check_7028c42ba2d4_48 20240101 := by
  unfold check_7028c42ba2d4_48 reached
  decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文
第三十六条　违反本条例第二十条规定，有下列行为之一的，由林业主管部门或者其他湿地保护管理部门责令停止违法行为，按照下列规定处罚：
（一）违反第五项规定，焚烧湿地植被的，责令限期进行湿地修复或者采取补救措施，并处五百元以上五千元以下罚款；
（二）违反第十一项规定，移动、掩埋、损毁湿地保护设施的，限期恢复原状或者赔偿损失，并处五百元以上二千元以下罚款；造成严重后果的，并处二千元以上二万元以下罚款。
任一情形 · 「违反本条例第二十条规定，有下列行为之一的，由林业主管部门或者其他湿地保护管理部门责令停止违法行为，按照下列规定处罚：」
-/
def check_feaebb307d06_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_feaebb307d06_36 (x1 x2 : Bool) :
    check_feaebb307d06_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_feaebb307d06_36]
example : (check_feaebb307d06_36 false false, check_feaebb307d06_36 false true, check_feaebb307d06_36 true false) =
    (false, true, true) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十条　燃气设施建设项目竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内将竣工验收情况报燃气管理部门备案。未经验收或者验收不合格的，不得投入使用。
燃气设施建设项目依法验收后，建设单位应当按照规定向城建档案管理机构移交建设工程档案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_615ac503356b_10 := remaining .day 15
theorem rule_615ac503356b_10 (used : Nat) :
    (∃ r : Int, check_615ac503356b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_615ac503356b_10 .day 14, check_615ac503356b_10 .day 15, check_615ac503356b_10 .day 16, check_615ac503356b_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十四条　管道燃气、瓶装燃气、汽车加气等燃气经营企业及其设立的燃气供应站点，按照下列规定取得燃气经营许可证，方可从事燃气经营活动：
（一）市管道燃气经营企业申请燃气经营许可证，经市燃气管理部门提出意见后，报上级燃气管理部门核发；
（二）单独在产业集聚区、开发区、工业园区等新发展区域内从事管道燃气经营的企业申请燃气经营许可证，由市燃气管理部门核发；
（三）县（市）管道燃气经营企业申请燃气经营许可证，经所在县（市）燃气管理部门提出意见后，报市燃气管理部门核发；
（四）市辖区瓶装燃气经营企业及其设立的瓶装燃气供应站点申请燃气经营许可证，由市燃气管理部门核发；县（市）瓶装燃气经营企业及其设立的瓶装燃气供应站点申请燃气经营许可证，由县（市）燃气管理部门核发；
（五）市辖区汽车加气经营企业申请燃气经营许可证，由市燃气管理部门核发；县（市）汽车加气经营企业申请燃气经营许可证,经县（市）燃气管理部门提出意见后，报市燃气管理部门核发。
相关部门自受理申请之日起二十个工作日内作出决定。不予许可的，书面通知申请人并说明理由。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_615ac503356b_14 := remaining .workday 20
theorem rule_615ac503356b_14 (used : Nat) :
    (∃ r : Int, check_615ac503356b_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_615ac503356b_14 .workday 19, check_615ac503356b_14 .workday 20, check_615ac503356b_14 .workday 21, check_615ac503356b_14 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十五条　已经取得燃气经营许可证的燃气经营企业，需要变更企业名称、登记注册地址、法定代表人的，应当向原发证部门申请变更燃气经营许可。未经许可，不得擅自改变许可事项。
已取得燃气经营许可证的燃气经营企业，有下列情形之一的，应当重新申请经营许可证：
（一）燃气经营企业的经营类别、经营区域、供应方式等发生变化的；
（二）燃气经营企业发生分立、合并的。
任一情形 · 「已取得燃气经营许可证的燃气经营企业，有下列情形之一的，应当重新申请经营许可证：」
-/
def check_615ac503356b_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_615ac503356b_15 (x1 x2 : Bool) :
    check_615ac503356b_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_615ac503356b_15]
example : (check_615ac503356b_15 false false, check_615ac503356b_15 false true, check_615ac503356b_15 true false) =
    (false, true, true) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十七条　燃气经营企业不得有下列行为：
（一）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（二）无故停止供气、未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（三）要求燃气用户购买其指定的产品或者服务；
（四）向不具备安全条件的用户供气；
（五）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（六）在不具备安全条件的场所储存燃气；
（七）法律、法规禁止的其他行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_615ac503356b_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_615ac503356b_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_615ac503356b_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_615ac503356b_17, and_assoc]
example : (check_615ac503356b_17 false false false false false false false, check_615ac503356b_17 false false false false false false true, check_615ac503356b_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第二十四条　管道燃气经营企业有下列行为之一的，市、县（市）燃气管理部门应当报经同级人民政府批准，依法终止特许经营协议，取消其特许经营权，并可实施临时接管：
（一）擅自转让、出租特许经营权的；
（二）擅自将所经营财产进行处置或者抵押的；
（三）因管理不善，发生重大质量及安全事故的；
（四）擅自停业、歇业，严重影响公众利益和安全的；
（五）未按照燃气发展规划配套建设燃气设施的，燃气管理部门要求整改而拒不整改的；
（六）无正当理由，在管网覆盖或者能够覆盖区域内拒绝供气的；
（七）违反价格法律、法规规定，价格管理部门要求整改而未整改的；
（八）法律、法规禁止的其他行为。
任一情形 · 「管道燃气经营企业有下列行为之一的，市、县（市）燃气管理部门应当报经同级人民政府批准，依法终止特许经营协议，取消其特许经营权，并可实施临时接管：」
-/
def check_615ac503356b_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_615ac503356b_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_615ac503356b_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_615ac503356b_24, and_assoc]
example : (check_615ac503356b_24 false false false false false false false false, check_615ac503356b_24 false false false false false false false true, check_615ac503356b_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第二十九条　燃气用户及相关单位和个人不得有下列行为：
（一）侵占、毁损及擅自安装、改装、拆除、迁移燃气计量装置等燃气设施；
（二）将安装有燃气设施的场所改为卧室、浴室或者其他违反安全用气规定的场所；
（三）在同一室内同时使用含燃气在内的两种以上燃料；
（四）进行暗埋、封闭燃气管道、燃气计量装置等危害燃气设施安全的活动；
（五）拆修燃气气瓶阀件，倾倒气瓶内燃气残液或者用气瓶相互倒装；
（六）使用明火检查燃气泄漏；
（七）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_615ac503356b_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_615ac503356b_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_615ac503356b_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_615ac503356b_29, and_assoc]
example : (check_615ac503356b_29 false false false false false false false, check_615ac503356b_29 false false false false false false true, check_615ac503356b_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十条　违反本条例第十五条第一款规定，由燃气管理部门责令限期改正，逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_615ac503356b_40 := inBand 100000 1000000
theorem rule_615ac503356b_40 (fen : Nat) :
    check_615ac503356b_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_615ac503356b_40 99999, check_615ac503356b_40 100000, check_615ac503356b_40 1000000, check_615ac503356b_40 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十一条　违反本条例第十七条第（一）至（六）项规定的，由燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_615ac503356b_41 := inBand 1000000 10000000
theorem rule_615ac503356b_41 (fen : Nat) :
    check_615ac503356b_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_615ac503356b_41 999999, check_615ac503356b_41 1000000, check_615ac503356b_41 10000000, check_615ac503356b_41 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十二条　违反本条例第十八条第（二）、（三）项，第十九条第（六）、（九）项规定的，由燃气管理部门责令改正，处一万元以上五万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_615ac503356b_42 := inBand 1000000 5000000
theorem rule_615ac503356b_42 (fen : Nat) :
    check_615ac503356b_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_615ac503356b_42 999999, check_615ac503356b_42 1000000, check_615ac503356b_42 5000000, check_615ac503356b_42 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十四条　违反本条例第三十三条规定，燃气经营企业未按规定进行安全评价或者管道燃气经营企业未按规定对燃气输配管网进行安全评估，燃气输配管网存在安全隐患未按要求进行整改的，由燃气管理部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_615ac503356b_44 := inBand 1000000 10000000
theorem rule_615ac503356b_44 (fen : Nat) :
    check_615ac503356b_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_615ac503356b_44 999999, check_615ac503356b_44 1000000, check_615ac503356b_44 10000000, check_615ac503356b_44 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十五条　违反本条例第三十五条第一款规定，由燃气管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反第三十五条第二款规定，燃气经营企业未派专业人员到现场指导的，由燃气管理部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_615ac503356b_45 := inBand 5000000 10000000
theorem rule_615ac503356b_45 (fen : Nat) :
    check_615ac503356b_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_615ac503356b_45 4999999, check_615ac503356b_45 5000000, check_615ac503356b_45 10000000, check_615ac503356b_45 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第九条　社会团体具有国务院《社会团体登记管理条例》第二十一条规定行为之一的，应当在业务主管单位审查同意后十日内，向登记管理机关申请注销登记。
社会团体未按规定申请、办理注销登记的，登记管理机关予以撤销登记。
日数余量 · 「十日内」
-/
def check_9c37f08165b3_9 := remaining .day 10
theorem rule_9c37f08165b3_9 (used : Nat) :
    (∃ r : Int, check_9c37f08165b3_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9c37f08165b3_9 .day 9, check_9c37f08165b3_9 .day 10, check_9c37f08165b3_9 .day 11, check_9c37f08165b3_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第十七条　社会团体有下列行为之一的，由登记管理机关予以警告：
（一）不按时参加年度检查或者年度检查中弄虚作假的；
（二）应当办理变更登记、备案手续，而未按期办理的；
（三）不遵守重大事项报告制度的。
任一情形 · 「社会团体有下列行为之一的，由登记管理机关予以警告：」
-/
def check_9c37f08165b3_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9c37f08165b3_17 (x1 x2 x3 : Bool) :
    check_9c37f08165b3_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9c37f08165b3_17, and_assoc]
example : (check_9c37f08165b3_17 false false false, check_9c37f08165b3_17 false false true, check_9c37f08165b3_17 true false false) =
    (false, true, true) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第十九条　社会团体有下列行为之一的，由登记管理机关予以撤销登记：
（一）隐瞒真实情况，弄虚作假骗取登记的；
（二）自取得《社会团体法人登记证书》之日起一年未开展活动的。
任一情形 · 「社会团体有下列行为之一的，由登记管理机关予以撤销登记：」
-/
def check_9c37f08165b3_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9c37f08165b3_19 (x1 x2 : Bool) :
    check_9c37f08165b3_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9c37f08165b3_19]
example : (check_9c37f08165b3_19 false false, check_9c37f08165b3_19 false true, check_9c37f08165b3_19 true false) =
    (false, true, true) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第二十二条　公民、法人和其他组织有下列行为之一的，由有关国家机关依法处理：
（一）为非法社团组织提供经费、活动场所的；
（二）为非法社团组织开设银行帐户、刻制印章提供便利条件的；
（三）未履行审批手续或疏于审查，报道、宣传非法社团组织及其活动，为其发布广告、出版书刊、制作音像制品的。
任一情形 · 「公民、法人和其他组织有下列行为之一的，由有关国家机关依法处理：」
-/
def check_9c37f08165b3_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9c37f08165b3_22 (x1 x2 x3 : Bool) :
    check_9c37f08165b3_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9c37f08165b3_22, and_assoc]
example : (check_9c37f08165b3_22 false false false, check_9c37f08165b3_22 false false true, check_9c37f08165b3_22 true false false) =
    (false, true, true) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第二十三条　供水企业应当建立供水统计制度，每月抄表结束后的十日内向节约用水管理机构报送上月分类用水统计表、用水单位的实际用水量及取水、供水、漏损等相关资料，并保证资料的真实可靠。
日数余量 · 「十日内」
-/
def check_e0e9044255aa_23 := remaining .day 10
theorem rule_e0e9044255aa_23 (used : Nat) :
    (∃ r : Int, check_e0e9044255aa_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e0e9044255aa_23 .day 9, check_e0e9044255aa_23 .day 10, check_e0e9044255aa_23 .day 11, check_e0e9044255aa_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第四十二条　违反本条例规定，计划用水单位未办理计划用水指标擅自用水的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e0e9044255aa_42 := inBand 500000 5000000
theorem rule_e0e9044255aa_42 (fen : Nat) :
    check_e0e9044255aa_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e0e9044255aa_42 499999, check_e0e9044255aa_42 500000, check_e0e9044255aa_42 5000000, check_e0e9044255aa_42 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第四十三条　违反本条例规定，取水量达到取水规模以上的单位未安装在线计量设施的，由水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量计征相关费用，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，吊销取水许可证。
取水量未达到取水规模以上的计划用水单位拒不安装水计量设施或计量设施未达到水平衡测试要求的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e0e9044255aa_43 := inBand 2000000 10000000
theorem rule_e0e9044255aa_43 (fen : Nat) :
    check_e0e9044255aa_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e0e9044255aa_43 1999999, check_e0e9044255aa_43 2000000, check_e0e9044255aa_43 10000000, check_e0e9044255aa_43 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第四十四条　有下列行为之一的，由市、县（市）水行政主管部门责令限期改正；逾期不改正的，限制其用水计划指标，并处二千元以上一万元以下罚款：
（一）违反本条例第二十三条规定，供水企业未按规定报送资料、报表或者提供虚假用水、供水数据的；
（二）违反本条例第三十三条规定，计划用水单位未按规定进行水平衡测试的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e0e9044255aa_44 := inBand 200000 1000000
theorem rule_e0e9044255aa_44 (fen : Nat) :
    check_e0e9044255aa_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e0e9044255aa_44 199999, check_e0e9044255aa_44 200000, check_e0e9044255aa_44 1000000, check_e0e9044255aa_44 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第四十五条　违反本条例第三十二条第二款规定，具有二个以上洗车位的营业性洗车场（点）未按规定建立循环用水系统的，由市、县（市）水行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e0e9044255aa_45 := inBand 500000 2000000
theorem rule_e0e9044255aa_45 (fen : Nat) :
    check_e0e9044255aa_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e0e9044255aa_45 499999, check_e0e9044255aa_45 500000, check_e0e9044255aa_45 2000000, check_e0e9044255aa_45 2000001) =
    (false, true, true, false) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第八条　规划部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，应当会同公安机关交通管理、交通运输等部门进行交通影响评价。前述建设项目的具体范围由市人民政府另行规定。
规划部门应当在会审前将建设单位提供的建设项目交通影响分析报告，交公安机关交通管理、交通运输等部门审查。公安机关交通管理、交通运输等部门应当在三个工作日内提出书面意见。
经会审，规划部门应当向建设单位出具建设项目交通影响评价意见。规划设计方案需要调整的，建设单位应当根据建设项目交通影响评价意见调整。
工作日数余量 · 「三个工作日内」
-/
def check_1a070ede4f66_8 := remaining .workday 3
theorem rule_1a070ede4f66_8 (used : Nat) :
    (∃ r : Int, check_1a070ede4f66_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1a070ede4f66_8 .workday 2, check_1a070ede4f66_8 .workday 3, check_1a070ede4f66_8 .workday 4, check_1a070ede4f66_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第十二条　在城市道路上占用、挖掘道路或者跨越、穿越道路架设、增设管线设施，应当事先征得道路管理部门的同意；影响道路交通安全或者正常通行的，应当征得公安机关交通管理部门的同意。
公安机关交通管理部门应当在受理申请后三个工作日内提出审核意见。
施工单位应当安排人员疏导交通，设置安全防护设施、施工标志、变更车道指示标志、注意危险警告标志等，夜间开启示警灯。
工作日数余量 · 「三个工作日内」
-/
def check_1a070ede4f66_12 := remaining .workday 3
theorem rule_1a070ede4f66_12 (used : Nat) :
    (∃ r : Int, check_1a070ede4f66_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1a070ede4f66_12 .workday 2, check_1a070ede4f66_12 .workday 3, check_1a070ede4f66_12 .workday 4, check_1a070ede4f66_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第十六条　机动车所有人住所、单位、联系电话等通讯信息发生变更的，应当自变更之日起三十日内，向公安机关交通管理部门提交相关备案资料。公安机关交通管理部门应当在受理当日，在机动车登记证书上签注备案事项，涉及变更机动车行驶证上所登记内容的，还应当重新核发行驶证。
日数余量 · 「自变更之日起三十日内」
-/
def check_1a070ede4f66_16 := remaining .day 30
theorem rule_1a070ede4f66_16 (used : Nat) :
    (∃ r : Int, check_1a070ede4f66_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1a070ede4f66_16 .day 29, check_1a070ede4f66_16 .day 30, check_1a070ede4f66_16 .day 31, check_1a070ede4f66_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第四十三条　公安机关交通管理部门对交通技术监控设备记录的道路交通违法行为确认后，应当保存记录，方便当事人查询。
当事人对交通技术监控设备记录的道路交通违法行为有异议的，公安机关交通管理部门应当及时复核。有下列情形之一的，公安机关交通管理部门应当消除记录：
（一）记录的机动车号牌信息错误的；
（二）因交通信号指示不一致造成的；
（三）因交通标志不清晰造成的；
（四）机动车被盗抢期间发生的；
（五）因他人违法使用机动车号牌，造成合法机动车被记录的；
（六）救助危难或者紧急避险造成的；
（七）现场已被交通警察处理过的；
（八）警车、消防车、救护车、工程救险车正在执行紧急任务的；
（九）其他依法应当消除记录的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当消除记录：」
-/
def check_1a070ede4f66_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1a070ede4f66_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1a070ede4f66_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1a070ede4f66_43, and_assoc]
example : (check_1a070ede4f66_43 false false false false false false false false false, check_1a070ede4f66_43 false false false false false false false false true, check_1a070ede4f66_43 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第四十四条　有下列情形之一的，公安机关交通管理部门应当按照车辆所有人、机动车驾驶人登记备案的联系方式，通过信件或者短信等方式告知：
（一）交通违法累计积分达六分以上的；
（二）本市登记的机动车，交通技术监控设备记录的同一车辆在同一地点的同一违法行为达二次的；
（三）驾驶证审验、换发、机动车检验在期满前一个月的；
（四）机动车报废在期满前二个月的；
（五）其他需要告知的事项。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当按照车辆所有人、机动车驾驶人登记备案的联系方式，通过信件或者短信等方式告知：」
-/
def check_1a070ede4f66_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a070ede4f66_44 (x1 x2 x3 x4 x5 : Bool) :
    check_1a070ede4f66_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a070ede4f66_44, and_assoc]
example : (check_1a070ede4f66_44 false false false false false, check_1a070ede4f66_44 false false false false true, check_1a070ede4f66_44 true false false false false) =
    (false, true, true) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第五十条　违反本条例第十二条第一款规定的，由政府有关部门责令限期改正，可以处以二万元以下罚款；违反第三款规定的，由公安机关交通管理部门处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1a070ede4f66_50 := inBand 50000 100000
theorem rule_1a070ede4f66_50 (fen : Nat) :
    check_1a070ede4f66_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1a070ede4f66_50 49999, check_1a070ede4f66_50 50000, check_1a070ede4f66_50 100000, check_1a070ede4f66_50 100001) =
    (false, true, true, false) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第五十一条　违反本条例第十三条规定的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处以二百元以上二千元以下罚款，并强制排除妨碍，所需费用由行为人承担。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1a070ede4f66_51 := inBand 20000 200000
theorem rule_1a070ede4f66_51 (fen : Nat) :
    check_1a070ede4f66_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1a070ede4f66_51 19999, check_1a070ede4f66_51 20000, check_1a070ede4f66_51 200000, check_1a070ede4f66_51 200001) =
    (false, true, true, false) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第五十五条　违反本条例第二十九条、第三十条规定的，由公安机关交通管理部门处以警告或者五元以上五十元以下罚款。
行人和非机动车驾驶人应受前款规定罚款处罚，行为人自愿协助维护交通秩序一小时的，可以免缴罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_1a070ede4f66_55 := inBand 500 5000
theorem rule_1a070ede4f66_55 (fen : Nat) :
    check_1a070ede4f66_55 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_1a070ede4f66_55 499, check_1a070ede4f66_55 500, check_1a070ede4f66_55 5000, check_1a070ede4f66_55 5001) =
    (false, true, true, false) := by decide

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文
第十四条　在邙山陵墓群重要墓葬和遗址内禁止下列行为：
（一）对设有禁止拍摄标志的区域或者文物擅自进行拍摄；
（二）刻划、涂污或者以其他方式故意损坏文物建筑物、构筑物；
（三）违规倾倒、堆放垃圾和排污、排水；
（四）修墓、立碑；
（五）建房、建窑、打井、挖塘、挖洞、挖渠、取土、垦荒；
（六）存放易燃、易爆、腐蚀性等危害重要墓葬和遗址安全的物品；
（七）擅自采集文物；
（八）其他危害重要墓葬和遗址安全的行为。
禁止行为 · 「在邙山陵墓群重要墓葬和遗址内禁止下列行为：」
-/
def check_662c775b5d3c_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_662c775b5d3c_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_662c775b5d3c_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_662c775b5d3c_14, and_assoc]
example : (check_662c775b5d3c_14 false false false false false false false false, check_662c775b5d3c_14 false false false false false false false true, check_662c775b5d3c_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第二十六条　违反本条例第十四条第一款第二项、第十五条第一款第一项规定的，由生态环境主管部门责令停止违法行为，处二十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_3cf0aa85e823_26 := inBand 20000000 50000000
theorem rule_3cf0aa85e823_26 (fen : Nat) :
    check_3cf0aa85e823_26 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_3cf0aa85e823_26 19999999, check_3cf0aa85e823_26 20000000, check_3cf0aa85e823_26 50000000, check_3cf0aa85e823_26 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第二十七条　违反本条例第十四条第一款第五项规定的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；违反第六项规定的，责令停业，处一万元以上五万元以下罚款；违反第七项规定的，责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3cf0aa85e823_27 := inBand 2000000 10000000
theorem rule_3cf0aa85e823_27 (fen : Nat) :
    check_3cf0aa85e823_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3cf0aa85e823_27 1999999, check_3cf0aa85e823_27 2000000, check_3cf0aa85e823_27 10000000, check_3cf0aa85e823_27 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文
第十三条　在隋唐洛阳城重要遗址上禁止下列行为：
（一）对设有禁止拍摄标志的区域或者文物进行拍摄；
（二）在文物建筑物、构筑物上涂污、刻画、攀爬、张贴；
（三）违规倾倒、堆放垃圾和排污、排水；
（四）修墓、立碑；
（五）擅自建房、建窑、打井、挖塘、挖洞、挖渠、取土、垦荒等；
（六）存放易燃、易爆、腐蚀性等危害遗址安全的物品；
（七）擅自采集文物；
（八）其他危害遗址安全的行为。
禁止行为 · 「在隋唐洛阳城重要遗址上禁止下列行为：」
-/
def check_8c0e0afa0314_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8c0e0afa0314_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8c0e0afa0314_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8c0e0afa0314_13, and_assoc]
example : (check_8c0e0afa0314_13 false false false false false false false false, check_8c0e0afa0314_13 false false false false false false false true, check_8c0e0afa0314_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文
第五十二条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_1a591a385af0_52 := reached 20190101
theorem rule_1a591a385af0_52 (d : Nat) (h : check_1a591a385af0_52 d) (later : Nat) (le : d ≤ later) :
    check_1a591a385af0_52 later := reached_later h le
example : ¬ check_1a591a385af0_52 20181231 ∧ check_1a591a385af0_52 20190101 := by
  unfold check_1a591a385af0_52 reached
  decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文
第五条　举行集会、游行、示威，必须有负责人，负责人为二人以上的，应当确定一人为主要负责人。
有下列情形之一的，不得担任集会、游行、示威的负责人：
（一）无行为能力或者限制行为能力的；
（二）被依法限制人身自由的；
（三）被依法剥夺政治权利的。
任一情形 · 「有下列情形之一的，不得担任集会、游行、示威的负责人：」
-/
def check_75a7336ad78d_5 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_75a7336ad78d_5 (x1 x2 x3 : Bool) :
    check_75a7336ad78d_5 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_75a7336ad78d_5, and_assoc]
example : (check_75a7336ad78d_5 false false false, check_75a7336ad78d_5 false false true, check_75a7336ad78d_5 true false false) =
    (false, true, true) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文
第九条　申请举行集会、游行、示威要求解决具体问题的，主管机关可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位接到主管机关通知后，应当立即就要求解决的具体问题与申请集会、游行、示威的负责人进行协商，并于三日内将协商结果书面告知同级人民政府和主管机关。逾期不报告协商结果，造成严重后果的，有关机关和单位负责人应承担责任。
日数余量 · 「三日内」
-/
def check_75a7336ad78d_9 := remaining .day 3
theorem rule_75a7336ad78d_9 (used : Nat) :
    (∃ r : Int, check_75a7336ad78d_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_75a7336ad78d_9 .day 2, check_75a7336ad78d_9 .day 3, check_75a7336ad78d_9 .day 4, check_75a7336ad78d_9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文
第十条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_75a7336ad78d_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_75a7336ad78d_10 (x1 x2 x3 x4 : Bool) :
    check_75a7336ad78d_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_75a7336ad78d_10, and_assoc]
example : (check_75a7336ad78d_10 false false false false, check_75a7336ad78d_10 false false false true, check_75a7336ad78d_10 true false false false) =
    (false, true, true) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文
第十八条　依法举行的游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线，并立即通知其负责人：
（一）发生重大交通事故造成交通严重堵塞尚未排除的；
（二）发生严重治安、刑事案件，公安机关正在设卡堵截、追捕案犯的；
（三）其它不可预见的情况。
任一情形 · 「依法举行的游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线，并立即通知其负责人：」
-/
def check_75a7336ad78d_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_75a7336ad78d_18 (x1 x2 x3 : Bool) :
    check_75a7336ad78d_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_75a7336ad78d_18, and_assoc]
example : (check_75a7336ad78d_18 false false false, check_75a7336ad78d_18 false false true, check_75a7336ad78d_18 true false false) =
    (false, true, true) := by decide

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文
第二十七条　违反本条例规定，有下列行为之一的，由龙门管委会或者相关行政部门责令改正；情节严重的，按照下列规定予以处罚：
（一）违反第十一条第一款、第三款规定的，处五万元以上五十万元以下罚款；
（二）违反第十二条规定的，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款；
（三）违反第十五条、第十九条第（九）项规定的，处一百元以上二百元以下罚款；
（四）违反第十九条第（一）、（二）项规定的，处一万元以上五万元以下罚款；
（五）违反第二十一条第二款规定擅自打井的，处二万元以上十万元以下罚款；
（六）违反第二十五条第一款规定的,没收违法所得，并处二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6b80aebe99ad_27 := inBand 5000000 50000000
theorem rule_6b80aebe99ad_27 (fen : Nat) :
    check_6b80aebe99ad_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6b80aebe99ad_27 4999999, check_6b80aebe99ad_27 5000000, check_6b80aebe99ad_27 50000000, check_6b80aebe99ad_27 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文
第二十九条　违反本条例第二十六条规定，有下列行为之一的，由龙门管委会或者相关行政部门责令改正；情节严重的，按照下列规定予以处罚：
（一）违反第（一）项规定的，处五十元以下罚款；
（二）违反第（二）、（三）、（四）、（五）、（六）项规定的，处五十元罚款；
（三）违反第（七）、（八）项规定的，没收违法所得，并处一百元以上五百元以下罚款；
（四）违反第（十）、（十一）项规定的，处一千元以上一万元以下罚款；
（五）违反第（十二）项规定的，对个人处五百元以上一千元以下罚款，对单位处二万元以上五万元以下罚款；
（六）违反第（十三）项规定的，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_6b80aebe99ad_29 := inBand 10000 50000
theorem rule_6b80aebe99ad_29 (fen : Nat) :
    check_6b80aebe99ad_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6b80aebe99ad_29 9999, check_6b80aebe99ad_29 10000, check_6b80aebe99ad_29 50000, check_6b80aebe99ad_29 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
