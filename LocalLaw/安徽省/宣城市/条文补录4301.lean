import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第六条（节选）　传统村落所在地乡（镇）人民政府应当做好下列工作:（一）组织编制并实施传统村落保护发展规划；（二）完善传统村落基础设施、公共服务设施、防火防灾安全设施，维护传统风貌，合理利用村落资源，改善人居环境；（三）引导村民开展乡村文化活动，挖掘、弘扬优秀传统民风民俗，并保护与之相关的空间场所、物质载体；（四）指导村民委员会做好传统村落保护利用工作；（五）履行法律、法规规定的其他职责。
逐项履行核对
-/
def check_e9ff96859dd0_6 : Rule := ⟨.duty, "传统村落所在地乡（镇）人民政府应当做好下列工作:", ["组织编制并实施传统村落保护发展规划", "完善传统村落基础设施、公共服务设施、防火防灾安全设施，维护传统风貌，合理利用村落资源，改善人居环境", "引导村民开展乡村文化活动，挖掘、弘扬优秀传统民风民俗，并保护与之相关的空间场所、物质载体", "指导村民委员会做好传统村落保护利用工作", "履行法律、法规规定的其他职责"]⟩
theorem rule_e9ff96859dd0_6 (e : Evidence) (k : Nat) (s : String) (h : check_e9ff96859dd0_6.items[k]? = some s) :
    (review check_e9ff96859dd0_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e9ff96859dd0_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e9ff96859dd0_6 e k s h, applicable check_e9ff96859dd0_6 e k s h⟩
example : probes check_e9ff96859dd0_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第十一条（节选）　传统村落保护发展规划应当因地制宜、体现特色，包括下列主要内容：（一）传统资源调查材料和传统村落档案；（二）保护原则、保护范围、保护对象；（三）保护发展定位和途径；（四）核心保护范围、建设控制地带范围及相应保护要求、措施，并合理划定村民新建房区域；（五）村落自然景观、历史环境要素、传统格局与整体风貌的保护要求及保护、整治措施；（六）不可移动文物、历史建筑、传统建筑等分类及相应保护措施；（七）非物质文化遗产保护传承的要求和措施；（八）人居环境、基础设施、公共服务设施改善和防火防灾措施；（九）保护发展规划分期实施方案以及近期拟实施的保护项目、整治改造项目；（十）其他应当规划的内容。
逐项履行核对
-/
def check_e9ff96859dd0_11 : Rule := ⟨.duty, "传统村落保护发展规划应当因地制宜、体现特色，包括下列主要内容：", ["传统资源调查材料和传统村落档案", "保护原则、保护范围、保护对象", "保护发展定位和途径", "核心保护范围、建设控制地带范围及相应保护要求、措施，并合理划定村民新建房区域", "村落自然景观、历史环境要素、传统格局与整体风貌的保护要求及保护、整治措施", "不可移动文物、历史建筑、传统建筑等分类及相应保护措施", "非物质文化遗产保护传承的要求和措施", "人居环境、基础设施、公共服务设施改善和防火防灾措施", "保护发展规划分期实施方案以及近期拟实施的保护项目、整治改造项目", "其他应当规划的内容"]⟩
theorem rule_e9ff96859dd0_11 (e : Evidence) (k : Nat) (s : String) (h : check_e9ff96859dd0_11.items[k]? = some s) :
    (review check_e9ff96859dd0_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e9ff96859dd0_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e9ff96859dd0_11 e k s h, applicable check_e9ff96859dd0_11 e k s h⟩
example : probes check_e9ff96859dd0_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第八条（节选）　居民委员会、村民委员会应当协助做好下列工作：（一）登记居家老年人健康状况、家庭情况等基本信息，收集居民、村民对居家养老服务的意见建议，宣传居家养老服务信息和政策；（二）接受委托采取上门探视、电话询问等方式，定期探访高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人；（三）及时向乡镇人民政府、街道办事处或者民政等有关部门报告违法或者不按照标准、服务协议提供居家养老服务的情况；（四）组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动；（五）教育、引导居民、村民依法履行赡养和扶养义务，调处家庭养老纠纷。
逐项履行核对
-/
def check_045075261cb0_8 : Rule := ⟨.duty, "居民委员会、村民委员会应当协助做好下列工作：", ["登记居家老年人健康状况、家庭情况等基本信息，收集居民、村民对居家养老服务的意见建议，宣传居家养老服务信息和政策", "接受委托采取上门探视、电话询问等方式，定期探访高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人", "及时向乡镇人民政府、街道办事处或者民政等有关部门报告违法或者不按照标准、服务协议提供居家养老服务的情况", "组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动", "教育、引导居民、村民依法履行赡养和扶养义务，调处家庭养老纠纷"]⟩
theorem rule_045075261cb0_8 (e : Evidence) (k : Nat) (s : String) (h : check_045075261cb0_8.items[k]? = some s) :
    (review check_045075261cb0_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_045075261cb0_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_045075261cb0_8 e k s h, applicable check_045075261cb0_8 e k s h⟩
example : probes check_045075261cb0_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
