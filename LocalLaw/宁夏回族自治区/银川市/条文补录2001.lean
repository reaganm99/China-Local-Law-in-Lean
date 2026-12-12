import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第七条（节选）　议案或者报告，应当包括以下主要内容：（一）重大事项的基本情况；（二）重大事项的决策方案以及必要性、可行性说明；（三）与重大事项有关的法律、法规、规章、政策依据以及统计数据、调查论证报告等资料；（四）各方面对重大事项的意见及协商协调情况、存在的主要问题。
清单义务适用
-/
def check_65b9e3a65d68_7 : Rule := ⟨.duty, "议案或者报告，应当包括以下主要内容：", ["重大事项的基本情况", "重大事项的决策方案以及必要性、可行性说明", "与重大事项有关的法律、法规、规章、政策依据以及统计数据、调查论证报告等资料", "各方面对重大事项的意见及协商协调情况、存在的主要问题"]⟩
theorem rule_65b9e3a65d68_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_65b9e3a65d68_7.items[k]? = some s) (a : eligible e s) :
    review check_65b9e3a65d68_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_65b9e3a65d68_7 e k s h a
example : tests check_65b9e3a65d68_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十二条（节选）　公园管理机构应当做好以下服务管理工作：（一）依法建立健全公园管理的各项制度，制定突发事件应急预案，并组织演练和修订；（二）保持园内设备、设施和绿化景观完好，做好安全管理，维护游览秩序；（三）保护公园内古树名木、文物古迹；（四）根据公园规划合理设置商业、服务设施；（五）制止破坏公园财产以及景观的行为，依法要求赔偿或者补偿；（六）为游人提供文明、优质、高效、周到、快捷的服务。
清单义务适用
-/
def check_136b1c01fea5_22 : Rule := ⟨.duty, "公园管理机构应当做好以下服务管理工作：", ["依法建立健全公园管理的各项制度，制定突发事件应急预案，并组织演练和修订", "保持园内设备、设施和绿化景观完好，做好安全管理，维护游览秩序", "保护公园内古树名木、文物古迹", "根据公园规划合理设置商业、服务设施", "制止破坏公园财产以及景观的行为，依法要求赔偿或者补偿", "为游人提供文明、优质、高效、周到、快捷的服务"]⟩
theorem rule_136b1c01fea5_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_136b1c01fea5_22.items[k]? = some s) (a : eligible e s) :
    review check_136b1c01fea5_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_136b1c01fea5_22 e k s h a
example : tests check_136b1c01fea5_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十八条（节选）　建设单位进行地下管线工程建设时，应当遵守以下规定：（一）向设计单位提供真实、准确、完整的地下管线现状资料；（二）事先通知地下管线产权和使用单位做好施工现场地下管线的监护工作；（三）按照规划要求为地下管线预留管线位置。
清单义务适用
-/
def check_42b2fb308f78_18 : Rule := ⟨.duty, "建设单位进行地下管线工程建设时，应当遵守以下规定：", ["向设计单位提供真实、准确、完整的地下管线现状资料", "事先通知地下管线产权和使用单位做好施工现场地下管线的监护工作", "按照规划要求为地下管线预留管线位置"]⟩
theorem rule_42b2fb308f78_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_42b2fb308f78_18.items[k]? = some s) (a : eligible e s) :
    review check_42b2fb308f78_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_42b2fb308f78_18 e k s h a
example : tests check_42b2fb308f78_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第六条（节选）　出租汽车经营者应当具备以下条件：（一）有符合规定的客运车辆及驾驶人员；（二）有与其经营规模相适应的停车场地；（三）有健全的组织机构、经营管理制度、安全生产管理制度和服务质量保障制度；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_c8cff48f3701_6 : Rule := ⟨.duty, "出租汽车经营者应当具备以下条件：", ["有符合规定的客运车辆及驾驶人员", "有与其经营规模相适应的停车场地", "有健全的组织机构、经营管理制度、安全生产管理制度和服务质量保障制度", "法律、法规规定的其他条件"]⟩
theorem rule_c8cff48f3701_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_c8cff48f3701_6.items[k]? = some s) (a : eligible e s) :
    review check_c8cff48f3701_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c8cff48f3701_6 e k s h a
