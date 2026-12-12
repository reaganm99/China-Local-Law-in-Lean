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

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第十九条　在业主、业主大会选聘物业服务企业之前，开发建设单位承担前期物业服务责任。
市、县（市、区）人民政府住房和城乡建设主管部门应当会同街道办事处、乡镇人民政府指导开发建设单位在房屋销售前，通过招投标方式选聘物业服务企业实施前期物业管理。分期开发的项目，其前期物业管理招投标，应当以全部物业管理区域为范围。投标人少于三人的，经市、县（市、区）人民政府住房和城乡建设主管部门批准，开发建设单位可以采用协议方式选聘物业服务企业。
前期物业服务合同应当以书面形式签订，并就前期物业服务期限、是否收费、服务内容以及收费标准进行约定，合同期限一般不超过两年。未约定合同期限或者合同期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。
前期物业服务合同期限届满后，尚未选聘新物业服务人的，市、县（市、区）人民政府住房和城乡建设主管部门应当会同物业所在地街道办事处、乡镇人民政府指导业主自行管理或者选聘物业服务人。
物业服务企业应当自签订前期物业服务合同之日起十日内，向市、县（市、区）人民政府住房和城乡建设主管部门备案，市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送物业所在地的街道办事处、乡镇人民政府。
日数余量 · 「自签订前期物业服务合同之日起十日内」
-/
def check_a7d2d527fada_19 := remaining .day 10
theorem rule_a7d2d527fada_19 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a7d2d527fada_19 .day 9, check_a7d2d527fada_19 .day 10, check_a7d2d527fada_19 .day 11, check_a7d2d527fada_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十二条　前期物业承接查验时，开发建设单位应当向前期物业服务企业移交物业管理用房和下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、管线、地下管网工程竣工图等竣工验收资料；
（二）共用设施设备清单及其安装、使用和维护保养等技术资料、出厂资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业管理必需的其他资料。
前期物业服务企业应当自物业承接查验完成之日起三十日内，持开发建设单位移交的资料以及承接查验形成的资料向市、县（市、区）人民政府住房和城乡建设主管部门备案，市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送物业所在地的街道办事处、乡镇人民政府。
日数余量 · 「自物业承接查验完成之日起三十日内」
-/
def check_a7d2d527fada_22 := remaining .day 30
theorem rule_a7d2d527fada_22 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7d2d527fada_22 .day 29, check_a7d2d527fada_22 .day 30, check_a7d2d527fada_22 .day 31, check_a7d2d527fada_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十六条　一个物业管理区域内，房屋出售并交付的建筑总面积达到百分之五十以上的，开发建设单位应当在三十日内向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面报告。
开发建设单位未及时书面报告以及未成立业主大会的原有住宅小区，十名以上的业主可以联名向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面要求。
街道办事处、乡镇人民政府应当在接到书面报告或者书面要求后的六十日内，会同市、县（市、区）人民政府住房和城乡建设主管部门依法组织成立业主大会会议筹备组，筹备组应当自成立之日起七日内，将成员名单在物业管理区域内公示。
开发建设单位或者其委托的物业服务企业应当依法向街道办事处、乡镇人民政府报送筹备成立首次业主大会会议必要的资料。开发建设单位未依法报送或者开发建设单位注销的，街道办事处、乡镇人民政府可以向不动产登记机构申请查询，不动产登记机构应当无偿提供。
日数余量 · 「三十日内」
-/
def check_a7d2d527fada_26 := remaining .day 30
theorem rule_a7d2d527fada_26 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7d2d527fada_26 .day 29, check_a7d2d527fada_26 .day 30, check_a7d2d527fada_26 .day 31, check_a7d2d527fada_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十九条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）与合同终止的物业服务人进行交接；
（四）组织和监督建筑物及其附属设施的维修资金的筹集和使用；
（五）督促业主按照约定支付物业费，监督和协助物业服务人履行物业服务合同；
（六）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况，公示业主委员会成员支付物业费以及应当负担的物业管理其他相关费用的情况；
（九）及时了解业主、物业使用人的意见和建议，协调解决因物业使用、维护和管理产生的纠纷；
（十）配合、支持行政执法机关、街道办事处、乡镇人民政府、居（村）民委员会依法履行职责；
（十一）业主大会赋予的其他职责。
业主委员会应当在业主大会成立之日起三十日内，就业主大会成立事项向市、县（市、区）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府备案，街道办事处、乡镇人民政府应当出具备案证明，备案证明应当载明业主大会名称，业主委员会名称、届别、任期、负责人和办公地址。
日数余量 · 「三十日内」
-/
def check_a7d2d527fada_29 := remaining .day 30
theorem rule_a7d2d527fada_29 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7d2d527fada_29 .day 29, check_a7d2d527fada_29 .day 30, check_a7d2d527fada_29 .day 31, check_a7d2d527fada_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第三十二条　业主委员会成员有下列情形之一的，其成员资格自行终止，由业主委员会在物业管理区域内显著位置公示并告知其本人：
（一）不具备业主身份的；
（二）不具备完全民事行为能力，或者因疾病等原因丧失履行职务能力的；
（三）以书面形式向业主大会或者业主委员会提出辞职的；
（四）依法被限制人身自由的；
（五）法律、法规以及管理规约规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，其成员资格自行终止，由业主委员会在物业管理区域内显著位置公示并告知其本人：」
-/
def check_a7d2d527fada_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a7d2d527fada_32 (x1 x2 x3 x4 x5 : Bool) :
    check_a7d2d527fada_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a7d2d527fada_32, and_assoc]
