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

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文
第三十七条　学生或者学生监护人由于过错，有下列情形之一，造成事故的，应当依法承担相应的责任：
（一）学生违反法律法规、规章的规定，违反学校制度，实施危害他人或者自身行为的；
（二）学生行为具有危险性，学校、教师已经告诫学生本人和其监护人，并要求纠正，但学生和其监护人不听劝阻的；
（三）学生或者其监护人知道学生有特异体质或者患有特定疾病，但未告知学校的；
（四）学生的身体状况、行为、情绪等有异常情况，其监护人知道或者已被学校告知，但未履行相应监护职责的；
（五）学生或者学生监护人有其他过错的。
任一情形 · 「学生或者学生监护人由于过错，有下列情形之一，造成事故的，应当依法承担相应的责任：」
-/
def check_96a78d067c72_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_96a78d067c72_37 (x1 x2 x3 x4 x5 : Bool) :
    check_96a78d067c72_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_96a78d067c72_37, and_assoc]
example : (check_96a78d067c72_37 false false false false false, check_96a78d067c72_37 false false false false true, check_96a78d067c72_37 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第二十条　禁止下列损毁古梨树的行为：
（一）擅自砍伐、移植古梨树；
（二）刻划、钉钉、折枝、挖根、悬挂物品或者以古梨树为支撑物；
（三）非养护目的的攀树、剥损树皮、采摘果实；
（四）影响古梨树正常生长的硬化固化地面、建造构筑物等行为；
（五）使用危害古梨树生长和果品品质的农药、化肥、生长调节剂；
（六）距树冠垂直投影5米的范围内堆放物料、挖坑取土、兴建临时设施建筑、倾倒有害污水、污物垃圾、动用明火或者排放烟气；
（七）其他危害古梨树的行为。
禁止行为 · 「禁止下列损毁古梨树的行为：」
-/
def check_452a65d7b3fd_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_452a65d7b3fd_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_452a65d7b3fd_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_452a65d7b3fd_20, and_assoc]
example : (check_452a65d7b3fd_20 false false false false false false false, check_452a65d7b3fd_20 false false false false false false true, check_452a65d7b3fd_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第二十一条　古梨树死亡的，养护责任主体应当及时报告古梨树保护管理机构，古梨树保护管理机构应当在接到报告后十个工作日内组织专业技术人员进行确认，查明原因和责任后注销登记，并报县人民政府和市林业行政主管部门。
任何单位和个人不得擅自处理未经古梨树保护管理机构确认死亡的古梨树。
经古梨树保护管理机构确认死亡的古梨树具有景观价值的，可以采取相应措施处理后予以保护。
工作日数余量 · 「十个工作日内」
-/
def check_452a65d7b3fd_21 := remaining .workday 10
theorem rule_452a65d7b3fd_21 (used : Nat) :
    (∃ r : Int, check_452a65d7b3fd_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_452a65d7b3fd_21 .workday 9, check_452a65d7b3fd_21 .workday 10, check_452a65d7b3fd_21 .workday 11, check_452a65d7b3fd_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第二十七条　违反本条例第十四条规定，保护方案未经批准，建设单位擅自开工建设的，由古梨树保护管理机构责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；造成古梨树损伤和死亡的，依法赔偿损失，并每株处二万元以上二十万元以下罚款，补种毁坏株数一倍以上三倍以下的梨树。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_452a65d7b3fd_27 := inBand 1000000 5000000
theorem rule_452a65d7b3fd_27 (fen : Nat) :
    check_452a65d7b3fd_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_452a65d7b3fd_27 999999, check_452a65d7b3fd_27 1000000, check_452a65d7b3fd_27 5000000, check_452a65d7b3fd_27 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第二十八条　违反本条例第十五条第三款规定，擅自移动或者损毁古梨树保护牌及保护设施的，由古梨树保护管理机构责令限期恢复原状，造成损失的，依法承担赔偿责任，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_452a65d7b3fd_28 := inBand 20000 200000
theorem rule_452a65d7b3fd_28 (fen : Nat) :
    check_452a65d7b3fd_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_452a65d7b3fd_28 19999, check_452a65d7b3fd_28 20000, check_452a65d7b3fd_28 200000, check_452a65d7b3fd_28 200001) =
    (false, true, true, false) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第二十九条　违反本条例第十八条第二款、第十九条规定，古梨树养护责任主体因不履行养护责任致使古梨树损伤的，由古梨树保护管理机构责令改正，并在古梨树保护管理机构的指导下采取相应的救治措施；拒不采取救治措施的，由古梨树保护管理机构予以救治，并处每株一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_452a65d7b3fd_29 := inBand 100000 500000
theorem rule_452a65d7b3fd_29 (fen : Nat) :
    check_452a65d7b3fd_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_452a65d7b3fd_29 99999, check_452a65d7b3fd_29 100000, check_452a65d7b3fd_29 500000, check_452a65d7b3fd_29 500001) =
    (false, true, true, false) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第三十条　违反本条例第二十条第一项规定，擅自砍伐、移植古梨树的，由古梨树保护管理机构责令停止违法行为，采取补救措施，依法赔偿损失，并处二万元以上二十万元以下罚款，补种毁坏株数一倍以上三倍以下的梨树；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_452a65d7b3fd_30 := inBand 2000000 20000000
theorem rule_452a65d7b3fd_30 (fen : Nat) :
    check_452a65d7b3fd_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_452a65d7b3fd_30 1999999, check_452a65d7b3fd_30 2000000, check_452a65d7b3fd_30 20000000, check_452a65d7b3fd_30 20000001) =
    (false, true, true, false) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第三十二条　违反本条例第二十一条第二款规定，擅自处理未经古梨树保护管理机构确认死亡的古梨树的，由古梨树保护管理机构没收违法所得，并处每株一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_452a65d7b3fd_32 := inBand 100000 1000000
theorem rule_452a65d7b3fd_32 (fen : Nat) :
    check_452a65d7b3fd_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_452a65d7b3fd_32 99999, check_452a65d7b3fd_32 100000, check_452a65d7b3fd_32 1000000, check_452a65d7b3fd_32 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第三十一条　供水企业应当按照国家规定的水质、水压标准和规范向用户供水。
供水企业应当建立健全供水经营服务制度，在营业场所公示用水办理程序、服务规范、投诉电话、收费项目和标准，并提供用水量、水价、水费以及相关事项的查询服务，用户对查询结果有异议的，供水企业应当自提出异议之日起三个工作日内予以答复。
工作日数余量 · 「自提出异议之日起三个工作日内」
-/
def check_e6bc8387b3b0_31 := remaining .workday 3
theorem rule_e6bc8387b3b0_31 (used : Nat) :
    (∃ r : Int, check_e6bc8387b3b0_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_e6bc8387b3b0_31 .workday 2, check_e6bc8387b3b0_31 .workday 3, check_e6bc8387b3b0_31 .workday 4, check_e6bc8387b3b0_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第四十六条　供水企业对用户提出的服务请求或者投诉，应当在三个工作日内做出处理并答复。有关处理情况应当每季度报送供水行政主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_e6bc8387b3b0_46 := remaining .workday 3
theorem rule_e6bc8387b3b0_46 (used : Nat) :
    (∃ r : Int, check_e6bc8387b3b0_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_e6bc8387b3b0_46 .workday 2, check_e6bc8387b3b0_46 .workday 3, check_e6bc8387b3b0_46 .workday 4, check_e6bc8387b3b0_46 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第四十九条　建设单位应当就住宅项目配套建设的二次供水设施的技术设计方案征求所在区域供水企业的意见。供水企业应当自收到征求意见材料之日起十个工作日内提出审查意见。工程竣工后，须经供水企业和供水、卫生健康行政主管部门参与验收。
二次供水设施已经建成交付使用的，可以向供水企业提出申请，经整改验收合格，签订二次供水设施运行、管护合同后移交。发生的整改费用由所有权人或者建设单位承担。移交后运行、维护和管理的费用计入供水成本。
二次供水设施移交给供水企业时，移交方应当提供竣工总平面图、结构设备竣工图、地下管网工程竣工图、设备的安装使用及维护保养有关资料、二次供水设施竣工验收报告、二次供水设施清洗消毒文件、二次供水卫生许可相关文件等与运行维护管理有关的资料。
二次供水设施在未移交给供水企业统一管理前，运行、管护责任仍由所有权人或者建设单位负责，供水企业按总表制方式管理。
工作日数余量 · 「自收到征求意见材料之日起十个工作日内」
-/
def check_e6bc8387b3b0_49 := remaining .workday 10
theorem rule_e6bc8387b3b0_49 (used : Nat) :
    (∃ r : Int, check_e6bc8387b3b0_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e6bc8387b3b0_49 .workday 9, check_e6bc8387b3b0_49 .workday 10, check_e6bc8387b3b0_49 .workday 11, check_e6bc8387b3b0_49 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第五十五条　违反本条例规定，饮用水供水单位供水水质不符合国家规定标准的，由市、县（区）供水行政主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_e6bc8387b3b0_55 := inBand 2000000 20000000
theorem rule_e6bc8387b3b0_55 (fen : Nat) :
    check_e6bc8387b3b0_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e6bc8387b3b0_55 1999999, check_e6bc8387b3b0_55 2000000, check_e6bc8387b3b0_55 20000000, check_e6bc8387b3b0_55 20000001) =
    (false, true, true, false) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第五十六条　供水企业和二次供水单位违反本条例规定，有下列行为之一的，由市、县（区）供水行政主管部门给予警告，并处三万元罚款：
（一）未按规定进行水质检测或者委托检测的；
（二）二次供水单位清洗消毒所使用的清洁用具、除垢剂、净水剂、消毒剂等不符合国家有关规定和标准的；
（三）二次供水单位未按规定对各类储水设施进行清洗消毒的。
任一情形 · 「供水企业和二次供水单位违反本条例规定，有下列行为之一的，由市、县（区）供水行政主管部门给予警告，并处三万元罚款：」
-/
def check_e6bc8387b3b0_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e6bc8387b3b0_56 (x1 x2 x3 : Bool) :
    check_e6bc8387b3b0_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e6bc8387b3b0_56, and_assoc]
example : (check_e6bc8387b3b0_56 false false false, check_e6bc8387b3b0_56 false false true, check_e6bc8387b3b0_56 true false false) =
    (false, true, true) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第五十七条　违反本条例规定，有下列行为之一的，由市、县（区）供水行政主管部门给予警告，可处罚款：
（一）供水企业未定期向社会公开水质检测信息的，可处五千元以上二万元以下罚款；
（二）二次供水单位未将水质检测结果在显著位置进行公示的，可处三千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市、县（区）供水行政主管部门给予警告，可处罚款：」
-/
def check_e6bc8387b3b0_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e6bc8387b3b0_57 (x1 x2 : Bool) :
    check_e6bc8387b3b0_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e6bc8387b3b0_57]
example : (check_e6bc8387b3b0_57 false false, check_e6bc8387b3b0_57 false true, check_e6bc8387b3b0_57 true false) =
    (false, true, true) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第六十条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_e6bc8387b3b0_60 := reached 20230601
theorem rule_e6bc8387b3b0_60 (d : Nat) (h : check_e6bc8387b3b0_60 d) (later : Nat) (le : d ≤ later) :
    check_e6bc8387b3b0_60 later := reached_later h le
example : ¬ check_e6bc8387b3b0_60 20230531 ∧ check_e6bc8387b3b0_60 20230601 := by
  unfold check_e6bc8387b3b0_60 reached
  decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第十七条　供热工程竣工验收时，建设单位应当通知市供热用热管理机构、县（区）供热用热行政主管部门和有关的供热单位参加，验收合格后十五日内将供热工程档案资料、竣工验收资料以及自然资源、生态环境、市场监管、应急管理等有关部门出具的批准文件、许可证照的复印件报县（区）供热用热行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_196f303b1151_17 := remaining .day 15
