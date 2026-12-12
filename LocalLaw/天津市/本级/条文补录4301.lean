import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十七条（节选）　游人享有下列权利：（一）游览、休闲、健身、娱乐的权利；（二）对公园管理机构工作进行监督的权利；（三）劝阻不文明游园行为的权利；（四）举报、投诉违法行为的权利；（五）对公园规划、建设、管理的知情权和批评建议权；（六）参加志愿服务活动的权利。
逐项权利核对
-/
def check_f36e820925ef_27 : Rule := ⟨.right, "游人享有下列权利：", ["游览、休闲、健身、娱乐的权利", "对公园管理机构工作进行监督的权利", "劝阻不文明游园行为的权利", "举报、投诉违法行为的权利", "对公园规划、建设、管理的知情权和批评建议权", "参加志愿服务活动的权利"]⟩
theorem rule_f36e820925ef_27 (e : Evidence) (k : Nat) (s : String) (h : check_f36e820925ef_27.items[k]? = some s) :
    (review check_f36e820925ef_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f36e820925ef_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f36e820925ef_27 e k s h, applicable check_f36e820925ef_27 e k s h⟩
example : probes check_f36e820925ef_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十条（节选）　劳动保障行政部门的监察人员在依法执行劳动保障监察任务时，可以行使下列职权：（一）进入用人单位的生产、经营、工作场所，检查遵守劳动保障法律、法规的情况；（二）要求用人单位提供相关证明材料，查阅或者复制必要的资料，询问有关人员；（三）采用笔录、录音、照相、摄相等方式取得证据；（四）发现用人单位有违反劳动保障法律、法规的情况，作出限期整改、行政处罚的决定；（五）法律、法规规定的其他职责。
逐项职权核对
-/
def check_fdd56c4e47df_10 : Rule := ⟨.power, "劳动保障行政部门的监察人员在依法执行劳动保障监察任务时，可以行使下列职权：", ["进入用人单位的生产、经营、工作场所，检查遵守劳动保障法律、法规的情况", "要求用人单位提供相关证明材料，查阅或者复制必要的资料，询问有关人员", "采用笔录、录音、照相、摄相等方式取得证据", "发现用人单位有违反劳动保障法律、法规的情况，作出限期整改、行政处罚的决定", "法律、法规规定的其他职责"]⟩
theorem rule_fdd56c4e47df_10 (e : Evidence) (k : Nat) (s : String) (h : check_fdd56c4e47df_10.items[k]? = some s) :
    (review check_fdd56c4e47df_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fdd56c4e47df_10 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_fdd56c4e47df_10 e k s h, applicable check_fdd56c4e47df_10 e k s h⟩
example : probes check_fdd56c4e47df_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十九条（节选）　司法鉴定人依法从事司法鉴定活动享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；（二）要求鉴定委托人无偿提供鉴定所需要的鉴定材料；（三）进行鉴定所必需的勘查、检验、检查、检测和模拟实验等；（四）拒绝接受不合法、不具备鉴定条件或者超出登记的执业类别的鉴定委托；（五）拒绝解决、回答与鉴定无关的问题；（六）鉴定意见不一致时，保留不同意见；（七）接受教育培训；（八）获得合法报酬；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_ee98dc9bc782_19 : Rule := ⟨.right, "司法鉴定人依法从事司法鉴定活动享有下列权利：", ["了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等", "要求鉴定委托人无偿提供鉴定所需要的鉴定材料", "进行鉴定所必需的勘查、检验、检查、检测和模拟实验等", "拒绝接受不合法、不具备鉴定条件或者超出登记的执业类别的鉴定委托", "拒绝解决、回答与鉴定无关的问题", "鉴定意见不一致时，保留不同意见", "接受教育培训", "获得合法报酬", "法律、法规规定的其他权利"]⟩
theorem rule_ee98dc9bc782_19 (e : Evidence) (k : Nat) (s : String) (h : check_ee98dc9bc782_19.items[k]? = some s) :
    (review check_ee98dc9bc782_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee98dc9bc782_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ee98dc9bc782_19 e k s h, applicable check_ee98dc9bc782_19 e k s h⟩
example : probes check_ee98dc9bc782_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十三条（节选）　商品房买卖合同应当主要载明下列事项：（一）房地产开发企业、购房人、委托代理人的名称；（二）商品房项目的名称、地点、楼号、房号；（三）标有国际通用坐标的房屋平面图；（四）商品房的建筑面积、套内建筑面积、套内使用面积和分摊的共有建筑面积；（五）商品房的共用设施和设备；（六）商品房的质量标准、装饰装修标准和室内设备；（七）商品房的交付使用条件和日期；（八）商品房的计价方式和总价款；（九）付款方式和时间；（十）商品房面积误差处理方式；（十一）房屋设计、环境布局和设计、环境变更约定；（十二）争议处理方式；（十三）违约责任；（十四）双方约定的其他事项。
逐项履行核对
-/
def check_9e9379235293_23 : Rule := ⟨.duty, "商品房买卖合同应当主要载明下列事项：", ["房地产开发企业、购房人、委托代理人的名称", "商品房项目的名称、地点、楼号、房号", "标有国际通用坐标的房屋平面图", "商品房的建筑面积、套内建筑面积、套内使用面积和分摊的共有建筑面积", "商品房的共用设施和设备", "商品房的质量标准、装饰装修标准和室内设备", "商品房的交付使用条件和日期", "商品房的计价方式和总价款", "付款方式和时间", "商品房面积误差处理方式", "房屋设计、环境布局和设计、环境变更约定", "争议处理方式", "违约责任", "双方约定的其他事项"]⟩
theorem rule_9e9379235293_23 (e : Evidence) (k : Nat) (s : String) (h : check_9e9379235293_23.items[k]? = some s) :
    (review check_9e9379235293_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9e9379235293_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9e9379235293_23 e k s h, applicable check_9e9379235293_23 e k s h⟩
example : probes check_9e9379235293_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十九条（节选）　禁止任何单位和个人有下列用水行为：（一）未经供水企业同意，在城市公共供水管网系统上直接取水；（二）非因消防需要，擅自开启消火栓和消防防险装置；（三）绕过结算水表接管取水；（四）拆除、伪造、开启法定或者授权的计量检定机构加封的结算水表或者设施封印；（五）私装、改装、毁坏结算水表或者干扰结算水表正常计量；（六）非法充值结算水表磁卡。
逐项禁令核对
-/
def check_bbd99c4fbf77_39 : Rule := ⟨.prohibition, "禁止任何单位和个人有下列用水行为：", ["未经供水企业同意，在城市公共供水管网系统上直接取水", "非因消防需要，擅自开启消火栓和消防防险装置", "绕过结算水表接管取水", "拆除、伪造、开启法定或者授权的计量检定机构加封的结算水表或者设施封印", "私装、改装、毁坏结算水表或者干扰结算水表正常计量", "非法充值结算水表磁卡"]⟩
theorem rule_bbd99c4fbf77_39 (e : Evidence) (k : Nat) (s : String) (h : check_bbd99c4fbf77_39.items[k]? = some s) :
    (review check_bbd99c4fbf77_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bbd99c4fbf77_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bbd99c4fbf77_39 e k s h, applicable check_bbd99c4fbf77_39 e k s h⟩
example : probes check_bbd99c4fbf77_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十七条（节选）　市劳动保障行政部门履行下列管理城镇企业职工养老保险工作的职责：（一）编制企业职工养老保险事业发展规划；（二）组织实施养老保险的法律、法规和规章，并监督检查执行情况；（三）会同有关部门制定养老保险基金的财务、会计、统计和内部审计制度；（四）定期向市人民政府报告企业职工养老保险工作和养老保险基金运作情况；（五）对养老保险基金经办机构实施业务监督；（六）应当履行的其他职责。
逐项分工核对
-/
def check_8f06f2d45a09_27 : Rule := ⟨.responsibility, "市劳动保障行政部门履行下列管理城镇企业职工养老保险工作的职责：", ["编制企业职工养老保险事业发展规划", "组织实施养老保险的法律、法规和规章，并监督检查执行情况", "会同有关部门制定养老保险基金的财务、会计、统计和内部审计制度", "定期向市人民政府报告企业职工养老保险工作和养老保险基金运作情况", "对养老保险基金经办机构实施业务监督", "应当履行的其他职责"]⟩
theorem rule_8f06f2d45a09_27 (e : Evidence) (k : Nat) (s : String) (h : check_8f06f2d45a09_27.items[k]? = some s) :
    (review check_8f06f2d45a09_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8f06f2d45a09_27 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_8f06f2d45a09_27 e k s h, applicable check_8f06f2d45a09_27 e k s h⟩
example : probes check_8f06f2d45a09_27 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第四十条（节选）　市和区应急管理部门依法对本行政区域内的安全生产工作履行下列综合监督管理职责：（一）拟定安全生产规划、政策和标准，分析预测本行政区域内的安全生产形势，发布安全生产信息；（二）指导协调、监督检查同级人民政府有关部门和下级人民政府安全生产工作；（三）对同级人民政府有关部门和下级人民政府落实安全生产监督管理责任制情况实施监督检查；（四）负责组织本行政区域内安全生产集中检查和专项督查；（五）组织指挥和协调安全生产相关应急救援工作，依法组织生产安全事故调查处理工作，监督事故查处和责任追究情况；（六）负责生产安全事故的综合统计分析工作，并定期向社会公布；（七）安全生产法律、法规、规章规定的其他职责。
逐项分工核对
-/
def check_7628bfb9f148_40 : Rule := ⟨.responsibility, "市和区应急管理部门依法对本行政区域内的安全生产工作履行下列综合监督管理职责：", ["拟定安全生产规划、政策和标准，分析预测本行政区域内的安全生产形势，发布安全生产信息", "指导协调、监督检查同级人民政府有关部门和下级人民政府安全生产工作", "对同级人民政府有关部门和下级人民政府落实安全生产监督管理责任制情况实施监督检查", "负责组织本行政区域内安全生产集中检查和专项督查", "组织指挥和协调安全生产相关应急救援工作，依法组织生产安全事故调查处理工作，监督事故查处和责任追究情况", "负责生产安全事故的综合统计分析工作，并定期向社会公布", "安全生产法律、法规、规章规定的其他职责"]⟩
theorem rule_7628bfb9f148_40 (e : Evidence) (k : Nat) (s : String) (h : check_7628bfb9f148_40.items[k]? = some s) :
    (review check_7628bfb9f148_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7628bfb9f148_40 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_7628bfb9f148_40 e k s h, applicable check_7628bfb9f148_40 e k s h⟩
example : probes check_7628bfb9f148_40 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_05ecc0f8c64e_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_05ecc0f8c64e_7 (e : Evidence) (k : Nat) (s : String) (h : check_05ecc0f8c64e_7.items[k]? = some s) :
    (review check_05ecc0f8c64e_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_05ecc0f8c64e_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_05ecc0f8c64e_7 e k s h, applicable check_05ecc0f8c64e_7 e k s h⟩
example : probes check_05ecc0f8c64e_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十四条（节选）　被审计单位应当按照审计机关规定的期限和要求，提供下列资料：（一）被审计单位基本情况和相关业务资料；（二）预算或者财务收支计划；（三）预算执行情况、决算和财务会计报告；（四）运用电子计算机储存、处理的财政收支、财务收支电子数据和电子计算机技术文档；（五）与审计事项相关的内部控制制度和会议纪要等文件资料；（六）在金融机构开立账户的情况；（七）内部审计机构和社会审计机构出具的审计报告；（八）其他相关资料。
逐项履行核对
-/
def check_6a4c89ac941f_14 : Rule := ⟨.duty, "被审计单位应当按照审计机关规定的期限和要求，提供下列资料：", ["被审计单位基本情况和相关业务资料", "预算或者财务收支计划", "预算执行情况、决算和财务会计报告", "运用电子计算机储存、处理的财政收支、财务收支电子数据和电子计算机技术文档", "与审计事项相关的内部控制制度和会议纪要等文件资料", "在金融机构开立账户的情况", "内部审计机构和社会审计机构出具的审计报告", "其他相关资料"]⟩
theorem rule_6a4c89ac941f_14 (e : Evidence) (k : Nat) (s : String) (h : check_6a4c89ac941f_14.items[k]? = some s) :
    (review check_6a4c89ac941f_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a4c89ac941f_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6a4c89ac941f_14 e k s h, applicable check_6a4c89ac941f_14 e k s h⟩
example : probes check_6a4c89ac941f_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十条（节选）　市和区总工会劳动法律监督委员会履行下列职责：（一）制定工会劳动法律监督工作计划；（二）对本辖区内用人单位遵守劳动法律法规情况实施监督，组织、指导、支持下级工会的劳动法律监督工作；（三）宣传劳动法律、法规、规章和政策;（四）培训、考核工会劳动法律监督员；（五）根据本条例规定，向用人单位发出《工会劳动法律监督提示函》，或者提请本级工会向用人单位发出《工会劳动法律监督意见书》；（六）根据本条例规定，提请本级工会向同级人民政府有关部门发出《工会劳动法律监督建议书》；（七）协助、配合同级人社等有关部门对用人单位遵守劳动法律、法规情况的检查；（八）办理上级工会劳动法律监督委员会交办的事项。
逐项分工核对
-/
def check_6583d99f1c45_10 : Rule := ⟨.responsibility, "市和区总工会劳动法律监督委员会履行下列职责：", ["制定工会劳动法律监督工作计划", "对本辖区内用人单位遵守劳动法律法规情况实施监督，组织、指导、支持下级工会的劳动法律监督工作", "宣传劳动法律、法规、规章和政策", "培训、考核工会劳动法律监督员", "根据本条例规定，向用人单位发出《工会劳动法律监督提示函》，或者提请本级工会向用人单位发出《工会劳动法律监督意见书》", "根据本条例规定，提请本级工会向同级人民政府有关部门发出《工会劳动法律监督建议书》", "协助、配合同级人社等有关部门对用人单位遵守劳动法律、法规情况的检查", "办理上级工会劳动法律监督委员会交办的事项"]⟩
theorem rule_6583d99f1c45_10 (e : Evidence) (k : Nat) (s : String) (h : check_6583d99f1c45_10.items[k]? = some s) :
    (review check_6583d99f1c45_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6583d99f1c45_10 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6583d99f1c45_10 e k s h, applicable check_6583d99f1c45_10 e k s h⟩
example : probes check_6583d99f1c45_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十一条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿选择与其自身情况相适应的志愿服务项目；（三）拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（四）获得从事志愿服务的相关信息、必要的物质条件和安全保障；（五）参加相关志愿服务培训；（六）取得志愿服务证明；（七）对志愿服务工作进行监督，提出批评和建议；（八）法律、法规、规章和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_b53dc4842997_11 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿选择与其自身情况相适应的志愿服务项目", "拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得从事志愿服务的相关信息、必要的物质条件和安全保障", "参加相关志愿服务培训", "取得志愿服务证明", "对志愿服务工作进行监督，提出批评和建议", "法律、法规、规章和志愿服务组织章程规定的其他权利"]⟩
theorem rule_b53dc4842997_11 (e : Evidence) (k : Nat) (s : String) (h : check_b53dc4842997_11.items[k]? = some s) :
    (review check_b53dc4842997_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b53dc4842997_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b53dc4842997_11 e k s h, applicable check_b53dc4842997_11 e k s h⟩
example : probes check_b53dc4842997_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第十九条（节选）　禁止在永定河流域河道管理范围内开展下列活动：（一）建设妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；（三）在行洪河道内种植阻碍行洪的林木和高秆作物；（四）设置阻水渔具；（五）倾倒、弃置矿渣、石渣、煤灰、泥土、垃圾等；（六）法律、法规规定的其他禁止性活动。
逐项禁令核对
-/
def check_1565e1b7abde_19 : Rule := ⟨.prohibition, "禁止在永定河流域河道管理范围内开展下列活动：", ["建设妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路", "在行洪河道内种植阻碍行洪的林木和高秆作物", "设置阻水渔具", "倾倒、弃置矿渣、石渣、煤灰、泥土、垃圾等", "法律、法规规定的其他禁止性活动"]⟩
theorem rule_1565e1b7abde_19 (e : Evidence) (k : Nat) (s : String) (h : check_1565e1b7abde_19.items[k]? = some s) :
    (review check_1565e1b7abde_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1565e1b7abde_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1565e1b7abde_19 e k s h, applicable check_1565e1b7abde_19 e k s h⟩
example : probes check_1565e1b7abde_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十三条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_8a4910fa2c92_13 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_8a4910fa2c92_13 (e : Evidence) (k : Nat) (s : String) (h : check_8a4910fa2c92_13.items[k]? = some s) :
    (review check_8a4910fa2c92_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8a4910fa2c92_13 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_8a4910fa2c92_13 e k s h, applicable check_8a4910fa2c92_13 e k s h⟩
example : probes check_8a4910fa2c92_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十一条（节选）　业主享有下列权利：（一）参加业主大会会议，发表意见，行使表决权；（二）推选业主代表，选举业主委员会成员，享有被选举权；（三）监督业主委员会的工作；（四）提议召开业主大会会议，就物业管理的有关事项提出建议；（五）提出制定或者修改管理规约、业主大会议事规则的建议；（六）按照物业服务合同的约定，接受物业服务企业提供的服务；（七）监督物业服务企业履行物业服务合同；（八）监督专项维修资金的管理和使用；（九）对共用部位、共用设施设备和相关场地使用情况的知情权和监督权；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_d020bc3e5b24_11 : Rule := ⟨.right, "业主享有下列权利：", ["参加业主大会会议，发表意见，行使表决权", "推选业主代表，选举业主委员会成员，享有被选举权", "监督业主委员会的工作", "提议召开业主大会会议，就物业管理的有关事项提出建议", "提出制定或者修改管理规约、业主大会议事规则的建议", "按照物业服务合同的约定，接受物业服务企业提供的服务", "监督物业服务企业履行物业服务合同", "监督专项维修资金的管理和使用", "对共用部位、共用设施设备和相关场地使用情况的知情权和监督权", "法律、法规规定的其他权利"]⟩
theorem rule_d020bc3e5b24_11 (e : Evidence) (k : Nat) (s : String) (h : check_d020bc3e5b24_11.items[k]? = some s) :
    (review check_d020bc3e5b24_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d020bc3e5b24_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_d020bc3e5b24_11 e k s h, applicable check_d020bc3e5b24_11 e k s h⟩
example : probes check_d020bc3e5b24_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第十七条（节选）　禁止在长城上从事下列活动：（一）取土、取砖（石）或者种植作物；（二）刻划、涂污；（三）架设、安装与长城保护无关的设施、设备；（四）驾驶交通工具，或者利用交通工具等跨越长城；（五）展示可能损坏长城的器具；（六）有组织地在未辟为参观游览区的长城点段举行活动；（七）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_64f87b800f49_17 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["取土、取砖（石）或者种植作物", "刻划、涂污", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具，或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城点段举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_64f87b800f49_17 (e : Evidence) (k : Nat) (s : String) (h : check_64f87b800f49_17.items[k]? = some s) :
    (review check_64f87b800f49_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64f87b800f49_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_64f87b800f49_17 e k s h, applicable check_64f87b800f49_17 e k s h⟩
example : probes check_64f87b800f49_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