example : (check_a7d2d527fada_32 false false false false false, check_a7d2d527fada_32 false false false false true, check_a7d2d527fada_32 true false false false false) =
    (false, true, true) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第三十七条　业主委员会应当与业主大会选聘的物业服务人签订书面的物业服务合同。物业服务合同应当载明下列内容：
（一）物业管理区域范围、基本情况和项目负责人；
（二）服务事项、服务质量、服务费用的标准和收取办法、物业服务合同期限；
（三）各分项服务的标准；
（四）物业服务标准的评估方式；
（五）调整物业服务收费的约定；
（六）业主和物业服务人的权利和义务；
（七）利用业主共用部位、共用设施设备开展经营活动所得收益的核算和分配办法；
（八）物业服务用房的管理和使用、物业服务用房和业主委员会办公室用房的分配；
（九）物业维修、更新、改造费用的账务管理；
（十）物业使用中对禁止性行为的管理措施；
（十一）违约责任、履约保证措施和合同解除的条件；
（十二）法律、法规规定的其他事项。
只有一个业主或者业主人数较少且经全体业主一致同意，业主可以直接选聘物业服务人并签订物业服务合同。
物业服务人应当自物业服务合同签订之日起十日内，向市、县（市、区）人民政府住房和城乡建设主管部门备案，市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送街道办事处、乡镇人民政府。
日数余量 · 「自物业服务合同签订之日起十日内」
-/
def check_a7d2d527fada_37 := remaining .day 10
theorem rule_a7d2d527fada_37 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a7d2d527fada_37 .day 9, check_a7d2d527fada_37 .day 10, check_a7d2d527fada_37 .day 11, check_a7d2d527fada_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十一条　物业服务人不得有下列行为：
（一）擅自改变住宅区内公共建筑、物业管理用房以及其他共用部位场所和共用设施设备的用途；
（二）擅自占用或者擅自允许他人占用住宅区内道路、绿地、场地等共用部位场所和共用设施设备开办停车场、设置广告、开展经营等活动，损害业主共同利益；
（三）骗取、挪用或者侵占建筑物及其附属设施的维修资金；
（四）前期物业服务合同、物业服务合同终止前，擅自停止物业管理；
（五）违反合同约定或者法律、法规规定，擅自增加收费项目、提高收费标准，或者重复收费；
（六）未按照合同约定和法律、法规规定履行物业维护、管理义务；
（七）接受供水、供电等单位委托代收供水、供电等费用时，向业主收取手续费等额外费用；
（八）限制业主进出住宅区、楼栋，骚扰、恐吓、打击报复业主，或者对业主实施暴力、停水停电停气等侵害业主合法权益的行为；
（九）法律、法规和管理规约禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_a7d2d527fada_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a7d2d527fada_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a7d2d527fada_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a7d2d527fada_41, and_assoc]
example : (check_a7d2d527fada_41 false false false false false false false false false, check_a7d2d527fada_41 false false false false false false false false true, check_a7d2d527fada_41 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十三条　物业服务合同有效期内，物业服务人提出调整物业服务事项、服务质量或者收费项目、收费标准的，应当将其与业主委员会协商草拟的调整方案在物业管理区域内显著位置公示三十日，经依法召开业主大会并按照本条例第二十七条有关规定通过业主表决后，方可与业主委员会签订物业服务变更协议。
物业服务人应当自物业服务变更协议签订之日起十日内，向市、县（市、区）人民政府住房和城乡建设主管部门备案，并在物业管理区域内显著位置公示，市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送物业所在地的街道办事处、乡镇人民政府。
日数余量 · 「自物业服务变更协议签订之日起十日内」
-/
def check_a7d2d527fada_43 := remaining .day 10
theorem rule_a7d2d527fada_43 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a7d2d527fada_43 .day 9, check_a7d2d527fada_43 .day 10, check_a7d2d527fada_43 .day 11, check_a7d2d527fada_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十六条　物业服务合同终止时，物业服务人应当按照法律、法规规定和合同约定办理退出手续，移交下列资料和财物：
（一）物业承接查验资料；
（二）物业服务期间形成的物业及设施设备运行、保养、维修、改造、更新的有关资料和物业服务档案；
（三）物业管理用房等物业共用部位、共用设施设备和物业服务期间业主出资配置的固定设施设备；
（四）移交清算预收、代收和预付、代付的有关费用及相关账册、票据；
（五）法律、法规规定和物业服务合同约定应当移交的其他资料和财物。
物业服务人办理交接时，交接各方应当在物业所在地的街道办事处、乡镇人民政府的监督下，对物业管理区域内电梯、消防、安防监控、人防等共用设施设备的使用维护现状进行确认。业主委员会或者新选聘的物业服务人应当将交接情况报送市、县（市、区）人民政府住房和城乡建设主管部门备案。市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送物业所在地的街道办事处、乡镇人民政府。
物业服务人不得以物业管理中的债权债务纠纷未解决等为由拒绝退出、拒绝移交。
日数余量 · 「七日内」
-/
def check_a7d2d527fada_46 := remaining .day 7
theorem rule_a7d2d527fada_46 (used : Nat) :
    (∃ r : Int, check_a7d2d527fada_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a7d2d527fada_46 .day 6, check_a7d2d527fada_46 .day 7, check_a7d2d527fada_46 .day 8, check_a7d2d527fada_46 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十八条　业主、物业使用人装修、使用物业，禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构，以及危及房屋安全的其他行为；
（二）违法搭建建筑物、构筑物；
（三）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）十二时至十四时、二十时至次日八时在已竣工交付使用的住宅楼进行产生噪声污染的装饰装修；
（五）进行家庭娱乐等活动时发出超过规定标准的噪声；
（六）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，存放、铺设超负荷物品，或者排放有毒、有害物质；
（七）损毁或者侵占共用的道路、绿地、楼道、屋顶等场地部位和共用的照明、消防等设施设备，占用、阻塞、封闭疏散通道、安全出口、消防车通道、人防工程进出口；
（八）在建筑内的共用走道、楼梯间、安全出口为新能源汽车、电动自行车充电；
（九）乱倒垃圾，乱倒污水，高空抛物；
（十）违反规定饲养动物；
（十一）乱停车辆妨碍行人和其他车辆的正常通行；
（十二）法律、法规和管理规约或者临时管理规约禁止的其他行为。
禁止行为 · 「业主、物业使用人装修、使用物业，禁止下列行为：」
-/
def check_a7d2d527fada_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_a7d2d527fada_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_a7d2d527fada_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_a7d2d527fada_48, and_assoc]
example : (check_a7d2d527fada_48 false false false false false false false false false false false false, check_a7d2d527fada_48 false false false false false false false false false false false true, check_a7d2d527fada_48 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第五十七条　开发建设单位、物业服务企业违反本条例第二十一条第一款规定，未进行前期物业承接查验、整修并作记录的，由市、县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
开发建设单位、物业服务企业在前期物业承接查验过程中恶意串通、弄虚作假，侵害业主利益的，由市、县（市、区）人民政府住房和城乡建设主管部门处五万元以上二十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a7d2d527fada_57 := inBand 1000000 10000000
theorem rule_a7d2d527fada_57 (fen : Nat) :
    check_a7d2d527fada_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a7d2d527fada_57 999999, check_a7d2d527fada_57 1000000, check_a7d2d527fada_57 10000000, check_a7d2d527fada_57 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第五十八条　开发建设单位或者物业服务人违反本条例第十九条第五款、第二十条第三款、第二十二条第二款、第三十七条第三款、第四十三条第二款、第四十六条第二款规定，未按时将相关材料报送备案的，由市、县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a7d2d527fada_58 := inBand 500000 1000000
theorem rule_a7d2d527fada_58 (fen : Nat) :
    check_a7d2d527fada_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a7d2d527fada_58 499999, check_a7d2d527fada_58 500000, check_a7d2d527fada_58 1000000, check_a7d2d527fada_58 1000001) =
    (false, true, true, false) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第五十九条　违反本条例第四十六条规定，物业服务合同终止后，物业服务人有下列行为之一的，由市、县（市、区）人民政府住房和城乡建设主管部门依照下列规定处罚：
（一）拒不退出的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（二）不按要求移交资料和财物的，责令限期改正；逾期不改正的，予以通报，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例第四十六条规定，物业服务合同终止后，物业服务人有下列行为之一的，由市、县（市、区）人民政府住房和城乡建设主管部门依照下列规定处罚：」
-/
def check_a7d2d527fada_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a7d2d527fada_59 (x1 x2 : Bool) :
    check_a7d2d527fada_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a7d2d527fada_59]