theorem rule_196f303b1151_17 (used : Nat) :
    (∃ r : Int, check_196f303b1151_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_196f303b1151_17 .day 14, check_196f303b1151_17 .day 15, check_196f303b1151_17 .day 16, check_196f303b1151_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第二十二条　供热单位在接纳用户前，应当先由供热用热管理机构会同供热单位检验用热项目的内部管网系统，检验通过的方可签订入网协议。
需要纳入集中供热且符合入网条件的，供热单位应当与入网申请人签订入网协议，并在协议签订后30日内向县（区）供热用热行政主管部门备案。
日数余量 · 「30日内」
-/
def check_196f303b1151_22 := remaining .day 30
theorem rule_196f303b1151_22 (used : Nat) :
    (∃ r : Int, check_196f303b1151_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_196f303b1151_22 .day 29, check_196f303b1151_22 .day 30, check_196f303b1151_22 .day 31, check_196f303b1151_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十条　建设单位违反本条例第十一条第一款规定，未经批准擅自新建、改建、扩建和更新供热锅炉、热网及其他供热设施的，由县（区）供热用热行政主管部门责令停止建设，对可以保留的工程，责令补办手续；不应保留的，责令限期拆除，并处以供热工程总造价百分之五至百分之十的罚款。
建设单位违反本条例第十一条第二款规定，未经批准自行拆除影响供热的锅炉及相关附属设施的，由县（区）供热用热行政主管部门责令限期恢复原状；逾期不恢复的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_196f303b1151_40 := inBand 1000000 3000000
theorem rule_196f303b1151_40 (fen : Nat) :
    check_196f303b1151_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_196f303b1151_40 999999, check_196f303b1151_40 1000000, check_196f303b1151_40 3000000, check_196f303b1151_40 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十一条　违反本条例第十三条规定，擅自占用供热设施用地或者改变其用途的，由县（区）供热用热行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_196f303b1151_41 := inBand 1000000 3000000
theorem rule_196f303b1151_41 (fen : Nat) :
    check_196f303b1151_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_196f303b1151_41 999999, check_196f303b1151_41 1000000, check_196f303b1151_41 3000000, check_196f303b1151_41 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十二条　违反本条例第十四条规定，建设单位未按规定安装供热计量装置和室温调控装置的,由县（区）供热用热行政主管部门责令限期改正；逾期不改正的，处以十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_196f303b1151_42 := inBand 10000000 30000000
theorem rule_196f303b1151_42 (fen : Nat) :
    check_196f303b1151_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_196f303b1151_42 9999999, check_196f303b1151_42 10000000, check_196f303b1151_42 30000000, check_196f303b1151_42 30000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十三条　违反本条例第十五条第一款规定，建设施工单位无相应资质从事供热设施建设的，由县（区）供热用热行政主管部门会同有关部门责令停止建设，并处以工程总造价百分之三以上百分之五以下的罚款。供热设施建设中使用的设备、管材和器具不符合国家和地方相关标准的，由县（区）供热用热行政主管部门责令建设单位予以拆除，拒不拆除的，由县（区）供热用热行政主管部门代为拆除，拆除费用由建设单位承担，并处以十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_196f303b1151_43 := inBand 10000000 30000000
theorem rule_196f303b1151_43 (fen : Nat) :
    check_196f303b1151_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_196f303b1151_43 9999999, check_196f303b1151_43 10000000, check_196f303b1151_43 30000000, check_196f303b1151_43 30000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十四条　违反本条例第十七条规定，建设单位在供热工程竣工后，未按时向县（区）供热用热行政主管部门备案的，由县（区）供热用热行政主管部门责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_196f303b1151_44 := inBand 500000 1000000
theorem rule_196f303b1151_44 (fen : Nat) :
    check_196f303b1151_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_196f303b1151_44 499999, check_196f303b1151_44 500000, check_196f303b1151_44 1000000, check_196f303b1151_44 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十五条　违反本条例第十八条规定，未取得《供热许可证》擅自从事供热经营活动的，由县（区）供热用热行政主管部门责令限期补办，并处以三万元以上五万元以下罚款。逾期未取得《供热许可证》继续从事供热经营活动的，由县（区）供热用热行政主管部门责令停止供热经营活动，并处以五万元以上十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_196f303b1151_45 := inBand 3000000 5000000
theorem rule_196f303b1151_45 (fen : Nat) :
    check_196f303b1151_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_196f303b1151_45 2999999, check_196f303b1151_45 3000000, check_196f303b1151_45 5000000, check_196f303b1151_45 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十六条　违反本条例第二十二条规定，供热单位未签订入网协议擅自接纳用户入网或者与入网申请人签订入网协议后未及时到县（区）供热用热行政主管部门备案的，由县（区）供热用热行政主管部门责令限期补办相关手续；逾期未补办的，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_196f303b1151_46 := inBand 3000000 5000000
theorem rule_196f303b1151_46 (fen : Nat) :
    check_196f303b1151_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_196f303b1151_46 2999999, check_196f303b1151_46 3000000, check_196f303b1151_46 5000000, check_196f303b1151_46 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十七条　违反本条例第二十四条第一款规定，采暖期内，因供热单位的原因造成住宅热用户室内温度低于18℃的，由县（区）供热用热行政主管部门责令限期改正；逾期拒不改正的，对供热单位处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_196f303b1151_47 := inBand 5000000 10000000
theorem rule_196f303b1151_47 (fen : Nat) :
    check_196f303b1151_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_196f303b1151_47 4999999, check_196f303b1151_47 5000000, check_196f303b1151_47 10000000, check_196f303b1151_47 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十八条　违反本条例第二十九条第一款规定，擅自停业、歇业、弃管，推迟、终止供热或者提前结束供热，擅自退出或者部分退出供热的，由县（区）供热用热行政主管部门责令限期改正；逾期不改正的，处以十万元以上二十万元以下罚款，情节严重的，由县（区）供热用热管理机构吊销《供热许可证》。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_196f303b1151_48 := inBand 10000000 20000000
theorem rule_196f303b1151_48 (fen : Nat) :
    check_196f303b1151_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_196f303b1151_48 9999999, check_196f303b1151_48 10000000, check_196f303b1151_48 20000000, check_196f303b1151_48 20000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第四十九条　违反本条例第三十条第一款规定行为之一的，由县（区）供热用热行政主管部门责令限期改正；逾期不改正的，对单位热用户处以三万元以上五万元以下罚款，对个人热用户处以五百元以上三千元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_196f303b1151_49 := inBand 3000000 5000000
theorem rule_196f303b1151_49 (fen : Nat) :
    check_196f303b1151_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_196f303b1151_49 2999999, check_196f303b1151_49 3000000, check_196f303b1151_49 5000000, check_196f303b1151_49 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第五十二条　违反本条例第三十九条规定，在供热管网及附属设施外缘1.5米内有本条例禁止行为的，由县（区）供热用热行政主管部门责令限期改正，并视其情节轻重，对单位处以一千元以上一万元以下罚款；对个人处以一百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_196f303b1151_52 := inBand 100000 1000000
theorem rule_196f303b1151_52 (fen : Nat) :
    check_196f303b1151_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_196f303b1151_52 99999, check_196f303b1151_52 100000, check_196f303b1151_52 1000000, check_196f303b1151_52 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文
第六条　公民、法人和其他组织，对本市行政区域内的重点工程建设，应当积极配合和支持。
禁止妨碍重点工程建设的下列行为：
(一)市人民政府向社会公布重点工程建设项目后，在重点工程建设施工范围内，批准和擅自修建建筑物、构筑物，租赁土地，栽植树木，开垦荒地，开挖水塘以及营造其它附着物的；
(二)开挖道路、设置路障、扣押施工机械工具、断水、断电、围堵施工人员、阻碍施工的；
(三)重点工程施工中标单位将工程建设项目转包的；
(四)重点工程施工中标单位不积极组织施工、故意拖延工期的；
(五)其他妨碍重点工程建设的行为。
禁止行为 · 「禁止妨碍重点工程建设的下列行为：」
-/
def check_c5bd880177c3_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c5bd880177c3_6 (x1 x2 x3 x4 x5 : Bool) :
    check_c5bd880177c3_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c5bd880177c3_6, and_assoc]
example : (check_c5bd880177c3_6 false false false false false, check_c5bd880177c3_6 false false false false true, check_c5bd880177c3_6 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文
第二十五条　违反本条例规定，在限制吸烟场所不设置吸烟室或者划定吸烟区又不禁止吸烟的，由相关监管部门予以警告，责令限期改正;逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0910a5af7287_25 := inBand 200000 1000000
theorem rule_0910a5af7287_25 (fen : Nat) :
    check_0910a5af7287_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0910a5af7287_25 199999, check_0910a5af7287_25 200000, check_0910a5af7287_25 1000000, check_0910a5af7287_25 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文
第二十六条　烟草制品销售者未在售烟场所的明显位置设置吸烟有害健康和禁止向未成年人出售烟草制品的标识的，由相关监管部门予以警告，责令限期改正；逾期不改正的，处以二百元以上二千元以下的罚款。
烟草制品销售者向未成年人出售烟草制品的，由相关监管部门责令改正，予以警告，并处五百元以上五千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_0910a5af7287_26 := inBand 20000 200000
theorem rule_0910a5af7287_26 (fen : Nat) :
    check_0910a5af7287_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0910a5af7287_26 19999, check_0910a5af7287_26 20000, check_0910a5af7287_26 200000, check_0910a5af7287_26 200001) =
    (false, true, true, false) := by decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文
第二十七条　烟草烟雾浓度监测结果不合格的单位，由卫生健康行政主管部门负责通报，由不合格单位控烟工作的责任人负责整改，拒不改正或者整改不合格的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_0910a5af7287_27 := inBand 200000 1000000
theorem rule_0910a5af7287_27 (fen : Nat) :
    check_0910a5af7287_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0910a5af7287_27 199999, check_0910a5af7287_27 200000, check_0910a5af7287_27 1000000, check_0910a5af7287_27 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第十条　对于违法养犬行为，任何单位和个人有权进行劝阻、举报和投诉。
公安机关应当公布举报、投诉电话、信箱、电子邮箱，接到举报、投诉后应当登记，及时处理，并在十个工作日内将处理情况告知举报人、投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_f2baaa8d7e87_10 := remaining .workday 10
theorem rule_f2baaa8d7e87_10 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f2baaa8d7e87_10 .workday 9, check_f2baaa8d7e87_10 .workday 10, check_f2baaa8d7e87_10 .workday 11, check_f2baaa8d7e87_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十条　严格管理区内未登记的犬只，自取得狂犬病等免疫证明之日起十五日内，养犬人应当携犬只到所在地公安机关指定地点办理养犬登记。
日数余量 · 「自取得狂犬病等免疫证明之日起十五日内」
-/
def check_f2baaa8d7e87_20 := remaining .day 15
theorem rule_f2baaa8d7e87_20 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f2baaa8d7e87_20 .day 14, check_f2baaa8d7e87_20 .day 15, check_f2baaa8d7e87_20 .day 16, check_f2baaa8d7e87_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十三条　公安机关收到个人养犬申请，应当在二个工作日内作出是否准予登记的决定。需要进一步核实或者有其他特殊情况的，经登记机关负责人同意，可以延长至五个工作日内办理登记手续，并向养犬人说明理由。
公安机关收到单位养犬申请，应当对养犬的必要性及拟养犬只的品种及数量认真审查，应当在五个工作日内作出是否准予登记的决定。
公安机关应当为准予登记的，发放养犬登记证；对不予登记的，书面说明理由，并告知申请人十日内将犬只自行处置或者送到犬只留检所。
养犬人违反本条例规定，一年内被行政处罚累计达三次，或者被没收犬只、注销犬只登记证的，自最后一次行政处罚作出之日起二年内不予办理犬只登记。
工作日数余量 · 「二个工作日内」
-/
def check_f2baaa8d7e87_23 := remaining .workday 2
theorem rule_f2baaa8d7e87_23 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_f2baaa8d7e87_23 .workday 1, check_f2baaa8d7e87_23 .workday 2, check_f2baaa8d7e87_23 .workday 3, check_f2baaa8d7e87_23 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十七条　养犬人饲养的犬只死亡的，应当在十五日内到原犬只登记机关办理注销手续。
日数余量 · 「十五日内」
-/
def check_f2baaa8d7e87_27 := remaining .day 15
theorem rule_f2baaa8d7e87_27 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f2baaa8d7e87_27 .day 14, check_f2baaa8d7e87_27 .day 15, check_f2baaa8d7e87_27 .day 16, check_f2baaa8d7e87_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十八条　犬只免疫证明由市畜牧兽医行政部门统一印制发放，养犬登记证由市公安机关统一定制发放。犬只免疫证明、养犬登记证遗失或者损毁的，养犬人应当在十五日内到原发证机关补办。
犬只免疫和养犬登记应当做到科学规范，方便群众。
日数余量 · 「十五日内」
-/
def check_f2baaa8d7e87_28 := remaining .day 15
theorem rule_f2baaa8d7e87_28 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f2baaa8d7e87_28 .day 14, check_f2baaa8d7e87_28 .day 15, check_f2baaa8d7e87_28 .day 16, check_f2baaa8d7e87_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第四十二条　开设犬只养殖、销售、诊疗、培训、展览、表演等经营场所的，经营者应当自经营之日起十五日内向所在地的区（县）公安机关备案。
举办犬只展览、表演等活动的，组织者应当在活动开始七日前向活动所在地的区（县）公安机关备案。
日数余量 · 「自经营之日起十五日内」
-/
def check_f2baaa8d7e87_42 := remaining .day 15
theorem rule_f2baaa8d7e87_42 (used : Nat) :
    (∃ r : Int, check_f2baaa8d7e87_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f2baaa8d7e87_42 .day 14, check_f2baaa8d7e87_42 .day 15, check_f2baaa8d7e87_42 .day 16, check_f2baaa8d7e87_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第四十八条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第十七条第一款、第二款规定的，责令限期自行处置；逾期不处置的，处以每只五千元罚款，并没收犬只。
（二）违反本条例第二十条规定的，责令限期补办手续，逾期仍不登记的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款，并没收犬只。
（三）违反本条例第二十四条、第二十六条规定的，责令限期改正；逾期不改正的，处以二百元以上一千元以下罚款。
（四）违反本条例第二十九条第一、二、三、八、九、十项规定的，给予警告；警告后仍不改正的，处二百元以上五百元以下罚款。
（五）违反本条例第二十九条第四、六项和第三十八条第二款规定的，给予警告；警告后仍不改正的，处五百元以上二千元以下罚款。
（六）违反本条例第二十九条第五项规定的，没收犬只，吊销养犬登记证，处以二千元罚款。
（七）违反本条例第三十条第一、二、三、四、六、七、八项规定的，责令改正；拒不改正的，处以二百元以下罚款。
（八）违反本条例第三十一条第一款第一、二、三、四、五、六、八项规定的，责令改正；拒不改正的，处以二百元以下罚款。
（九）违反本条例第三十三条规定，造成轻微伤害且当事人之间达成谅解并对损害赔偿协商一致的，给予警告或者处以五百元以下的罚款；造成轻微伤害以上的损害且当事人之间对损害赔偿协商不一致的，没收犬只，吊销养犬登记证，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上五千元以下罚款。构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；对被伤害人造成损害的，应当承担侵权责任。
（十）违反本条例第四十二条规定的，责令限期改正;逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f2baaa8d7e87_48 := inBand 20000 50000
theorem rule_f2baaa8d7e87_48 (fen : Nat) :
    check_f2baaa8d7e87_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f2baaa8d7e87_48 19999, check_f2baaa8d7e87_48 20000, check_f2baaa8d7e87_48 50000, check_f2baaa8d7e87_48 50001) =
    (false, true, true, false) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第四十九条　违反本条例规定，有下列行为之一的，由城管行政执法部门予以处罚：
（一）违反本条例第二十九条第七项规定的，责令改正，并处以一百元以下罚款。
（二）违反本条例第三十条第五项规定的，责令改正；拒不改正的，处以二百元以下罚款。
（三）
违反本条例第三十一条第一款第七项规定的，责令改正；拒不改正的，处以二百元以下罚款。
（四）
违反本条例四十四条第二款规定的，处以五百元以上一千元以下罚款，并没收占道售犬设施和犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f2baaa8d7e87_49 := inBand 50000 100000
theorem rule_f2baaa8d7e87_49 (fen : Nat) :
    check_f2baaa8d7e87_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f2baaa8d7e87_49 49999, check_f2baaa8d7e87_49 50000, check_f2baaa8d7e87_49 100000, check_f2baaa8d7e87_49 100001) =
    (false, true, true, false) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第五十九条　养老服务从业人员应当恪守职业精神，遵守行业规范，努力提高专业水平和服务质量。养老服务从业人员不得有下列行为：
（一）谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）其他违反法律法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_e0f019f0edb5_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e0f019f0edb5_59 (x1 x2 x3 x4 : Bool) :
    check_e0f019f0edb5_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e0f019f0edb5_59, and_assoc]
example : (check_e0f019f0edb5_59 false false false false, check_e0f019f0edb5_59 false false false true, check_e0f019f0edb5_59 true false false false) =
    (false, true, true) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第六十五条　市、县（区）民政部门应当按照职责，依法受理有关养老服务投诉举报。接到投诉举报后，应当在二十个工作日内核实、处理，并将结果告知投诉人、举报人。
