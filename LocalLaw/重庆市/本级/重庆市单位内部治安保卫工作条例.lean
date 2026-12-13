import Std

/- 《重庆市单位内部治安保卫工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
-/

namespace LocalLaw.«重庆市».«本级».«重庆市单位内部治安保卫工作条例»

/- 原文
第二条　本市行政区域内单位的内部治安保卫工作，均应当遵守本条例。
-/

/- 地域适用范围。以单位内部事务及重庆市行政区域为适用条件。 -/
def applies (inCity internalUnitWork : Bool) : Bool :=
  inCity && internalUnitWork

theorem scope_excludes_outside (internalUnitWork : Bool) :
    applies false internalUnitWork = false := rfl

example : applies true true = true := rfl
example : applies true false = false := rfl

/- 原文
第三条　市和区县（自治县）人民政府统一领导本辖区单位内部治安保卫工作。
市和区县（自治县）公安机关依法对单位内部治安保卫工作进行指导和监督。
-/

/- 市和区县（自治县）行政机关的职责分工。人民政府统一领导，公安机关依法指导、监督。 -/
inductive Level where
  | municipality | county
inductive Authority where
  | government | publicSecurity
inductive Function where
  | leadership | guidance | oversight

def assigned (_level : Level) : Authority → Function → Bool
  | .government, .leadership => true
  | .publicSecurity, .guidance | .publicSecurity, .oversight => true
  | _, _ => false

theorem same_municipal_and_county_roles (a : Authority) (f : Function) :
    assigned .municipality a f = assigned .county a f := rfl

example : assigned .county .publicSecurity .oversight = true := rfl
example : assigned .municipality .government .guidance = false := rfl

/- 原文
第四条　单位内部治安保卫工作实行治安保卫责任制。单位法定代表人或者主要负责人是单位内部治安保卫责任人，负责本单位内部治安保卫工作。
-/

/- 单位内部责任归属。法定代表人或者主要负责人承担本单位责任。 -/
def responsible (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem principal_is_responsible (legalRepresentative : Bool) :
    responsible legalRepresentative true = true := by
  cases legalRepresentative <;> rfl

example : responsible true false = true := rfl
example : responsible false false = false := rfl

/- 原文
第五条　单位内部治安保卫工作的主要任务是：
（一）制定和完善本单位的各项治安保卫工作制度，落实各项治安防范措施；
（二）预防和制止单位发生各种违法犯罪行为，调解单位内部治安纠纷，维护单位正常秩序；
（三）加强治安信息工作，及时向公安机关报告发生在本单位的刑事案件、治安案件、治安灾害事故和不安定事端；
（四）保护刑事案件、治安案件和治安灾害事故现场，抢救受伤人员和物资，协助公安机关做好案件侦查、事故处理等工作；
（五）帮助教育本单位有违法行为或者轻微犯罪行为的人员，协助公安机关监督、考察、教育本单位被判处管制、剥夺政治权利、宣告缓刑、假释、监外执行和依法保外就医的犯罪分子，以及被监视居住、取保候审的犯罪嫌疑人；
（六）协助公安机关管理本单位的暂住人口和其他外来人口；
（七）法律、法规规定的其他治安保卫任务。
-/

/- 第七项的法定补充职责。法律或法规另行规定的此类任务属于职责。 -/
def residualDuty (setByLaw setByRegulation : Bool) : Bool :=
  setByLaw || setByRegulation

theorem residual_requires_legal_basis : residualDuty false false = false := rfl

example : residualDuty false true = true := rfl
example : residualDuty false false = false := rfl

/- 原文
第九条　单位应当根据实际需要，建立健全以下内部治安保卫工作制度，并明确单位内相关部门和人员的责任：
（一）门卫、值班、巡逻、守护制度；
（二）易燃、易爆、剧毒、放射性等危险物品和枪支弹药管理制度；
（三）涉密的产品、文件、图纸、档案、资料等保密管理制度；
（四）印鉴、财务资料和票据、现金、有价证券、文物、贵重物品、重要设备和物资等保卫管理制度；
（五）要害部位保卫管理制度；
（六）集体宿舍、招待所、食堂、浴室、俱乐部等公共场所安全管理制度；
（七）治安保卫工作监督检查及奖惩制度；
（八）刑事案件、治安案件、治安灾害事故的报告制度；
（九）法律、法规规定的其他治安保卫工作制度。
-/

/- 总句的内部责任明确义务。按照实际需要建立健全制度时，须明确相关部门及人员责任。 -/
def assignmentsComplete (departments personnel : Bool) : Bool :=
  departments && personnel

theorem department_assignment_alone_insufficient :
    assignmentsComplete true false = false := rfl

example : assignmentsComplete true true = true := rfl
example : assignmentsComplete false true = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市单位内部治安保卫工作条例»


/- 《重庆市单位内部治安保卫工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
-/

namespace LocalLaw.«重庆市».«本级».«重庆市单位内部治安保卫工作条例».Extra10

/- 原文
第十条　单位要害部门或者部位必须安装防火、防盗、防破坏、防泄密、防治安灾害事故的安全设施或者技术防范装置，并根据需要组织值班护卫。
-/

/- 重点部门行政安全责任。要害部门配置法定防护并按需组织值班护卫。只核对义务，不建模安防配置技术。 -/
def keyDepartmentSafetyAdministration (criticalDepartmentOrLocation requiredSafetyFacilityOrDevice guardDutyWhereNecessary : Bool) : Bool :=
  !(criticalDepartmentOrLocation) || (requiredSafetyFacilityOrDevice && guardDutyWhereNecessary)
theorem keyDepartmentSafetyAdministrationRequired (requiredSafetyFacilityOrDevice guardDutyWhereNecessary : Bool) :
    keyDepartmentSafetyAdministration true requiredSafetyFacilityOrDevice guardDutyWhereNecessary = true ↔ requiredSafetyFacilityOrDevice = true ∧ guardDutyWhereNecessary = true := by
  simp [keyDepartmentSafetyAdministration, Bool.and_eq_true]
example : keyDepartmentSafetyAdministration true true true = true := by decide
example : keyDepartmentSafetyAdministration true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市单位内部治安保卫工作条例».Extra10
