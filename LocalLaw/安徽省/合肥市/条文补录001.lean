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

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文
第二十六条　违反本条例第十一条规定，所有权人未按照保护规划，对其他建筑物、构筑物进行外部修缮装饰、添加设施的，由三河镇人民政府责令其停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，可以指定有资格的单位代为恢复原状或者采取其他补救措施，所需费用由责任人承担；造成严重后果的，对单位处以1万元以上3万元以下的罚款，对个人处以1000元以上5000元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_bc246a44de47_26 := inBand 1000000 3000000
theorem rule_bc246a44de47_26 (fen : Nat) :
    check_bc246a44de47_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bc246a44de47_26 999999, check_bc246a44de47_26 1000000, check_bc246a44de47_26 3000000, check_bc246a44de47_26 3000001) =
    (false, true, true, false) := by decide

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文
第三十条　违反本条例第二十四条第二款规定，对侵占、损毁非物质文化遗产资料、实物的，由三河镇人民政府责令限期改正；逾期不改正的，可以处以2000元以上1万元以下的罚款；情节严重的，可以处以1万元以上5万元以下的罚款。有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_bc246a44de47_30 := inBand 200000 1000000
theorem rule_bc246a44de47_30 (fen : Nat) :
    check_bc246a44de47_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bc246a44de47_30 199999, check_bc246a44de47_30 200000, check_bc246a44de47_30 1000000, check_bc246a44de47_30 1000001) =
    (false, true, true, false) := by decide

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文
第三十二条　本条例自2011年1月1日起施行。
施行日 · 「本条例自2011年1月1日起施行。」
-/
def check_bc246a44de47_32 := reached 20110101
theorem rule_bc246a44de47_32 (d : Nat) (h : check_bc246a44de47_32 d) (later : Nat) (le : d ≤ later) :
    check_bc246a44de47_32 later := reached_later h le
example : ¬ check_bc246a44de47_32 20101231 ∧ check_bc246a44de47_32 20110101 := by
  unfold check_bc246a44de47_32 reached
  decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第二十条　学生人身伤害事故发生后，学校应当及时成立事故处理小组或者指派专人负责事故处理工作。发生重大伤害事故的，由学校所在地人民政府组织教育、公安、安全生产监督以及有关部门组成联合调查组进行事故调查，并在事故发生之日起三十日内提出事故调查结果。法律、法规另有规定的，从其规定。
受伤害学生父母或者其他监护人有权了解学生人身伤害事故及相关调查处理情况。
日数余量 · 「三十日内」
-/
def check_44043b58d5e1_20 := remaining .day 30
theorem rule_44043b58d5e1_20 (used : Nat) :
    (∃ r : Int, check_44043b58d5e1_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_44043b58d5e1_20 .day 29, check_44043b58d5e1_20 .day 30, check_44043b58d5e1_20 .day 31, check_44043b58d5e1_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第二十二条　当事人申请调解的，教育行政主管部门应当在受理申请之日起三十日内完成调解。
在调解期限内，经调解，当事人达成一致意见的，应当签订调解协议书；调解不成，或者当事人提起诉讼，人民法院已经受理的，应当终止调解。调解结束或者终止，教育行政主管部门应当书面通知当事人。
对经调解达成的协议，当事人不履行或者反悔的，可以依法提起诉讼。
日数余量 · 「三十日内」
-/
def check_44043b58d5e1_22 := remaining .day 30
theorem rule_44043b58d5e1_22 (used : Nat) :
    (∃ r : Int, check_44043b58d5e1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_44043b58d5e1_22 .day 29, check_44043b58d5e1_22 .day 30, check_44043b58d5e1_22 .day 31, check_44043b58d5e1_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第二十五条　有下列情形之一，造成学生人身伤害事故的，学校应当依法承担相应的损害赔偿责任：
（一）学校的校舍、场地，学校提供给学生使用的其他教育教学和生活设施设备，以及药品、食品、饮用水等，不符合国家、省、市安全卫生质量标准或者使用标准的；
（二）学校的安全保卫、消防、设施设备管理等安全制度有明显疏漏，或者管理混乱，存在安全隐患的；
（三）学校组织教育教学活动，未对学生进行相应的安全教育，并未在可预见的范围内采取必要的安全防护措施的；
（四）学生有特异体质、特定疾病或者其他异常心理状况等情形，不适宜参加某种教育教学活动，学校知道或者应当知道，但未给予必要照顾的；
（五）教职工侮辱、殴打、体罚或者变相体罚学生，或者在履行职责过程中违反工作要求、操作规程、职业道德或者其他有关规定的；
（六）教职工发现学生行为具有危险性或者学生遭受侵害，但未进行必要的告诫、制止、保护的；
（七）对学生非正常缺席、擅自离校等与学生人身安全直接相关的信息，学校知道或者应当知道，但未及时告知学生父母或者其他监护人的；
（八）学生在校期间突发疾病或者受到伤害，学校知道或者应当知道后未根据实际情况及时救助的；
（九）学校知道或者应当知道教职工患有不适宜担任教育教学工作的疾病，但未采取必要措施的；
（十）学校未履行本条例规定的其他职责的；
（十一）法律、法规规定的其他应当由学校承担责任的情形。
任一情形 · 「有下列情形之一，造成学生人身伤害事故的，学校应当依法承担相应的损害赔偿责任：」
-/
def check_44043b58d5e1_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_44043b58d5e1_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_44043b58d5e1_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_44043b58d5e1_25, and_assoc]
example : (check_44043b58d5e1_25 false false false false false false false false false false false, check_44043b58d5e1_25 false false false false false false false false false false true, check_44043b58d5e1_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第三十二条　学校举办者和学校未按照本条例履行职责，对重大安全隐患未及时采取措施的，有关部门应当责令其限期改正；拒不改正或者有下列情形之一的，由教育行政主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）发生重大伤害事故的；
（二）发生学生人身伤害事故后未及时采取适当措施，造成严重后果的；
（三）瞒报、谎报、缓报或者漏报学生人身伤害事故的；
（四）妨碍事故调查或者提供虚假情况的；
（五）拒绝或者不配合有关部门依法实施安全监督管理职责的。
任一情形 · 「拒不改正或者有下列情形之一的，由教育行政主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_44043b58d5e1_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44043b58d5e1_32 (x1 x2 x3 x4 x5 : Bool) :
    check_44043b58d5e1_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44043b58d5e1_32, and_assoc]
example : (check_44043b58d5e1_32 false false false false false, check_44043b58d5e1_32 false false false false true, check_44043b58d5e1_32 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第十一条　市属金融机构在发放贷款时，不得有下列行为：
（一）附加不合理的贷款条件；
（二）收取承诺费、资金管理费；
（三）在规定之外收取财务顾问费、咨询费等；
（四）其他违法、违规行为。
禁止行为 · 「市属金融机构在发放贷款时，不得有下列行为：」
-/
def check_ff2f8f34ec24_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ff2f8f34ec24_11 (x1 x2 x3 x4 : Bool) :
    check_ff2f8f34ec24_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ff2f8f34ec24_11, and_assoc]
example : (check_ff2f8f34ec24_11 false false false false, check_ff2f8f34ec24_11 false false false true, check_ff2f8f34ec24_11 true false false false) =
    (false, true, true) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第三十一条　有关部门对企业检查结束后，应当在十个工作日内将检查结果和处理意见书面告知被检查企业，并提出检查报告送同级人民政府监察机关备案。
工作日数余量 · 「十个工作日内」
-/
def check_ff2f8f34ec24_31 := remaining .workday 10
theorem rule_ff2f8f34ec24_31 (used : Nat) :
    (∃ r : Int, check_ff2f8f34ec24_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ff2f8f34ec24_31 .workday 9, check_ff2f8f34ec24_31 .workday 10, check_ff2f8f34ec24_31 .workday 11, check_ff2f8f34ec24_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第三十七条　有关部门自接到举报、投诉之日起，应当在十个工作日内作出处理决定，并将处理结果答复举报、投诉人；逾期不能作出处理决定的应当予以说明。
对重大违法案件，应当在处理结束后五个工作日内向社会公布。
工作日数余量 · 「十个工作日内」
-/
def check_ff2f8f34ec24_37 := remaining .workday 10
theorem rule_ff2f8f34ec24_37 (used : Nat) :
    (∃ r : Int, check_ff2f8f34ec24_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ff2f8f34ec24_37 .workday 9, check_ff2f8f34ec24_37 .workday 10, check_ff2f8f34ec24_37 .workday 11, check_ff2f8f34ec24_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第四十四条　本条例自2013年7月1日起施行。
施行日 · 「本条例自2013年7月1日起施行。」
-/
def check_ff2f8f34ec24_44 := reached 20130701
theorem rule_ff2f8f34ec24_44 (d : Nat) (h : check_ff2f8f34ec24_44 d) (later : Nat) (le : d ≤ later) :
    check_ff2f8f34ec24_44 later := reached_later h le
example : ¬ check_ff2f8f34ec24_44 20130630 ∧ check_ff2f8f34ec24_44 20130701 := by
  unfold check_ff2f8f34ec24_44 reached
  decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文
第六十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_b99e924cb398_60 := reached 20240101
theorem rule_b99e924cb398_60 (d : Nat) (h : check_b99e924cb398_60 d) (later : Nat) (le : d ≤ later) :
    check_b99e924cb398_60 later := reached_later h le
example : ¬ check_b99e924cb398_60 20231231 ∧ check_b99e924cb398_60 20240101 := by
  unfold check_b99e924cb398_60 reached
  decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第九条　一个物业管理区域成立一个业主大会。
已交付的专有部分面积超过建筑物总面积百分之五十或者首批物业交付满三年的住宅小区，三个月内未召开业主大会会议的，街道办事处、乡镇人民政府在接到建设单位、前期物业服务企业或者五分之一以上业主提交的成立业主大会书面申请报告之日起四十五日内，应当组建业主大会会议筹备组。
业主大会会议筹备组组长由街道办事处、乡镇人民政府代表担任。筹备组由五至九人单数组成。
筹备组应当自组成之日起三个月内组织召开首次业主大会会议。六个月内无法召开首次业主大会会议或者首次业主大会会议未能选举产生业主委员会，由街道办事处、乡镇人民政府重新组织筹备工作。
日数余量 · 「四十五日内」
-/
def check_acefd529c497_9 := remaining .day 45
theorem rule_acefd529c497_9 (used : Nat) :
    (∃ r : Int, check_acefd529c497_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_acefd529c497_9 .day 44, check_acefd529c497_9 .day 45, check_acefd529c497_9 .day 46, check_acefd529c497_9 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第二十一条　物业承接查验档案资料属于全体业主所有，物业服务企业应当妥善保管。物业交接后三十日内，物业服务企业应当将承接查验档案资料复制报送街道办事处、乡镇人民政府。
物业服务企业在物业服务终止十日前，应当向业主委员会或者居民委员会、村民委员会移交物业承接查验档案资料，并经街道办事处、乡镇人民政府以及业主代表确认。
日数余量 · 「三十日内」
-/
def check_acefd529c497_21 := remaining .day 30
theorem rule_acefd529c497_21 (used : Nat) :
    (∃ r : Int, check_acefd529c497_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_acefd529c497_21 .day 29, check_acefd529c497_21 .day 30, check_acefd529c497_21 .day 31, check_acefd529c497_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第二十三条　建设单位实施前期物业管理，应当参照物业管理部门提供的示范文本制定前期物业服务合同；修改示范文本的，不得侵害业主的合法权益。
物业服务企业应当自物业交接后三十日内，按照规定将前期物业服务合同、临时管理规约等资料向县（市）区物业管理部门备案。县（市）区物业管理部门应当及时告知街道办事处、乡镇人民政府。
物业服务企业提供的定制化、个性化等增值服务不得在前期物业服务合同中约定。物业服务企业提供增值服务的，应当将增值服务内容、收费标准等事项进行公示，在物业交付后与业主另行约定。
日数余量 · 「三十日内」
-/
def check_acefd529c497_23 := remaining .day 30
theorem rule_acefd529c497_23 (used : Nat) :
    (∃ r : Int, check_acefd529c497_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_acefd529c497_23 .day 29, check_acefd529c497_23 .day 30, check_acefd529c497_23 .day 31, check_acefd529c497_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第五十条　违反本条例第四十四条第一款第（一）项规定，将没有防水要求的房间或者阳台改为卫生间、厨房间的，由物业管理部门责令限期改正、恢复原状，对装修人处以五百元以上一千元以下的罚款，对装修企业处以一千元以上一万元以下的罚款。
违反本条例第四十四条第一款第（三）项规定，擅自在建筑物外墙新增门窗、破坏外立面的，由有关部门依照相关法律法规实施行政处罚。
违反本条例第四十四条第一款第（六）项规定，不按照规定停放机动车、非机动车，或者占用公共区域长期停放车辆，影响道路通行安全的，由公安部门依法查处；影响消防安全的，由消防救援机构依法查处。
违反本条例第四十四条第一款第（九）项规定，擅自将住宅、车位、储藏间等改变为经营性用房的，由业主委员会根据管理规约约定进行协调、处理；协调处理不成的，由有关部门责令限期改正、恢复原状；情节严重的可以处以五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_acefd529c497_50 := inBand 50000 100000
theorem rule_acefd529c497_50 (fen : Nat) :
    check_acefd529c497_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_acefd529c497_50 49999, check_acefd529c497_50 50000, check_acefd529c497_50 100000, check_acefd529c497_50 100001) =
    (false, true, true, false) := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文
第十二条　民营经济组织应当节约集约用地。
具有下列情形之一的，市、县（市）区人民政府应当给予奖励或者优惠：
（一）新建多层标准化厂房、符合建设和使用要求的；
（二）小型微型企业租用符合条件的多层标准化厂房的；
（三）购买标准化厂房的；
（四）投资建立经认定的各类创业孵化基地的。
任一情形 · 「具有下列情形之一的，市、县（市）区人民政府应当给予奖励或者优惠：」
-/
def check_a9054735f30c_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9054735f30c_12 (x1 x2 x3 x4 : Bool) :
    check_a9054735f30c_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9054735f30c_12, and_assoc]
example : (check_a9054735f30c_12 false false false false, check_a9054735f30c_12 false false false true, check_a9054735f30c_12 true false false false) =
    (false, true, true) := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文
第十三条　鼓励和扶持民营经济组织扩大规模。
民营经济组织具有下列情形之一的，市、县（市）区人民政府应当给予奖励：
（一）新办微型企业并稳定经营的；
（二）个体工商户转为小型、微型企业的；
（三）新获得国家级、省级称号的；
（四）新进入全国民营企业五百强、全国民营企业服务业百强、全国民营企业制造业五百强的；
（五）获得国家级、省级创业示范基地的；
（六）企业所得税年增长达到规定幅度的；
（七）年营业收入首次突破规定数额的。
任一情形 · 「民营经济组织具有下列情形之一的，市、县（市）区人民政府应当给予奖励：」
-/
def check_a9054735f30c_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9054735f30c_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9054735f30c_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9054735f30c_13, and_assoc]
example : (check_a9054735f30c_13 false false false false false false false, check_a9054735f30c_13 false false false false false false true, check_a9054735f30c_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文
第二十一条　市、县（市）区人民政府应当采取补贴等形式为民营经济组织招用人员提供支持。
具有下列情形之一的，市、县（市）区人民政府应当给予补贴：
（一）职业中介机构为民营经济组织招用人员，招用的人员在企业工作六个月以上或者和企业签订一年以上劳动合同的；
（二）劳动者参加就业技能培训的；
（三）民营经济组织对签订六个月以上劳动合同的新录用人员，进行上岗前技能培训的；
（四）民营经济组织开展岗位技能培训并且其员工取得中级以上国家职业资格证书的。
任一情形 · 「具有下列情形之一的，市、县（市）区人民政府应当给予补贴：」
-/
def check_a9054735f30c_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9054735f30c_21 (x1 x2 x3 x4 : Bool) :
    check_a9054735f30c_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9054735f30c_21, and_assoc]
example : (check_a9054735f30c_21 false false false false, check_a9054735f30c_21 false false false true, check_a9054735f30c_21 true false false false) =
    (false, true, true) := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文
第二十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_f42f52b7c44c_26 := reached 20241101
theorem rule_f42f52b7c44c_26 (d : Nat) (h : check_f42f52b7c44c_26 d) (later : Nat) (le : d ≤ later) :
    check_f42f52b7c44c_26 later := reached_later h le
example : ¬ check_f42f52b7c44c_26 20241031 ∧ check_f42f52b7c44c_26 20241101 := by
  unfold check_f42f52b7c44c_26 reached
  decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第十七条　在公共资源交易中心交易的项目，应当符合法律、法规以及国家、省规定的交易条件。
有下列情形之一的，不得受理：
（一）依法需审批、核准而未获审批、核准的；
（二）权属有争议或者权属不明的；
（三）被依法采取限制措施的；
（四）法律、法规以及国家、省规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得受理：」
-/
def check_8d9ba4f5e1fb_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8d9ba4f5e1fb_17 (x1 x2 x3 x4 : Bool) :
    check_8d9ba4f5e1fb_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8d9ba4f5e1fb_17, and_assoc]
example : (check_8d9ba4f5e1fb_17 false false false false, check_8d9ba4f5e1fb_17 false false false true, check_8d9ba4f5e1fb_17 true false false false) =
    (false, true, true) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第二十二条　有下列情形之一的，应当终止交易：
（一）人民法院、仲裁机构或者有关行政执法机关确认项目单位对其委托交易的项目无处理权的；
（二）项目自委托之日起，因项目单位原因三个月内不进行交易，经催告后七日内无正当理由仍不进行交易的；
（三）依法应当终止交易的其他情形。
任一情形 · 「有下列情形之一的，应当终止交易：」
-/
def check_8d9ba4f5e1fb_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8d9ba4f5e1fb_22 (x1 x2 x3 : Bool) :
    check_8d9ba4f5e1fb_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8d9ba4f5e1fb_22, and_assoc]
example : (check_8d9ba4f5e1fb_22 false false false, check_8d9ba4f5e1fb_22 false false true, check_8d9ba4f5e1fb_22 true false false) =
    (false, true, true) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第二十七条　公共资源交易项目单位，应当对竞争主体资格条件进行审核，及时确认公共资源交易信息，履行交易项目验收等职责。
公共资源交易项目单位，对于应当进入公共资源交易中心进行交易的项目，不得有下列行为：
（一）采取化整为零或者以其他任何方式予以规避；
（二）擅自中止、终止交易；
（三）擅自拒绝签订合同或者提出额外附加条件；
（四）与公共资源交易竞争主体或者评审委员会成员恶意串通；
（五）法律、法规规定的其他行为。
禁止行为 · 「公共资源交易项目单位，对于应当进入公共资源交易中心进行交易的项目，不得有下列行为：」
-/
def check_8d9ba4f5e1fb_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8d9ba4f5e1fb_27 (x1 x2 x3 x4 x5 : Bool) :
    check_8d9ba4f5e1fb_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8d9ba4f5e1fb_27, and_assoc]