工作日数余量 · 「二十个工作日内」
-/
def check_e0f019f0edb5_65 := remaining .workday 20
theorem rule_e0f019f0edb5_65 (used : Nat) :
    (∃ r : Int, check_e0f019f0edb5_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_e0f019f0edb5_65 .workday 19, check_e0f019f0edb5_65 .workday 20, check_e0f019f0edb5_65 .workday 21, check_e0f019f0edb5_65 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第六十九条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_e0f019f0edb5_69 := reached 20250701
theorem rule_e0f019f0edb5_69 (d : Nat) (h : check_e0f019f0edb5_69 d) (later : Nat) (le : d ≤ later) :
    check_e0f019f0edb5_69 later := reached_later h le
example : ¬ check_e0f019f0edb5_69 20250630 ∧ check_e0f019f0edb5_69 20250701 := by
  unfold check_e0f019f0edb5_69 reached
  decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十二条　禁止在南北两山绿化建设范围内进行下列行为：
（一）擅自改变林地用途的；
（二）毁林开垦、开荒、烧荒的；
（三）擅自挖沙、采石、取土的；
（四）在非公墓区设置坟地、坟墓的；
（五）盗伐、滥伐树木的；
（六）放牧、猎捕野生动物的；
（七）倾倒、堆放垃圾和废渣，超标排放污水，毁坏林木植被或者对林木植被构成威胁的；
（八）擅自修建建（构）筑物的；
（九）毁坏林业基础设施的；
（十）其他损毁林地及林木的行为。
禁止行为 · 「禁止在南北两山绿化建设范围内进行下列行为：」
-/
def check_c7b9dc5af577_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c7b9dc5af577_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c7b9dc5af577_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c7b9dc5af577_32, and_assoc]
example : (check_c7b9dc5af577_32 false false false false false false false false false false, check_c7b9dc5af577_32 false false false false false false false false false true, check_c7b9dc5af577_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十五条　县（区）南北两山绿化主管部门根据承包合同和年度目标考核结果，对未完成当年绿化或者管护任务的绿化承包者，予以警告，责令其限期完成；逾期仍未完成的，处一万元以上五万元以下罚款；连续两年均未完成绿化或者管护任务又不采取措施改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c7b9dc5af577_35 := inBand 1000000 5000000
theorem rule_c7b9dc5af577_35 (fen : Nat) :
    check_c7b9dc5af577_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c7b9dc5af577_35 999999, check_c7b9dc5af577_35 1000000, check_c7b9dc5af577_35 5000000, check_c7b9dc5af577_35 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十六条　违反本条例规定，毁坏上水工程、道路等林业基础设施的，由县（区）南北两山绿化主管部门责令恢复原状，赔偿损失，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c7b9dc5af577_36 := inBand 100000 1000000
theorem rule_c7b9dc5af577_36 (fen : Nat) :
    check_c7b9dc5af577_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c7b9dc5af577_36 99999, check_c7b9dc5af577_36 100000, check_c7b9dc5af577_36 1000000, check_c7b9dc5af577_36 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第二十二条　规划批准并备案后，组织编制机关应当在三十日内向社会公布有关成果，法律、行政法规规定不得公开的规划成果除外。
总体规划、控制性详细规划及城镇重要地段修建性详细规划应当永久性公布。
县级以上人民政府城乡规划主管部门应当通过固定场馆或者在其官方网站对城乡规划进行公告、公布。
日数余量 · 「三十日内」
-/
def check_63e4f5ba690c_22 := remaining .day 30
theorem rule_63e4f5ba690c_22 (used : Nat) :
    (∃ r : Int, check_63e4f5ba690c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_63e4f5ba690c_22 .day 29, check_63e4f5ba690c_22 .day 30, check_63e4f5ba690c_22 .day 31, check_63e4f5ba690c_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第二十三条　总体规划、控制性详细规划、专项规划在批准后应当在十五日内按照法律、法规和规章的有关规定进行备案。
城市、县城的控制性详细规划，经本级人民政府批准后，报本级人民代表大会常务委员会和上一级人民政府备案。镇的控制性详细规划，报上一级人民政府审批。县人民政府所在地镇的控制性详细规划，由县人民政府城乡规划主管部门根据镇总体规划的要求组织编制，经县人民政府批准后，报本级人民代表大会常务委员会和上一级人民政府备案。
日数余量 · 「十五日内」
-/
def check_63e4f5ba690c_23 := remaining .day 15
theorem rule_63e4f5ba690c_23 (used : Nat) :
    (∃ r : Int, check_63e4f5ba690c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_63e4f5ba690c_23 .day 14, check_63e4f5ba690c_23 .day 15, check_63e4f5ba690c_23 .day 16, check_63e4f5ba690c_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第四十二条　城乡规划主管部门在核发建设工程规划许可证、乡村建设规划许可证前，应当对拟批准的建设项目的修建性详细规划、建设工程设计方案总平面图依法予以公示，公示时间不得少于七日。建设工程涉及利害关系人的，应当告知利害关系人。利害关系人要求听证的，应当组织听证。
与规划行政审批事项存在重大利害关系的单位和个人，对前款规定的公示事项有异议的，应当在法律、法规规定的期限内提出；要求听证的，应当提供利害关系证明材料，城乡规划主管部门应当在规定期限届满之日起七日内作出是否听证的决定，并告知申请人。
日数余量 · 「七日内」
-/
def check_63e4f5ba690c_42 := remaining .day 7
theorem rule_63e4f5ba690c_42 (used : Nat) :
    (∃ r : Int, check_63e4f5ba690c_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_63e4f5ba690c_42 .day 6, check_63e4f5ba690c_42 .day 7, check_63e4f5ba690c_42 .day 8, check_63e4f5ba690c_42 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第四十四条　城乡规划主管部门应当依法依规将审定的修建性详细规划、建设工程设计方案总平面图予以公布，公布时间不少于一年。
建设单位应当在领取施工许可证后十日内将审定的建设工程设计方案的总平面图，以公告牌等形式在建设项目现场的醒目位置公告至规划验收为止，并保持公告牌完好。
日数余量 · 「十日内」
-/
def check_63e4f5ba690c_44 := remaining .day 10
theorem rule_63e4f5ba690c_44 (used : Nat) :
    (∃ r : Int, check_63e4f5ba690c_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_63e4f5ba690c_44 .day 9, check_63e4f5ba690c_44 .day 10, check_63e4f5ba690c_44 .day 11, check_63e4f5ba690c_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第四十九条　有下列情形之一的，市、县人民政府城乡规划主管部门不得办理临时建设用地规划许可证：
（一）在历史文化街区核心保护区内设置临时建设的；
（二）影响控制性详细规划、基础设施和公共服务设施专项规划实施的；
（三）影响道路交通、公共安全、市容或者其他公共利益的；
（四）侵占公共绿地、水面和广场、公共停车场等活动场地的；
（五）侵占电力、通信、气象观测、河道、防洪保护区或者压占地下管线的；
（六）法律法规禁止的其他情形。
任一情形 · 「有下列情形之一的，市、县人民政府城乡规划主管部门不得办理临时建设用地规划许可证：」
-/
def check_63e4f5ba690c_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_63e4f5ba690c_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_63e4f5ba690c_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_63e4f5ba690c_49, and_assoc]
example : (check_63e4f5ba690c_49 false false false false false false, check_63e4f5ba690c_49 false false false false false true, check_63e4f5ba690c_49 true false false false false false) =
    (false, true, true) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第六十五条　各级人民政府、城乡规划主管部门或者其他有关部门应当公布举报、投诉途径，对违法建设的举报、投诉，应当记录并保存。属于本部门职责范围的，应当及时受理，并依法进行处理；不属于本部门职责范围的，应当及时转交有关部门，并告知举报、投诉人。
有关部门应当自接到举报之日起七个工作日内作出是否受理的决定，并在六十日内作出处理决定。六十日内无法作出处理决定的，经部门负责人批准，可以延长三十日。接受举报或者受理移交举报的部门，应当为举报人、控告人保密。
工作日数余量 · 「自接到举报之日起七个工作日内」
-/
def check_63e4f5ba690c_65 := remaining .workday 7
theorem rule_63e4f5ba690c_65 (used : Nat) :
    (∃ r : Int, check_63e4f5ba690c_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_63e4f5ba690c_65 .workday 6, check_63e4f5ba690c_65 .workday 7, check_63e4f5ba690c_65 .workday 8, check_63e4f5ba690c_65 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第七十六条　独立建设的隐蔽性管线等工程在覆埋前，未向城乡规划主管部门申请管位测量验收的，由城乡规划主管部门责令限期补报;逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_63e4f5ba690c_76 := inBand 1000000 5000000
theorem rule_63e4f5ba690c_76 (fen : Nat) :
    check_63e4f5ba690c_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_63e4f5ba690c_76 999999, check_63e4f5ba690c_76 1000000, check_63e4f5ba690c_76 5000000, check_63e4f5ba690c_76 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二十二条　申请从事公共汽车客运经营的，应当具备下列条件：
（一）依法注册的企业法人；
（二）有与线路经营规模相适应的运营车辆或者车辆购置资金、停车场、营业场所和运营资金；
（三）有与线路经营业务相适应的管理人员和从业人员；
（四）有符合要求的公共汽车客运服务设施或者与客运服务设施管理者达成使用协议的证明；
（五）有合理、可行的运营方案；
（六）有健全的运营、安全管理等制度；
（七）法律、法规规定的其他条件。
全部条件 · 「申请从事公共汽车客运经营的，应当具备下列条件：」
-/
def check_22902c37acd9_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_22902c37acd9_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_22902c37acd9_22 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_22902c37acd9_22, and_assoc]
example : (check_22902c37acd9_22 true true true true true true true, check_22902c37acd9_22 true true true true true true false, check_22902c37acd9_22 false true true true true true true) =
    (true, false, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二十五条　公共汽车客运经营者不得擅自停止运营。需要暂停运营的，应当提前九十日向道路运输管理机构提出书面申请；道路运输管理机构应当自收到申请之日起六十日内作出决定。
公共汽车客运经营者被依法注销线路运营权，或者经批准暂停运营，以及出现其他无法保障线路正常营运情况时，道路运输管理机构应当采取必要的措施，保证公众正常出行。
日数余量 · 「自收到申请之日起六十日内」
-/
def check_22902c37acd9_25 := remaining .day 60
theorem rule_22902c37acd9_25 (used : Nat) :
    (∃ r : Int, check_22902c37acd9_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_22902c37acd9_25 .day 59, check_22902c37acd9_25 .day 60, check_22902c37acd9_25 .day 61, check_22902c37acd9_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第三十一条　有下列情形之一的，经营者应当服从道路运输管理机构的统一调度，及时组织车辆、人员进行运输：
（一）主要客运集散地运力严重不足的；
（二）举行重大社会活动的；
（三）发生灾害、突发事件的；
（四）其他需要应急运输的情形。
任一情形 · 「有下列情形之一的，经营者应当服从道路运输管理机构的统一调度，及时组织车辆、人员进行运输：」
-/
def check_22902c37acd9_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22902c37acd9_31 (x1 x2 x3 x4 : Bool) :
    check_22902c37acd9_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22902c37acd9_31, and_assoc]
example : (check_22902c37acd9_31 false false false false, check_22902c37acd9_31 false false false true, check_22902c37acd9_31 true false false false) =
    (false, true, true) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十二条　违反本条例规定，经营者有下列行为之一的，由道路运输管理机构责令改正，并予以相应处罚：
（一）未经许可擅自从事公共汽车客运的，有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足二万元的，处三万以上十万以下的罚款；
（二）未按照规定检查、养护、维修公共汽车及客运设施的，处一千元以上五千元以下的罚款；
（三）未按照规定办理车辆营运证的，处三千元以上一万元以下的罚款；
（四）聘用不符合本条例规定的人员从事公共汽车客运服务的，处一千元以上三千元以下的罚款；
（五）对废弃的公共汽车设施没有及时拆除的，处三千元以上五千元以下的罚款。
任一情形 · 「违反本条例规定，经营者有下列行为之一的，由道路运输管理机构责令改正，并予以相应处罚：」
-/
def check_22902c37acd9_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_22902c37acd9_42 (x1 x2 x3 x4 x5 : Bool) :
    check_22902c37acd9_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_22902c37acd9_42, and_assoc]
example : (check_22902c37acd9_42 false false false false false, check_22902c37acd9_42 false false false false true, check_22902c37acd9_42 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十三条　违反本条例规定，经营者有下列行为之一的，由道路运输管理机构责令改正，并予以相应处罚：
（一）擅自停止运营的，处一千元以上三千元以下罚款；
（二）未按照道路运输管理机构确定的运营方案组织运营的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；情节特别严重的，取消公共汽车客运经营权；
（三）未制定应急预案并组织演练的，处一万元以下的罚款；发生影响运营安全的突发事件，未按照应急预案的规定采取应急处置措施，造成严重后果的，处二万元以上三万元以下的罚款；
（四）未及时将公共汽车客运驾驶员的培训考试情况向道路运输管理机构备案的，处一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，经营者有下列行为之一的，由道路运输管理机构责令改正，并予以相应处罚：」
-/
def check_22902c37acd9_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22902c37acd9_43 (x1 x2 x3 x4 : Bool) :
    check_22902c37acd9_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22902c37acd9_43, and_assoc]
example : (check_22902c37acd9_43 false false false false, check_22902c37acd9_43 false false false true, check_22902c37acd9_43 true false false false) =
    (false, true, true) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十四条　违反本条例规定，经营者有下列行为之一的，由道路运输管理机构责令改正，处二万元以上三万元以下罚款，有违法所得的，依法没收违法所得；造成损失的，依法承担赔偿责任；情节严重的，可以收回其运营权：
(一)允许其他车辆挂靠从事公共汽车客运的；
(二)线路运营权被依法收回后继续经营的；
(三)取得公共汽车客运线路运营权超过六个月未运营的；
(四) 不服从紧急运输统一调度的。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_22902c37acd9_44 := inBand 2000000 3000000
theorem rule_22902c37acd9_44 (fen : Nat) :
    check_22902c37acd9_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_22902c37acd9_44 1999999, check_22902c37acd9_44 2000000, check_22902c37acd9_44 3000000, check_22902c37acd9_44 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十五条　违反本条例规定，单位或者个人有下列行为之一的，由道路运输管理机构责令改正，并对个人处一千元以下的罚款，对单位处五千元以下罚款，造成损失的，应当给予赔偿，构成犯罪的，依法追究刑事责任：
（一）损坏、窃取公共汽车及客运设施的；
（二）擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途的；
（三）遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌的；
（四）其他影响公共汽车客运设施正常、安全使用的行为。
任一情形 · 「违反本条例规定，单位或者个人有下列行为之一的，由道路运输管理机构责令改正，并对个人处一千元以下的罚款，对单位处五千元以下罚款，造成损失的，应当给予赔偿，构成犯罪的，依法追究刑事责任：」
-/
def check_22902c37acd9_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22902c37acd9_45 (x1 x2 x3 x4 : Bool) :
    check_22902c37acd9_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22902c37acd9_45, and_assoc]
example : (check_22902c37acd9_45 false false false false, check_22902c37acd9_45 false false false true, check_22902c37acd9_45 true false false false) =
    (false, true, true) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十六条　违反本条例规定，公共汽车客运驾驶员、乘务员有下列行为之一的，由道路运输管理机构责令改正，并处二百元以上一千元以下罚款：
（一）未按照规定线路行驶，擅自改道或者越站行驶的；
（二）载客充加燃料的；
（三）到站不停、拒载乘客、滞站揽客、中途甩客、站外上下乘客、随意变道抢道占道、通过人行横道线不礼让行人的；
（四）服务态度蛮横，语言不文明的；
（五）载客运营中有闲谈、使用手机等妨碍安全驾驶的；
（六）擅自停止车辆运营的；
（七）未及时对车辆运营中出现的突发情况进行处置的；
（八）其他违反运营服务有关规定的行为。
任一情形 · 「违反本条例规定，公共汽车客运驾驶员、乘务员有下列行为之一的，由道路运输管理机构责令改正，并处二百元以上一千元以下罚款：」
-/
def check_22902c37acd9_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_22902c37acd9_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_22902c37acd9_46 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_22902c37acd9_46, and_assoc]
example : (check_22902c37acd9_46 false false false false false false false false, check_22902c37acd9_46 false false false false false false false true, check_22902c37acd9_46 true false false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文
第七十四条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_8329ec8dcfcf_74 := reached 20230601
theorem rule_8329ec8dcfcf_74 (d : Nat) (h : check_8329ec8dcfcf_74 d) (later : Nat) (le : d ≤ later) :
    check_8329ec8dcfcf_74 later := reached_later h le
example : ¬ check_8329ec8dcfcf_74 20230531 ∧ check_8329ec8dcfcf_74 20230601 := by
  unfold check_8329ec8dcfcf_74 reached
  decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第十九条　在公共场所禁止下列影响市容和环境卫生的行为：
（一）随地吐痰、便溺；
（二）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（三）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（四）在人口集中地区和其他依法需要特别保护的地区焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质；
（五）从高空向下或者从建（构）筑物、车辆向外掷物、泼水、抛撒纸钱；
（六）在地面、线箱、墙壁、电杆、树上乱刻、乱涂、乱写、乱画、乱贴；
（七）其他损害公共环境卫生的行为。
禁止行为 · 「在公共场所禁止下列影响市容和环境卫生的行为：」
-/
def check_1fa8fa7fea79_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1fa8fa7fea79_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1fa8fa7fea79_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1fa8fa7fea79_19, and_assoc]
example : (check_1fa8fa7fea79_19 false false false false false false false, check_1fa8fa7fea79_19 false false false false false false true, check_1fa8fa7fea79_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第二十九条　违反本办法第七条规定的，由市容环境卫生主管部门会同自然资源部门责令其限期改造或者拆除；逾期未改造或者未拆除的，依法强制拆除，并可处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1fa8fa7fea79_29 := inBand 500000 2000000
theorem rule_1fa8fa7fea79_29 (fen : Nat) :
    check_1fa8fa7fea79_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1fa8fa7fea79_29 499999, check_1fa8fa7fea79_29 500000, check_1fa8fa7fea79_29 2000000, check_1fa8fa7fea79_29 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十条　违反本办法第八条规定的，由市容环境卫生主管部门责令其停止违法行为，限期清理或者拆除，并可对个人处一百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1fa8fa7fea79_30 := inBand 10000 50000
theorem rule_1fa8fa7fea79_30 (fen : Nat) :
    check_1fa8fa7fea79_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1fa8fa7fea79_30 9999, check_1fa8fa7fea79_30 10000, check_1fa8fa7fea79_30 50000, check_1fa8fa7fea79_30 50001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十二条　违反本办法第十三条第二款规定的，由市容环境卫生主管部门和公安机关交通管理部门按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。污染城市路面的，应当及时清除。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_1fa8fa7fea79_32 := inBand 200000 2000000
theorem rule_1fa8fa7fea79_32 (fen : Nat) :
    check_1fa8fa7fea79_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1fa8fa7fea79_32 199999, check_1fa8fa7fea79_32 200000, check_1fa8fa7fea79_32 2000000, check_1fa8fa7fea79_32 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十三条　违反本办法第十四条第一款规定的，由市容环境卫生主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1fa8fa7fea79_33 := inBand 200000 1000000
theorem rule_1fa8fa7fea79_33 (fen : Nat) :
    check_1fa8fa7fea79_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1fa8fa7fea79_33 199999, check_1fa8fa7fea79_33 200000, check_1fa8fa7fea79_33 1000000, check_1fa8fa7fea79_33 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十四条　违反本办法第十五条第一款、第十九条第（六）项规定的，由市容环境卫生主管部门给予警告，责令其限期改正或者清除，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1fa8fa7fea79_34 := inBand 10000 50000
theorem rule_1fa8fa7fea79_34 (fen : Nat) :
    check_1fa8fa7fea79_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1fa8fa7fea79_34 9999, check_1fa8fa7fea79_34 10000, check_1fa8fa7fea79_34 50000, check_1fa8fa7fea79_34 50001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十五条　违反本办法第十七条第一款第（一）、（二）、（三）、（四）项规定，不履行城市环境卫生责任区责任要求的，由市容环境卫生主管部门给予警告，责令其限期改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1fa8fa7fea79_35 := inBand 10000 100000
theorem rule_1fa8fa7fea79_35 (fen : Nat) :
    check_1fa8fa7fea79_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1fa8fa7fea79_35 9999, check_1fa8fa7fea79_35 10000, check_1fa8fa7fea79_35 100000, check_1fa8fa7fea79_35 100001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十六条　违反本办法第十九条第（一）项规定的，由市容环境卫生主管部门给予警告，责令其立即清除；不清除的，处十元以上一百元以下罚款。
违反本办法第十九条第（五）项规定的，由市容环境卫生主管部门给予警告，责令其立即改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处二百元以上一千元以下罚款。
罚款区间 · 「十元以上一百元以下罚款」
-/
def check_1fa8fa7fea79_36 := inBand 1000 10000
theorem rule_1fa8fa7fea79_36 (fen : Nat) :
    check_1fa8fa7fea79_36 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (check_1fa8fa7fea79_36 999, check_1fa8fa7fea79_36 1000, check_1fa8fa7fea79_36 10000, check_1fa8fa7fea79_36 10001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十七条　违反本办法第二十三条第一款规定的，由市容环境卫生主管部门责令其限期处理或者予以没收，并可处以每只（头）三十元以上二百元以下罚款。
罚款区间 · 「三十元以上二百元以下罚款」
-/
def check_1fa8fa7fea79_37 := inBand 3000 20000
theorem rule_1fa8fa7fea79_37 (fen : Nat) :
    check_1fa8fa7fea79_37 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 17000 :=
  offset_iff 3000 20000 fen (by decide)
example : (check_1fa8fa7fea79_37 2999, check_1fa8fa7fea79_37 3000, check_1fa8fa7fea79_37 20000, check_1fa8fa7fea79_37 20001) =
    (false, true, true, false) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文
第六十三条　违反本条例规定，在人口集中地区对树木、花草喷洒剧毒、高毒农药，或者在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由市、县（区）人民政府农业农村、园林绿化等部门责令改正，并可以处五百元以上二千元以下的罚款。
违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由市、县（区）城管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_50618bb65177_63 := inBand 1000000 10000000
theorem rule_50618bb65177_63 (fen : Nat) :
    check_50618bb65177_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_50618bb65177_63 999999, check_50618bb65177_63 1000000, check_50618bb65177_63 10000000, check_50618bb65177_63 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文
第六十四条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，致使超过排放标准排放油烟的，由市生态环境主管部门或者其派出机构责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）市场监管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例规定，在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）城管等部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款。拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_50618bb65177_64 := inBand 500000 5000000
theorem rule_50618bb65177_64 (fen : Nat) :
    check_50618bb65177_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_50618bb65177_64 499999, check_50618bb65177_64 500000, check_50618bb65177_64 5000000, check_50618bb65177_64 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文
第六十六条　违反本条例规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的，由公安机关依法予以处罚。
违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由市、县（区）市容环境卫生部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_50618bb65177_66 := inBand 1000000 10000000
theorem rule_50618bb65177_66 (fen : Nat) :
    check_50618bb65177_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_50618bb65177_66 999999, check_50618bb65177_66 1000000, check_50618bb65177_66 10000000, check_50618bb65177_66 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十八条　申请从事网约车经营的，应当向市、县（区）交通运输主管部门提出申请。
依照前款规定收到申请的交通运输主管部门，应当自受理之日起二十日内作出许可或者不予许可的决定。二十日内不能作出决定的，经实施机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。予以许可的，应当在十日内向申请人颁发网约车经营许可证；不予许可的，应当书面通知申请人并说明理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_b5f79c8eeb78_18 := remaining .day 20
theorem rule_b5f79c8eeb78_18 (used : Nat) :
    (∃ r : Int, check_b5f79c8eeb78_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b5f79c8eeb78_18 .day 19, check_b5f79c8eeb78_18 .day 20, check_b5f79c8eeb78_18 .day 21, check_b5f79c8eeb78_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十四条　申请从事客运出租汽车经营的驾驶员，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证，并有三年以上驾驶经历；
（二）无暴力犯罪记录、无交通肇事犯罪记录、无危险驾驶犯罪记录、无吸毒记录、无饮酒后驾驶记录、最近连续三个记分周期内没有记满十二分记录、三年内无重大以上交通责任事故记录；
（三）年龄不超过六十周岁；
（四）经市交通运输主管部门考试合格，并取得从业资格证。
全部条件 · 「申请从事客运出租汽车经营的驾驶员，应当符合下列条件：」
-/
def check_b5f79c8eeb78_24 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_b5f79c8eeb78_24 (x1 x2 x3 x4 : Bool) :
    check_b5f79c8eeb78_24 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_b5f79c8eeb78_24, and_assoc]
example : (check_b5f79c8eeb78_24 true true true true, check_b5f79c8eeb78_24 true true true false, check_b5f79c8eeb78_24 false true true true) =
    (true, false, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十五条　市交通运输主管部门对符合申请条件的申请人，应当按照出租汽车驾驶员从业资格考试工作规范及时安排考试。考试合格的，市交通运输管理部门应当自考试成绩公布之日起十日内向客运出租汽车驾驶员核发从业资格证。
从业资格证由市交通运输主管部门统一印制，其考务及证件印制相关费用列入市级财政预算。鼓励推广使用从业资格电子证件。采用电子证件的，应当包含证件式样所确定的相关信息。
日数余量 · 「自考试成绩公布之日起十日内」
-/
def check_b5f79c8eeb78_25 := remaining .day 10
theorem rule_b5f79c8eeb78_25 (used : Nat) :
    (∃ r : Int, check_b5f79c8eeb78_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b5f79c8eeb78_25 .day 9, check_b5f79c8eeb78_25 .day 10, check_b5f79c8eeb78_25 .day 11, check_b5f79c8eeb78_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十七条　客运出租汽车驾驶员在从业资格注册有效期内，与客运出租汽车经营者解除劳动合同、经营合同或者不再从业的，应当在二十日内向原注册机关报告，并申请注销注册。
客运出租汽车驾驶员变更服务单位的，应当重新申请注册。
日数余量 · 「二十日内」
-/
def check_b5f79c8eeb78_27 := remaining .day 20
theorem rule_b5f79c8eeb78_27 (used : Nat) :
    (∃ r : Int, check_b5f79c8eeb78_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b5f79c8eeb78_27 .day 19, check_b5f79c8eeb78_27 .day 20, check_b5f79c8eeb78_27 .day 21, check_b5f79c8eeb78_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十八条　客运出租汽车经营者应当遵守下列规定：
（一）依法投保承运人责任险，充分保障乘客权益；
（二）发生运输安全事故，应当及时向事故发生地公安机关交通管理部门、应急部门和交通运输主管部门报告，不得迟报、瞒报、谎报；
（三）不得擅自终止客运出租汽车经营，不得出租或者擅自转让客运出租汽车车辆经营权；
（四）监督驾驶员不得出租、出借、涂改或者使用他人从业资格证及其他证件，不得转包经营；
（五）督促驾驶员在许可的经营区域内从事经营活动，超出许可经营区域的，起讫点一端应当在许可经营区域内；
（六）组织车辆按照规定参加审验和安全性能检测，对车辆进行维护并保存维护记录，保证车辆技术状况良好，设施设备正常运转，营运标志完好；
（七）建立投诉监督制度，公布投诉监督电话和方式，二十四小时受理乘客咨询、投诉、遗失物查找等事宜，并在受理后三个工作日内处理完毕；
（八）保障驾驶员合理休息时间，采取技术措施防止疲劳驾驶；
（九）保证提供营运服务的车辆和聘用的驾驶员持有效的道路运输证、从业资格证；
（十）将营运信息、车辆运行和服务监控数据以及其他必要的营运资料实时、准确、完整地传输至政府监管平台；
（十一）配合执法部门监督检查，按照有关规定如实提供与经营活动有关数据及信息；
（十二）依法与驾驶员签订劳动合同或者经营合同，明确双方权利义务，开展有关法律法规、职业道德、服务规范、安全运营、设备使用等方面的培训，维护和保障驾驶员的合法权益；
（十三）法律、法规和国家规定的其他要求。
鼓励经营者在发生运输安全事故时先行垫付乘客损失。
鼓励经营者配合政府做好有关应急保障工作。
工作日数余量 · 「三个工作日内」
-/
def check_b5f79c8eeb78_28 := remaining .workday 3
theorem rule_b5f79c8eeb78_28 (used : Nat) :
    (∃ r : Int, check_b5f79c8eeb78_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b5f79c8eeb78_28 .workday 2, check_b5f79c8eeb78_28 .workday 3, check_b5f79c8eeb78_28 .workday 4, check_b5f79c8eeb78_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第三十六条　驾驶员在从事巡游车营运服务过程中有下列行为之一的，乘客有权拒绝支付车费：
（一）不按照规定的计程计价方式和标准收费的；
（二）不出具相应车费发票的；
（三）因发生道路交通安全违法行为接受处理，不能将乘客及时送达目的地的；
（四）未经乘客允许另载其他乘客的。
任一情形 · 「驾驶员在从事巡游车营运服务过程中有下列行为之一的，乘客有权拒绝支付车费：」
-/
def check_b5f79c8eeb78_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5f79c8eeb78_36 (x1 x2 x3 x4 : Bool) :
    check_b5f79c8eeb78_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5f79c8eeb78_36, and_assoc]
example : (check_b5f79c8eeb78_36 false false false false, check_b5f79c8eeb78_36 false false false true, check_b5f79c8eeb78_36 true false false false) =
    (false, true, true) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第四十六条　市、县（区）交通运输主管部门应当建立健全客运出租汽车行业监管制度，对客运出租汽车经营活动实施监督检查，履行下列职责：
（一）依法查处违法经营行为，维护乘客合法权益及客运出租汽车正常营运秩序；
（二）受理相关投诉举报，对投诉举报应当在五个工作日内做出答复和处理；
（三）建立完善以乘客评价为主要内容的考核体系和标准，每年对客运出租汽车经营者和驾驶员开展服务质量信誉考核，客运出租汽车经营者质量信誉考核结果应当向社会公开，并纳入全市公共信用信息平台；
（四）指导行业协会开展行业自律工作；
（五）法律法规规定的其他职责。
交通运输主管部门应当重点在客运出租汽车经营场所、机场、车站等交通枢纽和景区、宾馆、道路等游客集散地实施监督检查，必要时可以依法设立管理站点，安装非现场执法设施。
工作日数余量 · 「五个工作日内」
-/
def check_b5f79c8eeb78_46 := remaining .workday 5
theorem rule_b5f79c8eeb78_46 (used : Nat) :
    (∃ r : Int, check_b5f79c8eeb78_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b5f79c8eeb78_46 .workday 4, check_b5f79c8eeb78_46 .workday 5, check_b5f79c8eeb78_46 .workday 6, check_b5f79c8eeb78_46 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第五十三条　违反本条例规定，未取得巡游车经营许可，擅自从事巡游车经营活动的，由市、县（区）交通运输主管部门责令改正，并处五千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，未取得网约车经营许可，擅自从事或者变相从事网约车经营活动的，由市、县（区）交通运输主管部门责令改正，予以警告，并处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b5f79c8eeb78_53 := inBand 500000 2000000
theorem rule_b5f79c8eeb78_53 (fen : Nat) :
    check_b5f79c8eeb78_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b5f79c8eeb78_53 499999, check_b5f79c8eeb78_53 500000, check_b5f79c8eeb78_53 2000000, check_b5f79c8eeb78_53 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第五十六条　违反本条例规定，客运出租汽车经营者有下列情形之一的，由市、县（区）交通运输主管部门责令限期改正；逾期不改的，处五千元以上一万元以下罚款：
（一）未按照规定为车辆配备卫星定位装置、智能视频监控装置和应急报警装置的；
（二）配备的卫星定位装置、智能视频监控装置和应急报警装置未接入符合条件的监控平台的；
（三）因经营者过错导致配备的卫星定位装置、智能视频监控装置和应急报警装置不能正常使用的；
（四）未按照规定配备其他设备的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b5f79c8eeb78_56 := inBand 500000 1000000
theorem rule_b5f79c8eeb78_56 (fen : Nat) :
    check_b5f79c8eeb78_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b5f79c8eeb78_56 499999, check_b5f79c8eeb78_56 500000, check_b5f79c8eeb78_56 1000000, check_b5f79c8eeb78_56 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第五十七条　违反本条例规定，巡游车经营者有下列行为之一的，由市、县（区）交通运输主管部门责令改正，并处五千元以上一万元以下罚款：
（一）擅自暂停、终止巡游车经营的；
（二）出租或者擅自转让巡游车车辆经营权的；
（三）巡游车驾驶员转包经营未及时纠正不当行为的；
（四）未按照规定保证车辆技术状况良好的；
（五）未按照规定建立投诉监督处理制度或者投诉处理时限、质量等不符合相关规定的。
任一情形 · 「违反本条例规定，巡游车经营者有下列行为之一的，由市、县（区）交通运输主管部门责令改正，并处五千元以上一万元以下罚款：」
-/
def check_b5f79c8eeb78_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b5f79c8eeb78_57 (x1 x2 x3 x4 x5 : Bool) :
    check_b5f79c8eeb78_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b5f79c8eeb78_57, and_assoc]
example : (check_b5f79c8eeb78_57 false false false false false, check_b5f79c8eeb78_57 false false false false true, check_b5f79c8eeb78_57 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第五十八条　违反本条例规定，巡游车经营者有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处三千元以上一万元以下罚款：
（一）未按照规定向驾驶员公开收费项目、收费标准的；
（二）未按照规定安排专人通过车辆动态监督管理平台对驾驶员日常服务行为进行监督并及时纠正不当行为的。
任一情形 · 「违反本条例规定，巡游车经营者有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处三千元以上一万元以下罚款：」
-/
def check_b5f79c8eeb78_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b5f79c8eeb78_58 (x1 x2 : Bool) :
    check_b5f79c8eeb78_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b5f79c8eeb78_58]
example : (check_b5f79c8eeb78_58 false false, check_b5f79c8eeb78_58 false true, check_b5f79c8eeb78_58 true false) =
    (false, true, true) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第五十九条　违反本条例规定，网约车经营者有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）未按照规定向政府监管平台传输相关数据，或者拒不配合相关主管部门调取查阅相关数据信息的；
（二）未按照规定记录、保存发布服务信息、交易信息，或者保存信息时间不符合规定时间要求的；
（三）未按照规定实时采集实际承运车辆、驾驶员轨迹信息的；
（四）未按照规定公开对驾驶员、乘客的派单机制的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b5f79c8eeb78_59 := inBand 500000 1000000
theorem rule_b5f79c8eeb78_59 (fen : Nat) :
    check_b5f79c8eeb78_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b5f79c8eeb78_59 499999, check_b5f79c8eeb78_59 500000, check_b5f79c8eeb78_59 1000000, check_b5f79c8eeb78_59 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第六十条　违反本条例规定，巡游车驾驶员有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处二百元以上五百元以下罚款：
（一）拒载、议价、途中甩客或者故意绕道行驶的；
（二）未经乘客同意搭载其他乘客的；
（三）不按照规定使用计程计价设备、违规收费的；
（四）不按照规定出具相应车费票据的；
（五）不按照规定使用巡游出租汽车相关设备的；
（六）接受巡游出租汽车电召任务后未履行约定的；
（七）不按照规定使用文明用语，车容车貌不符合要求的；
（八）在机场、火车站、汽车客运站、港口、地铁出入口、公共交通枢纽、景区等客流集散地不服从调度兜揽乘客的。
任一情形 · 「违反本条例规定，巡游车驾驶员有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处二百元以上五百元以下罚款：」
-/
def check_b5f79c8eeb78_60 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b5f79c8eeb78_60 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b5f79c8eeb78_60 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b5f79c8eeb78_60, and_assoc]
example : (check_b5f79c8eeb78_60 false false false false false false false false, check_b5f79c8eeb78_60 false false false false false false false true, check_b5f79c8eeb78_60 true false false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第六十一条　违反本条例规定，网约车驾驶员有下列情形之一的，由市、县（区）交通运输主管部门责令改正，处五十元以上二百元以下罚款：
（一）途中甩客或者故意绕道行驶的；
（二）违规收费的；
（三）对举报、投诉其服务质量或者对其服务作出不满意评价的乘客实施报复行为的。
网约车驾驶员不再具备从业条件或者有严重违法行为的，由市、县（区）交通运输主管部门依据相关法律法规的有关规定撤销或者吊销从业资格证件。
对网约车驾驶员的行政处罚信息计入驾驶员和网约车平台公司信用记录。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b5f79c8eeb78_61 := inBand 5000 20000
theorem rule_b5f79c8eeb78_61 (fen : Nat) :
    check_b5f79c8eeb78_61 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b5f79c8eeb78_61 4999, check_b5f79c8eeb78_61 5000, check_b5f79c8eeb78_61 20000, check_b5f79c8eeb78_61 20001) =
    (false, true, true, false) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第三十四条　城市道路范围内禁止下列行为：
（一）擅自占用或者挖掘城市道路；
（二）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（三）机动车在非指定的城市道路上试刹车；
（四）擅自在城市道路上建设建筑物、构筑物；
（五）其他损坏、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_2d08586e9de8_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2d08586e9de8_34 (x1 x2 x3 x4 x5 : Bool) :
    check_2d08586e9de8_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2d08586e9de8_34, and_assoc]
example : (check_2d08586e9de8_34 false false false false false, check_2d08586e9de8_34 false false false false true, check_2d08586e9de8_34 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第三十八条　城市桥梁设施范围内禁止下列行为：
（一）机动车在桥梁上试刹车；
（二）架设压力在每平方厘米四公斤（0.4兆帕）以上的燃气（煤气）管道、十千伏以上的高压电力线；
（三）敷设污水管以及其他含有易燃、易爆、有毒或者腐蚀性液、气体的管线；
（四）擅自在桥梁设施上设置广告牌或者其他挂浮物；
（五）超限机动车辆、履带车、铁轮车等擅自在城市桥梁上行驶；
（六）其他损坏桥梁和威胁桥梁安全的行为。
禁止行为 · 「城市桥梁设施范围内禁止下列行为：」
-/
def check_2d08586e9de8_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2d08586e9de8_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2d08586e9de8_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2d08586e9de8_38, and_assoc]
example : (check_2d08586e9de8_38 false false false false false false, check_2d08586e9de8_38 false false false false false true, check_2d08586e9de8_38 true false false false false false) =
    (false, true, true) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十二条　违反本条例第二十五条第三款规定，所有权人或者管理人对沉降、丢失、损坏的设施未立即采取安全保护措施，或者未及时进行补缺、修复、移除的，由市政设施行政主管部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2d08586e9de8_52 := inBand 200000 2000000
theorem rule_2d08586e9de8_52 (fen : Nat) :
    check_2d08586e9de8_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d08586e9de8_52 199999, check_2d08586e9de8_52 200000, check_2d08586e9de8_52 2000000, check_2d08586e9de8_52 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十三条　违反本条例第三十二条第（一）（二）（三）项规定的，由市政设施行政主管部门或者其他有关部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2d08586e9de8_53 := inBand 200000 2000000
theorem rule_2d08586e9de8_53 (fen : Nat) :
    check_2d08586e9de8_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d08586e9de8_53 199999, check_2d08586e9de8_53 200000, check_2d08586e9de8_53 2000000, check_2d08586e9de8_53 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十五条　违反本条例第三十八条规定，损坏桥梁和威胁桥梁安全的，由市政设施行政主管部门或者其他有关部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2d08586e9de8_55 := inBand 200000 2000000
theorem rule_2d08586e9de8_55 (fen : Nat) :
    check_2d08586e9de8_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d08586e9de8_55 199999, check_2d08586e9de8_55 200000, check_2d08586e9de8_55 2000000, check_2d08586e9de8_55 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十六条　违反本条例第四十五条规定，从事危及城市排水设施安全行为的，由市政设施行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_2d08586e9de8_56 := inBand 10000000 30000000
theorem rule_2d08586e9de8_56 (fen : Nat) :
    check_2d08586e9de8_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2d08586e9de8_56 9999999, check_2d08586e9de8_56 10000000, check_2d08586e9de8_56 30000000, check_2d08586e9de8_56 30000001) =
    (false, true, true, false) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十七条　违反本条例第四十九条规定，损坏城市照明设施的，由市政设施行政主管部门责令限期改正，对个人处二百元以上一千元以下罚款，对单位处一千元以上三万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2d08586e9de8_57 := inBand 20000 100000
theorem rule_2d08586e9de8_57 (fen : Nat) :
    check_2d08586e9de8_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2d08586e9de8_57 19999, check_2d08586e9de8_57 20000, check_2d08586e9de8_57 100000, check_2d08586e9de8_57 100001) =
    (false, true, true, false) := by decide

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文
第五十五条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_24ab4220355f_55 := reached 20250901
theorem rule_24ab4220355f_55 (d : Nat) (h : check_24ab4220355f_55 d) (later : Nat) (le : d ≤ later) :
    check_24ab4220355f_55 later := reached_later h le
example : ¬ check_24ab4220355f_55 20250831 ∧ check_24ab4220355f_55 20250901 := by
  unfold check_24ab4220355f_55 reached
  decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十六条　违反本条例第二十四条之规定，由农业行政主管部门责令改正；逾期不改正的，可处以两千元以上两万元以下罚款。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def check_903d833d992e_36 := inBand 200000 2000000
theorem rule_903d833d992e_36 (fen : Nat) :
    check_903d833d992e_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_903d833d992e_36 199999, check_903d833d992e_36 200000, check_903d833d992e_36 2000000, check_903d833d992e_36 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十七条　违反本条例第二十五条之规定，拒绝接受依法进行无公害蔬菜质量监督检查的，或者在被监督检查时弄虚作假的，由农业行政主管部门给予警告，责令改正；拒不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_903d833d992e_37 := inBand 100000 300000
theorem rule_903d833d992e_37 (fen : Nat) :
    check_903d833d992e_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_903d833d992e_37 99999, check_903d833d992e_37 100000, check_903d833d992e_37 300000, check_903d833d992e_37 300001) =
    (false, true, true, false) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十八条　违反本条例第二十六条之规定，无公害蔬菜批发市场、超市、农贸市场、社区市场发现销售不符合无公害蔬菜质量安全标准，隐瞒不报并允许其继续销售的，由农业行政主管部门责令改正，处两千元以上两万元以下罚款。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def check_903d833d992e_38 := inBand 200000 2000000
theorem rule_903d833d992e_38 (fen : Nat) :
    check_903d833d992e_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_903d833d992e_38 199999, check_903d833d992e_38 200000, check_903d833d992e_38 2000000, check_903d833d992e_38 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文
第二十条　办理丧事活动应当文明、节俭，遵守环境卫生和交通管理的规定，维护公共秩序和公共安全。
禁止下列行为：
（一）在运送遗体过程中沿途抛撒纸钱；
（二）在办理丧事中搞封建迷信活动；
（三）在城区广场、道路、学校、医院等公共场所搭设灵棚、举行悼念仪式；
（四）侵害他人的合法权益。
禁止行为 · 「禁止下列行为：」
-/
def check_1bbf353f357e_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1bbf353f357e_20 (x1 x2 x3 x4 : Bool) :
    check_1bbf353f357e_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1bbf353f357e_20, and_assoc]
example : (check_1bbf353f357e_20 false false false false, check_1bbf353f357e_20 false false false true, check_1bbf353f357e_20 true false false false) =
    (false, true, true) := by decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文
第二十二条　单位和个人制造、销售殡葬设备、殡葬用品，从事殡葬服务，由民政部门批准，按照国家有关规定向工商行政管理部门申领营业执照。
民政部门应当会同工商行政管理部门对制造、销售花圈、寿衣、石碑的店铺加强管理，使其保持适当数量，合法文明经营。
禁止下列行为：
（一）未经批准制造、销售殡葬设备、殡葬用品和从事殡葬服务活动；
（二）在火葬区域内制造、销售棺材等土葬用品；
（三）制造、销售封建迷信的纸钱、纸扎等殡葬用品；
（四）在主要街道、公路干线两侧及经营门点户外悬挂、堆放、展示殡葬用品。
禁止行为 · 「禁止下列行为：」
-/
def check_1bbf353f357e_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1bbf353f357e_22 (x1 x2 x3 x4 : Bool) :
    check_1bbf353f357e_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1bbf353f357e_22, and_assoc]