example : (check_a7d2d527fada_59 false false, check_a7d2d527fada_59 false true, check_a7d2d527fada_59 true false) =
    (false, true, true) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文
第十三条　在四方井水库饮用水水源保护区内除适用本条例第十二条规定外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）使用农药；
（四）野炊、烧烤、露营；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在四方井水库饮用水水源保护区内除适用本条例第十二条规定外，还禁止下列行为：」
-/
def check_8c1344660cc4_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8c1344660cc4_13 (x1 x2 x3 x4 x5 : Bool) :
    check_8c1344660cc4_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8c1344660cc4_13, and_assoc]
example : (check_8c1344660cc4_13 false false false false false, check_8c1344660cc4_13 false false false false true, check_8c1344660cc4_13 true false false false false) =
    (false, true, true) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文
第十四条　在四方井水库饮用水水源一级保护区内除适用本条例第十二条、第十三条规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在四方井水库饮用水水源一级保护区内除适用本条例第十二条、第十三条规定外，还禁止下列行为：」
-/
def check_8c1344660cc4_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8c1344660cc4_14 (x1 x2 x3 : Bool) :
    check_8c1344660cc4_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8c1344660cc4_14, and_assoc]
example : (check_8c1344660cc4_14 false false false, check_8c1344660cc4_14 false false true, check_8c1344660cc4_14 true false false) =
    (false, true, true) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文