example : (check_8d9ba4f5e1fb_27 false false false false false, check_8d9ba4f5e1fb_27 false false false false true, check_8d9ba4f5e1fb_27 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第二十八条　公共资源交易竞争主体应当遵守交易活动的程序与规定，不得有下列行为：
（一）以他人名义交易或者以其他方式弄虚作假骗取项目竞得；
（二）恶意串通或者通过行贿等违法手段谋取竞得；
（三）捏造事实、伪造材料，或者以非法手段获取证明材料进行质疑或者投诉的；
（四）擅自放弃项目竞得资格、不签订交易合同、不提交履约保证金、在项目实施中降低技术标准；
（五）法律、法规规定的其他行为。
禁止行为 · 「公共资源交易竞争主体应当遵守交易活动的程序与规定，不得有下列行为：」
-/
def check_8d9ba4f5e1fb_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8d9ba4f5e1fb_28 (x1 x2 x3 x4 x5 : Bool) :
    check_8d9ba4f5e1fb_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8d9ba4f5e1fb_28, and_assoc]
example : (check_8d9ba4f5e1fb_28 false false false false false, check_8d9ba4f5e1fb_28 false false false false true, check_8d9ba4f5e1fb_28 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第二十九条　公共资源交易中介机构应当遵守交易活动的程序与规定，不得有下列行为：
（一）泄露应当保密的与公共资源交易活动有关的资料和信息；
（二）与项目单位、公共资源交易竞争主体串通损害国家利益、社会公共利益或者他人合法权益；
（三）在代理过程中接受贿赂或者获取其他不正当利益；
（四）在有关部门依法实施的监督检查中提供虚假情况；
（五）隐匿、销毁应当保存的交易文件或者伪造、变造交易文件；
（六）法律、法规规定的其他行为。
禁止行为 · 「公共资源交易中介机构应当遵守交易活动的程序与规定，不得有下列行为：」
-/
def check_8d9ba4f5e1fb_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8d9ba4f5e1fb_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d9ba4f5e1fb_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8d9ba4f5e1fb_29, and_assoc]
example : (check_8d9ba4f5e1fb_29 false false false false false false, check_8d9ba4f5e1fb_29 false false false false false true, check_8d9ba4f5e1fb_29 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第三十条　在项目评审过程中，专家成员应当按照交易文件规定的标准和方法进行评审，不得有下列行为：
（一）应当回避而不回避；
（二）擅离职守；
（三）不按照招标文件规定的评标标准和方法评标；
（四）私下接触投标人；
（五）向招标人征询确定中标人的意向或者接受任何单位或者个人明示或者暗示提出的倾向或者排斥特定投标人的要求；
（六）对依法应当否决的投标不提出否决意见；
（七）暗示或者诱导投标人作出澄清、说明或者接受投标人主动提出的澄清、说明；
（八）其他不客观、不公正履行职务的行为；
（九）法律、法规规定的其他行为。
禁止行为 · 「在项目评审过程中，专家成员应当按照交易文件规定的标准和方法进行评审，不得有下列行为：」
-/
def check_8d9ba4f5e1fb_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8d9ba4f5e1fb_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8d9ba4f5e1fb_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8d9ba4f5e1fb_30, and_assoc]
example : (check_8d9ba4f5e1fb_30 false false false false false false false false false, check_8d9ba4f5e1fb_30 false false false false false false false false true, check_8d9ba4f5e1fb_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文
第十七条　公园的设计、建设不得有下列行为：
（一）擅自增加游乐设施，将公园建成游乐场所；
（二）违反规定造景、过度硬化；
（三）建造偏离资源保护、雨洪调蓄等宗旨的人工湿地；
（四）擅自挖湖堆山、裁弯取直、筑坝截流、硬质驳岸等；
（五）损毁、擅自移植古树名木和超过规定树龄的树木；
（六）引进未经试验的外来植物；
（七）违背自然规律和生物特性反季节种植施工、过度密植；
（八）法律、法规禁止的其他行为。
禁止行为 · 「公园的设计、建设不得有下列行为：」
-/
def check_d615cb1ded8d_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d615cb1ded8d_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d615cb1ded8d_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d615cb1ded8d_17, and_assoc]
example : (check_d615cb1ded8d_17 false false false false false false false false, check_d615cb1ded8d_17 false false false false false false false true, check_d615cb1ded8d_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文
第三十条　公园内禁止下列行为：
（一）擅自开展商品展销、游商兜售、散发商业性广告宣传品；
（二）乱扔果皮、纸屑、烟蒂等废弃物，随地吐痰、便溺；
（三）在建筑物、构筑物、标识标牌、树木上涂写、刻划；
（四）在非指定区域游泳、滑冰、垂钓、烧烤、露营；
（五）伤害、捕捉园内动物；
（六）擅自放生动物；
（七）擅自砍伐和移植树木，损毁、采挖花草；
（八）损坏设施设备；
（九）在禁火区用火；
（十）擅自设置广告牌；
（十一）洗涤、种菜；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_d615cb1ded8d_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_d615cb1ded8d_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_d615cb1ded8d_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_d615cb1ded8d_30, and_assoc]
example : (check_d615cb1ded8d_30 false false false false false false false false false false false false, check_d615cb1ded8d_30 false false false false false false false false false false false true, check_d615cb1ded8d_30 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文
第三十五条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_d615cb1ded8d_35 := reached 20221001
theorem rule_d615cb1ded8d_35 (d : Nat) (h : check_d615cb1ded8d_35 d) (later : Nat) (le : d ≤ later) :
    check_d615cb1ded8d_35 later := reached_later h le
example : ¬ check_d615cb1ded8d_35 20220930 ∧ check_d615cb1ded8d_35 20221001 := by
  unfold check_d615cb1ded8d_35 reached
  decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第十一条　养犬人应当在犬只出生满三个月或者免疫接种狂犬病疫苗间隔期满时，将犬只送至农业农村部门规定的免疫点进行免疫接种狂犬病疫苗，并取得犬只免疫证明；取得犬只免疫证明后二十日内，携带犬只到公安机关规定的地点办理养犬登记。
日数余量 · 「二十日内」
-/
def check_0ed234e1bec3_11 := remaining .day 20
theorem rule_0ed234e1bec3_11 (used : Nat) :
    (∃ r : Int, check_0ed234e1bec3_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_0ed234e1bec3_11 .day 19, check_0ed234e1bec3_11 .day 20, check_0ed234e1bec3_11 .day 21, check_0ed234e1bec3_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第十四条　重点管理区域个人养犬应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）法律、法规规定的其他条件。
全部条件 · 「重点管理区域个人养犬应当符合下列条件：」
-/
def check_0ed234e1bec3_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0ed234e1bec3_14 (x1 x2 x3 : Bool) :
    check_0ed234e1bec3_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0ed234e1bec3_14, and_assoc]
example : (check_0ed234e1bec3_14 true true true, check_0ed234e1bec3_14 true true false, check_0ed234e1bec3_14 false true true) =
    (true, false, false) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第十五条　重点管理区域，单位养犬应当符合下列条件：
（一）有护卫工作需要；
（二）有健全的养犬管理制度；
（三）有看管犬只的专门人员；
（四）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；
（五）法律、法规规定的其他条件。
全部条件 · 「重点管理区域，单位养犬应当符合下列条件：」
-/
def check_0ed234e1bec3_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_0ed234e1bec3_15 (x1 x2 x3 x4 x5 : Bool) :
    check_0ed234e1bec3_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_0ed234e1bec3_15, and_assoc]
example : (check_0ed234e1bec3_15 true true true true true, check_0ed234e1bec3_15 true true true true false, check_0ed234e1bec3_15 false true true true true) =
    (true, false, false) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第十八条　有下列情形之一的，养犬人应当在十五日内持养犬登记证和犬只标识到公安机关规定的地点办理变更、注销手续：
（一）养犬人住址或者地址变更的；
（二）饲养的犬只赠与他人的；
（三）放弃饲养犬只，并送交犬只收容场所的。
任一情形 · 「有下列情形之一的，养犬人应当在十五日内持养犬登记证和犬只标识到公安机关规定的地点办理变更、注销手续：」
-/
def check_0ed234e1bec3_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0ed234e1bec3_18 (x1 x2 x3 : Bool) :
    check_0ed234e1bec3_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0ed234e1bec3_18, and_assoc]
example : (check_0ed234e1bec3_18 false false false, check_0ed234e1bec3_18 false false true, check_0ed234e1bec3_18 true false false) =
    (false, true, true) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第三十五条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）在重点管理区域每户养犬超过一只的，责令限期改正；逾期未改正的，处以每只五百元以上一千元以下的罚款；
（二）在重点管理区域饲养禁养犬只的，责令限期改正；逾期未改正的，没收禁养犬只，并处以每只一千元以上五千元以下的罚款；
（三）未办理养犬登记的，责令限期改正；逾期未改正的，对个人处以五百元以上一千元以下的罚款，对单位处以一千元以上五千元以下的罚款；
（四）未办理养犬登记延续手续的，责令限期改正；逾期未改正的，对个人处以一百元以上五百元以下的罚款，对单位处以一千元以上二千元以下的罚款；
（五）携带禁养犬进入重点管理区域的，携带犬只外出未为犬只佩戴标识或者遗弃犬只的，责令改正；拒不改正的，对个人处以五十元以上二百元以下的罚款，对单位处以五百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关予以处罚：」
-/
def check_0ed234e1bec3_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0ed234e1bec3_35 (x1 x2 x3 x4 x5 : Bool) :
    check_0ed234e1bec3_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0ed234e1bec3_35, and_assoc]
example : (check_0ed234e1bec3_35 false false false false false, check_0ed234e1bec3_35 false false false false true, check_0ed234e1bec3_35 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第三十六条　违反本条例第二十一条第（二）项规定，养犬人未为犬只束犬绳并牵引的，违反本条例第二十一条第（六）项规定，养犬人未即时清理犬只排泄物影响环境卫生的，由城市管理部门责令改正，并处以五十元以上二百元以下的罚款。
违反本条例第二十二条规定，携带犬只乘坐公共交通工具、进入禁止进入场所的，由城市管理部门责令改正，拒不改正的，处以五十元以上一百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_0ed234e1bec3_36 := inBand 5000 20000
theorem rule_0ed234e1bec3_36 (fen : Nat) :
    check_0ed234e1bec3_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_0ed234e1bec3_36 4999, check_0ed234e1bec3_36 5000, check_0ed234e1bec3_36 20000, check_0ed234e1bec3_36 20001) =
    (false, true, true, false) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第三十八条　养犬管理部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）为不符合条件的养犬人办理养犬登记等手续的；
（二）对符合条件的养犬人，不予办理或者拖延办理养犬登记等手续的；
（三）对执行职务中发现的问题或者接到的举报、投诉，未依法处理的；
（四）将没收的犬只据为己有或者转送他人的；
（五）玩忽职守、滥用职权、徇私舞弊的其他行为。
任一情形 · 「养犬管理部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0ed234e1bec3_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0ed234e1bec3_38 (x1 x2 x3 x4 x5 : Bool) :
    check_0ed234e1bec3_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0ed234e1bec3_38, and_assoc]
example : (check_0ed234e1bec3_38 false false false false false, check_0ed234e1bec3_38 false false false false true, check_0ed234e1bec3_38 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第十二条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）发布的就业信息中包含歧视性内容；
（三）伪造、涂改、转让人力资源服务许可证；
（四）为无合法证照的用人单位提供职业中介服务；
（五）介绍未满十六周岁的未成年人就业；
（六）为无合法身份证件的劳动者提供职业中介服务；
（七）介绍劳动者从事法律、法规禁止从事的职业；
（八）扣押劳动者的居民身份证或者其他证件；
（九）向劳动者收取押金；
（十）以暴力、胁迫、欺诈等方式进行职业中介活动；
（十一）超出核准的业务范围经营；
（十二）其他违反法律、法规规定的行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_6b6e6808be09_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_6b6e6808be09_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_6b6e6808be09_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_6b6e6808be09_12, and_assoc]
example : (check_6b6e6808be09_12 false false false false false false false false false false false false, check_6b6e6808be09_12 false false false false false false false false false false false true, check_6b6e6808be09_12 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第十六条　用人单位不得有下列行为：
（一）提供、发布虚假招聘信息；
（二）以招工为名牟取不正当利益或者进行其他违法活动；
（三）招用无合法身份证件的劳动者；
（四）非法招用未满十六周岁的未成年人；
（五）扣押被录用劳动者的居民身份证或者其他证件；
（六）以担保或者其他名义向劳动者收取财物；
（七）法律、法规禁止的其他行为。
禁止行为 · 「用人单位不得有下列行为：」
-/
def check_6b6e6808be09_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6b6e6808be09_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6b6e6808be09_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6b6e6808be09_16, and_assoc]
example : (check_6b6e6808be09_16 false false false false false false false, check_6b6e6808be09_16 false false false false false false true, check_6b6e6808be09_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第二十一条　用人单位应当依法与劳动者订立无固定期限劳动合同。
用人单位有下列行为之一，规避与劳动者订立无固定期限劳动合同的，劳动者的工作年限和订立固定期限劳动合同的次数应当连续计算：
（一）强迫劳动者辞职后再与其订立劳动合同的；
（二）通过设立关联企业，与劳动者订立劳动合同时交替变换用人单位名称的；
（三）通过注销原单位、设立新单位的方式，将劳动者重新安排到新单位，工作地点、工作内容没有实质性变化的；
（四）违法进行劳务派遣的；
（五）违法进行业务外包的；
（六）违法进行非全日制用工的；
（七）其它明显违反诚实信用和公平原则的规避行为。
任一情形 · 「用人单位有下列行为之一，规避与劳动者订立无固定期限劳动合同的，劳动者的工作年限和订立固定期限劳动合同的次数应当连续计算：」
-/
def check_6b6e6808be09_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6b6e6808be09_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6b6e6808be09_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6b6e6808be09_21, and_assoc]
example : (check_6b6e6808be09_21 false false false false false false false, check_6b6e6808be09_21 false false false false false false true, check_6b6e6808be09_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十五条　违反本条例第十二条规定，有下列行为之一的，由劳动行政主管部门或者其他有关部门责令改正；有违法所得的，没收违法所得，并处以一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证：
（一）提供虚假就业信息；
（二）伪造、涂改、转让人力资源服务许可证；
（三）为无合法证照的用人单位提供职业中介服务。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6b6e6808be09_35 := inBand 1000000 5000000
theorem rule_6b6e6808be09_35 (fen : Nat) :
    check_6b6e6808be09_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6b6e6808be09_35 999999, check_6b6e6808be09_35 1000000, check_6b6e6808be09_35 5000000, check_6b6e6808be09_35 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第四十条　用人单位违反本条例第十六条规定有下列行为之一的，由劳动行政主管部门责令改正，并可处以一千元以下的罚款，对当事人造成损害的，应当承担赔偿责任：
（一）提供、发布虚假招聘信息；
（二）以招工为名牟取不正当利益或者进行其他违法活动；
（三）招用无合法身份证件的劳动者。
任一情形 · 「用人单位违反本条例第十六条规定有下列行为之一的，由劳动行政主管部门责令改正，并可处以一千元以下的罚款，对当事人造成损害的，应当承担赔偿责任：」
-/
def check_6b6e6808be09_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6b6e6808be09_40 (x1 x2 x3 : Bool) :
    check_6b6e6808be09_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6b6e6808be09_40, and_assoc]