example : (check_1bbf353f357e_22 false false false false, check_1bbf353f357e_22 false false false true, check_1bbf353f357e_22 true false false false) =
    (false, true, true) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文
第三十七条　有下列情形之一，可能发生气象灾害的，在适合人工影响天气作业的天气条件形成时应当实施人工影响天气作业：
（一）已出现干旱，预计旱情将会加重的；
（二）可能出现严重冰雹天气的；
（三）发生森林草原火灾或者长期处于高火险时段的；
（四）出现突发性公共污染事件的；
（五）其他需要实施人工影响天气作业的情形。
任一情形 · 「有下列情形之一，可能发生气象灾害的，在适合人工影响天气作业的天气条件形成时应当实施人工影响天气作业：」
-/
def check_dd3e8bf2a08b_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dd3e8bf2a08b_37 (x1 x2 x3 x4 x5 : Bool) :
    check_dd3e8bf2a08b_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dd3e8bf2a08b_37, and_assoc]
example : (check_dd3e8bf2a08b_37 false false false false false, check_dd3e8bf2a08b_37 false false false false true, check_dd3e8bf2a08b_37 true false false false false) =
    (false, true, true) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文
第五十二条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_dd3e8bf2a08b_52 := reached 20201001
theorem rule_dd3e8bf2a08b_52 (d : Nat) (h : check_dd3e8bf2a08b_52 d) (later : Nat) (le : d ≤ later) :
    check_dd3e8bf2a08b_52 later := reached_later h le
