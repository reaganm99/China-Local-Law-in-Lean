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

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第四十条　有下列情形之一的，建筑垃圾运输人应当向原许可机关提出变更申请：
（一）营业执照登记事项发生变更的；
（二）《道路运输经营许可证》和所属运输车辆《车辆营运证》登记事项发生变更的；
（三）新增、变更过户、报废、遗失建筑垃圾运输车辆的。
任一情形 · 「有下列情形之一的，建筑垃圾运输人应当向原许可机关提出变更申请：」
-/
def check_d115a318d2bd_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d115a318d2bd_40 (x1 x2 x3 : Bool) :
    check_d115a318d2bd_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d115a318d2bd_40, and_assoc]
example : (check_d115a318d2bd_40 false false false, check_d115a318d2bd_40 false false true, check_d115a318d2bd_40 true false false) =
    (false, true, true) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十二条　违反本条例第七条规定，建筑垃圾排放人未对建筑垃圾进行分类的，由城市管理部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d115a318d2bd_52 := inBand 500000 1000000
theorem rule_d115a318d2bd_52 (fen : Nat) :
    check_d115a318d2bd_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d115a318d2bd_52 499999, check_d115a318d2bd_52 500000, check_d115a318d2bd_52 1000000, check_d115a318d2bd_52 1000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十三条　违反本条例第八条、第十六条、第二十七条规定，未办理《西安市建筑垃圾处置证》擅自排放、运输、消纳建筑垃圾的，由城市管理部门责令限期补办，处一万元以上三万元以下罚款。
违反本条例第三十九条、第四十条规定，建筑垃圾排放人、运输人、消纳人未办理许可变更手续的，由城市管理部门责令限期补办，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d115a318d2bd_53 := inBand 1000000 3000000
theorem rule_d115a318d2bd_53 (fen : Nat) :
    check_d115a318d2bd_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d115a318d2bd_53 999999, check_d115a318d2bd_53 1000000, check_d115a318d2bd_53 3000000, check_d115a318d2bd_53 3000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十四条　违反本条例第九条规定，建筑垃圾排放人将建筑垃圾交由未取得《西安市建筑垃圾处置（运输）证》的运输单位和个人运输的，由城市管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d115a318d2bd_54 := inBand 1000000 3000000
theorem rule_d115a318d2bd_54 (fen : Nat) :
    check_d115a318d2bd_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d115a318d2bd_54 999999, check_d115a318d2bd_54 1000000, check_d115a318d2bd_54 3000000, check_d115a318d2bd_54 3000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十五条　违反本条例第十条规定，排放建筑垃圾的施工工地不符合相关条件的，由城市管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。擅自堆放建筑垃圾或者未及时清运建筑垃圾的，依照《中华人民共和国固体废物污染环境防治法》处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d115a318d2bd_55 := inBand 1000000 10000000
theorem rule_d115a318d2bd_55 (fen : Nat) :
    check_d115a318d2bd_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d115a318d2bd_55 999999, check_d115a318d2bd_55 1000000, check_d115a318d2bd_55 10000000, check_d115a318d2bd_55 10000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十六条　违反本条例第十一条、第二十条规定，施工现场未配备建筑垃圾排放管理人员或者建筑垃圾运输人未配备管理人员进行监督管理的，由城市管理部门责令改正，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d115a318d2bd_56 := inBand 50000 100000
theorem rule_d115a318d2bd_56 (fen : Nat) :
    check_d115a318d2bd_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d115a318d2bd_56 49999, check_d115a318d2bd_56 50000, check_d115a318d2bd_56 100000, check_d115a318d2bd_56 100001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十七条　违反本条例第十二条规定，在城市道路进行管线铺设等施工作业，建筑垃圾排放人未采取有效保洁措施进行隔离作业的，由城市管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。未及时清运建筑垃圾的，依照《中华人民共和国固体废物污染环境防治法》处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d115a318d2bd_57 := inBand 1000000 10000000
theorem rule_d115a318d2bd_57 (fen : Nat) :
    check_d115a318d2bd_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d115a318d2bd_57 999999, check_d115a318d2bd_57 1000000, check_d115a318d2bd_57 10000000, check_d115a318d2bd_57 10000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十八条　违反本条例第十七条规定，建筑垃圾运输车辆的驾驶人不符合规定条件进行营运的，由公安机关交通管理部门处一千元以上三千元以下罚款。
建筑垃圾运输人聘用不符合规定条件的驾驶人驾驶建筑垃圾运输车辆的，除依照前款规定处罚外，情节严重的，由公安机关交通管理部门对建筑垃圾运输企业处一万元以上二万元以下罚款，有违法所得的没收违法所得。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_d115a318d2bd_58 := inBand 100000 300000
theorem rule_d115a318d2bd_58 (fen : Nat) :
    check_d115a318d2bd_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d115a318d2bd_58 99999, check_d115a318d2bd_58 100000, check_d115a318d2bd_58 300000, check_d115a318d2bd_58 300001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第五十九条　违反本条例第十八条规定，建筑垃圾运输人未按规定对运输车辆统一外观标识、安装限速装置、卫星定位系统、主动安全防御系统的，由公安机关交通管理部门对驾驶人处一千元罚款；交通运输主管部门应当责令建筑垃圾清运单位限期改正；逾期不改正的，处一万元罚款，可以并处吊销车辆道路运输经营许可证。
企业、车辆、驾驶人未按规定向公安机关交通管理部门备案的，由公安机关交通管理部门责令其补办备案手续，对运输企业处五百元以上二千元以下罚款，对驾驶人处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d115a318d2bd_59 := inBand 50000 200000
theorem rule_d115a318d2bd_59 (fen : Nat) :
    check_d115a318d2bd_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d115a318d2bd_59 49999, check_d115a318d2bd_59 50000, check_d115a318d2bd_59 200000, check_d115a318d2bd_59 200001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第六十条　违反本条例第十九条第一项、第二项规定，承运未经批准排放的建筑垃圾，或者未实行建筑垃圾分类运输的，由城市管理部门责令改正，处二千元以上一万元以下罚款。
违反本条例第十九条第三项规定，未按规定的时间、速度和路线运输的，由公安机关交通管理部门处一千元以上三千元以下罚款。
违反本条例第十九条第五项规定，未采取密闭或者其他措施防止泄漏遗撒的，由城市管理部门处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。泄漏、遗撒的，由城市管理部门责令限期改正，给予警告，处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_d115a318d2bd_60 := inBand 100000 300000
theorem rule_d115a318d2bd_60 (fen : Nat) :
    check_d115a318d2bd_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d115a318d2bd_60 99999, check_d115a318d2bd_60 100000, check_d115a318d2bd_60 300000, check_d115a318d2bd_60 300001) =
    (false, true, true, false) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第三十条　公共建筑装饰装修工程竣工验收合格后，建设单位应当在十五日内将竣工验收相关资料报住房建设行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_f4013dba9c85_30 := remaining .day 15
theorem rule_f4013dba9c85_30 (used : Nat) :
    (∃ r : Int, check_f4013dba9c85_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f4013dba9c85_30 .day 14, check_f4013dba9c85_30 .day 15, check_f4013dba9c85_30 .day 16, check_f4013dba9c85_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第三十七条　禁止在住宅装饰装修活动中实施下列行为：
（一）将下层住户卧室、起居室、厨房和餐厅的直接上层改为卫生间；
（二）扩大承重墙上原有的门窗尺寸，拆除连接阳台的砖、混凝土墙体；
（三）未经批准改变住宅外立面，在非承重外墙上开门、窗；
（四）损坏房屋原有节能设施，降低节能效果；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止在住宅装饰装修活动中实施下列行为：」
-/
def check_f4013dba9c85_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f4013dba9c85_37 (x1 x2 x3 x4 x5 : Bool) :
    check_f4013dba9c85_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f4013dba9c85_37, and_assoc]
example : (check_f4013dba9c85_37 false false false false false, check_f4013dba9c85_37 false false false false true, check_f4013dba9c85_37 true false false false false) =
    (false, true, true) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第三十九条　物业服务企业或者其他管理人不得有下列行为：
（一）指派装饰装修企业或者限制其他装饰装修企业及施工作业人员进入本物业管理区域；
（二）强行推销装饰装修材料或者限制房屋建筑使用者购置的装饰装修材料进入本物业管理区域；
（三）违背房屋建筑使用者意愿直接或者间接提供有偿服务；
（四）违法收取费用。
禁止行为 · 「物业服务企业或者其他管理人不得有下列行为：」
-/
def check_f4013dba9c85_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f4013dba9c85_39 (x1 x2 x3 x4 : Bool) :
    check_f4013dba9c85_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f4013dba9c85_39, and_assoc]
example : (check_f4013dba9c85_39 false false false false, check_f4013dba9c85_39 false false false true, check_f4013dba9c85_39 true false false false) =
    (false, true, true) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第五十二条　住房建设行政主管部门应当依照有关法律、法规和职责建立投诉处理制度。接到投诉后，应当调查处理，十五日内答复投诉人；对属于其他部门职责范围的，应当在五个工作日内转交有关部门处理，并告知投诉人。
工作日数余量 · 「五个工作日内」
-/
def check_f4013dba9c85_52 := remaining .workday 5
theorem rule_f4013dba9c85_52 (used : Nat) :
    (∃ r : Int, check_f4013dba9c85_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f4013dba9c85_52 .workday 4, check_f4013dba9c85_52 .workday 5, check_f4013dba9c85_52 .workday 6, check_f4013dba9c85_52 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第五十四条　违反本条例第十五条第一款规定，涉及建筑主体或者承重结构变动的装修工程，没有设计方案擅自施工的，由住房建设主管部门责令改正，对建设单位处五十万元以上一百万元以下罚款；施工图设计文件未经审查或者审查不合格，擅自施工的，责令改正，处二十万元以上五十万元以下罚款。
违反本条例第十五条第二款规定，房屋建筑使用者在建筑装饰装修过程中擅自变动房屋建筑主体和承重结构的，由住房建设行政主管部门责令改正，处五万元以上十万元以下罚款。
有前款所列行为，造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_f4013dba9c85_54 := inBand 50000000 100000000
theorem rule_f4013dba9c85_54 (fen : Nat) :
    check_f4013dba9c85_54 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f4013dba9c85_54 49999999, check_f4013dba9c85_54 50000000, check_f4013dba9c85_54 100000000, check_f4013dba9c85_54 100000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第五十五条　违反本条例第十八条第四款规定，施工单位不履行保修义务或者拖延履行保修义务的，由住房建设行政主管部门责令改正，处十万元以上二十万元以下罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_f4013dba9c85_55 := inBand 10000000 20000000
theorem rule_f4013dba9c85_55 (fen : Nat) :
    check_f4013dba9c85_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f4013dba9c85_55 9999999, check_f4013dba9c85_55 10000000, check_f4013dba9c85_55 20000000, check_f4013dba9c85_55 20000001) =
    (false, true, true, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第十四条　建设工程勘察、设计招标发包应当具备下列条件：
（一）按照国家规定需要履行项目审批手续的，已经履行审批手续并获得批准；
（二）勘察、设计所需资金已经落实；
（三）所必需的勘察、设计基础资料已经收集完成；
（四）法律法规规定的其他条件。
全部条件 · 「建设工程勘察、设计招标发包应当具备下列条件：」
-/
def check_09679902a487_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_09679902a487_14 (x1 x2 x3 x4 : Bool) :
    check_09679902a487_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_09679902a487_14, and_assoc]
example : (check_09679902a487_14 true true true true, check_09679902a487_14 true true true false, check_09679902a487_14 false true true true) =
    (true, false, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十二条　违反本条例规定，发包方将建设工程勘察、设计业务发包给不具有相应勘察、设计资质等级的建设工程勘察、设计单位的，责令改正，处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_09679902a487_32 := inBand 50000000 100000000
theorem rule_09679902a487_32 (fen : Nat) :
    check_09679902a487_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_09679902a487_32 49999999, check_09679902a487_32 50000000, check_09679902a487_32 100000000, check_09679902a487_32 100000001) =
    (false, true, true, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十五条　违反本条例规定，应当招标但不具备招标条件而进行招标的，招标无效，责令改正，处五千元以上五万元以下罚款，造成投标人直接经济损失的，应当承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_09679902a487_35 := inBand 500000 5000000
theorem rule_09679902a487_35 (fen : Nat) :
    check_09679902a487_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_09679902a487_35 499999, check_09679902a487_35 500000, check_09679902a487_35 5000000, check_09679902a487_35 5000001) =
    (false, true, true, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十七条　违反本条例规定，建设单位有下列行为之一的，责令改正，处二十万元以上五十万元以下罚款：
（一）指使承包方违反工程建设强制性标准进行勘察、设计的；
（二）施工图设计文件未经审查或者审查不合格，擅自施工的；
（三）擅自修改施工图设计文件的。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，责令改正，处二十万元以上五十万元以下罚款：」
-/
def check_09679902a487_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_09679902a487_37 (x1 x2 x3 : Bool) :
    check_09679902a487_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_09679902a487_37, and_assoc]
example : (check_09679902a487_37 false false false, check_09679902a487_37 false false true, check_09679902a487_37 true false false) =
    (false, true, true) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十八条　违反本条例规定，建设工程勘察、设计单位有下列行为之一的，责令改正，处十万元以上三十万元以下罚款：
（一）未按照工程建设强制性标准进行勘察、设计的；
（二）未根据工程勘察成果文件进行工程设计的；
（三）向建设单位提供未经签字、盖章的建设工程勘察、设计文件的。
任一情形 · 「违反本条例规定，建设工程勘察、设计单位有下列行为之一的，责令改正，处十万元以上三十万元以下罚款：」
-/
def check_09679902a487_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_09679902a487_38 (x1 x2 x3 : Bool) :
    check_09679902a487_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_09679902a487_38, and_assoc]
example : (check_09679902a487_38 false false false, check_09679902a487_38 false false true, check_09679902a487_38 true false false) =
    (false, true, true) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第十二条　有下列情形之一的，不得设置户外广告：