第二十条　违反本条例规定，在四方井水库饮用水水源一级保护区组织垂钓的，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人在一级保护区游泳、垂钓的，由市人民政府生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款；个人在二级保护区和四方井水库水域的准保护区游泳、垂钓的，由市人民政府生态环境主管部门责令停止违法行为，可以处一百元以上二百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8c1344660cc4_20 := inBand 2000000 10000000
theorem rule_8c1344660cc4_20 (fen : Nat) :
    check_8c1344660cc4_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8c1344660cc4_20 1999999, check_8c1344660cc4_20 2000000, check_8c1344660cc4_20 10000000, check_8c1344660cc4_20 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_8c1344660cc4_24 := reached 20250101
theorem rule_8c1344660cc4_24 (d : Nat) (h : check_8c1344660cc4_24 d) (later : Nat) (le : d ≤ later) :
    check_8c1344660cc4_24 later := reached_later h le
example : ¬ check_8c1344660cc4_24 20241231 ∧ check_8c1344660cc4_24 20250101 := by
  unfold check_8c1344660cc4_24 reached
  decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第十三条　城区一般不得设置临时农贸市场。确需设置的，由乡（镇）人民政府、街道办事处提出申请，经县（市、区）人民政府商务主管部门会同有关部门研究后报本级人民政府确定。
临时农贸市场的使用期限不得超过两年；使用期满之日起三十日内，农贸市场开办者应当自行拆除。
日数余量 · 「三十日内」
-/
def check_b3ff1089132b_13 := remaining .day 30
theorem rule_b3ff1089132b_13 (used : Nat) :
    (∃ r : Int, check_b3ff1089132b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b3ff1089132b_13 .day 29, check_b3ff1089132b_13 .day 30, check_b3ff1089132b_13 .day 31, check_b3ff1089132b_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第十五条　开办农贸市场，应当具备下列条件：
（一）有固定的场地和设施；
（二）有相应的服务机构和专职的服务人员；
（三）法律、法规规定的其他条件。
全部条件 · 「开办农贸市场，应当具备下列条件：」
-/
def check_b3ff1089132b_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_b3ff1089132b_15 (x1 x2 x3 : Bool) :
    check_b3ff1089132b_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_b3ff1089132b_15, and_assoc]
example : (check_b3ff1089132b_15 true true true, check_b3ff1089132b_15 true true false, check_b3ff1089132b_15 false true true) =
    (true, false, false) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第二十九条　违反本条例第十七条第五项、第六项规定，农贸市场开办者有下列情形之一，由市、县（市、区）人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）未查验并留存食用农产品产地证明或者购货凭证、合格证明文件的；
（二）未经抽样检验或者快速检测合格，允许无法提供产地证明或者购货凭证、合格证明文件的食用农产品入场销售的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_b3ff1089132b_29 := inBand 500000 3000000
theorem rule_b3ff1089132b_29 (fen : Nat) :
    check_b3ff1089132b_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b3ff1089132b_29 499999, check_b3ff1089132b_29 500000, check_b3ff1089132b_29 3000000, check_b3ff1089132b_29 3000001) =
    (false, true, true, false) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第三十条　违反本条例第二十条第二款规定，在活禽交易禁止区域内的农贸市场进行活禽交易的，由市、县（市、区）人民政府市场监督管理部门责令改正；拒不改正的，对农贸市场开办者处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_b3ff1089132b_30 := inBand 500000 3000000
theorem rule_b3ff1089132b_30 (fen : Nat) :
    check_b3ff1089132b_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b3ff1089132b_30 499999, check_b3ff1089132b_30 500000, check_b3ff1089132b_30 3000000, check_b3ff1089132b_30 3000001) =
    (false, true, true, false) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第三十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_b3ff1089132b_33 := reached 20230101
theorem rule_b3ff1089132b_33 (d : Nat) (h : check_b3ff1089132b_33 d) (later : Nat) (le : d ≤ later) :
    check_b3ff1089132b_33 later := reached_later h le
example : ¬ check_b3ff1089132b_33 20221231 ∧ check_b3ff1089132b_33 20230101 := by
  unfold check_b3ff1089132b_33 reached
  decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第二十七条　禁止下列影响城市环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟头、塑料袋等废弃物；
