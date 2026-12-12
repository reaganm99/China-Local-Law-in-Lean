import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十九条（节选）　公共图书馆应当免费向社会公众提供下列基本服务：（一）文献信息的查询、借阅、普通参考咨询；（二）阅览室、自习室等公共空间设施场地的开放；（三）公益讲座、阅读推广、培训、展览等社会教育活动；（四）提供饮用水等便民服务；（五）国家和省规定的其他免费服务项目。
逐项履行核对
-/
def check_50741d75a530_29 : Rule := ⟨.duty, "公共图书馆应当免费向社会公众提供下列基本服务：", ["文献信息的查询、借阅、普通参考咨询", "阅览室、自习室等公共空间设施场地的开放", "公益讲座、阅读推广、培训、展览等社会教育活动", "提供饮用水等便民服务", "国家和省规定的其他免费服务项目"]⟩
theorem rule_50741d75a530_29 (e : Evidence) (k : Nat) (s : String) (h : check_50741d75a530_29.items[k]? = some s) :
    (review check_50741d75a530_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_50741d75a530_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_50741d75a530_29 e k s h, applicable check_50741d75a530_29 e k s h⟩
example : probes check_50741d75a530_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十一条（节选）　读者在公共图书馆内享有下列权利：（一）获悉公共图书馆基本信息和服务信息；（二）免费、平等获得公共图书馆基本服务；（三）依照有关规定获得公共图书馆提供的其他服务；（四）对公共图书馆的运营和管理进行监督；（五）向公共图书馆或者文化主管部门提出意见和建议。
逐项权利核对
-/
def check_50741d75a530_41 : Rule := ⟨.right, "读者在公共图书馆内享有下列权利：", ["获悉公共图书馆基本信息和服务信息", "免费、平等获得公共图书馆基本服务", "依照有关规定获得公共图书馆提供的其他服务", "对公共图书馆的运营和管理进行监督", "向公共图书馆或者文化主管部门提出意见和建议"]⟩
theorem rule_50741d75a530_41 (e : Evidence) (k : Nat) (s : String) (h : check_50741d75a530_41.items[k]? = some s) :
    (review check_50741d75a530_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_50741d75a530_41 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_50741d75a530_41 e k s h, applicable check_50741d75a530_41 e k s h⟩
example : probes check_50741d75a530_41 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十九条（节选）　养老机构应当为入住老年人提供下列服务：（一）满足日常生活需求的集中住宿、营养膳食、生活起居照料、洗涤与清洁卫生、室内外活动等生活照料服务；（二）情绪疏导、心理支持等精神慰藉服务；（三）适合老年人的文化、教育、体育、娱乐等服务；（四）建立24小时值班制度，做好安全保障工作；（五）建立老年人信息档案，收集和妥善保管服务协议等相关资料，档案的保管期限不少于服务协议期满后五年；（六）其他适合老年人的服务。
逐项履行核对
-/
def check_1fe3565e0c3c_39 : Rule := ⟨.duty, "养老机构应当为入住老年人提供下列服务：", ["满足日常生活需求的集中住宿、营养膳食、生活起居照料、洗涤与清洁卫生、室内外活动等生活照料服务", "情绪疏导、心理支持等精神慰藉服务", "适合老年人的文化、教育、体育、娱乐等服务", "建立24小时值班制度，做好安全保障工作", "建立老年人信息档案，收集和妥善保管服务协议等相关资料，档案的保管期限不少于服务协议期满后五年", "其他适合老年人的服务"]⟩
theorem rule_1fe3565e0c3c_39 (e : Evidence) (k : Nat) (s : String) (h : check_1fe3565e0c3c_39.items[k]? = some s) :
    (review check_1fe3565e0c3c_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1fe3565e0c3c_39 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1fe3565e0c3c_39 e k s h, applicable check_1fe3565e0c3c_39 e k s h⟩
example : probes check_1fe3565e0c3c_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第八条（节选）　劳动和社会保障行政部门依法履行下列监察职责：（一）宣传、执行劳动和社会保障法律、法规；（二）监督检查用人单位、劳动和社会保障服务机构遵守劳动和社会保障法律、法规的情况；（三）受理违反劳动和社会保障法律、法规行为的举报和投诉；（四）纠正和查处违反劳动和社会保障法律、法规的行为；（五）法律、法规规定的其他监察职责。
逐项分工核对
-/
def check_09dc49391441_8 : Rule := ⟨.responsibility, "劳动和社会保障行政部门依法履行下列监察职责：", ["宣传、执行劳动和社会保障法律、法规", "监督检查用人单位、劳动和社会保障服务机构遵守劳动和社会保障法律、法规的情况", "受理违反劳动和社会保障法律、法规行为的举报和投诉", "纠正和查处违反劳动和社会保障法律、法规的行为", "法律、法规规定的其他监察职责"]⟩
theorem rule_09dc49391441_8 (e : Evidence) (k : Nat) (s : String) (h : check_09dc49391441_8.items[k]? = some s) :
    (review check_09dc49391441_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_09dc49391441_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_09dc49391441_8 e k s h, applicable check_09dc49391441_8 e k s h⟩
example : probes check_09dc49391441_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第二十条（节选）　司法鉴定人享有下列权利：（一）依法独立进行司法鉴定；（二）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人和见证人等；（三）要求委托人无偿提供鉴定所需要的鉴定材料；（四）进行鉴定所必需的检验、检查和模拟实验；（五）拒绝接受不合法、不具备鉴定条件或者超出登记业务范围的鉴定委托；（六）拒绝解决、回答与鉴定无关的问题；（七）鉴定意见不一致时，保留不同意见；（八）依法获得报酬；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_8d9affa2c75a_20 : Rule := ⟨.right, "司法鉴定人享有下列权利：", ["依法独立进行司法鉴定", "了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人和见证人等", "要求委托人无偿提供鉴定所需要的鉴定材料", "进行鉴定所必需的检验、检查和模拟实验", "拒绝接受不合法、不具备鉴定条件或者超出登记业务范围的鉴定委托", "拒绝解决、回答与鉴定无关的问题", "鉴定意见不一致时，保留不同意见", "依法获得报酬", "法律、法规规定的其他权利"]⟩
theorem rule_8d9affa2c75a_20 (e : Evidence) (k : Nat) (s : String) (h : check_8d9affa2c75a_20.items[k]? = some s) :
    (review check_8d9affa2c75a_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8d9affa2c75a_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8d9affa2c75a_20 e k s h, applicable check_8d9affa2c75a_20 e k s h⟩
example : probes check_8d9affa2c75a_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第八条（节选）　合同当事人不得有下列损害他人利益的行为：（一）以虚假的财产权利提供合同担保；（二）以虚构的单位或者冒用他人的名义订立合同；（三）利用虚假广告或信息，以高额利润诱使他人订立合同，骗取中介费、立项费、保证金、培训费、设备费等费用；（四）当事人无实际履约能力，采取欺诈手段订立或者履行合同，骗取对方当事人的价款、酬金或者货物；（五）为他人实施合同违法行为提供印章、营业执照、证明、银行账号、凭证及其他便利条件；（六）其他以欺诈、胁迫手段订立合同损害他人利益的行为。
逐项禁令核对
-/
def check_9334f90994ee_8 : Rule := ⟨.prohibition, "合同当事人不得有下列损害他人利益的行为：", ["以虚假的财产权利提供合同担保", "以虚构的单位或者冒用他人的名义订立合同", "利用虚假广告或信息，以高额利润诱使他人订立合同，骗取中介费、立项费、保证金、培训费、设备费等费用", "当事人无实际履约能力，采取欺诈手段订立或者履行合同，骗取对方当事人的价款、酬金或者货物", "为他人实施合同违法行为提供印章、营业执照、证明、银行账号、凭证及其他便利条件", "其他以欺诈、胁迫手段订立合同损害他人利益的行为"]⟩
theorem rule_9334f90994ee_8 (e : Evidence) (k : Nat) (s : String) (h : check_9334f90994ee_8.items[k]? = some s) :
    (review check_9334f90994ee_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9334f90994ee_8 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9334f90994ee_8 e k s h, applicable check_9334f90994ee_8 e k s h⟩
example : probes check_9334f90994ee_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十二条（节选）　县级以上人民政府应当采取下列措施加强散煤污染治理：（一）制定散煤管理以及防治散煤污染的奖励、补助政策；（二）禁止销售不符合散煤质量标准的煤炭；（三）在城市建成区推行划定散煤禁燃区；（四）推广使用洁净型煤、优质煤炭；（五）推广使用民用清洁燃烧炉具，淘汰低效高污染排放炉具；（六）推广使用清洁低碳能源、集中供热替代散煤；（七）推广使用节能材料，推进建筑节能。
逐项履行核对
-/
def check_5be3f7717b57_32 : Rule := ⟨.duty, "县级以上人民政府应当采取下列措施加强散煤污染治理：", ["制定散煤管理以及防治散煤污染的奖励、补助政策", "禁止销售不符合散煤质量标准的煤炭", "在城市建成区推行划定散煤禁燃区", "推广使用洁净型煤、优质煤炭", "推广使用民用清洁燃烧炉具，淘汰低效高污染排放炉具", "推广使用清洁低碳能源、集中供热替代散煤", "推广使用节能材料，推进建筑节能"]⟩
theorem rule_5be3f7717b57_32 (e : Evidence) (k : Nat) (s : String) (h : check_5be3f7717b57_32.items[k]? = some s) :
    (review check_5be3f7717b57_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5be3f7717b57_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5be3f7717b57_32 e k s h, applicable check_5be3f7717b57_32 e k s h⟩
example : probes check_5be3f7717b57_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十六条（节选）　县级以上人民政府应急管理部门依法履行下列综合监督管理职责：（一）组织实施安全生产法律、法规和标准，组织编制安全生产专项规划、计划，制定、修订安全生产制度、措施；（二）组织编制生产安全事故应急救援预案，综合协调生产安全事故应急救援，组织开展事故调查处理，监督事故责任追究和整改落实；（三）安全生产形势综合分析和生产安全事故统计，发布安全生产信息；（四）开展安全生产宣传教育，组织、指导、监督特种作业人员的培训、考核；（五）法律、法规和本级人民政府规定的其他职责。
逐项分工核对
-/
def check_aada10e7d458_46 : Rule := ⟨.responsibility, "县级以上人民政府应急管理部门依法履行下列综合监督管理职责：", ["组织实施安全生产法律、法规和标准，组织编制安全生产专项规划、计划，制定、修订安全生产制度、措施", "组织编制生产安全事故应急救援预案，综合协调生产安全事故应急救援，组织开展事故调查处理，监督事故责任追究和整改落实", "安全生产形势综合分析和生产安全事故统计，发布安全生产信息", "开展安全生产宣传教育，组织、指导、监督特种作业人员的培训、考核", "法律、法规和本级人民政府规定的其他职责"]⟩
theorem rule_aada10e7d458_46 (e : Evidence) (k : Nat) (s : String) (h : check_aada10e7d458_46.items[k]? = some s) :
    (review check_aada10e7d458_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aada10e7d458_46 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_aada10e7d458_46 e k s h, applicable check_aada10e7d458_46 e k s h⟩
example : probes check_aada10e7d458_46 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律法规规定的其他权利。
逐项权利核对
-/
def check_8ce4bcdbcd26_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律法规规定的其他权利"]⟩
theorem rule_8ce4bcdbcd26_7 (e : Evidence) (k : Nat) (s : String) (h : check_8ce4bcdbcd26_7.items[k]? = some s) :
    (review check_8ce4bcdbcd26_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ce4bcdbcd26_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8ce4bcdbcd26_7 e k s h, applicable check_8ce4bcdbcd26_7 e k s h⟩
example : probes check_8ce4bcdbcd26_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十一条（节选）　市场监督管理部门对广告活动进行监督检查时，可以行使下列职权：（一）按照规定程序询问被检查的广告主、广告经营者、广告发布者及利害关系人，并要求提供证明材料或者与广告行为有关的其他资料；（二）查询、复制与广告行为有关的合同、账册、单据、文件、记录和其他资料；（三）复制与广告行为有关的广告作品；（四）法律、法规规定的其他职权。
逐项职权核对
-/
def check_926344260f0c_21 : Rule := ⟨.power, "市场监督管理部门对广告活动进行监督检查时，可以行使下列职权：", ["按照规定程序询问被检查的广告主、广告经营者、广告发布者及利害关系人，并要求提供证明材料或者与广告行为有关的其他资料", "查询、复制与广告行为有关的合同、账册、单据、文件、记录和其他资料", "复制与广告行为有关的广告作品", "法律、法规规定的其他职权"]⟩
theorem rule_926344260f0c_21 (e : Evidence) (k : Nat) (s : String) (h : check_926344260f0c_21.items[k]? = some s) :
    (review check_926344260f0c_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_926344260f0c_21 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_926344260f0c_21 e k s h, applicable check_926344260f0c_21 e k s h⟩
example : probes check_926344260f0c_21 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十八条（节选）　任何单位和个人不得在生态清洁小流域范围内从事下列活动：（一）在河道内违规修建建筑设施、堆放物料、取土、挖砂；（二）倾倒垃圾、排放污水；（三）破坏水土保持设施或者干扰其正常运行。
逐项禁令核对
-/
def check_278d154d3bcf_18 : Rule := ⟨.prohibition, "任何单位和个人不得在生态清洁小流域范围内从事下列活动：", ["在河道内违规修建建筑设施、堆放物料、取土、挖砂", "倾倒垃圾、排放污水", "破坏水土保持设施或者干扰其正常运行"]⟩
theorem rule_278d154d3bcf_18 (e : Evidence) (k : Nat) (s : String) (h : check_278d154d3bcf_18.items[k]? = some s) :
    (review check_278d154d3bcf_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_278d154d3bcf_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_278d154d3bcf_18 e k s h, applicable check_278d154d3bcf_18 e k s h⟩
example : probes check_278d154d3bcf_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十条（节选）　职业学校或者职业培训机构的举办者应当按照国家规定的设立条件，向审批部门提交下列相关材料：（一）申办报告，包括培养目标、办学规模、办学层次、办学形式、办学条件、专业设置、发展规划等；（二）举办者的基本情况及相关资格证明文件；（三）拟任学校或者培训机构的主要负责人、教师的资格证明文件；（四）资产及经费来源的证明文件；（五）章程和管理制度。
逐项履行核对
-/
def check_f1126cabf11c_10 : Rule := ⟨.duty, "职业学校或者职业培训机构的举办者应当按照国家规定的设立条件，向审批部门提交下列相关材料：", ["申办报告，包括培养目标、办学规模、办学层次、办学形式、办学条件、专业设置、发展规划等", "举办者的基本情况及相关资格证明文件", "拟任学校或者培训机构的主要负责人、教师的资格证明文件", "资产及经费来源的证明文件", "章程和管理制度"]⟩
theorem rule_f1126cabf11c_10 (e : Evidence) (k : Nat) (s : String) (h : check_f1126cabf11c_10.items[k]? = some s) :
    (review check_f1126cabf11c_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f1126cabf11c_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f1126cabf11c_10 e k s h, applicable check_f1126cabf11c_10 e k s h⟩
example : probes check_f1126cabf11c_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十六条（节选）　禁止承包单位从事下列转包行为：（一）勘察、设计、施工承包单位不履行合同，将全部勘察、设计、施工交由其他人完成；（二）施工承包单位将其承包的全部建设工程支解后以分包的名义分别转包给其他人；（三）施工承包单位未在现场设立项目管理机构，或者施工现场的项目负责人及主要工程管理人员不属于承包单位工作人员；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_6f4ef5f0be3e_16 : Rule := ⟨.prohibition, "禁止承包单位从事下列转包行为：", ["勘察、设计、施工承包单位不履行合同，将全部勘察、设计、施工交由其他人完成", "施工承包单位将其承包的全部建设工程支解后以分包的名义分别转包给其他人", "施工承包单位未在现场设立项目管理机构，或者施工现场的项目负责人及主要工程管理人员不属于承包单位工作人员", "法律、法规禁止的其他行为"]⟩
theorem rule_6f4ef5f0be3e_16 (e : Evidence) (k : Nat) (s : String) (h : check_6f4ef5f0be3e_16.items[k]? = some s) :
    (review check_6f4ef5f0be3e_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f4ef5f0be3e_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6f4ef5f0be3e_16 e k s h, applicable check_6f4ef5f0be3e_16 e k s h⟩
example : probes check_6f4ef5f0be3e_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十七条（节选）　禁止承包单位从事下列违法分包行为：（一）承包单位将专业工程和劳务作业分包给不具备相应资质条件的单位；（二）合同中未约定，又未经发包单位认可，承包单位将其承包的部分工程交由其他单位施工；（三）承包单位将工程主体结构的施工分包给其他单位；（四）分包单位将其分包的建设工程再分包；（五）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_6f4ef5f0be3e_17 : Rule := ⟨.prohibition, "禁止承包单位从事下列违法分包行为：", ["承包单位将专业工程和劳务作业分包给不具备相应资质条件的单位", "合同中未约定，又未经发包单位认可，承包单位将其承包的部分工程交由其他单位施工", "承包单位将工程主体结构的施工分包给其他单位", "分包单位将其分包的建设工程再分包", "法律、法规禁止的其他行为"]⟩
theorem rule_6f4ef5f0be3e_17 (e : Evidence) (k : Nat) (s : String) (h : check_6f4ef5f0be3e_17.items[k]? = some s) :
    (review check_6f4ef5f0be3e_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f4ef5f0be3e_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6f4ef5f0be3e_17 e k s h, applicable check_6f4ef5f0be3e_17 e k s h⟩
example : probes check_6f4ef5f0be3e_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十七条（节选）　旅游者在旅游活动中享有下列权利：（一）对旅游经营者的资质、相关旅游产品和服务及价格享有真实、完整的知情权；（二）有权自主选择旅游产品、旅游经营者、旅游服务方式和服务项目，拒绝强制或者变相强制销售和服务；（三）按照约定获得质价相符的旅游服务；（四）旅游活动中人身、财产受到侵害时，有权依法获得赔偿；（五）人格尊严、民族风俗习惯和宗教信仰受到尊重；（六）对旅游经营者及其从业人员的违法行为进行监督；（七）在旅游活动中享有的其他合法权利。
逐项权利核对
-/
def check_f1ee77ccddae_27 : Rule := ⟨.right, "旅游者在旅游活动中享有下列权利：", ["对旅游经营者的资质、相关旅游产品和服务及价格享有真实、完整的知情权", "有权自主选择旅游产品、旅游经营者、旅游服务方式和服务项目，拒绝强制或者变相强制销售和服务", "按照约定获得质价相符的旅游服务", "旅游活动中人身、财产受到侵害时，有权依法获得赔偿", "人格尊严、民族风俗习惯和宗教信仰受到尊重", "对旅游经营者及其从业人员的违法行为进行监督", "在旅游活动中享有的其他合法权利"]⟩
theorem rule_f1ee77ccddae_27 (e : Evidence) (k : Nat) (s : String) (h : check_f1ee77ccddae_27.items[k]? = some s) :
    (review check_f1ee77ccddae_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f1ee77ccddae_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f1ee77ccddae_27 e k s h, applicable check_f1ee77ccddae_27 e k s h⟩
example : probes check_f1ee77ccddae_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十八条（节选）　经营者提供商品或者服务，不得有下列欺诈行为：（一）掺杂掺假，以假充真，以次充好，以不合格商品冒充合格商品；（二）提供国家明令淘汰并停止销售的商品；（三）故意使用不合格计量器具或者破坏计量器具准确度；（四）骗取消费者价款、费用而不提供商品或者服务；（五）用虚假或者引人误解的商品说明、实物样品、现场演示、打折促销等方式误导消费者；（六）采用虚构交易、虚标成交量、虚假评论等方式进行欺骗式销售；（七）停业、歇业或者变更经营场所未事先通知已交预收款的消费者并作出妥善安排，又无法联络的；（八）法律法规规定的其他行为。
逐项禁令核对
-/
def check_95bd2cc527c3_18 : Rule := ⟨.prohibition, "经营者提供商品或者服务，不得有下列欺诈行为：", ["掺杂掺假，以假充真，以次充好，以不合格商品冒充合格商品", "提供国家明令淘汰并停止销售的商品", "故意使用不合格计量器具或者破坏计量器具准确度", "骗取消费者价款、费用而不提供商品或者服务", "用虚假或者引人误解的商品说明、实物样品、现场演示、打折促销等方式误导消费者", "采用虚构交易、虚标成交量、虚假评论等方式进行欺骗式销售", "停业、歇业或者变更经营场所未事先通知已交预收款的消费者并作出妥善安排，又无法联络的", "法律法规规定的其他行为"]⟩
theorem rule_95bd2cc527c3_18 (e : Evidence) (k : Nat) (s : String) (h : check_95bd2cc527c3_18.items[k]? = some s) :
    (review check_95bd2cc527c3_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95bd2cc527c3_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_95bd2cc527c3_18 e k s h, applicable check_95bd2cc527c3_18 e k s h⟩
example : probes check_95bd2cc527c3_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十六条（节选）　物业服务企业在物业服务活动中享有下列权利：（一）根据物业服务合同约定收取物业服务费用；（二）劝阻、制止损害物业或者其他损害业主共同利益和公共安全的行为；（三）法律、法规规定和物业服务合同约定的其他权利。
逐项权利核对
-/
def check_298c3d502484_36 : Rule := ⟨.right, "物业服务企业在物业服务活动中享有下列权利：", ["根据物业服务合同约定收取物业服务费用", "劝阻、制止损害物业或者其他损害业主共同利益和公共安全的行为", "法律、法规规定和物业服务合同约定的其他权利"]⟩
theorem rule_298c3d502484_36 (e : Evidence) (k : Nat) (s : String) (h : check_298c3d502484_36.items[k]? = some s) :
    (review check_298c3d502484_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_298c3d502484_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_298c3d502484_36 e k s h, applicable check_298c3d502484_36 e k s h⟩
example : probes check_298c3d502484_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十九条（节选）　物业服务企业不得在物业服务活动中有下列行为：（一）擅自允许他人利用共用部位、共用设施设备进行广告、宣传、经营等活动；（二）擅自设置营业摊点；（三）法律、法规和业主公约或者管理规约规定的其他行为。
逐项禁令核对
-/
def check_298c3d502484_39 : Rule := ⟨.prohibition, "物业服务企业不得在物业服务活动中有下列行为：", ["擅自允许他人利用共用部位、共用设施设备进行广告、宣传、经营等活动", "擅自设置营业摊点", "法律、法规和业主公约或者管理规约规定的其他行为"]⟩
theorem rule_298c3d502484_39 (e : Evidence) (k : Nat) (s : String) (h : check_298c3d502484_39.items[k]? = some s) :
    (review check_298c3d502484_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_298c3d502484_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_298c3d502484_39 e k s h, applicable check_298c3d502484_39 e k s h⟩
example : probes check_298c3d502484_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十五条（节选）　县级以上人民政府及其文化主管部门应当对非物质文化遗产濒危项目及时采取下列抢救性保护、保存措施：（一）采用文字、图片、录音、录像等方式进行记录和建档；（二）征集相关资料和实物；（三）保护、保存相关场所、遗迹；（四）其他抢救性保护、保存措施。
逐项履行核对
-/
def check_2bdfbe7f95fd_25 : Rule := ⟨.duty, "县级以上人民政府及其文化主管部门应当对非物质文化遗产濒危项目及时采取下列抢救性保护、保存措施：", ["采用文字、图片、录音、录像等方式进行记录和建档", "征集相关资料和实物", "保护、保存相关场所、遗迹", "其他抢救性保护、保存措施"]⟩
theorem rule_2bdfbe7f95fd_25 (e : Evidence) (k : Nat) (s : String) (h : check_2bdfbe7f95fd_25.items[k]? = some s) :
    (review check_2bdfbe7f95fd_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2bdfbe7f95fd_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2bdfbe7f95fd_25 e k s h, applicable check_2bdfbe7f95fd_25 e k s h⟩
example : probes check_2bdfbe7f95fd_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三十二条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展传艺、技艺展示、艺术创作、讲学及学术研究等活动；（二）按照有关规定享受传承补贴；（三）开展传承活动有困难的，可以向同级人民政府文化主管部门申请扶持；（四）其他与非物质文化遗产保护、保存相关的权利。
逐项权利核对
-/
def check_2bdfbe7f95fd_32 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人享有下列权利：", ["开展传艺、技艺展示、艺术创作、讲学及学术研究等活动", "按照有关规定享受传承补贴", "开展传承活动有困难的，可以向同级人民政府文化主管部门申请扶持", "其他与非物质文化遗产保护、保存相关的权利"]⟩
theorem rule_2bdfbe7f95fd_32 (e : Evidence) (k : Nat) (s : String) (h : check_2bdfbe7f95fd_32.items[k]? = some s) :
    (review check_2bdfbe7f95fd_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2bdfbe7f95fd_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2bdfbe7f95fd_32 e k s h, applicable check_2bdfbe7f95fd_32 e k s h⟩
example : probes check_2bdfbe7f95fd_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
