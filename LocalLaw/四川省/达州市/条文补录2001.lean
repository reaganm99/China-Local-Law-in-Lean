import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第十七条（节选）　传统村落保护与利用规划应当包括以下内容：（一）保护原则、保护内容和保护范围；（二）核心保护区、建设控制地带的划定；（三）传统建筑保护措施，建设控制地带新建、改建、扩建、翻建建（构）筑物风貌打造及核心保护区建（构）筑物风貌整治指引图；（四）文化遗产的保护与利用和传承措施；（五）人居环境改善方案；（六）分期保护与利用实施方案；（七）配套基础设施、公共服务设施；（八）其他应该规划的内容。
清单义务适用
-/
def check_d2db3588535e_17 : Rule := ⟨.duty, "传统村落保护与利用规划应当包括以下内容：", ["保护原则、保护内容和保护范围", "核心保护区、建设控制地带的划定", "传统建筑保护措施，建设控制地带新建、改建、扩建、翻建建（构）筑物风貌打造及核心保护区建（构）筑物风貌整治指引图", "文化遗产的保护与利用和传承措施", "人居环境改善方案", "分期保护与利用实施方案", "配套基础设施、公共服务设施", "其他应该规划的内容"]⟩
theorem rule_d2db3588535e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_d2db3588535e_17.items[k]? = some s) (a : eligible e s) :
    review check_d2db3588535e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d2db3588535e_17 e k s h a
example : tests check_d2db3588535e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十三条（节选）　运营企业应当遵守以下规定：（一）执行相关行业标准、规范，建立、健全管理制度；（二）按照核准的线路、站点、运营时间和车型运营；（三）执行核准的收费标准和有关优惠乘车的规定；（四）建立智能化信息管理系统，并按照规定与行业信息管理系统互联互通，及时向相关部门提供所需信息和数据；（五）严格城市公共汽车驾驶员准入审查，按照规定开展从业人员岗前及在岗培训考核，并报市、县级道路运输管理机构备案；（六）遇重大公共活动或者发生灾害、突发事件等需要应急疏运的情形，服从市、县级道路运输管理机构的统一调度，及时组织车辆、人员进行疏运；（七）法律、法规的其他规定。
清单义务适用
-/
def check_a1349aab887a_33 : Rule := ⟨.duty, "运营企业应当遵守以下规定：", ["执行相关行业标准、规范，建立、健全管理制度", "按照核准的线路、站点、运营时间和车型运营", "执行核准的收费标准和有关优惠乘车的规定", "建立智能化信息管理系统，并按照规定与行业信息管理系统互联互通，及时向相关部门提供所需信息和数据", "严格城市公共汽车驾驶员准入审查，按照规定开展从业人员岗前及在岗培训考核，并报市、县级道路运输管理机构备案", "遇重大公共活动或者发生灾害、突发事件等需要应急疏运的情形，服从市、县级道路运输管理机构的统一调度，及时组织车辆、人员进行疏运", "法律、法规的其他规定"]⟩
theorem rule_a1349aab887a_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_a1349aab887a_33.items[k]? = some s) (a : eligible e s) :
    review check_a1349aab887a_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a1349aab887a_33 e k s h a
example : tests check_a1349aab887a_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第八条（节选）　街道办事处（乡镇人民政府）履行以下职责：（一）组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届；（二）指导、督促业主大会、业主委员会、物业服务人依法履行职责；（三）协调社区建设与物业管理的关系，调解处理物业管理纠纷；（四）指导和监督业主共同决定实施的物业服务招投标活动；（五）指导和监督物业服务项目的移交；（六）指导和协调老旧小区物业管理；（七）法律、法规规定的与物业管理活动相关的其他职责。
清单职责适用
-/
def check_098003c0081d_8 : Rule := ⟨.responsibility, "街道办事处（乡镇人民政府）履行以下职责：", ["组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届", "指导、督促业主大会、业主委员会、物业服务人依法履行职责", "协调社区建设与物业管理的关系，调解处理物业管理纠纷", "指导和监督业主共同决定实施的物业服务招投标活动", "指导和监督物业服务项目的移交", "指导和协调老旧小区物业管理", "法律、法规规定的与物业管理活动相关的其他职责"]⟩
theorem rule_098003c0081d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_098003c0081d_8.items[k]? = some s) (a : eligible e s) :
    review check_098003c0081d_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_098003c0081d_8 e k s h a
