import Std

/- 《杭州市机关运行资产管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市机关运行资产管理规定»

/- 原文
第七条　机关用地实行集中统一管理，应当集约节约利用。
机关事务主管部门对本级机关办公用房的规划、权属、配置、维修、处置实行统一管理。
禁止以技术业务用房等名义建设办公用房，或者违反规定在技术业务用房中设置办公用房。
-/

/- 第七条 第三款 办公用房建设与设置。禁止以技术业务用房等名义建设办公用房，禁止违反规定在技术业务用房中设置办公用房 -/
def prohibitedOfficePremises (constructionUnderOtherDesignation
    noncompliantSetupInTechnicalPremises : Bool) : Bool :=
  constructionUnderOtherDesignation || noncompliantSetupInTechnicalPremises

theorem either_office_premises_prohibition (construction setup : Bool) :
    prohibitedOfficePremises construction setup = true ↔
      construction = true ∨ setup = true := by
  cases construction <;> cases setup <;> decide

example : prohibitedOfficePremises true false = true := by decide
example : prohibitedOfficePremises false true = true := by decide
example : prohibitedOfficePremises false false = false := by decide

/- 原文
第十七条　各机关应当严格执行办公设备、办公家具等设备设施配置标准，规范使用、安全运行、定期维护。除国家、省、市另有规定外，设备设施应当登记在本机关名下，不得擅自出借、出租、处置或者改变用途。
-/

/- 第十七条 第二句 设备设施的登记与使用限制。国家、省、市均无另行规定时，设备设施应登记在本机关名下，且不得擅自出借、出租、处置或者改变用途 -/
def equipmentDefaultCompliant (nationalException provincialException municipalException
    registeredToAgency lentWithoutPermission leasedWithoutPermission
    disposedWithoutPermission repurposedWithoutPermission : Bool) : Prop :=
  (nationalException = false ∧ provincialException = false ∧ municipalException = false) →
    registeredToAgency = true ∧ lentWithoutPermission = false ∧
      leasedWithoutPermission = false ∧ disposedWithoutPermission = false ∧
      repurposedWithoutPermission = false

theorem equipment_default_requirements (registered lent leased disposed repurposed : Bool)
    (compliant : equipmentDefaultCompliant false false false registered lent leased
      disposed repurposed) :
    registered = true ∧ lent = false ∧ leased = false ∧ disposed = false ∧
      repurposed = false :=
  compliant ⟨rfl, rfl, rfl⟩

example : equipmentDefaultCompliant false false false true false false false false := by
  unfold equipmentDefaultCompliant
  decide

example : ¬ equipmentDefaultCompliant false false false true false true false false := by
  unfold equipmentDefaultCompliant
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市机关运行资产管理规定»