（一）国家机关、幼儿园、中小学校；
（二）文物保护单位、名胜风景点、优秀近现代建筑、市人民政府确定的标志性建筑及其建筑控制地带；
（三）利用交通安全设施、交通标志、电力设施、通信设施、永久性测量标志的；
（四）利用住宅建筑或者商住混合类建筑住宅部分的窗户、阳台的；
（五）利用行道树、绿化带或者侵占、损毁绿地的；
（六）利用危房或者可能危及建筑物、构筑物、设施安全的；
（七）影响市政公用设施、交通安全设施、交通标志、无障碍设施使用的；
（八）影响消防安全设施使用，妨碍消防车通行以及影响逃生、灭火救援和消防登高扑救的；
（九）妨碍居民正常生活或者损害城市容貌及建筑物形象的；
（十）影响道路交通安全的；
（十一）法律法规和市、区县人民政府禁止设置户外广告的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_99a294d7202d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_99a294d7202d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_99a294d7202d_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_99a294d7202d_12, and_assoc]
example : (check_99a294d7202d_12 false false false false false false false false false false false, check_99a294d7202d_12 false false false false false false false false false false true, check_99a294d7202d_12 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第二十二条　户外广告设置行政主管部门应当对户外广告设置申请人提交的申请材料进行审查。
申请材料不齐或者不符合法定形式的，户外广告设置行政主管部门应当当场或者在五个工作日内一次性告知申请人需要补正的全部材料。
申请材料齐全的，户外广告设置行政主管部门应当出具受理通知书，并自受理之日起二十个工作日内作出是否批准的决定；需要联合资源规划、市场监管、公安、交通、气象等相关部门共同办理的，不得超过四十五个工作日。
临时户外广告设置申请，户外广告设置行政主管部门应当自受理之日起五个工作日内作出是否许可的决定。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_99a294d7202d_22 := remaining .workday 20
theorem rule_99a294d7202d_22 (used : Nat) :
    (∃ r : Int, check_99a294d7202d_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_99a294d7202d_22 .workday 19, check_99a294d7202d_22 .workday 20, check_99a294d7202d_22 .workday 21, check_99a294d7202d_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第四十条　五平方米以上的户外广告设施，设置权人应当每两年委托具有相应资质的机构进行安全检测，并自检测报告出具之日起十五个工作日内向户外广告设置行政主管部门提交检测报告。检测不合格的，设置权人应当立即整修或者拆除。
工作日数余量 · 「自检测报告出具之日起十五个工作日内」
-/
def check_99a294d7202d_40 := remaining .workday 15
theorem rule_99a294d7202d_40 (used : Nat) :
    (∃ r : Int, check_99a294d7202d_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_99a294d7202d_40 .workday 14, check_99a294d7202d_40 .workday 15, check_99a294d7202d_40 .workday 16, check_99a294d7202d_40 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第四十一条　户外广告设置期限届满，未按照规定重新取得设置权，设置权人应当自期限届满之日起七日内自行拆除户外广告或者户外广告设施。
临时户外广告设置期限届满，设置权人应当自期限届满之日起二日内自行拆除户外广告或者户外广告设施。
日数余量 · 「自期限届满之日起七日内」
-/
def check_99a294d7202d_41 := remaining .day 7
theorem rule_99a294d7202d_41 (used : Nat) :
    (∃ r : Int, check_99a294d7202d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_99a294d7202d_41 .day 6, check_99a294d7202d_41 .day 7, check_99a294d7202d_41 .day 8, check_99a294d7202d_41 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第四十七条　任何单位和个人对户外广告设置违法行为，有权向户外广告设置行政主管等相关部门举报或者投诉。
户外广告设置行政主管部门应当自接到举报或者投诉之日起五个工作日内核查、处理、反馈。
受理举报、投诉的部门及其工作人员，应当为举报人、投诉人保密。
工作日数余量 · 「自接到举报或者投诉之日起五个工作日内」
-/
def check_99a294d7202d_47 := remaining .workday 5
theorem rule_99a294d7202d_47 (used : Nat) :
    (∃ r : Int, check_99a294d7202d_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_99a294d7202d_47 .workday 4, check_99a294d7202d_47 .workday 5, check_99a294d7202d_47 .workday 6, check_99a294d7202d_47 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第四十九条　违反本条例规定，未经许可擅自设置户外广告的，由城市管理部门责令限期拆除，没收违法所得，处一万元以上五万元以下罚款。
违反本条例规定，未经许可擅自设置临时户外广告的，由城市管理部门责令限期拆除，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99a294d7202d_49 := inBand 1000000 5000000
theorem rule_99a294d7202d_49 (fen : Nat) :
    check_99a294d7202d_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99a294d7202d_49 999999, check_99a294d7202d_49 1000000, check_99a294d7202d_49 5000000, check_99a294d7202d_49 5000001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十条　违反本条例规定，未按照许可的地点、位置、形式、规格等要求设置户外广告或者户外广告设置期限届满，未重新取得设置权又不拆除户外广告设施的，由城市管理部门责令限期拆除，没收违法所得，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_99a294d7202d_50 := inBand 1000000 3000000
theorem rule_99a294d7202d_50 (fen : Nat) :
    check_99a294d7202d_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_99a294d7202d_50 999999, check_99a294d7202d_50 1000000, check_99a294d7202d_50 3000000, check_99a294d7202d_50 3000001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十一条　违反本条例规定，伪造、出租、出借、涂改《户外广告设置许可证》的，由城市管理部门处一万元以上五万元以下罚款；情节严重的，吊销《户外广告设置许可证》；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99a294d7202d_51 := inBand 1000000 5000000
theorem rule_99a294d7202d_51 (fen : Nat) :
    check_99a294d7202d_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99a294d7202d_51 999999, check_99a294d7202d_51 1000000, check_99a294d7202d_51 5000000, check_99a294d7202d_51 5000001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十二条　违反本条例规定，转让户外广告设置权未按照规定办理变更登记手续的，由户外广告设置行政主管部门责令限期补办；逾期不补办的，吊销《户外广告设置许可证》，对转让人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_99a294d7202d_52 := inBand 100000 500000
theorem rule_99a294d7202d_52 (fen : Nat) :
    check_99a294d7202d_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_99a294d7202d_52 99999, check_99a294d7202d_52 100000, check_99a294d7202d_52 500000, check_99a294d7202d_52 500001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十三条　违反本条例规定，户外广告设置权人有下列情形之一的，由城市管理部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）违反设施技术规范设置户外广告的；
（二）将户外广告设施交不具有相应资质的单位或者个人施工的；
（三）未按照规定对户外广告设施工程质量进行竣工验收的；
（四）未按照规定对五平方米以上的户外广告设施进行安全检测或者未向户外广告设置行政主管部门提交检测报告的；
（五）未在限期内采取有效措施排除户外广告设施安全隐患的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_99a294d7202d_53 := inBand 1000000 3000000
theorem rule_99a294d7202d_53 (fen : Nat) :
    check_99a294d7202d_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_99a294d7202d_53 999999, check_99a294d7202d_53 1000000, check_99a294d7202d_53 3000000, check_99a294d7202d_53 3000001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十四条　违反本条例规定，未在五平方米以上的户外广告设施上标明《户外广告设置许可证》号或者户外广告设施空置超过二十日未发布公益广告的，由城市管理部门对设置权人责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_99a294d7202d_54 := inBand 100000 500000
theorem rule_99a294d7202d_54 (fen : Nat) :
    check_99a294d7202d_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_99a294d7202d_54 99999, check_99a294d7202d_54 100000, check_99a294d7202d_54 500000, check_99a294d7202d_54 500001) =
    (false, true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第五十五条　违反本条例规定，户外广告的文字、图案显示不全或者出现破损、污浊、褪色、变形等情况的，由城市管理部门责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_99a294d7202d_55 := inBand 5000 50000
theorem rule_99a294d7202d_55 (fen : Nat) :
    check_99a294d7202d_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_99a294d7202d_55 4999, check_99a294d7202d_55 5000, check_99a294d7202d_55 50000, check_99a294d7202d_55 50001) =
    (false, true, true, false) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第四十六条　违反本条例规定，根据监管职责由住建、城管、交通、水行政等部门责令改正，并按下列规定给予处罚：
（一）未按本条例第十二条第一款规定要求制定和报送扬尘污染防治方案的，对建设单位处以二千元以上一万元以下罚款；
（二）未按本条例第十三条、第十五条、第十九条、第二十条、第二十一条、第二十三条规定要求采取扬尘污染防治措施进行建设施工的，对建设单位处以二万元以上五万元以下罚款；拒不改正的，责令停工整治；
（三）未按本条例第十三条、第二十七条规定要求采取扬尘污染防治措施进行拆除施工的，对施工单位处以二万元以上五万元以下罚款；
（四）未按本条例第十七条规定采取密闭或者其他措施防止泄漏遗撒的，处以二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。泄漏、遗撒的，责令限期改正，给予警告，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_725e4391ea74_46 := inBand 200000 2000000
theorem rule_725e4391ea74_46 (fen : Nat) :
    check_725e4391ea74_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_725e4391ea74_46 199999, check_725e4391ea74_46 200000, check_725e4391ea74_46 2000000, check_725e4391ea74_46 2000001) =
    (false, true, true, false) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第四十七条　违反本条例规定，由城市管理综合执法主管部门责令改正，并按下列规定对施工单位给予处罚：
（一）违反本条例第三十条第一款规定，未按要求采取扬尘污染防治措施的，处以二万元以上五万元以下罚款；
（二）违反本条例第三十条第二款规定，未经城市管理综合执法主管部门批准未采取施工相应措施进行绿化作业的，处以二千元以上二万元以下罚款；
（三）违反本条例第三十一条规定，未按要求采取扬尘污染防治措施进行园林绿化作业的，处以二千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_725e4391ea74_47 := inBand 2000000 5000000
theorem rule_725e4391ea74_47 (fen : Nat) :
    check_725e4391ea74_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_725e4391ea74_47 1999999, check_725e4391ea74_47 2000000, check_725e4391ea74_47 5000000, check_725e4391ea74_47 5000001) =
    (false, true, true, false) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第四十八条　违反本条例第三十四条、第三十五条规定，未按要求采取扬尘污染防治措施的，根据监管职责由生态环境等部门按照职责责令改正，处以二万元以上五万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_725e4391ea74_48 := inBand 2000000 5000000
theorem rule_725e4391ea74_48 (fen : Nat) :
    check_725e4391ea74_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_725e4391ea74_48 1999999, check_725e4391ea74_48 2000000, check_725e4391ea74_48 5000000, check_725e4391ea74_48 5000001) =
    (false, true, true, false) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第四十九条　违反本条例第三十八条第二款规定，未设置除尘设施防治扬尘污染的，根据监管职责由资源规划主管部门、水行政主管部门责令改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_725e4391ea74_49 := inBand 1000000 10000000
theorem rule_725e4391ea74_49 (fen : Nat) :
    check_725e4391ea74_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_725e4391ea74_49 999999, check_725e4391ea74_49 1000000, check_725e4391ea74_49 10000000, check_725e4391ea74_49 10000001) =
    (false, true, true, false) := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文
第十七条　公众普遍关注并要求改革创新的事项，有下列情形之一的，有关单位负责人应当向公众作出解释和说明：
（一）未列入改革创新计划的；
（二）未及时制定改革创新方案的；
（三）改革创新方案未得到有效实施的。
任一情形 · 「公众普遍关注并要求改革创新的事项，有下列情形之一的，有关单位负责人应当向公众作出解释和说明：」
-/
def check_9d14d03d1de7_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9d14d03d1de7_17 (x1 x2 x3 : Bool) :
    check_9d14d03d1de7_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9d14d03d1de7_17, and_assoc]
example : (check_9d14d03d1de7_17 false false false, check_9d14d03d1de7_17 false false true, check_9d14d03d1de7_17 true false false) =
    (false, true, true) := by decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文
第十七条　有下列情形之一的，由建设行政管理部门责令改正，处一万元以上五万元以下罚款：
（一）违反本条例第九条规定，建设单位或者施工单位使用袋装水泥的；
（二）违反本条例第十二条规定，预拌混凝土和预拌砂浆生产企业、水泥制品生产企业未按照规定使用散装水泥的。
任一情形 · 「有下列情形之一的，由建设行政管理部门责令改正，处一万元以上五万元以下罚款：」
-/
def check_dda4074896c1_17 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dda4074896c1_17 (x1 x2 : Bool) :
    check_dda4074896c1_17 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dda4074896c1_17]
example : (check_dda4074896c1_17 false false, check_dda4074896c1_17 false true, check_dda4074896c1_17 true false) =
    (false, true, true) := by decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文
第二十条　违反本条例第十五条第三款规定，设计单位未按照工程建设强制性标准进行设计的，由建设行政管理部门责令改正，处十万元以上三十万元以下罚款。
违反本条例第十五条第四款规定，监理单位未履行职责的，由建设行政管理部门处一万元以上三万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_dda4074896c1_20 := inBand 10000000 30000000
theorem rule_dda4074896c1_20 (fen : Nat) :
    check_dda4074896c1_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_dda4074896c1_20 9999999, check_dda4074896c1_20 10000000, check_dda4074896c1_20 30000000, check_dda4074896c1_20 30000001) =
    (false, true, true, false) := by decide

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文
第十七条　本规定自2026年12月1日起施行。
施行日 · 「本规定自2026年12月1日起施行。」
-/
def check_6506d34250ff_17 := reached 20261201
theorem rule_6506d34250ff_17 (d : Nat) (h : check_6506d34250ff_17 d) (later : Nat) (le : d ≤ later) :
    check_6506d34250ff_17 later := reached_later h le
example : ¬ check_6506d34250ff_17 20261130 ∧ check_6506d34250ff_17 20261201 := by
  unfold check_6506d34250ff_17 reached
  decide

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文
第五十六条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_b941546247ee_56 := reached 20180901
theorem rule_b941546247ee_56 (d : Nat) (h : check_b941546247ee_56 d) (later : Nat) (le : d ≤ later) :
    check_b941546247ee_56 later := reached_later h le
example : ¬ check_b941546247ee_56 20180831 ∧ check_b941546247ee_56 20180901 := by
  unfold check_b941546247ee_56 reached
  decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第四十七条　景区管理机构应当统一管理景区范围内的商品销售、餐饮、住宿、演艺和其他经营活动，合理规划位置，规范管理制度。景区内经营者不得有下列行为：
（一）破坏景区景观、植被、地形地貌和旅游设施；
（二）擅自摆摊设点、流动经营、店外经营；
（三）擅自圈占观赏、拍摄位置并向旅游者收取费用；
（四）纠缠、诱骗、强迫或者变相强迫旅游者购物、接受付费服务；
（五）法律、法规禁止的其他行为。
禁止行为 · 「景区内经营者不得有下列行为：」
-/
def check_14146639e4df_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_14146639e4df_47 (x1 x2 x3 x4 x5 : Bool) :
    check_14146639e4df_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_14146639e4df_47, and_assoc]
example : (check_14146639e4df_47 false false false false false, check_14146639e4df_47 false false false false true, check_14146639e4df_47 true false false false false) =
    (false, true, true) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第七十一条　违反本条例第三十五条规定，未经许可从事旅行社业务的，由文化旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14146639e4df_71 := inBand 1000000 10000000
theorem rule_14146639e4df_71 (fen : Nat) :
    check_14146639e4df_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14146639e4df_71 999999, check_14146639e4df_71 1000000, check_14146639e4df_71 10000000, check_14146639e4df_71 10000001) =
    (false, true, true, false) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第七十三条　旅行社违反本条例第四十一条第二款、第三款规定，未向临时聘用导游全额支付包价旅游合同中载明的导游服务费用，或者要求导游垫付或者向导游收取任何费用的，由文化旅游主管部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_14146639e4df_73 := inBand 500000 5000000
theorem rule_14146639e4df_73 (fen : Nat) :
    check_14146639e4df_73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_14146639e4df_73 499999, check_14146639e4df_73 500000, check_14146639e4df_73 5000000, check_14146639e4df_73 5000001) =
    (false, true, true, false) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第七十四条　景区经营者违反本条例第四十四条第一款规定，由文化旅游主管部门或者市场监督管理部门责令改正，未公开、明码标价的，处五百元以上五千元以下罚款；强行出售联票、套票的，没收违法所得，并处违法所得一倍以上五倍以下罚款，没有违法所得的，处一万元以上十万元以下罚款。
