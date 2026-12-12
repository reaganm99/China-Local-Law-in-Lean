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

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第二十九条　居（村）民委员会、物业管理委员会应当自业主大会成立之日起停止履行职责，并在七日内与业主大会办理移交手续，物业管理委员会应当自办理移交手续后解散。
日数余量 · 「七日内」
-/
def check_81d0ef21968e_29 := remaining .day 7
theorem rule_81d0ef21968e_29 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_81d0ef21968e_29 .day 6, check_81d0ef21968e_29 .day 7, check_81d0ef21968e_29 .day 8, check_81d0ef21968e_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第三十一条　业主委员会应当自新一届业主委员会履职之日起十日内，将其保管的档案资料、印章及业主共有的其他财物予以移交。拒不移交的，新一届业主委员会可以请求街道办事处、乡镇人民政府或者物业管理委员会督促其移交；必要时，由公安机关依法给予协助。
业主委员会委员任期内资格终止的，应当自终止之日起三日内移交其保管的前款规定的财物。
日数余量 · 「自新一届业主委员会履职之日起十日内」
-/
def check_81d0ef21968e_31 := remaining .day 10
theorem rule_81d0ef21968e_31 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_81d0ef21968e_31 .day 9, check_81d0ef21968e_31 .day 10, check_81d0ef21968e_31 .day 11, check_81d0ef21968e_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第三十五条　物业服务企业不得有下列行为：
（一）将一个物业管理区域内的全部物业管理项目一并委托给他人；
（二）违反物业服务合同约定，减少服务内容，降低服务质量和标准；
（三）擅自改变物业服务用房用途；
（四）擅自改变物业管理区域内按照规划建设的公共建筑和公共设施用途；
（五）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（六）擅自利用物业共用部位、共用设施设备进行经营；
（七）物业服务合同终止时，不按照规定移交物业服务用房和有关资料；
（八）擅自提高物业服务收费标准；
（九）擅自处分属于业主共有财产；
（十）擅自将电梯使用、汽车停放、办理不动产登记等与物业服务费相捆绑；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_81d0ef21968e_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_81d0ef21968e_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_81d0ef21968e_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_81d0ef21968e_35, and_assoc]
example : (check_81d0ef21968e_35 false false false false false false false false false false false, check_81d0ef21968e_35 false false false false false false false false false false true, check_81d0ef21968e_35 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第三十六条　物业服务企业应当在物业服务合同终止之日起三十日内，在物业所在地的区、县（市）房产主管部门，街道办事处、乡镇人民政府的监督下，与新选聘的物业服务企业做好交接工作，并向业主委员会或者代行职责的居（村）民委员会或者物业管理委员会移交本条例第十三条规定的资料以及下列文件和资产：
（一）实施前期物业管理期间有关物业改造、维修、保养的技术资料；
（二）物业服务用房和属于业主共用的场地、设施设备；
（三）预收的物业服务费、场地占用费和利用物业共用部位、共用设施设备经营性收益的结余；
（四）与物业项目相关的债权债务清单；
（五）物业共用部位、共用设施设备维修费用的明细账；
（六）应当移交的其他管理资料和资产。
日数余量 · 「三十日内」
-/
def check_81d0ef21968e_36 := remaining .day 30
theorem rule_81d0ef21968e_36 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_81d0ef21968e_36 .day 29, check_81d0ef21968e_36 .day 30, check_81d0ef21968e_36 .day 31, check_81d0ef21968e_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第五十条　违反本条例第八条规定，住宅物业的建设单位未通过招标的方式选聘物业服务企业或者未经批准，擅自采用协议方式选聘物业服务企业的，由市或者区、县（市）房产主管部门责令限期改正，给予警告，可以并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_81d0ef21968e_50 := inBand 5000000 10000000
theorem rule_81d0ef21968e_50 (fen : Nat) :
    check_81d0ef21968e_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_81d0ef21968e_50 4999999, check_81d0ef21968e_50 5000000, check_81d0ef21968e_50 10000000, check_81d0ef21968e_50 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第五十二条　违反本条例第三十五条第三项规定，物业服务企业擅自改变物业服务用房用途的，由市或者区、县（市）房产主管部门责令限期改正，给予警告，并处一万元以上十万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_81d0ef21968e_52 := inBand 1000000 10000000
theorem rule_81d0ef21968e_52 (fen : Nat) :
    check_81d0ef21968e_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_81d0ef21968e_52 999999, check_81d0ef21968e_52 1000000, check_81d0ef21968e_52 10000000, check_81d0ef21968e_52 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第五十三条　违反本条例第三十五条第四项、第五项、第六项规定，物业服务企业擅自改变物业管理区域内按照规划建设的公共建筑和公共设施用途，或者擅自占用、挖掘物业管理区域内的道路、场地，损害业主共同利益，或者擅自利用物业共用部位、共用设施设备进行经营的，由市或者区、县（市）房产主管部门责令限期改正，给予警告，并处五万元以上二十万元以下的罚款；所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_81d0ef21968e_53 := inBand 5000000 20000000
theorem rule_81d0ef21968e_53 (fen : Nat) :
    check_81d0ef21968e_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_81d0ef21968e_53 4999999, check_81d0ef21968e_53 5000000, check_81d0ef21968e_53 20000000, check_81d0ef21968e_53 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第五十四条　违反本条例第三十五条第七项规定，物业服务企业未在规定时间内移交有关资料和资产的，由市或者区、县（市）房产主管部门责令限期改正；逾期仍不移交有关资料和资产的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_81d0ef21968e_54 := inBand 5000000 10000000
theorem rule_81d0ef21968e_54 (fen : Nat) :
    check_81d0ef21968e_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_81d0ef21968e_54 4999999, check_81d0ef21968e_54 5000000, check_81d0ef21968e_54 10000000, check_81d0ef21968e_54 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文
第三十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_ba83d0091929_36 := reached 20250501
theorem rule_ba83d0091929_36 (d : Nat) (h : check_ba83d0091929_36 d) (later : Nat) (le : d ≤ later) :
    check_ba83d0091929_36 later := reached_later h le
example : ¬ check_ba83d0091929_36 20250430 ∧ check_ba83d0091929_36 20250501 := by
  unfold check_ba83d0091929_36 reached
  decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第十四条　电梯安装、改造、修理的施工单位，应当遵守下列规定：
（一）施工前，将施工的时间、地点和内容等情况，书面告知区或者县（市）市场监督管理部门；
（二）施工时，检查电梯机房、井道、底坑、通道等工程是否符合电梯安全使用要求，落实安全防护措施；
（三）依照法律、法规的规定并按照安全技术规范的要求进行施工，如实记录施工过程，并在竣工验收后三十日内将监督检验报告、质量证明文件等技术资料移交给电梯所有权人或者其委托的电梯使用单位，电梯在交付使用前，应当采取措施防止电梯被他人使用；
（四）安装、改造和重大修理过程，经电梯检验机构按照安全技术规范的要求进行监督检验，未经监督检验或者监督检验不合格的不得交付使用。
日数余量 · 「三十日内」
-/
def check_14b30ad9922a_14 := remaining .day 30
theorem rule_14b30ad9922a_14 (used : Nat) :
    (∃ r : Int, check_14b30ad9922a_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_14b30ad9922a_14 .day 29, check_14b30ad9922a_14 .day 30, check_14b30ad9922a_14 .day 31, check_14b30ad9922a_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十一条　违反本条例第十四条规定，电梯安装、改造、修理的施工单位有下列情形之一的，由市或者区、县（市）市场监督管理部门责令限期改正；逾期未改正的，给予处罚：
（一）在施工前，未书面告知区或者县（市）市场监督管理部门即行施工的，处以一万元以上十万元以下罚款。
（二）在竣工验收后三十日内未将监督检验报告、质量证明文件等技术资料移交给电梯所有权人或者其委托的电梯使用单位的，处以一万元以上十万元以下罚款。
（三）安装、改造和重大修理过程，未经电梯检验机构进行监督检验的，处以五万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销生产许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_14b30ad9922a_41 := inBand 5000000 20000000
theorem rule_14b30ad9922a_41 (fen : Nat) :
    check_14b30ad9922a_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_14b30ad9922a_41 4999999, check_14b30ad9922a_41 5000000, check_14b30ad9922a_41 20000000, check_14b30ad9922a_41 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十二条　违反本条例第十五条规定，电梯经营单位销售电梯时未建立检查验收和销售记录制度的，由市或者区、县（市）市场监督管理部门责令限期改正，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14b30ad9922a_42 := inBand 1000000 10000000
theorem rule_14b30ad9922a_42 (fen : Nat) :
    check_14b30ad9922a_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14b30ad9922a_42 999999, check_14b30ad9922a_42 1000000, check_14b30ad9922a_42 10000000, check_14b30ad9922a_42 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十三条　违反本条例第十七条规定，电梯使用单位有下列情形之一的，由市或者区、县（市）市场监督管理部门责令限期改正；逾期未改正的，责令停止使用有关电梯，处以一万元以上十万元以下罚款：
（一）未按照规定建立电梯安全技术档案或者安全技术档案不符合规定要求的；
（二）未建立健全电梯事故风险防范、应急救援等安全管理制度，并定期组织突发事件应急演练的；
（三）未对其使用的电梯进行定期维护保养和自行检查，并作出记录的；
（四）未保证紧急报警装置、已安装的物联网电梯系统有效使用的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14b30ad9922a_43 := inBand 1000000 10000000
theorem rule_14b30ad9922a_43 (fen : Nat) :
    check_14b30ad9922a_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14b30ad9922a_43 999999, check_14b30ad9922a_43 1000000, check_14b30ad9922a_43 10000000, check_14b30ad9922a_43 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十四条　违反本条例第十八条规定，采用拆除电梯安全保护装置或者短接安全回路等危险方式、方法，造成事故隐患，继续使用的，由市或者区、县（市）市场监督管理部门责令停止使用有关电梯，处以三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_14b30ad9922a_44 := inBand 3000000 30000000
theorem rule_14b30ad9922a_44 (fen : Nat) :
    check_14b30ad9922a_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_14b30ad9922a_44 2999999, check_14b30ad9922a_44 3000000, check_14b30ad9922a_44 30000000, check_14b30ad9922a_44 30000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十五条　违反本条例第二十一条、第二十三条、第二十四条规定，电梯维护保养单位有下列情形之一的，由市或者区、县（市）市场监督管理部门责令停止违法行为，处以一万元以上十万元以下罚款：
（一）未经许可，擅自从事电梯维护保养的。
（二）未制定维护保养计划与方案的。
（三）未在维护保养期间落实安全防护措施并设置警示标志和公示牌的。
（四）发现故障或者接到故障通知后，未及时排除故障的；故障暂时难以排除，未将解决方案书面通知电梯使用单位并告知电梯使用单位在故障排除前停止使用电梯的。
（五）未定期对维护保养人员进行安全教育和技术培训的。
（六）未设立应急救援电话并保持二十四小时有效应答的。
（七）接到电梯困人报告后，维护保养人员未依照本条例要求时限内到达现场的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14b30ad9922a_45 := inBand 1000000 10000000
theorem rule_14b30ad9922a_45 (fen : Nat) :
    check_14b30ad9922a_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14b30ad9922a_45 999999, check_14b30ad9922a_45 1000000, check_14b30ad9922a_45 10000000, check_14b30ad9922a_45 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十六条　违反本条例第二十八条规定，电梯检验、检测机构及其检验、检测人员在检验、检测中发现电梯存在严重事故隐患，未及时告知电梯使用单位，并立即向电梯所在地区或者县（市）市场监督管理部门报告的，由市或者区、县（市）市场监督管理部门责令限期改正，对机构处以五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处以五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_14b30ad9922a_46 := inBand 5000000 20000000
theorem rule_14b30ad9922a_46 (fen : Nat) :
    check_14b30ad9922a_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_14b30ad9922a_46 4999999, check_14b30ad9922a_46 5000000, check_14b30ad9922a_46 20000000, check_14b30ad9922a_46 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第四十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_14b30ad9922a_49 := reached 20210101
theorem rule_14b30ad9922a_49 (d : Nat) (h : check_14b30ad9922a_49 d) (later : Nat) (le : d ≤ later) :
    check_14b30ad9922a_49 later := reached_later h le
example : ¬ check_14b30ad9922a_49 20201231 ∧ check_14b30ad9922a_49 20210101 := by
  unfold check_14b30ad9922a_49 reached
  decide

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文
第四十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_7964b1f8de6f_48 := reached 20240101
theorem rule_7964b1f8de6f_48 (d : Nat) (h : check_7964b1f8de6f_48 d) (later : Nat) (le : d ≤ later) :
    check_7964b1f8de6f_48 later := reached_later h le
example : ¬ check_7964b1f8de6f_48 20231231 ∧ check_7964b1f8de6f_48 20240101 := by
  unfold check_7964b1f8de6f_48 reached
  decide

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文
第六十一条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_c66ead70a2b7_61 := reached 20250801
theorem rule_c66ead70a2b7_61 (d : Nat) (h : check_c66ead70a2b7_61 d) (later : Nat) (le : d ≤ later) :
    check_c66ead70a2b7_61 later := reached_later h le
example : ¬ check_c66ead70a2b7_61 20250731 ∧ check_c66ead70a2b7_61 20250801 := by
  unfold check_c66ead70a2b7_61 reached
  decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文
第二十七条　违反本条例第十九条第一款规定，向耕地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由市或者区、县（市）生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，并将案件移送公安机关，对直接负责的主管人员和其他直接责任人员处五日以上十五日以下的拘留；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_cc8bf1ee6755_27 := inBand 10000000 50000000
theorem rule_cc8bf1ee6755_27 (fen : Nat) :
    check_cc8bf1ee6755_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_cc8bf1ee6755_27 9999999, check_cc8bf1ee6755_27 10000000, check_cc8bf1ee6755_27 50000000, check_cc8bf1ee6755_27 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第三十六条　市和区、县（市）安全生产监督管理部门及其职业卫生监督执法人员履行职责时，不得有下列行为：
（一）对不符合法定条件的，发给建设项目有关证明文件、资质证明文件或者予以批准；
（二）对已经取得有关证明文件的，不履行监督检查职责；
（三）发现用人单位存在职业病危害的，可能造成职业病危害事故，不及时依法采取控制措施；
（四）要求用人单位接受指定的职业卫生技术服务机构进行职业卫生技术服务；
（五）以备案为由，变相设立法律、法规规定以外的行政许可；
（六）干预职业卫生技术服务机构开展正常活动；
（七）以任何理由或者方式向用人单位或者职业卫生技术服务机构收取或者变相收取费用；
（八）向用人单位或者职业卫生技术服务机构摊派财物、推销产品；
（九）在用人单位或者职业卫生技术服务机构报销任何费用；
（十）其他违反本条例的行为。
禁止行为 · 「市和区、县（市）安全生产监督管理部门及其职业卫生监督执法人员履行职责时，不得有下列行为：」
-/
def check_2510e7210ace_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2510e7210ace_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2510e7210ace_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2510e7210ace_36, and_assoc]
example : (check_2510e7210ace_36 false false false false false false false false false false, check_2510e7210ace_36 false false false false false false false false false true, check_2510e7210ace_36 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第三十七条　建设单位违反本条例第八条、第九条的规定，有下列行为之一的，由市或者区、县（市）安全生产监督管理部门给予警告，责令限期改正；逾期不改正的，处十万元以上五十万元以下的罚款；情节严重的，责令停止产生职业病危害的作业，或者提请有关人民政府按照国务院规定的权限责令停建、关闭：
（一）未按照规定进行职业病危害预评价或者未提交职业病危害预评价报告，或者职业病危害预评价报告未经安全生产监督管理部门审核同意，开工建设的；
（二）建设项目的职业病防护设施未按照规定与主体工程同时投入生产和使用的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2510e7210ace_37 := inBand 10000000 50000000
theorem rule_2510e7210ace_37 (fen : Nat) :
    check_2510e7210ace_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2510e7210ace_37 9999999, check_2510e7210ace_37 10000000, check_2510e7210ace_37 50000000, check_2510e7210ace_37 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第三十八条　用人单位违反本条例第十条、第十一条的规定，未按照规定及时、如实申报危害项目的，由市或者区、县（市）安全生产监督管理部门责令限期改正，给予警告，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2510e7210ace_38 := inBand 5000000 10000000
theorem rule_2510e7210ace_38 (fen : Nat) :
    check_2510e7210ace_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2510e7210ace_38 4999999, check_2510e7210ace_38 5000000, check_2510e7210ace_38 10000000, check_2510e7210ace_38 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第四十条　用人单位违反本条例第十六条、第二十七条第（一）项、第二十一条、第二十二条、第二十三条、第二十四条、第二十七条第（四）项的规定，有下列行为之一的，由市和区、县（市）安全生产监督管理部门责令限期改正，给予警告，可以并处五万元以上十万元以下的罚款：
（一）未实施由专人负责的职业病危害因素日常监测，或者监测系统不能正常监测的；
（二）订立或者变更劳动合同时，未告知劳动者职业病危害真实情况的；
（三）未按照规定组织职业健康检查、建立职业健康监护档案或者未将检查结果书面告知劳动者的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2510e7210ace_40 := inBand 5000000 10000000
theorem rule_2510e7210ace_40 (fen : Nat) :
    check_2510e7210ace_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2510e7210ace_40 4999999, check_2510e7210ace_40 5000000, check_2510e7210ace_40 10000000, check_2510e7210ace_40 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第四十一条　用人单位违反本条例第十四条第（一）项和第（四）项、第十七条、第二十条、第二十七条第（三）项的规定，有下列行为之一的，由市或者区、县（市）安全生产监督管理部门给予警告，责令限期改正，逾期不改正的，处五万元以上二十万元以下的罚款；情节严重的，责令停止产生职业病危害的作业，或者提请有关人民政府按照国务院规定的权限责令关闭：
（一）工作场所职业病危害因素的强度或者浓度超过国家职业卫生标准而不立即停止职业病危害作业并采取相应治理措施的；
（二）未提供职业病防护设施或者提供的职业病防护设施不符合国家职业卫生标准和卫生要求的；
（三）未按照规定对工作场所职业病危害因素进行检测、评价的；
（四）未提供个人使用的职业病防护用品，或者提供的个人使用的职业病防护用品不符合国家职业卫生标准和卫生要求的；
（五）对职业病防护设备、应急救援设施和个人使用的职业病防护用品未按照规定进行维护、检修、检测，或者不能保持正常运行、使用状态的；
（六）未按照规定在产生严重职业病危害的作业岗位醒目位置设置警示标识和中文警示说明的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_2510e7210ace_41 := inBand 5000000 20000000
theorem rule_2510e7210ace_41 (fen : Nat) :
    check_2510e7210ace_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2510e7210ace_41 4999999, check_2510e7210ace_41 5000000, check_2510e7210ace_41 20000000, check_2510e7210ace_41 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第四十二条　用人单位违反本条例第二十六条的规定，安排未经职业健康检查的劳动者、有职业禁忌的劳动者或者孕期、哺乳期的女职工从事接触职业病危害的作业或者禁忌作业的，由市或者区、县（市）安全生产监督管理部门责令限期治理，并处五万元以上三十万元以下的罚款；情节严重的，责令停止产生职业病危害的作业，或者提请有关人民政府按照国务院规定的权限责令关闭。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_2510e7210ace_42 := inBand 5000000 30000000
theorem rule_2510e7210ace_42 (fen : Nat) :
    check_2510e7210ace_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_2510e7210ace_42 4999999, check_2510e7210ace_42 5000000, check_2510e7210ace_42 30000000, check_2510e7210ace_42 30000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第四十三条　用人单位违反本条例规定，已经对劳动者生命健康造成严重损害的，由市或者区、县（市）安全生产监督管理部门责令停止产生职业病危害的作业，或者提请有关人民政府按照国务院规定的权限责令关闭，并处十万元以上五十万元以下的罚款；造成重大职业病危害事故或者其他严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2510e7210ace_43 := inBand 10000000 50000000
theorem rule_2510e7210ace_43 (fen : Nat) :
    check_2510e7210ace_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2510e7210ace_43 9999999, check_2510e7210ace_43 10000000, check_2510e7210ace_43 50000000, check_2510e7210ace_43 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第十五条　邮政企业对用户交寄的邮件，应当按照邮政管理部门规定的时限标准予以投递。市内城区之间互寄的信件，应当在二日内完成寄递；本市其他地区互寄信件，应当在五日内完成寄递。
邮政管理部门应当按照国家规定，根据经济社会发展和用户需求，对市内邮件传递时限标准适时进行调整。
快递企业应当在承诺的时限内完成快件的投递。
日数余量 · 「二日内」
-/
def check_b4208d65eeef_15 := remaining .day 2
theorem rule_b4208d65eeef_15 (used : Nat) :
    (∃ r : Int, check_b4208d65eeef_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_b4208d65eeef_15 .day 1, check_b4208d65eeef_15 .day 2, check_b4208d65eeef_15 .day 3, check_b4208d65eeef_15 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二十四条　任何单位或者个人不得有下列行为：
（一）损坏邮政设施；
（二）私开邮筒（箱）和向邮筒（箱）内投易燃易爆危险品及其他杂物；
（三）在邮政营业场所门前和邮筒（箱）周围及邮政车辆必经通道内堆放杂物、摆摊设点，妨碍用邮或者影响邮政车辆通行；
（四）冒用邮政企业名义或者邮政专用标志、伪造邮政专用品或者倒卖伪造的邮政专用品；
（五）妨碍邮政从业人员执行邮件传递任务；
（六）非法拦截、强登、扒乘运送邮件、快件的车辆。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_b4208d65eeef_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b4208d65eeef_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b4208d65eeef_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b4208d65eeef_24, and_assoc]
example : (check_b4208d65eeef_24 false false false false false false, check_b4208d65eeef_24 false false false false false true, check_b4208d65eeef_24 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二十七条　邮政企业设置邮政普遍服务代办营业场所，应当于七日内向邮政管理部门备案。
邮政企业将邮政普遍服务场所变更为委托代办场所的，应当在变更前三十日内向邮政管理部门备案。
委托代办场所应当提供信件、印刷品和包裹的寄递以及邮政汇兑等邮政普遍服务，并达到《邮政普遍服务》标准。
日数余量 · 「七日内」
-/
def check_b4208d65eeef_27 := remaining .day 7
theorem rule_b4208d65eeef_27 (used : Nat) :
    (∃ r : Int, check_b4208d65eeef_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b4208d65eeef_27 .day 6, check_b4208d65eeef_27 .day 7, check_b4208d65eeef_27 .day 8, check_b4208d65eeef_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第三十一条　邮政企业提供邮政普遍服务不符合邮政普遍服务标准的，由邮政管理部门责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
快递企业经营快递业务不符合快递服务标准，严重损害用户利益的，由邮政管理部门责令改正，并处五千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b4208d65eeef_31 := inBand 1000000 5000000
theorem rule_b4208d65eeef_31 (fen : Nat) :
    check_b4208d65eeef_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b4208d65eeef_31 999999, check_b4208d65eeef_31 1000000, check_b4208d65eeef_31 5000000, check_b4208d65eeef_31 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第三十四条　违反本条例第二十一条第五项、第二十二条第四项规定，邮政企业、快递企业违法提供在服务过程中知悉的用户信息，尚不构成犯罪的，由邮政管理部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；对快递企业，邮政管理部门还可以责令停业整顿。
邮政企业、快递企业从业人员有前款规定的违法行为，尚不构成犯罪的，由邮政管理部门责令改正，没收违法所得，并处五千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b4208d65eeef_34 := inBand 1000000 5000000
theorem rule_b4208d65eeef_34 (fen : Nat) :
    check_b4208d65eeef_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b4208d65eeef_34 999999, check_b4208d65eeef_34 1000000, check_b4208d65eeef_34 5000000, check_b4208d65eeef_34 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第三十六条　违反本条例第二十四条第四项规定，冒用邮政企业名义或者邮政专用标志、伪造邮政专用品或者倒卖伪造的邮政专用品的，由邮政管理部门责令改正，没收伪造的邮政专用品以及违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b4208d65eeef_36 := inBand 1000000 5000000
theorem rule_b4208d65eeef_36 (fen : Nat) :
    check_b4208d65eeef_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b4208d65eeef_36 999999, check_b4208d65eeef_36 1000000, check_b4208d65eeef_36 5000000, check_b4208d65eeef_36 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第三十八条　违反本条例第二十九条规定，邮政企业、快递企业利用带有邮政专用标志、快递服务专用标识的车辆从事邮件、快件运递以外的经营性活动，或者以出租等方式允许其他单位或者个人使用带有邮政专用标志、快递服务专用标识的车辆的，由邮政管理部门责令改正，没收违法所得，可以并处二万元以下的罚款；情节严重的，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b4208d65eeef_38 := inBand 2000000 10000000
theorem rule_b4208d65eeef_38 (fen : Nat) :
    check_b4208d65eeef_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b4208d65eeef_38 1999999, check_b4208d65eeef_38 2000000, check_b4208d65eeef_38 10000000, check_b4208d65eeef_38 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第十五条　气象主管机构受理防雷装置设计审核申请，应当自受理申请之日起五个工作日内完成审核工作。对审核合格的，颁发《防雷装置设计核准意见书》；对审核不合格的，出具《防雷装置设计修改意见书》。
经审核不合格的，设计单位进行设计修改后，按照原程序重新申请审核。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_1a042d6476bf_15 := remaining .workday 5
theorem rule_1a042d6476bf_15 (used : Nat) :
    (∃ r : Int, check_1a042d6476bf_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1a042d6476bf_15 .workday 4, check_1a042d6476bf_15 .workday 5, check_1a042d6476bf_15 .workday 6, check_1a042d6476bf_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第二十八条　违反本条例规定，侵占、毁坏或者擅自移动雷电监测和预警设施的，由市或者区、县（市）气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，逾期拒不恢复原状或者采取其他补救措施的，对违法单位处一万元以上五万元以下的罚款，对违法个人处一百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任；违反治安管理处罚法的，由公安机关给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1a042d6476bf_28 := inBand 1000000 5000000
theorem rule_1a042d6476bf_28 (fen : Nat) :
    check_1a042d6476bf_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1a042d6476bf_28 999999, check_1a042d6476bf_28 1000000, check_1a042d6476bf_28 5000000, check_1a042d6476bf_28 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第二十九条　违反本条例规定，有下列行为之一的，由市或者区、县（市）气象主管机构责令改正，给予警告，可以并处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装防雷装置而拒不安装的；
（二）拒绝进行防雷装置检测或者经检测不合格又拒不整改的；
（三）对重大雷电灾害事故隐瞒不报的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_1a042d6476bf_29 := inBand 1000000 3000000
theorem rule_1a042d6476bf_29 (fen : Nat) :
    check_1a042d6476bf_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1a042d6476bf_29 999999, check_1a042d6476bf_29 1000000, check_1a042d6476bf_29 3000000, check_1a042d6476bf_29 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第三十条　违反本条例规定，有下列行为之一的，由市或者区、县（市）气象主管机构责令改正，给予警告，可以并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
(一)不具备防雷装置检测资质，擅自从事防雷装置检测的；
(二)超出防雷装置检测资质等级从事相关活动的；
(三)防雷装置设计未经当地气象主管机构审核或者审核未通过，擅自施工的；
(四)防雷装置未经当地气象主管机构验收或者未取得验收文件，擅自投入使用的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1a042d6476bf_30 := inBand 5000000 10000000
theorem rule_1a042d6476bf_30 (fen : Nat) :
    check_1a042d6476bf_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1a042d6476bf_30 4999999, check_1a042d6476bf_30 5000000, check_1a042d6476bf_30 10000000, check_1a042d6476bf_30 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第三十五条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_1a042d6476bf_35 := reached 20170901
theorem rule_1a042d6476bf_35 (d : Nat) (h : check_1a042d6476bf_35 d) (later : Nat) (le : d ≤ later) :
    check_1a042d6476bf_35 later := reached_later h le
example : ¬ check_1a042d6476bf_35 20170831 ∧ check_1a042d6476bf_35 20170901 := by
  unfold check_1a042d6476bf_35 reached
  decide

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文
第二十条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_12142d42b192_20 := reached 20231001
theorem rule_12142d42b192_20 (d : Nat) (h : check_12142d42b192_20 d) (later : Nat) (le : d ≤ later) :
    check_12142d42b192_20 later := reached_later h le
example : ¬ check_12142d42b192_20 20230930 ∧ check_12142d42b192_20 20231001 := by
  unfold check_12142d42b192_20 reached
  decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第十一条　集体协商双方首席代表根据实际需要可以书面委托本单位以外的专业人员担任本方的协商代表，但其人数不得超过本方协商代表人数的三分之一，履行职责的权限以委托书的授权为准。
双方应当自同意协商之日起十五日内产生协商代表，并书面告知对方。
双方协商代表一经产生，应当向全体职工公告。
除与对方串通损害本方利益以及其他不适合代表本方的情形外，无正当理由，双方不得更换本方的协商代表。更换协商代表，应当遵守本条例规定的代表产生程序，并在更换后书面告知对方。
日数余量 · 「自同意协商之日起十五日内」
-/
def check_eb56fef7b0da_11 := remaining .day 15
theorem rule_eb56fef7b0da_11 (used : Nat) :
    (∃ r : Int, check_eb56fef7b0da_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb56fef7b0da_11 .day 14, check_eb56fef7b0da_11 .day 15, check_eb56fef7b0da_11 .day 16, check_eb56fef7b0da_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第十五条　职工一方与用人单位均可以就劳动关系有关事项以书面形式向对方提出进行集体协商的要求，另一方应当在收到集体协商要求之日起二十日内给予书面答复。
已经建立工会的用人单位，由工会代表职工向用人单位一方提出集体协商；用人单位一方要求进行集体协商的，应当向本单位工会提出。
尚未建立工会的用人单位，由上级工会指导职工推荐的代表向用人单位一方提出集体协商；用人单位一方要求进行集体协商的，可以向本单位职工直接提出，也可以向上级工会提出。
职工和用人单位任何一方无正当理由不得拒绝或者拖延集体协商。
日数余量 · 「二十日内」
-/
def check_eb56fef7b0da_15 := remaining .day 20
theorem rule_eb56fef7b0da_15 (used : Nat) :
    (∃ r : Int, check_eb56fef7b0da_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb56fef7b0da_15 .day 19, check_eb56fef7b0da_15 .day 20, check_eb56fef7b0da_15 .day 21, check_eb56fef7b0da_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第二十二条　用人单位应当自双方首席代表签字之日起十日内，将集体合同文本一式三份报送市或者区、县（市）人力资源和社会保障行政部门审查。
市或者区、县（市）人力资源和社会保障行政部门自收到集体合同文本之日起十五日内未提出异议的，自第十六日起集体合同即行生效，也可以在第十五日前制作《集体合同审查意见书》，送达用人单位和职工双方，集体合同生效日期为《集体合同审查意见书》盖章确认的日期；提出异议的，用人单位和职工双方自收到《集体合同审查意见书》后，可以就提出异议的事项重新进行集体协商、订立集体合同，再报市或者区、县（市）人力资源和社会保障行政部门审查。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_eb56fef7b0da_22 := remaining .day 10
theorem rule_eb56fef7b0da_22 (used : Nat) :
    (∃ r : Int, check_eb56fef7b0da_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb56fef7b0da_22 .day 9, check_eb56fef7b0da_22 .day 10, check_eb56fef7b0da_22 .day 11, check_eb56fef7b0da_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第二十五条　有下列情形之一的，可以变更、解除集体合同或者专项集体合同：
（一）双方协商一致的；
（二）集体合同或者专项集体合同约定的变更或者解除条件出现的；
（三）因不可抗力等原因致使集体合同或者专项集体合同无法履行或者部分无法履行的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以变更、解除集体合同或者专项集体合同：」
-/
def check_eb56fef7b0da_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb56fef7b0da_25 (x1 x2 x3 x4 : Bool) :
    check_eb56fef7b0da_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb56fef7b0da_25, and_assoc]
example : (check_eb56fef7b0da_25 false false false false, check_eb56fef7b0da_25 false false false true, check_eb56fef7b0da_25 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第三十一条　用人单位代表组织应当自双方首席代表签字之日起十日内，将行业性或者区域性集体合同文本一式三份报送人力资源和社会保障行政部门审查。
人力资源和社会保障行政部门自收到集体合同文本之日起十五日内未提出异议的，自第十六日起集体合同即行生效，也可以在第十五日前制作《集体合同审查意见书》，送达用人单位和职工双方，集体合同生效日期为《集体合同审查意见书》盖章确认的日期；提出异议的，按照本条例第二十二条第二款规定的程序办理。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_eb56fef7b0da_31 := remaining .day 10
theorem rule_eb56fef7b0da_31 (used : Nat) :
    (∃ r : Int, check_eb56fef7b0da_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb56fef7b0da_31 .day 9, check_eb56fef7b0da_31 .day 10, check_eb56fef7b0da_31 .day 11, check_eb56fef7b0da_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第三十五条　违反本条例规定，有下列情形之一的，由市或者区、县（市）人力资源和社会保障行政部门责令限期改正：
（一）拒绝或者拖延集体协商的；
（二）开展集体协商、订立集体合同未按照规定程序进行的；
（三）未提供或者未按时、未如实提供集体协商和订立集体合同所需资料的；
（四）用人单位阻碍上级工会指导、帮助下级工会和职工进行集体协商、订立集体合同的；
（五）未按照规定报送集体合同文本的。
任一情形 · 「违反本条例规定，有下列情形之一的，由市或者区、县（市）人力资源和社会保障行政部门责令限期改正：」
-/
def check_eb56fef7b0da_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb56fef7b0da_35 (x1 x2 x3 x4 x5 : Bool) :
    check_eb56fef7b0da_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb56fef7b0da_35, and_assoc]
example : (check_eb56fef7b0da_35 false false false false false, check_eb56fef7b0da_35 false false false false true, check_eb56fef7b0da_35 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