（三）从建筑物内向外抛洒物品；
（四）从临街门店向店外清扫垃圾而未清理的；
（五）翻扒垃圾箱致使垃圾外溢；
（六）乱倒生活污水、粪便，乱扔动物尸体；
（七）偷倒建筑余土；
（八）在露天场所、垃圾收集容器内焚烧枝叶杂草或者其他产生烟尘污染的废弃物；
（九）法律、法规规定的其他损害环境卫生的行为。
禁止行为 · 「禁止下列影响城市环境卫生的行为：」
-/
def check_55eb2ab81a46_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_55eb2ab81a46_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_55eb2ab81a46_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_55eb2ab81a46_27, and_assoc]
example : (check_55eb2ab81a46_27 false false false false false false false false false, check_55eb2ab81a46_27 false false false false false false false false true, check_55eb2ab81a46_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十三条　城市市容和环境卫生责任区责任人有下列行为的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上二千元以下罚款：
（一）不履行责任区清扫保洁义务或者不按规定清运、处理垃圾和粪便的；
（二）对责任区内违反城市市容和环境卫生的行为不劝阻、不报告的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_55eb2ab81a46_33 := inBand 20000 200000
theorem rule_55eb2ab81a46_33 (fen : Nat) :
    check_55eb2ab81a46_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_55eb2ab81a46_33 19999, check_55eb2ab81a46_33 20000, check_55eb2ab81a46_33 200000, check_55eb2ab81a46_33 200001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十四条　违反本条例第十二条第二款、第三款规定的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，依法清理或者拆除，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_55eb2ab81a46_34 := inBand 20000 100000
theorem rule_55eb2ab81a46_34 (fen : Nat) :
    check_55eb2ab81a46_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_55eb2ab81a46_34 19999, check_55eb2ab81a46_34 20000, check_55eb2ab81a46_34 100000, check_55eb2ab81a46_34 100001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十七条　违反本条例第十八条第一款规定的，由城市市容和环境卫生主管部门责令限期改正，逾期未改正的，依照下列规定处以罚款：
（一）擅自摆摊设点、兜售、揽工，散发广告或者吊挂、晾晒有碍市容物品的，处五十元以上五百元以下罚款；
（二）擅自搭建建筑物、构筑物或者其他设施，堆放物料的，处五百元以上二千元以下罚款；
（三）在道路路缘设置接坡，在人行道和公共场地设置地锁、水泥墩的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款；
（四）占用城市道路和公共场所从事洗车、喷漆、维修等经营活动的，处五百元以上三千元以下罚款；
（五）超出门店经营、作业或者展示、堆放物品的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_55eb2ab81a46_37 := inBand 5000 50000
theorem rule_55eb2ab81a46_37 (fen : Nat) :
    check_55eb2ab81a46_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_55eb2ab81a46_37 4999, check_55eb2ab81a46_37 5000, check_55eb2ab81a46_37 50000, check_55eb2ab81a46_37 50001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十八条　违反本条例第十九条第一款的规定，擅自设置、占用、撤除停车泊位的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_55eb2ab81a46_38 := inBand 100000 500000
theorem rule_55eb2ab81a46_38 (fen : Nat) :
    check_55eb2ab81a46_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_55eb2ab81a46_38 99999, check_55eb2ab81a46_38 100000, check_55eb2ab81a46_38 500000, check_55eb2ab81a46_38 500001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十九条　违反本条例第二十条第一款的规定，非机动车在人行道和公共场地超出停放线停放或者无序停放的，由城市市容和环境卫生主管部门责令改正，并对非机动车所有人或者使用人处十元罚款。
违反本条例第二十条第二款的规定，经营共享自行车、电动车妨碍市容的，由城市市容和环境卫生主管部门责令经营者限期改正；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_55eb2ab81a46_39 := inBand 100000 1000000
theorem rule_55eb2ab81a46_39 (fen : Nat) :
    check_55eb2ab81a46_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_55eb2ab81a46_39 99999, check_55eb2ab81a46_39 100000, check_55eb2ab81a46_39 1000000, check_55eb2ab81a46_39 1000001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十条　违反本条例第二十二条第二款规定的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，对单位处三千元以上三万元以下罚款；对个人处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_55eb2ab81a46_40 := inBand 300000 3000000
theorem rule_55eb2ab81a46_40 (fen : Nat) :
    check_55eb2ab81a46_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_55eb2ab81a46_40 299999, check_55eb2ab81a46_40 300000, check_55eb2ab81a46_40 3000000, check_55eb2ab81a46_40 3000001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十一条　违反本条例户外广告和标志标识管理规定的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，按照下列规定予以处罚：
（一）违反第二十三条规定擅自设置大型户外广告，处一千元以上五千元以下罚款；
（二）违反第二十四条第二款规定，处二百元以上二千元以下罚款；
（三）违反第二十五条第一款规定，处二百元以上一千元以下罚款。张贴、悬挂、刻画、涂写等内容中公布有通信工具号码的，由城市市容和环境卫生主管部门通知其限期接受处理，逾期不接受处理的，书面通知电信业务经营者；电信业务经营者应当按照法律规定和电信经营服务合同约定处理。
设置户外广告和标志标识不符合城市容貌标准的，由城市市容和环境卫生主管部门责令限期改正，逾期未改正的，依法拆除；违反规定张贴、悬挂、刻画、涂写，无法确定行为人的，由城市市容和环境卫生主管部门组织清理。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_55eb2ab81a46_41 := inBand 100000 500000
theorem rule_55eb2ab81a46_41 (fen : Nat) :
    check_55eb2ab81a46_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_55eb2ab81a46_41 99999, check_55eb2ab81a46_41 100000, check_55eb2ab81a46_41 500000, check_55eb2ab81a46_41 500001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十二条　违反本条例第二十六条第一款的规定，未按照规定建设环境卫生设施的，由城市市容和环境卫生主管部门责令建设单位限期改正，并处五千元以上一万元以下罚款。
违反本条例第二十六条第二款的规定，损坏环境卫生设施的，由城市市容和环境卫生主管部门责令恢复原状或者补建；拒不恢复原状或者补建的，按照重置价格赔偿损失，并处重置价格一倍以上三倍以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_55eb2ab81a46_42 := inBand 500000 1000000
theorem rule_55eb2ab81a46_42 (fen : Nat) :
    check_55eb2ab81a46_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_55eb2ab81a46_42 499999, check_55eb2ab81a46_42 500000, check_55eb2ab81a46_42 1000000, check_55eb2ab81a46_42 1000001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十三条　违反本条例第二十七条第一项规定的，由城市市容和环境卫生主管部门处二十元以上一百元以下罚款；
违反本条例第二十七条第二项至第五项规定的，由城市市容和环境卫生主管部门责令改正，处一百元以上二百元以下罚款；
违反本条例第二十七条第六项规定的，由城市市容和环境卫生主管部门责令限期改正，逾期未改正的，处二百元以上五百元以下罚款；
违反本条例第二十七条第七项规定的，由城市市容和环境卫生主管部门责令限期改正，逾期未改正的，对单位处五千元以上五万元以下罚款，对个人处二百元以下罚款；
违反本条例第二十七条第八项规定的，由城市市容和环境卫生主管部门责令限期改正，逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_55eb2ab81a46_43 := inBand 2000 10000
theorem rule_55eb2ab81a46_43 (fen : Nat) :
    check_55eb2ab81a46_43 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_55eb2ab81a46_43 1999, check_55eb2ab81a46_43 2000, check_55eb2ab81a46_43 10000, check_55eb2ab81a46_43 10001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十四条　违反本条例第二十九条第一项规定，未采取密闭或者其他措施防止物料遗撒的，由城市市容和环境卫生主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_55eb2ab81a46_44 := inBand 200000 2000000
theorem rule_55eb2ab81a46_44 (fen : Nat) :
    check_55eb2ab81a46_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_55eb2ab81a46_44 199999, check_55eb2ab81a46_44 200000, check_55eb2ab81a46_44 2000000, check_55eb2ab81a46_44 2000001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第四十五条　违反本条例第三十条第一款的规定，饲养家畜家禽影响市容和环境卫生的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，按照饲养数量处每只（头）五十元罚款。
违反本条例第三十条第二款的规定，不及时清除宠物粪便的，由城市市容和环境卫生主管部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_55eb2ab81a46_45 := inBand 5000 10000
theorem rule_55eb2ab81a46_45 (fen : Nat) :
    check_55eb2ab81a46_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_55eb2ab81a46_45 4999, check_55eb2ab81a46_45 5000, check_55eb2ab81a46_45 10000, check_55eb2ab81a46_45 10001) =
    (false, true, true, false) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第十条　禁止下列影响公共秩序的不文明行为：