景区经营者违反本条例第四十四条第二款规定，未依法对相关群体免费或者优惠开放，或者未公示减免票价的对象和标准的，由文化旅游主管部门或者市场监督管理部门责令改正，退还违法收取的费用，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_14146639e4df_74 := inBand 50000 500000
theorem rule_14146639e4df_74 (fen : Nat) :
    check_14146639e4df_74 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_14146639e4df_74 49999, check_14146639e4df_74 50000, check_14146639e4df_74 500000, check_14146639e4df_74 500001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第二十九条　停车工作主管部门应当定期根据道路交通状况、周边车辆停放需求等情况，会同公安机关交通管理部门对设置的道路路内停车泊位进行评估，并依据评估结果对道路路内停车泊位进行调整。
有下列情形之一的，应当调整或者撤销道路路内停车泊位，并向社会公告：
（一）道路交通状况发生变化，停车泊位已经影响行人、车辆正常通行；
（二）道路周边停车场已经能够满足车辆停放需求；
（三）城市基础设施或者其他公共设施建设需要；
（四）其他需要调整或者撤销的情形。
任一情形 · 「有下列情形之一的，应当调整或者撤销道路路内停车泊位，并向社会公告：」
-/
def check_e298ba20766e_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e298ba20766e_29 (x1 x2 x3 x4 : Bool) :
    check_e298ba20766e_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e298ba20766e_29, and_assoc]
example : (check_e298ba20766e_29 false false false false, check_e298ba20766e_29 false false false true, check_e298ba20766e_29 true false false false) =
    (false, true, true) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第三十五条　公共停车场、向社会提供经营服务的专用停车场的经营单位，应当自办理完相关手续之日起十五日内，持下列资料到所在辖区停车工作主管部门进行备案：
（一）营业执照；
（二）合法使用场地的材料；
（三）交通组织图，包括出入口、标志标线、停车泊位、交通设施设置等内容；
（四）经营、服务、安全管理制度；
（五）法律、法规规定的其他资料。
日数余量 · 「自办理完相关手续之日起十五日内」
-/
def check_e298ba20766e_35 := remaining .day 15
theorem rule_e298ba20766e_35 (used : Nat) :
    (∃ r : Int, check_e298ba20766e_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e298ba20766e_35 .day 14, check_e298ba20766e_35 .day 15, check_e298ba20766e_35 .day 16, check_e298ba20766e_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第五十九条　违反本条例第二十六条第三款规定，擅自设置道路路内停车泊位的，由公安机关交通管理部门责令限期改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_e298ba20766e_59 := inBand 20000 200000
theorem rule_e298ba20766e_59 (fen : Nat) :
    check_e298ba20766e_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e298ba20766e_59 19999, check_e298ba20766e_59 20000, check_e298ba20766e_59 200000, check_e298ba20766e_59 200001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第六十条　违反本条例第三十一条规定，在道路路内停车泊位上设置地桩、地锁等障碍或者以其他方式阻碍、影响道路路内停车泊位使用的，由公安机关交通管理部门或者城市管理部门责令限期改正，对单位处一千元以上二千元以下罚款，对个人处五百元罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_e298ba20766e_60 := inBand 100000 200000
theorem rule_e298ba20766e_60 (fen : Nat) :
    check_e298ba20766e_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_e298ba20766e_60 99999, check_e298ba20766e_60 100000, check_e298ba20766e_60 200000, check_e298ba20766e_60 200001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第六十一条　违反本条例第三十五条规定，公共停车场、向社会提供经营服务的专用停车场的经营单位未进行停车场备案的，由停车工作主管部门责令限期改正，逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e298ba20766e_61 := inBand 200000 500000
theorem rule_e298ba20766e_61 (fen : Nat) :
    check_e298ba20766e_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e298ba20766e_61 199999, check_e298ba20766e_61 200000, check_e298ba20766e_61 500000, check_e298ba20766e_61 500001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第六十二条　违反本条例第三十九条第一款规定，公共停车场、向社会提供经营服务的专用停车场的经营单位，未将停车信息纳入本市停车信息管理服务系统的，由停车工作主管部门责令限期改正，逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e298ba20766e_62 := inBand 200000 500000
theorem rule_e298ba20766e_62 (fen : Nat) :
    check_e298ba20766e_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e298ba20766e_62 199999, check_e298ba20766e_62 200000, check_e298ba20766e_62 500000, check_e298ba20766e_62 500001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第六十四条　违反本条例第五十一条第五项规定，占用、堵塞、封闭消防通道，妨碍消防车通行的，由消防救援机构对单位责令改正，处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e298ba20766e_64 := inBand 500000 5000000
theorem rule_e298ba20766e_64 (fen : Nat) :
    check_e298ba20766e_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e298ba20766e_64 499999, check_e298ba20766e_64 500000, check_e298ba20766e_64 5000000, check_e298ba20766e_64 5000001) =
    (false, true, true, false) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第三十四条　本市对非道路移动机械实行编码登记。
新购置的非道路移动机械，应当在购置之日起三十日内向所在地区县生态环境主管部门进行编码登记。
生态环境主管部门对完成信息登记的非道路移动机械按照统一编码规则发放环保标牌。
日数余量 · 「三十日内」
-/
def check_ae33cec9d551_34 := remaining .day 30
theorem rule_ae33cec9d551_34 (used : Nat) :
    (∃ r : Int, check_ae33cec9d551_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ae33cec9d551_34 .day 29, check_ae33cec9d551_34 .day 30, check_ae33cec9d551_34 .day 31, check_ae33cec9d551_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第四十九条　违反本条例第十七条规定，加油加气站、储油储气库和油罐车、气罐车等，未按照国家有关规定安装并正常使用油气回收装置的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ae33cec9d551_49 := inBand 2000000 20000000
theorem rule_ae33cec9d551_49 (fen : Nat) :
    check_ae33cec9d551_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ae33cec9d551_49 1999999, check_ae33cec9d551_49 2000000, check_ae33cec9d551_49 20000000, check_ae33cec9d551_49 20000001) =
    (false, true, true, false) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第五十条　违反本条例第二十三条第三项、第四十一条规定，机动车或者非道路移动机械排放检验机构出具虚假排放检验报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_ae33cec9d551_50 := inBand 10000000 50000000
theorem rule_ae33cec9d551_50 (fen : Nat) :
    check_ae33cec9d551_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ae33cec9d551_50 9999999, check_ae33cec9d551_50 10000000, check_ae33cec9d551_50 50000000, check_ae33cec9d551_50 50000001) =
    (false, true, true, false) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第五十三条　违反本条例第三十五条、第三十六条规定，非道路移动机械所有人或者使用人在编码登记中弄虚作假、未按照规定悬挂、粘贴或者喷涂环保标牌的，由生态环境主管部门责令改正，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_ae33cec9d551_53 := inBand 200000 500000
theorem rule_ae33cec9d551_53 (fen : Nat) :
    check_ae33cec9d551_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ae33cec9d551_53 199999, check_ae33cec9d551_53 200000, check_ae33cec9d551_53 500000, check_ae33cec9d551_53 500001) =
    (false, true, true, false) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第五十五条　违反本条例第四十四条规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境等主管部门处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_ae33cec9d551_55 := inBand 2000000 5000000
theorem rule_ae33cec9d551_55 (fen : Nat) :
    check_ae33cec9d551_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ae33cec9d551_55 1999999, check_ae33cec9d551_55 2000000, check_ae33cec9d551_55 5000000, check_ae33cec9d551_55 5000001) =
    (false, true, true, false) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第五十六条　违反本条例规定，以拒绝进入现场等方式拒不接受生态环境主管部门及其环境执法机构或者其他负有大气环境保护监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ae33cec9d551_56 := inBand 2000000 20000000
theorem rule_ae33cec9d551_56 (fen : Nat) :
    check_ae33cec9d551_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ae33cec9d551_56 1999999, check_ae33cec9d551_56 2000000, check_ae33cec9d551_56 20000000, check_ae33cec9d551_56 20000001) =
    (false, true, true, false) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第四十四条　镇人民政府、街道办事处、村民委员会、居民委员会，应当加强村镇设施、村容镇貌和环境卫生的管理。禁止任何单位和个人实施下列行为：
（一）随意倾倒垃圾、粪便、废料废渣，乱堆乱放柴草、建筑材料及其他杂物；
（二）向道路、公共场所抛撒杂物、排放污水；
（三）损坏或者随意砍伐道路两侧、公共场所的花草树木及其他绿化成果；
（四）侵占、损坏和擅自拆除军事、防汛、通信、邮电、电力、供水、蓄水、排水等设施。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_d93acc19c5bc_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d93acc19c5bc_44 (x1 x2 x3 x4 : Bool) :
    check_d93acc19c5bc_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d93acc19c5bc_44, and_assoc]
example : (check_d93acc19c5bc_44 false false false false, check_d93acc19c5bc_44 false false false true, check_d93acc19c5bc_44 true false false false) =
    (false, true, true) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第四十九条　违反本条例第四十四条第一项、第二项规定，由镇人民政府或者街道办事处责令改正，可以处五元以上五十元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_d93acc19c5bc_49 := inBand 500 5000
theorem rule_d93acc19c5bc_49 (fen : Nat) :
    check_d93acc19c5bc_49 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_d93acc19c5bc_49 499, check_d93acc19c5bc_49 500, check_d93acc19c5bc_49 5000, check_d93acc19c5bc_49 5001) =
    (false, true, true, false) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第五十条　违反本条例规定，损毁基础设施、公共设施的，由镇人民政府或者街道办事处责令改正，可以处一百元以上一千元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_d93acc19c5bc_50 := inBand 10000 100000
theorem rule_d93acc19c5bc_50 (fen : Nat) :
    check_d93acc19c5bc_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_d93acc19c5bc_50 9999, check_d93acc19c5bc_50 10000, check_d93acc19c5bc_50 100000, check_d93acc19c5bc_50 100001) =
    (false, true, true, false) := by decide

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文
第五条　公安机关交通管理部门扣押车辆时，应当制作并当场向当事人交付扣押决定书和清单，妥善保管被扣车辆。当事人应当在收到扣押决定书后三十日内到指定地点接受处理。公安机关交通管理部门处理后应当立即退还车辆。
当事人逾期不接受处理，公安机关交通管理部门应当及时发布公告。经公告三个月当事人仍不来接受处理的，公安机关交通管理部门对扣押的车辆依法处置。
日数余量 · 「三十日内」
-/
def check_997c5f3dffac_5 := remaining .day 30
theorem rule_997c5f3dffac_5 (used : Nat) :
    (∃ r : Int, check_997c5f3dffac_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_997c5f3dffac_5 .day 29, check_997c5f3dffac_5 .day 30, check_997c5f3dffac_5 .day 31, check_997c5f3dffac_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文
第十条　本规定自2020年9月1日起施行。
施行日 · 「本规定自2020年9月1日起施行。」
-/
def check_997c5f3dffac_10 := reached 20200901
theorem rule_997c5f3dffac_10 (d : Nat) (h : check_997c5f3dffac_10 d) (later : Nat) (le : d ≤ later) :
    check_997c5f3dffac_10 later := reached_later h le
example : ¬ check_997c5f3dffac_10 20200831 ∧ check_997c5f3dffac_10 20200901 := by
  unfold check_997c5f3dffac_10 reached
  decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十一条　违反本条例第九条规定，建设单位明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工，或者使用列入国家和省、市禁止使用目录的技术、工艺和产品的，由住房建设行政主管部门责令改正，处二十万元以上五十万元以下罚款。
违反本条例第九条规定，设计单位未按照民用建筑节能强制性标准进行设计，或者使用列入国家和省、市禁止使用目录的技术、工艺和产品的，由住房建设行政主管部门责令改正，处十万元以上三十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。
违反本条例第九条规定，施工单位未按照民用建筑节能强制性标准进行施工的，由住房建设行政主管部门责令改正，处民用建筑项目合同价款百分之二以上百分之四以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。
违反本条例第九条规定，施工单位使用列入国家和省、市禁止使用目录的技术、工艺和产品的，由住房建设行政主管部门责令改正，处十万元以上二十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。
违反本条例第九条规定，监理单位未按照民用建筑节能强制性标准实施监理的，由住房建设行政主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_954c46650cc6_51 := inBand 20000000 50000000
theorem rule_954c46650cc6_51 (fen : Nat) :
    check_954c46650cc6_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_954c46650cc6_51 19999999, check_954c46650cc6_51 20000000, check_954c46650cc6_51 50000000, check_954c46650cc6_51 50000001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十三条　违反本条例第十九条规定，建设单位有下列情形之一的，由住房建设行政主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）未向施工单位、监理单位提供施工图设计文件的；
（二）未在施工现场公示使用的节能技术、产品信息和节能措施的；
（三）未委托具有相应资质的建筑节能检测机构对进入施工现场的节能材料进行检测的。
违反本条例第十九条规定，建设单位对不符合民用建筑节能强制性标准的民用建筑项目出具竣工验收合格报告的，由住房建设行政主管部门责令改正，处民用建筑项目合同价款百分之二以上百分之四以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_954c46650cc6_53 := inBand 1000000 3000000
theorem rule_954c46650cc6_53 (fen : Nat) :
    check_954c46650cc6_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_954c46650cc6_53 999999, check_954c46650cc6_53 1000000, check_954c46650cc6_53 3000000, check_954c46650cc6_53 3000001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十四条　违反本条例第二十条规定，设计单位提供的施工图设计文件未包含建筑节能相关内容的，由住房建设行政主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_954c46650cc6_54 := inBand 10000000 30000000
theorem rule_954c46650cc6_54 (fen : Nat) :
    check_954c46650cc6_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_954c46650cc6_54 9999999, check_954c46650cc6_54 10000000, check_954c46650cc6_54 30000000, check_954c46650cc6_54 30000001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十五条　违反本条例第二十二条规定，施工单位使用未经查验或者查验不合格的节能材料、产品的，由住房建设行政主管部门责令限期改正；逾期未改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_954c46650cc6_55 := inBand 10000000 50000000
theorem rule_954c46650cc6_55 (fen : Nat) :
    check_954c46650cc6_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_954c46650cc6_55 9999999, check_954c46650cc6_55 10000000, check_954c46650cc6_55 50000000, check_954c46650cc6_55 50000001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十七条　违反本条例第二十四条规定，建设工程质量检测机构未按照建筑节能强制性标准进行检测的，由住房建设行政主管部门责令改正，处一万元以上三万元以下罚款。
违反本条例第二十四条规定，建设工程质量检测机构出具虚假检测报告的，由住房建设行政主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_954c46650cc6_57 := inBand 1000000 3000000
theorem rule_954c46650cc6_57 (fen : Nat) :
    check_954c46650cc6_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_954c46650cc6_57 999999, check_954c46650cc6_57 1000000, check_954c46650cc6_57 3000000, check_954c46650cc6_57 3000001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十八条　违反本条例第二十七条规定，房地产开发企业在销售商品房时，未公示建筑节能信息的，由住房建设行政主管部门责令限期改正；逾期未改正的，处三万元以上五万元以下罚款；对以上信息作虚假宣传的，由住房建设行政主管部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_954c46650cc6_58 := inBand 3000000 5000000
theorem rule_954c46650cc6_58 (fen : Nat) :
    check_954c46650cc6_58 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_954c46650cc6_58 2999999, check_954c46650cc6_58 3000000, check_954c46650cc6_58 5000000, check_954c46650cc6_58 5000001) =
    (false, true, true, false) := by decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文
