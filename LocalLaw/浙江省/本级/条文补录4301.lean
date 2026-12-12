import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十八条（节选）　勘察单位对工程勘察质量和安全生产负责，履行下列工程质量和安全生产职责：（一）针对工程地质、地形、水文、沿线环境条件和点多线长等特点，制定相应工程勘察方案或者指导书；（二）对工程沿线高填方、高挡墙、高路堑边坡和不良地质路段以及大桥和长隧道、特大桥和特长隧道等构造物加强勘察，对主线（含比较线）、连接线、互通（枢纽）区以及服务（停车）区、收费站、管理用房等沿线设施全部项目内容开展同深度勘察；（三）根据工程沿线特殊地质、水文等情况，补充完善勘察方案，开展后续动态勘察工作。
逐项分工核对
-/
def check_a0174035763a_18 : Rule := ⟨.responsibility, "勘察单位对工程勘察质量和安全生产负责，履行下列工程质量和安全生产职责：", ["针对工程地质、地形、水文、沿线环境条件和点多线长等特点，制定相应工程勘察方案或者指导书", "对工程沿线高填方、高挡墙、高路堑边坡和不良地质路段以及大桥和长隧道、特大桥和特长隧道等构造物加强勘察，对主线（含比较线）、连接线、互通（枢纽）区以及服务（停车）区、收费站、管理用房等沿线设施全部项目内容开展同深度勘察", "根据工程沿线特殊地质、水文等情况，补充完善勘察方案，开展后续动态勘察工作"]⟩
theorem rule_a0174035763a_18 (e : Evidence) (k : Nat) (s : String) (h : check_a0174035763a_18.items[k]? = some s) :
    (review check_a0174035763a_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a0174035763a_18 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_a0174035763a_18 e k s h, applicable check_a0174035763a_18 e k s h⟩
example : probes check_a0174035763a_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第十二条（节选）　职工代表大会代表享有下列权利：（一）在职工代表大会上，有选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的培训和企业民主管理活动；（三）因参加职工代表大会及其工作机构组织的活动而占用工作时间的，视为正常出勤；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_4bce3ffa604a_12 : Rule := ⟨.right, "职工代表大会代表享有下列权利：", ["在职工代表大会上，有选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的培训和企业民主管理活动", "因参加职工代表大会及其工作机构组织的活动而占用工作时间的，视为正常出勤", "法律、法规规定的其他权利"]⟩
theorem rule_4bce3ffa604a_12 (e : Evidence) (k : Nat) (s : String) (h : check_4bce3ffa604a_12.items[k]? = some s) :
    (review check_4bce3ffa604a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4bce3ffa604a_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4bce3ffa604a_12 e k s h, applicable check_4bce3ffa604a_12 e k s h⟩
example : probes check_4bce3ffa604a_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十三条（节选）　对不良信息主体，行政机关可以就相关联事项采取下列监管措施:（一）在实施行政许可等工作中，列为重点审查对象;（二）在行政管理中，取消已享受的行政便利措施；（三）在日常监督检查中，列为重点监督检查对象，加强现场检查；（四）国家和省规定可以采取的其他监管措施。
逐项权限核对
-/
def check_9254a041d75b_23 : Rule := ⟨.option, "对不良信息主体，行政机关可以就相关联事项采取下列监管措施:", ["在实施行政许可等工作中，列为重点审查对象", "在行政管理中，取消已享受的行政便利措施", "在日常监督检查中，列为重点监督检查对象，加强现场检查", "国家和省规定可以采取的其他监管措施"]⟩
theorem rule_9254a041d75b_23 (e : Evidence) (k : Nat) (s : String) (h : check_9254a041d75b_23.items[k]? = some s) :
    (review check_9254a041d75b_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9254a041d75b_23 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_9254a041d75b_23 e k s h, applicable check_9254a041d75b_23 e k s h⟩
example : probes check_9254a041d75b_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十七条（节选）　废弃电器电子产品处理单位应当通过国家废弃电器电子回收处理信息系统向生态环境主管部门报送下列信息：（一）每批废弃电器电子产品的来源、种类、重量或者数量、收集、贮存、拆解、利用、处置信息；（二）运输单位的名称和地址；（三）拆解后产物，以及未完全拆解、利用或者处置的废弃电器电子产品的种类、重量或者数量、去向信息；（四）国家要求报送的其他信息。
逐项履行核对
-/
def check_309bb9be6370_27 : Rule := ⟨.duty, "废弃电器电子产品处理单位应当通过国家废弃电器电子回收处理信息系统向生态环境主管部门报送下列信息：", ["每批废弃电器电子产品的来源、种类、重量或者数量、收集、贮存、拆解、利用、处置信息", "运输单位的名称和地址", "拆解后产物，以及未完全拆解、利用或者处置的废弃电器电子产品的种类、重量或者数量、去向信息", "国家要求报送的其他信息"]⟩
theorem rule_309bb9be6370_27 (e : Evidence) (k : Nat) (s : String) (h : check_309bb9be6370_27.items[k]? = some s) :
    (review check_309bb9be6370_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_309bb9be6370_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_309bb9be6370_27 e k s h, applicable check_309bb9be6370_27 e k s h⟩
example : probes check_309bb9be6370_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第十三条（节选）　任何单位和个人不得在基本农田保护区内从事下列行为：（一）建窑、建房、建坟、采石、采矿、挖砂、取土、堆放固体废弃物以及排放、倾倒污染物或者其他破坏基本农田的活动；（二）侵占或者损坏基本农田保护区的设施；（三）破坏或者擅自改变基本农田保护区的保护标志。
逐项禁令核对
-/
def check_f3076c6bc4a3_13 : Rule := ⟨.prohibition, "任何单位和个人不得在基本农田保护区内从事下列行为：", ["建窑、建房、建坟、采石、采矿、挖砂、取土、堆放固体废弃物以及排放、倾倒污染物或者其他破坏基本农田的活动", "侵占或者损坏基本农田保护区的设施", "破坏或者擅自改变基本农田保护区的保护标志"]⟩
theorem rule_f3076c6bc4a3_13 (e : Evidence) (k : Nat) (s : String) (h : check_f3076c6bc4a3_13.items[k]? = some s) :
    (review check_f3076c6bc4a3_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f3076c6bc4a3_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f3076c6bc4a3_13 e k s h, applicable check_f3076c6bc4a3_13 e k s h⟩
example : probes check_f3076c6bc4a3_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十六条（节选）　设立幼儿园应当具备下列条件:（一）有组织机构、章程和规范的名称；（二）有符合规定的场所、配套设施和设备；（三）有符合规定的园长、教师和保育、卫生保健、保安等人员；（四）有必要的举办资金；（五）法律、法规规定的其他条件。
逐项履行核对
-/
def check_0c1cdcfae74b_16 : Rule := ⟨.duty, "设立幼儿园应当具备下列条件:", ["有组织机构、章程和规范的名称", "有符合规定的场所、配套设施和设备", "有符合规定的园长、教师和保育、卫生保健、保安等人员", "有必要的举办资金", "法律、法规规定的其他条件"]⟩
theorem rule_0c1cdcfae74b_16 (e : Evidence) (k : Nat) (s : String) (h : check_0c1cdcfae74b_16.items[k]? = some s) :
    (review check_0c1cdcfae74b_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c1cdcfae74b_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0c1cdcfae74b_16 e k s h, applicable check_0c1cdcfae74b_16 e k s h⟩
example : probes check_0c1cdcfae74b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律法规规定的其他权利。
逐项权利核对
-/
def check_476f77a6b93b_4 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律法规规定的其他权利"]⟩
theorem rule_476f77a6b93b_4 (e : Evidence) (k : Nat) (s : String) (h : check_476f77a6b93b_4.items[k]? = some s) :
    (review check_476f77a6b93b_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_476f77a6b93b_4 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_476f77a6b93b_4 e k s h, applicable check_476f77a6b93b_4 e k s h⟩
example : probes check_476f77a6b93b_4 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第五条（节选）　消费者权益保护委员会履行下列公益性职责：（一）对商品和服务的质量、价格、售后服务和消费者的意见进行调查、比较、分析，并公布结果；（二）对消费者因合法权益受到损害依法提起诉讼或者申请仲裁的，提供支持和帮助；（三）对侵害消费者权益的经营者进行约谈，通过大众传播媒介对侵害消费者权益的行为予以劝谕、揭露、批评；（四）推动行业协会就商品或者服务的质量、售后责任等作出有利于消费者的行业约定或者承诺；（五）法律、法规规定的其他公益性职责。
逐项分工核对
-/
def check_6e24f15f4f76_5 : Rule := ⟨.responsibility, "消费者权益保护委员会履行下列公益性职责：", ["对商品和服务的质量、价格、售后服务和消费者的意见进行调查、比较、分析，并公布结果", "对消费者因合法权益受到损害依法提起诉讼或者申请仲裁的，提供支持和帮助", "对侵害消费者权益的经营者进行约谈，通过大众传播媒介对侵害消费者权益的行为予以劝谕、揭露、批评", "推动行业协会就商品或者服务的质量、售后责任等作出有利于消费者的行业约定或者承诺", "法律、法规规定的其他公益性职责"]⟩
theorem rule_6e24f15f4f76_5 (e : Evidence) (k : Nat) (s : String) (h : check_6e24f15f4f76_5.items[k]? = some s) :
    (review check_6e24f15f4f76_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e24f15f4f76_5 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6e24f15f4f76_5 e k s h, applicable check_6e24f15f4f76_5 e k s h⟩
example : probes check_6e24f15f4f76_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十六条（节选）　乡镇人民政府对本行政区域内乡镇集体矿山企业、私营矿山企业和个体采矿的安全工作履行下列监督、管理职责：（一）检查、督促贯彻实施矿山安全法律、法规；（二）督促其对职工进行安全教育、培训；（三）检查、督促其建立、健全矿山安全制度和措施；（四）制止无证开采、越界开采和其他危害矿山安全的违法行为；（五）组织矿山安全抢险，参加矿山事故调查处理。
逐项分工核对
-/
def check_faaa796157c7_36 : Rule := ⟨.responsibility, "乡镇人民政府对本行政区域内乡镇集体矿山企业、私营矿山企业和个体采矿的安全工作履行下列监督、管理职责：", ["检查、督促贯彻实施矿山安全法律、法规", "督促其对职工进行安全教育、培训", "检查、督促其建立、健全矿山安全制度和措施", "制止无证开采、越界开采和其他危害矿山安全的违法行为", "组织矿山安全抢险，参加矿山事故调查处理"]⟩
theorem rule_faaa796157c7_36 (e : Evidence) (k : Nat) (s : String) (h : check_faaa796157c7_36.items[k]? = some s) :
    (review check_faaa796157c7_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_faaa796157c7_36 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_faaa796157c7_36 e k s h, applicable check_faaa796157c7_36 e k s h⟩
example : probes check_faaa796157c7_36 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十一条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿选择与其自身情况相适应的志愿服务项目；（三）拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（四）获得从事志愿服务的相关信息、必要的物质条件、培训和安全保障；（五）取得志愿服务记录证明；（六）对志愿服务工作提出批评和建议；（七）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_9333a2f21fd9_11 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿选择与其自身情况相适应的志愿服务项目", "拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得从事志愿服务的相关信息、必要的物质条件、培训和安全保障", "取得志愿服务记录证明", "对志愿服务工作提出批评和建议", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_9333a2f21fd9_11 (e : Evidence) (k : Nat) (s : String) (h : check_9333a2f21fd9_11.items[k]? = some s) :
    (review check_9333a2f21fd9_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9333a2f21fd9_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_9333a2f21fd9_11 e k s h, applicable check_9333a2f21fd9_11 e k s h⟩
example : probes check_9333a2f21fd9_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十一条（节选）　社员依法享有下列权利：（一）十八周岁以上未被剥夺政治权利的社员享有选举权、被选举权和表决权；（二）享有对本社集体资产承包经营的权利；（三）享有本社章程和社员（代表）大会决定的生产生活服务、收益分配、土地征收补偿费分配、宅基地使用和各项福利的权利；（四）享有民主监督管理的权利；（五）法律、法规、规章和章程规定的其他权利。
逐项权利核对
-/
def check_edb23f184acc_21 : Rule := ⟨.right, "社员依法享有下列权利：", ["十八周岁以上未被剥夺政治权利的社员享有选举权、被选举权和表决权", "享有对本社集体资产承包经营的权利", "享有本社章程和社员（代表）大会决定的生产生活服务、收益分配、土地征收补偿费分配、宅基地使用和各项福利的权利", "享有民主监督管理的权利", "法律、法规、规章和章程规定的其他权利"]⟩
theorem rule_edb23f184acc_21 (e : Evidence) (k : Nat) (s : String) (h : check_edb23f184acc_21.items[k]? = some s) :
    (review check_edb23f184acc_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_edb23f184acc_21 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_edb23f184acc_21 e k s h, applicable check_edb23f184acc_21 e k s h⟩
example : probes check_edb23f184acc_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十一条（节选）　住房城乡建设主管部门应当履行下列消防工作职责：（一）按照国家有关规定对特殊建设工程进行消防设计审查和消防验收，对备案的其他建设工程进行抽查；（二）协助消防救援机构开展建设工程火灾事故调查工作；（三）依法处理违反建设工程消防管理的违法行为；（四）其他依法应当履行的消防工作职责。
逐项履行核对
-/
def check_3c86310b273e_11 : Rule := ⟨.duty, "住房城乡建设主管部门应当履行下列消防工作职责：", ["按照国家有关规定对特殊建设工程进行消防设计审查和消防验收，对备案的其他建设工程进行抽查", "协助消防救援机构开展建设工程火灾事故调查工作", "依法处理违反建设工程消防管理的违法行为", "其他依法应当履行的消防工作职责"]⟩
theorem rule_3c86310b273e_11 (e : Evidence) (k : Nat) (s : String) (h : check_3c86310b273e_11.items[k]? = some s) :
    (review check_3c86310b273e_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3c86310b273e_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3c86310b273e_11 e k s h, applicable check_3c86310b273e_11 e k s h⟩
example : probes check_3c86310b273e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十条（节选）　对全民所有的水域、滩涂的养殖使用许可，应当优先安排下列当地渔业生产者：（一）主要依靠其毗邻的全民所有的水域、滩涂维持基本生活的；（二）因渔业产业结构调整由捕捞业转产从事养殖业的；（三）因水域综合利用规划调整，需要另行安排养殖水域、滩涂的。
逐项履行核对
-/
def check_1ff1733f35b3_10 : Rule := ⟨.duty, "对全民所有的水域、滩涂的养殖使用许可，应当优先安排下列当地渔业生产者：", ["主要依靠其毗邻的全民所有的水域、滩涂维持基本生活的", "因渔业产业结构调整由捕捞业转产从事养殖业的", "因水域综合利用规划调整，需要另行安排养殖水域、滩涂的"]⟩
theorem rule_1ff1733f35b3_10 (e : Evidence) (k : Nat) (s : String) (h : check_1ff1733f35b3_10.items[k]? = some s) :
    (review check_1ff1733f35b3_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ff1733f35b3_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ff1733f35b3_10 e k s h, applicable check_1ff1733f35b3_10 e k s h⟩
example : probes check_1ff1733f35b3_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第九条（节选）　省、设区的市人民政府应当组织有关部门按照国家规定，加强下列碳排放总量和强度控制基础能力建设：（一）根据本地产业结构、能源结构、重大项目布局、节能降碳目标等因素，建立区域碳排放预算管理体系，编制区域碳排放预算管理方案，科学分解区域碳排放预算目标；（二）完善碳排放统计核算体系，加强碳排放统计核算基层队伍建设，提高核算能力和水平；（三）完善温室气体重点排放单位碳排放监测、报告、核查等制度，推进碳排放信息公开；（四）开展固定资产投资项目碳排放评价，明确碳排放评价范围和评价标准，探索开展项目全生命周期碳排放跟踪监测；（五）完善产品碳足迹管理体系，制定重点产品碳足迹核算标准和技术规范，探索建立产品碳足迹背景数据库，拓展产品碳标识应用场景；（六）探索建立省域碳普惠减排交易机制，推动生态系统碳汇等碳普惠减排量纳入交易。
逐项履行核对
-/
def check_6b589c75caf0_9 : Rule := ⟨.duty, "省、设区的市人民政府应当组织有关部门按照国家规定，加强下列碳排放总量和强度控制基础能力建设：", ["根据本地产业结构、能源结构、重大项目布局、节能降碳目标等因素，建立区域碳排放预算管理体系，编制区域碳排放预算管理方案，科学分解区域碳排放预算目标", "完善碳排放统计核算体系，加强碳排放统计核算基层队伍建设，提高核算能力和水平", "完善温室气体重点排放单位碳排放监测、报告、核查等制度，推进碳排放信息公开", "开展固定资产投资项目碳排放评价，明确碳排放评价范围和评价标准，探索开展项目全生命周期碳排放跟踪监测", "完善产品碳足迹管理体系，制定重点产品碳足迹核算标准和技术规范，探索建立产品碳足迹背景数据库，拓展产品碳标识应用场景", "探索建立省域碳普惠减排交易机制，推动生态系统碳汇等碳普惠减排量纳入交易"]⟩
theorem rule_6b589c75caf0_9 (e : Evidence) (k : Nat) (s : String) (h : check_6b589c75caf0_9.items[k]? = some s) :
    (review check_6b589c75caf0_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6b589c75caf0_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6b589c75caf0_9 e k s h, applicable check_6b589c75caf0_9 e k s h⟩
example : probes check_6b589c75caf0_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十一条（节选）　任何单位和个人不得实施下列危害电力设施建设的行为：（一）非法侵占因电力设施建设已被依法征收或者征用的土地；（二）损坏或者擅自移动、涂改、拔除与电力设施建设相关的测量、安全警示标志;（三）破坏在建电力设施以及用于电力设施建设的设备和器材；（四）破坏或者截断用于保障电力设施建设的道路、水源、电源、气源、通讯网络等；（五）其他危害电力设施建设的行为。
逐项禁令核对
-/
def check_db3c70e51283_21 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列危害电力设施建设的行为：", ["非法侵占因电力设施建设已被依法征收或者征用的土地", "损坏或者擅自移动、涂改、拔除与电力设施建设相关的测量、安全警示标志", "破坏在建电力设施以及用于电力设施建设的设备和器材", "破坏或者截断用于保障电力设施建设的道路、水源、电源、气源、通讯网络等", "其他危害电力设施建设的行为"]⟩
theorem rule_db3c70e51283_21 (e : Evidence) (k : Nat) (s : String) (h : check_db3c70e51283_21.items[k]? = some s) :
    (review check_db3c70e51283_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_db3c70e51283_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_db3c70e51283_21 e k s h, applicable check_db3c70e51283_21 e k s h⟩
example : probes check_db3c70e51283_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十一条（节选）　供电企业不得有下列损害用户权益的行为：（一）无法律、法规依据，拒绝或者中断向用户供电；（二）未按国家电能质量标准供电；（三）未按国家和省核定的电价计收电费；（四）为用户安装的用电计量装置未经检定合格或者不能满足电力交易的技术要求；（五）为用户受电工程指定设计单位、施工单位和设备材料供应单位；（六）其他损害用户权益的行为。
逐项禁令核对
-/
def check_db3c70e51283_51 : Rule := ⟨.prohibition, "供电企业不得有下列损害用户权益的行为：", ["无法律、法规依据，拒绝或者中断向用户供电", "未按国家电能质量标准供电", "未按国家和省核定的电价计收电费", "为用户安装的用电计量装置未经检定合格或者不能满足电力交易的技术要求", "为用户受电工程指定设计单位、施工单位和设备材料供应单位", "其他损害用户权益的行为"]⟩
theorem rule_db3c70e51283_51 (e : Evidence) (k : Nat) (s : String) (h : check_db3c70e51283_51.items[k]? = some s) :
    (review check_db3c70e51283_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_db3c70e51283_51 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_db3c70e51283_51 e k s h, applicable check_db3c70e51283_51 e k s h⟩
example : probes check_db3c70e51283_51 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第九条（节选）　省、设区的市人民政府应当组织有关部门按照国家规定，加强下列碳排放总量和强度控制基础能力建设：（一）根据本地产业结构、能源结构、重大项目布局、节能降碳目标等因素，建立区域碳排放预算管理体系，编制区域碳排放预算管理方案，科学分解区域碳排放预算目标；（二）完善碳排放统计核算体系，加强碳排放统计核算基层队伍建设，提高核算能力和水平；（三）完善温室气体重点排放单位碳排放监测、报告、核查等制度，推进碳排放信息公开；（四）开展固定资产投资项目碳排放评价，明确碳排放评价范围和评价标准，探索开展项目全生命周期碳排放跟踪监测；（五）完善产品碳足迹管理体系，制定重点产品碳足迹核算标准和技术规范，探索建立产品碳足迹背景数据库，拓展产品碳标识应用场景；（六）探索建立省域碳普惠减排交易机制，推动生态系统碳汇等碳普惠减排量纳入交易。
逐项履行核对
-/
def check_d7b78ac9e847_9 : Rule := ⟨.duty, "省、设区的市人民政府应当组织有关部门按照国家规定，加强下列碳排放总量和强度控制基础能力建设：", ["根据本地产业结构、能源结构、重大项目布局、节能降碳目标等因素，建立区域碳排放预算管理体系，编制区域碳排放预算管理方案，科学分解区域碳排放预算目标", "完善碳排放统计核算体系，加强碳排放统计核算基层队伍建设，提高核算能力和水平", "完善温室气体重点排放单位碳排放监测、报告、核查等制度，推进碳排放信息公开", "开展固定资产投资项目碳排放评价，明确碳排放评价范围和评价标准，探索开展项目全生命周期碳排放跟踪监测", "完善产品碳足迹管理体系，制定重点产品碳足迹核算标准和技术规范，探索建立产品碳足迹背景数据库，拓展产品碳标识应用场景", "探索建立省域碳普惠减排交易机制，推动生态系统碳汇等碳普惠减排量纳入交易"]⟩
theorem rule_d7b78ac9e847_9 (e : Evidence) (k : Nat) (s : String) (h : check_d7b78ac9e847_9.items[k]? = some s) :
    (review check_d7b78ac9e847_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d7b78ac9e847_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d7b78ac9e847_9 e k s h, applicable check_d7b78ac9e847_9 e k s h⟩
example : probes check_d7b78ac9e847_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十条（节选）　代表性传承人和代表性传承单位享有下列权利：（一）开展传艺、展示技艺、讲学以及艺术创作、学术研究等活动；（二）依法向他人提供有关原始资料、实物、场所等；（三）取得有关活动相应的报酬；（四）开展传承活动有困难的，可以申请县级以上人民政府予以支持；（五）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_27d97e437ab1_20 : Rule := ⟨.right, "代表性传承人和代表性传承单位享有下列权利：", ["开展传艺、展示技艺、讲学以及艺术创作、学术研究等活动", "依法向他人提供有关原始资料、实物、场所等", "取得有关活动相应的报酬", "开展传承活动有困难的，可以申请县级以上人民政府予以支持", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_27d97e437ab1_20 (e : Evidence) (k : Nat) (s : String) (h : check_27d97e437ab1_20.items[k]? = some s) :
    (review check_27d97e437ab1_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_27d97e437ab1_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_27d97e437ab1_20 e k s h, applicable check_27d97e437ab1_20 e k s h⟩
example : probes check_27d97e437ab1_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十一条（节选）　预算执行应当重点监督下列内容：（一）执行人民代表大会及其常务委员会决议的情况；（二）预算支出进度情况；（三）重点支出、专项资金、政府重大投资项目资金的拨付、使用和绩效情况；（四）政府债务的举借、规模、结构、用途和偿还情况；（五）重点审查的部门预算和开发区（园区）预算的执行情况；（六）结转资金使用情况；（七）上级转移支付资金的安排和使用、对下级转移支付情况；（八）应当重点监督的其他事项。
逐项履行核对
-/
def check_010f64d20836_21 : Rule := ⟨.duty, "预算执行应当重点监督下列内容：", ["执行人民代表大会及其常务委员会决议的情况", "预算支出进度情况", "重点支出、专项资金、政府重大投资项目资金的拨付、使用和绩效情况", "政府债务的举借、规模、结构、用途和偿还情况", "重点审查的部门预算和开发区（园区）预算的执行情况", "结转资金使用情况", "上级转移支付资金的安排和使用、对下级转移支付情况", "应当重点监督的其他事项"]⟩
theorem rule_010f64d20836_21 (e : Evidence) (k : Nat) (s : String) (h : check_010f64d20836_21.items[k]? = some s) :
    (review check_010f64d20836_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_010f64d20836_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_010f64d20836_21 e k s h, applicable check_010f64d20836_21 e k s h⟩
example : probes check_010f64d20836_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