example : (check_6b6e6808be09_40 false false false, check_6b6e6808be09_40 false false true, check_6b6e6808be09_40 true false false) =
    (false, true, true) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第四十五条　劳动行政主管部门或者有关部门及其工作人员违反本条例，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）违反规定发放许可证、照的；
（二）无正当理由对应许可、批准的事项不予批准，逾期不作答复，也不说明理由的；
（三）对违反本条例的行为不查处或者不及时查处的；
（四）违反法定程序规定实施行政处罚的；
（五）对罚没款、罚没物品违法予以处理的；
（六）利用职务的便利，索取或者收受他人财物的；
（七）未履行应尽的监督管理职责的；
（八）依照法律、法规规定应当承担行政执法过错责任的其他行为。
任一情形 · 「劳动行政主管部门或者有关部门及其工作人员违反本条例，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_6b6e6808be09_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6b6e6808be09_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6b6e6808be09_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6b6e6808be09_45, and_assoc]
example : (check_6b6e6808be09_45 false false false false false false false false, check_6b6e6808be09_45 false false false false false false false true, check_6b6e6808be09_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文
第二十二条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_982f50e8f9d3_22 := reached 20251201
theorem rule_982f50e8f9d3_22 (d : Nat) (h : check_982f50e8f9d3_22 d) (later : Nat) (le : d ≤ later) :
    check_982f50e8f9d3_22 later := reached_later h le
example : ¬ check_982f50e8f9d3_22 20251130 ∧ check_982f50e8f9d3_22 20251201 := by
  unfold check_982f50e8f9d3_22 reached
  decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第四十八条　违反本条例第十四条、第十九条规定，建设单位、施工单位有下列行为之一，由城市管理部门责令改正，并依法予以处罚：
（一）超过建筑施工场界噪声排放标准排放噪声的；
（二）未按照规定取得证明，在噪声敏感建筑物集中区域午间、夜间进行产生噪声污染的建筑施工作业的。
任一情形 · 「违反本条例第十四条、第十九条规定，建设单位、施工单位有下列行为之一，由城市管理部门责令改正，并依法予以处罚：」
-/
def check_c18dfeedc321_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c18dfeedc321_48 (x1 x2 : Bool) :
    check_c18dfeedc321_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c18dfeedc321_48]
example : (check_c18dfeedc321_48 false false, check_c18dfeedc321_48 false true, check_c18dfeedc321_48 true false) =
    (false, true, true) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第四十九条　违反本条例第十六条、第十九条规定，有下列行为之一，由城乡建设或者有关部门责令改正，并依法予以处罚：
（一）建设单位未按照规定将噪声污染防治费用列入工程造价的；
（二）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声的；
（三）因特殊需要必须连续施工作业，施工单位未提前两日公告附近居民的。
任一情形 · 「违反本条例第十六条、第十九条规定，有下列行为之一，由城乡建设或者有关部门责令改正，并依法予以处罚：」
-/
def check_c18dfeedc321_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c18dfeedc321_49 (x1 x2 x3 : Bool) :
    check_c18dfeedc321_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c18dfeedc321_49, and_assoc]
example : (check_c18dfeedc321_49 false false false, check_c18dfeedc321_49 false false true, check_c18dfeedc321_49 true false false) =
    (false, true, true) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第五十二条　违反本条例第二十九条、第三十条规定，有下列行为之一，由公安机关说服教育，并依法予以处罚：
（一）在街道、广场、公园等公共场所开展娱乐、聚会、体育锻炼等活动，未遵守公共场所相关规定，未采取有效措施，防止噪声污染的；
（二）在法定节假日、休息日的全天，工作日的十二时至十四时、十八时至次日八时，使用电钻、电锯、电刨、冲击钻等产生噪声污染的工具进行室内装修作业，造成噪声污染的。
任一情形 · 「违反本条例第二十九条、第三十条规定，有下列行为之一，由公安机关说服教育，并依法予以处罚：」
-/
def check_c18dfeedc321_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c18dfeedc321_52 (x1 x2 : Bool) :
    check_c18dfeedc321_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c18dfeedc321_52]
example : (check_c18dfeedc321_52 false false, check_c18dfeedc321_52 false true, check_c18dfeedc321_52 true false) =
    (false, true, true) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第三十八条　地下管线建设单位应当在地下管线工程通过规划核实后十日内向市、县（市）城乡建设行政主管部门报送地下管线测量成果资料；依附于道路建设的，道路建设单位应当统一报送；轨道交通、人防坑道、综合管廊等地下空间工程，主体工程建设单位应当统一报送。
管线单位应当定期向市、县（市）城乡建设行政主管部门报送符合统一技术标准的地下管线测量资料。
市、县（市）城乡建设行政主管部门应当及时将地下管线测量成果数据信息录入地下管线综合管理信息系统，作为地下管线查询和管理的依据。
日数余量 · 「十日内」
-/
def check_7e4dea7042cf_38 := remaining .day 10
theorem rule_7e4dea7042cf_38 (used : Nat) :
    (∃ r : Int, check_7e4dea7042cf_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7e4dea7042cf_38 .day 9, check_7e4dea7042cf_38 .day 10, check_7e4dea7042cf_38 .day 11, check_7e4dea7042cf_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十二条　违反本条例第十六条第一款规定，建设单位未取得相关区域地下管线现状资料组织工程设计和施工的，由城市管理部门责令限期改正，处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_42 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_42 (fen : Nat) :
    check_7e4dea7042cf_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_42 4999999, check_7e4dea7042cf_42 5000000, check_7e4dea7042cf_42 10000000, check_7e4dea7042cf_42 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十三条　违反本条例第十九条第一款规定，建设单位未组织签订保护协议的，由城市管理部门责令限期改正，处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_43 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_43 (fen : Nat) :
    check_7e4dea7042cf_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_43 4999999, check_7e4dea7042cf_43 5000000, check_7e4dea7042cf_43 10000000, check_7e4dea7042cf_43 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十四条　建设工程施工单位违反本条例第二十条第（二）项、第（三）项规定，未立即停止施工并采取保护措施的，由城市管理部门责令限期改正，可以处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_44 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_44 (fen : Nat) :
    check_7e4dea7042cf_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_44 4999999, check_7e4dea7042cf_44 5000000, check_7e4dea7042cf_44 10000000, check_7e4dea7042cf_44 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十五条　违反本条例第二十一条第一款规定，地下管线建设单位、道路建设单位、主体工程建设单位在办理施工审批或者道路挖掘审批前未确定地下管线竣工测量单位的，由城市管理部门责令限期改正，处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_45 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_45 (fen : Nat) :
    check_7e4dea7042cf_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_45 4999999, check_7e4dea7042cf_45 5000000, check_7e4dea7042cf_45 10000000, check_7e4dea7042cf_45 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十六条　违反本条例第三十一条第二款规定，管线单位未按照规定拆除废弃管线或者封填管道并报送相关信息和资料的，由城市管理部门责令限期改正，可以处以二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_7e4dea7042cf_46 := inBand 2000000 5000000
theorem rule_7e4dea7042cf_46 (fen : Nat) :
    check_7e4dea7042cf_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7e4dea7042cf_46 1999999, check_7e4dea7042cf_46 2000000, check_7e4dea7042cf_46 5000000, check_7e4dea7042cf_46 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十七条　违反本条例第三十八条第一款规定，地下管线建设单位、道路建设单位、主体工程建设单位未报送地下管线测量资料的，由城市管理部门责令限期改正，逾期不改正的，处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_47 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_47 (fen : Nat) :
    check_7e4dea7042cf_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_47 4999999, check_7e4dea7042cf_47 5000000, check_7e4dea7042cf_47 10000000, check_7e4dea7042cf_47 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十八条　违反本条例第三十九条第（二）项规定，建设单位报送的地下管线测量资料不符合地下管线综合管理信息系统入库要求的，由城市管理部门责令限期改正，逾期不改正的，处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7e4dea7042cf_48 := inBand 5000000 10000000
theorem rule_7e4dea7042cf_48 (fen : Nat) :
    check_7e4dea7042cf_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7e4dea7042cf_48 4999999, check_7e4dea7042cf_48 5000000, check_7e4dea7042cf_48 10000000, check_7e4dea7042cf_48 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第四十九条　有关主管部门及其工作人员违反本条例规定,有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处理：
（一）未按规定办理地下管线工程施工审批手续；
（二）未按规定进行规划核实；
（三）地下管线测量数据验收合格后超过半年，未录入地下管线综合管理信息系统；
（四）接收不符合地下管线综合管理信息系统要求的档案资料。
任一情形 · 「有关主管部门及其工作人员违反本条例规定,有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处理：」
-/
def check_7e4dea7042cf_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7e4dea7042cf_49 (x1 x2 x3 x4 : Bool) :
    check_7e4dea7042cf_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7e4dea7042cf_49, and_assoc]
example : (check_7e4dea7042cf_49 false false false false, check_7e4dea7042cf_49 false false false true, check_7e4dea7042cf_49 true false false false) =
    (false, true, true) := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第二十三条　在地下综合管廊安全保护范围内，禁止下列行为：
（一）损毁或者擅自开启、占用地下综合管廊设施；
（二）擅自进入地下综合管廊；
（三）倾倒垃圾、污水，排放有害液体或者气体；
（四）堆放易燃、易爆或者腐蚀性、放射性物质；
（五）覆盖、涂改、移动、损毁地下综合管廊安全警示标志和质量终身责任永久性标牌；
（六）其他危害地下综合管廊安全的行为。
禁止行为 · 「在地下综合管廊安全保护范围内，禁止下列行为：」
-/
def check_b6de4ce093af_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b6de4ce093af_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b6de4ce093af_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b6de4ce093af_23, and_assoc]
example : (check_b6de4ce093af_23 false false false false false false, check_b6de4ce093af_23 false false false false false true, check_b6de4ce093af_23 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第二十八条　违反本条例第十八条第二项规定，地下综合管廊运营管理单位未按照规定养护、维修和定期检测地下综合管廊的，由城乡建设行政主管部门责令改正，由城市管理部门或者其他负有监督管理职责的部门处以一万元以上五万元以下的罚款；逾期未改正的，处以五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处以一万元以上二万元以下的罚款。
违反本条例第十八条第三项规定，地下综合管廊运营管理单位未按照规定采取措施及时消除安全隐患的，由城乡建设行政主管部门责令改正，由城市管理部门或者其他负有监督管理职责的部门处以一万元以上五万元以下的罚款；逾期未改正的，对其直接负责的主管人员和其他直接责任人员处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_b6de4ce093af_28 := inBand 5000000 20000000
theorem rule_b6de4ce093af_28 (fen : Nat) :
    check_b6de4ce093af_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b6de4ce093af_28 4999999, check_b6de4ce093af_28 5000000, check_b6de4ce093af_28 20000000, check_b6de4ce093af_28 20000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第二十九条　违反本条例第十九条第二项规定，入廊管线单位未按照规定对管线进行巡查、维护的，由城乡建设行政主管部门责令改正，由城市管理部门或者其他负有监督管理职责的部门处以一万元以上五万元以下的罚款；逾期未改正的，处以五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处以一万元以上二万元以下的罚款。
违反本条例第十九条第三项规定，入廊管线单位在地下综合管廊内从事明火等存在安全隐患作业，未制定施工方案并经地下综合管廊运营管理单位同意的，由城乡建设行政主管部门责令改正，由城市管理部门或者其他负有监督管理职责的部门处以一万元以上十万元以下的罚款；逾期未改正的，处以十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处以二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b6de4ce093af_29 := inBand 1000000 5000000
theorem rule_b6de4ce093af_29 (fen : Nat) :
    check_b6de4ce093af_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b6de4ce093af_29 999999, check_b6de4ce093af_29 1000000, check_b6de4ce093af_29 5000000, check_b6de4ce093af_29 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第三十条　违反本条例第二十三条第二项规定，擅自进入地下综合管廊的，由城乡建设行政主管部门责令改正；逾期未改正的，由城市管理部门或者其他负有监督管理职责的部门处以两百元以上一千元以下的罚款。
违反本条例第二十三条第五项规定，覆盖、涂改、移动、损毁地下综合管廊的安全警示标志或者质量终身责任永久性标牌的，由城乡建设行政主管部门责令改正；逾期未改正的，由城市管理部门或者其他负有监督管理职责的部门处以一千元以上五千元以下的罚款。
罚款区间 · 「两百元以上一千元以下的罚款」
-/
def check_b6de4ce093af_30 := inBand 20000 100000
theorem rule_b6de4ce093af_30 (fen : Nat) :
    check_b6de4ce093af_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b6de4ce093af_30 19999, check_b6de4ce093af_30 20000, check_b6de4ce093af_30 100000, check_b6de4ce093af_30 100001) =
    (false, true, true, false) := by decide

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文
第十四条　网格员不得有下列行为：
（一）泄露国家秘密、商业秘密、个人隐私以及其他不宜公开的信息；
（二）利用工作之便谋取私利；
（三）弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴；
（五）其他违反法律、法规规定的行为。
禁止行为 · 「网格员不得有下列行为：」
-/
def check_82f0cc302c97_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_82f0cc302c97_14 (x1 x2 x3 x4 x5 : Bool) :
    check_82f0cc302c97_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_82f0cc302c97_14, and_assoc]
example : (check_82f0cc302c97_14 false false false false false, check_82f0cc302c97_14 false false false false true, check_82f0cc302c97_14 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文
第二十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_82f0cc302c97_22 := reached 20250701
theorem rule_82f0cc302c97_22 (d : Nat) (h : check_82f0cc302c97_22 d) (later : Nat) (le : d ≤ later) :
    check_82f0cc302c97_22 later := reached_later h le
example : ¬ check_82f0cc302c97_22 20250630 ∧ check_82f0cc302c97_22 20250701 := by
  unfold check_82f0cc302c97_22 reached
  decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第十八条　控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：
（一）总体规划修改对用地布局和功能产生重大影响的；
（二）因实施国家、省、市重大建设工程或者重点工程建设需要修改的；
（三）实施基础设施、公共服务设施和防灾减灾工程等民生工程建设需要修改的；
（四）规划审批机关认为应当修改规划的其他情形。
任一情形 · 「控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：」
-/
def check_17f0adbb0342_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17f0adbb0342_18 (x1 x2 x3 x4 : Bool) :
    check_17f0adbb0342_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17f0adbb0342_18, and_assoc]
example : (check_17f0adbb0342_18 false false false false, check_17f0adbb0342_18 false false false true, check_17f0adbb0342_18 true false false false) =
    (false, true, true) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第三十五条　经审定的修建性详细规划、建设工程设计方案应当作为建设工程规划许可证的附件。