第二十一条　有下列情形之一可能出现气象灾害的，应当实施人工影响天气作业：
（一）已出现干旱，预计旱情将会加重的；
（二）可能出现严重冰雹天气的；
（三）发生森林火灾或者长期处于高森林火险时段的；
（四）出现突发性公共污染事件的；
（五）其他需要实施人工影响天气作业的情形。
任一情形 · 「有下列情形之一可能出现气象灾害的，应当实施人工影响天气作业：」
-/
def check_d54a50f9525d_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d54a50f9525d_21 (x1 x2 x3 x4 x5 : Bool) :
    check_d54a50f9525d_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d54a50f9525d_21, and_assoc]
example : (check_d54a50f9525d_21 false false false false false, check_d54a50f9525d_21 false false false false true, check_d54a50f9525d_21 true false false false false) =
    (false, true, true) := by decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文
第三十条　违反本条例规定，侵占、破坏或者擅自移动气象灾害防御设施的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者未采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对违法单位处1万元以上5万元以下罚款，对违法个人处100元以上1000元以下罚款；造成损害的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d54a50f9525d_30 := inBand 1000000 5000000
theorem rule_d54a50f9525d_30 (fen : Nat) :
    check_d54a50f9525d_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d54a50f9525d_30 999999, check_d54a50f9525d_30 1000000, check_d54a50f9525d_30 5000000, check_d54a50f9525d_30 5000001) =
    (false, true, true, false) := by decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文
第三十三条　违反本条例规定，有下列情形之一的，由气象主管机构给予警告、责令限期改正、没收违法所得；拒不改正的，处5000元以上3万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按规定设计、安装防雷装置的；
（二）设计、安装的防雷装置不符合技术规范（标准）要求的；
（三）安装的防雷装置未按照国家规定进行设计审核或竣工验收的；
（四）防雷装置未按规定进行定期检测或者检测不合格又拒不整改的。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_d54a50f9525d_33 := inBand 500000 3000000
theorem rule_d54a50f9525d_33 (fen : Nat) :
    check_d54a50f9525d_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d54a50f9525d_33 499999, check_d54a50f9525d_33 500000, check_d54a50f9525d_33 3000000, check_d54a50f9525d_33 3000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第五十九条　违反本条例第十三条、第十七条、第二十条第五项或者第三十一条第二款规定，有下列行为之一的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的；
（二）未依法取得排污许可证排放水污染物的；
（三）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的；
（四）未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_13c7196527c7_59 := inBand 10000000 100000000
theorem rule_13c7196527c7_59 (fen : Nat) :
    check_13c7196527c7_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_13c7196527c7_59 9999999, check_13c7196527c7_59 10000000, check_13c7196527c7_59 100000000, check_13c7196527c7_59 100000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十一条　违反本条例第十八条或者第三十二条规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治：
（一）未按照规定对所排放的水污染物自行监测，或者未保存原始监测记录的；
（二）未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的；
（三）未按照规定对有毒有害水污染物的排污口和周边环境进行监测，或者未公开有毒有害水污染物信息的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_13c7196527c7_61 := inBand 2000000 20000000
theorem rule_13c7196527c7_61 (fen : Nat) :
    check_13c7196527c7_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_13c7196527c7_61 1999999, check_13c7196527c7_61 2000000, check_13c7196527c7_61 20000000, check_13c7196527c7_61 20000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十二条　违反本条例第十九条第二款、第三款或者第二十条规定的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
有第十九条第二款、第三款、第二十条第二项、第三项和第七项行为之一的，处二万元以上二十万元以下的罚款；有第二十条第一项、第四项、第六项和第八项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_13c7196527c7_62 := inBand 2000000 20000000
theorem rule_13c7196527c7_62 (fen : Nat) :
    check_13c7196527c7_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_13c7196527c7_62 1999999, check_13c7196527c7_62 2000000, check_13c7196527c7_62 20000000, check_13c7196527c7_62 20000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十六条　违反本条例第三十七条第三款规定，在雨水、污水分流地区将污水排入雨水管网的，由城镇排水管理部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_13c7196527c7_66 := inBand 10000000 20000000
theorem rule_13c7196527c7_66 (fen : Nat) :
    check_13c7196527c7_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_13c7196527c7_66 9999999, check_13c7196527c7_66 10000000, check_13c7196527c7_66 20000000, check_13c7196527c7_66 20000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十七条　违反本条例第三十八条第二款规定，城镇污水集中处理设施的运营单位或者污泥处理处置单位对产生的污泥以及处理处置后的污泥的去向、用途、用量等未进行跟踪、记录的，或者处理处置后的污泥不符合国家有关标准的，由城市污水处理管理部门责令限期采取治理措施，给予警告；造成严重后果的，处十万元以上二十万元以下罚款；逾期不采取治理措施的，城市污水处理管理部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
违反本条例第三十八条第三款规定，擅自倾倒、堆放、丢弃、遗撒污泥的，由城市污水处理管理部门责令停止违法行为，限期采取治理措施，给予警告；造成严重后果的，对单位处十万元以上五十万元以下罚款，对个人处二万元以上十万元以下罚款；逾期不采取治理措施的，城市污水处理管理部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_13c7196527c7_67 := inBand 10000000 20000000
theorem rule_13c7196527c7_67 (fen : Nat) :
    check_13c7196527c7_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_13c7196527c7_67 9999999, check_13c7196527c7_67 10000000, check_13c7196527c7_67 20000000, check_13c7196527c7_67 20000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十八条　违反本条例第四十一条或者第四十二条规定，城镇污水集中处理设施的运营单位擅自停运城镇污水集中处理设施，未按照规定事先报告或者采取应急处理措施的，由城市污水处理管理部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_13c7196527c7_68 := inBand 10000000 50000000
theorem rule_13c7196527c7_68 (fen : Nat) :
    check_13c7196527c7_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_13c7196527c7_68 9999999, check_13c7196527c7_68 10000000, check_13c7196527c7_68 50000000, check_13c7196527c7_68 50000001) =
    (false, true, true, false) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第十六条　流动人口离开户籍所在地前，应当持合法的婚姻、身份证件及所在单位或者村民委员会、社区居民委员会开具的生育证明材料，到镇人民政府、街道办事处申请办理流动人口婚育证明。镇人民政府、街道办事处应当自接到申请之日起三日内审核办理。
