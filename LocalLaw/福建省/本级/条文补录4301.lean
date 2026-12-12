import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三十八条（节选）　县级以上地方人民政府交通运输主管部门实施监督检查时，可以行使下列职权：（一）进入相关场所进行检查；（二）向被检查单位和有关人员询问相关情况；（三）查阅和复制与工程质量安全有关的资料；（四）发现质量安全隐患的，责令整改或者暂停施工；（五）法律、法规规定的其他职权。
逐项职权核对
-/
def check_88fe87251209_38 : Rule := ⟨.power, "县级以上地方人民政府交通运输主管部门实施监督检查时，可以行使下列职权：", ["进入相关场所进行检查", "向被检查单位和有关人员询问相关情况", "查阅和复制与工程质量安全有关的资料", "发现质量安全隐患的，责令整改或者暂停施工", "法律、法规规定的其他职权"]⟩
theorem rule_88fe87251209_38 (e : Evidence) (k : Nat) (s : String) (h : check_88fe87251209_38.items[k]? = some s) :
    (review check_88fe87251209_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88fe87251209_38 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_88fe87251209_38 e k s h, applicable check_88fe87251209_38 e k s h⟩
example : probes check_88fe87251209_38 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第三条（节选）　实验区人大工委履行下列职责:（一）保证宪法、法律、法规以及全国人大及其常委会和省人大及其常委会决议、决定在本区域内的遵守和执行；（二）检查本区域国民经济和社会发展情况，有关国家机关依法行政、公正司法情况；（三）促进国家和本省赋予实验区的有关政策的落实，支持实验区在两岸交流合作和体制机制改革创新等方面先行先试；（四）受省人大常委会主任会议委托，对拟列入省人大常委会会议审议的有关事项，开展调查研究，提出意见、建议；（五）做好省人大常委会与本区域内各级人大的联系工作，指导本区域内人民代表大会代表的选举工作，支持台湾同胞参加代表选举，参与管理公共事务；（六）做好与本区域内省人大代表的联系工作，组织开展集中视察、专题调研等活动，督促本区域有关部门依法办理代表建议、批评和意见；（七）办理省人大常委会交办的其他事项。
逐项分工核对
-/
def check_9ebf55f3f669_3 : Rule := ⟨.responsibility, "实验区人大工委履行下列职责:", ["保证宪法、法律、法规以及全国人大及其常委会和省人大及其常委会决议、决定在本区域内的遵守和执行", "检查本区域国民经济和社会发展情况，有关国家机关依法行政、公正司法情况", "促进国家和本省赋予实验区的有关政策的落实，支持实验区在两岸交流合作和体制机制改革创新等方面先行先试", "受省人大常委会主任会议委托，对拟列入省人大常委会会议审议的有关事项，开展调查研究，提出意见、建议", "做好省人大常委会与本区域内各级人大的联系工作，指导本区域内人民代表大会代表的选举工作，支持台湾同胞参加代表选举，参与管理公共事务", "做好与本区域内省人大代表的联系工作，组织开展集中视察、专题调研等活动，督促本区域有关部门依法办理代表建议、批评和意见", "办理省人大常委会交办的其他事项"]⟩
theorem rule_9ebf55f3f669_3 (e : Evidence) (k : Nat) (s : String) (h : check_9ebf55f3f669_3.items[k]? = some s) :
    (review check_9ebf55f3f669_3 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9ebf55f3f669_3 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_9ebf55f3f669_3 e k s h, applicable check_9ebf55f3f669_3 e k s h⟩
example : probes check_9ebf55f3f669_3 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十四条（节选）　禁止任何单位和个人实施下列行为：（一）没有法律、法规、规章或者国家规定依据，要求企业调整生产规模、产业布局、经营方式、经营范围；（二）要求企业无偿或者廉价提供劳务，无偿占用企业财物，或者以明显不对等的价格从企业取得财物，向企业转嫁各种费用；（三）干涉企业合法用工自主权；（四）将行政管理职能转化为有偿服务；（五）强制或者变相强制企业接受有偿新闻或者征订报刊、提供赞助或者捐赠；（六）泄露、强制收集企业核心技术和涉及企业商业秘密的信息；（七）干预企业独立、真实上报数据；（八）其他侵害企业和企业经营管理者合法权益的行为。
逐项禁令核对
-/
def check_88be323fca16_24 : Rule := ⟨.prohibition, "禁止任何单位和个人实施下列行为：", ["没有法律、法规、规章或者国家规定依据，要求企业调整生产规模、产业布局、经营方式、经营范围", "要求企业无偿或者廉价提供劳务，无偿占用企业财物，或者以明显不对等的价格从企业取得财物，向企业转嫁各种费用", "干涉企业合法用工自主权", "将行政管理职能转化为有偿服务", "强制或者变相强制企业接受有偿新闻或者征订报刊、提供赞助或者捐赠", "泄露、强制收集企业核心技术和涉及企业商业秘密的信息", "干预企业独立、真实上报数据", "其他侵害企业和企业经营管理者合法权益的行为"]⟩
theorem rule_88be323fca16_24 (e : Evidence) (k : Nat) (s : String) (h : check_88be323fca16_24.items[k]? = some s) :
    (review check_88be323fca16_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88be323fca16_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_88be323fca16_24 e k s h, applicable check_88be323fca16_24 e k s h⟩
example : probes check_88be323fca16_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十条（节选）　保护范围内的土地利用和建设活动，应当符合下列保护要求：（一）维持原有空间格局，保持或者恢复街巷道路、门牌古迹、古树名木、河湖水系等原有景观特征；（二）建设相关基础设施，或者设置标识、临街广告的，其高度、体量、外观形象及色彩与整体风貌相协调；（三）对不符合整体风貌要求的建筑物、构筑物，通过修复、改造等方式进行整治。
逐项履行核对
-/
def check_541ff0189d65_20 : Rule := ⟨.duty, "保护范围内的土地利用和建设活动，应当符合下列保护要求：", ["维持原有空间格局，保持或者恢复街巷道路、门牌古迹、古树名木、河湖水系等原有景观特征", "建设相关基础设施，或者设置标识、临街广告的，其高度、体量、外观形象及色彩与整体风貌相协调", "对不符合整体风貌要求的建筑物、构筑物，通过修复、改造等方式进行整治"]⟩
theorem rule_541ff0189d65_20 (e : Evidence) (k : Nat) (s : String) (h : check_541ff0189d65_20.items[k]? = some s) :
    (review check_541ff0189d65_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_541ff0189d65_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_541ff0189d65_20 e k s h, applicable check_541ff0189d65_20 e k s h⟩
example : probes check_541ff0189d65_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十三条（节选）　地方金融组织不得从事下列活动：（一）吸收存款或者变相吸收存款；（二）非法受托投资、自营或者受托发放贷款；（三）涂改、倒卖、出借、出租经营许可证或者批准文件；（四）其他违反法律、法规以及国家和本省规定的活动。
逐项禁令核对
-/
def check_1559be5bd051_23 : Rule := ⟨.prohibition, "地方金融组织不得从事下列活动：", ["吸收存款或者变相吸收存款", "非法受托投资、自营或者受托发放贷款", "涂改、倒卖、出借、出租经营许可证或者批准文件", "其他违反法律、法规以及国家和本省规定的活动"]⟩
theorem rule_1559be5bd051_23 (e : Evidence) (k : Nat) (s : String) (h : check_1559be5bd051_23.items[k]? = some s) :
    (review check_1559be5bd051_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1559be5bd051_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1559be5bd051_23 e k s h, applicable check_1559be5bd051_23 e k s h⟩
example : probes check_1559be5bd051_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十四条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家和地方生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0188c5294eeb_54 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家和地方生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "法律、法规规定的其他权利"]⟩
theorem rule_0188c5294eeb_54 (e : Evidence) (k : Nat) (s : String) (h : check_0188c5294eeb_54.items[k]? = some s) :
    (review check_0188c5294eeb_54 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0188c5294eeb_54 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0188c5294eeb_54 e k s h, applicable check_0188c5294eeb_54 e k s h⟩
example : probes check_0188c5294eeb_54 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十六条（节选）　供水单位不得实施下列损害用户权益的行为：（一）在收取水费时违规代收其他费用，或者未经用户同意强行划转应缴费用外的其他费用；（二）不执行规定的水价政策，擅自设立收费项目或者变更收费标准；（三）无正当理由拒绝受理用水申请或者供水；（四）不按照规定擅自中止供水、限水；（五）违反规定擅自增设供水条件；（六）其他违反法律、法规损害用户权益的行为。
逐项禁令核对
-/
def check_0188c5294eeb_56 : Rule := ⟨.prohibition, "供水单位不得实施下列损害用户权益的行为：", ["在收取水费时违规代收其他费用，或者未经用户同意强行划转应缴费用外的其他费用", "不执行规定的水价政策，擅自设立收费项目或者变更收费标准", "无正当理由拒绝受理用水申请或者供水", "不按照规定擅自中止供水、限水", "违反规定擅自增设供水条件", "其他违反法律、法规损害用户权益的行为"]⟩
theorem rule_0188c5294eeb_56 (e : Evidence) (k : Nat) (s : String) (h : check_0188c5294eeb_56.items[k]? = some s) :
    (review check_0188c5294eeb_56 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0188c5294eeb_56 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0188c5294eeb_56 e k s h, applicable check_0188c5294eeb_56 e k s h⟩
example : probes check_0188c5294eeb_56 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十三条（节选）　城建监察人员执行公务时，有权采取下列措施：（一）要求相对人出示并可复制与监察事项有关的文件、资料；（二）通知相对人在规定时间、地点就监察事项接受询问；（三）责令停止违法行为。
逐项权利核对
-/
def check_f3cf5c86687a_13 : Rule := ⟨.right, "城建监察人员执行公务时，有权采取下列措施：", ["要求相对人出示并可复制与监察事项有关的文件、资料", "通知相对人在规定时间、地点就监察事项接受询问", "责令停止违法行为"]⟩
theorem rule_f3cf5c86687a_13 (e : Evidence) (k : Nat) (s : String) (h : check_f3cf5c86687a_13.items[k]? = some s) :
    (review check_f3cf5c86687a_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f3cf5c86687a_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f3cf5c86687a_13 e k s h, applicable check_f3cf5c86687a_13 e k s h⟩
example : probes check_f3cf5c86687a_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十一条（节选）　各单位应当根据会计业务的需要，依法采取下列一种方式组织本单位的会计工作：（一）设置会计机构；（二）在有关机构中设置会计岗位并指定会计主管人员；（三）委托经批准设立从事会计代理记账业务的中介机构代理记账；（四）国务院财政部门规定的其他方式。
逐项履行核对
-/
def check_f07590512103_21 : Rule := ⟨.duty, "各单位应当根据会计业务的需要，依法采取下列一种方式组织本单位的会计工作：", ["设置会计机构", "在有关机构中设置会计岗位并指定会计主管人员", "委托经批准设立从事会计代理记账业务的中介机构代理记账", "国务院财政部门规定的其他方式"]⟩
theorem rule_f07590512103_21 (e : Evidence) (k : Nat) (s : String) (h : check_f07590512103_21.items[k]? = some s) :
    (review check_f07590512103_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f07590512103_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f07590512103_21 e k s h, applicable check_f07590512103_21 e k s h⟩
example : probes check_f07590512103_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第五条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_79188b42c64e_5 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律、法规规定的其他权利"]⟩
theorem rule_79188b42c64e_5 (e : Evidence) (k : Nat) (s : String) (h : check_79188b42c64e_5.items[k]? = some s) :
    (review check_79188b42c64e_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_79188b42c64e_5 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_79188b42c64e_5 e k s h, applicable check_79188b42c64e_5 e k s h⟩
example : probes check_79188b42c64e_5 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿选择志愿服务项目；（三）拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（四）获得从事志愿服务活动的相关信息、必要的物质条件、培训和安全保障；（五）无偿获得志愿服务记录证明；（六）优先获得志愿服务；（七）对志愿服务工作提出意见和建议；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_6a930fcade2b_10 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿选择志愿服务项目", "拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得从事志愿服务活动的相关信息、必要的物质条件、培训和安全保障", "无偿获得志愿服务记录证明", "优先获得志愿服务", "对志愿服务工作提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_6a930fcade2b_10 (e : Evidence) (k : Nat) (s : String) (h : check_6a930fcade2b_10.items[k]? = some s) :
    (review check_6a930fcade2b_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a930fcade2b_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6a930fcade2b_10 e k s h, applicable check_6a930fcade2b_10 e k s h⟩
example : probes check_6a930fcade2b_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十四条（节选）　财会人员行使下列职权：（一）执行国家财务制度，遵守财经纪律；（二）参加财务计划的编制和有关生产、经营管理会议；（三）承担资金筹措和使用的财务监督以及资产保管工作；（四）检查指导村集体所属单位的财务工作；（五）拒绝办理违反财务制度的收支，抵制侵犯村集体财产所有权的行为；（六）真实、准确、及时填写会计账目，填报农村经济报表，保管会计档案；（七）向农业农村行政主管部门和乡（镇）人民政府反映违反财务制度的问题。
逐项职权核对
-/
def check_a4e5b9f52cc8_24 : Rule := ⟨.power, "财会人员行使下列职权：", ["执行国家财务制度，遵守财经纪律", "参加财务计划的编制和有关生产、经营管理会议", "承担资金筹措和使用的财务监督以及资产保管工作", "检查指导村集体所属单位的财务工作", "拒绝办理违反财务制度的收支，抵制侵犯村集体财产所有权的行为", "真实、准确、及时填写会计账目，填报农村经济报表，保管会计档案", "向农业农村行政主管部门和乡（镇）人民政府反映违反财务制度的问题"]⟩
theorem rule_a4e5b9f52cc8_24 (e : Evidence) (k : Nat) (s : String) (h : check_a4e5b9f52cc8_24.items[k]? = some s) :
    (review check_a4e5b9f52cc8_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a4e5b9f52cc8_24 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a4e5b9f52cc8_24 e k s h, applicable check_a4e5b9f52cc8_24 e k s h⟩
example : probes check_a4e5b9f52cc8_24 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第三十四条（节选）　农村经营管理机构审计村集体财务，可以行使下列职权：（一）要求被审计单位如实提供财务收支计划及其执行情况、会计报表、经济合同以及其他有关资料；（二）检查被审计单位的有关账目，查阅有关文件资料，参加被审计单位的有关活动；（三）向有关单位和人员调查与审计事项有关的问题，被调查的单位和人员应当如实提供有关资料，并出具相关的证明材料；（四）发现被审计单位转移、隐匿、篡改、毁弃会计报表、凭证、账簿以及其他有关资料的，可以登记保存与被审计事项有关的账册资料。
逐项职权核对
-/
def check_a4e5b9f52cc8_34 : Rule := ⟨.power, "农村经营管理机构审计村集体财务，可以行使下列职权：", ["要求被审计单位如实提供财务收支计划及其执行情况、会计报表、经济合同以及其他有关资料", "检查被审计单位的有关账目，查阅有关文件资料，参加被审计单位的有关活动", "向有关单位和人员调查与审计事项有关的问题，被调查的单位和人员应当如实提供有关资料，并出具相关的证明材料", "发现被审计单位转移、隐匿、篡改、毁弃会计报表、凭证、账簿以及其他有关资料的，可以登记保存与被审计事项有关的账册资料"]⟩
theorem rule_a4e5b9f52cc8_34 (e : Evidence) (k : Nat) (s : String) (h : check_a4e5b9f52cc8_34.items[k]? = some s) :
    (review check_a4e5b9f52cc8_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a4e5b9f52cc8_34 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a4e5b9f52cc8_34 e k s h, applicable check_a4e5b9f52cc8_34 e k s h⟩
example : probes check_a4e5b9f52cc8_34 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十二条（节选）　武夷山国家公园管理机构依法开展检查工作，有权采取下列措施：（一）责令停止违法行为；（二）对相关人员进行询问并制作笔录；（三）进入相关场所进行现场检查，对相关设施设备、交通工具等进行查验；（四）查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存；（五）查封、扣押有证据证明来源非法的物品以及从事破坏资源活动的工具、设备或者财物；（六）查封与违法活动有关的场所。
逐项权利核对
-/
def check_3111ea86d4ef_32 : Rule := ⟨.right, "武夷山国家公园管理机构依法开展检查工作，有权采取下列措施：", ["责令停止违法行为", "对相关人员进行询问并制作笔录", "进入相关场所进行现场检查，对相关设施设备、交通工具等进行查验", "查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存", "查封、扣押有证据证明来源非法的物品以及从事破坏资源活动的工具、设备或者财物", "查封与违法活动有关的场所"]⟩
theorem rule_3111ea86d4ef_32 (e : Evidence) (k : Nat) (s : String) (h : check_3111ea86d4ef_32.items[k]? = some s) :
    (review check_3111ea86d4ef_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3111ea86d4ef_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3111ea86d4ef_32 e k s h, applicable check_3111ea86d4ef_32 e k s h⟩
example : probes check_3111ea86d4ef_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第七条（节选）　各级水行政主管部门在水政监察活动中，可以依法行使下列职权：（一）进行现场检查、取证，询问当事人和有关证人，查阅、复制与水政监察事项有关的文件、凭证等资料；（二）要求被调查单位和个人提供有关情况和材料；（三）责令停止正在进行的水事违法行为；（四）对违反水法律、法规的单位和个人实施行政处罚或者采取其他行政处理。
逐项职权核对
-/
def check_5bae0adced72_7 : Rule := ⟨.power, "各级水行政主管部门在水政监察活动中，可以依法行使下列职权：", ["进行现场检查、取证，询问当事人和有关证人，查阅、复制与水政监察事项有关的文件、凭证等资料", "要求被调查单位和个人提供有关情况和材料", "责令停止正在进行的水事违法行为", "对违反水法律、法规的单位和个人实施行政处罚或者采取其他行政处理"]⟩
theorem rule_5bae0adced72_7 (e : Evidence) (k : Nat) (s : String) (h : check_5bae0adced72_7.items[k]? = some s) :
    (review check_5bae0adced72_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5bae0adced72_7 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_5bae0adced72_7 e k s h, applicable check_5bae0adced72_7 e k s h⟩
example : probes check_5bae0adced72_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十六条（节选）　县级以上人民政府渔业行政主管部门及其所属的渔政监督管理机构在进行渔业行政执法活动时，有权采取下列措施：（一）要求被检查的单位和个人提供有关浅海、滩涂水产增养殖权利的文件和资料，进行查阅或者复制；（二）要求被检查的单位和个人就有关浅海、滩涂水产增养殖权利的问题作出说明；（三）对被非法占用的浅海、滩涂水产增养殖现场进行勘测；（四）责令当事人停止正在进行的违法的浅海、滩涂水产增养殖行为。
逐项权利核对
-/
def check_c9b5488f0aca_26 : Rule := ⟨.right, "县级以上人民政府渔业行政主管部门及其所属的渔政监督管理机构在进行渔业行政执法活动时，有权采取下列措施：", ["要求被检查的单位和个人提供有关浅海、滩涂水产增养殖权利的文件和资料，进行查阅或者复制", "要求被检查的单位和个人就有关浅海、滩涂水产增养殖权利的问题作出说明", "对被非法占用的浅海、滩涂水产增养殖现场进行勘测", "责令当事人停止正在进行的违法的浅海、滩涂水产增养殖行为"]⟩
theorem rule_c9b5488f0aca_26 (e : Evidence) (k : Nat) (s : String) (h : check_c9b5488f0aca_26.items[k]? = some s) :
    (review check_c9b5488f0aca_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c9b5488f0aca_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_c9b5488f0aca_26 e k s h, applicable check_c9b5488f0aca_26 e k s h⟩
example : probes check_c9b5488f0aca_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二十九条（节选）　渔业船舶航行和作业应当具备下列条件:（一）持有渔业船舶检验证书、航行签证簿，主机核定功率三百千瓦以上的必须持有油类记录簿，捕捞渔船必须持有捕捞许可证；（二）持有中华人民共和国国籍证书或者渔业船舶登记证书；（三）有足额合格船员；（四）按照规定刷写船名、船号，配备有关航行安全的无线电通信设备等重要设施及消防、救生设备，船舶处于适航状态；（五）法律、法规规定的其他条件。
逐项履行核对
-/
def check_e15f6fdb746a_29 : Rule := ⟨.duty, "渔业船舶航行和作业应当具备下列条件:", ["持有渔业船舶检验证书、航行签证簿，主机核定功率三百千瓦以上的必须持有油类记录簿，捕捞渔船必须持有捕捞许可证", "持有中华人民共和国国籍证书或者渔业船舶登记证书", "有足额合格船员", "按照规定刷写船名、船号，配备有关航行安全的无线电通信设备等重要设施及消防、救生设备，船舶处于适航状态", "法律、法规规定的其他条件"]⟩
theorem rule_e15f6fdb746a_29 (e : Evidence) (k : Nat) (s : String) (h : check_e15f6fdb746a_29.items[k]? = some s) :
    (review check_e15f6fdb746a_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e15f6fdb746a_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e15f6fdb746a_29 e k s h, applicable check_e15f6fdb746a_29 e k s h⟩
example : probes check_e15f6fdb746a_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十九条（节选）　代表性传承人享有下列权利：（一）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（二）依法合理利用代表性项目；（三）获得传承人补贴，取得传承、传播工作或者其他活动相应的报酬；（四）与非物质文化遗产保护相关的其他权利。
逐项权利核对
-/
def check_a7b32e078eb1_19 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "依法合理利用代表性项目", "获得传承人补贴，取得传承、传播工作或者其他活动相应的报酬", "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_a7b32e078eb1_19 (e : Evidence) (k : Nat) (s : String) (h : check_a7b32e078eb1_19.items[k]? = some s) :
    (review check_a7b32e078eb1_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a7b32e078eb1_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a7b32e078eb1_19 e k s h, applicable check_a7b32e078eb1_19 e k s h⟩
example : probes check_a7b32e078eb1_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十二条（节选）　保护单位享有下列权利：（一）依法合理利用代表性项目；（二）获得项目保护经费；（三）推荐代表性传承人；（四）与非物质文化遗产保护相关的其他权利。
逐项权利核对
-/
def check_a7b32e078eb1_22 : Rule := ⟨.right, "保护单位享有下列权利：", ["依法合理利用代表性项目", "获得项目保护经费", "推荐代表性传承人", "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_a7b32e078eb1_22 (e : Evidence) (k : Nat) (s : String) (h : check_a7b32e078eb1_22.items[k]? = some s) :
    (review check_a7b32e078eb1_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a7b32e078eb1_22 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a7b32e078eb1_22 e k s h, applicable check_a7b32e078eb1_22 e k s h⟩
example : probes check_a7b32e078eb1_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
