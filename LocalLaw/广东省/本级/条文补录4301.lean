import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第十条（节选）　专业技术人员在继续教育中享有下列权利：（一）接受继续教育期间依照法律法规规定享受在岗人员的同等工资、福利待遇；（二）对继续教育工作提出意见和建议；（三）对侵害其接受继续教育权利的行为提出投诉；（四）法律法规规定的其他权利。
逐项权利核对
-/
def check_b2edb1bc5388_10 : Rule := ⟨.right, "专业技术人员在继续教育中享有下列权利：", ["接受继续教育期间依照法律法规规定享受在岗人员的同等工资、福利待遇", "对继续教育工作提出意见和建议", "对侵害其接受继续教育权利的行为提出投诉", "法律法规规定的其他权利"]⟩
theorem rule_b2edb1bc5388_10 (e : Evidence) (k : Nat) (s : String) (h : check_b2edb1bc5388_10.items[k]? = some s) :
    (review check_b2edb1bc5388_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b2edb1bc5388_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b2edb1bc5388_10 e k s h, applicable check_b2edb1bc5388_10 e k s h⟩
example : probes check_b2edb1bc5388_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十一条（节选）　人力资源和社会保障主管部门应当建立健全继续教育公共服务体系，提供下列公共服务：（一）制定并发布本地区继续教育政策，统筹协调指导继续教育工作；（二）制定或者发布继续教育公需科目指南；（三）整合继续教育资源，建设继续教育公共信息综合服务平台，组织建设继续教育师资库、教材库、项目库，为社会提供服务；（四）围绕国家和省重大战略，组织实施继续教育专项工程；（五）促进发展远程继续教育；（六）支持欠发达地区继续教育，促进继续教育均衡发展；（七）其他方式的继续教育公共服务。
逐项履行核对
-/
def check_b2edb1bc5388_21 : Rule := ⟨.duty, "人力资源和社会保障主管部门应当建立健全继续教育公共服务体系，提供下列公共服务：", ["制定并发布本地区继续教育政策，统筹协调指导继续教育工作", "制定或者发布继续教育公需科目指南", "整合继续教育资源，建设继续教育公共信息综合服务平台，组织建设继续教育师资库、教材库、项目库，为社会提供服务", "围绕国家和省重大战略，组织实施继续教育专项工程", "促进发展远程继续教育", "支持欠发达地区继续教育，促进继续教育均衡发展", "其他方式的继续教育公共服务"]⟩
theorem rule_b2edb1bc5388_21 (e : Evidence) (k : Nat) (s : String) (h : check_b2edb1bc5388_21.items[k]? = some s) :
    (review check_b2edb1bc5388_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b2edb1bc5388_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b2edb1bc5388_21 e k s h, applicable check_b2edb1bc5388_21 e k s h⟩
example : probes check_b2edb1bc5388_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十二条（节选）　有关行政部门、行业组织应当为继续教育提供下列公共服务：（一）制定并发布本系统、本行业继续教育规划；（二）制定或者发布专业科目指南；（三）建设本系统、本行业继续教育网络平台，开发继续教育资源，为本系统、本行业专业技术人员继续教育提供网络平台服务；（四）组织举办学术研讨会、技术交流会、新理论讲座等各类继续教育公益活动；（五）其他方式的继续教育公共服务。
逐项履行核对
-/
def check_b2edb1bc5388_22 : Rule := ⟨.duty, "有关行政部门、行业组织应当为继续教育提供下列公共服务：", ["制定并发布本系统、本行业继续教育规划", "制定或者发布专业科目指南", "建设本系统、本行业继续教育网络平台，开发继续教育资源，为本系统、本行业专业技术人员继续教育提供网络平台服务", "组织举办学术研讨会、技术交流会、新理论讲座等各类继续教育公益活动", "其他方式的继续教育公共服务"]⟩
theorem rule_b2edb1bc5388_22 (e : Evidence) (k : Nat) (s : String) (h : check_b2edb1bc5388_22.items[k]? = some s) :
    (review check_b2edb1bc5388_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b2edb1bc5388_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b2edb1bc5388_22 e k s h, applicable check_b2edb1bc5388_22 e k s h⟩
example : probes check_b2edb1bc5388_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十条（节选）　专利行政部门处理专利侵权纠纷案件，可以采取下列措施：（一）对当事人的生产经营场所实施现场勘验检查；（二）询问当事人或者有关人员，调查与案件有关的情况；（三）查阅、复制与案件有关的合同、发票、账簿、计算机数据以及其他有关资料；（四）检查与案件有关的物品，抽样取证；（五）在证据材料可能灭失或者可能转移的情况下，经本部门负责人批准，可以先行登记保存。
逐项权限核对
-/
def check_507b1c70ffe5_30 : Rule := ⟨.option, "专利行政部门处理专利侵权纠纷案件，可以采取下列措施：", ["对当事人的生产经营场所实施现场勘验检查", "询问当事人或者有关人员，调查与案件有关的情况", "查阅、复制与案件有关的合同、发票、账簿、计算机数据以及其他有关资料", "检查与案件有关的物品，抽样取证", "在证据材料可能灭失或者可能转移的情况下，经本部门负责人批准，可以先行登记保存"]⟩
theorem rule_507b1c70ffe5_30 (e : Evidence) (k : Nat) (s : String) (h : check_507b1c70ffe5_30.items[k]? = some s) :
    (review check_507b1c70ffe5_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_507b1c70ffe5_30 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_507b1c70ffe5_30 e k s h, applicable check_507b1c70ffe5_30 e k s h⟩
example : probes check_507b1c70ffe5_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十三条（节选）　专利行政部门可以采用下列方式处理专利侵权纠纷案件：（一）经调解达成协议的，制作调解书；（二）构成侵犯专利权的，作出责令停止侵权行为的决定；（三）不构成侵犯专利权的，作出驳回请求的决定；（四）专利权被宣告无效的，或者请求人撤回请求，经专利行政部门审查同意的，作出撤销案件的决定。
逐项权限核对
-/
def check_507b1c70ffe5_33 : Rule := ⟨.option, "专利行政部门可以采用下列方式处理专利侵权纠纷案件：", ["经调解达成协议的，制作调解书", "构成侵犯专利权的，作出责令停止侵权行为的决定", "不构成侵犯专利权的，作出驳回请求的决定", "专利权被宣告无效的，或者请求人撤回请求，经专利行政部门审查同意的，作出撤销案件的决定"]⟩
theorem rule_507b1c70ffe5_33 (e : Evidence) (k : Nat) (s : String) (h : check_507b1c70ffe5_33.items[k]? = some s) :
    (review check_507b1c70ffe5_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_507b1c70ffe5_33 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_507b1c70ffe5_33 e k s h, applicable check_507b1c70ffe5_33 e k s h⟩
example : probes check_507b1c70ffe5_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十六条（节选）　乡镇人民代表大会代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律规定的其他权利。
逐项权利核对
-/
def check_771f7932214d_36 : Rule := ⟨.right, "乡镇人民代表大会代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_771f7932214d_36 (e : Evidence) (k : Nat) (s : String) (h : check_771f7932214d_36.items[k]? = some s) :
    (review check_771f7932214d_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_771f7932214d_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_771f7932214d_36 e k s h, applicable check_771f7932214d_36 e k s h⟩
example : probes check_771f7932214d_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十三条（节选）　行政机关不得有下列侵害企业和企业经营者合法权益的行为：（一）违法罚款，或者当场收缴罚款时不出具省财政部门统一制发的罚款收据；（二）违法没收财物，或者没收财物不出具法定部门统一制发的专用单据；（三）违法责令停产停业，或者无法定事由限制企业的生产经营活动；（四）违法暂扣或者吊销许可证、执照；（五）其他违反法律、法规规定的行为。
逐项禁令核对
-/
def check_ee848b5b04cf_23 : Rule := ⟨.prohibition, "行政机关不得有下列侵害企业和企业经营者合法权益的行为：", ["违法罚款，或者当场收缴罚款时不出具省财政部门统一制发的罚款收据", "违法没收财物，或者没收财物不出具法定部门统一制发的专用单据", "违法责令停产停业，或者无法定事由限制企业的生产经营活动", "违法暂扣或者吊销许可证、执照", "其他违反法律、法规规定的行为"]⟩
theorem rule_ee848b5b04cf_23 (e : Evidence) (k : Nat) (s : String) (h : check_ee848b5b04cf_23.items[k]? = some s) :
    (review check_ee848b5b04cf_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee848b5b04cf_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ee848b5b04cf_23 e k s h, applicable check_ee848b5b04cf_23 e k s h⟩
example : probes check_ee848b5b04cf_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第二十五条（节选）　用户享有下列权利：（一）了解用电的制度、程序和收费项目、标准、方式；（二）依法向供电企业申请新装用电、临时用电、增加用电容量、变更用电和终止用电，并获得回复；（三）使用安全、连续和符合国家标准或者电力行业标准的电能；（四）向供电企业查询其用电量、电费、电价和用电计量装置记录等用电信息；（五）故障报修后获得及时处理；（六）自主选择受电设施建设的设计、施工、监理和设备材料供应单位；（七）对供电服务提出异议及投诉；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_ee428110763c_25 : Rule := ⟨.right, "用户享有下列权利：", ["了解用电的制度、程序和收费项目、标准、方式", "依法向供电企业申请新装用电、临时用电、增加用电容量、变更用电和终止用电，并获得回复", "使用安全、连续和符合国家标准或者电力行业标准的电能", "向供电企业查询其用电量、电费、电价和用电计量装置记录等用电信息", "故障报修后获得及时处理", "自主选择受电设施建设的设计、施工、监理和设备材料供应单位", "对供电服务提出异议及投诉", "法律、法规规定的其他权利"]⟩
theorem rule_ee428110763c_25 (e : Evidence) (k : Nat) (s : String) (h : check_ee428110763c_25.items[k]? = some s) :
    (review check_ee428110763c_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee428110763c_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ee428110763c_25 e k s h, applicable check_ee428110763c_25 e k s h⟩
example : probes check_ee428110763c_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第九条（节选）　省海上搜救中心可以采取下列方式与港澳搜救机构开展粤港澳大湾区海上搜救合作：（一）直接派出搜救力量参与搜救行动；（二）派出专家提供技术支持；（三）提供相关信息；（四）提供紧缺设备和物资；（五）商定的其他合作方式。
逐项权限核对
-/
def check_336f6937fc80_9 : Rule := ⟨.option, "省海上搜救中心可以采取下列方式与港澳搜救机构开展粤港澳大湾区海上搜救合作：", ["直接派出搜救力量参与搜救行动", "派出专家提供技术支持", "提供相关信息", "提供紧缺设备和物资", "商定的其他合作方式"]⟩
theorem rule_336f6937fc80_9 (e : Evidence) (k : Nat) (s : String) (h : check_336f6937fc80_9.items[k]? = some s) :
    (review check_336f6937fc80_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_336f6937fc80_9 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_336f6937fc80_9 e k s h, applicable check_336f6937fc80_9 e k s h⟩
example : probes check_336f6937fc80_9 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第四条（节选）　省和粤港澳大湾区内地九市消费者委员会应当结合实际，与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会联动开展下列跨境交流合作活动：（一）联合编制粤港澳大湾区消费者权益保护规范；（二）联合举办消费维权合作会议；（三）联合开展消费维权业务培训；（四）联合开展消费调查；（五）联合开展商品和服务比较试验；（六）联合开展消费教育；（七）联合开展消费普法宣传和维权引导；（八）联合发布消费提示警示；（九）联合处理跨境消费投诉；（十）其他跨境交流合作活动。
逐项履行核对
-/
def check_d5a8fe351d7d_4 : Rule := ⟨.duty, "省和粤港澳大湾区内地九市消费者委员会应当结合实际，与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会联动开展下列跨境交流合作活动：", ["联合编制粤港澳大湾区消费者权益保护规范", "联合举办消费维权合作会议", "联合开展消费维权业务培训", "联合开展消费调查", "联合开展商品和服务比较试验", "联合开展消费教育", "联合开展消费普法宣传和维权引导", "联合发布消费提示警示", "联合处理跨境消费投诉", "其他跨境交流合作活动"]⟩
theorem rule_d5a8fe351d7d_4 (e : Evidence) (k : Nat) (s : String) (h : check_d5a8fe351d7d_4.items[k]? = some s) :
    (review check_d5a8fe351d7d_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d5a8fe351d7d_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d5a8fe351d7d_4 e k s h, applicable check_d5a8fe351d7d_4 e k s h⟩
example : probes check_d5a8fe351d7d_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第三十一条（节选）　县级以上人民政府及有关部门可以依法采取下列措施支持制造业高质量发展：（一）利用风险补偿、政府性融资担保等激励措施，鼓励金融机构提高对制造业贷款投放比重，加强对制造业企业和重点项目的中长期贷款支持，加大首次贷款、普惠小微贷款、绿色贷款、融资租赁等支持力度；（二）鼓励发展产业链与供应链金融模式，促进产业链与供应链内信用资源流转，支持制造业企业资金融通需求；（三）加大制造业领域的债券融资服务力度，增强结构性货币政策工具等对制造业发展的支持；（四）培育发展知识产权等无形资产专业评估市场，支持制造业企业以知识产权、应收账款、股权等资产融资；（五）鼓励保险机构提供保险资金支持、融资增信、风险保障等金融服务；（六）建立与交易所、区域性股权交易市场的联动机制，推动符合条件的制造业企业上市、挂牌、发债。
逐项权限核对
-/
def check_6c2d48c4bdde_31 : Rule := ⟨.option, "县级以上人民政府及有关部门可以依法采取下列措施支持制造业高质量发展：", ["利用风险补偿、政府性融资担保等激励措施，鼓励金融机构提高对制造业贷款投放比重，加强对制造业企业和重点项目的中长期贷款支持，加大首次贷款、普惠小微贷款、绿色贷款、融资租赁等支持力度", "鼓励发展产业链与供应链金融模式，促进产业链与供应链内信用资源流转，支持制造业企业资金融通需求", "加大制造业领域的债券融资服务力度，增强结构性货币政策工具等对制造业发展的支持", "培育发展知识产权等无形资产专业评估市场，支持制造业企业以知识产权、应收账款、股权等资产融资", "鼓励保险机构提供保险资金支持、融资增信、风险保障等金融服务", "建立与交易所、区域性股权交易市场的联动机制，推动符合条件的制造业企业上市、挂牌、发债"]⟩
theorem rule_6c2d48c4bdde_31 (e : Evidence) (k : Nat) (s : String) (h : check_6c2d48c4bdde_31.items[k]? = some s) :
    (review check_6c2d48c4bdde_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6c2d48c4bdde_31 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_6c2d48c4bdde_31 e k s h, applicable check_6c2d48c4bdde_31 e k s h⟩
example : probes check_6c2d48c4bdde_31 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第四十条（节选）　人力资源社会保障行政部门依法实施劳动保障监察，有权采取下列调查、检查措施：（一）进入用人单位的劳动场所实地调查、检查；（二）就调查、检查事项询问有关人员；（三）要求相关单位或者个人提供与调查、检查事项相关的文件资料或者证据材料，必要时可以发出询问通知书；（四）查阅本条例规定的台账等有关资料，采取记录、录音、录像、照像或者复制等方式收集有关情况和资料；（五）在证据可能被伪造、变造、损毁、灭失或者事后难以取得的情况下，可以采取证据登记保存措施；（六）委托会计师事务所对用人单位工资支付等进行审计；（七）委托专门的鉴定机构对专门性问题进行鉴定；（八）法律、法规和规章规定的其他调查、检查措施。
逐项权利核对
-/
def check_65bb8addd3c0_40 : Rule := ⟨.right, "人力资源社会保障行政部门依法实施劳动保障监察，有权采取下列调查、检查措施：", ["进入用人单位的劳动场所实地调查、检查", "就调查、检查事项询问有关人员", "要求相关单位或者个人提供与调查、检查事项相关的文件资料或者证据材料，必要时可以发出询问通知书", "查阅本条例规定的台账等有关资料，采取记录、录音、录像、照像或者复制等方式收集有关情况和资料", "在证据可能被伪造、变造、损毁、灭失或者事后难以取得的情况下，可以采取证据登记保存措施", "委托会计师事务所对用人单位工资支付等进行审计", "委托专门的鉴定机构对专门性问题进行鉴定", "法律、法规和规章规定的其他调查、检查措施"]⟩
theorem rule_65bb8addd3c0_40 (e : Evidence) (k : Nat) (s : String) (h : check_65bb8addd3c0_40.items[k]? = some s) :
    (review check_65bb8addd3c0_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_65bb8addd3c0_40 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_65bb8addd3c0_40 e k s h, applicable check_65bb8addd3c0_40 e k s h⟩
example : probes check_65bb8addd3c0_40 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第三十八条（节选）　县级以上人民政府化妆品监督管理部门对化妆品生产经营者实施监督检查，可以依法采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的化妆品及其原料进行抽样检验；（三）查阅、复制有关合同、票据、账簿、记录以及其他有关资料，依法进行录音、拍照和摄像；（四）查封、扣押有证据证明危害人体健康的化妆品以及有关证据材料，违法使用的化妆品原料、半成品、直接接触化妆品的容器和包装材料等相关物品，以及用于违法生产经营或者被污染的工具、设备；（五）查封违法从事化妆品生产经营活动的场所。
逐项权限核对
-/
def check_da649505dfcc_38 : Rule := ⟨.option, "县级以上人民政府化妆品监督管理部门对化妆品生产经营者实施监督检查，可以依法采取下列措施：", ["进入生产经营场所实施现场检查", "对生产经营的化妆品及其原料进行抽样检验", "查阅、复制有关合同、票据、账簿、记录以及其他有关资料，依法进行录音、拍照和摄像", "查封、扣押有证据证明危害人体健康的化妆品以及有关证据材料，违法使用的化妆品原料、半成品、直接接触化妆品的容器和包装材料等相关物品，以及用于违法生产经营或者被污染的工具、设备", "查封违法从事化妆品生产经营活动的场所"]⟩
theorem rule_da649505dfcc_38 (e : Evidence) (k : Nat) (s : String) (h : check_da649505dfcc_38.items[k]? = some s) :
    (review check_da649505dfcc_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_da649505dfcc_38 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_da649505dfcc_38 e k s h, applicable check_da649505dfcc_38 e k s h⟩
example : probes check_da649505dfcc_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第九条（节选）　县级以上人民政府及有关部门应当加强走私风险预防、排查、评估和整改，做好下列工作：（一）建立健全基层预防走私工作机制，将反走私综合治理工作纳入网格化管理，保障巡防工作力量，加强对辖区内口岸、港口、码头、堤岸以及其他容易发生走私等违法犯罪活动的区域或者场所的排查，落实巡防责任；（二）在容易发生走私等违法犯罪活动的区域或者场所设置视频监控、反走私宣传栏、警示牌、物理防护等设施，在辖区海域设置光电雷达等监测设施，视频监控、光电雷达等设施应当与反走私技术平台逐步联网；（三）加强信息化建设，利用物联网、大数据、人工智能等技术，提高反走私工作的智能化水平；（四）加强对船舶修造、车辆改装、燃油供应、交通物流、冷库保管、跨境贸易等重点单位的监督管理，督促其落实反走私防控措施；（五）建立进出口产品信息化追溯体系，加强走私相对集中的货物、物品及其关键原料、设备流向的分析监测；（六）加强对口岸、港口、码头附近区域和周边商铺、集散市场、快递网点、仓库等重点场所，以及跨境机动车、船艇运营和驾驶、赴境外劳务、跨境派驻人员等高频进出关境群体的反走私宣传及重点提示。
逐项履行核对
-/
def check_88046a98248f_9 : Rule := ⟨.duty, "县级以上人民政府及有关部门应当加强走私风险预防、排查、评估和整改，做好下列工作：", ["建立健全基层预防走私工作机制，将反走私综合治理工作纳入网格化管理，保障巡防工作力量，加强对辖区内口岸、港口、码头、堤岸以及其他容易发生走私等违法犯罪活动的区域或者场所的排查，落实巡防责任", "在容易发生走私等违法犯罪活动的区域或者场所设置视频监控、反走私宣传栏、警示牌、物理防护等设施，在辖区海域设置光电雷达等监测设施，视频监控、光电雷达等设施应当与反走私技术平台逐步联网", "加强信息化建设，利用物联网、大数据、人工智能等技术，提高反走私工作的智能化水平", "加强对船舶修造、车辆改装、燃油供应、交通物流、冷库保管、跨境贸易等重点单位的监督管理，督促其落实反走私防控措施", "建立进出口产品信息化追溯体系，加强走私相对集中的货物、物品及其关键原料、设备流向的分析监测", "加强对口岸、港口、码头附近区域和周边商铺、集散市场、快递网点、仓库等重点场所，以及跨境机动车、船艇运营和驾驶、赴境外劳务、跨境派驻人员等高频进出关境群体的反走私宣传及重点提示"]⟩
theorem rule_88046a98248f_9 (e : Evidence) (k : Nat) (s : String) (h : check_88046a98248f_9.items[k]? = some s) :
    (review check_88046a98248f_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88046a98248f_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_88046a98248f_9 e k s h, applicable check_88046a98248f_9 e k s h⟩
example : probes check_88046a98248f_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十七条（节选）　经营者享有下列权利：（一）提出开业、变更、歇业、注销等申请；（二）在经依法登记的经营范围内依法自主经营；（三）拒绝法律、法规和省人民政府规定之外的收费和各种形式的摊派；（四）法律、法规赋予的其他权利。
逐项权利核对
-/
def check_a240eddbb710_17 : Rule := ⟨.right, "经营者享有下列权利：", ["提出开业、变更、歇业、注销等申请", "在经依法登记的经营范围内依法自主经营", "拒绝法律、法规和省人民政府规定之外的收费和各种形式的摊派", "法律、法规赋予的其他权利"]⟩
theorem rule_a240eddbb710_17 (e : Evidence) (k : Nat) (s : String) (h : check_a240eddbb710_17.items[k]? = some s) :
    (review check_a240eddbb710_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a240eddbb710_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a240eddbb710_17 e k s h, applicable check_a240eddbb710_17 e k s h⟩
example : probes check_a240eddbb710_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十二条（节选）　学校履行下列安全管理和教育职责：（一）建立学校安全管理工作责任制；（二）明确负责安全管理工作的机构和人员，确定岗位安全管理责任；（三）开展学校安全宣传、教育和培训；（四）进行学校日常安全管理，开展校园安全隐患排查、整改工作；（五）建立突发事件应急机制，依法处置学校突发安全事件；（六）建立学校安全事故调查处理机制，落实责任追究制度；（七）法律、法规规定的其他职责。
逐项分工核对
-/
def check_1f6be3fb7d81_12 : Rule := ⟨.responsibility, "学校履行下列安全管理和教育职责：", ["建立学校安全管理工作责任制", "明确负责安全管理工作的机构和人员，确定岗位安全管理责任", "开展学校安全宣传、教育和培训", "进行学校日常安全管理，开展校园安全隐患排查、整改工作", "建立突发事件应急机制，依法处置学校突发安全事件", "建立学校安全事故调查处理机制，落实责任追究制度", "法律、法规规定的其他职责"]⟩
theorem rule_1f6be3fb7d81_12 (e : Evidence) (k : Nat) (s : String) (h : check_1f6be3fb7d81_12.items[k]? = some s) :
    (review check_1f6be3fb7d81_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1f6be3fb7d81_12 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_1f6be3fb7d81_12 e k s h, applicable check_1f6be3fb7d81_12 e k s h⟩
example : probes check_1f6be3fb7d81_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十一条（节选）　人民调解员应当由具备下列条件的成年公民担任：（一）公道正派，群众认可，热心人民调解工作；（二）具有一定文化水平、政策水平和法律知识；（三）熟悉社情民意，善于做群众工作。
逐项履行核对
-/
def check_7bba3c8420ee_21 : Rule := ⟨.duty, "人民调解员应当由具备下列条件的成年公民担任：", ["公道正派，群众认可，热心人民调解工作", "具有一定文化水平、政策水平和法律知识", "熟悉社情民意，善于做群众工作"]⟩
theorem rule_7bba3c8420ee_21 (e : Evidence) (k : Nat) (s : String) (h : check_7bba3c8420ee_21.items[k]? = some s) :
    (review check_7bba3c8420ee_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7bba3c8420ee_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7bba3c8420ee_21 e k s h, applicable check_7bba3c8420ee_21 e k s h⟩
example : probes check_7bba3c8420ee_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十四条（节选）　人民调解员从事人民调解工作，享有下列权利：（一）根据调解工作需要，调查核实纠纷情况和证据材料；（二）批评、制止扰乱调解秩序的行为；（三）向有关单位提出调解工作意见和建议；（四）依照规定获得报酬或者工作补贴；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_7bba3c8420ee_24 : Rule := ⟨.right, "人民调解员从事人民调解工作，享有下列权利：", ["根据调解工作需要，调查核实纠纷情况和证据材料", "批评、制止扰乱调解秩序的行为", "向有关单位提出调解工作意见和建议", "依照规定获得报酬或者工作补贴", "法律、法规规定的其他权利"]⟩
theorem rule_7bba3c8420ee_24 (e : Evidence) (k : Nat) (s : String) (h : check_7bba3c8420ee_24.items[k]? = some s) :
    (review check_7bba3c8420ee_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7bba3c8420ee_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7bba3c8420ee_24 e k s h, applicable check_7bba3c8420ee_24 e k s h⟩
example : probes check_7bba3c8420ee_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第九条（节选）　经营者不得有下列哄抬价格的行为：（一）捏造、散布涨价信息，导致价格大幅度上涨；（二）囤积居奇，导致商品供不应求而出现价格大幅度上涨；（三）利用自然灾害、突发公共安全事件，在一些地区或行业大幅度提高价格。
逐项禁令核对
-/
def check_a286ee24b324_9 : Rule := ⟨.prohibition, "经营者不得有下列哄抬价格的行为：", ["捏造、散布涨价信息，导致价格大幅度上涨", "囤积居奇，导致商品供不应求而出现价格大幅度上涨", "利用自然灾害、突发公共安全事件，在一些地区或行业大幅度提高价格"]⟩
theorem rule_a286ee24b324_9 (e : Evidence) (k : Nat) (s : String) (h : check_a286ee24b324_9.items[k]? = some s) :
    (review check_a286ee24b324_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a286ee24b324_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a286ee24b324_9 e k s h, applicable check_a286ee24b324_9 e k s h⟩
example : probes check_a286ee24b324_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十七条（节选）　县级以上人民政府应当建立健全城乡公共就业服务体系，设立公共就业服务机构，完善街道（乡镇）、社区公共就业服务，为劳动者免费提供下列服务：（一）就业政策法规咨询；（二）职业供求信息、市场工资指导价位信息和职业培训信息发布；（三）职业指导和职业介绍；（四）公益性岗位信息发布；（五）就业困难人员就业援助；（六）办理就业登记、失业登记等事务；（七）其他公共就业服务。
逐项履行核对
-/
def check_2445601d2c54_27 : Rule := ⟨.duty, "县级以上人民政府应当建立健全城乡公共就业服务体系，设立公共就业服务机构，完善街道（乡镇）、社区公共就业服务，为劳动者免费提供下列服务：", ["就业政策法规咨询", "职业供求信息、市场工资指导价位信息和职业培训信息发布", "职业指导和职业介绍", "公益性岗位信息发布", "就业困难人员就业援助", "办理就业登记、失业登记等事务", "其他公共就业服务"]⟩
theorem rule_2445601d2c54_27 (e : Evidence) (k : Nat) (s : String) (h : check_2445601d2c54_27.items[k]? = some s) :
    (review check_2445601d2c54_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2445601d2c54_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2445601d2c54_27 e k s h, applicable check_2445601d2c54_27 e k s h⟩
example : probes check_2445601d2c54_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十七条（节选）　招标人不得有下列情形：（一）招标人协助资格预审申请人或者投标人对其资格预审申请文件或者投标文件进行撤换、修改；（二）招标人直接或者间接向投标人或者投标人的利害关系人泄露获取资格预审文件或者通过资格预审的申请人的名称、数量或者资格审查情况，泄露获取招标文件的潜在投标人的名称、数量或者评标等情况；（三）招标人以胁迫、劝退、利诱等方式，使特定投标人以外的其他投标人放弃投标或者中标人放弃中标；（四）法律、行政法规规定的其他禁止情形。
逐项禁令核对
-/
def check_5a53884468f0_17 : Rule := ⟨.prohibition, "招标人不得有下列情形：", ["招标人协助资格预审申请人或者投标人对其资格预审申请文件或者投标文件进行撤换、修改", "招标人直接或者间接向投标人或者投标人的利害关系人泄露获取资格预审文件或者通过资格预审的申请人的名称、数量或者资格审查情况，泄露获取招标文件的潜在投标人的名称、数量或者评标等情况", "招标人以胁迫、劝退、利诱等方式，使特定投标人以外的其他投标人放弃投标或者中标人放弃中标", "法律、行政法规规定的其他禁止情形"]⟩
theorem rule_5a53884468f0_17 (e : Evidence) (k : Nat) (s : String) (h : check_5a53884468f0_17.items[k]? = some s) :
    (review check_5a53884468f0_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5a53884468f0_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_5a53884468f0_17 e k s h, applicable check_5a53884468f0_17 e k s h⟩
example : probes check_5a53884468f0_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第五十三条（节选）　被许可人不得从事下列活动：（一）涂改、倒卖、出租、出借行政许可证件，或者以其他形式非法转让行政许可；（二）超越行政许可范围进行活动；（三）向负责监督检查的行政机关隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况的真实材料；（四）法律、法规规定的其他违法行为。
逐项禁令核对
-/
def check_f60d1610963a_53 : Rule := ⟨.prohibition, "被许可人不得从事下列活动：", ["涂改、倒卖、出租、出借行政许可证件，或者以其他形式非法转让行政许可", "超越行政许可范围进行活动", "向负责监督检查的行政机关隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况的真实材料", "法律、法规规定的其他违法行为"]⟩
theorem rule_f60d1610963a_53 (e : Evidence) (k : Nat) (s : String) (h : check_f60d1610963a_53.items[k]? = some s) :
    (review check_f60d1610963a_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f60d1610963a_53 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f60d1610963a_53 e k s h, applicable check_f60d1610963a_53 e k s h⟩
example : probes check_f60d1610963a_53 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第七条（节选）　建设单位应当依法加强建设工程质量管理，承担下列质量义务：（一）采购的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备应当符合产品质量标准、设计要求和合同约定，有产品出厂质量合格证明文件，国家实行生产许可证管理、强制性产品认证管理的应当具有相应证书，属进口的应当具有商检部门签发的商检合格证书；（二）委托具有相应资格的施工图设计文件审查单位或者按照规定报有关行政主管部门组织施工图设计文件审查，经审查合格后再用于施工；（三）按照有关规定组织制定工程质量检测方案，委托具有相应资质的工程质量检测单位进行工程质量检测，见证或者委托监理单位见证取样送检、现场检测；（四）发生工程质量事故时，在接到事故现场报告后一小时内向事故发生地县级以上住房城乡建设主管部门或者交通运输、水行政等主管部门报告，并采取措施防止事故扩大，配合有关部门做好事故调查处理工作；（五）按照技术标准、国家有关规定组织工程质量验收和工程竣工验收。
逐项履行核对
-/
def check_fd2496bc8ea2_7 : Rule := ⟨.duty, "建设单位应当依法加强建设工程质量管理，承担下列质量义务：", ["采购的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备应当符合产品质量标准、设计要求和合同约定，有产品出厂质量合格证明文件，国家实行生产许可证管理、强制性产品认证管理的应当具有相应证书，属进口的应当具有商检部门签发的商检合格证书", "委托具有相应资格的施工图设计文件审查单位或者按照规定报有关行政主管部门组织施工图设计文件审查，经审查合格后再用于施工", "按照有关规定组织制定工程质量检测方案，委托具有相应资质的工程质量检测单位进行工程质量检测，见证或者委托监理单位见证取样送检、现场检测", "发生工程质量事故时，在接到事故现场报告后一小时内向事故发生地县级以上住房城乡建设主管部门或者交通运输、水行政等主管部门报告，并采取措施防止事故扩大，配合有关部门做好事故调查处理工作", "按照技术标准、国家有关规定组织工程质量验收和工程竣工验收"]⟩
theorem rule_fd2496bc8ea2_7 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_7.items[k]? = some s) :
    (review check_fd2496bc8ea2_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_7 e k s h, applicable check_fd2496bc8ea2_7 e k s h⟩
example : probes check_fd2496bc8ea2_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第八条（节选）　勘察单位应当依法开展建设工程勘察工作，承担下列质量义务：（一）按照国家有关建设工程勘察文件编制深度要求，编制真实、准确的工程勘察文件；（二）参加建设单位或者监理单位组织的勘察设计交底和文件图纸会审，对编制的工程勘察文件以书面形式向建设单位、设计单位、施工单位、监理单位作出详细说明；（三）按照技术标准、国家有关规定及合同约定参加工程质量验收和工程竣工验收；（四）参加相关工程质量问题和质量事故处理，对因勘察造成的质量问题、质量事故提出相应技术处理方案；（五）参加处理工程施工中出现的与勘察有关的其他问题。
逐项履行核对
-/
def check_fd2496bc8ea2_8 : Rule := ⟨.duty, "勘察单位应当依法开展建设工程勘察工作，承担下列质量义务：", ["按照国家有关建设工程勘察文件编制深度要求，编制真实、准确的工程勘察文件", "参加建设单位或者监理单位组织的勘察设计交底和文件图纸会审，对编制的工程勘察文件以书面形式向建设单位、设计单位、施工单位、监理单位作出详细说明", "按照技术标准、国家有关规定及合同约定参加工程质量验收和工程竣工验收", "参加相关工程质量问题和质量事故处理，对因勘察造成的质量问题、质量事故提出相应技术处理方案", "参加处理工程施工中出现的与勘察有关的其他问题"]⟩
theorem rule_fd2496bc8ea2_8 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_8.items[k]? = some s) :
    (review check_fd2496bc8ea2_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_8 e k s h, applicable check_fd2496bc8ea2_8 e k s h⟩
example : probes check_fd2496bc8ea2_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第九条（节选）　设计单位应当依法开展建设工程设计，承担下列质量义务：（一）按照国家有关建设工程设计文件编制深度要求，编制工程设计文件；（二）参加建设单位或者监理单位组织的勘察设计交底和文件图纸会审，对编制的工程设计文件以书面形式向建设单位、施工单位、监理单位作出详细说明；（三）按照技术标准、国家有关规定及合同约定参加工程质量验收和工程竣工验收；（四）参加工程质量问题处理和质量事故处理，对质量问题、质量事故提出相应技术处理方案；（五）对设计采用新材料、新技术的工程，按照国家有关规定向工程施工现场派驻设计代表；（六）参加处理工程施工中出现的与设计有关的其他问题。
逐项履行核对
-/
def check_fd2496bc8ea2_9 : Rule := ⟨.duty, "设计单位应当依法开展建设工程设计，承担下列质量义务：", ["按照国家有关建设工程设计文件编制深度要求，编制工程设计文件", "参加建设单位或者监理单位组织的勘察设计交底和文件图纸会审，对编制的工程设计文件以书面形式向建设单位、施工单位、监理单位作出详细说明", "按照技术标准、国家有关规定及合同约定参加工程质量验收和工程竣工验收", "参加工程质量问题处理和质量事故处理，对质量问题、质量事故提出相应技术处理方案", "对设计采用新材料、新技术的工程，按照国家有关规定向工程施工现场派驻设计代表", "参加处理工程施工中出现的与设计有关的其他问题"]⟩
theorem rule_fd2496bc8ea2_9 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_9.items[k]? = some s) :
    (review check_fd2496bc8ea2_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_9 e k s h, applicable check_fd2496bc8ea2_9 e k s h⟩
example : probes check_fd2496bc8ea2_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十条（节选）　施工单位应当依法开展建设工程施工，承担下列质量义务：（一）建立健全工程项目质量管理体系，确定项目的负责人、技术负责人、施工管理负责人，配备相应数量的职业技术人员；（二）建立健全质量责任制，由项目负责人全面负责施工现场质量管理工作，变更项目负责人的，按照有关规定办理变更手续；（三）采购的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备应当符合产品质量标准、设计要求和合同约定，有产品出厂质量合格证明文件，国家实行生产许可证管理、强制性产品认证管理的应当具有相应的证书，属进口的应当具有商检部门签发的商检合格证书；（四）对采用的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备等，经自检合格后报建设单位或者监理单位核验签字确认，对国家和省规定应当实行抽样检测的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备等，在建设单位或者监理单位见证下取样送检，经检测合格后使用；（五）根据工程施工进度，告知建设单位委托的工程质量检测单位进行工程质量检测；（六）根据技术标准和工程施工进度，对工程质量进行自检，报请建设单位或者监理单位组织工程质量验收，经验收合格后进行后续施工；（七）建立健全施工人员教育培训考核制度，未经考核或者考核不合格的人员，不得上岗作业；（八）制定工程质量事故应急预案，组织应急演练；（九）发生工程质量事故，立即向建设单位报告，情况紧急时应当直接向事故发生地县级以上住房城乡建设主管部门或者交通运输、水行政等主管部门报告；（十）参加处理相关工程质量问题和质量事故。
逐项履行核对
-/
def check_fd2496bc8ea2_10 : Rule := ⟨.duty, "施工单位应当依法开展建设工程施工，承担下列质量义务：", ["建立健全工程项目质量管理体系，确定项目的负责人、技术负责人、施工管理负责人，配备相应数量的职业技术人员", "建立健全质量责任制，由项目负责人全面负责施工现场质量管理工作，变更项目负责人的，按照有关规定办理变更手续", "采购的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备应当符合产品质量标准、设计要求和合同约定，有产品出厂质量合格证明文件，国家实行生产许可证管理、强制性产品认证管理的应当具有相应的证书，属进口的应当具有商检部门签发的商检合格证书", "对采用的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备等，经自检合格后报建设单位或者监理单位核验签字确认，对国家和省规定应当实行抽样检测的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备等，在建设单位或者监理单位见证下取样送检，经检测合格后使用", "根据工程施工进度，告知建设单位委托的工程质量检测单位进行工程质量检测", "根据技术标准和工程施工进度，对工程质量进行自检，报请建设单位或者监理单位组织工程质量验收，经验收合格后进行后续施工", "建立健全施工人员教育培训考核制度，未经考核或者考核不合格的人员，不得上岗作业", "制定工程质量事故应急预案，组织应急演练", "发生工程质量事故，立即向建设单位报告，情况紧急时应当直接向事故发生地县级以上住房城乡建设主管部门或者交通运输、水行政等主管部门报告", "参加处理相关工程质量问题和质量事故"]⟩
theorem rule_fd2496bc8ea2_10 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_10.items[k]? = some s) :
    (review check_fd2496bc8ea2_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_10 e k s h, applicable check_fd2496bc8ea2_10 e k s h⟩
example : probes check_fd2496bc8ea2_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十二条（节选）　施工图设计文件审查单位应当依法对建设工程施工图设计文件进行审查，承担下列质量义务：（一）不得以其他单位名义或者允许其他单位、个人以本单位名义承揽审查业务；（二）使用符合相关行业管理规定条件的审查人员；（三）按照有关法律、法规对施工图设计文件涉及公共利益、公众安全和工程建设强制性标准的内容进行审查，出具真实、准确的审查结论；（四）对审查不合格的施工图设计文件，向建设单位一次性书面告知审查认定不合格的事实与依据，并提出修改后重新送审要求；（五）对审查合格的施工图设计文件逐页加盖单位审查专用章，出具审查合格书并报住房城乡建设主管部门或者交通运输、水行政等主管部门备案；（六）建立项目审查档案，完整归档保存；（七）发现违反法律、法规和工程建设强制性标准问题的，报住房城乡建设主管部门或者交通运输、水行政等主管部门处理。
逐项履行核对
-/
def check_fd2496bc8ea2_12 : Rule := ⟨.duty, "施工图设计文件审查单位应当依法对建设工程施工图设计文件进行审查，承担下列质量义务：", ["不得以其他单位名义或者允许其他单位、个人以本单位名义承揽审查业务", "使用符合相关行业管理规定条件的审查人员", "按照有关法律、法规对施工图设计文件涉及公共利益、公众安全和工程建设强制性标准的内容进行审查，出具真实、准确的审查结论", "对审查不合格的施工图设计文件，向建设单位一次性书面告知审查认定不合格的事实与依据，并提出修改后重新送审要求", "对审查合格的施工图设计文件逐页加盖单位审查专用章，出具审查合格书并报住房城乡建设主管部门或者交通运输、水行政等主管部门备案", "建立项目审查档案，完整归档保存", "发现违反法律、法规和工程建设强制性标准问题的，报住房城乡建设主管部门或者交通运输、水行政等主管部门处理"]⟩
theorem rule_fd2496bc8ea2_12 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_12.items[k]? = some s) :
    (review check_fd2496bc8ea2_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_12 e k s h, applicable check_fd2496bc8ea2_12 e k s h⟩
example : probes check_fd2496bc8ea2_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十三条（节选）　工程质量检测单位应当依法对建设工程质量进行检测，承担下列质量义务：（一）在资质证书许可的范围内承揽检测业务；（二）不得以其他单位名义或者允许其他单位、个人以本单位名义承揽检测业务；（三）使用符合相关行业管理规定条件的检测人员；（四）建立建设工程过程数据和结果数据、检测影像资料及检测报告记录与留存制度，对检测数据和检测报告的真实性、准确性负责；（五）建立检测事项台账，并将在检测过程中发现的建设、施工、监理单位存在违反有关法律法规规定和工程建设强制性标准等行为，以及工程结构安全和主要使用功能检测的不合格事项及时报告有关行政主管部门或者其委托的工程质量监督机构；（六）建立档案管理制度，检测合同、委托单、检测数据原始记录、检测报告应当连续编号，不得抽撤和涂改；（七）建立工程质量检测信息系统，及时向住房城乡建设主管部门或者交通运输、水行政等主管部门的工程质量检测监管信息系统上传检测信息。
逐项履行核对
-/
def check_fd2496bc8ea2_13 : Rule := ⟨.duty, "工程质量检测单位应当依法对建设工程质量进行检测，承担下列质量义务：", ["在资质证书许可的范围内承揽检测业务", "不得以其他单位名义或者允许其他单位、个人以本单位名义承揽检测业务", "使用符合相关行业管理规定条件的检测人员", "建立建设工程过程数据和结果数据、检测影像资料及检测报告记录与留存制度，对检测数据和检测报告的真实性、准确性负责", "建立检测事项台账，并将在检测过程中发现的建设、施工、监理单位存在违反有关法律法规规定和工程建设强制性标准等行为，以及工程结构安全和主要使用功能检测的不合格事项及时报告有关行政主管部门或者其委托的工程质量监督机构", "建立档案管理制度，检测合同、委托单、检测数据原始记录、检测报告应当连续编号，不得抽撤和涂改", "建立工程质量检测信息系统，及时向住房城乡建设主管部门或者交通运输、水行政等主管部门的工程质量检测监管信息系统上传检测信息"]⟩
theorem rule_fd2496bc8ea2_13 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_13.items[k]? = some s) :
    (review check_fd2496bc8ea2_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_13 e k s h, applicable check_fd2496bc8ea2_13 e k s h⟩
example : probes check_fd2496bc8ea2_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十四条（节选）　商品混凝土生产单位、混凝土预制构件生产单位承担下列质量义务：（一）在资质证书许可的范围内承揽生产业务；（二）不得以其他单位名义或者允许其他单位、个人以本单位名义承揽生产业务；（三）按照技术标准对生产的商品混凝土、混凝土预制构件及其使用的原材料进行检验，不得使用未经检验或者检验不合格的原材料，不得供应未经检验或者检验不合格的商品混凝土、混凝土预制构件；（四）为出厂的商品混凝土、混凝土预制构件出具质量合格证明文件；（五）在出厂的混凝土预制构件上镶嵌注明产品名称、规格型号、生产日期、生产单位的标牌；（六）参加处理相关工程质量问题和质量事故。
逐项分工核对
-/
def check_fd2496bc8ea2_14 : Rule := ⟨.responsibility, "商品混凝土生产单位、混凝土预制构件生产单位承担下列质量义务：", ["在资质证书许可的范围内承揽生产业务", "不得以其他单位名义或者允许其他单位、个人以本单位名义承揽生产业务", "按照技术标准对生产的商品混凝土、混凝土预制构件及其使用的原材料进行检验，不得使用未经检验或者检验不合格的原材料，不得供应未经检验或者检验不合格的商品混凝土、混凝土预制构件", "为出厂的商品混凝土、混凝土预制构件出具质量合格证明文件", "在出厂的混凝土预制构件上镶嵌注明产品名称、规格型号、生产日期、生产单位的标牌", "参加处理相关工程质量问题和质量事故"]⟩
theorem rule_fd2496bc8ea2_14 (e : Evidence) (k : Nat) (s : String) (h : check_fd2496bc8ea2_14.items[k]? = some s) :
    (review check_fd2496bc8ea2_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2496bc8ea2_14 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_fd2496bc8ea2_14 e k s h, applicable check_fd2496bc8ea2_14 e k s h⟩
example : probes check_fd2496bc8ea2_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第七条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自主决定是否参与志愿服务活动；（三）获得所参与志愿服务的真实、准确、完整信息；（四）获得所参与志愿服务的必要工作条件和安全保障措施；（五）获得所参与志愿服务活动需要的培训；（六）要求志愿服务组织解决在志愿服务活动中遇到的困难；（七）要求志愿服务组织无偿、如实出具志愿服务记录证明；（八）对所参与志愿服务活动提出意见和建议；（九）法律、法规和志愿服务组织章程等规定的以及志愿服务协议约定的其他权利。
逐项权利核对
-/
def check_2965f1952397_7 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自主决定是否参与志愿服务活动", "获得所参与志愿服务的真实、准确、完整信息", "获得所参与志愿服务的必要工作条件和安全保障措施", "获得所参与志愿服务活动需要的培训", "要求志愿服务组织解决在志愿服务活动中遇到的困难", "要求志愿服务组织无偿、如实出具志愿服务记录证明", "对所参与志愿服务活动提出意见和建议", "法律、法规和志愿服务组织章程等规定的以及志愿服务协议约定的其他权利"]⟩
theorem rule_2965f1952397_7 (e : Evidence) (k : Nat) (s : String) (h : check_2965f1952397_7.items[k]? = some s) :
    (review check_2965f1952397_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2965f1952397_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2965f1952397_7 e k s h, applicable check_2965f1952397_7 e k s h⟩
example : probes check_2965f1952397_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第二十六条（节选）　成品油流通主管部门等有关部门和机构依法进行监督检查，可以采取下列措施：（一）进入成品油经营有关的场所实施现场检查，向有关单位和人员了解情况，查阅、调取、复制有关文件和资料；（二）发现成品油事故隐患，责令立即消除或者限期消除；（三）对不符合法律、法规、规章规定或者技术规范要求的设施、设备、装置、器材、运输工具，责令立即停止使用；（四）发现成品油相关违法行为，当场予以纠正或者责令限期改正。
逐项权限核对
-/
def check_c1cb9277218b_26 : Rule := ⟨.option, "成品油流通主管部门等有关部门和机构依法进行监督检查，可以采取下列措施：", ["进入成品油经营有关的场所实施现场检查，向有关单位和人员了解情况，查阅、调取、复制有关文件和资料", "发现成品油事故隐患，责令立即消除或者限期消除", "对不符合法律、法规、规章规定或者技术规范要求的设施、设备、装置、器材、运输工具，责令立即停止使用", "发现成品油相关违法行为，当场予以纠正或者责令限期改正"]⟩
theorem rule_c1cb9277218b_26 (e : Evidence) (k : Nat) (s : String) (h : check_c1cb9277218b_26.items[k]? = some s) :
    (review check_c1cb9277218b_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c1cb9277218b_26 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_c1cb9277218b_26 e k s h, applicable check_c1cb9277218b_26 e k s h⟩
example : probes check_c1cb9277218b_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第八条（节选）　旅游者进行旅游活动，享有下列权利：（一）自主选择旅游经营者、旅游产品和服务，拒绝旅游经营者的强制交易行为；（二）要求旅游经营者全面、真实提供旅游产品和服务的内容、规格、费用和其他有关情况；（三）要求旅游经营者严格履行合同约定，保证旅游产品、服务的内容和质量；（四）人格尊严、民族风俗习惯和宗教信仰得到尊重；（五）对旅游经营者及其从业人员的经营行为或者从业行为进行监督，并提出批评和建议；（六）法律、法规规定和旅游合同约定的其他权利。
逐项权利核对
-/
def check_42272f657f0e_8 : Rule := ⟨.right, "旅游者进行旅游活动，享有下列权利：", ["自主选择旅游经营者、旅游产品和服务，拒绝旅游经营者的强制交易行为", "要求旅游经营者全面、真实提供旅游产品和服务的内容、规格、费用和其他有关情况", "要求旅游经营者严格履行合同约定，保证旅游产品、服务的内容和质量", "人格尊严、民族风俗习惯和宗教信仰得到尊重", "对旅游经营者及其从业人员的经营行为或者从业行为进行监督，并提出批评和建议", "法律、法规规定和旅游合同约定的其他权利"]⟩
theorem rule_42272f657f0e_8 (e : Evidence) (k : Nat) (s : String) (h : check_42272f657f0e_8.items[k]? = some s) :
    (review check_42272f657f0e_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_42272f657f0e_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_42272f657f0e_8 e k s h, applicable check_42272f657f0e_8 e k s h⟩
example : probes check_42272f657f0e_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第十一条（节选）　旅游经营者在旅游经营活动中享有下列权利：（一）要求旅游者如实提供旅游所必需的个人信息，按时提交相关证明文件；（二）符合法定情形可以依法变更旅游服务内容；（三）自主经营权受法律保护，拒绝违法检查、收费、集资、摊派等；（四）商业秘密受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线和其他旅游服务产品、营销计划、销售渠道、客户信息以及其他商业秘密；（五）拒绝旅游者提出的违法或者违反公序良俗的要求；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_42272f657f0e_11 : Rule := ⟨.right, "旅游经营者在旅游经营活动中享有下列权利：", ["要求旅游者如实提供旅游所必需的个人信息，按时提交相关证明文件", "符合法定情形可以依法变更旅游服务内容", "自主经营权受法律保护，拒绝违法检查、收费、集资、摊派等", "商业秘密受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线和其他旅游服务产品、营销计划、销售渠道、客户信息以及其他商业秘密", "拒绝旅游者提出的违法或者违反公序良俗的要求", "法律、法规规定的其他权利"]⟩
theorem rule_42272f657f0e_11 (e : Evidence) (k : Nat) (s : String) (h : check_42272f657f0e_11.items[k]? = some s) :
    (review check_42272f657f0e_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_42272f657f0e_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_42272f657f0e_11 e k s h, applicable check_42272f657f0e_11 e k s h⟩
example : probes check_42272f657f0e_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第十四条（节选）　旅游从业人员从事旅游业务，享有下列权利：（一）要求旅游者遵守合同约定，妥善保管随身物品，拒绝其提出的超过合同约定的不合理要求；（二）依法与旅游经营者订立劳动合同，获得与其职业等级、服务质量相一致的劳动报酬，拒绝旅游经营者提出的垫付费用等不合理要求；（三）依法获得劳动安全卫生保护、社会保险和福利，接受职业技能培训等；（四）人格尊严受到尊重，人身安全不受侵犯；（五）随团导游在景区进行讲解服务的，景区管理机构或者经营者不得阻碍；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_42272f657f0e_14 : Rule := ⟨.right, "旅游从业人员从事旅游业务，享有下列权利：", ["要求旅游者遵守合同约定，妥善保管随身物品，拒绝其提出的超过合同约定的不合理要求", "依法与旅游经营者订立劳动合同，获得与其职业等级、服务质量相一致的劳动报酬，拒绝旅游经营者提出的垫付费用等不合理要求", "依法获得劳动安全卫生保护、社会保险和福利，接受职业技能培训等", "人格尊严受到尊重，人身安全不受侵犯", "随团导游在景区进行讲解服务的，景区管理机构或者经营者不得阻碍", "法律、法规规定的其他权利"]⟩
theorem rule_42272f657f0e_14 (e : Evidence) (k : Nat) (s : String) (h : check_42272f657f0e_14.items[k]? = some s) :
    (review check_42272f657f0e_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_42272f657f0e_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_42272f657f0e_14 e k s h, applicable check_42272f657f0e_14 e k s h⟩
example : probes check_42272f657f0e_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二十一条（节选）　任何单位和个人不得有下列影响气瓶安全的行为：（一）伪造或者违法更改气瓶唯一识别编号或者制造信息；（二）伪造或者违法更改气瓶涂敷信息或者电子标签；（三）对气瓶进行焊接、挖补改造或者将报废气瓶翻新；（四）伪造或者冒用他人检验标志；（五）将达到报废条件或者已经报废但未经检验机构破坏性处理的气瓶交予除气瓶检验机构以外的其他人。
逐项禁令核对
-/
def check_77abbe477540_21 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响气瓶安全的行为：", ["伪造或者违法更改气瓶唯一识别编号或者制造信息", "伪造或者违法更改气瓶涂敷信息或者电子标签", "对气瓶进行焊接、挖补改造或者将报废气瓶翻新", "伪造或者冒用他人检验标志", "将达到报废条件或者已经报废但未经检验机构破坏性处理的气瓶交予除气瓶检验机构以外的其他人"]⟩
theorem rule_77abbe477540_21 (e : Evidence) (k : Nat) (s : String) (h : check_77abbe477540_21.items[k]? = some s) :
    (review check_77abbe477540_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_77abbe477540_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_77abbe477540_21 e k s h, applicable check_77abbe477540_21 e k s h⟩
example : probes check_77abbe477540_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十二条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_722b769ff7dd_12 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_722b769ff7dd_12 (e : Evidence) (k : Nat) (s : String) (h : check_722b769ff7dd_12.items[k]? = some s) :
    (review check_722b769ff7dd_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_722b769ff7dd_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_722b769ff7dd_12 e k s h, applicable check_722b769ff7dd_12 e k s h⟩
example : probes check_722b769ff7dd_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十一条（节选）　申请代理、辩护或者代拟法律文书的法律援助，申请人应当如实提交下列申请材料：（一）法律援助申请表；（二）居民身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；（三）经济困难说明材料，或者依法不受经济困难条件限制的证明材料；（四）与所申请法律援助事项有关的其他材料。
逐项履行核对
-/
def check_722b769ff7dd_21 : Rule := ⟨.duty, "申请代理、辩护或者代拟法律文书的法律援助，申请人应当如实提交下列申请材料：", ["法律援助申请表", "居民身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明", "经济困难说明材料，或者依法不受经济困难条件限制的证明材料", "与所申请法律援助事项有关的其他材料"]⟩
theorem rule_722b769ff7dd_21 (e : Evidence) (k : Nat) (s : String) (h : check_722b769ff7dd_21.items[k]? = some s) :
    (review check_722b769ff7dd_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_722b769ff7dd_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_722b769ff7dd_21 e k s h, applicable check_722b769ff7dd_21 e k s h⟩
example : probes check_722b769ff7dd_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第九条（节选）　社会科学普及工作应当贴近实际、贴近生活、贴近公众，采取下列形式：（一）举办公益性社会科学论坛、讲座、咨询活动，举办社会科学知识竞赛、展览、文艺演出；（二）定期举办社会科学普及专题活动；（三）举办巡讲、宣讲活动，开展社会科学知识进基层活动；（四）编写、制作、出版社会科学普及书刊和电子音像制品；（五）运用大众媒体及互联网、公共场馆、普及基地开展社会科学普及活动；（六）开展其他形式的社会科学普及活动。
逐项履行核对
-/
def check_c2e25f8bfe74_9 : Rule := ⟨.duty, "社会科学普及工作应当贴近实际、贴近生活、贴近公众，采取下列形式：", ["举办公益性社会科学论坛、讲座、咨询活动，举办社会科学知识竞赛、展览、文艺演出", "定期举办社会科学普及专题活动", "举办巡讲、宣讲活动，开展社会科学知识进基层活动", "编写、制作、出版社会科学普及书刊和电子音像制品", "运用大众媒体及互联网、公共场馆、普及基地开展社会科学普及活动", "开展其他形式的社会科学普及活动"]⟩
theorem rule_c2e25f8bfe74_9 (e : Evidence) (k : Nat) (s : String) (h : check_c2e25f8bfe74_9.items[k]? = some s) :
    (review check_c2e25f8bfe74_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c2e25f8bfe74_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c2e25f8bfe74_9 e k s h, applicable check_c2e25f8bfe74_9 e k s h⟩
example : probes check_c2e25f8bfe74_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十条（节选）　股份合作企业章程应当载明下列事项:（一）企业名称和住所；（二）企业的宗旨和经营范围；（三）企业注册资本；（四）股东的姓名或者名称；（五）股东的出资方式和出资额；（六）股份的种类；（七）股东的权利和义务；（八）股份转让、继承办法；（九）企业组织机构及其产生办法、职权和议事规则；（十）企业法定代表人的产生程序、任职期限及职权；（十一）财务管理制度和利润分配办法；（十二）离退休职工生活保障办法；（十三）企业的解散和清算办法；（十四）企业章程修订办法；（十五）股东认为需要明确的其他事项。
逐项履行核对
-/
def check_6cddcc966663_10 : Rule := ⟨.duty, "股份合作企业章程应当载明下列事项:", ["企业名称和住所", "企业的宗旨和经营范围", "企业注册资本", "股东的姓名或者名称", "股东的出资方式和出资额", "股份的种类", "股东的权利和义务", "股份转让、继承办法", "企业组织机构及其产生办法、职权和议事规则", "企业法定代表人的产生程序、任职期限及职权", "财务管理制度和利润分配办法", "离退休职工生活保障办法", "企业的解散和清算办法", "企业章程修订办法", "股东认为需要明确的其他事项"]⟩
theorem rule_6cddcc966663_10 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_10.items[k]? = some s) :
    (review check_6cddcc966663_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_10 e k s h, applicable check_6cddcc966663_10 e k s h⟩
example : probes check_6cddcc966663_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十一条（节选）　申请企业设立登记，应当向企业登记机关提交下列文件:（一）申请报告；（二）企业章程；（三）验资证明；（四）企业登记机关规定的其他文件。
逐项履行核对
-/
def check_6cddcc966663_11 : Rule := ⟨.duty, "申请企业设立登记，应当向企业登记机关提交下列文件:", ["申请报告", "企业章程", "验资证明", "企业登记机关规定的其他文件"]⟩
theorem rule_6cddcc966663_11 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_11.items[k]? = some s) :
    (review check_6cddcc966663_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_11 e k s h, applicable check_6cddcc966663_11 e k s h⟩
example : probes check_6cddcc966663_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十四条（节选）　国有、集体企业改组为股份合作企业，应当向县级以上人民政府有关主管部门提交下列文件:（一）改组申请报告；（二）改组方案；（三）职工代表大会同意改组的决议；（四）资产评估报告和清产核资报告；（五）企业章程。
逐项履行核对
-/
def check_6cddcc966663_14 : Rule := ⟨.duty, "国有、集体企业改组为股份合作企业，应当向县级以上人民政府有关主管部门提交下列文件:", ["改组申请报告", "改组方案", "职工代表大会同意改组的决议", "资产评估报告和清产核资报告", "企业章程"]⟩
theorem rule_6cddcc966663_14 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_14.items[k]? = some s) :
    (review check_6cddcc966663_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_14 e k s h, applicable check_6cddcc966663_14 e k s h⟩
example : probes check_6cddcc966663_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十七条（节选）　股份证明书应当载明下列内容:（一）企业名称；（二）企业登记成立时间；（三）企业注册资本；（四）股东姓名或者名称；（五）股东所持股份种类、数量及金额；（六）股东认购股份的时间；（七）股份证明书的编号。
逐项履行核对
-/
def check_6cddcc966663_17 : Rule := ⟨.duty, "股份证明书应当载明下列内容:", ["企业名称", "企业登记成立时间", "企业注册资本", "股东姓名或者名称", "股东所持股份种类、数量及金额", "股东认购股份的时间", "股份证明书的编号"]⟩
theorem rule_6cddcc966663_17 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_17.items[k]? = some s) :
    (review check_6cddcc966663_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_17 e k s h, applicable check_6cddcc966663_17 e k s h⟩
example : probes check_6cddcc966663_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十三条（节选）　股东大会是企业的权力机构，由普通股股东组成，行使下列职权:（一）决定企业的经营方针和投资计划；（二）选举和更换董事或者执行董事，并决定其报酬事项；（三）选举和更换由普通股股东代表出任的监事，并决定其报酬事项；（四）审议批准董事会或者执行董事的报告、监事会或者监事的报告；（五）审议批准企业的年度财务预算方案、决算方案、利润分配方案和弥补亏损方案；（六）对企业增加、减少注册资本，以及企业合并、分立、解散和清算等事项作出决议；（七）修改企业章程；（八）企业章程规定的其他事项。
逐项职权核对
-/
def check_6cddcc966663_23 : Rule := ⟨.power, "股东大会是企业的权力机构，由普通股股东组成，行使下列职权:", ["决定企业的经营方针和投资计划", "选举和更换董事或者执行董事，并决定其报酬事项", "选举和更换由普通股股东代表出任的监事，并决定其报酬事项", "审议批准董事会或者执行董事的报告、监事会或者监事的报告", "审议批准企业的年度财务预算方案、决算方案、利润分配方案和弥补亏损方案", "对企业增加、减少注册资本，以及企业合并、分立、解散和清算等事项作出决议", "修改企业章程", "企业章程规定的其他事项"]⟩
theorem rule_6cddcc966663_23 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_23.items[k]? = some s) :
    (review check_6cddcc966663_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_23 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_23 e k s h, applicable check_6cddcc966663_23 e k s h⟩
example : probes check_6cddcc966663_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十八条（节选）　董事会或者执行董事对股东大会负责，行使下列职权:（一）负责召集股东大会，并向股东大会报告工作；（二）执行股东大会的决议；（三）决定企业经营计划和投资方案；（四）制订企业的年度财务预算方案、决算方案；（五）制订企业的利润分配方案和弥补亏损方案；（六）制订企业增加或者减少注册资本的方案；（七）拟订企业合并、分立、变更企业形式、解散的方案；（八）决定企业内部管理机构的设置；（九）聘任或者解聘企业经理，根据经理的提名，聘任或者解聘企业副经理、财务负责人，决定其报酬事项；（十）制定企业的基本管理制度。
逐项职权核对
-/
def check_6cddcc966663_28 : Rule := ⟨.power, "董事会或者执行董事对股东大会负责，行使下列职权:", ["负责召集股东大会，并向股东大会报告工作", "执行股东大会的决议", "决定企业经营计划和投资方案", "制订企业的年度财务预算方案、决算方案", "制订企业的利润分配方案和弥补亏损方案", "制订企业增加或者减少注册资本的方案", "拟订企业合并、分立、变更企业形式、解散的方案", "决定企业内部管理机构的设置", "聘任或者解聘企业经理，根据经理的提名，聘任或者解聘企业副经理、财务负责人，决定其报酬事项", "制定企业的基本管理制度"]⟩
theorem rule_6cddcc966663_28 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_28.items[k]? = some s) :
    (review check_6cddcc966663_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_28 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_28 e k s h, applicable check_6cddcc966663_28 e k s h⟩
example : probes check_6cddcc966663_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十九条（节选）　企业设经理，对董事会或者执行董事负责，行使下列职权:（一）主持企业的生产经营管理工作，组织实施董事会决议；（二）组织实施企业年度经营计划和投资方案；（三）拟订企业内部管理机构设置方案；（四）拟订企业的基本管理制度；（五）制定企业的具体规章；（六）提请聘任或者解聘企业副经理、财务负责人；（七）聘任或者解聘除应由董事会或者执行董事聘任或者解聘以外的其他管理人员；（八）企业章程和董事会或者执行董事授予的其他职权。
逐项职权核对
-/
def check_6cddcc966663_29 : Rule := ⟨.power, "企业设经理，对董事会或者执行董事负责，行使下列职权:", ["主持企业的生产经营管理工作，组织实施董事会决议", "组织实施企业年度经营计划和投资方案", "拟订企业内部管理机构设置方案", "拟订企业的基本管理制度", "制定企业的具体规章", "提请聘任或者解聘企业副经理、财务负责人", "聘任或者解聘除应由董事会或者执行董事聘任或者解聘以外的其他管理人员", "企业章程和董事会或者执行董事授予的其他职权"]⟩
theorem rule_6cddcc966663_29 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_29.items[k]? = some s) :
    (review check_6cddcc966663_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_29 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_29 e k s h, applicable check_6cddcc966663_29 e k s h⟩
example : probes check_6cddcc966663_29 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十条（节选）　监事会或者监事行使下列职权:（一）检查企业财务；（二）对董事、经理履行企业职务，执行法律、法规和执行企业章程的行为进行监督；（三）当董事和经理的行为损害企业的利益时，要求董事和经理予以纠正；（四）提议召开临时股东大会；（五）企业章程规定的其他职权。
逐项职权核对
-/
def check_6cddcc966663_30 : Rule := ⟨.power, "监事会或者监事行使下列职权:", ["检查企业财务", "对董事、经理履行企业职务，执行法律、法规和执行企业章程的行为进行监督", "当董事和经理的行为损害企业的利益时，要求董事和经理予以纠正", "提议召开临时股东大会", "企业章程规定的其他职权"]⟩
theorem rule_6cddcc966663_30 (e : Evidence) (k : Nat) (s : String) (h : check_6cddcc966663_30.items[k]? = some s) :
    (review check_6cddcc966663_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6cddcc966663_30 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6cddcc966663_30 e k s h, applicable check_6cddcc966663_30 e k s h⟩
example : probes check_6cddcc966663_30 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十条（节选）　会员享有下列权利：（一）出席会员（会员代表）大会，参加协会活动、接受协会提供的服务；（二）选举权、被选举权和表决权；（三）提议案权、建议权和监督权；（四）自由退会；（五）协会章程规定的其他权利。
逐项权利核对
-/
def check_1ed78d4841c5_20 : Rule := ⟨.right, "会员享有下列权利：", ["出席会员（会员代表）大会，参加协会活动、接受协会提供的服务", "选举权、被选举权和表决权", "提议案权、建议权和监督权", "自由退会", "协会章程规定的其他权利"]⟩
theorem rule_1ed78d4841c5_20 (e : Evidence) (k : Nat) (s : String) (h : check_1ed78d4841c5_20.items[k]? = some s) :
    (review check_1ed78d4841c5_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ed78d4841c5_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1ed78d4841c5_20 e k s h, applicable check_1ed78d4841c5_20 e k s h⟩
example : probes check_1ed78d4841c5_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第六条（节选）　各预算执行部门应当在向本级财政部门报送本单位该预算年度财政预算执行结果的同时，向本级审计机关报送下列材料：（一）年度收支预、决算报表；（二）财政、财务管理制度的执行情况报告；（三）本级财政部门确定范围的财政支出项目资金使用效益情况的自评报告；（四）需要说明的有关事项。
逐项履行核对
-/
def check_25e18ebc5137_6 : Rule := ⟨.duty, "各预算执行部门应当在向本级财政部门报送本单位该预算年度财政预算执行结果的同时，向本级审计机关报送下列材料：", ["年度收支预、决算报表", "财政、财务管理制度的执行情况报告", "本级财政部门确定范围的财政支出项目资金使用效益情况的自评报告", "需要说明的有关事项"]⟩
theorem rule_25e18ebc5137_6 (e : Evidence) (k : Nat) (s : String) (h : check_25e18ebc5137_6.items[k]? = some s) :
    (review check_25e18ebc5137_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_25e18ebc5137_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_25e18ebc5137_6 e k s h, applicable check_25e18ebc5137_6 e k s h⟩
example : probes check_25e18ebc5137_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