日数余量 · 「自接到申请之日起三日内」
-/
def check_4c967de3368c_16 := remaining .day 3
theorem rule_4c967de3368c_16 (used : Nat) :
    (∃ r : Int, check_4c967de3368c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4c967de3368c_16 .day 2, check_4c967de3368c_16 .day 3, check_4c967de3368c_16 .day 4, check_4c967de3368c_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第二十一条　公安、工商、人力资源和社会保障、民政、教育、建设、房管等有关行政管理部门在为流动人口办理有关手续时，应当按照规定查验婚育证明，对无婚育证明的，应当在查验后五日内向流动人口现居住地镇人民政府、街道办事处通报。
日数余量 · 「五日内」
-/
def check_4c967de3368c_21 := remaining .day 5
theorem rule_4c967de3368c_21 (used : Nat) :
    (∃ r : Int, check_4c967de3368c_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4c967de3368c_21 .day 4, check_4c967de3368c_21 .day 5, check_4c967de3368c_21 .day 6, check_4c967de3368c_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第二十三条　外来承包、施工、经营的单位应当自到达现所在地之日起十五日内与现所在地镇人民政府、街道办事处签订计划生育管理责任书。
日数余量 · 「自到达现所在地之日起十五日内」
-/
def check_4c967de3368c_23 := remaining .day 15
theorem rule_4c967de3368c_23 (used : Nat) :
    (∃ r : Int, check_4c967de3368c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4c967de3368c_23 .day 14, check_4c967de3368c_23 .day 15, check_4c967de3368c_23 .day 16, check_4c967de3368c_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第二十四条　计划生育技术服务机构或者从事计划生育技术服务的医疗、保健机构在为流动人口孕妇和产妇进行孕期检查及住院分娩时，应当要求其出示并登记生育证明和婚育证明，对无生育证明和婚育证明的，应当予以登记，并在五日内向所在区县卫生计生行政管理部门报告。
日数余量 · 「五日内」
-/
def check_4c967de3368c_24 := remaining .day 5
theorem rule_4c967de3368c_24 (used : Nat) :
    (∃ r : Int, check_4c967de3368c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4c967de3368c_24 .day 4, check_4c967de3368c_24 .day 5, check_4c967de3368c_24 .day 6, check_4c967de3368c_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第三十条　卫生计生行政管理部门、镇人民政府、街道办事处及其工作人员，有下列情形之一的，由上级主管机关责令改正，情节严重的给予通报批评，对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）无正当理由拒绝或者拖延办理婚育证明、生育审批手续的；
（二）办理婚育证明时乱收费用的；
（三）提供虚假的已婚流动人口避孕节育情况的；
（四）出具假婚育证明的。
任一情形 · 「卫生计生行政管理部门、镇人民政府、街道办事处及其工作人员，有下列情形之一的，由上级主管机关责令改正，情节严重的给予通报批评，对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_4c967de3368c_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4c967de3368c_30 (x1 x2 x3 x4 : Bool) :
    check_4c967de3368c_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4c967de3368c_30, and_assoc]
example : (check_4c967de3368c_30 false false false false, check_4c967de3368c_30 false false false true, check_4c967de3368c_30 true false false false) =
    (false, true, true) := by decide

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文
第十六条　委托人对价格认证中心价格鉴证结论有异议的，在接到价格鉴证结论书之日起5个工作日内，可退回被委托的价格认证中心补充鉴证或重新鉴证，也可委托上一级价格认证中心复核裁定；受理复核裁定的价格认证中心应按规定作出复核裁定结论。
工作日数余量 · 「5个工作日内」
-/
def check_c82fa09f88f7_16 := remaining .workday 5
theorem rule_c82fa09f88f7_16 (used : Nat) :
    (∃ r : Int, check_c82fa09f88f7_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c82fa09f88f7_16 .workday 4, check_c82fa09f88f7_16 .workday 5, check_c82fa09f88f7_16 .workday 6, check_c82fa09f88f7_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第三十四条　禁止在湿地保护范围内实施下列行为：
（一）围垦、填埋湿地；
（二）擅自挖塘、取土、采砂、采石、采矿、烧荒；
（三）破坏野生动物栖息地及水生动物洄游通道；
（四）猎捕、杀害野生禽鸟，采集野生植物，捡拾鸟卵或者采用投毒、撒网、电击等灭绝性方式捕捞鱼类及其他水生生物；
（五）擅自引进外来物种；
（六）擅自抽取、排放湿地蓄水或者截断湿地水源；
（七）投放有毒有害物质、倾倒废弃物或者排放未经处理的污水；
（八）破坏湿地保护监测设施设备；
（九）其他破坏湿地的行为。
禁止行为 · 「禁止在湿地保护范围内实施下列行为：」
-/
def check_216763adea20_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_216763adea20_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_216763adea20_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_216763adea20_34, and_assoc]
example : (check_216763adea20_34 false false false false false false false false false, check_216763adea20_34 false false false false false false false false true, check_216763adea20_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第四十六条　任何单位和个人都有权检举破坏、侵占湿地的行为。
湿地保护行政主管部门应当建立监督举报制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。
工作日数余量 · 「十个工作日内」
-/
def check_216763adea20_46 := remaining .workday 10
theorem rule_216763adea20_46 (used : Nat) :
    (∃ r : Int, check_216763adea20_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_216763adea20_46 .workday 9, check_216763adea20_46 .workday 10, check_216763adea20_46 .workday 11, check_216763adea20_46 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十条　违反本条例第二十一条第二款规定，擅自涂改、掩埋、移动、损毁或者破坏湿地保护界标的，由湿地所在地的区县湿地保护行政主管部门责令限期改正，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_216763adea20_50 := inBand 50000 200000
theorem rule_216763adea20_50 (fen : Nat) :
    check_216763adea20_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_216763adea20_50 49999, check_216763adea20_50 50000, check_216763adea20_50 200000, check_216763adea20_50 200001) =
    (false, true, true, false) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十二条　违反本条例第三十四条规定，有下列行为之一的，由湿地保护行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并按照下列规定予以处罚：
（一）在湿地范围内开（围）垦、烧荒，或者擅自填埋自然湿地的，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款；
（二）排干自然湿地或者永久性截断自然湿地水源的，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款；
（三）破坏野生动物栖息地及水生动物洄游通道的，处恢复原状所需费用一倍以上三倍以下罚款；
（四）擅自捡拾鸟卵的，处一百元以上五百元以下罚款；
（五）擅自引进或者放生外来物种的，依照《中华人民共和国生物安全法》等有关法律法规的规定处理、处罚；
（六）破坏湿地保护监测设施设备的，处损失金额的一倍以上三倍以下罚款。
任一情形 · 「违反本条例第三十四条规定，有下列行为之一的，由湿地保护行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并按照下列规定予以处罚：」
-/
def check_216763adea20_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_216763adea20_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_216763adea20_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_216763adea20_52, and_assoc]
example : (check_216763adea20_52 false false false false false false, check_216763adea20_52 false false false false false true, check_216763adea20_52 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十三条　违反本条例第三十五条规定，擅自在湿地内建造与湿地保护无关的建筑物、构筑物和围坝、道路及其他交通设施、标牌的，责令停止违法行为，限期恢复原状，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_216763adea20_53 := inBand 2000000 20000000
theorem rule_216763adea20_53 (fen : Nat) :
    check_216763adea20_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_216763adea20_53 1999999, check_216763adea20_53 2000000, check_216763adea20_53 20000000, check_216763adea20_53 20000001) =
    (false, true, true, false) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十四条　违反本条例规定，建设项目擅自占用国家重要湿地的，由湿地保护行政主管部门责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，并按照违法占用湿地的面积，处每平方米一千元以上一万元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_216763adea20_54 := inBand 100000 1000000
theorem rule_216763adea20_54 (fen : Nat) :
    check_216763adea20_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_216763adea20_54 99999, check_216763adea20_54 100000, check_216763adea20_54 1000000, check_216763adea20_54 1000001) =
    (false, true, true, false) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十五条　建设项目占用重要湿地，未依照本条例第四十二条规定恢复、重建的，由湿地保护行政主管部门责令限期恢复、重建湿地；逾期未改正的，由湿地保护行政主管部门委托他人代为履行，所需费用由违法行为人承担，并按照占用湿地的面积，处每平方米五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_216763adea20_55 := inBand 50000 200000
theorem rule_216763adea20_55 (fen : Nat) :
    check_216763adea20_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_216763adea20_55 49999, check_216763adea20_55 50000, check_216763adea20_55 200000, check_216763adea20_55 200001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第十二条　燃气设施工程竣工后，建设单位应当在竣工验收合格后十五日内，将竣工验收报告和有关部门出具的验收合格文件，报所在地燃气行政主管部门备案。
燃气设施工程未经验收或者验收不合格的，不得交付使用。
日数余量 · 「十五日内」
-/
def check_4e370f67cd8c_12 := remaining .day 15
theorem rule_4e370f67cd8c_12 (used : Nat) :
    (∃ r : Int, check_4e370f67cd8c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4e370f67cd8c_12 .day 14, check_4e370f67cd8c_12 .day 15, check_4e370f67cd8c_12 .day 16, check_4e370f67cd8c_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第十七条　从事燃气经营的企业应当具备下列条件：
（一）符合燃气发展规划；
（二）有固定的、符合安全规定的经营场所；
（三）有符合国家标准的燃气气源和燃气设施；
（四）有具备国家规定相应资格的专业管理人员和技术人员；
（五）有健全的管理制度、安全责任制度和事故应急救援预案；
（六）有与经营规模相适应的抢险抢修人员和设备；
（七）法律法规规定的其他条件。
全部条件 · 「从事燃气经营的企业应当具备下列条件：」
-/
def check_4e370f67cd8c_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_4e370f67cd8c_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4e370f67cd8c_17 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_4e370f67cd8c_17, and_assoc]
example : (check_4e370f67cd8c_17 true true true true true true true, check_4e370f67cd8c_17 true true true true true true false, check_4e370f67cd8c_17 false true true true true true true) =
    (true, false, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第十九条　燃气经营企业在设立瓶装液化气供应站点时，还应当符合下列条件：
（一）供应站点总储量不应大于十立方米；
（二）建筑耐火要求不低于二级，不得用可燃材料装修，电器、照明设施按防爆要求设置；
（三）瓶库面积不少于十五平方米，不得存放其他物品，保持通风，有足够的泄压面积；
（四）瓶库为相对独立的非住宅建筑，与居民住宅的距离不少于十米，与重要公共建筑的距离不少于二十米；
（五）配有相适应的消防器材；
（六）法律法规规定的其他条件。
全部条件 · 「燃气经营企业在设立瓶装液化气供应站点时，还应当符合下列条件：」
-/
def check_4e370f67cd8c_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_4e370f67cd8c_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4e370f67cd8c_19 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_4e370f67cd8c_19, and_assoc]
example : (check_4e370f67cd8c_19 true true true true true true, check_4e370f67cd8c_19 true true true true true false, check_4e370f67cd8c_19 false true true true true true) =
    (true, false, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第三十一条　本市范围内建设工程开工前，建设单位或者施工单位应当到管道燃气经营企业查明地下燃气设施的相关情况，管道燃气经营企业应当在三日内给予书面答复。
建设工程施工可能影响燃气设施安全的，建设单位应当会同施工单位与燃气经营企业共同制定燃气设施保护方案，采取相应的安全保护措施，确保燃气设施运行安全；燃气经营企业应当派专业人员进行现场指导。
因建设工程施工需要改装、迁移或者拆除燃气设施的，建设单位应当会同燃气经营企业制定施工方案，由具备燃气设施工程施工资质的企业进行施工。
日数余量 · 「三日内」
-/
def check_4e370f67cd8c_31 := remaining .day 3
theorem rule_4e370f67cd8c_31 (used : Nat) :
    (∃ r : Int, check_4e370f67cd8c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4e370f67cd8c_31 .day 2, check_4e370f67cd8c_31 .day 3, check_4e370f67cd8c_31 .day 4, check_4e370f67cd8c_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第四十一条　燃气用户应当遵守安全用气规定，并禁止下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源适配要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）擅自对气瓶瓶体进行焊接和更改气瓶的钢印或者颜色标记；
（七）使用超期未检或者已报废的气瓶；
（八）将气瓶内的气体向其他气瓶倒装或者直接由罐车对气瓶进行充装；
（九）自行处理气瓶内的残液；
（十）其他法律法规禁止的行为。
禁止行为 · 「燃气用户应当遵守安全用气规定，并禁止下列行为：」
-/
def check_4e370f67cd8c_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4e370f67cd8c_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4e370f67cd8c_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4e370f67cd8c_41, and_assoc]
example : (check_4e370f67cd8c_41 false false false false false false false false false false, check_4e370f67cd8c_41 false false false false false false false false false true, check_4e370f67cd8c_41 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十一条　燃气经营企业违反本条例第十五条规定，未取得燃气经营许可证擅自从事燃气经营活动的，责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得。
燃气经营企业未按照燃气经营许可证的规定从事经营活动的，责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得，情节严重的，吊销燃气经营许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_4e370f67cd8c_51 := inBand 5000000 50000000
theorem rule_4e370f67cd8c_51 (fen : Nat) :
    check_4e370f67cd8c_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4e370f67cd8c_51 4999999, check_4e370f67cd8c_51 5000000, check_4e370f67cd8c_51 50000000, check_4e370f67cd8c_51 50000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十四条　燃气经营企业违反本条例第二十二条规定，未向燃气用户发放安全用气手册，进行安全用气知识宣传和技术指导的，责令改正，可处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4e370f67cd8c_54 := inBand 500000 2000000
theorem rule_4e370f67cd8c_54 (fen : Nat) :
    check_4e370f67cd8c_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4e370f67cd8c_54 499999, check_4e370f67cd8c_54 500000, check_4e370f67cd8c_54 2000000, check_4e370f67cd8c_54 2000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十五条　违反本条例第二十八条第二款第一项规定，在燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，依照有关城乡规划的法律、行政法规的规定进行处罚。
违反本条例第二十八条第二款第二项至第六项规定，在燃气设施保护范围内从事危及燃气设施安全活动的，责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，责任人依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4e370f67cd8c_55 := inBand 5000000 10000000
theorem rule_4e370f67cd8c_55 (fen : Nat) :
    check_4e370f67cd8c_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4e370f67cd8c_55 4999999, check_4e370f67cd8c_55 5000000, check_4e370f67cd8c_55 10000000, check_4e370f67cd8c_55 10000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十六条　违反本条例第二十九条第二款规定，侵占、毁损、擅自拆除、移动燃气设施或者擅自改动燃气设施的，责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志的，责令限期改正，恢复原状，可以处五千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4e370f67cd8c_56 := inBand 5000000 10000000
theorem rule_4e370f67cd8c_56 (fen : Nat) :
    check_4e370f67cd8c_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4e370f67cd8c_56 4999999, check_4e370f67cd8c_56 5000000, check_4e370f67cd8c_56 10000000, check_4e370f67cd8c_56 10000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十七条　燃气经营企业违反本条例第三十条规定，未按照技术规范确定的时限对燃气输配管网进行安全评估的，给予警告，责令限期改正；拒不改正的，处五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_4e370f67cd8c_57 := inBand 5000000 30000000
theorem rule_4e370f67cd8c_57 (fen : Nat) :
    check_4e370f67cd8c_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_4e370f67cd8c_57 4999999, check_4e370f67cd8c_57 5000000, check_4e370f67cd8c_57 30000000, check_4e370f67cd8c_57 30000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十八条　燃气燃烧器具经营者违反本条例第三十四条规定，销售未经检测或者经检测不符合燃气适配性要求的燃气器具的，责令停止销售，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4e370f67cd8c_58 := inBand 200000 2000000
theorem rule_4e370f67cd8c_58 (fen : Nat) :
    check_4e370f67cd8c_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4e370f67cd8c_58 199999, check_4e370f67cd8c_58 200000, check_4e370f67cd8c_58 2000000, check_4e370f67cd8c_58 2000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十九条　燃气经营企业、单位燃气用户违反本条例第三十九条规定，未安装自动切断装置或者安装后不能正常运行的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
燃气经营企业、单位燃气用户违反本条例第三十九条规定，使用燃气未安装燃气泄漏报警装置或者安装后不能正常运行的，责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4e370f67cd8c_59 := inBand 500000 5000000
theorem rule_4e370f67cd8c_59 (fen : Nat) :
    check_4e370f67cd8c_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4e370f67cd8c_59 499999, check_4e370f67cd8c_59 500000, check_4e370f67cd8c_59 5000000, check_4e370f67cd8c_59 5000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第六十条　燃气用户违反本条例第四十一条第一项至第五项规定的，责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第四十一条第六项至第九项规定的，责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4e370f67cd8c_60 := inBand 50000 200000
theorem rule_4e370f67cd8c_60 (fen : Nat) :
    check_4e370f67cd8c_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4e370f67cd8c_60 49999, check_4e370f67cd8c_60 50000, check_4e370f67cd8c_60 200000, check_4e370f67cd8c_60 200001) =
    (false, true, true, false) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第十条　物业管理区域符合下列条件之一的，可以召开首次业主大会会议：
（一）房屋出售并交付使用的建筑面积达到物业管理区域建筑物总面积百分之五十以上的；
（二）首套房屋出售并交付使用满两年且房屋出售并交付使用的建筑面积达到物业管理区域建筑物总面积百分之二十以上的。
物业管理区域符合前款条件的，建设单位应当在三十日内书面告知物业所在地的区县物业管理行政主管部门和街道办事处、镇人民政府或者开发区管理委员会，报送筹备首次业主大会会议所需资料，并在物业管理区域内公告。街道办事处、镇人民政府或者开发区管理委员会应当自收到书面告知之日起六十日内，组织成立业主大会筹备组。
建设单位未及时履行告知义务和报送资料的，物业管理区域内二十名以上业主可以向街道办事处、镇人民政府或者开发区管理委员会提出成立业主大会的申请，街道办事处、镇人民政府或者开发区管理委员会应当在三十日内予以核实，符合条件的，组织成立业主大会筹备组。
日数余量 · 「自收到书面告知之日起六十日内」
-/
def check_299bd6a0a564_10 := remaining .day 60
theorem rule_299bd6a0a564_10 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_299bd6a0a564_10 .day 59, check_299bd6a0a564_10 .day 60, check_299bd6a0a564_10 .day 61, check_299bd6a0a564_10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第十二条　业主大会筹备组由业主代表、建设单位、街道办事处、镇人民政府或者开发区管理委员会、社区党组织、居民委员会等代表组成。筹备组人数应当为单数，其中业主代表人数不低于筹备组人数的二分之一。街道办事处、镇人民政府或者开发区管理委员会应当书面通知建设单位参加筹备工作。建设单位应当履行参加业主大会筹备组职责。
筹备组组长由街道办事处、镇人民政府或者开发区管理委员会工作人员担任。
街道办事处、镇人民政府或者开发区管理委员会应当制定业主代表推选办法，明确任职条件、名额分配方式、推选程序，并组织推选业主代表。
筹备组成员名单应当自筹备组成立之日起七日内在物业管理区域内显著位置公告，公告时间不少于七日。
筹备组正式开展筹备工作前，区县物业管理行政主管部门或者开发区管理委员会应当对筹备组成员进行物业管理相关知识培训。
日数余量 · 「自筹备组成立之日起七日内」
-/
def check_299bd6a0a564_12 := remaining .day 7
theorem rule_299bd6a0a564_12 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_299bd6a0a564_12 .day 6, check_299bd6a0a564_12 .day 7, check_299bd6a0a564_12 .day 8, check_299bd6a0a564_12 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第十四条　业主大会筹备组应当自成立之日起九十日内，组织召开首次业主大会会议。因特殊情况未能在九十日内组织召开首次业主大会会议的，可以延长三十日。
业主大会筹备组应当自业主委员会选举产生之日起七日内，向业主委员会移交筹备期间的全部资料后解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_299bd6a0a564_14 := remaining .day 90
theorem rule_299bd6a0a564_14 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_299bd6a0a564_14 .day 89, check_299bd6a0a564_14 .day 90, check_299bd6a0a564_14 .day 91, check_299bd6a0a564_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二十五条　业主委员会应当自选举产生之日起三十日内，持下列资料向物业所在地街道办事处、镇人民政府及区县物业管理行政主管部门备案；开发区范围内的，向开发区管理委员会备案：
（一）管理规约、业主大会议事规则；
（二）业主大会会议记录和会议决定；
（三）业主委员会组成人员的基本情况。
区县物业管理行政主管部门或者开发区管理委员会应当自收到上述材料后五个工作日内发出备案回执。业主委员会持备案回执，向公安机关申请刻制业主大会印章和业主委员会印章，并在物业管理区域内显著位置公告备案情况。
备案事项发生变更的，业主委员会应当自变更之日起十五日内书面报告备案单位，并在物业管理区域内显著位置公告。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_299bd6a0a564_25 := remaining .day 30
theorem rule_299bd6a0a564_25 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_299bd6a0a564_25 .day 29, check_299bd6a0a564_25 .day 30, check_299bd6a0a564_25 .day 31, check_299bd6a0a564_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二十八条　业主委员会不得有下列行为：
（一）拒不执行业主大会决定；
（二）转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（三）擅自使用业主大会印章；
（四）打击、报复、诽谤、陷害投诉人、举报人；
（五）未经业主依法选聘，与物业服务企业签订物业服务合同；
（六）擅自动用住宅专项维修资金、业主共有收益，侵占业主共有财产；
（七）违反法律法规规定或者超越业主大会赋予的职权，侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会不得有下列行为：」
-/
def check_299bd6a0a564_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_299bd6a0a564_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_299bd6a0a564_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_299bd6a0a564_28, and_assoc]
example : (check_299bd6a0a564_28 false false false false false false false, check_299bd6a0a564_28 false false false false false false true, check_299bd6a0a564_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二十九条　业主委员会会议应当作书面记录并存档。业主委员会会议作出的决定，应当经出席会议的组成人员签名后加盖业主委员会印章，并自作出决定之日起三日内在物业管理区域内显著位置公告。
业主委员会主任、副主任无正当理由不依法召集业主委员会会议的，由物业所在地街道办事处、镇人民政府或者开发区管理委员会指定其他委员召集业主委员会会议。
日数余量 · 「自作出决定之日起三日内」
-/
def check_299bd6a0a564_29 := remaining .day 3
theorem rule_299bd6a0a564_29 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_299bd6a0a564_29 .day 2, check_299bd6a0a564_29 .day 3, check_299bd6a0a564_29 .day 4, check_299bd6a0a564_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第三十二条　业主委员会应当自任期届满之日起十日内，在街道办事处、镇人民政府或者开发区管理委员会指导和监督下，将保管的档案资料、印章及其他属于全体业主共有的财物移交新一届业主委员会；未完成换届选举的，移交给物业所在地街道办事处、镇人民政府或者开发区管理委员会代管。街道办事处、镇人民政府或者开发区管理委员会在新一届业主委员会选举产生并办理备案手续后十日内，将其保管的档案资料、印章及财物移交新一届业主委员会。
业主委员会组成人员资格在任期内提前终止的，应当在终止之日起三日内向本届业主委员会移交由其保管的前款所列档案资料、印章及财物。业主委员会组成人员决定集体辞职的，应当将其保管的前款所列档案资料、印章及财物移交给物业所在地街道办事处、镇人民政府或者开发区管理委员会代管。
不按时移交本条第一款、第二款所述档案资料、印章及财物的，街道办事处、镇人民政府或者开发区管理委员会应当责令交回；造成损失的，依法承担赔偿责任。
日数余量 · 「自任期届满之日起十日内」
-/
def check_299bd6a0a564_32 := remaining .day 10
theorem rule_299bd6a0a564_32 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_299bd6a0a564_32 .day 9, check_299bd6a0a564_32 .day 10, check_299bd6a0a564_32 .day 11, check_299bd6a0a564_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第三十三条　住宅小区有下列情形之一的，可以成立物业管理委员会作为临时机构，代行业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经物业所在地街道办事处、镇人民政府或者开发区管理委员会指导两次后仍不能成立的；
（三）业主委员会不履行职责达一年以上、无法正常开展工作，需要调整或者重新选举业主委员会，经物业所在地街道办事处、镇人民政府或者开发区管理委员会指导两次后仍不能选举产生新一届业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，可以成立物业管理委员会作为临时机构，代行业主委员会职责：」
-/
def check_299bd6a0a564_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_299bd6a0a564_33 (x1 x2 x3 : Bool) :
    check_299bd6a0a564_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_299bd6a0a564_33, and_assoc]
example : (check_299bd6a0a564_33 false false false, check_299bd6a0a564_33 false false true, check_299bd6a0a564_33 true false false) =
    (false, true, true) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第三十五条　自物业管理委员会成立之日起十日内，街道办事处、镇人民政府应当将成立情况书面告知物业所在地的区县物业管理行政主管部门；开发区管理委员会应当将成立情况书面告知市物业管理行政主管部门。
物业管理行政主管部门应当加强对物业管理委员会的指导和监督。
日数余量 · 「自物业管理委员会成立之日起十日内」
-/
def check_299bd6a0a564_35 := remaining .day 10
theorem rule_299bd6a0a564_35 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_299bd6a0a564_35 .day 9, check_299bd6a0a564_35 .day 10, check_299bd6a0a564_35 .day 11, check_299bd6a0a564_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第三十六条　物业管理委员会应当依法履行职责，就物业共同管理事项征求全体业主意见，形成业主共同决定。
业主委员会已经选举成立，或者因物业管理区域调整、房屋灭失等原因物业管理委员会无存续必要的，街道办事处、镇人民政府或者开发区管理委员会应当在该事由发生之日起三十日内解散物业管理委员会，并在物业管理区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_299bd6a0a564_36 := remaining .day 30
theorem rule_299bd6a0a564_36 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_299bd6a0a564_36 .day 29, check_299bd6a0a564_36 .day 30, check_299bd6a0a564_36 .day 31, check_299bd6a0a564_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第四十一条　业主认为业主大会、业主委员会作出的决定违反法律法规规定的，可以向街道办事处、镇人民政府或者开发区管理委员会书面提出撤销申请；业主认为物业管理委员会作出的决定违反法律法规规定的，可以向市、区县物业管理行政主管部门书面提出撤销申请。
受理申请的单位应当在十五个工作日内将审查结果书面告知申请人；业主大会、业主委员会、物业管理委员会作出的决定违反法律法规的，应当责令其限期改正，逾期不改正的，应当撤销其决定并通告全体业主。
工作日数余量 · 「十五个工作日内」
-/
def check_299bd6a0a564_41 := remaining .workday 15
theorem rule_299bd6a0a564_41 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_299bd6a0a564_41 .workday 14, check_299bd6a0a564_41 .workday 15, check_299bd6a0a564_41 .workday 16, check_299bd6a0a564_41 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第四十三条　新建建设项目拟实行物业管理的，建设单位应当在申请办理建设工程规划许可证的同时，持建设项目规划设计方案向物业所在地的区县物业管理行政主管部门或者开发区管理委员会提出划分物业管理区域的申请。
区县物业管理行政主管部门或者开发区管理委员会应当自受理之日起三十日内，根据建设项目规划设计方案，向建设单位出具物业管理区域划分决定。区县物业管理行政主管部门划分物业管理区域前应当征求物业所在地街道办事处、镇人民政府的意见。
日数余量 · 「自受理之日起三十日内」
-/
def check_299bd6a0a564_43 := remaining .day 30
theorem rule_299bd6a0a564_43 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_299bd6a0a564_43 .day 29, check_299bd6a0a564_43 .day 30, check_299bd6a0a564_43 .day 31, check_299bd6a0a564_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第四十九条　现售商品房出售之日三十日前，预售商品房取得《商品房预售许可证》前，住宅物业的建设单位应当通过招投标的方式完成物业服务企业选聘；投标人少于三个或者物业管理区域房屋建筑面积小于三万平方米的，经区县物业管理行政主管部门或者开发区管理委员会批准，可以采用协议方式选聘物业服务企业。
建设单位应当自选定物业服务企业之日起三十日内与物业服务企业签订前期物业服务合同。
日数余量 · 「自选定物业服务企业之日起三十日内」
-/
def check_299bd6a0a564_49 := remaining .day 30
theorem rule_299bd6a0a564_49 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_299bd6a0a564_49 .day 29, check_299bd6a0a564_49 .day 30, check_299bd6a0a564_49 .day 31, check_299bd6a0a564_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第五十条　前期物业服务合同签订之日起十五日内，建设单位应当将前期物业服务合同和临时管理规约向区县物业管理行政主管部门或者开发区管理委员会备案。区县物业管理行政主管部门或者开发区管理委员会应当自备案之日起五个工作日内将备案情况书面报告市物业管理行政主管部门。
建设单位应当将备案后的临时管理规约在销售场所公示。
建设单位与物业买受人签订的买卖合同应当包含前期物业服务合同的内容。物业买受人在与建设单位签订买卖合同时，应当书面承诺遵守临时管理规约。
日数余量 · 「十五日内」
-/
def check_299bd6a0a564_50 := remaining .day 15
theorem rule_299bd6a0a564_50 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_299bd6a0a564_50 .day 14, check_299bd6a0a564_50 .day 15, check_299bd6a0a564_50 .day 16, check_299bd6a0a564_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第五十五条　物业服务企业应当自物业交接后三十日内，持物业承接查验相关资料向物业所在地的区县物业管理行政主管部门或者开发区管理委员会备案。
物业交接后，发现存在隐蔽工程质量问题，影响房屋结构安全和正常使用的，建设单位应当负责修复；造成损失的，依法承担赔偿责任。
日数余量 · 「三十日内」
-/
def check_299bd6a0a564_55 := remaining .day 30
theorem rule_299bd6a0a564_55 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_299bd6a0a564_55 .day 29, check_299bd6a0a564_55 .day 30, check_299bd6a0a564_55 .day 31, check_299bd6a0a564_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第五十六条　新建物业应当在物业管理区域内配置物业管理用房。物业管理用房应当与新建物业同步设计、同步施工、同步交付，其面积、位置应当符合《建设工程规划许可证》及《居住区公建配套设施建设合同》要求，并在建设工程规划设计方案中载明。建设单位应当按照下列规定配置物业管理用房：
（一）物业建筑面积三十万平方米以下的，按物业建筑面积的千分之三提供，但最低不得少于一百平方米；
（二）物业建筑面积超过三十万平方米的，除按照三十万平方米的千分之三提供外，超过部分按千分之一的标准提供；
（三）物业管理用房应当按照办公用房标准设计，具备水、电等基本使用功能，且位于地面以上的建筑面积不低于物业管理用房建筑面积的百分之五十。
业主委员会的办公用房从物业管理用房中调剂，建筑面积不少于三十平方米。前期物业服务企业应当在首届业主委员会依法备案之日起十五日内，向业主委员会移交办公用房。
物业管理用房属全体业主共有，无偿提供给物业服务企业使用。任何单位和个人不得将物业管理用房转让、出租或者改作他用。
日数余量 · 「十五日内」
-/
def check_299bd6a0a564_56 := remaining .day 15
theorem rule_299bd6a0a564_56 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_299bd6a0a564_56 .day 14, check_299bd6a0a564_56 .day 15, check_299bd6a0a564_56 .day 16, check_299bd6a0a564_56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第五十七条　前期物业管理期间，有下列情形之一的，建设单位应当依法重新选聘物业服务企业，并监督物业服务企业之间依法交接：
（一）前期物业服务合同期满，业主大会尚未成立，物业服务企业不愿再续签合同的；
（二）物业服务企业擅自撤离的；
（三）物业服务企业被吊销营业执照的；
（四）法律法规规定的其他情形。
任一情形 · 「前期物业管理期间，有下列情形之一的，建设单位应当依法重新选聘物业服务企业，并监督物业服务企业之间依法交接：」
-/
def check_299bd6a0a564_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_299bd6a0a564_57 (x1 x2 x3 x4 : Bool) :
    check_299bd6a0a564_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_299bd6a0a564_57, and_assoc]
example : (check_299bd6a0a564_57 false false false false, check_299bd6a0a564_57 false false false true, check_299bd6a0a564_57 true false false false) =
    (false, true, true) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第六十条　业主委员会与选聘的物业服务企业应当签订物业服务合同。物业服务合同签订之日起十五日内，物业服务企业应当将物业服务合同报物业所在地的区县物业管理行政主管部门或者开发区管理委员会备案。
日数余量 · 「十五日内」
-/
def check_299bd6a0a564_60 := remaining .day 15
theorem rule_299bd6a0a564_60 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_299bd6a0a564_60 .day 14, check_299bd6a0a564_60 .day 15, check_299bd6a0a564_60 .day 16, check_299bd6a0a564_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第七十一条　物业服务合同期限届满九十日前，业主委员会应当组织召开业主大会，决定续聘或者选聘新的物业服务企业。业主大会决定续聘的，业主委员会应当在物业服务合同期限届满前与物业服务企业续签物业服务合同。业主大会决定选聘新的物业服务企业的，应当提前六十日书面通知原物业服务企业；原物业服务企业应当在物业服务合同终止之日起十五日内退出物业管理区域，并配合新选聘的物业服务企业办理交接手续，不得以物业服务中的债权债务纠纷未解决、阶段工作未完成等为由拒绝退出。但是物业服务合同对通知期限另有约定的除外。
物业服务合同期限届满，业主大会没有作出选聘或者续聘决定，也没有要求物业服务企业退出物业管理区域，原物业服务企业按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，合同当事人一方提出终止合同的，应当提前六十日书面通知对方当事人。
日数余量 · 「十五日内」
-/
def check_299bd6a0a564_71 := remaining .day 15
theorem rule_299bd6a0a564_71 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_299bd6a0a564_71 .day 14, check_299bd6a0a564_71 .day 15, check_299bd6a0a564_71 .day 16, check_299bd6a0a564_71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第一百条　任何单位和个人对违反本条例规定的行为，可以向区县物业管理行政主管部门、街道办事处、镇人民政府和开发区管理委员会及其他有关部门投诉举报，有关单位应当及时调查核实，并依法处理。
有关单位在接到投诉、举报后应当登记，属于本单位职权范围的事项，应当受理，并在五个工作日内回复办理情况；不属于本单位职权范围的事项，应当及时移交有权单位。接受移交单位对管辖权有异议的，由物业所在地市、区县人民政府指定管辖，不得再移交。对于十名以上业主联名、业主委员会、居民委员会或者物业服务企业投诉、举报的违法违规行为，有关单位应当于二个工作日内回复是否受理，并按时回复办理情况。
行政执法单位需要进入物业管理区域开展执法工作的，物业服务企业、业主委员会、物业管理委员会应当提供便利。
工作日数余量 · 「五个工作日内」
-/
def check_299bd6a0a564_100 := remaining .workday 5
theorem rule_299bd6a0a564_100 (used : Nat) :
    (∃ r : Int, check_299bd6a0a564_100 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_299bd6a0a564_100 .workday 4, check_299bd6a0a564_100 .workday 5, check_299bd6a0a564_100 .workday 6, check_299bd6a0a564_100 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第一百零二条　违反本条例第十条第二款、第十一条规定，建设单位未按规定书面告知并报送有关资料的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
违反本条例第五十三条规定，建设单位未及时移交承接查验资料的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；逾期仍不移交有关资料的，对建设单位予以通报，并处一万元以上十万元以下罚款。
违反本条例第七十二条第一款规定，未按规定移交有关资料和财物的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；逾期仍不移交有关资料和财物的，对物业服务企业予以警告，并处一万元以上五万元以下罚款。
违反本条例第七十二条第二款规定，物业服务企业损坏、隐匿、销毁物业资料和财物的，由区县物业管理行政主管部门或者开发区管理委员会责令交回，并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_299bd6a0a564_102 := inBand 1000000 5000000
theorem rule_299bd6a0a564_102 (fen : Nat) :
    check_299bd6a0a564_102 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_299bd6a0a564_102 999999, check_299bd6a0a564_102 1000000, check_299bd6a0a564_102 5000000, check_299bd6a0a564_102 5000001) =
    (false, true, true, false) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第一百零四条　违反本条例第四十七条、第八十条第二款规定，建设单位未明示、公示相关信息的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_299bd6a0a564_104 := inBand 2000000 5000000
theorem rule_299bd6a0a564_104 (fen : Nat) :
    check_299bd6a0a564_104 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_299bd6a0a564_104 1999999, check_299bd6a0a564_104 2000000, check_299bd6a0a564_104 5000000, check_299bd6a0a564_104 5000001) =
    (false, true, true, false) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第一百零六条　违反本条例第六十八条规定，物业服务企业未及时报告物业管理区域内发生的重大事件的，由区县物业管理行政主管部门或者开发区管理委员会给予警告，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_299bd6a0a564_106 := inBand 500000 2000000