example : ¬ check_dd3e8bf2a08b_52 20200930 ∧ check_dd3e8bf2a08b_52 20201001 := by
  unfold check_dd3e8bf2a08b_52 reached
  decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文
第四十一条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_f772148ff8c2_41 := reached 20240801
theorem rule_f772148ff8c2_41 (d : Nat) (h : check_f772148ff8c2_41 d) (later : Nat) (le : d ≤ later) :
    check_f772148ff8c2_41 later := reached_later h le
example : ¬ check_f772148ff8c2_41 20240731 ∧ check_f772148ff8c2_41 20240801 := by
  unfold check_f772148ff8c2_41 reached
  decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第十条　本市禁止烟花爆竹生产企业实施下列行为：
（一）使用退役双（多）基发射药或直接使用退役单基发射药生产烟花爆竹；
（二）使用氯酸钾生产烟花爆竹；
（三）生产个人燃放的小礼花类、摩擦类、烟雾类和内筒型组合烟花等危险性大的烟花爆竹；
（四）生产法律法规禁止的其他类型的烟花爆竹或者用法律法规禁止的原材料生产烟花爆竹。
禁止行为 · 「本市禁止烟花爆竹生产企业实施下列行为：」
-/
def check_ce5c991bd739_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce5c991bd739_10 (x1 x2 x3 x4 : Bool) :
    check_ce5c991bd739_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce5c991bd739_10, and_assoc]