建设工程规划许可证的核发机关应当依法将经审定的修建性详细规划、建设工程设计方案的总平面图，自审定之日起二十日内在政府网站、固定场所等予以公布，涉及保密内容的除外。
建设单位应当自取得建设工程规划许可证之日起，在施工现场醒目位置设置公告牌，将建设工程规划许可证、规划总平面图、建筑平面图、立面图、剖面图、各项技术指标、建筑后退道路红线和用地地界以及与周边建筑的距离等内容公示至建设工程规划核实完成。
日数余量 · 「自审定之日起二十日内」
-/
def check_17f0adbb0342_35 := remaining .day 20
theorem rule_17f0adbb0342_35 (used : Nat) :
    (∃ r : Int, check_17f0adbb0342_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_17f0adbb0342_35 .day 19, check_17f0adbb0342_35 .day 20, check_17f0adbb0342_35 .day 21, check_17f0adbb0342_35 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第三十七条　在城市、镇规划区内进行临时建设的，建设单位或者个人应当向市、县（市）城乡规划主管部门申请办理临时建设用地规划许可证和临时建设工程规划许可证。临时建设需要临时使用土地的，还应当依法办理临时用地报批手续。
临时建设工程使用期限届满，或者因国家、省、市重点建设项目需要提前拆除的，建设单位或者个人应当自使用期限届满之日或者接到城乡规划主管部门书面提前拆除通知之日起十五日内自行拆除，并清理场地。
经城乡规划主管部门批准建设的临时建设工程，不得转让、出租、抵押或者擅自改变使用性质。
日数余量 · 「自使用期限届满之日或者接到城乡规划主管部门书面提前拆除通知之日起十五日内」
-/
def check_17f0adbb0342_37 := remaining .day 15
theorem rule_17f0adbb0342_37 (used : Nat) :
    (∃ r : Int, check_17f0adbb0342_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_17f0adbb0342_37 .day 14, check_17f0adbb0342_37 .day 15, check_17f0adbb0342_37 .day 16, check_17f0adbb0342_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第六十条　建设单位或者个人有下列行为之一的，由城乡规划主管部门或者城市管理部门责令限期拆除，并处以临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的；
（四）出租、转让、抵押临时建设工程或者改变临时建设工程使用性质的。
任一情形 · 「建设单位或者个人有下列行为之一的，由城乡规划主管部门或者城市管理部门责令限期拆除，并处以临时建设工程造价一倍以下的罚款：」
-/
def check_17f0adbb0342_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17f0adbb0342_60 (x1 x2 x3 x4 : Bool) :
    check_17f0adbb0342_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17f0adbb0342_60, and_assoc]
example : (check_17f0adbb0342_60 false false false false, check_17f0adbb0342_60 false false false true, check_17f0adbb0342_60 true false false false) =
    (false, true, true) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第六十三条　本条例自2013年1月1日起施行。
施行日 · 「本条例自2013年1月1日起施行。」
-/
def check_17f0adbb0342_63 := reached 20130101
theorem rule_17f0adbb0342_63 (d : Nat) (h : check_17f0adbb0342_63 d) (later : Nat) (le : d ≤ later) :
    check_17f0adbb0342_63 later := reached_later h le
example : ¬ check_17f0adbb0342_63 20121231 ∧ check_17f0adbb0342_63 20130101 := by
  unfold check_17f0adbb0342_63 reached
  decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第二十九条　城市供水单位应当保障不间断供水，不得擅自停水。由于工程施工、设备维修等原因确需停止供水或者降压供水的，城市供水单位应当向市、县（市）人民政府城市供水行政主管部门提出申请，并报送相关的供水管网图、应急供水方案等资料。城市供水行政主管部门自受理申请之日起五个工作日内予以书面答复。经城市供水行政主管部门批准后，城市供水单位应当提前二十四小时将停水原因、时间及恢复供水时间等通知用户。
因紧急抢修不能提前通知的，城市供水单位应当在抢修同时通知用户，并尽快恢复供水，及时补办有关手续。
超过二十四小时不能恢复供水的，城市供水单位应当采取应急供水措施，保证居民基本生活用水。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_26073ceee461_29 := remaining .workday 5
theorem rule_26073ceee461_29 (used : Nat) :
    (∃ r : Int, check_26073ceee461_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_26073ceee461_29 .workday 4, check_26073ceee461_29 .workday 5, check_26073ceee461_29 .workday 6, check_26073ceee461_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第四十六条　禁止下列损害城市公共供水设施、危害城市供水安全的行为：
（一）在供水设施安全保护范围内，建造建筑物和构筑物、挖坑、取土、堆放易燃易爆有毒有害物质；
（二）在城市公共供水管道周围1.5米以内种植乔木；
（三）损坏、盗窃、擅自启闭管网阀门或者擅自移动、迁移、拆除、占用、改装城市公共供水设施；
（四）向城市公共供水设施排放污水、倾倒垃圾；
（五）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（六）其他损害城市公共供水设施、危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市公共供水设施、危害城市供水安全的行为：」
-/
def check_26073ceee461_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_26073ceee461_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_26073ceee461_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_26073ceee461_46, and_assoc]
example : (check_26073ceee461_46 false false false false false false, check_26073ceee461_46 false false false false false true, check_26073ceee461_46 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第五十三条　违反本条例第三十九条第一款第一项至第五项、第七项规定的，由市、县（市）区人民政府城市供水行政主管部门责令改正，并对单位处以五千元以上二万元以下罚款，对个人处以一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_26073ceee461_53 := inBand 500000 2000000
theorem rule_26073ceee461_53 (fen : Nat) :
    check_26073ceee461_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_26073ceee461_53 499999, check_26073ceee461_53 500000, check_26073ceee461_53 2000000, check_26073ceee461_53 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第五十四条　违反本条例第四十六条第一、二项规定的，由市、县（市）区人民政府城市供水行政主管部门责令改正，并处以五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_26073ceee461_54 := inBand 500000 2000000
theorem rule_26073ceee461_54 (fen : Nat) :
    check_26073ceee461_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_26073ceee461_54 499999, check_26073ceee461_54 500000, check_26073ceee461_54 2000000, check_26073ceee461_54 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第五十五条　违反本条例第四十八条规定，自建设施的供水管网或者内部用水系统擅自与城市公共供水管网连接的，由市、县（市）区人民政府城市供水行政主管部门责令改正，并对单位处以五千元以上二万元以下罚款，对个人处以一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_26073ceee461_55 := inBand 500000 2000000
theorem rule_26073ceee461_55 (fen : Nat) :
    check_26073ceee461_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_26073ceee461_55 499999, check_26073ceee461_55 500000, check_26073ceee461_55 2000000, check_26073ceee461_55 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第五十六条　市、县（市）区人民政府城市供水行政主管部门和其他有关部门的工作人员在城市供水、用水监督管理工作中，有下列行为之一的，对负有责任的主管人员和直接责任人员应当依法给予处分：
（一）违法批准取用地下水的；
（二）未依法履行城市供水监督职责的；
（三）在城市供水突发事件中，未及时采取应急措施的；
（四）在特许经营监督管理活动中，滥用职权，牟取利益的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市、县（市）区人民政府城市供水行政主管部门和其他有关部门的工作人员在城市供水、用水监督管理工作中，有下列行为之一的，对负有责任的主管人员和直接责任人员应当依法给予处分：」
-/
def check_26073ceee461_56 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_26073ceee461_56 (x1 x2 x3 x4 x5 : Bool) :
    check_26073ceee461_56 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_26073ceee461_56, and_assoc]
example : (check_26073ceee461_56 false false false false false, check_26073ceee461_56 false false false false true, check_26073ceee461_56 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十八条　县（市）区人民政府应当设立临时建筑垃圾中转场所，并加强管理。
建筑垃圾消纳场所的设置应当符合土地利用、环境保护等要求，经县（市）区人民政府批准后，报市城市管理行政主管部门备案，并符合下列要求：
（一）具有相应的摊铺、碾压、照明等机械和设备；
（二）出入口道路和场内车辆通行道路应当硬化，满足载重车辆通行要求；完成的作业面应当及时压实、覆盖；渣土处置场地应当采取覆盖、固化或者绿化等防尘、降尘措施；
（三）制定并落实环境卫生和安全管理制度；在醒目位置设立公示牌、场地平面图、进场路线图；公布负责人、管理人名单、联系电话等。
违反本条第二款规定，经营建筑垃圾消纳场所未达到要求的，城市管理行政主管部门应当责令改正，并处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_c30e87c6a164_28 := inBand 100000 500000
theorem rule_c30e87c6a164_28 (fen : Nat) :
    check_c30e87c6a164_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c30e87c6a164_28 99999, check_c30e87c6a164_28 100000, check_c30e87c6a164_28 500000, check_c30e87c6a164_28 500001) =
    (false, true, true, false) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第三十条　从事建筑垃圾运输的企业应当符合下列要求：
（一）取得《建筑垃圾运输经营许可证》；
（二）在承运建筑垃圾前，办理建筑垃圾单车运输证；
（三）签订交通安全营运污染防治责任状，缴纳安全生产风险抵押金。
违反前款第一项规定的，城市管理行政主管部门应当责令改正，并处以五千元以上三万元以下的罚款；违反前款第二项规定的，城市管理行政主管部门应当责令改正，并处以每车次一千元的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_c30e87c6a164_30 := inBand 500000 3000000
theorem rule_c30e87c6a164_30 (fen : Nat) :
    check_c30e87c6a164_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c30e87c6a164_30 499999, check_c30e87c6a164_30 500000, check_c30e87c6a164_30 3000000, check_c30e87c6a164_30 3000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第三十一条　有下列情形之一、可能对城市管理造成影响的，经城市管理行政主管部门告知后应当暂停运输建筑垃圾：
（一）雨雪天气；
（二）出入口道路硬化未达到标准的；
（三）中考、高考、重大节日和重要活动保障期间；
（四）出现重大安全事故、或者重大污染事故；
（五）其他不适合运输的情形。
任一情形 · 「有下列情形之一、可能对城市管理造成影响的，经城市管理行政主管部门告知后应当暂停运输建筑垃圾：」
-/
def check_c30e87c6a164_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c30e87c6a164_31 (x1 x2 x3 x4 x5 : Bool) :
    check_c30e87c6a164_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c30e87c6a164_31, and_assoc]
example : (check_c30e87c6a164_31 false false false false false, check_c30e87c6a164_31 false false false false true, check_c30e87c6a164_31 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第三十二条　承运建筑垃圾的车辆，应当符合下列要求：
（一）安装行驶及装卸记录仪或者定位终端设备并保持正常使用；
（二）装载的建筑垃圾不得超过车厢挡板高度，运输途中的建筑垃圾不得沿途泄漏、散落或者飞扬；
（三）在驾驶室顶部、车身或者车厢后部、侧面等部位喷涂、悬挂放大号牌，喷印车辆编号及所属承运企业名称；
（四）遵守道路交通安全规定。
违反前款第一项规定的，城市管理行政主管部门应当责令改正，并处以每车次一百元以上二百元以下的罚款；违反第三、第四项规定的，公安机关应当依法查处。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_c30e87c6a164_32 := inBand 10000 20000
theorem rule_c30e87c6a164_32 (fen : Nat) :
    check_c30e87c6a164_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c30e87c6a164_32 9999, check_c30e87c6a164_32 10000, check_c30e87c6a164_32 20000, check_c30e87c6a164_32 20001) =
    (false, true, true, false) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第四十条　不得在城市道路和公共场地新设报刊亭等亭棚。
报刊亭等亭棚应当符合下列要求：
（一）按照批准的内容设置，不得擅自改变用途、亭外经营；
（二）招牌、标志、照明灯光及遮阳篷等附属设施，符合有关规定和技术规范；
（三）保持亭体内外立面清洁，出现污损、毁坏等情况，业主单位应当及时清洗、修复。
违反本条第二款规定的，城市管理行政主管部门应当责令改正，并处以一百元以上五百元以下的罚款；逾期不改正的，提请审批部门吊销亭棚设置许可证。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_c30e87c6a164_40 := inBand 10000 50000
theorem rule_c30e87c6a164_40 (fen : Nat) :
    check_c30e87c6a164_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c30e87c6a164_40 9999, check_c30e87c6a164_40 10000, check_c30e87c6a164_40 50000, check_c30e87c6a164_40 50001) =
    (false, true, true, false) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第四十五条　城市管理行政主管部门查处违法行为时，遵守下列规定：
（一）对违法案件作出重大行政处罚决定前，可以征求有关行政主管部门意见，有关行政主管部门应当在三个工作日内反馈意见；
（二）作出行政处罚决定前，对行为人可以补办有关手续的，应当征求有关行政主管部门的意见，有关行政主管部门应当在十个工作日内提出意见，逾期未提出意见的，视为同意行为人补办有关手续；
（三）需要进行技术鉴定的，应当提请有关行政主管部门或者专业鉴定机构进行鉴定，有关行政主管部门或者专业鉴定机构应当在七个工作日内或者法定的时限内进行技术鉴定，并书面告知；
（四）需要向有关部门和单位查询、复印相关资料的，有关部门和单位应当提供。
工作日数余量 · 「三个工作日内」
-/
def check_c30e87c6a164_45 := remaining .workday 3
theorem rule_c30e87c6a164_45 (used : Nat) :
    (∃ r : Int, check_c30e87c6a164_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c30e87c6a164_45 .workday 2, check_c30e87c6a164_45 .workday 3, check_c30e87c6a164_45 .workday 4, check_c30e87c6a164_45 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第五十七条　有关部门及其工作人员违反本条例规定有下列情形之一的，由市、县（市）区人民政府责令改正，并视情节轻重，追究负有责任的领导人员和直接责任人员的责任：
（一）未依据城市管理工作的目标制定相应规范的；
（二）不履行或者不正确履行法律、法规和本条例规定的职责的；
（三）继续行使已经交由城市管理行政主管部门集中行使的行政处罚权的；
（四）应当移送有权处理部门或者执法机关处理的案件而不及时移送的；
（五）拒绝提供或者不按规定提供解释或者专业意见的；
（六）法律、法规规定的其他行为。
任一情形 · 「有关部门及其工作人员违反本条例规定有下列情形之一的，由市、县（市）区人民政府责令改正，并视情节轻重，追究负有责任的领导人员和直接责任人员的责任：」
-/
def check_c30e87c6a164_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c30e87c6a164_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c30e87c6a164_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c30e87c6a164_57, and_assoc]
example : (check_c30e87c6a164_57 false false false false false false, check_c30e87c6a164_57 false false false false false true, check_c30e87c6a164_57 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第五十八条　本条例自2015年1月1日起施行。
施行日 · 「本条例自2015年1月1日起施行。」
-/
def check_c30e87c6a164_58 := reached 20150101
theorem rule_c30e87c6a164_58 (d : Nat) (h : check_c30e87c6a164_58 d) (later : Nat) (le : d ≤ later) :
    check_c30e87c6a164_58 later := reached_later h le
example : ¬ check_c30e87c6a164_58 20141231 ∧ check_c30e87c6a164_58 20150101 := by
  unfold check_c30e87c6a164_58 reached
  decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第二十五条　城市绿化工程和建设工程项目配套绿化工程完成后，建设单位应当依法组织竣工验收，并在验收合格之日起十五个工作日内，将绿化工程的竣工验收资料报送绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_b01603cd0151_25 := remaining .workday 15
theorem rule_b01603cd0151_25 (used : Nat) :
    (∃ r : Int, check_b01603cd0151_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b01603cd0151_25 .workday 14, check_b01603cd0151_25 .workday 15, check_b01603cd0151_25 .workday 16, check_b01603cd0151_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第三十五条　禁止下列损坏城市绿化及其设施的行为：
（一）损坏花坛、绿篱、栏杆、草坪的；
（二）钉栓刻划树木、攀折花木的；
（三）围圈树木、就树建房或者晾晒衣物、悬挂标牌的；
（四）污损建筑小品、雕塑及其他绿化设施的；
（五）在花坛和草坪上燃放烟花爆竹、堆放物料或者倾倒垃圾、化学物品以及液化气残渣的；
（六）在绿地内设摊经营或者停放车辆的；
（七）在绿地内种植蔬菜或者其他农作物的；
（八）其他损害绿化及设施行为的。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_b01603cd0151_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b01603cd0151_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b01603cd0151_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b01603cd0151_35, and_assoc]
example : (check_b01603cd0151_35 false false false false false false false false, check_b01603cd0151_35 false false false false false false false true, check_b01603cd0151_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第二十三条　禁止下列危害城市轨道交通设施、设备安全的行为：
（一）损坏隧道、轨道、路基、高架桥梁、车站、通风亭、冷却塔、变电站、管线、排水沟、护坡、护栏护网；
（二）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（三）损坏、移动、遮盖安全标志、监测设施以及安全防护设备；
（四）损坏消防、车辆、机电、电缆、自动售检票、供电等设施设备，干扰通信信号、视频监控设备等系统；
（五）其他危害设施设备安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施、设备安全的行为：」
-/
def check_e1d4b77b5a38_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e1d4b77b5a38_23 (x1 x2 x3 x4 x5 : Bool) :
    check_e1d4b77b5a38_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e1d4b77b5a38_23, and_assoc]
example : (check_e1d4b77b5a38_23 false false false false false, check_e1d4b77b5a38_23 false false false false true, check_e1d4b77b5a38_23 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第二十四条　禁止下列危害城市轨道交通运营安全的行为：
（一）拦截列车；
（二）攀爬或者强行上下车；
（三）擅自操作有警示标志的按钮和开关装置，在非紧急状态下动用紧急或者安全装置；
（四）擅自进入驾驶室、车控室，阻碍列车门、站台门开启或者关闭；
（五）擅自进入隧道、轨道、通风亭（井）或者其他禁入区域；
（六）攀爬、翻越或者推挤围墙、栏杆、护网、闸机、安全门、屏蔽门等；
（七）在轨道上放置、丢弃障碍物，向列车、工程车、通风亭（井）、接触网等设施投掷物品；
（八）在城市轨道交通车站出入口违反规定停放车辆、堆放物品、乱设摊点等；
（九）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（十）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十一）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（十二）其他危害运营安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通运营安全的行为：」
-/
def check_e1d4b77b5a38_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_e1d4b77b5a38_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_e1d4b77b5a38_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_e1d4b77b5a38_24, and_assoc]
example : (check_e1d4b77b5a38_24 false false false false false false false false false false false false, check_e1d4b77b5a38_24 false false false false false false false false false false false true, check_e1d4b77b5a38_24 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第三十二条　由于故障或者突发事件等原因未完成运输服务的，城市轨道交通建设运营单位应当在七日内全额退还票款。
日数余量 · 「七日内」
-/
def check_e1d4b77b5a38_32 := remaining .day 7
theorem rule_e1d4b77b5a38_32 (used : Nat) :
    (∃ r : Int, check_e1d4b77b5a38_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e1d4b77b5a38_32 .day 6, check_e1d4b77b5a38_32 .day 7, check_e1d4b77b5a38_32 .day 8, check_e1d4b77b5a38_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第五十七条　违反本条例第二十三条第一项至第四项规定，危害城市轨道交通设施、设备安全的；违反本条例第二十四条第一项至第十一项规定，危害城市轨道交通运营安全的，城市轨道交通建设运营单位有权予以制止，并由市交通运输行政主管部门责令改正，可以对个人处以五百元以上五千元以下的罚款，对单位处以一万元以上三万元以下的罚款；造成人身损害和财产损失的，依法承担民事责任；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e1d4b77b5a38_57 := inBand 50000 500000
theorem rule_e1d4b77b5a38_57 (fen : Nat) :
    check_e1d4b77b5a38_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e1d4b77b5a38_57 49999, check_e1d4b77b5a38_57 50000, check_e1d4b77b5a38_57 500000, check_e1d4b77b5a38_57 500001) =
    (false, true, true, false) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第六十条　作业单位有下列行为之一的，城市轨道交通建设经营单位有权予以制止，并由城市管理部门责令改正，可以处以一万元以上三万元以下的罚款：
（一）违反本条例第三十七条第三款规定，损毁或者擅自设置、移动城市轨道交通安全保护区提示或者警示标志的；
（二）违反本条例第四十二条规定，未制定城市轨道交通安全防护方案的，或者未按照城市轨道交通建设运营单位同意的轨道交通安全防护方案作业的，或者未按照规定对作业影响区域进行动态安全监测的。
任一情形 · 「作业单位有下列行为之一的，城市轨道交通建设经营单位有权予以制止，并由城市管理部门责令改正，可以处以一万元以上三万元以下的罚款：」
-/
def check_e1d4b77b5a38_60 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e1d4b77b5a38_60 (x1 x2 : Bool) :
    check_e1d4b77b5a38_60 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e1d4b77b5a38_60]
example : (check_e1d4b77b5a38_60 false false, check_e1d4b77b5a38_60 false true, check_e1d4b77b5a38_60 true false) =
    (false, true, true) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第四十一条　违反本条例第三十四条规定，在供热设施保护范围内进行建筑、堆料、开挖、取土、爆破等危及供热设施安全活动的，由城乡建设行政主管部门责令改正，逾期未改正的，对单位处以五千元以上二万元以下的罚款，对个人处以一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ee7cbd50941c_41 := inBand 500000 2000000
theorem rule_ee7cbd50941c_41 (fen : Nat) :
    check_ee7cbd50941c_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ee7cbd50941c_41 499999, check_ee7cbd50941c_41 500000, check_ee7cbd50941c_41 2000000, check_ee7cbd50941c_41 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第四十二条　违反本条例第三十五条规定，损坏或者擅自改拆、移动供热管网、井盖、阀门、仪表等供热设施的，由城乡建设行政主管部门责令改正，对单位处以五千元以上二万元以下的罚款，对个人处以一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ee7cbd50941c_42 := inBand 500000 2000000
theorem rule_ee7cbd50941c_42 (fen : Nat) :
    check_ee7cbd50941c_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ee7cbd50941c_42 499999, check_ee7cbd50941c_42 500000, check_ee7cbd50941c_42 2000000, check_ee7cbd50941c_42 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第四十三条　违反本条例第三十六条规定，用户有下列行为影响供热设施正常运行的，由城乡建设行政主管部门责令改正；对单位处以五千元以上二万元以下的罚款，对个人处以一千元以上五千元以下的罚款：
（一）擅自连接或者隔断供热设施；
（二）擅自与其他热源管道并网、安装管道泵，增加、减少供热管线或者用热设施，扩大用热面积；
（三）擅自改变热用途或者向第三方转供热；
（四）在供热设施上安装其他装置，盗用蒸汽或者热水；
（五）损害用热计量器具；
（六）擅自安装、改装、拆卸共用供热设施。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ee7cbd50941c_43 := inBand 500000 2000000
theorem rule_ee7cbd50941c_43 (fen : Nat) :
    check_ee7cbd50941c_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ee7cbd50941c_43 499999, check_ee7cbd50941c_43 500000, check_ee7cbd50941c_43 2000000, check_ee7cbd50941c_43 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第四十三条　本条例自2001年5月1日起施行。
施行日 · 「本条例自2001年5月1日起施行。」
-/
def check_3f953737490f_43 := reached 20010501
theorem rule_3f953737490f_43 (d : Nat) (h : check_3f953737490f_43 d) (later : Nat) (le : d ≤ later) :
    check_3f953737490f_43 later := reached_later h le
example : ¬ check_3f953737490f_43 20010430 ∧ check_3f953737490f_43 20010501 := by
  unfold check_3f953737490f_43 reached
  decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文
第二十九条　违反本条例第十二条第二款规定，在禁燃区内的企业事业单位和其他生产经营者，未在规定的期限内停止使用高污染燃料的，由市、县（市）区人民政府生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处以二万元以上二十万元以下罚款。
违反本条例第十二条第三款规定，进口、销售、燃用不符合质量标准的煤炭的，按照《中华人民共和国生态环境法典》等有关法律、法规的规定予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_efcd18cdaea5_29 := inBand 2000000 20000000
theorem rule_efcd18cdaea5_29 (fen : Nat) :
    check_efcd18cdaea5_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_efcd18cdaea5_29 1999999, check_efcd18cdaea5_29 2000000, check_efcd18cdaea5_29 20000000, check_efcd18cdaea5_29 20000001) =
    (false, true, true, false) := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文
