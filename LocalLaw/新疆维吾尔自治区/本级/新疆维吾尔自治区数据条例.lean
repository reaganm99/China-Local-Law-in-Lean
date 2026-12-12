import Std

/- 《新疆维吾尔自治区数据条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区数据条例»

/- 原文
第十一条　县级以上人民政府及有关部门推行首席数据官制度。首席数据官由本地区、本部门相关负责人兼任，负责统筹推进数据工作与业务工作协同管理。
鼓励企业事业单位建立首席数据官制度，推动数据价值创造、数据业务模式创新、数据应用场景开发等工作。
-/

/- 政府及有关部门的首席数据官任职。县级以上人民政府及有关部门推行首席数据官制度，由本地区、本部门相关负责人兼任。 -/
def meetsChiefDataOfficerCondition (isRelevantHead servesConcurrently : Bool) : Prop :=
  isRelevantHead = true ∧ servesConcurrently = true

theorem unrelatedOfficialCannotConcurrentlyServe (servesConcurrently : Bool) :
    ¬ meetsChiefDataOfficerCondition false servesConcurrently := by
  intro condition
  cases condition.1

example : meetsChiefDataOfficerCondition true true := ⟨rfl, rfl⟩

example : ¬ meetsChiefDataOfficerCondition true false := by
  unfold meetsChiefDataOfficerCondition
  decide

/- 原文
第二十二条　自治区人民政府数据主管部门应当统筹建设和管理自治区公共数据平台，依托政务云实现全区公共数据的归集、治理、共享和开放，推进兵地公共数据平台互联互通，数据资源共享开放。
财政资金保障运行的公共管理和服务机构不得在自治区公共数据平台之外新建跨部门、跨层级、跨地区的公共数据平台；已经建成的，应当按照有关规定整合归并至自治区公共数据平台。
-/

/- 财政保障机构的公共数据平台建设管理。财政资金保障运行的公共管理和服务机构不得在自治区公共数据平台之外新建跨部门、跨层级、跨地区的公共数据平台。 -/
def externalPublicPlatformProhibited
    (fiscallyFunded outsideRegionalPlatform acrossDepartments acrossLevels acrossRegions : Bool) :
    Prop :=
  fiscallyFunded = true ∧ outsideRegionalPlatform = true ∧
    (acrossDepartments = true ∨ acrossLevels = true ∨ acrossRegions = true)

theorem externalCrossDepartmentPlatformProhibited (acrossLevels acrossRegions : Bool) :
    externalPublicPlatformProhibited true true true acrossLevels acrossRegions :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : externalPublicPlatformProhibited true true false false true :=
  ⟨rfl, rfl, Or.inr (Or.inr rfl)⟩

example : ¬ externalPublicPlatformProhibited false true true true true := by
  unfold externalPublicPlatformProhibited
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区数据条例»
