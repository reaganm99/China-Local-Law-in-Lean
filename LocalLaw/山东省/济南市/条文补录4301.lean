import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十四条（节选）　本条例第二十二条、第二十三条规定以外的其他企业职工代表大会行使下列职权：（一）听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同等情况的报告，并提出意见和建议；（二）依照法律、法规规定，审议通过或者否决集体合同草案、工资集体协议草案、劳动安全卫生措施计划、女职工权益保护方案、涉及职工利益的重要规章制度；（三）监督企业实施劳动法律、法规和履行集体合同的情况；（四）选举、罢免职工监事以及平等协商的职工方代表；（五）依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权。
逐项职权核对
-/
def check_441b8cf717e2_24 : Rule := ⟨.power, "本条例第二十二条、第二十三条规定以外的其他企业职工代表大会行使下列职权：", ["听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同等情况的报告，并提出意见和建议", "依照法律、法规规定，审议通过或者否决集体合同草案、工资集体协议草案、劳动安全卫生措施计划、女职工权益保护方案、涉及职工利益的重要规章制度", "监督企业实施劳动法律、法规和履行集体合同的情况", "选举、罢免职工监事以及平等协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_441b8cf717e2_24 (e : Evidence) (k : Nat) (s : String) (h : check_441b8cf717e2_24.items[k]? = some s) :
    (review check_441b8cf717e2_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_441b8cf717e2_24 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_441b8cf717e2_24 e k s h, applicable check_441b8cf717e2_24 e k s h⟩
example : probes check_441b8cf717e2_24 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十八条（节选）　职工代表享有下列权利：（一）参加职工代表大会，在职工代表大会上有选举权、被选举权和表决权；（二）对涉及职工权益的事项有知情权；（三）有权参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议、决定和落实提案情况进行监督；（四）参加职工代表大会或者经企业同意组织的有关活动，工资和其他福利待遇不受影响。
逐项权利核对
-/
def check_441b8cf717e2_28 : Rule := ⟨.right, "职工代表享有下列权利：", ["参加职工代表大会，在职工代表大会上有选举权、被选举权和表决权", "对涉及职工权益的事项有知情权", "有权参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议、决定和落实提案情况进行监督", "参加职工代表大会或者经企业同意组织的有关活动，工资和其他福利待遇不受影响"]⟩
theorem rule_441b8cf717e2_28 (e : Evidence) (k : Nat) (s : String) (h : check_441b8cf717e2_28.items[k]? = some s) :
    (review check_441b8cf717e2_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_441b8cf717e2_28 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_441b8cf717e2_28 e k s h, applicable check_441b8cf717e2_28 e k s h⟩
example : probes check_441b8cf717e2_28 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十六条（节选）　在农村公路、农村公路用地范围内禁止下列行为:（一）进行集市贸易、摆摊设点;（二）打场晒粮、堆放物料、种植作物、放养牲畜;（三）挖沟引水、漫路灌溉、采石取土；（四）撒漏污物、倾倒垃圾、焚烧物品、堵塞边沟;（五）损坏、破坏桥梁护栏、栏杆扶手，移动、涂改农村公路附属设施；（六）擅自架设、埋设管道、电缆；（七）擅自设置公路标志以外的其他标志;（八）擅自更新采伐树木；（九）其他损坏、破坏、污染、非法占用或者非法利用农村公路、公路用地和公路附属设施以及影响农村公路完好、安全、畅通的行为。
逐项禁令核对
-/
def check_52e8080f99df_26 : Rule := ⟨.prohibition, "在农村公路、农村公路用地范围内禁止下列行为:", ["进行集市贸易、摆摊设点", "打场晒粮、堆放物料、种植作物、放养牲畜", "挖沟引水、漫路灌溉、采石取土", "撒漏污物、倾倒垃圾、焚烧物品、堵塞边沟", "损坏、破坏桥梁护栏、栏杆扶手，移动、涂改农村公路附属设施", "擅自架设、埋设管道、电缆", "擅自设置公路标志以外的其他标志", "擅自更新采伐树木", "其他损坏、破坏、污染、非法占用或者非法利用农村公路、公路用地和公路附属设施以及影响农村公路完好、安全、畅通的行为"]⟩
theorem rule_52e8080f99df_26 (e : Evidence) (k : Nat) (s : String) (h : check_52e8080f99df_26.items[k]? = some s) :
    (review check_52e8080f99df_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_52e8080f99df_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_52e8080f99df_26 e k s h, applicable check_52e8080f99df_26 e k s h⟩
example : probes check_52e8080f99df_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十九条（节选）　热用户未经供热单位同意，不得有下列行为:（一）改变用热管网管径、增加用热管线或散热器；（二）在用热设施上安装放水、排汽装置；（三）安装或启闭控制装置；（四）转供热、改变用热性质及运行方式；（五）排放或取用供热管网蒸汽和热水。
逐项禁令核对
-/
def check_85792f03d51e_29 : Rule := ⟨.prohibition, "热用户未经供热单位同意，不得有下列行为:", ["改变用热管网管径、增加用热管线或散热器", "在用热设施上安装放水、排汽装置", "安装或启闭控制装置", "转供热、改变用热性质及运行方式", "排放或取用供热管网蒸汽和热水"]⟩
theorem rule_85792f03d51e_29 (e : Evidence) (k : Nat) (s : String) (h : check_85792f03d51e_29.items[k]? = some s) :
    (review check_85792f03d51e_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85792f03d51e_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_85792f03d51e_29 e k s h, applicable check_85792f03d51e_29 e k s h⟩
example : probes check_85792f03d51e_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十七条（节选）　任何单位和个人不得有下列行为:（一）损害、盗窃、围圈或者擅自移动、拆除城市功能照明设施；（二）擅自在城市功能照明设施的供电线路或者设备上接线用电；（三）擅自在城市功能照明设施上架设电力、通信、有线电视线（缆）或者安装其他设施；（四）在城市功能照明设施附近搭设炉灶或者使用其他明火；（五）在城市功能照明设施上刻划、涂污；（六）向灯具、检查井、台座内投放污物；（七）擅自在城市功能照明设施上张贴、悬挂、设置标识、宣传品、广告；（八）在城市功能照明设施杆塔基础或者地下管线安全地带乱搭乱建、堆放杂物、挖掘取土、倾倒腐蚀性废液（渣）；（九）其他损坏城市功能照明设施的行为。
逐项禁令核对
-/
def check_1d68ba7b3e30_67 : Rule := ⟨.prohibition, "任何单位和个人不得有下列行为:", ["损害、盗窃、围圈或者擅自移动、拆除城市功能照明设施", "擅自在城市功能照明设施的供电线路或者设备上接线用电", "擅自在城市功能照明设施上架设电力、通信、有线电视线（缆）或者安装其他设施", "在城市功能照明设施附近搭设炉灶或者使用其他明火", "在城市功能照明设施上刻划、涂污", "向灯具、检查井、台座内投放污物", "擅自在城市功能照明设施上张贴、悬挂、设置标识、宣传品、广告", "在城市功能照明设施杆塔基础或者地下管线安全地带乱搭乱建、堆放杂物、挖掘取土、倾倒腐蚀性废液（渣）", "其他损坏城市功能照明设施的行为"]⟩
theorem rule_1d68ba7b3e30_67 (e : Evidence) (k : Nat) (s : String) (h : check_1d68ba7b3e30_67.items[k]? = some s) :
    (review check_1d68ba7b3e30_67 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1d68ba7b3e30_67 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1d68ba7b3e30_67 e k s h, applicable check_1d68ba7b3e30_67 e k s h⟩
example : probes check_1d68ba7b3e30_67 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四十六条（节选）　以国有土地上的房屋申请抵押权登记的，应当提交下列材料:（一）申请书；（二）身份证明或者单位负责人证明、单位资格证明；（三）主债权合同；（四）抵押合同；（五）房屋所有权证和国有建设用地使用权证；（六）房屋抵押范围平面图。
逐项履行核对
-/
def check_94a182d77e32_46 : Rule := ⟨.duty, "以国有土地上的房屋申请抵押权登记的，应当提交下列材料:", ["申请书", "身份证明或者单位负责人证明、单位资格证明", "主债权合同", "抵押合同", "房屋所有权证和国有建设用地使用权证", "房屋抵押范围平面图"]⟩
theorem rule_94a182d77e32_46 (e : Evidence) (k : Nat) (s : String) (h : check_94a182d77e32_46.items[k]? = some s) :
    (review check_94a182d77e32_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_94a182d77e32_46 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_94a182d77e32_46 e k s h, applicable check_94a182d77e32_46 e k s h⟩
example : probes check_94a182d77e32_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第七十条（节选）　申请预购商品房预告登记的，应当提交下列材料:（一）申请书；（二）身份证明或者单位负责人证明、单位资格证明；（三）已登记备案的商品房预售合同；（四）当事人关于预告登记的约定；（五）房屋平面图。
逐项履行核对
-/
def check_94a182d77e32_70 : Rule := ⟨.duty, "申请预购商品房预告登记的，应当提交下列材料:", ["申请书", "身份证明或者单位负责人证明、单位资格证明", "已登记备案的商品房预售合同", "当事人关于预告登记的约定", "房屋平面图"]⟩
theorem rule_94a182d77e32_70 (e : Evidence) (k : Nat) (s : String) (h : check_94a182d77e32_70.items[k]? = some s) :
    (review check_94a182d77e32_70 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_94a182d77e32_70 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_94a182d77e32_70 e k s h, applicable check_94a182d77e32_70 e k s h⟩
example : probes check_94a182d77e32_70 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第九条（节选）　专职督学和兼职督学在教育督导中行使下列职权：（一）听取被督导对象的工作汇报，列席其有关会议，参加其教育、教学活动；（二）调阅有关的文件、档案、资料；（三）召开座谈会，进行个别访谈、调查、测试；（四）对被督导单位进行现场调查；（五）对被督导对象违反有关教育法律、法规、规章和政策的行为，向教育督导机构报告并提出处理意见或建议；（六）对危及师生人身安全、侵犯师生合法权益、扰乱学校正常教学秩序的行为予以制止，或者通知有关部门进行处理并听取处理结果的报告；（七）向本级人民政府和上级教育督导机构反映情况，提出意见和建议；（八）法律、法规规定的其他权利。
逐项职权核对
-/
def check_193bb6ef1ee3_9 : Rule := ⟨.power, "专职督学和兼职督学在教育督导中行使下列职权：", ["听取被督导对象的工作汇报，列席其有关会议，参加其教育、教学活动", "调阅有关的文件、档案、资料", "召开座谈会，进行个别访谈、调查、测试", "对被督导单位进行现场调查", "对被督导对象违反有关教育法律、法规、规章和政策的行为，向教育督导机构报告并提出处理意见或建议", "对危及师生人身安全、侵犯师生合法权益、扰乱学校正常教学秩序的行为予以制止，或者通知有关部门进行处理并听取处理结果的报告", "向本级人民政府和上级教育督导机构反映情况，提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_193bb6ef1ee3_9 (e : Evidence) (k : Nat) (s : String) (h : check_193bb6ef1ee3_9.items[k]? = some s) :
    (review check_193bb6ef1ee3_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_193bb6ef1ee3_9 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_193bb6ef1ee3_9 e k s h, applicable check_193bb6ef1ee3_9 e k s h⟩
example : probes check_193bb6ef1ee3_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十二条（节选）　任何单位和个人不得从事下列可能造成水土流失的活动:（一）毁坏非建设用地范围内梯田地堰；（二）在水库最高蓄水位以上面向库区的斜坡面上开荒、挖沙、取土、采石；（三）在水土保持重点防治区域内放牧；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_6dd2040e348e_12 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列可能造成水土流失的活动:", ["毁坏非建设用地范围内梯田地堰", "在水库最高蓄水位以上面向库区的斜坡面上开荒、挖沙、取土、采石", "在水土保持重点防治区域内放牧", "法律、法规禁止的其他行为"]⟩
theorem rule_6dd2040e348e_12 (e : Evidence) (k : Nat) (s : String) (h : check_6dd2040e348e_12.items[k]? = some s) :
    (review check_6dd2040e348e_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6dd2040e348e_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6dd2040e348e_12 e k s h, applicable check_6dd2040e348e_12 e k s h⟩
example : probes check_6dd2040e348e_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十四条（节选）　物业服务人应当按照物业服务合同约定履行下列义务：（一）提供清洁卫生、绿化养护、秩序维护等基本服务；（二）依法维护、管理物业服务区域内的公用设施；（三）建立日常管理档案及共有部分的资料档案；（四）采取合理措施保护业主、物业使用人的人身、财产安全；（五）法律、法规规定和物业服务合同约定的其他义务。
逐项履行核对
-/
def check_6a0924ef5b6d_54 : Rule := ⟨.duty, "物业服务人应当按照物业服务合同约定履行下列义务：", ["提供清洁卫生、绿化养护、秩序维护等基本服务", "依法维护、管理物业服务区域内的公用设施", "建立日常管理档案及共有部分的资料档案", "采取合理措施保护业主、物业使用人的人身、财产安全", "法律、法规规定和物业服务合同约定的其他义务"]⟩
theorem rule_6a0924ef5b6d_54 (e : Evidence) (k : Nat) (s : String) (h : check_6a0924ef5b6d_54.items[k]? = some s) :
    (review check_6a0924ef5b6d_54 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a0924ef5b6d_54 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6a0924ef5b6d_54 e k s h, applicable check_6a0924ef5b6d_54 e k s h⟩
example : probes check_6a0924ef5b6d_54 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八十一条（节选）　市住房和城乡建设主管部门履行下列物业管理职责：（一）制定物业管理相关政策，指导和监督区县住房和城乡建设主管部门开展辖区内物业管理的监督管理工作；（二）划定市区范围内的物业管理区域；（三）指导和监督本市住宅专项维修资金的筹集、管理和使用；（四）建立完善物业管理分级培训体系；（五）组织更新维护全市统一的物业管理服务信息系统；（六）指导市物业服务行业协会开展自律管理；（七）制定物业服务合同、业主管理规约、业主大会议事规则、业主委员会（执行机构）选举办法等示范文本；（八）监督建设开发、房屋销售、供气、供热、工程质量、房屋租赁、消防设计验收等方面规定的执行情况；（九）实施物业管理方面的其他监督管理职责。
逐项分工核对
-/
def check_6a0924ef5b6d_81 : Rule := ⟨.responsibility, "市住房和城乡建设主管部门履行下列物业管理职责：", ["制定物业管理相关政策，指导和监督区县住房和城乡建设主管部门开展辖区内物业管理的监督管理工作", "划定市区范围内的物业管理区域", "指导和监督本市住宅专项维修资金的筹集、管理和使用", "建立完善物业管理分级培训体系", "组织更新维护全市统一的物业管理服务信息系统", "指导市物业服务行业协会开展自律管理", "制定物业服务合同、业主管理规约、业主大会议事规则、业主委员会（执行机构）选举办法等示范文本", "监督建设开发、房屋销售、供气、供热、工程质量、房屋租赁、消防设计验收等方面规定的执行情况", "实施物业管理方面的其他监督管理职责"]⟩
theorem rule_6a0924ef5b6d_81 (e : Evidence) (k : Nat) (s : String) (h : check_6a0924ef5b6d_81.items[k]? = some s) :
    (review check_6a0924ef5b6d_81 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a0924ef5b6d_81 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6a0924ef5b6d_81 e k s h, applicable check_6a0924ef5b6d_81 e k s h⟩
example : probes check_6a0924ef5b6d_81 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五十一条（节选）　电力供应企业不得实施下列损害用户合法权益的行为：（一）违反规定中止供电，无故拖延供电；（二）自立收费项目，擅自更改收费标准；（三）对用户投诉、咨询推诿塞责，不及时处理；（四）不按照规定序位限电；（五）其他损害用户合法权益的行为。
逐项禁令核对
-/
def check_65a54c721f6f_51 : Rule := ⟨.prohibition, "电力供应企业不得实施下列损害用户合法权益的行为：", ["违反规定中止供电，无故拖延供电", "自立收费项目，擅自更改收费标准", "对用户投诉、咨询推诿塞责，不及时处理", "不按照规定序位限电", "其他损害用户合法权益的行为"]⟩
theorem rule_65a54c721f6f_51 (e : Evidence) (k : Nat) (s : String) (h : check_65a54c721f6f_51.items[k]? = some s) :
    (review check_65a54c721f6f_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_65a54c721f6f_51 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_65a54c721f6f_51 e k s h, applicable check_65a54c721f6f_51 e k s h⟩
example : probes check_65a54c721f6f_51 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十七条（节选）　驾驶机动车时，不得有下列妨碍安全驾驶的行为：（一）非紧急情况下急转、急停、骑线行驶；（二）吸烟、饮食、向道路上抛撒物品或者以手持方式使用移动电话；（三）赤脚、穿拖鞋。
逐项禁令核对
-/
def check_4e3e1f2a03cc_27 : Rule := ⟨.prohibition, "驾驶机动车时，不得有下列妨碍安全驾驶的行为：", ["非紧急情况下急转、急停、骑线行驶", "吸烟、饮食、向道路上抛撒物品或者以手持方式使用移动电话", "赤脚、穿拖鞋"]⟩
theorem rule_4e3e1f2a03cc_27 (e : Evidence) (k : Nat) (s : String) (h : check_4e3e1f2a03cc_27.items[k]? = some s) :
    (review check_4e3e1f2a03cc_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4e3e1f2a03cc_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4e3e1f2a03cc_27 e k s h, applicable check_4e3e1f2a03cc_27 e k s h⟩
example : probes check_4e3e1f2a03cc_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