example : (check_ce5c991bd739_10 false false false false, check_ce5c991bd739_10 false false false true, check_ce5c991bd739_10 true false false false) =
    (false, true, true) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十条　生产烟花爆竹的企业违反本条例规定，有下列行为之一的，由应急管理部门责令限期改正，并处以一万元以上五万元以下的罚款；逾期不改正的，责令停产停业整顿，情节严重的，吊销安全生产许可证：
（一）使用退役双（多）基发射药或直接使用退役单基发射药生产烟花爆竹的；
（二）使用氯酸钾生产烟花爆竹的；
（三）生产个人燃放的小礼花类、摩擦类、烟雾类和内筒型组合烟花等危险性大的烟花爆竹；
（四）生产法律法规禁止的其他类型的烟花爆竹或者用法律法规禁止的原材料生产烟花爆竹。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ce5c991bd739_30 := inBand 1000000 5000000
theorem rule_ce5c991bd739_30 (fen : Nat) :
    check_ce5c991bd739_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ce5c991bd739_30 999999, check_ce5c991bd739_30 1000000, check_ce5c991bd739_30 5000000, check_ce5c991bd739_30 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十一条　烟花爆竹批发企业、零售经营者有下列行为之一的，由应急管理部门责令停止非法经营活动，处以一千元以上五千元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证：
（一）在经营许可证规定的经营场所外经营烟花爆竹的；
（二）在禁止销售时限内经营烟花爆竹的；
（三）销售不符合本市准予经营、燃放烟花爆竹规格、品种的；
（四）没有将未销售的烟花爆竹及时退回原批发企业处理，自行存放的；
（五）烟花爆竹批发的企业未按照规定回收或拒绝回收零售经营者未销售完的烟花爆竹的；
（六）向未成年人销售烟花爆竹的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ce5c991bd739_31 := inBand 100000 500000
theorem rule_ce5c991bd739_31 (fen : Nat) :
    check_ce5c991bd739_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ce5c991bd739_31 99999, check_ce5c991bd739_31 100000, check_ce5c991bd739_31 500000, check_ce5c991bd739_31 500001) =
    (false, true, true, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十二条　违反本条例规定非法储存烟花爆竹的，由公安部门没收非法储存的烟花爆竹及违法所得，并处以五千元以上五万元以下的罚款;情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_ce5c991bd739_32 := inBand 500000 5000000
theorem rule_ce5c991bd739_32 (fen : Nat) :
    check_ce5c991bd739_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ce5c991bd739_32 499999, check_ce5c991bd739_32 500000, check_ce5c991bd739_32 5000000, check_ce5c991bd739_32 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十三条　违反本条例规定，有下列情形之一的，由公安部门责令停止燃放，没收其剩余烟花爆竹，并对个人处一百元以上五百元以下的罚款，对单位处五千元以上五万元以下的罚款；对违反本条例处罚过的个人和单位，发现其继续违反本条例的，处以其上次罚款数额一倍至三倍的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
（一）在禁止燃放的时间、区域内燃放烟花爆竹的;
（二）在重污染天气期间燃放烟花爆竹的；
（三）不遵守安全燃放要求，以危害公共安全和人身、财产安全的方式燃放烟花爆竹的。
单位违反前款规定燃放烟花爆竹的，除对单位进行处罚外，公安部门还应当对直接责任人员处以一千元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_ce5c991bd739_33 := inBand 10000 50000
theorem rule_ce5c991bd739_33 (fen : Nat) :
    check_ce5c991bd739_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ce5c991bd739_33 9999, check_ce5c991bd739_33 10000, check_ce5c991bd739_33 50000, check_ce5c991bd739_33 50001) =
    (false, true, true, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十四条　违反本条例规定，物业服务企业不按规定设置烟花爆竹燃放区域，或者对违反规定燃放烟花爆竹者不履行劝阻义务、造成燃放事实的，由公安部门予以警告，情节严重的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ce5c991bd739_34 := inBand 100000 500000
theorem rule_ce5c991bd739_34 (fen : Nat) :
    check_ce5c991bd739_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ce5c991bd739_34 99999, check_ce5c991bd739_34 100000, check_ce5c991bd739_34 500000, check_ce5c991bd739_34 500001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第二十二条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_5e104a6dae02_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5e104a6dae02_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5e104a6dae02_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5e104a6dae02_22, and_assoc]
example : (check_5e104a6dae02_22 false false false false false false false false false, check_5e104a6dae02_22 false false false false false false false false true, check_5e104a6dae02_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第二十四条　燃气经营者应当接受燃气用户申请查询燃气收费、服务等事项，并自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向县级以上人民政府价格行政主管部门、燃气管理机构以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
燃气用户应当按照供用气合同约定，按时、足额缴纳燃气费，不得拖欠或者拒交。
工作日数余量 · 「自收到查询申请之日起五个工作日内」
-/
def check_5e104a6dae02_24 := remaining .workday 5
theorem rule_5e104a6dae02_24 (used : Nat) :
    (∃ r : Int, check_5e104a6dae02_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5e104a6dae02_24 .workday 4, check_5e104a6dae02_24 .workday 5, check_5e104a6dae02_24 .workday 6, check_5e104a6dae02_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第三十八条　违反本条例规定，未取得燃气经营许可证从事燃气经营活动的，由市、县（区）燃气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例规定，燃气经营者不按照燃气经营许可证的规定从事燃气经营活动的，由市、县（区）燃气管理部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
违反本条例规定，未取得燃气经营许可证从事瓶装燃气服务的，或者已取得燃气经营许可证但设立的瓶装燃气服务点不符合本条例第十七条规定的，由市、县（区）燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5e104a6dae02_38 := inBand 5000000 50000000
theorem rule_5e104a6dae02_38 (fen : Nat) :
    check_5e104a6dae02_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5e104a6dae02_38 4999999, check_5e104a6dae02_38 5000000, check_5e104a6dae02_38 50000000, check_5e104a6dae02_38 50000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第三十九条　违反本条例规定，燃气经营者有下列行为之一的，由市、县（区）燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气的；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证的；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业的；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气的；
（五）在不具备安全条件的场所储存燃气的；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）未向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，或者未对燃气用户的燃气设施定期进行安全检查。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5e104a6dae02_39 := inBand 1000000 10000000
theorem rule_5e104a6dae02_39 (fen : Nat) :
    check_5e104a6dae02_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5e104a6dae02_39 999999, check_5e104a6dae02_39 1000000, check_5e104a6dae02_39 10000000, check_5e104a6dae02_39 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十条　违反本条例规定，瓶装燃气经营者有下列行为之一的，由市、县（区）燃气管理部门责令限期改正；逾期不改正的，责令停业整顿，并可以处两千元以上一万元以下罚款：
（一）用非法制造、改装的气瓶和超期限未检验或者检验不合格的气瓶充装燃气；
（二）用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（三）存放气瓶的场所与公共建筑和居民住宅建筑的距离不符合安全要求和有关规定；
（四）未按照国家规定对燃气设施定期进行检测、检修、更新，保障设施安全运行。
违反本条例规定，瓶装燃气经营者有下列行为之一的，由市、县（区）燃气管理部门责令限期改正，可以处五百元以上两千元以下罚款：
（一）充装燃气超过国家规定的允许误差；
（二）未对充装后的燃气气瓶进行角阀塑封，并未做出站登记；
（三）未公示服务标准和收费标准。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_5e104a6dae02_40 := inBand 200000 1000000
theorem rule_5e104a6dae02_40 (fen : Nat) :
    check_5e104a6dae02_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5e104a6dae02_40 199999, check_5e104a6dae02_40 200000, check_5e104a6dae02_40 1000000, check_5e104a6dae02_40 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十一条　违反本条例规定，燃气经营者未按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志的，或者未定期进行巡查、检测、维修和维护的，或者未采取措施及时消除燃气安全事故隐患的，由市、县（区）燃气管理部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5e104a6dae02_41 := inBand 1000000 10000000
theorem rule_5e104a6dae02_41 (fen : Nat) :
    check_5e104a6dae02_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5e104a6dae02_41 999999, check_5e104a6dae02_41 1000000, check_5e104a6dae02_41 10000000, check_5e104a6dae02_41 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十三条　违反本条例规定，在燃气设施保护范围内从事下列活动之一的，由市、县（区）燃气管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）进行爆破、取土等作业或者动用明火的；
（二）倾倒、排放腐蚀性物质的；
（三）放置易燃易爆物品或者种植深根植物的；
（四）未与燃气经营者共同制定燃气设施保护方案，采取相应的安全保护措施，从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的。
违反本条例规定，在燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，依照有关城乡规划的法律、行政法规的规定进行处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5e104a6dae02_43 := inBand 5000000 10000000
theorem rule_5e104a6dae02_43 (fen : Nat) :
    check_5e104a6dae02_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5e104a6dae02_43 4999999, check_5e104a6dae02_43 5000000, check_5e104a6dae02_43 10000000, check_5e104a6dae02_43 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十四条　违反本条例规定，侵占、毁损、擅自拆除、移动燃气设施或者擅自改动市政燃气设施的，由市、县（区）燃气管理部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例规定，毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志的，由市、县（区）燃气管理部门责令限期改正，恢复原状，可以处五千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5e104a6dae02_44 := inBand 5000000 10000000
theorem rule_5e104a6dae02_44 (fen : Nat) :
    check_5e104a6dae02_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5e104a6dae02_44 4999999, check_5e104a6dae02_44 5000000, check_5e104a6dae02_44 10000000, check_5e104a6dae02_44 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十五条　违反本条例规定，建设工程施工范围内有地下燃气管线等重要燃气设施，建设单位未会同施工单位与管道燃气经营者共同制定燃气设施保护方案，或者建设单位、施工单位未采取相应的安全保护措施的，由市、县（区）燃气管理部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5e104a6dae02_45 := inBand 1000000 10000000
theorem rule_5e104a6dae02_45 (fen : Nat) :
    check_5e104a6dae02_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5e104a6dae02_45 999999, check_5e104a6dae02_45 1000000, check_5e104a6dae02_45 10000000, check_5e104a6dae02_45 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十六条　违反本条例规定，瓶装燃气用户有如下行为之一的，由市、县（区）燃气管理部门予以警告，责令限期改正，并对瓶装燃气非经营性个人用户处五十元以上两百元以下罚款，对经营性用户并处五百元以上五千元以下罚款：
（一）加热和摔、砸、倒卧钢瓶；
（二）自行倒灌钢瓶内瓶装燃气；
（三）自行倾倒、排放钢瓶内残液；
（四）擅自拆修或者改换瓶阀、检验标记及瓶体漆色；
（五）对气瓶瓶体进行焊接、切割；
（六）使用已报废的气瓶；
（七）危害燃气使用安全的其他行为。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def check_5e104a6dae02_46 := inBand 5000 20000
theorem rule_5e104a6dae02_46 (fen : Nat) :
    check_5e104a6dae02_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5e104a6dae02_46 4999, check_5e104a6dae02_46 5000, check_5e104a6dae02_46 20000, check_5e104a6dae02_46 20001) =
    (false, true, true, false) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第十三条　交付使用的专有部分建筑面积达到物业管理区域内建筑物总面积百分之五十以上的，或者达到百分之三十以上不足百分之五十，但首个房屋单元出售并实际交付使用已满两年的，应当召开首次业主大会。
只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
物业管理区域符合本条第一款所列应当成立业主大会条件之一的，建设单位应当自符合条件之日起三十日内，向物业所在地的街道办事处、乡（镇）人民政府提出成立业主大会书面报告并提供下列资料：
（一）物业管理区域划分的资料；
（二）房屋及建筑面积清册；
（三）建设用地规划许可证、建设工程规划许可证复印件；
（四）房屋建筑工程竣工验收备案表及附属设施设备交付使用证明；
（五）物业服务用房配置的资料；
（六）业主名册。
建设单位未及时书面报告的，已交付专有部分的业主可以联名向物业所在地的街道办事处、乡（镇）人民政府提出召开首次业主大会会议的书面要求。
日数余量 · 「自符合条件之日起三十日内」
-/
def check_1688784fbd3c_13 := remaining .day 30
theorem rule_1688784fbd3c_13 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1688784fbd3c_13 .day 29, check_1688784fbd3c_13 .day 30, check_1688784fbd3c_13 .day 31, check_1688784fbd3c_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第十四条　街道办事处、乡（镇）人民政府应当在接到建设单位书面报告或者业主书面要求后的六十日内组建筹备组，筹备召开首次业主大会会议。首次业主大会会议召开后，业主大会会议筹备组自行解散。
日数余量 · 「六十日内」
-/
def check_1688784fbd3c_14 := remaining .day 60
theorem rule_1688784fbd3c_14 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1688784fbd3c_14 .day 59, check_1688784fbd3c_14 .day 60, check_1688784fbd3c_14 .day 61, check_1688784fbd3c_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第十七条　业主委员会是业主大会的执行机构，由业主大会会议选举产生，执行业主大会决定的事项，履行法律、法规规定的职责，接受业主的监督。
业主委员会由五至十一人的单数组成。业主委员会成员由业主担任，每届任期为五年，可连选连任。业主委员会主任、副主任在业主委员会成员中推选产生。业主委员会会议应当有三分之二以上委员出席，作出的决定应当经全体委员过半数同意。
业主大会或者业主委员会的决定，对业主具有法律约束力。
业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
业主大会或者业主委员会做出的决定，应当自作出决定之日起三日内向全体业主进行公示。
日数余量 · 「自作出决定之日起三日内」
-/
def check_1688784fbd3c_17 := remaining .day 3
theorem rule_1688784fbd3c_17 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1688784fbd3c_17 .day 2, check_1688784fbd3c_17 .day 3, check_1688784fbd3c_17 .day 4, check_1688784fbd3c_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第十九条　业主大会每年至少召开一次会议，由业主委员会召集。
业主委员会未按业主大会议事规则按期召集业主大会会议的，街道办事处、乡（镇）人民政府应当督促召开业主大会会议。
有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）发生重大事故或者紧急事件，需要及时处理的；
（二）专有部分面积和人数比占百分之二十以上业主就物业管理共同事项提议的；
（三）业主委员会成员缺额人数超过总人数三分之一，或者业主委员会主任辞职、离职，或者两名以上业主委员会副主任辞职、离职的；
（四）业主大会议事规则规定需要召开业主大会临时会议的。
任一情形 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_1688784fbd3c_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1688784fbd3c_19 (x1 x2 x3 x4 : Bool) :
    check_1688784fbd3c_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1688784fbd3c_19, and_assoc]