第三十条　违反本条例第十七条第一款规定，在人口集中地区和其他依法需要特殊保护的区域内，从事橡胶制品生产、经营性喷漆、制骨粉、屠宰、畜禽养殖、生物发酵等产生恶臭、有毒有害气体和粉尘的生产经营活动，以及焚烧油毡、沥青、橡胶、塑料、皮革、垃圾或者其他产生有毒有害烟尘和恶臭气体物质的，由市、县（市）区人民政府确定的监督管理部门责令改正，对单位处以一万元以上十万元以下罚款，对个人处以五百元以上二千元以下罚款。
违反本条例第十七条第二款规定，在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染物质的，由市、县（市）区人民政府生态环境主管部门或者其他依法行使监督管理权的部门责令改正，可以处以五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_efcd18cdaea5_30 := inBand 1000000 10000000
theorem rule_efcd18cdaea5_30 (fen : Nat) :
    check_efcd18cdaea5_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_efcd18cdaea5_30 999999, check_efcd18cdaea5_30 1000000, check_efcd18cdaea5_30 10000000, check_efcd18cdaea5_30 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文
第三十一条　生态环境主管部门对在用机动车污染物排放状况抽测时，发现机动车向大气排放污染物超过规定排放标准的，责令车主限期治理；逾期未治理的，处以超标车辆每台一百元以上五百元以下罚款；拒不治理或者治理后仍不能达标排放的，由公安机关交通管理部门按照国家有关规定责令停止行驶。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_efcd18cdaea5_31 := inBand 10000 50000
theorem rule_efcd18cdaea5_31 (fen : Nat) :
    check_efcd18cdaea5_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_efcd18cdaea5_31 9999, check_efcd18cdaea5_31 10000, check_efcd18cdaea5_31 50000, check_efcd18cdaea5_31 50001) =
    (false, true, true, false) := by decide

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_de787ca0874e_45 := reached 20240101
theorem rule_de787ca0874e_45 (d : Nat) (h : check_de787ca0874e_45 d) (later : Nat) (le : d ≤ later) :
    check_de787ca0874e_45 later := reached_later h le
example : ¬ check_de787ca0874e_45 20231231 ∧ check_de787ca0874e_45 20240101 := by
  unfold check_de787ca0874e_45 reached
  decide

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文
第十三条　工会劳动法律监督员应当符合下列条件：
（一）熟悉劳动法律、法规和规章；
（二）具有履行职责所需的政策水平和工作能力；
（三）遵纪守法、公道正派，热心维护职工合法权益；
（四）经过培训、考核合格，取得工会劳动法律监督员证书。
全部条件 · 「工会劳动法律监督员应当符合下列条件：」
-/
def check_d12ec12d1618_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_d12ec12d1618_13 (x1 x2 x3 x4 : Bool) :
    check_d12ec12d1618_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_d12ec12d1618_13, and_assoc]
example : (check_d12ec12d1618_13 true true true true, check_d12ec12d1618_13 true true true false, check_d12ec12d1618_13 false true true true) =
    (true, false, false) := by decide

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文
第二十二条　本条例自2011年3月1日起施行。
施行日 · 「本条例自2011年3月1日起施行。」
-/
def check_d12ec12d1618_22 := reached 20110301
theorem rule_d12ec12d1618_22 (d : Nat) (h : check_d12ec12d1618_22 d) (later : Nat) (le : d ≤ later) :
    check_d12ec12d1618_22 later := reached_later h le
example : ¬ check_d12ec12d1618_22 20110228 ∧ check_d12ec12d1618_22 20110301 := by
  unfold check_d12ec12d1618_22 reached
  decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第三十条　禁止下列影响环境卫生的行为：
（一）在公共场所随地吐痰、便溺，乱扔皮壳、纸屑、烟蒂、饮料罐、包装物、口香糖等废弃物；
（二）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧树枝落叶、冥纸等；
（三）违反规定倾倒粪便、污水；
（四）在城市道路范围内或者公共场所从事机动车辆清洗、维修经营活动；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_de04d8fbddfd_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de04d8fbddfd_30 (x1 x2 x3 x4 x5 : Bool) :
    check_de04d8fbddfd_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de04d8fbddfd_30, and_assoc]
example : (check_de04d8fbddfd_30 false false false false false, check_de04d8fbddfd_30 false false false false true, check_de04d8fbddfd_30 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第五十一条　有下列行为之一的，由城市管理部门责令其停止违法行为，限期改正、拆除或者采取其他补救措施。拒不改正的，按照下列规定处以罚款：
（一）违反本条例第十一条、第十三条规定，责任区的责任人未履行责任的，处以二百元以上一千元以下的罚款；
（二）违反本条例第十六条第二款规定，在临街建筑物的阳台、窗外、屋顶和外走廊违法搭建、堆放、吊挂有碍市容的物品或者封闭阳台、安装晾衣架不符合城市容貌标准的，处以二十元以上五十元以下的罚款；违反第三款规定，在建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等不符合城市容貌标准的，处以五十元以上二百元以下的罚款；
（三）违反本条例第十九条规定，在城市道路上空以及楼宇之间设置的架空管线不符合规定的，处以五百元以上一千元以下的罚款；
（四）违反本条例第二十五条规定，在城市道路范围内和公共场地借助护栏、电线杆、树木、绿篱等吊挂、晾晒物品的，处以五十元以上二百元以下的罚款；
（五）违反本条例第三十三条规定，破挖城市道路、清掏窨井、整修树木或者其他作业留下的渣土、淤泥、枝叶未及时清除的，处以二百元以上一千元以下的罚款；
（六）违反本条例第三十七条第三款规定，未按照规定缴纳城市生活垃圾处理费的，对单位处以应交城市生活垃圾处理费三倍以下且不超过三万元的罚款，对个人处以应交城市生活垃圾处理费三倍以下且不超过一千元的罚款。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_de04d8fbddfd_51 := inBand 2000 5000
theorem rule_de04d8fbddfd_51 (fen : Nat) :
    check_de04d8fbddfd_51 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_de04d8fbddfd_51 1999, check_de04d8fbddfd_51 2000, check_de04d8fbddfd_51 5000, check_de04d8fbddfd_51 5001) =
    (false, true, true, false) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第五十二条　有下列行为之一的，由城市管理部门责令其停止违法行为，限期改正、拆除或者采取其他补救措施，可以按照下列规定处以罚款：
（一）违反本条例第二十条规定，未经批准在城市道路范围内和公共场地堆放物料的，处以一百元以上五百元以下的罚款；未经批准搭建建筑物、构筑物或者其他设施的，处以五百元以上二千五百元以下的罚款；
（二）违反本条例第二十一条第一款规定，擅自占用城市道路、桥梁、地下通道及其他公共场所设摊经营、兜售物品的，处以一百元以上五百元以下的罚款；违反第二款规定，进入特定路段摆设摊点的经营者，未在规定的地点、时间范围内经营或者未按照要求配备经营设施和卫生设施并保持周围环境卫生整洁的，处以五十元以上二百元以下的罚款；
（三）违反本条例第二十二条规定，沿街和广场周边的经营者超出门窗、外墙进行店外经营、作业、堆放货物或者展示商品的，处以一百元以上五百元以下的罚款；
（四）违反本条例第二十三条规定，施工现场和待建工地不符合要求的，处以五百元以上一千元以下的罚款；
（五）违反本条例第二十四条第二款规定，未在指定的地点范围内开展活动并保持活动场地整洁的，处以一百元以上五百元以下的罚款；
（六）违反本条例第三十条第（一）项、第（二）项规定，在公共场所随地便溺、吐痰、乱扔皮壳、纸屑和烟蒂的，处以二十元的罚款；在禁止焚烧的区域和时段露天焚烧树枝落叶、冥纸等，产生烟尘污染物质的，处以五百元以上二千元以下的罚款；违反第（四）项规定，占用城市道路或者公共场所从事机动车辆清洗、维修经营活动，影响环境卫生的，处以二百元以上一千元以下的罚款；
（七）违反本条例第三十一条第一款规定，饲养家畜家禽影响环境卫生的，责令限期处理或者予以没收，处以五十元以上二百元以下的罚款；违反第二款规定，饲养人未即时清除在公共场地遗留的宠物粪便，影响环境卫生的，处以五十元以上二百元以下的罚款；
（八）违反本条例第三十四条规定，从事饮食、车辆清洗、维修以及再生资源回收和废弃物接纳作业的单位和个人，未采取有效措施造成污水、油污外泄或者废弃物向外洒落的，处以二百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_de04d8fbddfd_52 := inBand 50000 100000
theorem rule_de04d8fbddfd_52 (fen : Nat) :
    check_de04d8fbddfd_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_de04d8fbddfd_52 49999, check_de04d8fbddfd_52 50000, check_de04d8fbddfd_52 100000, check_de04d8fbddfd_52 100001) =
    (false, true, true, false) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第五十三条　有下列行为之一的，由城市管理部门责令其停止违法行为，限期改正、拆除或者采取其他补救措施，并按照下列规定处以罚款：
（一）违反本条例第二十六条第二款规定，不按照要求设置户外广告的，处以二百元以上一千元以下的罚款；
（二）违反第三十条第（三）项规定，违反规定倾倒粪便、污水，按照有关法律、法规的规定予以处罚；
（三）违反本条例第三十六条规定，运输垃圾、砂石、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；
（四）违反本条例第三十八条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，按照《中华人民共和国生态环境法典》等有关法律、法规的规定予以处罚；
（五）违反本条例第三十九条规定，未按照规定收集、存放厨余垃圾并交城市生活垃圾收集、运输企业运至规定的城市生活垃圾处理场所的，按照《中华人民共和国生态环境法典》等有关法律、法规的规定予以处罚；
（六）违反本条例第四十一条第一款规定，擅自处置或者超出核准范围处置建筑垃圾的，处以五千元以上三万元以下的罚款；违反第二款规定，建设单位或者施工单位将建筑垃圾交给未经核准从事建筑垃圾运输的单位运输的，处以一万元以上五万元以下的罚款；违反第三款规定，未按照规定的路线、时间、地点运输和倾倒建筑垃圾的，按照《中华人民共和国生态环境法典》等有关法律、法规的规定予以处罚；
（七）违反本条例第四十二条规定，将建筑垃圾混入生活垃圾的，对单位处以五百元以上二千元以下的罚款；对个人处以五十元以上二百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_de04d8fbddfd_53 := inBand 20000 100000
theorem rule_de04d8fbddfd_53 (fen : Nat) :
    check_de04d8fbddfd_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_de04d8fbddfd_53 19999, check_de04d8fbddfd_53 20000, check_de04d8fbddfd_53 100000, check_de04d8fbddfd_53 100001) =
    (false, true, true, false) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第五十五条　违反本条例第二十七条第一款、第二款规定，在城市建筑物、构筑物、其他设施以及树木上涂写、刻画或者乱悬挂、乱张贴的，城市管理部门应当责令其清除，并可以处以一百元以上五百元以下的罚款；对乱涂写、乱刻画、乱张贴的，建筑物、构筑物及其他设施的所有权人或者管理者、使用人应当协助城市管理部门追查违法行为人，及时清除乱涂写、刻画、张贴造成的污损。
违反本条例第二十七条第四款规定，在主要道路两侧和重点地区散发印刷品广告的，由城市管理部门对单位处以二百元以上一千元以下的罚款，对个人处以五十元以上二百元以下的罚款，并没收散发的剩余印刷品。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_de04d8fbddfd_55 := inBand 10000 50000
theorem rule_de04d8fbddfd_55 (fen : Nat) :
    check_de04d8fbddfd_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_de04d8fbddfd_55 9999, check_de04d8fbddfd_55 10000, check_de04d8fbddfd_55 50000, check_de04d8fbddfd_55 50001) =
    (false, true, true, false) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第六十条　市、县（市）区城市管理部门应当建立市容和环境卫生行政执法监督举报制度，公布举报电话。
