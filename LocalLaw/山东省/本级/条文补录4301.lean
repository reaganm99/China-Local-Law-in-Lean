import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十条（节选）　职工代表享有下列权利：（一）参加职工代表大会，有选举权、被选举权和表决权；（二）对涉及职工权益的事项有知情权；（三）有权参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议和落实提案情况进行监督；（四）参加职工代表大会或者经企业同意组织的活动，工资和其他福利待遇不受影响。
逐项权利核对
-/
def check_fcd91a0acfee_10 : Rule := ⟨.right, "职工代表享有下列权利：", ["参加职工代表大会，有选举权、被选举权和表决权", "对涉及职工权益的事项有知情权", "有权参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议和落实提案情况进行监督", "参加职工代表大会或者经企业同意组织的活动，工资和其他福利待遇不受影响"]⟩
theorem rule_fcd91a0acfee_10 (e : Evidence) (k : Nat) (s : String) (h : check_fcd91a0acfee_10.items[k]? = some s) :
    (review check_fcd91a0acfee_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fcd91a0acfee_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_fcd91a0acfee_10 e k s h, applicable check_fcd91a0acfee_10 e k s h⟩
example : probes check_fcd91a0acfee_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十二条（节选）　本条例第二十条、第二十一条规定以外的其他企业职工代表大会行使下列职权：（一）听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同等情况的报告，并提出意见和建议；（二）依照法律、法规规定，审议通过或者否决集体合同草案、工资集体协议草案以及劳动安全卫生措施计划；（三）监督企业实施劳动法律、法规和履行集体合同的情况；（四）选举、罢免职工监事以及参加平等协商的职工方代表；（五）依照法律、法规规定，或者经企业与企业工会组织协商确定需要由职工代表大会行使的其他职权。
逐项职权核对
-/
def check_fcd91a0acfee_22 : Rule := ⟨.power, "本条例第二十条、第二十一条规定以外的其他企业职工代表大会行使下列职权：", ["听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同等情况的报告，并提出意见和建议", "依照法律、法规规定，审议通过或者否决集体合同草案、工资集体协议草案以及劳动安全卫生措施计划", "监督企业实施劳动法律、法规和履行集体合同的情况", "选举、罢免职工监事以及参加平等协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会组织协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_fcd91a0acfee_22 (e : Evidence) (k : Nat) (s : String) (h : check_fcd91a0acfee_22.items[k]? = some s) :
    (review check_fcd91a0acfee_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fcd91a0acfee_22 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_fcd91a0acfee_22 e k s h, applicable check_fcd91a0acfee_22 e k s h⟩
example : probes check_fcd91a0acfee_22 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第九条（节选）　人力资源社会保障行政部门履行下列监察职责：（一）宣传、贯彻执行劳动和社会保障法律、法规；（二）监督检查用人单位遵守劳动和社会保障法律、法规的情况；（三）受理对违反劳动和社会保障法律、法规行为的检举或者控告；（四）依法纠正和查处违反劳动和社会保障法律、法规的行为；（五）法律、法规规定的其他监察职责。
逐项分工核对
-/
def check_87fc29f19990_9 : Rule := ⟨.responsibility, "人力资源社会保障行政部门履行下列监察职责：", ["宣传、贯彻执行劳动和社会保障法律、法规", "监督检查用人单位遵守劳动和社会保障法律、法规的情况", "受理对违反劳动和社会保障法律、法规行为的检举或者控告", "依法纠正和查处违反劳动和社会保障法律、法规的行为", "法律、法规规定的其他监察职责"]⟩
theorem rule_87fc29f19990_9 (e : Evidence) (k : Nat) (s : String) (h : check_87fc29f19990_9.items[k]? = some s) :
    (review check_87fc29f19990_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87fc29f19990_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_87fc29f19990_9 e k s h, applicable check_87fc29f19990_9 e k s h⟩
example : probes check_87fc29f19990_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十六条（节选）　司法鉴定人享有下列权利：（一）查阅、调取与鉴定事项有关的案件资料，询问有关的当事人、证人等；（二）要求委托人提供和补充所需要的鉴定材料；（三）拒绝接受不合法的鉴定要求；（四）进行鉴定所必需的检验、检查，参与委托人依法组织的勘查和模拟实验；（五）表达和保留不同的鉴定意见；（六）拒绝回答与鉴定无关的问题；（七）获得合法报酬；（八）法律、法规、规章规定的其他权利。
逐项权利核对
-/
def check_980f8451f170_26 : Rule := ⟨.right, "司法鉴定人享有下列权利：", ["查阅、调取与鉴定事项有关的案件资料，询问有关的当事人、证人等", "要求委托人提供和补充所需要的鉴定材料", "拒绝接受不合法的鉴定要求", "进行鉴定所必需的检验、检查，参与委托人依法组织的勘查和模拟实验", "表达和保留不同的鉴定意见", "拒绝回答与鉴定无关的问题", "获得合法报酬", "法律、法规、规章规定的其他权利"]⟩
theorem rule_980f8451f170_26 (e : Evidence) (k : Nat) (s : String) (h : check_980f8451f170_26.items[k]? = some s) :
    (review check_980f8451f170_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_980f8451f170_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_980f8451f170_26 e k s h, applicable check_980f8451f170_26 e k s h⟩
example : probes check_980f8451f170_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十四条（节选）　城乡规划主管部门或者乡、镇人民政府对城乡规划的实施情况进行监督检查，有权采取下列措施：（一）要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制；（二）要求有关单位和人员就监督事项涉及的问题作出说明，并根据需要进入现场进行勘测；（三）责令有关单位和人员停止违反有关城乡规划法律、法规的行为。
逐项权利核对
-/
def check_7633544400d9_64 : Rule := ⟨.right, "城乡规划主管部门或者乡、镇人民政府对城乡规划的实施情况进行监督检查，有权采取下列措施：", ["要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制", "要求有关单位和人员就监督事项涉及的问题作出说明，并根据需要进入现场进行勘测", "责令有关单位和人员停止违反有关城乡规划法律、法规的行为"]⟩
theorem rule_7633544400d9_64 (e : Evidence) (k : Nat) (s : String) (h : check_7633544400d9_64.items[k]? = some s) :
    (review check_7633544400d9_64 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7633544400d9_64 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7633544400d9_64 e k s h, applicable check_7633544400d9_64 e k s h⟩
example : probes check_7633544400d9_64 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_23bea56af515_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_23bea56af515_7 (e : Evidence) (k : Nat) (s : String) (h : check_23bea56af515_7.items[k]? = some s) :
    (review check_23bea56af515_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23bea56af515_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_23bea56af515_7 e k s h, applicable check_23bea56af515_7 e k s h⟩
example : probes check_23bea56af515_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十三条（节选）　审计机关进行审计监督时，可以依法行使下列职权：（一）要求被审计单位提供与财政收支、财务收支、资产管理有关的资料；（二）调查了解被审计单位的职责或者经营范围、管理制度和绩效目标等基本情况；（三）检查被审计单位与财政收支、财务收支有关的资料和资产以及信息系统和电子数据；（四）就审计事项的有关问题向其他单位和个人进行调查，并取得审计证明材料；（五）查询被审计单位在金融机构的账户或者以个人名义在金融机构的存款；（六）封存被审计单位有关资料和违反国家规定取得的资产；（七）制止被审计单位正在进行的违反国家规定的财政收支、财务收支行为；（八）通知财政部门和有关主管部门暂停拨付与违反国家规定的财政收支、财务收支行为直接有关的款项；（九）法律、法规规定的其他职权。
逐项职权核对
-/
def check_a35c85e95ada_23 : Rule := ⟨.power, "审计机关进行审计监督时，可以依法行使下列职权：", ["要求被审计单位提供与财政收支、财务收支、资产管理有关的资料", "调查了解被审计单位的职责或者经营范围、管理制度和绩效目标等基本情况", "检查被审计单位与财政收支、财务收支有关的资料和资产以及信息系统和电子数据", "就审计事项的有关问题向其他单位和个人进行调查，并取得审计证明材料", "查询被审计单位在金融机构的账户或者以个人名义在金融机构的存款", "封存被审计单位有关资料和违反国家规定取得的资产", "制止被审计单位正在进行的违反国家规定的财政收支、财务收支行为", "通知财政部门和有关主管部门暂停拨付与违反国家规定的财政收支、财务收支行为直接有关的款项", "法律、法规规定的其他职权"]⟩
theorem rule_a35c85e95ada_23 (e : Evidence) (k : Nat) (s : String) (h : check_a35c85e95ada_23.items[k]? = some s) :
    (review check_a35c85e95ada_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a35c85e95ada_23 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a35c85e95ada_23 e k s h, applicable check_a35c85e95ada_23 e k s h⟩
example : probes check_a35c85e95ada_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三十六条（节选）　职业中介机构可以从事下列业务：（一）为劳动者介绍用人单位；（二）为用人单位和居民家庭推荐劳动者；（三）开展职业指导、人力资源管理咨询服务；（四）收集和发布职业供求信息；（五）依照有关规定从事互联网职业信息服务；（六）组织职业招聘洽谈会；（七）经县级以上人民政府人力资源社会保障部门核准的其他服务项目。
逐项权限核对
-/
def check_b44000a27e24_36 : Rule := ⟨.option, "职业中介机构可以从事下列业务：", ["为劳动者介绍用人单位", "为用人单位和居民家庭推荐劳动者", "开展职业指导、人力资源管理咨询服务", "收集和发布职业供求信息", "依照有关规定从事互联网职业信息服务", "组织职业招聘洽谈会", "经县级以上人民政府人力资源社会保障部门核准的其他服务项目"]⟩
theorem rule_b44000a27e24_36 (e : Evidence) (k : Nat) (s : String) (h : check_b44000a27e24_36.items[k]? = some s) :
    (review check_b44000a27e24_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b44000a27e24_36 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_b44000a27e24_36 e k s h, applicable check_b44000a27e24_36 e k s h⟩
example : probes check_b44000a27e24_36 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十二条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自主选择参加志愿服务活动；（三）拒绝提供超出自身能力或者约定范围的志愿服务；（四）获得志愿服务相关信息和必要的物质条件、安全保障；（五）参加志愿服务相关知识、技能培训和安全教育；（六）无偿获得志愿服务记录证明；（七）对志愿服务工作提出意见、建议；（八）自身有志愿服务需求时获得志愿服务；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_bc1e5508ad48_12 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自主选择参加志愿服务活动", "拒绝提供超出自身能力或者约定范围的志愿服务", "获得志愿服务相关信息和必要的物质条件、安全保障", "参加志愿服务相关知识、技能培训和安全教育", "无偿获得志愿服务记录证明", "对志愿服务工作提出意见、建议", "自身有志愿服务需求时获得志愿服务", "法律、法规规定的其他权利"]⟩
theorem rule_bc1e5508ad48_12 (e : Evidence) (k : Nat) (s : String) (h : check_bc1e5508ad48_12.items[k]? = some s) :
    (review check_bc1e5508ad48_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bc1e5508ad48_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_bc1e5508ad48_12 e k s h, applicable check_bc1e5508ad48_12 e k s h⟩
example : probes check_bc1e5508ad48_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十一条（节选）　无线电管理机构实施监督检查时，有权采取下列措施：（一）进行现场检查、勘验、取证；（二）要求被检查、调查的单位或者个人提供有关资料；（三）询问当事人和证人，制作询问、调查笔录；（四）依法实施必要的技术性制止或者阻断措施；（五）依法扣押或者查封违法使用的无线电发射设备。
逐项权利核对
-/
def check_64bbfdf49564_41 : Rule := ⟨.right, "无线电管理机构实施监督检查时，有权采取下列措施：", ["进行现场检查、勘验、取证", "要求被检查、调查的单位或者个人提供有关资料", "询问当事人和证人，制作询问、调查笔录", "依法实施必要的技术性制止或者阻断措施", "依法扣押或者查封违法使用的无线电发射设备"]⟩
theorem rule_64bbfdf49564_41 (e : Evidence) (k : Nat) (s : String) (h : check_64bbfdf49564_41.items[k]? = some s) :
    (review check_64bbfdf49564_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64bbfdf49564_41 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_64bbfdf49564_41 e k s h, applicable check_64bbfdf49564_41 e k s h⟩
example : probes check_64bbfdf49564_41 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十条（节选）　有关组织和个人应当按照规定，为未成年人提供下列优待和便利：（一）爱国主义教育基地、图书馆、青少年宫、儿童活动中心、儿童之家对未成年人免费开放；（二）博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所对未成年人免费或者优惠开放；（三）城市公共交通以及公路、铁路、水路、航空客运等对未成年人实施免费或者优惠票价；（四）法律法规规定的其他优待和便利。
逐项履行核对
-/
def check_bb709dcc5de3_30 : Rule := ⟨.duty, "有关组织和个人应当按照规定，为未成年人提供下列优待和便利：", ["爱国主义教育基地、图书馆、青少年宫、儿童活动中心、儿童之家对未成年人免费开放", "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所对未成年人免费或者优惠开放", "城市公共交通以及公路、铁路、水路、航空客运等对未成年人实施免费或者优惠票价", "法律法规规定的其他优待和便利"]⟩
theorem rule_bb709dcc5de3_30 (e : Evidence) (k : Nat) (s : String) (h : check_bb709dcc5de3_30.items[k]? = some s) :
    (review check_bb709dcc5de3_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bb709dcc5de3_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_bb709dcc5de3_30 e k s h, applicable check_bb709dcc5de3_30 e k s h⟩
example : probes check_bb709dcc5de3_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十一条（节选）　海上搜救中心接到海上险情报告，应当核实下列情况：（一）险情发生的时间、位置、原因和已经采取的措施、救助请求以及联系方式；（二）遇险人数以及伤亡情况；（三）船舶、设施、民用航空器名称、国籍以及载货情况；（四）船舶、设施、民用航空器的所有人、经营人或者管理人的名称以及联系方式；（五）险情发生海域的风力、风向、流向、流速、浪高、潮汐、水温等气象、海况信息；（六）污染物泄漏、海域污染情况；（七）其他相关情况。
逐项履行核对
-/
def check_b778c354ebb3_21 : Rule := ⟨.duty, "海上搜救中心接到海上险情报告，应当核实下列情况：", ["险情发生的时间、位置、原因和已经采取的措施、救助请求以及联系方式", "遇险人数以及伤亡情况", "船舶、设施、民用航空器名称、国籍以及载货情况", "船舶、设施、民用航空器的所有人、经营人或者管理人的名称以及联系方式", "险情发生海域的风力、风向、流向、流速、浪高、潮汐、水温等气象、海况信息", "污染物泄漏、海域污染情况", "其他相关情况"]⟩
theorem rule_b778c354ebb3_21 (e : Evidence) (k : Nat) (s : String) (h : check_b778c354ebb3_21.items[k]? = some s) :
    (review check_b778c354ebb3_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b778c354ebb3_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b778c354ebb3_21 e k s h, applicable check_b778c354ebb3_21 e k s h⟩
example : probes check_b778c354ebb3_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十六条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、临时管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_4a45af942e52_46 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、临时管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_4a45af942e52_46 (e : Evidence) (k : Nat) (s : String) (h : check_4a45af942e52_46.items[k]? = some s) :
    (review check_4a45af942e52_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a45af942e52_46 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4a45af942e52_46 e k s h, applicable check_4a45af942e52_46 e k s h⟩
example : probes check_4a45af942e52_46 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四十一条（节选）　供电企业不得实施下列损害用户合法权益的行为：（一）无正当理由拒绝供电或者擅自中断、中止供电；（二）不执行国家规定的电价，擅自设立收费项目或者变更收费标准；（三）不按照规定序位限电；（四）擅自增设供电条件或者变相增加用户负担；（五）其他损害用户合法权益的行为。
逐项禁令核对
-/
def check_eb386d22c9e8_41 : Rule := ⟨.prohibition, "供电企业不得实施下列损害用户合法权益的行为：", ["无正当理由拒绝供电或者擅自中断、中止供电", "不执行国家规定的电价，擅自设立收费项目或者变更收费标准", "不按照规定序位限电", "擅自增设供电条件或者变相增加用户负担", "其他损害用户合法权益的行为"]⟩
theorem rule_eb386d22c9e8_41 (e : Evidence) (k : Nat) (s : String) (h : check_eb386d22c9e8_41.items[k]? = some s) :
    (review check_eb386d22c9e8_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_eb386d22c9e8_41 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_eb386d22c9e8_41 e k s h, applicable check_eb386d22c9e8_41 e k s h⟩
example : probes check_eb386d22c9e8_41 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十八条（节选）　有关部门和单位在法定权限范围内可以对失信主体采取下列惩戒措施:（一）在行政管理和公共服务中，限制享受相关便利措施；（二）在财政性资金分配、评优评先中，给予相应限制;（三）在公共资源交易中，给予降低信用等次等措施；（四）在日常监督管理中，列为重点监督管理对象，适当提高抽查比例和频次，加强现场监督检查；（五）法律、行政法规规定的其他惩戒措施。
逐项权限核对
-/
def check_f9a29fdd18d4_28 : Rule := ⟨.option, "有关部门和单位在法定权限范围内可以对失信主体采取下列惩戒措施:", ["在行政管理和公共服务中，限制享受相关便利措施", "在财政性资金分配、评优评先中，给予相应限制", "在公共资源交易中，给予降低信用等次等措施", "在日常监督管理中，列为重点监督管理对象，适当提高抽查比例和频次，加强现场监督检查", "法律、行政法规规定的其他惩戒措施"]⟩
theorem rule_f9a29fdd18d4_28 (e : Evidence) (k : Nat) (s : String) (h : check_f9a29fdd18d4_28.items[k]? = some s) :
    (review check_f9a29fdd18d4_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f9a29fdd18d4_28 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_f9a29fdd18d4_28 e k s h, applicable check_f9a29fdd18d4_28 e k s h⟩
example : probes check_f9a29fdd18d4_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十条（节选）　对纳入严重失信主体名单的信用主体，有关部门和单位应当依照法律、行政法规和国家有关规定采取下列惩戒措施：（一）限制或者禁止进入相关市场和相关行业；（二）限制相关任职资格，取消评优评先资格或者撤销相关荣誉、称号；（三）限制开展融资、授信等金融活动；（四）限制参与由财政资金安排的基础设施建设和公共事业特许经营活动；（五）限制参加政府采购、政府投资项目招标投标以及国有土地招标、拍卖、挂牌等公共资源交易活动；（六）限制乘坐飞机、高等级列车和席次等；（七）法律、行政法规规定的其他惩戒措施。
逐项履行核对
-/
def check_f9a29fdd18d4_30 : Rule := ⟨.duty, "对纳入严重失信主体名单的信用主体，有关部门和单位应当依照法律、行政法规和国家有关规定采取下列惩戒措施：", ["限制或者禁止进入相关市场和相关行业", "限制相关任职资格，取消评优评先资格或者撤销相关荣誉、称号", "限制开展融资、授信等金融活动", "限制参与由财政资金安排的基础设施建设和公共事业特许经营活动", "限制参加政府采购、政府投资项目招标投标以及国有土地招标、拍卖、挂牌等公共资源交易活动", "限制乘坐飞机、高等级列车和席次等", "法律、行政法规规定的其他惩戒措施"]⟩
theorem rule_f9a29fdd18d4_30 (e : Evidence) (k : Nat) (s : String) (h : check_f9a29fdd18d4_30.items[k]? = some s) :
    (review check_f9a29fdd18d4_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f9a29fdd18d4_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f9a29fdd18d4_30 e k s h, applicable check_f9a29fdd18d4_30 e k s h⟩
example : probes check_f9a29fdd18d4_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十三条（节选）　科学技术协会应当促进科技创新与经济社会发展深度融合，为创新驱动发展提供下列服务：（一）开展学术交流，优化学术环境，促进学科发展；（二）组织科学技术工作者开展科技创新，推动科技成果转化应用；（三）组织所属学会、协会、研究会有序承接科技评估、技术标准研制、科技类公共服务等政府委托事项或者转移职能；（四）组织所属学会、协会、研究会加强与企业的协作，推动建立产学研融合创新联合体和协同创新共同体；（五）开展国际科学技术交流活动，促进国际科学技术合作；（六）组织开展其他科技创新活动。
逐项履行核对
-/
def check_cdb8732df41e_13 : Rule := ⟨.duty, "科学技术协会应当促进科技创新与经济社会发展深度融合，为创新驱动发展提供下列服务：", ["开展学术交流，优化学术环境，促进学科发展", "组织科学技术工作者开展科技创新，推动科技成果转化应用", "组织所属学会、协会、研究会有序承接科技评估、技术标准研制、科技类公共服务等政府委托事项或者转移职能", "组织所属学会、协会、研究会加强与企业的协作，推动建立产学研融合创新联合体和协同创新共同体", "开展国际科学技术交流活动，促进国际科学技术合作", "组织开展其他科技创新活动"]⟩
theorem rule_cdb8732df41e_13 (e : Evidence) (k : Nat) (s : String) (h : check_cdb8732df41e_13.items[k]? = some s) :
    (review check_cdb8732df41e_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cdb8732df41e_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cdb8732df41e_13 e k s h, applicable check_cdb8732df41e_13 e k s h⟩
example : probes check_cdb8732df41e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十四条（节选）　科学技术协会应当发挥科学技术普及工作主要社会力量的作用，传播科学精神和科学思想，普及科学知识和科学方法，为提高全民科学素质提供下列服务：（一）协助政府制定科学技术普及工作规划，为政府科学技术普及工作决策提供建议；（二）按照全民科学素质建设工作职责分工，完善综合协调工作机制，协同有关部门推进全民科学素质建设；（三）组织开展群众性、社会性、经常性的科学技术普及活动，支持有关社会组织和企业事业单位开展科学技术普及活动,针对青少年、农民、老年人等各类群体的特点与需求,协同有关部门开展形式多样的科学技术普及活动;（四）推动现代科技场馆体系建设，培育、认定、评估相关科普教育基地，建设有效的科学技术普及供给体系；（五）加强科学技术普及人才队伍、志愿服务队伍建设，支持科学技术普及志愿者维护自身合法权益；（六）举办其他科学技术普及活动。
逐项履行核对
-/
def check_cdb8732df41e_14 : Rule := ⟨.duty, "科学技术协会应当发挥科学技术普及工作主要社会力量的作用，传播科学精神和科学思想，普及科学知识和科学方法，为提高全民科学素质提供下列服务：", ["协助政府制定科学技术普及工作规划，为政府科学技术普及工作决策提供建议", "按照全民科学素质建设工作职责分工，完善综合协调工作机制，协同有关部门推进全民科学素质建设", "组织开展群众性、社会性、经常性的科学技术普及活动，支持有关社会组织和企业事业单位开展科学技术普及活动,针对青少年、农民、老年人等各类群体的特点与需求,协同有关部门开展形式多样的科学技术普及活动", "推动现代科技场馆体系建设，培育、认定、评估相关科普教育基地，建设有效的科学技术普及供给体系", "加强科学技术普及人才队伍、志愿服务队伍建设，支持科学技术普及志愿者维护自身合法权益", "举办其他科学技术普及活动"]⟩
theorem rule_cdb8732df41e_14 (e : Evidence) (k : Nat) (s : String) (h : check_cdb8732df41e_14.items[k]? = some s) :
    (review check_cdb8732df41e_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cdb8732df41e_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cdb8732df41e_14 e k s h, applicable check_cdb8732df41e_14 e k s h⟩
example : probes check_cdb8732df41e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十五条（节选）　科学技术协会应当推动科技智库建设，加强决策咨询系统工作，为党和政府科学决策提供下列服务：（一）组织相关领域优秀人才建立决策咨询专家团队；（二）组织所属学会、协会、研究会开展决策咨询活动；（三）组织科学技术工作者参与制定科技发展规划，并在政治协商、科学决策、民主监督等方面发挥作用；（四）组织开展其他决策咨询服务活动。
逐项履行核对
-/
def check_cdb8732df41e_15 : Rule := ⟨.duty, "科学技术协会应当推动科技智库建设，加强决策咨询系统工作，为党和政府科学决策提供下列服务：", ["组织相关领域优秀人才建立决策咨询专家团队", "组织所属学会、协会、研究会开展决策咨询活动", "组织科学技术工作者参与制定科技发展规划，并在政治协商、科学决策、民主监督等方面发挥作用", "组织开展其他决策咨询服务活动"]⟩
theorem rule_cdb8732df41e_15 (e : Evidence) (k : Nat) (s : String) (h : check_cdb8732df41e_15.items[k]? = some s) :
    (review check_cdb8732df41e_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cdb8732df41e_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cdb8732df41e_15 e k s h, applicable check_cdb8732df41e_15 e k s h⟩
example : probes check_cdb8732df41e_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十三条（节选）　行政执法监督机关在实施行政执法监督时，可以采取下列方式调查取证：（一）查阅、复制、调取行政执法案卷和其他有关材料；（二）询问行政执法机关有关人员、行政管理相对人和其他相关人员，并制作询问笔录；（三）组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等；（四）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验；（五）组织召开听证会、专家论证会；（六）法律、法规、规章规定的其他方式。
逐项权限核对
-/
def check_127d0f78f220_23 : Rule := ⟨.option, "行政执法监督机关在实施行政执法监督时，可以采取下列方式调查取证：", ["查阅、复制、调取行政执法案卷和其他有关材料", "询问行政执法机关有关人员、行政管理相对人和其他相关人员，并制作询问笔录", "组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等", "委托符合法定条件的社会组织进行鉴定、评估、检测、勘验", "组织召开听证会、专家论证会", "法律、法规、规章规定的其他方式"]⟩
theorem rule_127d0f78f220_23 (e : Evidence) (k : Nat) (s : String) (h : check_127d0f78f220_23.items[k]? = some s) :
    (review check_127d0f78f220_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_127d0f78f220_23 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_127d0f78f220_23 e k s h, applicable check_127d0f78f220_23 e k s h⟩
example : probes check_127d0f78f220_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十五条（节选）　禁止在铁路线路安全保护区内从事下列活动：（一）烧荒、放养牲畜；（二）种植影响铁路线路安全和行车瞭望的树木等植物；（三）排污、倾倒垃圾以及其他危害铁路安全的物质；（四）法律、法规规定的其他禁止行为。
逐项禁令核对
-/
def check_643007594580_25 : Rule := ⟨.prohibition, "禁止在铁路线路安全保护区内从事下列活动：", ["烧荒、放养牲畜", "种植影响铁路线路安全和行车瞭望的树木等植物", "排污、倾倒垃圾以及其他危害铁路安全的物质", "法律、法规规定的其他禁止行为"]⟩
theorem rule_643007594580_25 (e : Evidence) (k : Nat) (s : String) (h : check_643007594580_25.items[k]? = some s) :
    (review check_643007594580_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_643007594580_25 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_643007594580_25 e k s h, applicable check_643007594580_25 e k s h⟩
example : probes check_643007594580_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十九条（节选）　任何单位和个人不得实施下列扰乱铁路运营秩序和危害铁路安全的行为：（一）击打列车或者其他铁路行车设施、设备；（二）强占其他旅客座位、铺位，殴打、谩骂、侮辱旅客、车站和列车工作人员；（三）翻越或者破坏封闭设施进入铁路线路；（四）在铁路线路上行走、坐卧或者在未设道口、人行过道的铁路线路上通过；（五）翻越站台或者违反铁路安全管理规定在站台上滞留；（六）强行通过检票闸门或者干扰列车车门开关；（七）擅自进入铁路设备运行、行车调度等场所和列车司机室、机械室等区域；（八）在禁止吸烟的列车、列车禁烟区域内吸烟，或者使用能够产生烟雾的香烟替代品以及其他物品；（九）法律、法规规定的其他禁止行为。
逐项禁令核对
-/
def check_643007594580_49 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列扰乱铁路运营秩序和危害铁路安全的行为：", ["击打列车或者其他铁路行车设施、设备", "强占其他旅客座位、铺位，殴打、谩骂、侮辱旅客、车站和列车工作人员", "翻越或者破坏封闭设施进入铁路线路", "在铁路线路上行走、坐卧或者在未设道口、人行过道的铁路线路上通过", "翻越站台或者违反铁路安全管理规定在站台上滞留", "强行通过检票闸门或者干扰列车车门开关", "擅自进入铁路设备运行、行车调度等场所和列车司机室、机械室等区域", "在禁止吸烟的列车、列车禁烟区域内吸烟，或者使用能够产生烟雾的香烟替代品以及其他物品", "法律、法规规定的其他禁止行为"]⟩
theorem rule_643007594580_49 (e : Evidence) (k : Nat) (s : String) (h : check_643007594580_49.items[k]? = some s) :
    (review check_643007594580_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_643007594580_49 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_643007594580_49 e k s h, applicable check_643007594580_49 e k s h⟩
example : probes check_643007594580_49 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十条（节选）　根据省和所在市人民政府授权或者接受有关部门的委托，保税港区管委会可以集中行使下列行政许可权：（一）外商投资项目的审批；（二）投资项目的核准、备案及可行性研究报告的审批；（三）建设项目选址意见书、建设用地规划许可证和建设工程规划许可证的审批；（四）除新增建设用地以外的建设项目用地审批；（五）除填海以外的用海审批；（六）建设工程施工以及户外广告设施设置的审批；（七）临时占用道路、挖掘道路、建筑垃圾和工程渣土排放、处置的审批；（八）人力资源和社会保障、环境保护、安全生产、人防、地震、气象、房管等事项的审批。
逐项权限核对
-/
def check_39e54b726faf_10 : Rule := ⟨.option, "根据省和所在市人民政府授权或者接受有关部门的委托，保税港区管委会可以集中行使下列行政许可权：", ["外商投资项目的审批", "投资项目的核准、备案及可行性研究报告的审批", "建设项目选址意见书、建设用地规划许可证和建设工程规划许可证的审批", "除新增建设用地以外的建设项目用地审批", "除填海以外的用海审批", "建设工程施工以及户外广告设施设置的审批", "临时占用道路、挖掘道路、建筑垃圾和工程渣土排放、处置的审批", "人力资源和社会保障、环境保护、安全生产、人防、地震、气象、房管等事项的审批"]⟩
theorem rule_39e54b726faf_10 (e : Evidence) (k : Nat) (s : String) (h : check_39e54b726faf_10.items[k]? = some s) :
    (review check_39e54b726faf_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_39e54b726faf_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_39e54b726faf_10 e k s h, applicable check_39e54b726faf_10 e k s h⟩
example : probes check_39e54b726faf_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第二十九条（节选）　禁止在黄河三角洲范围内从事下列危害野生动植物的活动：（一）非法猎捕、杀害、采集国家和省保护的野生动植物；（二）破坏国家和省重点保护野生动植物栖息地或者原生地及其生存环境；（三）使用非法工具或者非法方法猎捕其他野生动物；（四）损坏保护设施和保护标志；（五）以电鱼、毒鱼、炸鱼等方式等破坏渔业资源和水域生态；（六）法律、法规禁止的其他危害野生动植物的活动。
逐项禁令核对
-/
def check_f5922f2417db_29 : Rule := ⟨.prohibition, "禁止在黄河三角洲范围内从事下列危害野生动植物的活动：", ["非法猎捕、杀害、采集国家和省保护的野生动植物", "破坏国家和省重点保护野生动植物栖息地或者原生地及其生存环境", "使用非法工具或者非法方法猎捕其他野生动物", "损坏保护设施和保护标志", "以电鱼、毒鱼、炸鱼等方式等破坏渔业资源和水域生态", "法律、法规禁止的其他危害野生动植物的活动"]⟩
theorem rule_f5922f2417db_29 (e : Evidence) (k : Nat) (s : String) (h : check_f5922f2417db_29.items[k]? = some s) :
    (review check_f5922f2417db_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5922f2417db_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f5922f2417db_29 e k s h, applicable check_f5922f2417db_29 e k s h⟩
example : probes check_f5922f2417db_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十三条（节选）　禁止在齐长城上从事下列活动：（一）取土、取石、取砖、开沟、挖渠；（二）种植、养殖、放牧；（三）攀岩、刻划、涂污、野营、野炊；（四）依托齐长城建造建筑物、构筑物；（五）架设、安装与齐长城保护无关的设施、设备；（六）驾驶交通工具，或者利用交通工具等跨越齐长城；（七）展示可能损坏齐长城的器具；（八）有组织地在未辟为参观游览区的齐长城点段举行活动；（九）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_9b110b0239be_23 : Rule := ⟨.prohibition, "禁止在齐长城上从事下列活动：", ["取土、取石、取砖、开沟、挖渠", "种植、养殖、放牧", "攀岩、刻划、涂污、野营、野炊", "依托齐长城建造建筑物、构筑物", "架设、安装与齐长城保护无关的设施、设备", "驾驶交通工具，或者利用交通工具等跨越齐长城", "展示可能损坏齐长城的器具", "有组织地在未辟为参观游览区的齐长城点段举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_9b110b0239be_23 (e : Evidence) (k : Nat) (s : String) (h : check_9b110b0239be_23.items[k]? = some s) :
    (review check_9b110b0239be_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9b110b0239be_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9b110b0239be_23 e k s h, applicable check_9b110b0239be_23 e k s h⟩
example : probes check_9b110b0239be_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