example : tests check_098003c0081d_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十七条（节选）　监事委员会主要履行以下职责：（一）审核业主委员会的工作计划和报告、业主大会收支情况报告；（二）监督业主委员会财务活动，包括筹集、管理、使用建筑物及其附属设施维修资金情况，物业共有部分、共用设施设备经营所得收益情况，业主大会、业主委员会工作经费的收支情况等；（三）监督业主委员会执行业主大会决定和决议的情况，对业主委员会及其成员侵害全体业主共同利益的行为，要求业主委员会予以纠正；（四）督促业主委员会及时召开业主大会会议；（五）向业主大会会议提出其职权范围内的建议、意见；（六）列席业主委员会会议，并对业主委员会决议的事项提出建议或者质询；（七）向业主大会报告监事委员会行使职权的情况并通告全体业主；（八）业主大会议事规则规定的其他职责。
清单职责适用
-/
def check_098003c0081d_17 : Rule := ⟨.responsibility, "监事委员会主要履行以下职责：", ["审核业主委员会的工作计划和报告、业主大会收支情况报告", "监督业主委员会财务活动，包括筹集、管理、使用建筑物及其附属设施维修资金情况，物业共有部分、共用设施设备经营所得收益情况，业主大会、业主委员会工作经费的收支情况等", "监督业主委员会执行业主大会决定和决议的情况，对业主委员会及其成员侵害全体业主共同利益的行为，要求业主委员会予以纠正", "督促业主委员会及时召开业主大会会议", "向业主大会会议提出其职权范围内的建议、意见", "列席业主委员会会议，并对业主委员会决议的事项提出建议或者质询", "向业主大会报告监事委员会行使职权的情况并通告全体业主", "业主大会议事规则规定的其他职责"]⟩
theorem rule_098003c0081d_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_098003c0081d_17.items[k]? = some s) (a : eligible e s) :
    review check_098003c0081d_17 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_098003c0081d_17 e k s h a
example : tests check_098003c0081d_17 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第二十七条（节选）　市、县级人民政府发展改革、经济和信息化、自然资源规划、住房城乡建设、城市管理主管部门应当依据各自职能职责承担以下工作：（一）根据国家产业结构调整指导目录，做好产业结构调整和建设项目布局，合理规划保护区及其上游区域场镇发展规模，严格控制保护区内的规划用地和项目建设，严格遵守规划环评及项目建设环评有关要求；（二）保护区河道管理范围外违法建筑物、构筑物的依法查处；（三）乡镇生活垃圾、生活污水收集转运处理设施建设和运行管理等；（四）法律、法规规定的其他保护管理职责。
清单义务适用
-/
def check_2e4ec1da35e5_27 : Rule := ⟨.duty, "市、县级人民政府发展改革、经济和信息化、自然资源规划、住房城乡建设、城市管理主管部门应当依据各自职能职责承担以下工作：", ["根据国家产业结构调整指导目录，做好产业结构调整和建设项目布局，合理规划保护区及其上游区域场镇发展规模，严格控制保护区内的规划用地和项目建设，严格遵守规划环评及项目建设环评有关要求", "保护区河道管理范围外违法建筑物、构筑物的依法查处", "乡镇生活垃圾、生活污水收集转运处理设施建设和运行管理等", "法律、法规规定的其他保护管理职责"]⟩
theorem rule_2e4ec1da35e5_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e4ec1da35e5_27.items[k]? = some s) (a : eligible e s) :
    review check_2e4ec1da35e5_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e4ec1da35e5_27 e k s h a
example : tests check_2e4ec1da35e5_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