任何单位和个人发现破坏市容和环境卫生、损坏环境卫生设施或者市容和环境卫生行政执法人员违法执法的行为，可以向城市管理部门举报。城市管理部门接到举报事项应及时进行调查，并于五个工作日内将处理情况告知举报人。
工作日数余量 · 「五个工作日内」
-/
def check_de04d8fbddfd_60 := remaining .workday 5
theorem rule_de04d8fbddfd_60 (used : Nat) :
    (∃ r : Int, check_de04d8fbddfd_60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_de04d8fbddfd_60 .workday 4, check_de04d8fbddfd_60 .workday 5, check_de04d8fbddfd_60 .workday 6, check_de04d8fbddfd_60 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文
第二十九条　在城市道路和桥涵范围内禁止下列行为：
（一）擅自占用、挖掘城市道路、桥涵；
（二）擅自设立市场、堆放物料或修建建（构）筑物；
（三）擅自设置广告或其他悬挂物；
（四）擅自在人行道上停放、行驶机动车辆；
（五）清洗机动车辆；
（六）在桥梁上架设不符合桥梁安全要求的各类设施；
（七）直接在道路、桥梁上焚烧物品或搅拌、存放砂浆或混凝土；
（八）泼洒腐蚀性液体；
（九）其他侵占、损坏道路、桥涵的行为。
禁止行为 · 「在城市道路和桥涵范围内禁止下列行为：」
-/
def check_bf2c6b460b4e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bf2c6b460b4e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bf2c6b460b4e_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bf2c6b460b4e_29, and_assoc]
example : (check_bf2c6b460b4e_29 false false false false false false false false false, check_bf2c6b460b4e_29 false false false false false false false false true, check_bf2c6b460b4e_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文
第三十七条　禁止下列损坏、影响城市排水设施的行为：
（一）盗窃、损坏排水井盖；
（二）掩盖、堵塞、擅自占压或改动排水设施；
（三）向排水设施投放火种，倾倒、扫入垃圾；
（四）擅自接通排水管网；
（五）在排水设施上堆放物料、挖坑取土或修建建（构）筑物；
（六）在排水管网内穿越其他管线；
（七）其他有损城市排水设施的行为。
禁止行为 · 「禁止下列损坏、影响城市排水设施的行为：」
-/
def check_bf2c6b460b4e_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_bf2c6b460b4e_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_bf2c6b460b4e_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_bf2c6b460b4e_37, and_assoc]
example : (check_bf2c6b460b4e_37 false false false false false false false, check_bf2c6b460b4e_37 false false false false false false true, check_bf2c6b460b4e_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文
第四十二条　禁止下列损害、侵占城市照明设施的行为：
（一）擅自拆除、迁移、改动城市照明设施；
（二）在城市照明设施范围内堆放物料、挖坑取土、修建建（构）筑物及从事有碍城市照明设施正常维护和安全运行的；
（三）擅自在城市照明设施上设置线(缆)、广告或其他设施；
（四）接用市政公共照明电源；
（五）盗窃城市照明设施；
（六）其他损害、侵占城市照明设施的行为。
禁止行为 · 「禁止下列损害、侵占城市照明设施的行为：」
-/
def check_bf2c6b460b4e_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bf2c6b460b4e_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bf2c6b460b4e_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bf2c6b460b4e_42, and_assoc]
example : (check_bf2c6b460b4e_42 false false false false false false, check_bf2c6b460b4e_42 false false false false false true, check_bf2c6b460b4e_42 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文
第十二条　公务员有下列情形之一的，不得进行跨部门转任：
（一）涉嫌违法违纪正在接受审查尚未作出结论的；
（二）上一年度考核为不称职的。
任一情形 · 「公务员有下列情形之一的，不得进行跨部门转任：」
-/
def check_0f53aeecd945_12 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0f53aeecd945_12 (x1 x2 : Bool) :
    check_0f53aeecd945_12 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0f53aeecd945_12]
example : (check_0f53aeecd945_12 false false, check_0f53aeecd945_12 false true, check_0f53aeecd945_12 true false) =
    (false, true, true) := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文
第二十五条　本办法自2010年1月1日起施行。
施行日 · 「本办法自2010年1月1日起施行。」
-/
def check_0f53aeecd945_25 := reached 20100101
theorem rule_0f53aeecd945_25 (d : Nat) (h : check_0f53aeecd945_25 d) (later : Nat) (le : d ≤ later) :
    check_0f53aeecd945_25 later := reached_later h le
example : ¬ check_0f53aeecd945_25 20091231 ∧ check_0f53aeecd945_25 20100101 := by
  unfold check_0f53aeecd945_25 reached
  decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十四条　违反本条例第十五条规定第一项、第四项规定，装修垃圾管理责任人未设置装修垃圾堆放场所，或者未委托符合规定的运输单位清运装修垃圾的，由城市管理主管部门责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_5a8f058c4f93_34 := inBand 20000 100000
theorem rule_5a8f058c4f93_34 (fen : Nat) :
    check_5a8f058c4f93_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5a8f058c4f93_34 19999, check_5a8f058c4f93_34 20000, check_5a8f058c4f93_34 100000, check_5a8f058c4f93_34 100001) =
    (false, true, true, false) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十五条　违反本条例第十七条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾的，由城市管理主管部门依法予以处罚。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的建筑垃圾的，由城市管理主管部门责令改正，处以一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_5a8f058c4f93_35 := inBand 10000 100000
theorem rule_5a8f058c4f93_35 (fen : Nat) :
    check_5a8f058c4f93_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_5a8f058c4f93_35 9999, check_5a8f058c4f93_35 10000, check_5a8f058c4f93_35 100000, check_5a8f058c4f93_35 100001) =
    (false, true, true, false) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十六条　违反本条例第十九条第三款、第二十条第四项规定，建筑垃圾运输单位有下列情形之一的，由城市管理主管部门责令改正，并予以处罚：
（一）使用不符合要求的车辆运输建筑垃圾的，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
（二）故意关闭、损坏、干扰车辆行驶及装载记录、卫星定位装置的，处以五百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5a8f058c4f93_36 := inBand 200000 2000000
theorem rule_5a8f058c4f93_36 (fen : Nat) :
    check_5a8f058c4f93_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5a8f058c4f93_36 199999, check_5a8f058c4f93_36 200000, check_5a8f058c4f93_36 2000000, check_5a8f058c4f93_36 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十七条　违反本条例第二十六条规定，建筑垃圾利用、处置场所经营管理单位擅自关闭或者拒绝接收、处置建筑垃圾的，由城市管理主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_5a8f058c4f93_37 := inBand 10000000 100000000
theorem rule_5a8f058c4f93_37 (fen : Nat) :
    check_5a8f058c4f93_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_5a8f058c4f93_37 9999999, check_5a8f058c4f93_37 10000000, check_5a8f058c4f93_37 100000000, check_5a8f058c4f93_37 100000001) =
    (false, true, true, false) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十八条　违反本条例第三十一条第二款规定，建筑垃圾产生、收集、贮存、运输、利用、处置单位未通过电子联单如实记录建筑垃圾的种类、数量、流向、贮存、利用、处置等信息的，由城市管理主管部门责令限期改正；逾期不改正的，处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5a8f058c4f93_38 := inBand 200000 2000000
theorem rule_5a8f058c4f93_38 (fen : Nat) :
    check_5a8f058c4f93_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5a8f058c4f93_38 199999, check_5a8f058c4f93_38 200000, check_5a8f058c4f93_38 2000000, check_5a8f058c4f93_38 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十九条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_5a8f058c4f93_39 := reached 20260601
theorem rule_5a8f058c4f93_39 (d : Nat) (h : check_5a8f058c4f93_39 d) (later : Nat) (le : d ≤ later) :
    check_5a8f058c4f93_39 later := reached_later h le
example : ¬ check_5a8f058c4f93_39 20260531 ∧ check_5a8f058c4f93_39 20260601 := by
  unfold check_5a8f058c4f93_39 reached
  decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文
第二十一条　志愿服务组织与志愿者之间、志愿服务组织与志愿服务对象之间，应当就志愿服务的主要内容协商一致。有下列情形之一的，应当签订书面协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续7天以上专职服务的；
（三）为大型社会活动提供志愿服务的；
（四）组织志愿者在本市行政区域以外开展志愿服务活动的；
（五）任何一方要求签订书面协议的。
任一情形 · 「有下列情形之一的，应当签订书面协议：」
-/
def check_badc40058ed6_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_badc40058ed6_21 (x1 x2 x3 x4 x5 : Bool) :
    check_badc40058ed6_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_badc40058ed6_21, and_assoc]
example : (check_badc40058ed6_21 false false false false false, check_badc40058ed6_21 false false false false true, check_badc40058ed6_21 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文
第二十五条　志愿者在志愿服务过程中，有下列情形之一的，志愿服务基金会应当给予资助：
（一）因不可抗力等不能归责于第三方的原因遭受人身损害的、重大财产损失的；
（二）因他人侵权遭受人身损害而侵权人无法查明、逃逸或者无赔偿能力的。
任一情形 · 「志愿者在志愿服务过程中，有下列情形之一的，志愿服务基金会应当给予资助：」
-/
def check_badc40058ed6_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_badc40058ed6_25 (x1 x2 : Bool) :
    check_badc40058ed6_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_badc40058ed6_25]
example : (check_badc40058ed6_25 false false, check_badc40058ed6_25 false true, check_badc40058ed6_25 true false) =
    (false, true, true) := by decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文
第三十四条　本条例自2013年3月1日起施行。
施行日 · 「本条例自2013年3月1日起施行。」
-/
def check_badc40058ed6_34 := reached 20130301
theorem rule_badc40058ed6_34 (d : Nat) (h : check_badc40058ed6_34 d) (later : Nat) (le : d ≤ later) :
    check_badc40058ed6_34 later := reached_later h le
example : ¬ check_badc40058ed6_34 20130228 ∧ check_badc40058ed6_34 20130301 := by
  unfold check_badc40058ed6_34 reached
  decide

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文
第二十四条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_efe234ed0d7d_24 := reached 20260201
theorem rule_efe234ed0d7d_24 (d : Nat) (h : check_efe234ed0d7d_24 d) (later : Nat) (le : d ≤ later) :
    check_efe234ed0d7d_24 later := reached_later h le
example : ¬ check_efe234ed0d7d_24 20260131 ∧ check_efe234ed0d7d_24 20260201 := by
  unfold check_efe234ed0d7d_24 reached
  decide

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文
第三十六条　本条例自2002年7月1日起施行。
施行日 · 「本条例自2002年7月1日起施行。」
-/
def check_2947e2d52673_36 := reached 20020701
theorem rule_2947e2d52673_36 (d : Nat) (h : check_2947e2d52673_36 d) (later : Nat) (le : d ≤ later) :
    check_2947e2d52673_36 later := reached_later h le
example : ¬ check_2947e2d52673_36 20020630 ∧ check_2947e2d52673_36 20020701 := by
  unfold check_2947e2d52673_36 reached
  decide

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文
第三十三条　违反本条例第十一条第一项规定，在设有禁烟标识的场所吸烟的，由卫生健康部门责令改正，拒不改正的，处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_78a127bf9176_33 := inBand 5000 20000
theorem rule_78a127bf9176_33 (fen : Nat) :
    check_78a127bf9176_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_78a127bf9176_33 4999, check_78a127bf9176_33 5000, check_78a127bf9176_33 20000, check_78a127bf9176_33 20001) =
    (false, true, true, false) := by decide

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文
第十四条　有关部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政主管部门意见，文物行政主管部门应当在五个工作日内予以答复：
（一）组织编制城乡规划、土地利用总体规划或者土地供应前；
（二）确定成片区域改建范围前；
（三）确定房屋征收范围前；
（四）其他需要征询意见的情况。
工作日数余量 · 「五个工作日内」
-/
def check_c88ce677dfa7_14 := remaining .workday 5
theorem rule_c88ce677dfa7_14 (used : Nat) :
    (∃ r : Int, check_c88ce677dfa7_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c88ce677dfa7_14 .workday 4, check_c88ce677dfa7_14 .workday 5, check_c88ce677dfa7_14 .workday 6, check_c88ce677dfa7_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文
第十八条　不可移动文物保护管理责任人不得有下列行为：
（一）擅自改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等，确需进行装饰、装修的，应当依法履行审批程序；
（二）损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法履行审批程序；
（三）擅自改变国有文物保护单位的用途和管理体制，确需变更的，应当依法履行审批程序；
（四）以文物利用为名拆真建假、影响文物安全；
（五）法律、法规、规章规定的其他保护责任。
禁止行为 · 「不可移动文物保护管理责任人不得有下列行为：」
-/
def check_c88ce677dfa7_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c88ce677dfa7_18 (x1 x2 x3 x4 x5 : Bool) :
    check_c88ce677dfa7_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c88ce677dfa7_18, and_assoc]
example : (check_c88ce677dfa7_18 false false false false false, check_c88ce677dfa7_18 false false false false true, check_c88ce677dfa7_18 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文
第三十条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_58d4255729b2_30 := reached 20250201
theorem rule_58d4255729b2_30 (d : Nat) (h : check_58d4255729b2_30 d) (later : Nat) (le : d ≤ later) :
    check_58d4255729b2_30 later := reached_later h le
example : ¬ check_58d4255729b2_30 20250131 ∧ check_58d4255729b2_30 20250201 := by
  unfold check_58d4255729b2_30 reached
  decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文
第十六条　有下列情形之一的，应当及时撤除机动车路内停车泊位：
（一）道路交通状况发生变化，路内停车影响车辆和行人正常通行；
（二）周边机动车公共停车场的停车位数量已能满足该区域的停车需求，无需额外设置机动车路内停车泊位；
（三）机动车路内停车泊位使用率过低。
任一情形 · 「有下列情形之一的，应当及时撤除机动车路内停车泊位：」
-/
def check_f48c7f0b6012_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f48c7f0b6012_16 (x1 x2 x3 : Bool) :
    check_f48c7f0b6012_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f48c7f0b6012_16, and_assoc]
example : (check_f48c7f0b6012_16 false false false, check_f48c7f0b6012_16 false false true, check_f48c7f0b6012_16 true false false) =
    (false, true, true) := by decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文
第三十一条　违反本条例第二十八条第一款规定，通过设置地桩、地锁或者其他障碍物的方式，侵占机动车公共停车场或者路内停车泊位的，由城市管理主管部门或者公安机关交通管理部门责令限期改正；逾期未改正的，可以处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f48c7f0b6012_31 := inBand 20000 50000
theorem rule_f48c7f0b6012_31 (fen : Nat) :
    check_f48c7f0b6012_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f48c7f0b6012_31 19999, check_f48c7f0b6012_31 20000, check_f48c7f0b6012_31 50000, check_f48c7f0b6012_31 50001) =
    (false, true, true, false) := by decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文
第三十三条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_f48c7f0b6012_33 := reached 20250601
theorem rule_f48c7f0b6012_33 (d : Nat) (h : check_f48c7f0b6012_33 d) (later : Nat) (le : d ≤ later) :
    check_f48c7f0b6012_33 later := reached_later h le
example : ¬ check_f48c7f0b6012_33 20250531 ∧ check_f48c7f0b6012_33 20250601 := by
  unfold check_f48c7f0b6012_33 reached
  decide

/- 《合肥市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602
原文
第三十二条　本条例自1999年1月1日起施行。
施行日 · 「本条例自1999年1月1日起施行。」
-/
def check_673b14dd35ed_32 := reached 19990101
theorem rule_673b14dd35ed_32 (d : Nat) (h : check_673b14dd35ed_32 d) (later : Nat) (le : d ≤ later) :
    check_673b14dd35ed_32 later := reached_later h le
example : ¬ check_673b14dd35ed_32 19981231 ∧ check_673b14dd35ed_32 19990101 := by
  unfold check_673b14dd35ed_32 reached
  decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文
第二十七条　违反本条例第十二条第一项、第二项规定的，责令停止违法行为，限期拆除违法建设项目、清除障碍或者采取其他补救措施；逾期不拆除、不清障的，强行拆除、清障，所需费用由违法单位和个人承担，并处一万元以上五万元以下的罚款；有违法所得的，没收违法所得。
违反第十二条第三项规定的，责令停止违法行为，限期拆除违法建设项目、清除障碍或者采取其他补救措施；逾期不拆除、不清障的，强行拆除、清障，所需费用由违法单位和个人承担，可处以二万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5f508ca6ec35_27 := inBand 1000000 5000000
theorem rule_5f508ca6ec35_27 (fen : Nat) :
    check_5f508ca6ec35_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5f508ca6ec35_27 999999, check_5f508ca6ec35_27 1000000, check_5f508ca6ec35_27 5000000, check_5f508ca6ec35_27 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文
第三十三条　本条例自2002年4月1日起施行。
施行日 · 「本条例自2002年4月1日起施行。」
-/
def check_5f508ca6ec35_33 := reached 20020401
theorem rule_5f508ca6ec35_33 (d : Nat) (h : check_5f508ca6ec35_33 d) (later : Nat) (le : d ≤ later) :
    check_5f508ca6ec35_33 later := reached_later h le
example : ¬ check_5f508ca6ec35_33 20020331 ∧ check_5f508ca6ec35_33 20020401 := by
  unfold check_5f508ca6ec35_33 reached
  decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第二十九条　排水许可证有效期限为五年。期满需要继续排放污水的，排水户应当在有效期限届满三十日前，向城镇排水主管部门提出申请。城镇排水主管部门应当在有效期届满前作出是否准予延续的决定，准予延续的，有效期延续五年；排水户名称、法定代表人等其他事项变更的，排水户应当在工商登记变更后三十日内向城镇排水主管部门申请办理变更。