example : (check_1688784fbd3c_19 false false false false, check_1688784fbd3c_19 false false false true, check_1688784fbd3c_19 true false false false) =
    (false, true, true) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二十二条　业主委员会应当自选举产生之日起三十日内，持下列材料向区（县）住房和建设行政主管部门和街道办事处、乡（镇）人民政府备案，并书面告知相关社区居民委员会（村民委员会）：
（一）业主大会成立和业主委员会选举情况；
（二）业主委员会组成人员名单及其基本情况；
（三）管理规约、业主大会和业主委员会议事规则；
（四）业主大会会议记录和会议决定。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_1688784fbd3c_22 := remaining .day 30
theorem rule_1688784fbd3c_22 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1688784fbd3c_22 .day 29, check_1688784fbd3c_22 .day 30, check_1688784fbd3c_22 .day 31, check_1688784fbd3c_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二十七条　业主大会会议选举出新一届业主委员会之日起十日内，上一届业主委员会应当将其保管的有关凭证、档案等文件资料、印章及其属于全体业主共有的财物移交新一届业主委员会。拒不移交的，新的业主委员会可以请求物业所在地的街道办事处、乡（镇）人民政府协助移交。
日数余量 · 「十日内」
-/
def check_1688784fbd3c_27 := remaining .day 10
theorem rule_1688784fbd3c_27 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1688784fbd3c_27 .day 9, check_1688784fbd3c_27 .day 10, check_1688784fbd3c_27 .day 11, check_1688784fbd3c_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二十九条　有下列情形之一的，由街道办事处、乡（镇）人民政府负责组建物业管理委员会，组织业主共同决定物业服务管理事项：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因各种原因未成立的；
（三）业主大会成立后，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，经物业所在地街道办事处、乡（镇）人民政府组织、指导后仍不能选举产生业主委员会的。
任一情形 · 「有下列情形之一的，由街道办事处、乡（镇）人民政府负责组建物业管理委员会，组织业主共同决定物业服务管理事项：」
-/
def check_1688784fbd3c_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1688784fbd3c_29 (x1 x2 x3 x4 : Bool) :
    check_1688784fbd3c_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1688784fbd3c_29, and_assoc]
example : (check_1688784fbd3c_29 false false false false, check_1688784fbd3c_29 false false false true, check_1688784fbd3c_29 true false false false) =
    (false, true, true) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第三十一条　物业管理委员会成立之日起三十日内应当向物业所在地的街道办事处、乡（镇）人民政府备案。物业管理委员会应当履行以下职责：
（一）组织、筹备召开业主大会会议，选举或改选业主委员会；
（二）就物业管理事项广泛征求业主意见，形成业主共同决定，就物业管理重大事项，组织业主代表投票表决；
（三）调解业主、物业使用人、物业服务人之间因物业使用、维护和管理产生的纠纷；
（四）配合街道办事处、乡（镇）人民政府做好物业管理区域的社区建设工作。
物业管理委员会会议由主任或者由主任委托副主任召集和主持，三分之一以上成员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有半数以上成员且半数以上业主代表成员参加，业主代表成员不能委托代理人参加会议。物业管理委员会确定的事项应当经半数以上的成员签字同意。会议结束后三日内，物业管理委员会应当将会议情况以及确定事项向全体业主公示，公示时间不得少于十个工作日。
日数余量 · 「三十日内」
-/
def check_1688784fbd3c_31 := remaining .day 30
theorem rule_1688784fbd3c_31 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1688784fbd3c_31 .day 29, check_1688784fbd3c_31 .day 30, check_1688784fbd3c_31 .day 31, check_1688784fbd3c_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第三十二条　物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由街道办事处、乡（镇）人民政府重新组建物业管理委员会。
已成立业主大会、选举产生业主委员会，并依照本条例第二十二条规定备案的，或者因物业管理区域调整、房屋灭失等其他客观原因致使物业管理委员会无法存续的，街道办事处、乡（镇）人民政府应当在三十日内解散物业管理委员会，并向全体业主公示。
日数余量 · 「三十日内」
-/
def check_1688784fbd3c_32 := remaining .day 30
theorem rule_1688784fbd3c_32 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1688784fbd3c_32 .day 29, check_1688784fbd3c_32 .day 30, check_1688784fbd3c_32 .day 31, check_1688784fbd3c_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第四十二条　物业服务人应当将承接查验的有关文件、资料和记录建立档案，并妥善保管。
物业承接查验档案属于全体业主所有。前期物业服务合同终止，业主大会选聘新的物业服务人的，原物业服务人应当在前期物业服务合同终止之日起十日内，向业主委员会移交物业承接查验档案。拒不移交的，新的物业服务人可以请求街道办事处、乡（镇）人民政府协助移交。
日数余量 · 「十日内」
-/
def check_1688784fbd3c_42 := remaining .day 10
theorem rule_1688784fbd3c_42 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1688784fbd3c_42 .day 9, check_1688784fbd3c_42 .day 10, check_1688784fbd3c_42 .day 11, check_1688784fbd3c_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第四十五条　市住房和城乡建设行政主管部门应当会同有关部门、协会制定物业服务合同示范文本，并向社会公布。
业主委员会或者物业管理委员会应当代表业主与业主共同选聘的物业服务人订立书面合同，就服务事项、服务质量、服务费用的标准和收取办法、维修资金的使用、服务用房的管理和使用、服务期限、服务交接等条款作出规定。 物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。 物业服务合同应当采用书面形式。
物业服务合同签订或者变更之日起十五日内，物业服务管理人应当将物业服务合同副本报物业所在地区（县）住房和城乡建设行政主管部门及街道办事处、乡（镇）人民政府备案。
日数余量 · 「十五日内」
-/
def check_1688784fbd3c_45 := remaining .day 15
theorem rule_1688784fbd3c_45 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1688784fbd3c_45 .day 14, check_1688784fbd3c_45 .day 15, check_1688784fbd3c_45 .day 16, check_1688784fbd3c_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第四十七条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
自物业服务合同解除之日起十日内，原物业服务人、新物业服务人与业主委员会应当办理下列交接事宜：
（一）移交业主和物业的基础档案；
（二）移交物业服务中形成的物业服务档案；
（三）移交物业服务用房和业主共有的其他房屋、场地和财物；
（四）移交物业共用设施设备及其改造、维修、运行、保养的有关资料；
（五）清交预收、代收和清算欠收的有关费用；
（六）其他需要交接的事项。
原物业服务人违反前款规定的，不得请求业主支付物业合同终止后的物业费；造成业主损失的，应当赔偿损失。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付该期间的物业费。
日数余量 · 「自物业服务合同解除之日起十日内」
-/
def check_1688784fbd3c_47 := remaining .day 10
theorem rule_1688784fbd3c_47 (used : Nat) :
    (∃ r : Int, check_1688784fbd3c_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1688784fbd3c_47 .day 9, check_1688784fbd3c_47 .day 10, check_1688784fbd3c_47 .day 11, check_1688784fbd3c_47 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第七十四条　物业服务人违反本条例第四十七条第三款规定的，由市、区（县）住房和城乡建设行政主管部门责令限期改正；逾期不改正的，予以通报，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1688784fbd3c_74 := inBand 1000000 10000000
theorem rule_1688784fbd3c_74 (fen : Nat) :
    check_1688784fbd3c_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1688784fbd3c_74 999999, check_1688784fbd3c_74 1000000, check_1688784fbd3c_74 10000000, check_1688784fbd3c_74 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第七十五条　违反本条例第四十八条第一、二、三项规定的，由市、区（县）住房和城乡建设行政主管部门责令限期改正，给予警告，并对个人处一千元以上一万元以下的罚款，对单位处五万元以上二十万元以下的罚款。所得收益用于物业管理区域内物业共用部位、共用设施的维修、养护，剩余部分按照业主大会的决定使用。
违反本条例第四十八条第四项、第五项规定的，由市、区（县）市场监督管理行政主管部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_1688784fbd3c_75 := inBand 100000 1000000
theorem rule_1688784fbd3c_75 (fen : Nat) :
    check_1688784fbd3c_75 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1688784fbd3c_75 99999, check_1688784fbd3c_75 100000, check_1688784fbd3c_75 1000000, check_1688784fbd3c_75 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第七十九条　不属于本条例第六十八条第二款的情形且违反本条例第六十八条第三款规定的，由市、区（县）住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
不属于本条例第六十八条第二款的情形且违反本条例第六十八条第四款规定的，由市、区（县）住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1688784fbd3c_79 := inBand 1000000 10000000
theorem rule_1688784fbd3c_79 (fen : Nat) :
    check_1688784fbd3c_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1688784fbd3c_79 999999, check_1688784fbd3c_79 1000000, check_1688784fbd3c_79 10000000, check_1688784fbd3c_79 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文
第三十八条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_a6cc13ee45bf_38 := reached 20260701
theorem rule_a6cc13ee45bf_38 (d : Nat) (h : check_a6cc13ee45bf_38 d) (later : Nat) (le : d ≤ later) :
    check_a6cc13ee45bf_38 later := reached_later h le
example : ¬ check_a6cc13ee45bf_38 20260630 ∧ check_a6cc13ee45bf_38 20260701 := by
  unfold check_a6cc13ee45bf_38 reached
  decide

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文
第二十条　禁止下列侵占、损害航道和航道设施的行为：
（一）擅自挖土、采砂、采石；
（二）倾倒砂石、泥土、垃圾和其他废弃物；
（三）在航道范围内擅自进行种植、捕捞和围河养殖等生产经营活动；
（四）损坏驳岸、护坡、栏杆、助航标志、宣传警示标牌、坡岸绿化带；
（五）随意设置影响助航、导航、水路交通安全的标志、标牌和其他设施；
（六）在航道两侧坡岸擅自设点装卸废渣、杂物；
（七）其他侵占、损害航道和航道设施的行为。
禁止行为 · 「禁止下列侵占、损害航道和航道设施的行为：」
-/
def check_4f5ac9f18c67_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4f5ac9f18c67_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4f5ac9f18c67_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4f5ac9f18c67_20, and_assoc]
example : (check_4f5ac9f18c67_20 false false false false false false false, check_4f5ac9f18c67_20 false false false false false false true, check_4f5ac9f18c67_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第四十四条　违反本条例第十条、第十一条、第十九条的规定，未索取和留存相关资料及信息的，由县级以上药监部门予以警告，责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_42fd2c4c8f83_44 := inBand 100000 1000000
theorem rule_42fd2c4c8f83_44 (fen : Nat) :
    check_42fd2c4c8f83_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_42fd2c4c8f83_44 99999, check_42fd2c4c8f83_44 100000, check_42fd2c4c8f83_44 1000000, check_42fd2c4c8f83_44 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第四十五条　违反本条例第十二条、第十三条、第十四条、第二十条、第二十一条、第二十二条、第二十三条的规定，没有相关记录或者未按规定时间保存记录的，由县级以上药监部门予以警告，责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_42fd2c4c8f83_45 := inBand 100000 1000000
theorem rule_42fd2c4c8f83_45 (fen : Nat) :
    check_42fd2c4c8f83_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_42fd2c4c8f83_45 99999, check_42fd2c4c8f83_45 100000, check_42fd2c4c8f83_45 1000000, check_42fd2c4c8f83_45 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第四十六条　违反本条例第十六条、第十七条规定的，由县级以上药监部门予以警告，并对责任单位处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_42fd2c4c8f83_46 := inBand 1000000 3000000
theorem rule_42fd2c4c8f83_46 (fen : Nat) :
    check_42fd2c4c8f83_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_42fd2c4c8f83_46 999999, check_42fd2c4c8f83_46 1000000, check_42fd2c4c8f83_46 3000000, check_42fd2c4c8f83_46 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第二十六条　在轨道交通保护区内开展下列活动，作业单位应当按照有关规定制定轨道交通安全保护方案，并经轨道交通建设单位或者运营单位同意后，依法办理有关手续。轨道交通建设单位或者运营单位应当在十个工作日内予以书面回复。
（一）新建、改建、扩建或者拆卸建（构）筑物；
（二）挖掘、爆破、地基加固、打井、地面堆载、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业、锚杆作业；
（三）修建塘堰、开挖河道水渠、取土、采石、采砂；
（四）敷设或者搭建管线、吊装等架空作业；
（五）在轨道交通桥梁或隧道过河（洪道）段实施疏浚、清淤、吹填、船舶下锚停靠等作业；
（六）大面积增加或者减少建（构）筑物载荷的活动；
（七）电焊、气焊和使用明火等具有火灾危险作业；
（八）其他可能危害轨道交通设施安全的作业。
作业单位在保护区内进行本条第一款所列活动的，应当委托有资质的单位进行安全评估。施工时应当由有资质的单位对轨道交通设施进行安全监控，产生的费用由项目建设单位承担。可能影响轨道交通设施安全的，由行政主管部门与轨道交通建设单位或者运营单位进行协商，共同组织专家论证会对设计、施工方案进行论证，作业单位应当在开工前落实保护措施，按照方案组织施工，并与轨道交通建设单位或者运营单位签订安全保护协议。
在保护区内进行本条第一款所列之外的其它建设项目，作业单位应当在施工前书面告知轨道交通建设单位或者运营单位。
在轨道交通重点保护区内，除必需的市政、交通、环卫、水务、国防和人防等工程外，禁止进行建设活动。
工作日数余量 · 「十个工作日内」
-/
def check_2472ad7ec116_26 := remaining .workday 10
theorem rule_2472ad7ec116_26 (used : Nat) :
    (∃ r : Int, check_2472ad7ec116_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2472ad7ec116_26 .workday 9, check_2472ad7ec116_26 .workday 10, check_2472ad7ec116_26 .workday 11, check_2472ad7ec116_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第五十八条　违反本条例第二十二条规定，轨道交通工程未经安全评估投入运营的，由市交通运输主管部门责令限期整改，并对运营单位处二万元以上三万元以下罚款，同时对其主要负责人处一万元以下罚款；有严重安全隐患的，应当责令暂停运营。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_2472ad7ec116_58 := inBand 2000000 3000000
theorem rule_2472ad7ec116_58 (fen : Nat) :
    check_2472ad7ec116_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_2472ad7ec116_58 1999999, check_2472ad7ec116_58 2000000, check_2472ad7ec116_58 3000000, check_2472ad7ec116_58 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第五十九条　违反本条例规定，运营单位有下列情形之一的，由市交通运输主管部门予以处罚。
（一）客运组织方案未报市交通运输主管部门备案的；
（二）未按规定向乘客提供运营服务和安全应急等信息的；
（三）未建立投诉受理制度，或者未及时处理乘客投诉并将处理结果告知乘客的；
（四）未按照规定对保护区进行日常巡查的；
（五）发现有危及或者可能危及轨道交通安全的行为，未按照规定及时报告住房和城乡建设、交通运输主管部门的；
（六）未建立安全生产预警和应急协调机制、事故预防和报告处理制度或者动态安全监控制度的；
（七）未按照相关标准对从业人员进行技能培训教育的；
（八）未经考核或未通过安全背景审查的列车驾驶、行车调度和值班、信号、通信等重点岗位的工作人员上岗的；
（九）未对车辆和运营设备进行维护、检查，及时维修更新的；
（十）设置的广告设施或者商业网点不符合轨道交通车站规划布局方案，影响轨道交通运营安全的；
（十一）未储备应急物资，未配备专业应急救援装备，或者未建立应急救援队伍、配齐应急人员的；
（十二）未按照有关规定建立突发事件应急预案，未定期组织应急处置培训和应急演练的。
违反前款第一至三项规定的，由市交通运输主管部门责令限期改正；逾期未改正的，处一万元以下罚款；违反前款第四至十二项规定的，由市交通运输主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款，并可对其主要负责人处一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_2472ad7ec116_59 := inBand 500000 3000000
theorem rule_2472ad7ec116_59 (fen : Nat) :
    check_2472ad7ec116_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2472ad7ec116_59 499999, check_2472ad7ec116_59 500000, check_2472ad7ec116_59 3000000, check_2472ad7ec116_59 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第六十条　违反本条例第二十六条规定，作业单位有下列行为之一的，由住房和城乡建设、交通运输等主管部门按照各自职责责令改正，处二千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款：
（一）未制定轨道交通安全保护方案施工的；
（二）轨道交通安全保护方案未在施工前征得轨道交通建设单位、运营单位同意的；
（三）未按照经轨道交通建设单位或者运营单位同意的轨道交通安全保护方案施工的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2472ad7ec116_60 := inBand 200000 2000000
theorem rule_2472ad7ec116_60 (fen : Nat) :
    check_2472ad7ec116_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2472ad7ec116_60 199999, check_2472ad7ec116_60 200000, check_2472ad7ec116_60 2000000, check_2472ad7ec116_60 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第六十二条　违反本条例第三十六条规定，有关单位在轨道交通运营时段擅自关闭与轨道交通结合使用的通道、出入口的，由市交通运输主管部门责令改正，并处以一千元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2472ad7ec116_62 := inBand 100000 500000
theorem rule_2472ad7ec116_62 (fen : Nat) :
    check_2472ad7ec116_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2472ad7ec116_62 99999, check_2472ad7ec116_62 100000, check_2472ad7ec116_62 500000, check_2472ad7ec116_62 500001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第六十三条　违反本条例第三十七条规定，由轨道交通运营单位依照下列规定处罚：
（一）有第一项至第六项、第十二项行为之一的，责令改正；拒不改正的，处以五十元以上二百元以下罚款；
（二）有第七项行为之一的，处以一百元以下罚款；情节严重的，处以二百元以下罚款。在车站、列车、通道内吸烟的，依照《兰州市公共场所控制吸烟条例》有关规定进行处罚；
（三）有第八项行为之一的，责令清除，并按每处五十元的标准予以罚款；
（四）有第九项至第十一项行为之一的，拒绝其乘车；已乘车的，责令下车，并可处以一百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2472ad7ec116_63 := inBand 5000 20000
theorem rule_2472ad7ec116_63 (fen : Nat) :
    check_2472ad7ec116_63 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2472ad7ec116_63 4999, check_2472ad7ec116_63 5000, check_2472ad7ec116_63 20000, check_2472ad7ec116_63 20001) =
    (false, true, true, false) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第六条　市人民政府应当建立交通安全社会信用管理制度。
有下列情形之一的，相关信息纳入本市公共信用信息服务平台：
（一）实施严重道路交通违法行为，依法被处以暂扣机动车驾驶证、吊销机动车驾驶证、拘留等行政处罚的；
（二）有偿代替他人记分、接受他人代替记分并支付经济利益或者以谋利为目的组织、介绍他人实施代替记分依法受到行政处罚的；
（三）发生交通事故后逃逸的；
（四）一年内有五次以上道路交通违法逾期不履行处罚决定的。
任一情形 · 「有下列情形之一的，相关信息纳入本市公共信用信息服务平台：」
-/
def check_8e6dd975685d_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8e6dd975685d_6 (x1 x2 x3 x4 : Bool) :
    check_8e6dd975685d_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8e6dd975685d_6, and_assoc]
