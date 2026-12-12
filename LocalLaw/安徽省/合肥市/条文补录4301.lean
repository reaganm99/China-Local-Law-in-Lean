import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十九条（节选）　在三河历史文化名镇保护范围内，不得有下列行为：（一）破坏自然水系；（二）侵占、围填、覆盖、堵截河道或者坝塘;（三）在建筑物、构筑物上刻划、涂污；（四）侵占、损坏或者擅自移动、拆除公共设施；（五）使用燃煤锅炉；（六）超出三河镇人民政府划定的区域开展经营活动；（七）随意倾倒垃圾、排放污水；（八）其他有损环境和容貌的行为。
逐项禁令核对
-/
def check_bc246a44de47_19 : Rule := ⟨.prohibition, "在三河历史文化名镇保护范围内，不得有下列行为：", ["破坏自然水系", "侵占、围填、覆盖、堵截河道或者坝塘", "在建筑物、构筑物上刻划、涂污", "侵占、损坏或者擅自移动、拆除公共设施", "使用燃煤锅炉", "超出三河镇人民政府划定的区域开展经营活动", "随意倾倒垃圾、排放污水", "其他有损环境和容貌的行为"]⟩
theorem rule_bc246a44de47_19 (e : Evidence) (k : Nat) (s : String) (h : check_bc246a44de47_19.items[k]? = some s) :
    (review check_bc246a44de47_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bc246a44de47_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bc246a44de47_19 e k s h, applicable check_bc246a44de47_19 e k s h⟩
example : probes check_bc246a44de47_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十条（节选）　市、县（市）区、乡镇人民政府和有关部门及其工作人员不得对投资者和企业实施下列行为：（一）法律、行政法规或者省级以上人民政府未作规定，进行考核、评比、评优、达标、升级、排序和指定培训等活动；（二）要求提供赞助、资助或者捐献财物，无偿或者廉价提供劳务以及无偿或者变相占用财物；（三）要求订购报刊、音像制品，购买指定产品；（四）要求参加学会、协会、研究会等社会团体；（五）借款、借物、摊派费用、推销商品，要求为其他单位、个人提供担保，要求接受指定的评估、检测及其他社会中介机构有偿服务，要求接受指定的商业保险机构服务，要求在指定的媒体发布广告；（六）妨碍合法自主聘用职工；（七）其他妨碍正常生产经营活动或者侵害合法权益的行为。
逐项禁令核对
-/
def check_ff2f8f34ec24_10 : Rule := ⟨.prohibition, "市、县（市）区、乡镇人民政府和有关部门及其工作人员不得对投资者和企业实施下列行为：", ["法律、行政法规或者省级以上人民政府未作规定，进行考核、评比、评优、达标、升级、排序和指定培训等活动", "要求提供赞助、资助或者捐献财物，无偿或者廉价提供劳务以及无偿或者变相占用财物", "要求订购报刊、音像制品，购买指定产品", "要求参加学会、协会、研究会等社会团体", "借款、借物、摊派费用、推销商品，要求为其他单位、个人提供担保，要求接受指定的评估、检测及其他社会中介机构有偿服务，要求接受指定的商业保险机构服务，要求在指定的媒体发布广告", "妨碍合法自主聘用职工", "其他妨碍正常生产经营活动或者侵害合法权益的行为"]⟩
theorem rule_ff2f8f34ec24_10 (e : Evidence) (k : Nat) (s : String) (h : check_ff2f8f34ec24_10.items[k]? = some s) :
    (review check_ff2f8f34ec24_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff2f8f34ec24_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ff2f8f34ec24_10 e k s h, applicable check_ff2f8f34ec24_10 e k s h⟩
example : probes check_ff2f8f34ec24_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十条（节选）　单位、组织或者个人不得有下列侵害民营经济组织合法权益的行为：（一）违法干预经营自主权；（二）违法收费、罚款、摊派；（三）侵占、破坏或者违法查封、扣押、冻结、没收其合法财产；（四）侵犯依法取得的名称、字号、注册商标、专利和商业秘密；（五）以非法拘禁或者其他非法限制民营经济组织管理者人身自由的方式解决经济纠纷；（六）其他侵害民营经济组织合法权益的行为。
逐项禁令核对
-/
def check_a9054735f30c_40 : Rule := ⟨.prohibition, "单位、组织或者个人不得有下列侵害民营经济组织合法权益的行为：", ["违法干预经营自主权", "违法收费、罚款、摊派", "侵占、破坏或者违法查封、扣押、冻结、没收其合法财产", "侵犯依法取得的名称、字号、注册商标、专利和商业秘密", "以非法拘禁或者其他非法限制民营经济组织管理者人身自由的方式解决经济纠纷", "其他侵害民营经济组织合法权益的行为"]⟩
theorem rule_a9054735f30c_40 (e : Evidence) (k : Nat) (s : String) (h : check_a9054735f30c_40.items[k]? = some s) :
    (review check_a9054735f30c_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a9054735f30c_40 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a9054735f30c_40 e k s h, applicable check_a9054735f30c_40 e k s h⟩
example : probes check_a9054735f30c_40 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第五条（节选）　市、县（市）区城乡建设行政部门是地下管线建设管理的主管部门，应当做好下列工作：（一）监督、指导、管理和统筹协调地下管线建设；（二）组织制定全市统一的地下管线技术规范；（三）建设并维护地下管线综合管理信息系统，建立地下管线信息动态更新机制；（四）对供水、排水、燃气、热力地下管线实施行业监督和管理；（五）宣传和普及地下管线安全知识；（六）开展地下管线普查；（七）对于违反本条例规定的行为，依法调查处理；（八）其他依法应当履行的职责。
逐项履行核对
-/
def check_7e4dea7042cf_5 : Rule := ⟨.duty, "市、县（市）区城乡建设行政部门是地下管线建设管理的主管部门，应当做好下列工作：", ["监督、指导、管理和统筹协调地下管线建设", "组织制定全市统一的地下管线技术规范", "建设并维护地下管线综合管理信息系统，建立地下管线信息动态更新机制", "对供水、排水、燃气、热力地下管线实施行业监督和管理", "宣传和普及地下管线安全知识", "开展地下管线普查", "对于违反本条例规定的行为，依法调查处理", "其他依法应当履行的职责"]⟩
theorem rule_7e4dea7042cf_5 (e : Evidence) (k : Nat) (s : String) (h : check_7e4dea7042cf_5.items[k]? = some s) :
    (review check_7e4dea7042cf_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7e4dea7042cf_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7e4dea7042cf_5 e k s h, applicable check_7e4dea7042cf_5 e k s h⟩
example : probes check_7e4dea7042cf_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第二十四条（节选）　地下综合管廊建设单位应当向城乡建设行政主管部门移交下列资料：（一）地下综合管廊工程项目准备阶段文件、监理文件、施工文件、竣工验收文件和竣工图；（二）地下综合管廊和入廊管线覆土前竣工测量资料；（三）其他应当移交的资料。
逐项履行核对
-/
def check_b6de4ce093af_24 : Rule := ⟨.duty, "地下综合管廊建设单位应当向城乡建设行政主管部门移交下列资料：", ["地下综合管廊工程项目准备阶段文件、监理文件、施工文件、竣工验收文件和竣工图", "地下综合管廊和入廊管线覆土前竣工测量资料", "其他应当移交的资料"]⟩
theorem rule_b6de4ce093af_24 (e : Evidence) (k : Nat) (s : String) (h : check_b6de4ce093af_24.items[k]? = some s) :
    (review check_b6de4ce093af_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6de4ce093af_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6de4ce093af_24 e k s h, applicable check_b6de4ce093af_24 e k s h⟩
example : probes check_b6de4ce093af_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三十九条（节选）　设置公共信息标识应当经过批准并符合下列要求：（一）设计、制作符合国家、行业和地方标准；（二）出现污浊、损坏、脱落等影响使用的，业主单位应当及时清洗、修复。
逐项履行核对
-/
def check_c30e87c6a164_39 : Rule := ⟨.duty, "设置公共信息标识应当经过批准并符合下列要求：", ["设计、制作符合国家、行业和地方标准", "出现污浊、损坏、脱落等影响使用的，业主单位应当及时清洗、修复"]⟩
theorem rule_c30e87c6a164_39 (e : Evidence) (k : Nat) (s : String) (h : check_c30e87c6a164_39.items[k]? = some s) :
    (review check_c30e87c6a164_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c30e87c6a164_39 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c30e87c6a164_39 e k s h, applicable check_c30e87c6a164_39 e k s h⟩
example : probes check_c30e87c6a164_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第二十八条（节选）　城市轨道交通建设运营单位应当按照运营服务规范，向乘客提供下列服务：（一）为乘客提供信息查询、移动支付、投诉处理等便捷服务；（二）在醒目位置公示禁止、限制携带的物品目录；（三）在醒目位置公布首末班车运营时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息；（四）及时告知乘客首末班车运营时间调整、车站出入口封闭、设施设备故障、限制客流、甩站、封站、暂停运营等非正常运营信息；（五）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；（六）在列车车厢内提供城市轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息；（七）在车站提供问讯服务，引导乘客购票、乘车；（八）保持出入口、通道、无障碍设施完好；（九）在车站配置男、女卫生间和母婴设施；（十）在列车内设置老、弱、病、残、孕和携带婴幼儿的乘客专座；（十一）设立失物招领场所，及时发布乘客遗失物招领信息；（十二）其他应当提供的服务。
逐项履行核对
-/
def check_e1d4b77b5a38_28 : Rule := ⟨.duty, "城市轨道交通建设运营单位应当按照运营服务规范，向乘客提供下列服务：", ["为乘客提供信息查询、移动支付、投诉处理等便捷服务", "在醒目位置公示禁止、限制携带的物品目录", "在醒目位置公布首末班车运营时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息", "及时告知乘客首末班车运营时间调整、车站出入口封闭、设施设备故障、限制客流、甩站、封站、暂停运营等非正常运营信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息", "在列车车厢内提供城市轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息", "在车站提供问讯服务，引导乘客购票、乘车", "保持出入口、通道、无障碍设施完好", "在车站配置男、女卫生间和母婴设施", "在列车内设置老、弱、病、残、孕和携带婴幼儿的乘客专座", "设立失物招领场所，及时发布乘客遗失物招领信息", "其他应当提供的服务"]⟩
theorem rule_e1d4b77b5a38_28 (e : Evidence) (k : Nat) (s : String) (h : check_e1d4b77b5a38_28.items[k]? = some s) :
    (review check_e1d4b77b5a38_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e1d4b77b5a38_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e1d4b77b5a38_28 e k s h, applicable check_e1d4b77b5a38_28 e k s h⟩
example : probes check_e1d4b77b5a38_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十六条（节选）　用户不得有下列影响供热设施正常运行的行为：（一）不履行管理维护职责，造成用热系统漏水或者漏汽；（二）擅自连接或者隔断供热设施；（三）擅自与其他热源管道并网、安装管道泵，增加、减少供热管线或者用热设施，扩大用热面积；（四）擅自改变热用途或者向第三方转供热；（五）在供热设施上安装其他装置，盗用蒸汽或者热水；（六）损害用热计量器具；（七）擅自安装、改装、拆卸共用供热设施；（八）进行危害室内供热设施安全的装饰、装修等活动；（九）其他危害供热设施正常运行和影响供热效果的行为。
逐项禁令核对
-/
def check_ee7cbd50941c_36 : Rule := ⟨.prohibition, "用户不得有下列影响供热设施正常运行的行为：", ["不履行管理维护职责，造成用热系统漏水或者漏汽", "擅自连接或者隔断供热设施", "擅自与其他热源管道并网、安装管道泵，增加、减少供热管线或者用热设施，扩大用热面积", "擅自改变热用途或者向第三方转供热", "在供热设施上安装其他装置，盗用蒸汽或者热水", "损害用热计量器具", "擅自安装、改装、拆卸共用供热设施", "进行危害室内供热设施安全的装饰、装修等活动", "其他危害供热设施正常运行和影响供热效果的行为"]⟩
theorem rule_ee7cbd50941c_36 (e : Evidence) (k : Nat) (s : String) (h : check_ee7cbd50941c_36.items[k]? = some s) :
    (review check_ee7cbd50941c_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee7cbd50941c_36 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ee7cbd50941c_36 e k s h, applicable check_ee7cbd50941c_36 e k s h⟩
example : probes check_ee7cbd50941c_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十三条（节选）　居民委员会、村民委员会应当协助做好下列工作：（一）登记老年人基本信息和服务需求，建立老年人基本信息档案；（二）管理、维护养老服务设施，保障其正常运行；（三）监督、评议社区养老服务项目运行情况，收集居民对居家养老服务的意见、建议；（四）建立志愿服务登记、奖励制度，引导和推动居家养老公益活动；（五）建立老年人互助组织，开展自助、互助等养老活动；（六）定期走访探视高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人；（七）组织老年人开展文化娱乐、体育健身等活动；（八）开展其他居家养老服务。
逐项履行核对
-/
def check_de787ca0874e_13 : Rule := ⟨.duty, "居民委员会、村民委员会应当协助做好下列工作：", ["登记老年人基本信息和服务需求，建立老年人基本信息档案", "管理、维护养老服务设施，保障其正常运行", "监督、评议社区养老服务项目运行情况，收集居民对居家养老服务的意见、建议", "建立志愿服务登记、奖励制度，引导和推动居家养老公益活动", "建立老年人互助组织，开展自助、互助等养老活动", "定期走访探视高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人", "组织老年人开展文化娱乐、体育健身等活动", "开展其他居家养老服务"]⟩
theorem rule_de787ca0874e_13 (e : Evidence) (k : Nat) (s : String) (h : check_de787ca0874e_13.items[k]? = some s) :
    (review check_de787ca0874e_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_de787ca0874e_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_de787ca0874e_13 e k s h, applicable check_de787ca0874e_13 e k s h⟩
example : probes check_de787ca0874e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；（三）获得与所从事的志愿服务活动相关的信息和培训；（四）获得与所从事的志愿服务活动相关的必要条件和保障；（五）请求开展志愿服务活动的组织帮助解决在志愿服务活动中遇到的问题；（六）优先获得志愿者组织和其他志愿者提供帮助的权利；（七）对志愿服务组织工作进行监督，并提出意见和建议；（八）拒绝提供违反法律、法规和违背社会公德的服务；（九）法律、法规及志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_badc40058ed6_10 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "根据自己的意愿和时间、能力等条件，选择参加志愿服务活动", "获得与所从事的志愿服务活动相关的信息和培训", "获得与所从事的志愿服务活动相关的必要条件和保障", "请求开展志愿服务活动的组织帮助解决在志愿服务活动中遇到的问题", "优先获得志愿者组织和其他志愿者提供帮助的权利", "对志愿服务组织工作进行监督，并提出意见和建议", "拒绝提供违反法律、法规和违背社会公德的服务", "法律、法规及志愿服务组织章程规定的其他权利"]⟩
theorem rule_badc40058ed6_10 (e : Evidence) (k : Nat) (s : String) (h : check_badc40058ed6_10.items[k]? = some s) :
    (review check_badc40058ed6_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_badc40058ed6_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_badc40058ed6_10 e k s h, applicable check_badc40058ed6_10 e k s h⟩
example : probes check_badc40058ed6_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十三条（节选）　公民不得有下列损害公共秩序的行为：（一）在公共场所进行健身、广场舞、露天演唱等健身文娱活动时，违反环境噪声管理有关规定；（二）在影剧院、图书馆、纪念馆、博物馆、展览馆、科技馆、烈士陵园等公共场所喧哗、追逐；（三）在医院就医发生纠纷时，围堵医院，打骂医护人员；（四）法律、法规中禁止的其他行为。
逐项禁令核对
-/
def check_78a127bf9176_13 : Rule := ⟨.prohibition, "公民不得有下列损害公共秩序的行为：", ["在公共场所进行健身、广场舞、露天演唱等健身文娱活动时，违反环境噪声管理有关规定", "在影剧院、图书馆、纪念馆、博物馆、展览馆、科技馆、烈士陵园等公共场所喧哗、追逐", "在医院就医发生纠纷时，围堵医院，打骂医护人员", "法律、法规中禁止的其他行为"]⟩
theorem rule_78a127bf9176_13 (e : Evidence) (k : Nat) (s : String) (h : check_78a127bf9176_13.items[k]? = some s) :
    (review check_78a127bf9176_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_78a127bf9176_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_78a127bf9176_13 e k s h, applicable check_78a127bf9176_13 e k s h⟩
example : probes check_78a127bf9176_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十五条（节选）　公民不得有下列损害公共交通秩序的行为：（一）驾驶机动车、非机动车违反交通信号指示通行，影响执行紧急任务的警车、消防车、救护车、工程救险车通行；（二）驾驶机动车随意变道、穿插、加塞和超车，驾车时以手持方式使用手机等电子设备，遇行人正在通过时不停车让行；（三）驾驶非机动车违反规定进入高速公路、城市快速路、高架路、上跨式立交桥、下穿隧道等路面以及机动车道行驶，逆向行驶或者超速行驶，违反规定载人载物以及加装遮阳篷或者雨篷；（四）占用人行道、盲道、消防通道、应急车道和无障碍停车位、公交站点停车；（五）驾驶巡游出租汽车拒载或者未经乘客同意搭载其他人员；（六）违反交通信号指示行走，在车行道上兜售、散发物品，移动、钻爬、跨越、倚坐道路隔离设施，乘坐公共车辆时影响驾驶员安全驾驶；（七）乘坐公共交通工具时，携带宠物，污染车厢环境，躺卧或者占用他人座位放置物品；（八）法律、法规中禁止的其他行为。
逐项禁令核对
-/
def check_78a127bf9176_15 : Rule := ⟨.prohibition, "公民不得有下列损害公共交通秩序的行为：", ["驾驶机动车、非机动车违反交通信号指示通行，影响执行紧急任务的警车、消防车、救护车、工程救险车通行", "驾驶机动车随意变道、穿插、加塞和超车，驾车时以手持方式使用手机等电子设备，遇行人正在通过时不停车让行", "驾驶非机动车违反规定进入高速公路、城市快速路、高架路、上跨式立交桥、下穿隧道等路面以及机动车道行驶，逆向行驶或者超速行驶，违反规定载人载物以及加装遮阳篷或者雨篷", "占用人行道、盲道、消防通道、应急车道和无障碍停车位、公交站点停车", "驾驶巡游出租汽车拒载或者未经乘客同意搭载其他人员", "违反交通信号指示行走，在车行道上兜售、散发物品，移动、钻爬、跨越、倚坐道路隔离设施，乘坐公共车辆时影响驾驶员安全驾驶", "乘坐公共交通工具时，携带宠物，污染车厢环境，躺卧或者占用他人座位放置物品", "法律、法规中禁止的其他行为"]⟩
theorem rule_78a127bf9176_15 (e : Evidence) (k : Nat) (s : String) (h : check_78a127bf9176_15.items[k]? = some s) :
    (review check_78a127bf9176_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_78a127bf9176_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_78a127bf9176_15 e k s h, applicable check_78a127bf9176_15 e k s h⟩
example : probes check_78a127bf9176_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十七条（节选）　公民应当遵守下列社区行为规范：（一）邻里之间和睦共处、互相理解、互相帮助；（二）爱护和合理使用公共空间、设施设备，不占用、损坏物业的共用部位、共用设施设备以及附属设施，不违反规定接用电源线、自来水管、燃气管；（三）不在消防通道、疏散通道、安全出口、绿地停放车辆或者堆放物品；（四）不在公共楼道给电动自行车充电；（五）依法、文明饲养宠物，不在城市住宅和小区内饲养家禽家畜；（六）不违反规定装修房屋；（七）不在住宅内违反规定从事棋牌室、餐饮店等经营性活动；（八）法律、法规中规定的其他行为规范。
逐项履行核对
-/
def check_78a127bf9176_17 : Rule := ⟨.duty, "公民应当遵守下列社区行为规范：", ["邻里之间和睦共处、互相理解、互相帮助", "爱护和合理使用公共空间、设施设备，不占用、损坏物业的共用部位、共用设施设备以及附属设施，不违反规定接用电源线、自来水管、燃气管", "不在消防通道、疏散通道、安全出口、绿地停放车辆或者堆放物品", "不在公共楼道给电动自行车充电", "依法、文明饲养宠物，不在城市住宅和小区内饲养家禽家畜", "不违反规定装修房屋", "不在住宅内违反规定从事棋牌室、餐饮店等经营性活动", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_17 (e : Evidence) (k : Nat) (s : String) (h : check_78a127bf9176_17.items[k]? = some s) :
    (review check_78a127bf9176_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_78a127bf9176_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_78a127bf9176_17 e k s h, applicable check_78a127bf9176_17 e k s h⟩
example : probes check_78a127bf9176_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十条（节选）　公民应当遵守下列商业行为规范：（一）诚信经营、文明交易，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益；（二）不违反规定摆摊设点、出店经营，保持经营场所环境卫生整洁；（三）不使用高音喇叭或者其他发出高噪声的方法招揽顾客，未经批准不得在城市道路和公共场所举办商业活动；（四）法律、法规中规定的其他行为规范。
逐项履行核对
-/
def check_78a127bf9176_20 : Rule := ⟨.duty, "公民应当遵守下列商业行为规范：", ["诚信经营、文明交易，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益", "不违反规定摆摊设点、出店经营，保持经营场所环境卫生整洁", "不使用高音喇叭或者其他发出高噪声的方法招揽顾客，未经批准不得在城市道路和公共场所举办商业活动", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_20 (e : Evidence) (k : Nat) (s : String) (h : check_78a127bf9176_20.items[k]? = some s) :
    (review check_78a127bf9176_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_78a127bf9176_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_78a127bf9176_20 e k s h, applicable check_78a127bf9176_20 e k s h⟩
example : probes check_78a127bf9176_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十六条（节选）　市、县(区)人民政府应当在本级人大常委会举行会议审查和批准上年度本级决算草案的15日前向人大常委会提交下列材料：（一）决算草案以及与第十一条所列各表相对应的决算表；（二）决算草案的报告，包括预算执行情况、为完成预算所做工作、存在问题等情况；（三）关于年度决算草案的编制依据和说明；（四）有关重大事项的专门材料；（五）审计机关对本级预算执行和其他财政收支的审计工作报告。
逐项履行核对
-/
def check_b0a200cd1d0b_26 : Rule := ⟨.duty, "市、县(区)人民政府应当在本级人大常委会举行会议审查和批准上年度本级决算草案的15日前向人大常委会提交下列材料：", ["决算草案以及与第十一条所列各表相对应的决算表", "决算草案的报告，包括预算执行情况、为完成预算所做工作、存在问题等情况", "关于年度决算草案的编制依据和说明", "有关重大事项的专门材料", "审计机关对本级预算执行和其他财政收支的审计工作报告"]⟩
theorem rule_b0a200cd1d0b_26 (e : Evidence) (k : Nat) (s : String) (h : check_b0a200cd1d0b_26.items[k]? = some s) :
    (review check_b0a200cd1d0b_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b0a200cd1d0b_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b0a200cd1d0b_26 e k s h, applicable check_b0a200cd1d0b_26 e k s h⟩
example : probes check_b0a200cd1d0b_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