（一）观看文艺演出、体育比赛、展览、电影，参加游园、集会、节庆等公共活动时，不服从现场管理；
（二）在医疗和教育场所大声喧哗、争吵谩骂；
（三）从建筑物、构筑物向外抛掷物品；
（四）携带犬只出户不使用牵引带等安全措施，遗弃宠物；
（五）法律、法规禁止的其他影响公共秩序的行为。
禁止行为 · 「禁止下列影响公共秩序的不文明行为：」
-/
def check_380079c54302_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_380079c54302_10 (x1 x2 x3 x4 x5 : Bool) :
    check_380079c54302_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_380079c54302_10, and_assoc]
example : (check_380079c54302_10 false false false false false, check_380079c54302_10 false false false false true, check_380079c54302_10 true false false false false) =
    (false, true, true) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第十一条　禁止下列影响公共环境的不文明行为：
（一）随地吐痰、便溺，乱泼脏水，乱扔烟头、果皮纸屑等废弃物；
（二）不分类投放生活垃圾；
（三）擅自在树木、建筑物、构筑物、公益广告牌以及其他设施上涂写、刻画，或者未经批准张挂广告和宣传品等；
（四）在禁止吸烟的场所（区域）吸烟；
（五）开展娱乐、健身、宣传等活动时，占用人行通道或者产生的噪音超过规定的排放标准；
（六）法律、法规禁止的其他影响公共环境的行为。
禁止行为 · 「禁止下列影响公共环境的不文明行为：」
-/
def check_380079c54302_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_380079c54302_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_380079c54302_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_380079c54302_11, and_assoc]
example : (check_380079c54302_11 false false false false false false, check_380079c54302_11 false false false false false true, check_380079c54302_11 true false false false false false) =
    (false, true, true) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第十三条　禁止下列影响社区生活的不文明行为：
（一）违规搭建建筑物、构筑物；
（二）在公共区域种植蔬菜等农作物、围合庭院、乱堆乱放和悬挂物品；
（三）擅自改变物业共用部位、共用设施设备用途；
（四）占用、阻塞、封闭疏散通道、安全出口、消防车通道；
（五）违规装修装饰影响他人工作、生活；
（六）违规在城市建成区内饲养家禽家畜；
（七）法律、法规禁止的其他影响社区生活的行为。
禁止行为 · 「禁止下列影响社区生活的不文明行为：」
-/
def check_380079c54302_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_380079c54302_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_380079c54302_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_380079c54302_13, and_assoc]
example : (check_380079c54302_13 false false false false false false false, check_380079c54302_13 false false false false false false true, check_380079c54302_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第十四条　禁止下列损害生态环境的不文明行为：
（一）向河流、水库、湖泊、湿地、地热水等水体排放污水，倾倒工业废渣、城镇垃圾和其他废弃物；
（二）在城市建成区露天燃用煤炭、木柴等加工食品；
（三）在禁止区域内露天焚烧垃圾、秸秆、落叶、杂草、塑料以及其他产生大气污染的物质；
（四）非法猎捕、交易、运输、食用野生动物，非法采挖、交易、运输、食用野生植物；
（五）违法燃放烟花爆竹；
（六）法律、法规禁止的其他损害生态环境的行为。
禁止行为 · 「禁止下列损害生态环境的不文明行为：」
-/
def check_380079c54302_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_380079c54302_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_380079c54302_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_380079c54302_14, and_assoc]
example : (check_380079c54302_14 false false false false false false, check_380079c54302_14 false false false false false true, check_380079c54302_14 true false false false false false) =
    (false, true, true) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第十六条　禁止下列不文明的经营行为：