theorem rule_299bd6a0a564_106 (fen : Nat) :
    check_299bd6a0a564_106 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_299bd6a0a564_106 499999, check_299bd6a0a564_106 500000, check_299bd6a0a564_106 2000000, check_299bd6a0a564_106 2000001) =
    (false, true, true, false) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第一百零八条　违反本条例第七十六条第五项、第六项规定，物业服务企业未在物业管理区域内显著位置公示共用部位和共用设施设备经营收益情况、公共水电费分摊情况或者公示失实信息的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正，给予警告，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_299bd6a0a564_108 := inBand 500000 3000000
theorem rule_299bd6a0a564_108 (fen : Nat) :
    check_299bd6a0a564_108 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_299bd6a0a564_108 499999, check_299bd6a0a564_108 500000, check_299bd6a0a564_108 3000000, check_299bd6a0a564_108 3000001) =
    (false, true, true, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十条　受理《特种行业许可证》申请的公安机关应当自受理之日起二十个工作日内审查申请人提交的材料，对经营场所实地核查后，符合条件的，作出准予行政许可的决定，核发《特种行业许可证》；不符合条件的，依法作出不予行政许可的书面决定，并说明理由。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_89ac5b2ca3da_10 := remaining .workday 20
theorem rule_89ac5b2ca3da_10 (used : Nat) :
    (∃ r : Int, check_89ac5b2ca3da_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_89ac5b2ca3da_10 .workday 19, check_89ac5b2ca3da_10 .workday 20, check_89ac5b2ca3da_10 .workday 21, check_89ac5b2ca3da_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十一条　已经取得《特种行业许可证》的经营者，改建、扩建营业场所，变更名称、地址、布局设施、法定代表人或者负责人，停业、转业、合并的，应当在市场监管部门办理变更登记后三个工作日内向营业场所所在地的区县或者开发区公安机关备案。
工作日数余量 · 「三个工作日内」
-/
def check_89ac5b2ca3da_11 := remaining .workday 3
theorem rule_89ac5b2ca3da_11 (used : Nat) :
    (∃ r : Int, check_89ac5b2ca3da_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_89ac5b2ca3da_11 .workday 2, check_89ac5b2ca3da_11 .workday 3, check_89ac5b2ca3da_11 .workday 4, check_89ac5b2ca3da_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十二条　公章刻制业经营者应当在取得营业执照之日起五个工作日内向营业场所所在地的区县或者开发区公安机关备案。提供按摩服务的洗浴、足浴等经营性休闲场所和废旧金属收购业经营者，应当在取得营业执照之日起十五个工作日内向营业场所所在地的区县或者开发区公安机关备案。
提供按摩服务的洗浴、足浴等经营性休闲场所经营者备案时提交下列材料：
（一）经营场所的所有权或者使用权证明；
（二）营业执照及其复印件；
（三）法定代表人或者负责人的身份证件及其复印件；
（四）经营场所内部结构平面示意图；
（五）依法应当提交的其他材料。
凌晨二时至八时营业的提供按摩服务的洗浴、足浴等经营性休闲场所还应当提交安装安全技术防范设施和治安信息报送设备的证明材料。
工作日数余量 · 「十五个工作日内」
-/
def check_89ac5b2ca3da_12 := remaining .workday 15
theorem rule_89ac5b2ca3da_12 (used : Nat) :
    (∃ r : Int, check_89ac5b2ca3da_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_89ac5b2ca3da_12 .workday 14, check_89ac5b2ca3da_12 .workday 15, check_89ac5b2ca3da_12 .workday 16, check_89ac5b2ca3da_12 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十四条　已经备案的特种行业经营者备案信息发生变化的，应当自有关变化发生之日起十五个工作日内向原备案公安机关更新备案信息。
已经备案的特种行业经营者终止业务的，应当及时向公安机关办理备案注销。
工作日数余量 · 「自有关变化发生之日起十五个工作日内」
-/
def check_89ac5b2ca3da_14 := remaining .workday 15
theorem rule_89ac5b2ca3da_14 (used : Nat) :
    (∃ r : Int, check_89ac5b2ca3da_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_89ac5b2ca3da_14 .workday 14, check_89ac5b2ca3da_14 .workday 15, check_89ac5b2ca3da_14 .workday 16, check_89ac5b2ca3da_14 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第二十二条　公章刻制业经营者应当遵守下列规定：
（一）执行公章刻制登记制度，对委托单位名称、地址，经办人身份证件及有关证明材料进行登记；
（二）不得委托其他单位和个人刻制，不得自行留样、仿制或私自翻印；
（三）公章刻制后一个工作日内，将用章单位、公章刻制申请人等基本信息及印模、刻制公章的证明材料报营业场所所在地的区县或者开发区公安机关备案。
工作日数余量 · 「一个工作日内」
-/
def check_89ac5b2ca3da_22 := remaining .workday 1
theorem rule_89ac5b2ca3da_22 (used : Nat) :
    (∃ r : Int, check_89ac5b2ca3da_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_89ac5b2ca3da_22 .workday 0, check_89ac5b2ca3da_22 .workday 1, check_89ac5b2ca3da_22 .workday 2, check_89ac5b2ca3da_22 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十三条　公安机关及其工作人员在特种行业治安管理中，不得有下列行为：
（一）参与、变相参与特种行业经营活动；
（二）违法实施行政许可、行政处罚、行政强制或者收取费用；
（三）利用职务为违法犯罪活动提供庇护；
（四）利用职务上的便利，收受他人财物或者谋取其他不正当利益；
（五）徇私舞弊，滥用职权，不履行法定职责。
禁止行为 · 「公安机关及其工作人员在特种行业治安管理中，不得有下列行为：」
-/
def check_89ac5b2ca3da_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89ac5b2ca3da_33 (x1 x2 x3 x4 x5 : Bool) :
    check_89ac5b2ca3da_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89ac5b2ca3da_33, and_assoc]
example : (check_89ac5b2ca3da_33 false false false false false, check_89ac5b2ca3da_33 false false false false true, check_89ac5b2ca3da_33 true false false false false) =
    (false, true, true) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十五条　提供按摩服务的洗浴、足浴等经营性休闲场所经营者违反本条例第十二条、第十四条规定的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_89ac5b2ca3da_35 := inBand 50000 200000
theorem rule_89ac5b2ca3da_35 (fen : Nat) :
    check_89ac5b2ca3da_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_89ac5b2ca3da_35 49999, check_89ac5b2ca3da_35 50000, check_89ac5b2ca3da_35 200000, check_89ac5b2ca3da_35 200001) =
    (false, true, true, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十六条　违反本条例第十七条规定的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_89ac5b2ca3da_36 := inBand 50000 100000
theorem rule_89ac5b2ca3da_36 (fen : Nat) :
    check_89ac5b2ca3da_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_89ac5b2ca3da_36 49999, check_89ac5b2ca3da_36 50000, check_89ac5b2ca3da_36 100000, check_89ac5b2ca3da_36 100001) =
    (false, true, true, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十七条　违反本条例第十九条第一款规定的，给予警告，处一千元以上五千元以下罚款。
违反本条例第十九条第二款规定的，处五千元以上二万元以下罚款；造成严重后果的，责令停业整顿一至三个月。
违反本条例第十九条第三款规定的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_89ac5b2ca3da_37 := inBand 100000 500000
theorem rule_89ac5b2ca3da_37 (fen : Nat) :
    check_89ac5b2ca3da_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_89ac5b2ca3da_37 99999, check_89ac5b2ca3da_37 100000, check_89ac5b2ca3da_37 500000, check_89ac5b2ca3da_37 500001) =
    (false, true, true, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十九条　违反本条例第二十五条第一项、第三项规定的，处一千元以上五千元以下罚款。
违反本条例第二十五条第二项规定的，处二百元以上五百元以下罚款。
违反本条例第二十五条第四项、第五项规定的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_89ac5b2ca3da_39 := inBand 100000 500000
theorem rule_89ac5b2ca3da_39 (fen : Nat) :
    check_89ac5b2ca3da_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_89ac5b2ca3da_39 99999, check_89ac5b2ca3da_39 100000, check_89ac5b2ca3da_39 500000, check_89ac5b2ca3da_39 500001) =
    (false, true, true, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第四十条　违反本条例第二十六条第一款第一项至第七项规定的，责令限期改正；逾期不改正的，责令停业整顿一至三个月。
违反本条例第二十六条第二款规定的，对其直接负责的主管人员和其他直接责任人员处五百元以上一千元以下罚款；情节较轻的，处警告或者五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_89ac5b2ca3da_40 := inBand 50000 100000
theorem rule_89ac5b2ca3da_40 (fen : Nat) :
    check_89ac5b2ca3da_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_89ac5b2ca3da_40 49999, check_89ac5b2ca3da_40 50000, check_89ac5b2ca3da_40 100000, check_89ac5b2ca3da_40 100001) =
    (false, true, true, false) := by decide

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文
第二十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_9bda1af5ee4e_28 := reached 20250301
theorem rule_9bda1af5ee4e_28 (d : Nat) (h : check_9bda1af5ee4e_28 d) (later : Nat) (le : d ≤ later) :
    check_9bda1af5ee4e_28 later := reached_later h le
example : ¬ check_9bda1af5ee4e_28 20250228 ∧ check_9bda1af5ee4e_28 20250301 := by
  unfold check_9bda1af5ee4e_28 reached
  decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第四十七条　生态环境、公安、城管和其他行政管理部门应当设立环境噪声污染防治监督电话，向社会公布。
行政管理部门收到投诉举报后，应当立即对投诉举报内容进行登记。对属于本部门职责范围的投诉举报事项，应当及时处理；对不属于本部门职责范围的投诉举报事项，应当在三个工作日内书面通知并移交有权处理的部门。有权处理的部门接到投诉举报或者移交处理通知后，应当及时进行处理。
行政管理部门在收到投诉举报之日起十五个工作日内应当将处理结果告知投诉举报人。
受理投诉举报的行政管理部门及其工作人员，应当为投诉举报人保密。
工作日数余量 · 「三个工作日内」
-/
def check_0ca721803c3d_47 := remaining .workday 3
theorem rule_0ca721803c3d_47 (used : Nat) :
    (∃ r : Int, check_0ca721803c3d_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0ca721803c3d_47 .workday 2, check_0ca721803c3d_47 .workday 3, check_0ca721803c3d_47 .workday 4, check_0ca721803c3d_47 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第四十八条　违反本条例规定，有下列行为的，由生态环境主管部门按照下列规定处理：
（一）违反本条例第十四条、第十五条第一款规定，超过国家规定排放标准的，责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经有批准权的人民政府批准，责令停业；
（二）违反本条例第二十五条第一款规定，建设单位未履行建筑施工场界噪声污染防治监督责任的，责令改正，处一万元以上五万元以下罚款；拒不改正的，可以责令暂停施工；
（三）违反本条例第二十五条第二款规定，施工单位未实施施工噪声防治方案的，责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款；
（四）违反本条例第二十六条第三款规定，在噪声敏感建筑物集中区域内使用蒸汽桩机、锤击桩机等噪声超标设备的，责令改正，处一万元以上五万元以下罚款；
（五）违反本条例第二十八条第一款、第二款规定，未取得夜间作业证明或者未按照夜间作业证明的要求进行施工的，责令改正，处二万元以上十万元以下罚款；拒不改正的，可以责令暂停施工；
（六）违反本条例第二十八条第三款规定，因特殊需要必须连续施工作业，建设单位未按照规定公告附近居民的，责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款；
（七）违反本条例第二十九条规定，建设单位未向周围单位和居民公布相关信息的，责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0ca721803c3d_48 := inBand 2000000 10000000
theorem rule_0ca721803c3d_48 (fen : Nat) :
    check_0ca721803c3d_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0ca721803c3d_48 1999999, check_0ca721803c3d_48 2000000, check_0ca721803c3d_48 10000000, check_0ca721803c3d_48 10000001) =
    (false, true, true, false) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第五十一条　违反本条例第十五条第二款规定，在商业经营活动中使用高音喇叭、大功率音响器材或者采用其他发出高噪声的方法招揽顾客的，由城市管理综合执法主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经有批准权的人民政府批准，责令停业。
违反本条例第十七条规定，在街道、广场、公园，开展宣传庆典、文化娱乐、体育健身等活动中，使用音响、抽打陀螺、甩响鞭等方式，产生噪声影响周边居民正常休息的，由城市管理综合执法主管部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0ca721803c3d_51 := inBand 500000 5000000
theorem rule_0ca721803c3d_51 (fen : Nat) :
    check_0ca721803c3d_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0ca721803c3d_51 499999, check_0ca721803c3d_51 500000, check_0ca721803c3d_51 5000000, check_0ca721803c3d_51 5000001) =
    (false, true, true, false) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第五十三条　违反本条例第四十五条第二款规定，拒绝、阻碍现场检查或者在检查时弄虚作假的，由生态环境主管部门或者其他行政管理部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_0ca721803c3d_53 := inBand 2000000 20000000
theorem rule_0ca721803c3d_53 (fen : Nat) :
    check_0ca721803c3d_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0ca721803c3d_53 1999999, check_0ca721803c3d_53 2000000, check_0ca721803c3d_53 20000000, check_0ca721803c3d_53 20000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第六十七条　违反本条例第二十四条规定，生活垃圾分类投放管理责任人有下列行为之一的，由城市管理部门责令立即改正，处一千元以上一万元以下罚款:
（一）未制定生活垃圾分类日常管理制度的；
（二）未建立管理台账，记录管理区内产生的生活垃圾类别、数量、去向等情况的；
（三）未开展生活垃圾分类知识宣传，指导投放人分类投放的；
（四）未规范设置生活垃圾分类收集容器，保持收集容器完好和整洁，及时维修、更换、清洗或者补充的；
（五）未明确不同种类生活垃圾的投放时间、地点，分类收集、贮存生活垃圾的；
（六）对不符合投放要求的行为未予以劝告、制止，对仍不按照规定分类投放的，未报告所在地城市管理部门的；
（七）未制止混合已分类投放的生活垃圾的行为。
违反本条例第二十四条第一款第六项规定，生活垃圾分类投放管理责任人未将生活垃圾交由有资质的单位进行收集运输的，由城市管理部门责令立即改正，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bd90f033091b_67 := inBand 100000 1000000
theorem rule_bd90f033091b_67 (fen : Nat) :
    check_bd90f033091b_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bd90f033091b_67 99999, check_bd90f033091b_67 100000, check_bd90f033091b_67 1000000, check_bd90f033091b_67 1000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第六十八条　违反本条例第二十六条规定，产生生活垃圾的单位和个人未在规定的地点分类投放生活垃圾的，由城市管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bd90f033091b_68 := inBand 5000000 50000000
theorem rule_bd90f033091b_68 (fen : Nat) :
    check_bd90f033091b_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bd90f033091b_68 4999999, check_bd90f033091b_68 5000000, check_bd90f033091b_68 50000000, check_bd90f033091b_68 50000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十条　违反本条例第二十九条规定，生活垃圾收集、运输单位有下列行为之一的，由城市管理部门责令限期改正，并可处五千元以上三万元以下的罚款：
（一）作业车辆未明显标志分类标识，未保持车辆密闭、功能完好、外观整洁的；
（二）作业车辆未安装在线监管装置，未按照确定的运输路线行驶，未将生活垃圾分类运输至符合规定的转运、处理设施的；
（三）收集、运输生活垃圾后，未将生活垃圾收集容器复位并清洁作业场地的。
违反本条例第二十九条第五项规定，运输过程中遗撒滴漏、随意倾倒、丢弃、堆放生活垃圾的，由城市管理部门责令改正，没收违法所得，对单位处五万元以上五十万元以下罚款；个人违反规定的，处一百元以上五百元以下罚款。
违反本条例第二十九条第六项规定，将已经分类投放的生活垃圾混合收集、运输的，由城市管理部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_bd90f033091b_70 := inBand 500000 3000000
theorem rule_bd90f033091b_70 (fen : Nat) :
    check_bd90f033091b_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_bd90f033091b_70 499999, check_bd90f033091b_70 500000, check_bd90f033091b_70 3000000, check_bd90f033091b_70 3000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十一条　违反本条例第三十七规定，生活垃圾处理单位有下列行为之一的，由城市管理部门责令限期改正，并可处三万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任：
（一）未按照规定的时间和要求接收生活垃圾的；
（二）未按照有关规定和技术标准分类处理生活垃圾的；
（三）未保持生活垃圾处理设施设备正常运行的；
（四）未设置化验室或者委托专业化验机构对生活垃圾、渗沥液等处理过程中常规参数进行检测并建立监测档案的；
（五）未建立管理台账，定期向所在地的城市管理部门报送相关信息的。
违反本条例第三十七条第四项规定，生活垃圾处理单位未达标排放处理过程中产生的污染物的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第六项规定，生活垃圾处理单位未按照国家有关规定安装使用监测设备、实时监测污染物的排放情况并公开污染排放数据的，由生态环境主管部门责令改正，处十万以上一百万以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_bd90f033091b_71 := inBand 3000000 10000000
theorem rule_bd90f033091b_71 (fen : Nat) :
    check_bd90f033091b_71 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_bd90f033091b_71 2999999, check_bd90f033091b_71 3000000, check_bd90f033091b_71 10000000, check_bd90f033091b_71 10000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十二条　违反本条例第三十八条规定，生活垃圾收集、运输单位擅自停止收集、运输活动的，由城市管理部门责令限期改正，并可处一万元以上三万元以下罚款。生活垃圾处理单位擅自停止处理活动的，由城市管理部门责令限期改正，并可处五万元以上十万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bd90f033091b_72 := inBand 1000000 3000000
theorem rule_bd90f033091b_72 (fen : Nat) :
    check_bd90f033091b_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bd90f033091b_72 999999, check_bd90f033091b_72 1000000, check_bd90f033091b_72 3000000, check_bd90f033091b_72 3000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十三条　违反本条例第四十一条规定，餐饮经营者未将厨余垃圾交由取得相应资质的单位进行收运、处理的，或者畜禽养殖场、养殖小区利用未经无害化处理的厨余垃圾饲喂畜禽的，由城市管理部门责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款；个人违反第四十一条第一款规定的，处一百元以上五百元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_bd90f033091b_73 := inBand 10000000 100000000
theorem rule_bd90f033091b_73 (fen : Nat) :
    check_bd90f033091b_73 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_bd90f033091b_73 9999999, check_bd90f033091b_73 10000000, check_bd90f033091b_73 100000000, check_bd90f033091b_73 100000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十四条　违反本条例第四十六条第二款规定，生产经营者未遵守限制商品过度包装的强制性标准的，由市场监督管理部门或者有关部门责令改正；拒不改正的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_bd90f033091b_74 := inBand 200000 2000000
theorem rule_bd90f033091b_74 (fen : Nat) :
    check_bd90f033091b_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_bd90f033091b_74 199999, check_bd90f033091b_74 200000, check_bd90f033091b_74 2000000, check_bd90f033091b_74 2000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第七十五条　违反本条例第五十条第一款、第二款规定，未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，或者未按照国家有关规定报告塑料袋等一次性塑料制品的使用情况的，由商务、邮政等主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bd90f033091b_75 := inBand 1000000 10000000
theorem rule_bd90f033091b_75 (fen : Nat) :
    check_bd90f033091b_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bd90f033091b_75 999999, check_bd90f033091b_75 1000000, check_bd90f033091b_75 10000000, check_bd90f033091b_75 10000001) =
    (false, true, true, false) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第八十一条　秦岭范围内的人员，应当爱护秦岭生态环境，禁止下列行为：
（一）擅自进入封闭区域；
（二）违反环境保护、旅游、安全管理规定；
（三）破坏环境保护、旅游、安全等公共服务设施；
（四）非法野外使用明火；
（五）随意丢弃废弃物；
（六）法律法规禁止的其他行为。
禁止行为 · 「秦岭范围内的人员，应当爱护秦岭生态环境，禁止下列行为：」
-/
def check_d3c2dd0ec7f5_81 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d3c2dd0ec7f5_81 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d3c2dd0ec7f5_81 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d3c2dd0ec7f5_81, and_assoc]
example : (check_d3c2dd0ec7f5_81 false false false false false false, check_d3c2dd0ec7f5_81 false false false false false true, check_d3c2dd0ec7f5_81 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第八十八条　有下列情形之一的单位和个人，由市、相关区县人民政府给予表彰奖励：
（一）从事秦岭生态环境保护公益活动成绩突出的；
（二）举报、制止破坏秦岭生态环境的违法行为避免造成重大损失的；
（三）在扑救山火或者预防其他灾害工作中贡献突出的；
（四）秦岭生态环境保护研究取得重大成果或者推广应用科研成果取得显著成效的；
（五）保护秦岭生态环境有其他突出贡献的。
任一情形 · 「有下列情形之一的单位和个人，由市、相关区县人民政府给予表彰奖励：」
-/
def check_d3c2dd0ec7f5_88 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d3c2dd0ec7f5_88 (x1 x2 x3 x4 x5 : Bool) :
    check_d3c2dd0ec7f5_88 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d3c2dd0ec7f5_88, and_assoc]
example : (check_d3c2dd0ec7f5_88 false false false false false, check_d3c2dd0ec7f5_88 false false false false true, check_d3c2dd0ec7f5_88 true false false false false) =
    (false, true, true) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第八十九条　违反本条例第三十六条第一款第一项规定，进行房地产开发的，由有关部门按照各自职责，责令拆除，恢复原状，处一百万元以上二百万元以下罚款。
违反本条例第三十六条第一款第二项、第二款第一项规定，非法勘查矿产资源的，由资源规划部门责令停止违法行为，予以警告，可并处一万元以上十万元以下罚款；非法开采矿产资源和开山采石的，由资源规划部门责令停止开采，没收采出的矿产品和违法所得，根据违法情形依法可并处违法所得百分之十以上百分之五十以下罚款，没有违法所得的，可并处五万元以上十万元以下罚款；拒不停止违法行为，造成矿产资源破坏的，吊销勘查许可证或者采矿许可证。
违反本条例第三十六条第一款第三项至第五项，第二款第二项、第四项和第五项规定，实施相关禁止行为的，由有关部门按照各自职责，责令拆除，恢复原状，并依法处以罚款。
罚款区间 · 「一百万元以上二百万元以下罚款」
-/
def check_d3c2dd0ec7f5_89 := inBand 100000000 200000000
theorem rule_d3c2dd0ec7f5_89 (fen : Nat) :
    check_d3c2dd0ec7f5_89 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (check_d3c2dd0ec7f5_89 99999999, check_d3c2dd0ec7f5_89 100000000, check_d3c2dd0ec7f5_89 200000000, check_d3c2dd0ec7f5_89 200000001) =
    (false, true, true, false) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第九十条　违反本条例第三十七条第二款、第三十八条第二款规定，在核心保护区、重点保护区违法进行开发建设活动的，由有关部门按照各自职责，责令停止违法行为、限期拆除、恢复原状，对单位处一百万元以上二百万元以下罚款，对个人处十万元以上二十万元以下罚款。
罚款区间 · 「一百万元以上二百万元以下罚款」
-/
def check_d3c2dd0ec7f5_90 := inBand 100000000 200000000
theorem rule_d3c2dd0ec7f5_90 (fen : Nat) :
    check_d3c2dd0ec7f5_90 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (check_d3c2dd0ec7f5_90 99999999, check_d3c2dd0ec7f5_90 100000000, check_d3c2dd0ec7f5_90 200000000, check_d3c2dd0ec7f5_90 200000001) =
    (false, true, true, false) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第九十一条　违反本条例第四十一条第二款规定，破坏或者擅自移动保护标志、标牌、界桩和保护设施的，由相关区县秦岭生态环境保护管理部门责令改正，可以处一千元以上五千元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d3c2dd0ec7f5_91 := inBand 100000 500000
theorem rule_d3c2dd0ec7f5_91 (fen : Nat) :
    check_d3c2dd0ec7f5_91 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d3c2dd0ec7f5_91 99999, check_d3c2dd0ec7f5_91 100000, check_d3c2dd0ec7f5_91 500000, check_d3c2dd0ec7f5_91 500001) =
    (false, true, true, false) := by decide

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文
第二十二条　经纪人有下列行为之一的，由县级以上工商行政管理部门没收违法所得，并处以违法所得额一至三倍的罚款；没有违法所得的，对经纪企业处以五千元以上五万元以下的罚款，对个体经纪人处一千元以上二万元以下罚款；情节严重的，依照有关法律、行政法规的规定吊销营业执照；构成犯罪的，由司法机关依法追究刑事责任：
（一）为法律、法规禁止的交易提供中介服务的；
（二）采取欺诈、胁迫、商业贿赂或恶意串通等手段，给当事人造成损失的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4aaf1f404228_22 := inBand 500000 5000000
theorem rule_4aaf1f404228_22 (fen : Nat) :
    check_4aaf1f404228_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4aaf1f404228_22 499999, check_4aaf1f404228_22 500000, check_4aaf1f404228_22 5000000, check_4aaf1f404228_22 5000001) =
    (false, true, true, false) := by decide

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文
第三十一条　市、区、县统计机构执行检查任务，有权向被检查对象发出《统计检查查询书》。被检查对象在接到《统计检查查询书》之日起15日内必须作出答复，逾期不答复的，视为拒报。
统计检查员执行检查任务时，有权要求被检查对象提供统计原始记录、统计台账及有关资料。
日数余量 · 「15日内」
-/
def check_96b0e35bfeda_31 := remaining .day 15
theorem rule_96b0e35bfeda_31 (used : Nat) :
    (∃ r : Int, check_96b0e35bfeda_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_96b0e35bfeda_31 .day 14, check_96b0e35bfeda_31 .day 15, check_96b0e35bfeda_31 .day 16, check_96b0e35bfeda_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文
第三十五条　作为统计调查对象的国家机关、社会团体有拒报、虚报、瞒报、屡次迟报或者篡改统计资料等违法行为之一的，由市、区、县人民政府统计机构责令改正，给予警告，可以予以通报，对直接负责的主管人员和其他直接责任人员由任免机关或监察机关依法给予处分。
企业事业单位或者其他组织有前款所列行为之一的，可并处五万元以下罚款；情节严重的，并处五万元以上二十万元以下罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_96b0e35bfeda_35 := inBand 5000000 20000000
theorem rule_96b0e35bfeda_35 (fen : Nat) :
    check_96b0e35bfeda_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_96b0e35bfeda_35 4999999, check_96b0e35bfeda_35 5000000, check_96b0e35bfeda_35 20000000, check_96b0e35bfeda_35 20000001) =
    (false, true, true, false) := by decide

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文
第四十四条　违反本条例第二十五条规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由市、区县水行政主管部门责令停止使用，限期改正，处五万元以上八万元以下罚款；情节严重的，处八万元以上十万元以下罚款。
罚款区间 · 「五万元以上八万元以下罚款」
-/
def check_4cd559c5f47e_44 := inBand 5000000 8000000
theorem rule_4cd559c5f47e_44 (fen : Nat) :
    check_4cd559c5f47e_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (check_4cd559c5f47e_44 4999999, check_4cd559c5f47e_44 5000000, check_4cd559c5f47e_44 8000000, check_4cd559c5f47e_44 8000001) =
    (false, true, true, false) := by decide

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文
第二十条　蔬菜基地内禁止下列行为：
（一）向蔬菜基地及其附近地带倾倒、排放有毒、有害的物质和堆放固体废弃物；
（二）在蔬菜基地内使用国家禁止使用的农药和其他化学物品；
（三）用有毒、有害污水、废水灌溉菜田。
禁止行为 · 「蔬菜基地内禁止下列行为：」
-/
def check_3b62a3db8c7f_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3b62a3db8c7f_20 (x1 x2 x3 : Bool) :
    check_3b62a3db8c7f_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3b62a3db8c7f_20, and_assoc]