因建设施工需要向城镇排水设施排水的，排水许可证的有效期，由城镇排水主管部门根据排水状况确定，但不得超过施工期限。
在排水许可证的有效期限内，排水口数量和位置、排水量、污染物项目或者浓度等排水许可内容变更的，排水户应当重新申请领取排水许可证。
日数余量 · 「三十日内」
-/
def check_9dc5c5065217_29 := remaining .day 30
theorem rule_9dc5c5065217_29 (used : Nat) :
    (∃ r : Int, check_9dc5c5065217_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9dc5c5065217_29 .day 29, check_9dc5c5065217_29 .day 30, check_9dc5c5065217_29 .day 31, check_9dc5c5065217_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第三十三条　有下列情形之一的，由生态环境主管部门报请人民政府批准后责令立即关闭或者拆除：
（一）在饮用水水源一级、二级保护区内进行违法建设项目的；
（二）向饮用水水源一级、二级保护区内水体排放污染物的已建成的建设项目；
（三）在饮用水水源准保护区内对水体污染严重的建设项目；
（四）违反第八条第三款规定，逾期未完成治理任务的；
（五）违反国家规定的小电镀、小水泥、小炼焦、小化肥、小造纸、小煤窑等企业。
任一情形 · 「有下列情形之一的，由生态环境主管部门报请人民政府批准后责令立即关闭或者拆除：」
-/
def check_9dc5c5065217_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9dc5c5065217_33 (x1 x2 x3 x4 x5 : Bool) :
    check_9dc5c5065217_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9dc5c5065217_33, and_assoc]
example : (check_9dc5c5065217_33 false false false false false, check_9dc5c5065217_33 false false false false true, check_9dc5c5065217_33 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第三十四条　禁止下列危害排水设施安全的行为：
（一）损毁、盗窃城镇排水与污水处理设施；
（二）穿凿、堵塞城镇排水与污水处理设施；
（三）向城镇排水与污水处理设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（四）向城镇排水与污水处理设施倾倒垃圾、渣土、施工泥浆等废弃物；
（五）建设占压城镇排水与污水处理设施的建筑物、构筑物或者其他设施；
（六）其他危及城镇排水与污水处理设施安全的活动。
违反前款规定的，责令停止违法行为，限期恢复原状或者采取其他补救措施，并给予警告；逾期不采取补救措施或者造成严重后果的，对单位处以十万元以上三十万元以下的罚款，对个人处以二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_9dc5c5065217_34 := inBand 10000000 30000000
theorem rule_9dc5c5065217_34 (fen : Nat) :
    check_9dc5c5065217_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9dc5c5065217_34 9999999, check_9dc5c5065217_34 10000000, check_9dc5c5065217_34 30000000, check_9dc5c5065217_34 30000001) =
    (false, true, true, false) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第三十七条　市、县（市）区人民政府应当划定湖泊、河道、渠道、水库等水面及其沿岸的水环境保护范围，对禁止养殖、种植、开发建设作出规定。
禁养区域内现有的畜禽养殖场由县（市）区人民政府限期搬迁或者关闭。
对擅自围垦湖泊、河道、渠道、水库圈圩养殖的，由水行政、畜牧水产、生态环境等行政部门依照各自职责提出清退方案，报同级人民政府批准后实施。
有本条第三款规定的违法行为，由水行政部门责令其停止违法行为，恢复原状或者采取其他补救措施，并可处以一万元以上五万元以下的罚款；对拒不恢复原状或者不采取有效的补救措施的，水行政部门应当采取代为恢复原状或者实施相应的补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9dc5c5065217_37 := inBand 1000000 5000000
theorem rule_9dc5c5065217_37 (fen : Nat) :
    check_9dc5c5065217_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9dc5c5065217_37 999999, check_9dc5c5065217_37 1000000, check_9dc5c5065217_37 5000000, check_9dc5c5065217_37 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文
第四十二条　违反本办法有关规定，由水行政主管部门按照下列规定予以处罚或者处理：
（一）伪造、涂改、冒用取水许可证的，责令改正，没收违法所得和非法财物，并处以两万元以上十万元以下的罚款；
（二）未安装取水计量设施的，责令限期安装，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处以五千元以上两万元以下的罚款；情节严重的，吊销取水许可证；
（三）拒绝接受监督检查或者弄虚作假的，责令停止违法行为，限期改正，处以五千元以上两万元以下的罚款；情节严重的，吊销取水许可证；
（四）拒不缴纳、拖延缴纳或者拖欠水资源费的，责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处以应缴或者补缴水资源费一倍以上五倍以下的罚款；
（五）不按照规定报送年度取水情况的，责令停止违法行为，限期改正，处以五千元以上两万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_c6737056e579_42 := inBand 2000000 10000000
theorem rule_c6737056e579_42 (fen : Nat) :
    check_c6737056e579_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c6737056e579_42 1999999, check_c6737056e579_42 2000000, check_c6737056e579_42 10000000, check_c6737056e579_42 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文
第四十三条　申请人隐瞒有关情况或者提供虚假材料骗取取水申请批准文件或者取水许可证的，取水申请批准文件或者取水许可证无效，由水行政主管部门对申请人给予警告，责令其限期补缴应当缴纳的水资源费，处以两万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_c6737056e579_43 := inBand 2000000 10000000
theorem rule_c6737056e579_43 (fen : Nat) :
    check_c6737056e579_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c6737056e579_43 1999999, check_c6737056e579_43 2000000, check_c6737056e579_43 10000000, check_c6737056e579_43 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文
第四十四条　有下列行为之一的，由水行政主管部门责令停止违法行为，限期改正，处以两万元以上十万元以下的罚款；情节严重的，吊销其取水许可证：
（一）未经批准擅自取水的；
（二）未依照批准的取水许可规定条件取水的；
（三）拒不执行水行政主管部门作出的取水量限制决定的；
（四）未经批准擅自转让取水权的。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_c6737056e579_44 := inBand 2000000 10000000
theorem rule_c6737056e579_44 (fen : Nat) :
    check_c6737056e579_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c6737056e579_44 1999999, check_c6737056e579_44 2000000, check_c6737056e579_44 10000000, check_c6737056e579_44 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文
第三十八条　河长有下列情形之一的，给予通报批评，造成严重后果的，根据情节轻重，依法给予政务处分：
（一）未按照规定进行巡查的；
（二）对巡查发现的问题未按规定及时处理的；
（三）未如实记录和登记公民、法人或者其他组织对有关违法行为的投诉举报，或者未按照规定及时处理投诉、举报的；
（四）在工作中弄虚作假的。
任一情形 · 「河长有下列情形之一的，给予通报批评，造成严重后果的，根据情节轻重，依法给予政务处分：」
-/
def check_537a7c9d3a5a_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_537a7c9d3a5a_38 (x1 x2 x3 x4 : Bool) :
    check_537a7c9d3a5a_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_537a7c9d3a5a_38, and_assoc]
example : (check_537a7c9d3a5a_38 false false false false, check_537a7c9d3a5a_38 false false false true, check_537a7c9d3a5a_38 true false false false) =
    (false, true, true) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文
第三十九条　市、县（市）区人民政府及其有关部门、乡镇人民政府、街道办事处在河道管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予政务处分：
（一）未按照规定履行日常监督检查职责的；
（二）未按照规定期限履行处理或者查处职责的；
（三）未落实约谈提出的整改措施和整改要求的；
（四）对河长、河长制办事机构督办事项未依法履行职责的；
（五）其他违反河道管理相关规定的行为。
任一情形 · 「市、县（市）区人民政府及其有关部门、乡镇人民政府、街道办事处在河道管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予政务处分：」
-/
def check_537a7c9d3a5a_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_537a7c9d3a5a_39 (x1 x2 x3 x4 x5 : Bool) :
    check_537a7c9d3a5a_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_537a7c9d3a5a_39, and_assoc]
example : (check_537a7c9d3a5a_39 false false false false false, check_537a7c9d3a5a_39 false false false false true, check_537a7c9d3a5a_39 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第五十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_d236f17a97c9_57 := reached 20230101
theorem rule_d236f17a97c9_57 (d : Nat) (h : check_d236f17a97c9_57 d) (later : Nat) (le : d ≤ later) :
    check_d236f17a97c9_57 later := reached_later h le
example : ¬ check_d236f17a97c9_57 20221231 ∧ check_d236f17a97c9_57 20230101 := by
  unfold check_d236f17a97c9_57 reached
  decide

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文
第十三条　鼓励单位和个人对违反本规定的行为进行劝阻、举报。
公安机关、安全生产监督管理等部门应当建立燃放烟花爆竹安全管理举报反馈制度，对相关投诉举报，及时登记、查处，并在五个工作日内向投诉举报人反馈查处结果。对查证属实的，给予举报人奖励，奖励标准由市人民政府规定。
工作日数余量 · 「五个工作日内」
-/
def check_4538fa36d0d2_13 := remaining .workday 5
theorem rule_4538fa36d0d2_13 (used : Nat) :
    (∃ r : Int, check_4538fa36d0d2_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4538fa36d0d2_13 .workday 4, check_4538fa36d0d2_13 .workday 5, check_4538fa36d0d2_13 .workday 6, check_4538fa36d0d2_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文
第十七条　违反本规定第十条第一款规定，在禁止燃放烟花爆竹区域、场所销售烟花爆竹的，由安全生产监督管理部门责令其停止违法行为，对批发企业处以二万元以上十万元以下的罚款，对零售经营者处以一千元以上五千元以下的罚款，并没收烟花爆竹及违法所得，情节严重的，依法吊销烟花爆竹经营许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_4538fa36d0d2_17 := inBand 2000000 10000000
theorem rule_4538fa36d0d2_17 (fen : Nat) :
    check_4538fa36d0d2_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4538fa36d0d2_17 1999999, check_4538fa36d0d2_17 2000000, check_4538fa36d0d2_17 10000000, check_4538fa36d0d2_17 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文
第二十一条　有下列情形之一的，燃气经营企业不得对车辆进行加气作业：
（一）车用气瓶或者装置不符合安全条件；
（二）无车用气瓶使用登记证，或者使用登记信息与车用气瓶、汽车信息不一致；
（三）车用气瓶超期未检验、检验不合格，或者超过设计使用年限；
（四）有燃气泄漏、燃气压力异常等不安全情形的。
任一情形 · 「有下列情形之一的，燃气经营企业不得对车辆进行加气作业：」
-/
def check_4025f028eb97_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4025f028eb97_21 (x1 x2 x3 x4 : Bool) :
    check_4025f028eb97_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4025f028eb97_21, and_assoc]
example : (check_4025f028eb97_21 false false false false, check_4025f028eb97_21 false false false true, check_4025f028eb97_21 true false false false) =
    (false, true, true) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文
第四十一条　违反本条例第二十条第二款规定，瓶装液化石油气充装单位将移动式压力容器内的气体直接对气瓶进行倒装，或者将气瓶内的气体直接对其他气瓶进行倒装的，由市场监督管理部门责令停止违法行为，并处以二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4025f028eb97_41 := inBand 2000000 20000000
theorem rule_4025f028eb97_41 (fen : Nat) :
    check_4025f028eb97_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4025f028eb97_41 1999999, check_4025f028eb97_41 2000000, check_4025f028eb97_41 20000000, check_4025f028eb97_41 20000001) =
    (false, true, true, false) := by decide

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文
第十七条　任何单位、组织或者个人不得有下列行为：
（一）非法采集血液的；
（二）出售无偿献血的血液的；
（三）非法组织他人出卖血液；
（四）利用他人的无偿献血证牟利；
（五）雇佣他人献血、冒名献血；
（六）其他违法行为。
禁止行为 · 「任何单位、组织或者个人不得有下列行为：」
-/
def check_4563cd8632d4_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4563cd8632d4_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4563cd8632d4_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4563cd8632d4_17, and_assoc]
example : (check_4563cd8632d4_17 false false false false false false, check_4563cd8632d4_17 false false false false false true, check_4563cd8632d4_17 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第二十八条　环城公园内禁止下列行为：
（一）在景物或者设施上刻划、涂污、粘贴；
（二）攀折、刻划、钉拴树木，采摘花果，破坏绿地；
（三）野外用火，焚烧冥纸、枯枝落叶；
（四）挖砂取土，倾倒、堆放固体废弃物；
（五）乱扔果皮、纸屑、包装袋等废弃物；
（六）排放污水及其他液体废弃物；
（七）擅自占用、围圈、填埋、遮掩、堵截水体或者水面；
（八）擅自捕捉、伤害、猎杀野生动物；
（九）擅自捕捞水生动植物；
（十）在公园水体洗涤、游泳、垂钓；
（十一）其他破坏风景名胜资源、有碍景观、妨碍游览、违反公共秩序的行为。
禁止行为 · 「环城公园内禁止下列行为：」
-/
def check_f0ff3d26269a_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_f0ff3d26269a_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_f0ff3d26269a_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_f0ff3d26269a_28, and_assoc]
example : (check_f0ff3d26269a_28 false false false false false false false false false false false, check_f0ff3d26269a_28 false false false false false false false false false false true, check_f0ff3d26269a_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第二十九条　违反本办法规定，有下列行为之一的，由城市管理行政执法部门依照《风景名胜区条例》的有关规定予以处罚：
（一）未经市园林部门审核，在环城公园内从事建设活动的；
（二）施工单位在施工过程中，对周围植被、地貌和水体造成破坏的；
（三）未经市园林部门审核，在环城公园内设置、张贴商业广告，举办大型游乐、文化活动的；
（四）在景物或者设施上刻划、涂污、粘贴的；
（五）在环城公园内乱扔果皮、纸屑、包装袋等废弃物的。
任一情形 · 「违反本办法规定，有下列行为之一的，由城市管理行政执法部门依照《风景名胜区条例》的有关规定予以处罚：」
-/
def check_f0ff3d26269a_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0ff3d26269a_29 (x1 x2 x3 x4 x5 : Bool) :
    check_f0ff3d26269a_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0ff3d26269a_29, and_assoc]
example : (check_f0ff3d26269a_29 false false false false false, check_f0ff3d26269a_29 false false false false true, check_f0ff3d26269a_29 true false false false false) =
    (false, true, true) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第三十条　违反本办法第十五条规定，擅自在环城公园内占用绿地或者砍伐、移植树木的，由城市管理行政执法部门按照《合肥市城市绿化管理条例》的有关规定予以处罚。
对擅自砍伐、移植胸径10cm以上乔木的，处以每棵5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_f0ff3d26269a_30 := inBand 500000 1000000
theorem rule_f0ff3d26269a_30 (fen : Nat) :
    check_f0ff3d26269a_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f0ff3d26269a_30 499999, check_f0ff3d26269a_30 500000, check_f0ff3d26269a_30 1000000, check_f0ff3d26269a_30 1000001) =
    (false, true, true, false) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第三十一条　违反本办法第二十四条规定的，由城市管理行政执法部门责令改正，并按下列规定予以处罚：
（一）机动车辆进入景区的，处以100元以上500元以下的罚款；
（二）非机动车辆进入环城公园游步道的，处以20元以上100元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_f0ff3d26269a_31 := inBand 10000 50000
theorem rule_f0ff3d26269a_31 (fen : Nat) :
    check_f0ff3d26269a_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f0ff3d26269a_31 9999, check_f0ff3d26269a_31 10000, check_f0ff3d26269a_31 50000, check_f0ff3d26269a_31 50001) =
    (false, true, true, false) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第三十三条　违反本办法第二十八条第（三）、（七）、（九）、（十）项规定的，由城市管理行政执法部门责令改正、恢复原状、赔偿损失，情节严重的，可以按下列规定予以处罚：
（一）野外用火，焚烧冥纸、枯枝落叶的，处以200元以上1000元以下的罚款；
（二）擅自占用、围圈、填埋、遮掩水体、水面的，按非法侵占的水域面积处以每平方米100元的罚款；堵截水体、水面的，处以500元以上2000元以下的罚款；
（三）擅自捕捞水生动植物，没收捕捞工具和违法所得，处以100元以上500元以下的罚款；
（四）洗涤、游泳、垂钓，处以20元以上100元以下的罚款。
违反本办法规定的其他行为，按照其他法律、法规的规定，应当给予行政处罚的，由有关部门依法处罚。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_f0ff3d26269a_33 := inBand 20000 100000
theorem rule_f0ff3d26269a_33 (fen : Nat) :
    check_f0ff3d26269a_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f0ff3d26269a_33 19999, check_f0ff3d26269a_33 20000, check_f0ff3d26269a_33 100000, check_f0ff3d26269a_33 100001) =
    (false, true, true, false) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第三十五条　本办法自2007年10月1日起施行。
施行日 · 「本办法自2007年10月1日起施行。」
-/
def check_f0ff3d26269a_35 := reached 20071001
theorem rule_f0ff3d26269a_35 (d : Nat) (h : check_f0ff3d26269a_35 d) (later : Nat) (le : d ≤ later) :
    check_f0ff3d26269a_35 later := reached_later h le
example : ¬ check_f0ff3d26269a_35 20070930 ∧ check_f0ff3d26269a_35 20071001 := by
  unfold check_f0ff3d26269a_35 reached
  decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第二十三条　生活垃圾分类投放管理责任人应当做好下列工作：