（一）向未成年人销售烟酒；
（二）出售过期、变质、伪劣食品、药品；
（三）通过电话、短信等方式向不特定人发送商业信息，干扰他人正常生活；
（四）擅自在城市道路进行商业广告巡游宣传；
（五）营运车辆在公共场所高声揽客或者强行载客；
（六）法律、法规禁止的其他不文明经营的行为。
禁止行为 · 「禁止下列不文明的经营行为：」
-/
def check_380079c54302_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_380079c54302_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_380079c54302_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_380079c54302_16, and_assoc]
example : (check_380079c54302_16 false false false false false false, check_380079c54302_16 false false false false false true, check_380079c54302_16 true false false false false false) =
    (false, true, true) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第十一条　保护区内禁止有下列行为：
(一)建设化工、电镀、皮革、造纸、制浆、冶炼、放射性、印染、染料、炼焦、炼油及其他有污染的企业；
(二)设置垃圾、有毒有害物品堆放场和转运站；
(三)利用渗坑、渗井、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。
禁止行为 · 「保护区内禁止有下列行为：」
-/
def check_5d64c4002b64_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5d64c4002b64_11 (x1 x2 x3 : Bool) :
    check_5d64c4002b64_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5d64c4002b64_11, and_assoc]
example : (check_5d64c4002b64_11 false false false, check_5d64c4002b64_11 false false true, check_5d64c4002b64_11 true false false) =
    (false, true, true) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第十三条　在采补平衡水源地保护区内，除第十一条规定外，禁止下列行为：
(一)破坏水源林、护岸林以及与水源保护相关植被的活动；
(二)新建、改建、扩建与供水设施和保护水源无关的建设项目；
(三)设置排污口，或者向水体排放污水；
(四)从事种植、放养畜禽、网箱养殖、游泳、垂钓或者其他可能污染水体的活动；
(五)非法开垦、开矿、采石、挖沙、取土、占地；
(六)对河流进行截流、改向、填堵或者其他改变。
禁止行为 · 「在采补平衡水源地保护区内，除第十一条规定外，禁止下列行为：」
-/
def check_5d64c4002b64_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5d64c4002b64_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5d64c4002b64_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5d64c4002b64_13, and_assoc]
example : (check_5d64c4002b64_13 false false false false false false, check_5d64c4002b64_13 false false false false false true, check_5d64c4002b64_13 true false false false false false) =
    (false, true, true) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第二十九条　违反本条例规定，有下列行为之一的，由明月山管委会水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销取水许可证：
(一)未经批准擅自取水的；
(二)未依照批准的取水许可规定条件取水的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5d64c4002b64_29 := inBand 2000000 10000000
theorem rule_5d64c4002b64_29 (fen : Nat) :
    check_5d64c4002b64_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5d64c4002b64_29 1999999, check_5d64c4002b64_29 2000000, check_5d64c4002b64_29 10000000, check_5d64c4002b64_29 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第三十一条　未安装计量设施的，由明月山管委会水行政主管部门责令限期安装，按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，并处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
计量设施不合格或者运行不正常的，由明月山管委会水行政主管部门责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准征收水资源费，可以处二千元以上一万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5d64c4002b64_31 := inBand 500000 2000000
theorem rule_5d64c4002b64_31 (fen : Nat) :
    check_5d64c4002b64_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5d64c4002b64_31 499999, check_5d64c4002b64_31 500000, check_5d64c4002b64_31 2000000, check_5d64c4002b64_31 2000001) =
    (false, true, true, false) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第三十二条　开采温汤地热水资源造成地质环境破坏未进行恢复治理或者治理未达到规定标准的，由明月山管委会国土资源主管部门责令限期治理；逾期不治理，经催告仍不治理或者治理仍未达到规定标准的，处十万元以上三十万元以下的罚款，并由明月山管委会国土资源主管部门组织治理，恢复治理费用由采矿权人全额承担。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_5d64c4002b64_32 := inBand 10000000 30000000
theorem rule_5d64c4002b64_32 (fen : Nat) :
    check_5d64c4002b64_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_5d64c4002b64_32 9999999, check_5d64c4002b64_32 10000000, check_5d64c4002b64_32 30000000, check_5d64c4002b64_32 30000001) =
    (false, true, true, false) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第三十五条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_5d64c4002b64_35 := reached 20180901
theorem rule_5d64c4002b64_35 (d : Nat) (h : check_5d64c4002b64_35 d) (later : Nat) (le : d ≤ later) :
    check_5d64c4002b64_35 later := reached_later h le
