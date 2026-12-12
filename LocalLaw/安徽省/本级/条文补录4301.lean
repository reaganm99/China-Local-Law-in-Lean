import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三十五条（节选）　省人民政府管理专利工作的部门应当建立专利信息服务平台，提供下列公共服务：（一）专利信息检索；（二）专利权有效性、权属、变更、许可等查询；（三）专利信息统计数据；（四）相关产业专利数据库；（五）专利侵权、假冒专利的处理信息；（六）其他应当提供的专利公共信息服务。
逐项履行核对
-/
def check_f5980266d9bc_35 : Rule := ⟨.duty, "省人民政府管理专利工作的部门应当建立专利信息服务平台，提供下列公共服务：", ["专利信息检索", "专利权有效性、权属、变更、许可等查询", "专利信息统计数据", "相关产业专利数据库", "专利侵权、假冒专利的处理信息", "其他应当提供的专利公共信息服务"]⟩
theorem rule_f5980266d9bc_35 (e : Evidence) (k : Nat) (s : String) (h : check_f5980266d9bc_35.items[k]? = some s) :
    (review check_f5980266d9bc_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5980266d9bc_35 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5980266d9bc_35 e k s h, applicable check_f5980266d9bc_35 e k s h⟩
example : probes check_f5980266d9bc_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第二十四条（节选）　公共人力资源服务机构应当免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和就业创业开业指导；（三）就业创业和人才政策、法律法规咨询；（四）公共就业服务专项活动；（五）对就业困难人员实施就业援助；（六）办理就业登记、失业登记等事务；（七）办理高等院校、职业（技工）院校毕业生接收手续；（八）流动人员人事档案管理；（九）县级以上人民政府确定的其他服务。
逐项履行核对
-/
def check_9979e6132a52_24 : Rule := ⟨.duty, "公共人力资源服务机构应当免费提供下列服务：", ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和就业创业开业指导", "就业创业和人才政策、法律法规咨询", "公共就业服务专项活动", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等院校、职业（技工）院校毕业生接收手续", "流动人员人事档案管理", "县级以上人民政府确定的其他服务"]⟩
theorem rule_9979e6132a52_24 (e : Evidence) (k : Nat) (s : String) (h : check_9979e6132a52_24.items[k]? = some s) :
    (review check_9979e6132a52_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9979e6132a52_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9979e6132a52_24 e k s h, applicable check_9979e6132a52_24 e k s h⟩
example : probes check_9979e6132a52_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十条（节选）　长三角区域协同立法可以采取下列方式：（一）各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行；（二）各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行。
逐项权限核对
-/
def check_f6f074ff7291_70 : Rule := ⟨.option, "长三角区域协同立法可以采取下列方式：", ["各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行", "各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行"]⟩
theorem rule_f6f074ff7291_70 (e : Evidence) (k : Nat) (s : String) (h : check_f6f074ff7291_70.items[k]? = some s) :
    (review check_f6f074ff7291_70 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f6f074ff7291_70 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_f6f074ff7291_70 e k s h, applicable check_f6f074ff7291_70 e k s h⟩
example : probes check_f6f074ff7291_70 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十一条（节选）　经营者不得有下列推动商品价格过快、过高上涨行为：（一）捏造、散布涨价信息，扰乱市场价格秩序；（二）除生产自用外，超出正常的存储数量或者存储周期，大量囤积市场供应紧张、价格发生异常波动的商品，经价格主管部门告诫仍继续囤积；（三）利用其他手段哄抬价格，推动商品价格过快、过高上涨。
逐项禁令核对
-/
def check_a3d6ad48f021_11 : Rule := ⟨.prohibition, "经营者不得有下列推动商品价格过快、过高上涨行为：", ["捏造、散布涨价信息，扰乱市场价格秩序", "除生产自用外，超出正常的存储数量或者存储周期，大量囤积市场供应紧张、价格发生异常波动的商品，经价格主管部门告诫仍继续囤积", "利用其他手段哄抬价格，推动商品价格过快、过高上涨"]⟩
theorem rule_a3d6ad48f021_11 (e : Evidence) (k : Nat) (s : String) (h : check_a3d6ad48f021_11.items[k]? = some s) :
    (review check_a3d6ad48f021_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a3d6ad48f021_11 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a3d6ad48f021_11 e k s h, applicable check_a3d6ad48f021_11 e k s h⟩
example : probes check_a3d6ad48f021_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十三条（节选）　县级以上人民政府市场监督管理部门开展价格监督检查时，可以依法行使下列职权：（一）询问当事人、利害关系人、其他有关单位或者个人，要求其说明有关情况；（二）查询、复制与价格违法行为有关的账簿、单据、协议、凭证、文件、业务函电、电子数据及其他资料；（三）核对与价格违法行为有关的银行资料；（四）检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业；（五）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁；（六）法律、法规规定的其他措施。
逐项职权核对
-/
def check_5ab207dc2548_23 : Rule := ⟨.power, "县级以上人民政府市场监督管理部门开展价格监督检查时，可以依法行使下列职权：", ["询问当事人、利害关系人、其他有关单位或者个人，要求其说明有关情况", "查询、复制与价格违法行为有关的账簿、单据、协议、凭证、文件、业务函电、电子数据及其他资料", "核对与价格违法行为有关的银行资料", "检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁", "法律、法规规定的其他措施"]⟩
theorem rule_5ab207dc2548_23 (e : Evidence) (k : Nat) (s : String) (h : check_5ab207dc2548_23.items[k]? = some s) :
    (review check_5ab207dc2548_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5ab207dc2548_23 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_5ab207dc2548_23 e k s h, applicable check_5ab207dc2548_23 e k s h⟩
example : probes check_5ab207dc2548_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十九条（节选）　职工代表享有下列权利：（一）选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的民主管理活动，对企业涉及职工权益的事项有知情权、建议权、监督权；（三）在职工代表大会闭会期间，通过工会组织对企业执行职工代表大会决议和提案落实情况进行监督、检查；（四）法律法规规定的其他权利。
逐项权利核对
-/
def check_a57eea822575_29 : Rule := ⟨.right, "职工代表享有下列权利：", ["选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的民主管理活动，对企业涉及职工权益的事项有知情权、建议权、监督权", "在职工代表大会闭会期间，通过工会组织对企业执行职工代表大会决议和提案落实情况进行监督、检查", "法律法规规定的其他权利"]⟩
theorem rule_a57eea822575_29 (e : Evidence) (k : Nat) (s : String) (h : check_a57eea822575_29.items[k]? = some s) :
    (review check_a57eea822575_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a57eea822575_29 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a57eea822575_29 e k s h, applicable check_a57eea822575_29 e k s h⟩
example : probes check_a57eea822575_29 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十四条（节选）　商务、外事等有关部门应当按照各自职责，为市场主体提供下列支持发展对外贸易、参与境外投资的服务：（一）搭建对外贸易、境外投资交流平台；（二）提供出口、投资国家和地区相关政策法规以及国际惯例的信息；（三）预警、通报有关国家和地区政治、经济和社会重大风险以及对外贸易预警信息，并提供应对指导；（四）组织对外贸易、境外投资、贸易摩擦应对等方面的培训；（五）与对外贸易、境外投资相关的其他服务。
逐项履行核对
-/
def check_7582db11e014_14 : Rule := ⟨.duty, "商务、外事等有关部门应当按照各自职责，为市场主体提供下列支持发展对外贸易、参与境外投资的服务：", ["搭建对外贸易、境外投资交流平台", "提供出口、投资国家和地区相关政策法规以及国际惯例的信息", "预警、通报有关国家和地区政治、经济和社会重大风险以及对外贸易预警信息，并提供应对指导", "组织对外贸易、境外投资、贸易摩擦应对等方面的培训", "与对外贸易、境外投资相关的其他服务"]⟩
theorem rule_7582db11e014_14 (e : Evidence) (k : Nat) (s : String) (h : check_7582db11e014_14.items[k]? = some s) :
    (review check_7582db11e014_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7582db11e014_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7582db11e014_14 e k s h, applicable check_7582db11e014_14 e k s h⟩
example : probes check_7582db11e014_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十二条（节选）　科技中介服务机构可以为科技成果转化提供下列服务:（一）科技成果信息的搜集、筛选、分析、加工、发布；（二）科技成果的交易代理；（三）科技成果的价值评估；（四）科技成果转化人才培训；（五）科技创新创业孵化服务；（六）科技成果转化的其他服务。
逐项权限核对
-/
def check_b856d81d772a_22 : Rule := ⟨.option, "科技中介服务机构可以为科技成果转化提供下列服务:", ["科技成果信息的搜集、筛选、分析、加工、发布", "科技成果的交易代理", "科技成果的价值评估", "科技成果转化人才培训", "科技创新创业孵化服务", "科技成果转化的其他服务"]⟩
theorem rule_b856d81d772a_22 (e : Evidence) (k : Nat) (s : String) (h : check_b856d81d772a_22.items[k]? = some s) :
    (review check_b856d81d772a_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b856d81d772a_22 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_b856d81d772a_22 e k s h, applicable check_b856d81d772a_22 e k s h⟩
example : probes check_b856d81d772a_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十二条（节选）　农产品生产企业、农民专业合作社、家庭农场以及其他农民专业合作经济组织和种植养殖大户应当建立农产品生产记录，记载下列事项：（一）农产品品种、名称、数量及来源；（二）使用农业投入品的名称、来源、用法、用量和使用、停用的日期；（三）动物疫病、植物病虫草害的发生、防治以及动植物死亡、无害化销毁处理情况；（四）收获、屠宰或者捕捞的日期。
逐项履行核对
-/
def check_a962fe5dc407_22 : Rule := ⟨.duty, "农产品生产企业、农民专业合作社、家庭农场以及其他农民专业合作经济组织和种植养殖大户应当建立农产品生产记录，记载下列事项：", ["农产品品种、名称、数量及来源", "使用农业投入品的名称、来源、用法、用量和使用、停用的日期", "动物疫病、植物病虫草害的发生、防治以及动植物死亡、无害化销毁处理情况", "收获、屠宰或者捕捞的日期"]⟩
theorem rule_a962fe5dc407_22 (e : Evidence) (k : Nat) (s : String) (h : check_a962fe5dc407_22.items[k]? = some s) :
    (review check_a962fe5dc407_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a962fe5dc407_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a962fe5dc407_22 e k s h, applicable check_a962fe5dc407_22 e k s h⟩
example : probes check_a962fe5dc407_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第三十二条（节选）　县级以上人民政府农业农村主管部门实施农产品质量安全监督检查，行使下列职权：（一）对农产品生产基地和收购、贮存、运输场所或者设施进行现场检查；（二）向有关人员调查、了解农产品质量安全的有关情况；（三）查阅、复制与农产品质量安全有关的记录和其他资料；（四）查封、扣押经检测不符合农产品质量安全标准的农产品和农业投入品；（五）法律、行政法规规定的其他职权。
逐项职权核对
-/
def check_a962fe5dc407_32 : Rule := ⟨.power, "县级以上人民政府农业农村主管部门实施农产品质量安全监督检查，行使下列职权：", ["对农产品生产基地和收购、贮存、运输场所或者设施进行现场检查", "向有关人员调查、了解农产品质量安全的有关情况", "查阅、复制与农产品质量安全有关的记录和其他资料", "查封、扣押经检测不符合农产品质量安全标准的农产品和农业投入品", "法律、行政法规规定的其他职权"]⟩
theorem rule_a962fe5dc407_32 (e : Evidence) (k : Nat) (s : String) (h : check_a962fe5dc407_32.items[k]? = some s) :
    (review check_a962fe5dc407_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a962fe5dc407_32 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a962fe5dc407_32 e k s h, applicable check_a962fe5dc407_32 e k s h⟩
example : probes check_a962fe5dc407_32 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十五条（节选）　禁止在农村公路及公路用地范围内从事下列活动：（一）设置集贸市场；（二）堆放物料和其他障碍物；（三）挖砂、采石、挖沟引水；（四）非法设卡、收费、罚款和拦截车辆；（五）其他损坏、污染和影响农村公路畅通的行为。
逐项禁令核对
-/
def check_77511b143c63_35 : Rule := ⟨.prohibition, "禁止在农村公路及公路用地范围内从事下列活动：", ["设置集贸市场", "堆放物料和其他障碍物", "挖砂、采石、挖沟引水", "非法设卡、收费、罚款和拦截车辆", "其他损坏、污染和影响农村公路畅通的行为"]⟩
theorem rule_77511b143c63_35 (e : Evidence) (k : Nat) (s : String) (h : check_77511b143c63_35.items[k]? = some s) :
    (review check_77511b143c63_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_77511b143c63_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_77511b143c63_35 e k s h, applicable check_77511b143c63_35 e k s h⟩
example : probes check_77511b143c63_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二十二条（节选）　地方金融监督管理部门实施现场检查时，可以采取下列措施：（一）进入地方金融组织经营场所；（二）询问工作人员，要求其对有关检查事项作出说明；（三）查阅、复制与检查事项有关的文件、资料；（四）检查业务信息系统；（五）对可能灭失或者以后难以取得的文件、资料、电子设备等证据材料，依法予以先行登记保存；（六）法律、法规和国家规定可以采取的其他现场检查措施。
逐项权限核对
-/
def check_1397b993d278_22 : Rule := ⟨.option, "地方金融监督管理部门实施现场检查时，可以采取下列措施：", ["进入地方金融组织经营场所", "询问工作人员，要求其对有关检查事项作出说明", "查阅、复制与检查事项有关的文件、资料", "检查业务信息系统", "对可能灭失或者以后难以取得的文件、资料、电子设备等证据材料，依法予以先行登记保存", "法律、法规和国家规定可以采取的其他现场检查措施"]⟩
theorem rule_1397b993d278_22 (e : Evidence) (k : Nat) (s : String) (h : check_1397b993d278_22.items[k]? = some s) :
    (review check_1397b993d278_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1397b993d278_22 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_1397b993d278_22 e k s h, applicable check_1397b993d278_22 e k s h⟩
example : probes check_1397b993d278_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十五条（节选）　当事人可以依法自主选择下列化解纠纷途径：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）法律法规规定的其他途径。
逐项权限核对
-/
def check_45e59abc919f_25 : Rule := ⟨.option, "当事人可以依法自主选择下列化解纠纷途径：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "法律法规规定的其他途径"]⟩
theorem rule_45e59abc919f_25 (e : Evidence) (k : Nat) (s : String) (h : check_45e59abc919f_25.items[k]? = some s) :
    (review check_45e59abc919f_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_45e59abc919f_25 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_45e59abc919f_25 e k s h, applicable check_45e59abc919f_25 e k s h⟩
example : probes check_45e59abc919f_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十三条（节选）　农民专业合作社应当为每个成员设立成员账户，主要记载下列内容：（一）该成员的出资额；（二）量化为该成员的公积金份额；（三）该成员与本社的交易量（额）；（四）接受财政直接补助和他人捐赠形成的财产量化份额；（五）从农民专业合作社得到的盈余返还份额和剩余盈余分配。
逐项履行核对
-/
def check_df2309c455d7_13 : Rule := ⟨.duty, "农民专业合作社应当为每个成员设立成员账户，主要记载下列内容：", ["该成员的出资额", "量化为该成员的公积金份额", "该成员与本社的交易量（额）", "接受财政直接补助和他人捐赠形成的财产量化份额", "从农民专业合作社得到的盈余返还份额和剩余盈余分配"]⟩
theorem rule_df2309c455d7_13 (e : Evidence) (k : Nat) (s : String) (h : check_df2309c455d7_13.items[k]? = some s) :
    (review check_df2309c455d7_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df2309c455d7_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df2309c455d7_13 e k s h, applicable check_df2309c455d7_13 e k s h⟩
example : probes check_df2309c455d7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第二十一条（节选）　各级人民政府及农业农村主管部门、其他有关部门和组织，应当对农民专业合作社的建设和发展提供下列指导和服务：（一）开展农民专业合作社相关法律、法规的宣传教育，组织基层农民专业合作社辅导员和农民专业合作社经营管理人员进行专业知识和技术培训；（二）指导拟定农民专业合作社章程，引导农民专业合作社建立健全内部运行、财务会计和生产经营等管理制度，加强对农民专业合作社财务会计工作的监督；（三）引导农民专业合作社开展标准化生产和规模经营，推行绿色生产方式，发展循环农业，落实农产品质量安全管理、控制和追溯制度；（四）扶持农民专业合作社通过农业会展、网络销售等形式营销农产品。
逐项履行核对
-/
def check_df2309c455d7_21 : Rule := ⟨.duty, "各级人民政府及农业农村主管部门、其他有关部门和组织，应当对农民专业合作社的建设和发展提供下列指导和服务：", ["开展农民专业合作社相关法律、法规的宣传教育，组织基层农民专业合作社辅导员和农民专业合作社经营管理人员进行专业知识和技术培训", "指导拟定农民专业合作社章程，引导农民专业合作社建立健全内部运行、财务会计和生产经营等管理制度，加强对农民专业合作社财务会计工作的监督", "引导农民专业合作社开展标准化生产和规模经营，推行绿色生产方式，发展循环农业，落实农产品质量安全管理、控制和追溯制度", "扶持农民专业合作社通过农业会展、网络销售等形式营销农产品"]⟩
theorem rule_df2309c455d7_21 (e : Evidence) (k : Nat) (s : String) (h : check_df2309c455d7_21.items[k]? = some s) :
    (review check_df2309c455d7_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df2309c455d7_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df2309c455d7_21 e k s h, applicable check_df2309c455d7_21 e k s h⟩
example : probes check_df2309c455d7_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十九条（节选）　县级以上人民政府民政部门和其他有关部门应当完善慈善信息公开制度，及时向社会公开下列慈善信息：（一）慈善组织登记事项；（二）慈善信托备案、终止事项；（三）具有公开募捐资格的慈善组织名单；（四）具有出具公益性捐赠税前扣除票据资格的慈善组织名单；（五）对慈善活动的税收优惠、资助补贴等促进措施；（六）向慈善组织购买服务的信息；（七）对慈善组织、慈善信托检查、评估的结果；（八）对慈善组织、慈善信托的受托人和其他组织以及个人的表彰、处罚结果；（九）法律、法规规定应当公开的其他信息。
逐项履行核对
-/
def check_60c3ae8f77e9_19 : Rule := ⟨.duty, "县级以上人民政府民政部门和其他有关部门应当完善慈善信息公开制度，及时向社会公开下列慈善信息：", ["慈善组织登记事项", "慈善信托备案、终止事项", "具有公开募捐资格的慈善组织名单", "具有出具公益性捐赠税前扣除票据资格的慈善组织名单", "对慈善活动的税收优惠、资助补贴等促进措施", "向慈善组织购买服务的信息", "对慈善组织、慈善信托检查、评估的结果", "对慈善组织、慈善信托的受托人和其他组织以及个人的表彰、处罚结果", "法律、法规规定应当公开的其他信息"]⟩
theorem rule_60c3ae8f77e9_19 (e : Evidence) (k : Nat) (s : String) (h : check_60c3ae8f77e9_19.items[k]? = some s) :
    (review check_60c3ae8f77e9_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_60c3ae8f77e9_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_60c3ae8f77e9_19 e k s h, applicable check_60c3ae8f77e9_19 e k s h⟩
example : probes check_60c3ae8f77e9_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十三条（节选）　禁止实施下列行为侵犯民营经济组织经营自主权：（一）违法干预应当由民营经济组织自主决策的事项；（二）没有法律、行政法规依据，强制要求参加商业保险；（三）没有法律、法规依据，强制要求参加或者退出行业协会商会、学会等社会组织；（四）没有法律、法规依据，强制或者变相强制参加评比、达标、表彰、培训、考核、考试以及类似活动，或者借前述活动向市场主体收费或者变相收费；（五）法律、法规禁止的其他侵犯民营经济组织经营自主权行为。
逐项禁令核对
-/
def check_3156a40e9e32_53 : Rule := ⟨.prohibition, "禁止实施下列行为侵犯民营经济组织经营自主权：", ["违法干预应当由民营经济组织自主决策的事项", "没有法律、行政法规依据，强制要求参加商业保险", "没有法律、法规依据，强制要求参加或者退出行业协会商会、学会等社会组织", "没有法律、法规依据，强制或者变相强制参加评比、达标、表彰、培训、考核、考试以及类似活动，或者借前述活动向市场主体收费或者变相收费", "法律、法规禁止的其他侵犯民营经济组织经营自主权行为"]⟩
theorem rule_3156a40e9e32_53 (e : Evidence) (k : Nat) (s : String) (h : check_3156a40e9e32_53.items[k]? = some s) :
    (review check_3156a40e9e32_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3156a40e9e32_53 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3156a40e9e32_53 e k s h, applicable check_3156a40e9e32_53 e k s h⟩
example : probes check_3156a40e9e32_53 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第九条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参加与其自身能力相适应的志愿服务活动；（三）知悉志愿服务活动真实、准确、完整的信息；（四）获得参加志愿服务活动必要的条件和保障；（五）参加志愿服务活动所需的知识、技能培训；（六）无偿获取本人的志愿服务记录证明；（七）对志愿服务组织的工作进行监督，提出意见和建议；（八）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_66b8747fe55b_9 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿参加与其自身能力相适应的志愿服务活动", "知悉志愿服务活动真实、准确、完整的信息", "获得参加志愿服务活动必要的条件和保障", "参加志愿服务活动所需的知识、技能培训", "无偿获取本人的志愿服务记录证明", "对志愿服务组织的工作进行监督，提出意见和建议", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_66b8747fe55b_9 (e : Evidence) (k : Nat) (s : String) (h : check_66b8747fe55b_9.items[k]? = some s) :
    (review check_66b8747fe55b_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_66b8747fe55b_9 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_66b8747fe55b_9 e k s h, applicable check_66b8747fe55b_9 e k s h⟩
example : probes check_66b8747fe55b_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十七条（节选）　禁止从事含有下列内容的文化经营活动：（一）危害国家主权、统一和领土完整的；（二）危害国家安全、荣誉和社会稳定的；（三）煽动民族分裂、破坏民族团结的；（四）泄露国家秘密的；（五）宣扬淫秽、色情、赌博或者渲染暴力的；（六）诽谤、侮辱他人，侵害他人合法权益的；（七）危害社会公德或者民族优秀文化传统的；（八）宣扬邪教、迷信的；（九）法律法规规定的其他禁止内容。
逐项禁令核对
-/
def check_fe34fe33036a_17 : Rule := ⟨.prohibition, "禁止从事含有下列内容的文化经营活动：", ["危害国家主权、统一和领土完整的", "危害国家安全、荣誉和社会稳定的", "煽动民族分裂、破坏民族团结的", "泄露国家秘密的", "宣扬淫秽、色情、赌博或者渲染暴力的", "诽谤、侮辱他人，侵害他人合法权益的", "危害社会公德或者民族优秀文化传统的", "宣扬邪教、迷信的", "法律法规规定的其他禁止内容"]⟩
theorem rule_fe34fe33036a_17 (e : Evidence) (k : Nat) (s : String) (h : check_fe34fe33036a_17.items[k]? = some s) :
    (review check_fe34fe33036a_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fe34fe33036a_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_fe34fe33036a_17 e k s h, applicable check_fe34fe33036a_17 e k s h⟩
example : probes check_fe34fe33036a_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十七条（节选）　旅游者合法权益受到侵害或者与旅游经营者发生纠纷的，可以选择下列方式解决：（一）双方协商；（二）向旅游、履行工商管理职责的部门或者消费者权益保护委员会投诉；（三）申请当地旅游行业组织调解；（四）依法申请仲裁；（五）依法向人民法院提起诉讼。
逐项权限核对
-/
def check_950f5ebbbdd9_37 : Rule := ⟨.option, "旅游者合法权益受到侵害或者与旅游经营者发生纠纷的，可以选择下列方式解决：", ["双方协商", "向旅游、履行工商管理职责的部门或者消费者权益保护委员会投诉", "申请当地旅游行业组织调解", "依法申请仲裁", "依法向人民法院提起诉讼"]⟩
theorem rule_950f5ebbbdd9_37 (e : Evidence) (k : Nat) (s : String) (h : check_950f5ebbbdd9_37.items[k]? = some s) :
    (review check_950f5ebbbdd9_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_950f5ebbbdd9_37 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_950f5ebbbdd9_37 e k s h, applicable check_950f5ebbbdd9_37 e k s h⟩
example : probes check_950f5ebbbdd9_37 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十八条（节选）　旅游经营者享有下列权利：（一）拒绝违反法律、法规规定的检查、收费、摊派；（二）拒绝旅游者提出的违反法律、法规和社会公德的要求或者超出旅游合同约定的不合理要求；（三）尚未公开的旅游线路、营销计划、销售渠道、客户名单等商业秘密受法律保护；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_950f5ebbbdd9_38 : Rule := ⟨.right, "旅游经营者享有下列权利：", ["拒绝违反法律、法规规定的检查、收费、摊派", "拒绝旅游者提出的违反法律、法规和社会公德的要求或者超出旅游合同约定的不合理要求", "尚未公开的旅游线路、营销计划、销售渠道、客户名单等商业秘密受法律保护", "法律、法规规定的其他权利"]⟩
theorem rule_950f5ebbbdd9_38 (e : Evidence) (k : Nat) (s : String) (h : check_950f5ebbbdd9_38.items[k]? = some s) :
    (review check_950f5ebbbdd9_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_950f5ebbbdd9_38 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_950f5ebbbdd9_38 e k s h, applicable check_950f5ebbbdd9_38 e k s h⟩
example : probes check_950f5ebbbdd9_38 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第四十四条（节选）　无线电管理机构进行监督检查时，有权采取下列措施：（一）进行现场检查、勘验、取证；（二）要求被检查的单位和个人提供有关材料和文件；（三）询问当事人和证人，制作询问笔录；（四）对非法的无线电发射活动，可以暂扣无线电发射设备或者查封无线电台（站），必要时可以采取技术性阻断措施；（五）对非法使用的无线电发射设备或者辐射无线电波的非无线电设备等证据予以先行登记保存。
逐项权利核对
-/
def check_679c8df46a00_44 : Rule := ⟨.right, "无线电管理机构进行监督检查时，有权采取下列措施：", ["进行现场检查、勘验、取证", "要求被检查的单位和个人提供有关材料和文件", "询问当事人和证人，制作询问笔录", "对非法的无线电发射活动，可以暂扣无线电发射设备或者查封无线电台（站），必要时可以采取技术性阻断措施", "对非法使用的无线电发射设备或者辐射无线电波的非无线电设备等证据予以先行登记保存"]⟩
theorem rule_679c8df46a00_44 (e : Evidence) (k : Nat) (s : String) (h : check_679c8df46a00_44.items[k]? = some s) :
    (review check_679c8df46a00_44 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_679c8df46a00_44 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_679c8df46a00_44 e k s h, applicable check_679c8df46a00_44 e k s h⟩
example : probes check_679c8df46a00_44 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十八条（节选）　禁止侵占、毁坏、擅自移动或者擅自使用下列水文监测设施：（一）水文缆道、水位观测平台及其附属设施；（二）水文监测仪器、设备；（三）水文监测场地、地下水监测井、水文测站站房、水文测船及测船码头；（四）水文监测标志、专用道路、水文通信设施以及附属设施；（五）用于水文监测的供电、供水设施；（六）为水文测站提供专项服务的其他设施。
逐项禁令核对
-/
def check_bca1ff00ceb9_28 : Rule := ⟨.prohibition, "禁止侵占、毁坏、擅自移动或者擅自使用下列水文监测设施：", ["水文缆道、水位观测平台及其附属设施", "水文监测仪器、设备", "水文监测场地、地下水监测井、水文测站站房、水文测船及测船码头", "水文监测标志、专用道路、水文通信设施以及附属设施", "用于水文监测的供电、供水设施", "为水文测站提供专项服务的其他设施"]⟩
theorem rule_bca1ff00ceb9_28 (e : Evidence) (k : Nat) (s : String) (h : check_bca1ff00ceb9_28.items[k]? = some s) :
    (review check_bca1ff00ceb9_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bca1ff00ceb9_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bca1ff00ceb9_28 e k s h, applicable check_bca1ff00ceb9_28 e k s h⟩
example : probes check_bca1ff00ceb9_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十三条（节选）　乡（镇）人民政府和街道办事处履行下列消防工作职责：（一）组织、指导、督促本区域内的单位和个人做好消防工作；（二）指导、支持、帮助村（居）民委员会开展群众性消防工作；（三）利用城市网格化等综合管理平台开展消防安全工作；（四）组织做好火灾事故善后处理相关工作；（五）法律、法规规定的其他消防工作职责。
逐项分工核对
-/
def check_797aea3f5e44_13 : Rule := ⟨.responsibility, "乡（镇）人民政府和街道办事处履行下列消防工作职责：", ["组织、指导、督促本区域内的单位和个人做好消防工作", "指导、支持、帮助村（居）民委员会开展群众性消防工作", "利用城市网格化等综合管理平台开展消防安全工作", "组织做好火灾事故善后处理相关工作", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_797aea3f5e44_13 (e : Evidence) (k : Nat) (s : String) (h : check_797aea3f5e44_13.items[k]? = some s) :
    (review check_797aea3f5e44_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_797aea3f5e44_13 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_797aea3f5e44_13 e k s h, applicable check_797aea3f5e44_13 e k s h⟩
example : probes check_797aea3f5e44_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第二十七条（节选）　公民应当养成文明健康的卫生习惯，自觉遵守下列公共卫生文明行为规范：（一）不随地吐痰、吐口香糖；（二）不乱扔果皮、纸屑、烟蒂、废旧电池；（三）不露天焚烧落叶、冥纸等产生烟尘污染的物质；（四）不随意倾倒、抛撒、堆放或者焚烧生活垃圾；（五）不随地便溺；（六）在公共场所咳嗽、打喷嚏时遮掩口鼻；（七）呼吸道有不适症状时佩戴口罩；（八）自觉保持勤洗手、分餐公筷等卫生习惯；（九）法律、法规规定的其他公共卫生方面的文明行为规范。
逐项履行核对
-/
def check_e5f7a5454c9e_27 : Rule := ⟨.duty, "公民应当养成文明健康的卫生习惯，自觉遵守下列公共卫生文明行为规范：", ["不随地吐痰、吐口香糖", "不乱扔果皮、纸屑、烟蒂、废旧电池", "不露天焚烧落叶、冥纸等产生烟尘污染的物质", "不随意倾倒、抛撒、堆放或者焚烧生活垃圾", "不随地便溺", "在公共场所咳嗽、打喷嚏时遮掩口鼻", "呼吸道有不适症状时佩戴口罩", "自觉保持勤洗手、分餐公筷等卫生习惯", "法律、法规规定的其他公共卫生方面的文明行为规范"]⟩
theorem rule_e5f7a5454c9e_27 (e : Evidence) (k : Nat) (s : String) (h : check_e5f7a5454c9e_27.items[k]? = some s) :
    (review check_e5f7a5454c9e_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e5f7a5454c9e_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e5f7a5454c9e_27 e k s h, applicable check_e5f7a5454c9e_27 e k s h⟩
example : probes check_e5f7a5454c9e_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十六条（节选）　物业管理区域内，已交付的专有部分面积超过建筑物总面积百分之五十或者首批物业交付满三年的，建设单位应当向县级人民政府物业管理主管部门和街道办事处（乡镇人民政府）报送下列筹备首次业主大会会议所需的文件资料：（一）物业管理区域划分资料；（二）房屋等建筑物面积清册；（三）业主名册；（四）建筑规划总平面图；（五）共用设施设备的交接资料；（六）物业服务用房配置确认资料；（七）其他有关的文件资料。
逐项履行核对
-/
def check_4e5abe519af4_16 : Rule := ⟨.duty, "物业管理区域内，已交付的专有部分面积超过建筑物总面积百分之五十或者首批物业交付满三年的，建设单位应当向县级人民政府物业管理主管部门和街道办事处（乡镇人民政府）报送下列筹备首次业主大会会议所需的文件资料：", ["物业管理区域划分资料", "房屋等建筑物面积清册", "业主名册", "建筑规划总平面图", "共用设施设备的交接资料", "物业服务用房配置确认资料", "其他有关的文件资料"]⟩
theorem rule_4e5abe519af4_16 (e : Evidence) (k : Nat) (s : String) (h : check_4e5abe519af4_16.items[k]? = some s) :
    (review check_4e5abe519af4_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4e5abe519af4_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4e5abe519af4_16 e k s h, applicable check_4e5abe519af4_16 e k s h⟩
example : probes check_4e5abe519af4_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十八条（节选）　业主委员会应当在物业管理区域内显著位置和智慧物业管理公共服务平台向业主公开下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）专项维修资金的筹集、使用情况；（五）业主共有资金的收入、使用、分配情况；（六）占用业主共有的道路或者其他场地用于停放汽车车位的管理使用情况；（七）业主大会和业主委员会工作经费的收支情况；（八）其他应当向业主公开的情况和资料。
逐项履行核对
-/
def check_4e5abe519af4_28 : Rule := ⟨.duty, "业主委员会应当在物业管理区域内显著位置和智慧物业管理公共服务平台向业主公开下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "专项维修资金的筹集、使用情况", "业主共有资金的收入、使用、分配情况", "占用业主共有的道路或者其他场地用于停放汽车车位的管理使用情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_4e5abe519af4_28 (e : Evidence) (k : Nat) (s : String) (h : check_4e5abe519af4_28.items[k]? = some s) :
    (review check_4e5abe519af4_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4e5abe519af4_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4e5abe519af4_28 e k s h, applicable check_4e5abe519af4_28 e k s h⟩
example : probes check_4e5abe519af4_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十三条（节选）　科普工作应当结合实际，采取下列形式组织开展：（一）举办科学技术活动周、科普日、科普讲座和科普展览；（二）举办科普论坛和科普产品博览会；（三）创作、编写、出版、传播科普、科幻作品或者读物；（四）组织文化、科学技术、卫生等面向基层的科普活动以及新技术推广、科学技术竞赛和创新创业大赛等活动；（五）开展与科学技术创新有关的咨询、服务、培训和试验示范等活动；（六）创建各种类型的科普基地和科普示范单位；（七）开展科学技术创新宣传、科学考察和科普夏（冬）令营等活动；（八）社会公众易于理解、接受和参与的其他形式。
逐项履行核对
-/
def check_253f3f6f4997_13 : Rule := ⟨.duty, "科普工作应当结合实际，采取下列形式组织开展：", ["举办科学技术活动周、科普日、科普讲座和科普展览", "举办科普论坛和科普产品博览会", "创作、编写、出版、传播科普、科幻作品或者读物", "组织文化、科学技术、卫生等面向基层的科普活动以及新技术推广、科学技术竞赛和创新创业大赛等活动", "开展与科学技术创新有关的咨询、服务、培训和试验示范等活动", "创建各种类型的科普基地和科普示范单位", "开展科学技术创新宣传、科学考察和科普夏（冬）令营等活动", "社会公众易于理解、接受和参与的其他形式"]⟩
theorem rule_253f3f6f4997_13 (e : Evidence) (k : Nat) (s : String) (h : check_253f3f6f4997_13.items[k]? = some s) :
    (review check_253f3f6f4997_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_253f3f6f4997_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_253f3f6f4997_13 e k s h, applicable check_253f3f6f4997_13 e k s h⟩
example : probes check_253f3f6f4997_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十六条（节选）　科普组织和科普工作者享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）从事科普研究、创作，依法出版科普书刊，参加学术交流；（三）申请科普项目及其经费，获得科普创作资金和出版资金的资助；（四）依法获得与科普有关的资助、捐赠和优惠待遇；（五）依法兴办与科普有关的经济实体，获取报酬；（六）提出加强和改进科普工作的批评、意见和建议；（七）法律、法规规定的其他权利。
逐项权利核对
-/
def check_253f3f6f4997_16 : Rule := ⟨.right, "科普组织和科普工作者享有下列权利：", ["依法创办或者参加科普组织，自主开展科普活动", "从事科普研究、创作，依法出版科普书刊，参加学术交流", "申请科普项目及其经费，获得科普创作资金和出版资金的资助", "依法获得与科普有关的资助、捐赠和优惠待遇", "依法兴办与科普有关的经济实体，获取报酬", "提出加强和改进科普工作的批评、意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_253f3f6f4997_16 (e : Evidence) (k : Nat) (s : String) (h : check_253f3f6f4997_16.items[k]? = some s) :
    (review check_253f3f6f4997_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_253f3f6f4997_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_253f3f6f4997_16 e k s h, applicable check_253f3f6f4997_16 e k s h⟩
example : probes check_253f3f6f4997_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第三十条（节选）　公共机构应当厉行节约，杜绝浪费，带头使用节能产品、设备，提高能源利用效率，开展下列节能管理工作：（一）制定年度节能目标和实施方案，有针对性地采取节能管理或者节能改造措施；（二）加强能源消费计量和监督管理，定期报告能源消费状况；（三）对重点用能部位的用能情况实行监测，采取有效措施降低能耗。
逐项履行核对
-/
def check_2b082d3eb167_30 : Rule := ⟨.duty, "公共机构应当厉行节约，杜绝浪费，带头使用节能产品、设备，提高能源利用效率，开展下列节能管理工作：", ["制定年度节能目标和实施方案，有针对性地采取节能管理或者节能改造措施", "加强能源消费计量和监督管理，定期报告能源消费状况", "对重点用能部位的用能情况实行监测，采取有效措施降低能耗"]⟩
theorem rule_2b082d3eb167_30 (e : Evidence) (k : Nat) (s : String) (h : check_2b082d3eb167_30.items[k]? = some s) :
    (review check_2b082d3eb167_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b082d3eb167_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2b082d3eb167_30 e k s h, applicable check_2b082d3eb167_30 e k s h⟩
example : probes check_2b082d3eb167_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第二十条（节选）　县级以上人民政府住房城乡建设、地震工作主管部门应当组织为农村村民住宅建设提供下列抗震技术指导和服务：（一）开展农村住宅实用抗震技术的研究开发，制定农村住宅建设技术标准，编制适合不同地区、不同需求的农村住宅抗震设计图集和施工技术指南，并向建房农民免费提供；（二）开展地震环境和场地条件勘察，提供地震环境、建房选址技术咨询和技术服务，为农村住宅建设选址、确定抗震设防要求提供依据；（三）开展农村建筑工匠建筑抗震基础知识、房屋结构抗震方法、房屋抗震加固等施工技术培训；（四）开展农村村民住宅抗震性能调查研究和防震减灾知识的宣传普及。
逐项履行核对
-/
def check_ef08af2fbc0a_20 : Rule := ⟨.duty, "县级以上人民政府住房城乡建设、地震工作主管部门应当组织为农村村民住宅建设提供下列抗震技术指导和服务：", ["开展农村住宅实用抗震技术的研究开发，制定农村住宅建设技术标准，编制适合不同地区、不同需求的农村住宅抗震设计图集和施工技术指南，并向建房农民免费提供", "开展地震环境和场地条件勘察，提供地震环境、建房选址技术咨询和技术服务，为农村住宅建设选址、确定抗震设防要求提供依据", "开展农村建筑工匠建筑抗震基础知识、房屋结构抗震方法、房屋抗震加固等施工技术培训", "开展农村村民住宅抗震性能调查研究和防震减灾知识的宣传普及"]⟩
theorem rule_ef08af2fbc0a_20 (e : Evidence) (k : Nat) (s : String) (h : check_ef08af2fbc0a_20.items[k]? = some s) :
    (review check_ef08af2fbc0a_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ef08af2fbc0a_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ef08af2fbc0a_20 e k s h, applicable check_ef08af2fbc0a_20 e k s h⟩
example : probes check_ef08af2fbc0a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十条（节选）　传承人享有下列权利：（一）传授、展示技艺；（二）开展讲学、文艺创作和学术研究等活动；（三）提出非物质文化遗产保护的意见、建议；（四）申请县级以上人民政府有关部门对传承活动给予支持；（五）获得县级以上人民政府给予的补助和奖励；（六）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_68013b865e6c_20 : Rule := ⟨.right, "传承人享有下列权利：", ["传授、展示技艺", "开展讲学、文艺创作和学术研究等活动", "提出非物质文化遗产保护的意见、建议", "申请县级以上人民政府有关部门对传承活动给予支持", "获得县级以上人民政府给予的补助和奖励", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_68013b865e6c_20 (e : Evidence) (k : Nat) (s : String) (h : check_68013b865e6c_20.items[k]? = some s) :
    (review check_68013b865e6c_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_68013b865e6c_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_68013b865e6c_20 e k s h, applicable check_68013b865e6c_20 e k s h⟩
example : probes check_68013b865e6c_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十三条（节选）　管委会应当采取有效措施，监督有关单位和个人做好下列环境卫生工作：（一）污水处理达标排放；（二）垃圾及时清运、处置；（三）酒店、宾馆等安装油烟净化处理设备；（四）空调、锅炉、油烟净化器以及其他电机设备，采取降噪、隔噪措施；（五）禁止使用高音喇叭；（六）其他环境卫生工作。
逐项履行核对
-/
def check_f60178427837_23 : Rule := ⟨.duty, "管委会应当采取有效措施，监督有关单位和个人做好下列环境卫生工作：", ["污水处理达标排放", "垃圾及时清运、处置", "酒店、宾馆等安装油烟净化处理设备", "空调、锅炉、油烟净化器以及其他电机设备，采取降噪、隔噪措施", "禁止使用高音喇叭", "其他环境卫生工作"]⟩
theorem rule_f60178427837_23 (e : Evidence) (k : Nat) (s : String) (h : check_f60178427837_23.items[k]? = some s) :
    (review check_f60178427837_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f60178427837_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f60178427837_23 e k s h, applicable check_f60178427837_23 e k s h⟩
example : probes check_f60178427837_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