example : (check_3b62a3db8c7f_20 false false false, check_3b62a3db8c7f_20 false false true, check_3b62a3db8c7f_20 true false false) =
    (false, true, true) := by decide

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文
第十八条　本规定自2024年6月1日起施行。
施行日 · 「本规定自2024年6月1日起施行。」
-/
def check_9e51e4e5653c_18 := reached 20240601
theorem rule_9e51e4e5653c_18 (d : Nat) (h : check_9e51e4e5653c_18 d) (later : Nat) (le : d ≤ later) :
    check_9e51e4e5653c_18 later := reached_later h le
example : ¬ check_9e51e4e5653c_18 20240531 ∧ check_9e51e4e5653c_18 20240601 := by
  unfold check_9e51e4e5653c_18 reached
  decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第九条　电动自行车、残疾人机动轮椅车所有人登记的联系方式和地址信息发生变化的，登记人应当于信息变更后三十日内告知原登记机关。
日数余量 · 「三十日内」
-/
def check_7a974c3dd5b4_9 := remaining .day 30
theorem rule_7a974c3dd5b4_9 (used : Nat) :
    (∃ r : Int, check_7a974c3dd5b4_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7a974c3dd5b4_9 .day 29, check_7a974c3dd5b4_9 .day 30, check_7a974c3dd5b4_9 .day 31, check_7a974c3dd5b4_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第五十二条　违反本条例第十二条规定，驾驶擅自改装的机动车辆上道路行驶的，对机动车驾驶人处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_7a974c3dd5b4_52 := inBand 20000 100000
theorem rule_7a974c3dd5b4_52 (fen : Nat) :
    check_7a974c3dd5b4_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7a974c3dd5b4_52 19999, check_7a974c3dd5b4_52 20000, check_7a974c3dd5b4_52 100000, check_7a974c3dd5b4_52 100001) =
    (false, true, true, false) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第五十三条　违反本条例第二十条第二款规定，擅自占用道路设置指路牌、隔离设施、交通标线等设施的，公安机关交通管理部门可以责令限期改正，处二百元以上二千元以下罚款；逾期未改正的，公安机关交通管理部门可以强制执行，所需费用由责任单位或者个人承担。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7a974c3dd5b4_53 := inBand 20000 200000