（一）建立责任区生活垃圾分类投放日常管理制度；
（二）公示不同类别生活垃圾的投放时间、投放地点、投放方式；
（三）按照规定设置生活垃圾分类投放点和收集容器，保持收集容器齐全、完好、整洁，及时做好复位；
（四）开展生活垃圾分类宣传，指导、监督生活垃圾分类投放；
（五）建立生活垃圾投放管理台账，真实、完整记录责任区生活垃圾的来源、类别、数量、去向；
（六）将分类投放的生活垃圾按照规定时间分类运至集中收集点；
（七）将有害垃圾、厨余垃圾和其他垃圾移交给符合规定的收集、运输单位；
（八）维护好集中收集点环境卫生，保持集中收集点周边道路通畅，保障生活垃圾收集车辆顺利作业；
（九）制止、纠正不符合生活垃圾分类投放规定的行为；
（十）其他依法应当做好的工作。
管理责任人应当于每季度结束后十日内，将上季度生活垃圾管理台账报送城市管理行政主管部门；在生活垃圾产生量发生较大变化时，应当及时向城市管理行政主管部门报告。
日数余量 · 「十日内」
-/
def check_e29b95f24a95_23 := remaining .day 10
theorem rule_e29b95f24a95_23 (used : Nat) :
    (∃ r : Int, check_e29b95f24a95_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e29b95f24a95_23 .day 9, check_e29b95f24a95_23 .day 10, check_e29b95f24a95_23 .day 11, check_e29b95f24a95_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第二十七条　生活垃圾处理单位应当符合国家有关规定，并做好下列工作：
（一）保持生活垃圾处理设施、设备正常运行；
（二）按照规定和要求接收生活垃圾，并及时分类处理；
（三）建立生活垃圾处理管理台账，如实记录处理生活垃圾的时间、来源、数量以及加工产品的种类、数量、流向等情况；
（四）按照规定进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价并向城市管理行政主管部门和生态环境部门报告检测、评价结果；
（五）依法应当做好的其他工作。
生活垃圾处理单位应当于每月结束后十日内，将上月生活垃圾处理管理台账报送城市管理行政主管部门。
生活垃圾处理过程中排放的废水、废气、废渣等污染物，应当符合国家、省有关污染物排放标准。
日数余量 · 「十日内」
-/
def check_e29b95f24a95_27 := remaining .day 10
theorem rule_e29b95f24a95_27 (used : Nat) :
    (∃ r : Int, check_e29b95f24a95_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e29b95f24a95_27 .day 9, check_e29b95f24a95_27 .day 10, check_e29b95f24a95_27 .day 11, check_e29b95f24a95_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第三十一条　违反本条例第二十六条规定，生活垃圾收集、运输单位有下列情形之一的，由城市管理行政主管部门依法予以处罚：
（一）未将生活垃圾收集、运输至符合规定的生活垃圾转运设施或者处理场所的；
（二）未分类运输或者运输车辆未保持密闭、完好和整洁的；
（三）未按照规定的时间和要求分类收集、运输的；
（四）运输过程中沿途丢弃、遗撒的。
任一情形 · 「违反本条例第二十六条规定，生活垃圾收集、运输单位有下列情形之一的，由城市管理行政主管部门依法予以处罚：」
-/
def check_e29b95f24a95_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e29b95f24a95_31 (x1 x2 x3 x4 : Bool) :
    check_e29b95f24a95_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e29b95f24a95_31, and_assoc]
example : (check_e29b95f24a95_31 false false false false, check_e29b95f24a95_31 false false false true, check_e29b95f24a95_31 true false false false) =
    (false, true, true) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第三十二条　违反本条例第二十七条规定，生活垃圾处理单位有下列情形之一的，由城市管理行政主管部门依法予以处罚：
（一）未保持生活垃圾处理设施、设备正常运行，未按照规定和要求接收生活垃圾并及时分类处理的；
（二）未建立生活垃圾处理管理台账、未如实记录所处理生活垃圾的时间、来源、数量以及加工产品的种类、数量、流向等情况并将生活垃圾处理管理台账报送城市管理行政主管部门的；
（三）未进行水、气、土壤等环境影响监测，未对生活垃圾处理设施的性能和环保指标进行检测、评价并向城市管理行政主管部门和生态环境部门报告检测、评价结果的。
任一情形 · 「违反本条例第二十七条规定，生活垃圾处理单位有下列情形之一的，由城市管理行政主管部门依法予以处罚：」
-/
def check_e29b95f24a95_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e29b95f24a95_32 (x1 x2 x3 : Bool) :
    check_e29b95f24a95_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e29b95f24a95_32, and_assoc]
example : (check_e29b95f24a95_32 false false false, check_e29b95f24a95_32 false false true, check_e29b95f24a95_32 true false false) =
    (false, true, true) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第三十三条　城市管理行政主管部门和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定履行生活垃圾源头减量和分类投放、收集、运输、处理的监督管理职责的；
（二）未按照要求落实生活垃圾处理设施建设的；
（三）接到相关投诉、举报，未依法受理查处的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「城市管理行政主管部门和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e29b95f24a95_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e29b95f24a95_33 (x1 x2 x3 x4 : Bool) :
    check_e29b95f24a95_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e29b95f24a95_33, and_assoc]
example : (check_e29b95f24a95_33 false false false false, check_e29b95f24a95_33 false false false true, check_e29b95f24a95_33 true false false false) =
    (false, true, true) := by decide

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文
第五十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_f5d3abf38a96_53 := reached 20240701
theorem rule_f5d3abf38a96_53 (d : Nat) (h : check_f5d3abf38a96_53 d) (later : Nat) (le : d ≤ later) :
    check_f5d3abf38a96_53 later := reached_later h le
example : ¬ check_f5d3abf38a96_53 20240630 ∧ check_f5d3abf38a96_53 20240701 := by
  unfold check_f5d3abf38a96_53 reached
  decide

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文
第二十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_b98b59b26b32_29 := reached 20230701
theorem rule_b98b59b26b32_29 (d : Nat) (h : check_b98b59b26b32_29 d) (later : Nat) (le : d ≤ later) :
    check_b98b59b26b32_29 later := reached_later h le
example : ¬ check_b98b59b26b32_29 20230630 ∧ check_b98b59b26b32_29 20230701 := by
  unfold check_b98b59b26b32_29 reached
  decide

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文
第二十八条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由市、县（市）区人民政府统计机构责令改正，给予警告，可以予以通报；对其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由有权机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表以及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以处以五万元以下的罚款；情节严重的，处以五万元以上二十万元以下的罚款。
个体工商户有本条第一款所列行为之一的，由市、县（市）区人民政府统计机构责令改正，给予警告，可以处以一万元以下的罚款。
伪造、篡改统计资料骗取荣誉称号、物质奖励或者晋升职务、级别的，由有权机关取消其荣誉称号、追缴物质奖励、撤销晋升的职务和级别。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5a98621ecafb_28 := inBand 5000000 20000000
theorem rule_5a98621ecafb_28 (fen : Nat) :
    check_5a98621ecafb_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5a98621ecafb_28 4999999, check_5a98621ecafb_28 5000000, check_5a98621ecafb_28 20000000, check_5a98621ecafb_28 20000001) =
    (false, true, true, false) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第四十六条　违反本条例规定，建设单位有下列情形之一的，由市、县（市）区人民政府城乡建设行政主管部门按照下列规定予以处罚：
（一）明示或者暗示设计、施工单位违反绿色建筑强制性标准进行设计、施工的，责令改正，并处以二十万元以上五十万元以下的罚款；
（二）绿色建筑专项查验不合格或者建筑能效测评不符合设计要求通过竣工验收并擅自交付使用的，责令改正，并处以项目合同价款百分之二以上百分之四以下的罚款；
（三）未按照规定在建设项目施工或者销售现场公示绿色建筑相关信息、未在质量保证书和使用说明书中载明绿色建筑相关内容的，责令限期改正；逾期不改正的，处以三万元的罚款；
违反建筑节能强制性标准的，按照有关法律、法规予以处罚。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由市、县（市）区人民政府城乡建设行政主管部门按照下列规定予以处罚：」
-/
def check_70211215ceab_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_70211215ceab_46 (x1 x2 x3 : Bool) :
    check_70211215ceab_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_70211215ceab_46, and_assoc]
example : (check_70211215ceab_46 false false false, check_70211215ceab_46 false false true, check_70211215ceab_46 true false false) =
    (false, true, true) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第四十七条　违反本条例第十四条第一款规定，设计单位未按照绿色建筑强制性标准进行设计的，由市、县（市）区人民政府城乡建设行政主管部门责令改正，并处以十万元以上三十万元以下的罚款；方案设计、初步设计和施工图设计文件中无绿色建筑专篇的，由市、县（市）区人民政府城乡建设行政主管部门责令改正，逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_70211215ceab_47 := inBand 10000000 30000000
theorem rule_70211215ceab_47 (fen : Nat) :
    check_70211215ceab_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_70211215ceab_47 9999999, check_70211215ceab_47 10000000, check_70211215ceab_47 30000000, check_70211215ceab_47 30000001) =
    (false, true, true, false) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第五十条　违反本条例第十五条第四款规定，监理单位未按照绿色建筑强制性标准实施监理的，由市、县（市）区人民政府城乡建设行政主管部门责令改正；逾期未改正的，处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_70211215ceab_50 := inBand 10000000 30000000
theorem rule_70211215ceab_50 (fen : Nat) :
    check_70211215ceab_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_70211215ceab_50 9999999, check_70211215ceab_50 10000000, check_70211215ceab_50 30000000, check_70211215ceab_50 30000001) =
    (false, true, true, false) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第五十一条　违反本条例第十七条第二款规定，从事节能检测和建筑能效测评的机构以及有关责任人员出具虚假或者严重失实的节能检测、建筑能效测评报告的，由市、县（市）区人民政府城乡建设行政主管部门责令改正，没收违法所得，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_70211215ceab_51 := inBand 5000000 10000000
theorem rule_70211215ceab_51 (fen : Nat) :
    check_70211215ceab_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_70211215ceab_51 4999999, check_70211215ceab_51 5000000, check_70211215ceab_51 10000000, check_70211215ceab_51 10000001) =
    (false, true, true, false) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第五十二条　违反本条例第二十五条规定，建筑物所有权人、使用权人未按照规定传输、报送建筑能耗数据的，由市、县（市）区人民政府城乡建设行政主管部门责令改正；逾期未改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_70211215ceab_52 := inBand 1000000 5000000
theorem rule_70211215ceab_52 (fen : Nat) :
    check_70211215ceab_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_70211215ceab_52 999999, check_70211215ceab_52 1000000, check_70211215ceab_52 5000000, check_70211215ceab_52 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第十七条　机动车驾驶人联系方式和机动车所有人姓名、单位名称、住址、联系方式等信息变更的，应当在变更后三十日内向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_c8b59d605363_17 := remaining .day 30
theorem rule_c8b59d605363_17 (used : Nat) :
    (∃ r : Int, check_c8b59d605363_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c8b59d605363_17 .day 29, check_c8b59d605363_17 .day 30, check_c8b59d605363_17 .day 31, check_c8b59d605363_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第五十条　违反本条例第九条第一款规定，生产、销售非标准车的，由质量技术监督或者工商等部门依法予以处罚。
违反本条例第九条第二款规定，驾驶非标准车上道路行驶，有下列情形之一的，由公安机关交通管理部门处以二百元罚款并可以扣留车辆：
（一）未取得临时通行标志或者临时通行标志超过有效期限的；
（二）未随车携带临时通行证的；
（三）未按规定车道行驶的；
（四）违反规定载人载物的。
任一情形 · 「违反本条例第九条第二款规定，驾驶非标准车上道路行驶，有下列情形之一的，由公安机关交通管理部门处以二百元罚款并可以扣留车辆：」
-/
def check_c8b59d605363_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c8b59d605363_50 (x1 x2 x3 x4 : Bool) :
    check_c8b59d605363_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c8b59d605363_50, and_assoc]
example : (check_c8b59d605363_50 false false false false, check_c8b59d605363_50 false false false true, check_c8b59d605363_50 true false false false) =
    (false, true, true) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第五十四条　违反本条例第二十条第一款规定，在道路两侧及隔离带上设置的管线、照明、广告牌等设施或者种植的植物，出现损坏或者照明不足，遮挡路灯、交通信号灯、交通标志等妨碍安全视距、影响道路交通安全情形的，由公安机关交通管理部门责令行为人或者相关责任单位排除妨碍或者及时修复。拒不执行的，处以五百元以上一千元以下罚款；情节严重的，处以一千元以上二千元以下罚款，并强制排除妨碍或者及时修复，所需费用由行为人或者相关责任单位负担。
违反本条例第二十条第二款规定，在道路交通安全设施上晾晒物品或者未经公安机关交通管理部门同意，在交通隔离护栏上悬挂横幅或者设置标牌的，由公安机关交通管理部门强制排除妨碍并可对行为人处以二百元罚款。
违反本条例第二十一条规定，占用道路打谷、晾晒物品、堆物作业或者进行其他妨碍道路交通安全活动的，由公安机关交通管理部门强制排除妨碍。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c8b59d605363_54 := inBand 50000 100000
theorem rule_c8b59d605363_54 (fen : Nat) :
    check_c8b59d605363_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c8b59d605363_54 49999, check_c8b59d605363_54 50000, check_c8b59d605363_54 100000, check_c8b59d605363_54 100001) =
    (false, true, true, false) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文
第四十条　在防震减灾工作中有下列行为之一的，由市、县（市）区人民政府或者有关行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未将防震减灾工作纳入国民经济与社会发展规划、防震减灾工作经费纳入本级财政预算和年度目标考核的；
（二）未制定本行政区域内的地震监测台网规划、按照有关规定建设地震监测网络台站、建立震害预测数据库和震害评估系统、制定设置强震动监测设施的具体实施方案和应急疏散通道及应急避难场所建设方案，未将地震监测设施项目和地震观测环境保护范围纳入城乡规划和土地利用总体规划，地震监测台网以及观测点、监测点未经批准终止或者中止的；
（三）发现地震安全性评价报告严重失实或者不符合国家和省有关规定、未及时依法查处的；
（四）未按照规定对建设工程予以审批、核准、验收或者备案的；
（五）未按规定组织建（构）筑物抗震性能检查、加固并制定改造或者抗震加固计划的；
（六）未按照规定制定地震应急预案并备案、未组织地震应急救援演练的；
（七）接到与地震有关的异常自然现象的报告，未立即登记并组织调查核实的；擅自发布地震预报信息的；迟报、谎报、瞒报地震震情和灾情的；
（八）在实施监督检查过程中，索取、收受他人财物或者为个人和单位谋取其他不正当利益的；
（九）未按照规定采取应急准备和救援措施、震后临时征用物资、占用场地，事后不予归还或者造成毁损、灭失不予补偿的；
（十）其他违法行为。
任一情形 · 「在防震减灾工作中有下列行为之一的，由市、县（市）区人民政府或者有关行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_4c977261ece8_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4c977261ece8_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4c977261ece8_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4c977261ece8_40, and_assoc]
example : (check_4c977261ece8_40 false false false false false false false false false false, check_4c977261ece8_40 false false false false false false false false false true, check_4c977261ece8_40 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文
第四十一条　本条例自2015年11月1日起施行。
施行日 · 「本条例自2015年11月1日起施行。」
-/
def check_4c977261ece8_41 := reached 20151101
theorem rule_4c977261ece8_41 (d : Nat) (h : check_4c977261ece8_41 d) (later : Nat) (le : d ≤ later) :
    check_4c977261ece8_41 later := reached_later h le
example : ¬ check_4c977261ece8_41 20151031 ∧ check_4c977261ece8_41 20151101 := by
  unfold check_4c977261ece8_41 reached
  decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第十四条　禁止驾驶拼装、加装、改装的电动自行车上道路行驶。
驾驶非机动车上道路行驶，不得有下列行为：
（一）逆向行驶；
（二）醉酒驾驶；
（三）驶入高速公路、高架道路、隧道或者未设置非机动车道的城市快速路、桥梁、下穿道路；
（四）牵引动物、以手持方式拨打或者接听电话、浏览电子设备等影响安全驾驶的行为；
（五）违反规定载运爆炸物品、易燃易爆化学物品以及剧毒、放射性等危险物品；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「驾驶非机动车上道路行驶，不得有下列行为：」
-/
def check_a761f4bb454d_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a761f4bb454d_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a761f4bb454d_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a761f4bb454d_14, and_assoc]
example : (check_a761f4bb454d_14 false false false false false false, check_a761f4bb454d_14 false false false false false true, check_a761f4bb454d_14 true false false false false false) =
    (false, true, true) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第二十八条　违反本条例第八条第五项规定，违反规定从事拼装、加装、改装电动自行车经营性活动的，由市场监督管理部门责令改正，处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a761f4bb454d_28 := inBand 200000 2000000
theorem rule_a761f4bb454d_28 (fen : Nat) :
    check_a761f4bb454d_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a761f4bb454d_28 199999, check_a761f4bb454d_28 200000, check_a761f4bb454d_28 2000000, check_a761f4bb454d_28 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