example : (check_8e6dd975685d_6 false false false false, check_8e6dd975685d_6 false false false true, check_8e6dd975685d_6 true false false false) =
    (false, true, true) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第十五条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）保持制动、鸣笛、灯光及夜间反光装置等安全设备性能符合安全要求；
（二）随车携带行驶证，在指定位置悬挂号牌，并保持清晰、完整，不得遮挡、污损；
（三）驾驶人及搭载人员佩戴符合相关质量标准的安全头盔；
（四）行经人行横道时，减速行驶，遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路的，应当避让；
（五）进入环形路口时，应当按照交通信号指示方向行驶，并让已在路口内的车辆先行；
（六）在夜间或者遇有雨、雾、沙尘等低能见度情况行驶时，应当开启照明灯光，减速慢行；
（七）不得逆向行驶；
（八）不得在人行道上骑行；
（九）不得驶入城市快速路、高架快速路或者其他禁止非机动车通行的区域；
（十）不得有拨打接听手持电话、浏览电子设备、吸烟等妨碍安全驾驶的行为；
（十一）不得醉酒驾驶。
驾驶人违反前款规定，由公安机关交通管理部门处警告或者三十元以上五十元以下罚款；拒绝接受罚款处罚的，可以扣留电动自行车。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def check_8e6dd975685d_15 := inBand 3000 5000
theorem rule_8e6dd975685d_15 (fen : Nat) :
    check_8e6dd975685d_15 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_8e6dd975685d_15 2999, check_8e6dd975685d_15 3000, check_8e6dd975685d_15 5000, check_8e6dd975685d_15 5001) =
    (false, true, true, false) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第十八条　禁止拼装电动自行车或者改装电动自行车的电机、脚踏板和限速装置。禁止为电动自行车加装车篷、车厢等改变外形结构影响行驶安全的装置。
禁止驾驶拼装、改装、加装电动自行车上道路行驶。
违反本条第一款规定，从事拼装或者改装电动自行车经营的，由市场监督管理部门责令经营者停止违法经营行为，没收非法拼装、改装的电动自行车，并处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
违反本条第二款规定，驾驶拼装、改装的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处一百元罚款；驾驶加装电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处三十元以上五十元以下罚款。电动自行车驾驶人拒不接受罚款处罚的，公安机关交通管理部门可以扣留电动自行车。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8e6dd975685d_18 := inBand 1000000 3000000
theorem rule_8e6dd975685d_18 (fen : Nat) :
    check_8e6dd975685d_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8e6dd975685d_18 999999, check_8e6dd975685d_18 1000000, check_8e6dd975685d_18 3000000, check_8e6dd975685d_18 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第二十六条　共享自行车运营单位应当及时回收故障、破损、废弃的共享自行车。
城市管理部门发现故障、破损、废弃的共享自行车的，应当及时通知共享自行车运营单位在规定的期限内回收；逾期未回收的，由城市管理部门依法予以处理。
共享自行车运营单位决定终止运营服务的，应当向市交通运输主管部门报告，并在终止运营服务之日起二十日内回收车辆。
日数余量 · 「二十日内」
-/
def check_8e6dd975685d_26 := remaining .day 20
theorem rule_8e6dd975685d_26 (used : Nat) :
    (∃ r : Int, check_8e6dd975685d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8e6dd975685d_26 .day 19, check_8e6dd975685d_26 .day 20, check_8e6dd975685d_26 .day 21, check_8e6dd975685d_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第三十五条　本规定自2024年9月1日起施行。
施行日 · 「本规定自2024年9月1日起施行。」
-/
def check_8e6dd975685d_35 := reached 20240901
theorem rule_8e6dd975685d_35 (d : Nat) (h : check_8e6dd975685d_35 d) (later : Nat) (le : d ≤ later) :
    check_8e6dd975685d_35 later := reached_later h le
example : ¬ check_8e6dd975685d_35 20240831 ∧ check_8e6dd975685d_35 20240901 := by
  unfold check_8e6dd975685d_35 reached
  decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第三十一条　大景区内禁止下列行为：
（一）在建（构）筑物的外墙、屋顶、平台、阳台等处，堆放、吊挂、安装破坏景观和景区风貌物品的；
（二）随地吐痰、便溺、乱倒垃圾、乱扔果皮、纸屑、烟头等影响环境卫生的；
（三）损坏垃圾箱、休闲座椅、路灯、健身器材、健身步道等公共设施及水文监测等其他设施的；
（四）践踏花坛、草坪，刻划、摇晃树木，擅自采摘花果等损坏树木花草的；
（五）抽打陀螺、甩响鞭的；
（六）焚烧祭祀用品或者其他物品的；
（七）未经批准堆放物料、搭建建（构）筑物和其他设施的；
（八）未按照规定停放车辆的；
（九）携带犬只进入禁犬区域的；
（十）其他影响大景区景观、妨碍游览的行为。
禁止行为 · 「大景区内禁止下列行为：」
-/
def check_02bf2fd9aeaf_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_02bf2fd9aeaf_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_02bf2fd9aeaf_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_02bf2fd9aeaf_31, and_assoc]
example : (check_02bf2fd9aeaf_31 false false false false false false false false false false, check_02bf2fd9aeaf_31 false false false false false false false false false true, check_02bf2fd9aeaf_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第四十五条　违反本条例第十七条第二款规定，施工单位在施工过程中，对景区内景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由大景区管理机构责令施工单位停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者未采取有效措施的，由大景区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_02bf2fd9aeaf_45 := inBand 2000000 10000000
theorem rule_02bf2fd9aeaf_45 (fen : Nat) :
    check_02bf2fd9aeaf_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_02bf2fd9aeaf_45 1999999, check_02bf2fd9aeaf_45 2000000, check_02bf2fd9aeaf_45 10000000, check_02bf2fd9aeaf_45 10000001) =
    (false, true, true, false) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第四十八条　违反本条例第三十一条第一项规定，破坏景观和景区风貌的，由大景区管理机构给予警告，责令限期改正；拒不改正的，处一百元以上五百元以下罚款。
违反本条例第三十一条第二项规定，影响环境卫生的，由大景区管理机构给予警告，责令立即清除；不清除的，处十元以上一百元以下罚款。
违反本条例第三十一条第四项规定，损坏树木花草的，由大景区管理机构责令停止侵害；情节较重的，可以处五百元以上二千元以下罚款。
违反本条例第三十一条第六项规定，焚烧祭祀用品或者其他物品的，由大景区管理机构责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第三十一条第七项规定，未经批准堆放物料、搭建建（构）筑物和其他设施的，由大景区管理机构责令停止违法行为，限期清理、拆除或者采取其他补救措施，对个人处一百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款。
违反本条例第三十一条第九项规定，携带犬只进入禁犬区域的，由大景区管理机构责令改正；拒不改正的，处二百元以下罚款。
违反本条例第三十一条第三项、第八项规定，损坏景区内设施的，未按照规定停放车辆的，由有关主管部门按照职责分工依法予以处罚。
罚款区间 · 「十元以上一百元以下罚款」
-/
def check_02bf2fd9aeaf_48 := inBand 1000 10000
theorem rule_02bf2fd9aeaf_48 (fen : Nat) :
    check_02bf2fd9aeaf_48 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (check_02bf2fd9aeaf_48 999, check_02bf2fd9aeaf_48 1000, check_02bf2fd9aeaf_48 10000, check_02bf2fd9aeaf_48 10001) =
    (false, true, true, false) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第四十九条　违反本条例第三十七条第二款第二项、第三项规定的，由大景区管理机构说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_02bf2fd9aeaf_49 := inBand 20000 100000
theorem rule_02bf2fd9aeaf_49 (fen : Nat) :
    check_02bf2fd9aeaf_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_02bf2fd9aeaf_49 19999, check_02bf2fd9aeaf_49 20000, check_02bf2fd9aeaf_49 100000, check_02bf2fd9aeaf_49 100001) =
    (false, true, true, false) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第五十条　违反本条例第四十一条第二款第一项、第二项规定从事经营活动的，由大景区管理机构责令限期改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_02bf2fd9aeaf_50 := inBand 10000 100000
theorem rule_02bf2fd9aeaf_50 (fen : Nat) :
    check_02bf2fd9aeaf_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_02bf2fd9aeaf_50 9999, check_02bf2fd9aeaf_50 10000, check_02bf2fd9aeaf_50 100000, check_02bf2fd9aeaf_50 100001) =
    (false, true, true, false) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第五十四条　本条例自2024年8月21日起施行。
施行日 · 「本条例自2024年8月21日起施行。」
-/
def check_02bf2fd9aeaf_54 := reached 20240821
theorem rule_02bf2fd9aeaf_54 (d : Nat) (h : check_02bf2fd9aeaf_54 d) (later : Nat) (le : d ≤ later) :
    check_02bf2fd9aeaf_54 later := reached_later h le
example : ¬ check_02bf2fd9aeaf_54 20240820 ∧ check_02bf2fd9aeaf_54 20240821 := by
  unfold check_02bf2fd9aeaf_54 reached
  decide

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文
第四十六条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_738d7c8bed5c_46 := reached 20261101
theorem rule_738d7c8bed5c_46 (d : Nat) (h : check_738d7c8bed5c_46 d) (later : Nat) (le : d ≤ later) :
    check_738d7c8bed5c_46 later := reached_later h le
example : ¬ check_738d7c8bed5c_46 20261031 ∧ check_738d7c8bed5c_46 20261101 := by
  unfold check_738d7c8bed5c_46 reached
  decide

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文
第二十二条　违反本条例第十二条规定的，除可以依照有关法律、法规规定给予处罚的以外，由保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可处以300元以上10000元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上10000元以下罚款」
-/
def check_0f0b676b9184_22 := inBand 30000 1000000
theorem rule_0f0b676b9184_22 (fen : Nat) :
    check_0f0b676b9184_22 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_0f0b676b9184_22 29999, check_0f0b676b9184_22 30000, check_0f0b676b9184_22 1000000, check_0f0b676b9184_22 1000001) =
    (false, true, true, false) := by decide

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文
第二十三条　违反本条例第十三条、第十四条、第十五条、第十七条规定，未经批准进入保护区或者在保护区内不服从管理机构管理的，由保护区管理机构责令改正，并根据不同情节处以100元以上5000元以下的罚款。
罚款区间 · 「100元以上5000元以下的罚款」
-/
def check_0f0b676b9184_23 := inBand 10000 500000
theorem rule_0f0b676b9184_23 (fen : Nat) :
    check_0f0b676b9184_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (check_0f0b676b9184_23 9999, check_0f0b676b9184_23 10000, check_0f0b676b9184_23 500000, check_0f0b676b9184_23 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