theorem rule_7a974c3dd5b4_53 (fen : Nat) :
    check_7a974c3dd5b4_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7a974c3dd5b4_53 19999, check_7a974c3dd5b4_53 20000, check_7a974c3dd5b4_53 200000, check_7a974c3dd5b4_53 200001) =
    (false, true, true, false) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第五十四条　在道路上驾驶机动车违反本条例第二十九条规定的，由公安机关交通管理部门责令改正，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_7a974c3dd5b4_54 := inBand 2000 20000
theorem rule_7a974c3dd5b4_54 (fen : Nat) :
    check_7a974c3dd5b4_54 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7a974c3dd5b4_54 1999, check_7a974c3dd5b4_54 2000, check_7a974c3dd5b4_54 20000, check_7a974c3dd5b4_54 20001) =
    (false, true, true, false) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第六十一条　非机动车驾驶人、行人、乘车人违反本条例第三十八条、第三十九条、第四十条规定的，责令改正，给予警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_7a974c3dd5b4_61 := inBand 2000 5000
theorem rule_7a974c3dd5b4_61 (fen : Nat) :
    check_7a974c3dd5b4_61 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_7a974c3dd5b4_61 1999, check_7a974c3dd5b4_61 2000, check_7a974c3dd5b4_61 5000, check_7a974c3dd5b4_61 5001) =
    (false, true, true, false) := by decide

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文
第十四条　违反本条例规定，在禁止销售期间销售烟花爆竹的，由安全生产监督管理部门没收非法经营的物品和违法所得，并处1000元以上1万元以下罚款。
未经许可经营烟花爆竹的，由安全生产监督管理部门责令停止非法经营活动，处2万元以上10万元以下罚款，并没收非法经营的物品及违法所得。
非法经营、运输烟花爆竹，构成违反治安管理行为的，依法
给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_f28e34783284_14 := inBand 100000 1000000
theorem rule_f28e34783284_14 (fen : Nat) :
    check_f28e34783284_14 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f28e34783284_14 99999, check_f28e34783284_14 100000, check_f28e34783284_14 1000000, check_f28e34783284_14 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
