import Std

/- 《衡水市爱国卫生条例》
衡水市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市爱国卫生条例»

/- 原文
第十三条　城市人居环境治理应当符合以下标准：
（一）主次干道和街巷路面平整干净、照明设施完善，临街建筑物、构筑物外立面保持外形完好、整洁，沿街门店无店外经营、作业、展示商品或者堆放、吊挂、晾晒物品；
（二）生活垃圾分类和收集容器配置齐全，收集运输体系完善，做到生活垃圾日产日清、分类处理；
（三）公共厕所设置满足需要、布局合理、设施完好、管理规范；
（四）城市水面、绿地保持整洁美观，无垃圾杂物；
（五）商业综合体、大中型超市、农贸市场卫生管理制度健全规范，环卫设施齐全，配备卫生管理和保洁人员，清洗、消毒、保洁工作符合有关卫生标准和要求；
（六）建筑工地符合国家卫生和环保标准，围墙、围栏保持整洁、完好，待建工地按照相关规定规范管理；
（七）单位、居民小区的庭院、楼道等公共区域保持干净整洁，无乱堆乱放杂物，无宠物粪便，无违法违规饲养畜禽；
（八）集中式供水的水质符合国家生活饮用水卫生标准；
（九）法律、法规规定的其他城市人居环境治理标准。
-/

/- 第二项生活垃圾治理。分类和收集容器、收集运输体系、日产日清、分类处理均须满足 -/
def wasteStandard (containersComplete transportComplete dailyClearance sortedTreatment : Bool) : Prop :=
  containersComplete = true ∧ transportComplete = true ∧ dailyClearance = true ∧
    sortedTreatment = true

theorem wasteStandardRequiresDailyClearanceAndSorting (c t d s : Bool)
    (h : wasteStandard c t d s) : d = true ∧ s = true :=
  h.2.2

example : wasteStandard true true true true := by unfold wasteStandard; decide
example : ¬ wasteStandard true true true false := by unfold wasteStandard; decide

/- 原文
第二十八条　餐饮、食品、旅馆、美容美发、洗浴、文化娱乐等行业应当取得食品经营许可证或者卫生许可证，从业人员取得健康合格证明，卫生设施符合相关标准要求。
-/

/- 所列行业的行政卫生要求。须取得两类许可证之一，并满足人员健康证明和设施标准要求 -/
def sectorStandard (foodLicense sanitationLicense staffCertificates facilityStandard : Bool) : Prop :=
  (foodLicense = true ∨ sanitationLicense = true) ∧ staffCertificates = true ∧
    facilityStandard = true

theorem sanitationLicenseRequiredWithoutFoodLicense (s h f : Bool)
    (compliant : sectorStandard false s h f) : s = true := by
  simpa using compliant.1

example : sectorStandard false true true true := by unfold sectorStandard; decide
example : ¬ sectorStandard true false false true := by unfold sectorStandard; decide

end LocalLaw.«河北省».«衡水市».«衡水市爱国卫生条例»


/- 《衡水市爱国卫生条例》
衡水市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市爱国卫生条例».Extra33

/- 原文
第三十三条　本条例所称病媒生物，是指能直接或者间接传播人类疾病，危害、威胁人类健康的生物，包括鼠、蚊、蝇、蟑螂等有害生物。
-/

/- 病媒生物定义。直接或间接传播人类疾病，并危害或威胁健康者，属于本条例所称病媒生物。 -/
def diseaseVectorScope (direct indirect harms threatens : Bool) : Bool :=
  (direct || indirect) && (harms || threatens)

theorem diseaseVectorScopeIff (direct indirect harms threatens : Bool) :
    diseaseVectorScope direct indirect harms threatens = true ↔
    (direct = true ∨ indirect = true) ∧ (harms = true ∨ threatens = true) := by
  simp [diseaseVectorScope, Bool.and_eq_true, Bool.or_eq_true]

example : diseaseVectorScope false true false true = true := by decide
example : diseaseVectorScope false false true true = false := by decide

/- 原文
第三十四条　本条例关于县级人民政府的有关规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。
-/

/- 管委会条款适用。有关县级政府规定适用于衡水高新区管委会和滨湖新区管委会。 -/
inductive ManagementCommittee where
  | highTechDevelopmentZone | binhuNewDistrict | other
  deriving DecidableEq

def countyGovernmentRulesApply (committee : ManagementCommittee) : Bool :=
  committee != .other

theorem countyGovernmentRulesForCommittees (committee : ManagementCommittee) :
    countyGovernmentRulesApply committee = true ↔
    committee = .highTechDevelopmentZone ∨ committee = .binhuNewDistrict := by
  cases committee <;> decide

example : countyGovernmentRulesApply .binhuNewDistrict = true := by decide
example : countyGovernmentRulesApply .other = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市爱国卫生条例».Extra33