example : tests check_c8cff48f3701_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第十条（节选）　申请从事餐厨垃圾经营性收集、运输服务的企业，应当具备以下条件：（一）有具备分类收集功能的全密闭专用收集容器；（二）具有防臭味扩散、防遗撒、防滴漏功能的餐厨垃圾运输专用车辆；（三）有固定的办公及机械、设备、车辆停放场所；（四）法律法规及规章规定的其他条件。
清单义务适用
-/
def check_9ae426393193_10 : Rule := ⟨.duty, "申请从事餐厨垃圾经营性收集、运输服务的企业，应当具备以下条件：", ["有具备分类收集功能的全密闭专用收集容器", "具有防臭味扩散、防遗撒、防滴漏功能的餐厨垃圾运输专用车辆", "有固定的办公及机械、设备、车辆停放场所", "法律法规及规章规定的其他条件"]⟩
theorem rule_9ae426393193_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ae426393193_10.items[k]? = some s) (a : eligible e s) :
    review check_9ae426393193_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ae426393193_10 e k s h a
example : tests check_9ae426393193_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第七条（节选）　开发区管委会行使下列职权：（一）负责国家法律、法规及相关政策在开发区的贯彻实施；（二）依法制定促进开发区经济发展的各项管理规定和鼓励招商引资、促进产业升级、企业自主创新、人才引进的政策和措施；（三）依据银川市经济社会发展规划和城市总体规划，组织编制开发区经济发展规划、控制性详细规划及有关专项规划，经市人民政府批准后组织实施；（四）按照规定权限负责审批开发区的投资项目，管理开发区的进出口贸易和对外经济技术合作；（五）负责开发区的财政事务和国有资产的管理；（六）负责开发区的招商引资，高新技术企业的审核和申报；（七）负责开发区的土地开发和公共服务设施、市政基础设施的规划、建设；（八）法律、法规规定的和自治区、银川市人民政府授予的其他职权。
清单职权适用
-/
def check_d8d1d272783e_7 : Rule := ⟨.power, "开发区管委会行使下列职权：", ["负责国家法律、法规及相关政策在开发区的贯彻实施", "依法制定促进开发区经济发展的各项管理规定和鼓励招商引资、促进产业升级、企业自主创新、人才引进的政策和措施", "依据银川市经济社会发展规划和城市总体规划，组织编制开发区经济发展规划、控制性详细规划及有关专项规划，经市人民政府批准后组织实施", "按照规定权限负责审批开发区的投资项目，管理开发区的进出口贸易和对外经济技术合作", "负责开发区的财政事务和国有资产的管理", "负责开发区的招商引资，高新技术企业的审核和申报", "负责开发区的土地开发和公共服务设施、市政基础设施的规划、建设", "法律、法规规定的和自治区、银川市人民政府授予的其他职权"]⟩
theorem rule_d8d1d272783e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8d1d272783e_7.items[k]? = some s) (a : eligible e s) :
    review check_d8d1d272783e_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_d8d1d272783e_7 e k s h a
example : tests check_d8d1d272783e_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第八条（节选）　开发区管委会依据市人民政府或有关行政管理部门的委托，在开发区内行使下列职权：（一）办理建设项目的建设规划选址意见书，建设用地规划许可证、建设工程规划许可证；（二）办理施工许可证；（三）园林绿化管理；（四）土地储备和土地出让、转让的受理、报批；（五）其他依法受委托的职权。
清单职权适用
-/
def check_d8d1d272783e_8 : Rule := ⟨.power, "开发区管委会依据市人民政府或有关行政管理部门的委托，在开发区内行使下列职权：", ["办理建设项目的建设规划选址意见书，建设用地规划许可证、建设工程规划许可证", "办理施工许可证", "园林绿化管理", "土地储备和土地出让、转让的受理、报批", "其他依法受委托的职权"]⟩
theorem rule_d8d1d272783e_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8d1d272783e_8.items[k]? = some s) (a : eligible e s) :
    review check_d8d1d272783e_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_d8d1d272783e_8 e k s h a
example : tests check_d8d1d272783e_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