example : ¬ check_5d64c4002b64_35 20180831 ∧ check_5d64c4002b64_35 20180901 := by
  unfold check_5d64c4002b64_35 reached
  decide

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_1657d9fc1d42_32 := reached 20250501
theorem rule_1657d9fc1d42_32 (d : Nat) (h : check_1657d9fc1d42_32 d) (later : Nat) (le : d ≤ later) :
    check_1657d9fc1d42_32 later := reached_later h le
example : ¬ check_1657d9fc1d42_32 20250430 ∧ check_1657d9fc1d42_32 20250501 := by
  unfold check_1657d9fc1d42_32 reached
  decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第四十二条　生活垃圾分类投放的单位和个人违反本条例第二十一条规定，未按照要求将生活垃圾投入对应容器的，由城市管理主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_7f6cc3eec192_42 := inBand 5000000 50000000
theorem rule_7f6cc3eec192_42 (fen : Nat) :
    check_7f6cc3eec192_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7f6cc3eec192_42 4999999, check_7f6cc3eec192_42 5000000, check_7f6cc3eec192_42 50000000, check_7f6cc3eec192_42 50000001) =
    (false, true, true, false) := by decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第四十四条　生活垃圾分类收集、运输单位违反本条例第二十七条规定的，由城市管理主管部门限期责令改正；逾期未改正的，按照下列规定处罚：
（一）未按照要求收集、运输生活垃圾的，处五千元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；
（二）收集、运输车辆未保持密闭的，处二千元以上二万元以下罚款；
（三）随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液的，处五万元以上五十万元以下罚款；
（四）未建立或者伪造管理台账的，处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
生活垃圾分类收集、运输单位违反本条例第二十八条第一款、第二十九条第一款规定，混合收集、运输生活垃圾的，由城市管理主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7f6cc3eec192_44 := inBand 200000 2000000
theorem rule_7f6cc3eec192_44 (fen : Nat) :
    check_7f6cc3eec192_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7f6cc3eec192_44 199999, check_7f6cc3eec192_44 200000, check_7f6cc3eec192_44 2000000, check_7f6cc3eec192_44 2000001) =
    (false, true, true, false) := by decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第四十五条　生活垃圾分类处置单位违反本条例第三十三条第一项、第二项规定的，由城市管理主管部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
生活垃圾分类处置单位擅自关闭、闲置或者拆除生活垃圾处置设施、场所的，由城市管理主管部门责令改正，处十万元以上一百万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_7f6cc3eec192_45 := inBand 3000000 10000000
theorem rule_7f6cc3eec192_45 (fen : Nat) :
    check_7f6cc3eec192_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_7f6cc3eec192_45 2999999, check_7f6cc3eec192_45 3000000, check_7f6cc3eec192_45 10000000, check_7f6cc3eec192_45 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第三十一条　列入常务委员会会议议程的法规案，由有关的专门委员会进行审议或者常务委员会工作机构进行审查，提出意见，印发常务委员会会议。审议或者审查意见，应当包括制定该法规的必要性，法规草案的合法性、可行性，并对法规草案提出具体修改意见。
有关的专门委员会审议或者常务委员会工作机构审查法规案时，可以邀请其他专门委员会或者常务委员会其他工作机构的人员列席会议，发表意见。根据需要，可以要求有关机关、组织的负责人到会说明情况。
有关的专门委员会、常务委员会工作机构应当在常务委员会会议第一次审议结束后十个工作日内，将初审意见报告以及其他与法规案有关的材料移送常务委员会法制工作机构。
工作日数余量 · 「十个工作日内」
-/
def check_c51bdda93d44_31 := remaining .workday 10
theorem rule_c51bdda93d44_31 (used : Nat) :
    (∃ r : Int, check_c51bdda93d44_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c51bdda93d44_31 .workday 9, check_c51bdda93d44_31 .workday 10, check_c51bdda93d44_31 .workday 11, check_c51bdda93d44_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文
第三十九条　违反本条例规定，有下列行为之一的，由宜春明月山管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在宜春明月山景区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在宜春明月山景区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在宜春明月山核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物的。
市人民政府及其有关主管部门、宜春明月山管委会批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_18a097ee3813_39 := inBand 50000000 100000000
theorem rule_18a097ee3813_39 (fen : Nat) :
    check_18a097ee3813_39 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_18a097ee3813_39 49999999, check_18a097ee3813_39 50000000, check_18a097ee3813_39 100000000, check_18a097ee3813_39 100000001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文
第四十条　违反本条例第二十五条第十项规定，开展攀岩、滑翔等高风险运动危及风景名胜资源或者他人人身安全的，由宜春明月山管委会责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_18a097ee3813_40 := inBand 20000 200000
theorem rule_18a097ee3813_40 (fen : Nat) :
    check_18a097ee3813_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_18a097ee3813_40 19999, check_18a097ee3813_40 20000, check_18a097ee3813_40 200000, check_18a097ee3813_40 200001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文
第四十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_18a097ee3813_42 := reached 20220101
theorem rule_18a097ee3813_42 (d : Nat) (h : check_18a097ee3813_42 d) (later : Nat) (le : d ≤ later) :
    check_18a097ee3813_42 later := reached_later h le
example : ¬ check_18a097ee3813_42 20211231 ∧ check_18a097ee3813_42 20220101 := by
  unfold check_18a097ee3813_42 reached
  decide

end LocalLaw.Supplement
