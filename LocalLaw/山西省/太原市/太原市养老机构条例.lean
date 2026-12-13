import Std

/- 《太原市养老机构条例》
太原市人民代表大会常务委员会 · 施行日 2017-03-02
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
-/

namespace LocalLaw.«山西省».«太原市».«太原市养老机构条例»

/- 原文
第二十四条　举办养老机构应当按照有关规定，办理相关登记手续：
（一）非营利性养老机构，经批准设置为事业单位的，向事业单位登记管理机关办理登记手续；符合民办非企业单位登记条件的，向民政部门办理登记手续。
（二）营利性养老机构，向工商行政管理部门办理登记注册后，取得许可方可经营。
-/

/- 营利性养老机构经营的登记和许可条件。营利性养老机构须向工商行政管理部门办理登记注册，取得许可后方可经营 -/
def forProfitOperationConditions (businessRegistration licenseObtained : Bool) : Bool :=
  businessRegistration && licenseObtained

theorem forProfitOperationRequiresRegistrationAndLicense
    (businessRegistration licenseObtained : Bool)
    (h : forProfitOperationConditions businessRegistration licenseObtained = true) :
    businessRegistration = true ∧ licenseObtained = true := by
  cases businessRegistration <;> cases licenseObtained <;> simp_all [forProfitOperationConditions]

example : forProfitOperationConditions true true = true := rfl
example : forProfitOperationConditions true false = false := rfl
example : forProfitOperationConditions false true = false := rfl

/- 原文
第五十一条　政府举办的保障性养老机构收费标准实行政府定价或者政府指导价；其他养老机构自主确定收费标准。
养老机构配套设置的医疗机构开展医疗服务，执行医疗服务价格管理的有关规定。
养老机构应当将收费项目、收费标准等内容在收费场所显著位置进行公示，建有门户网站的同时在网站进行公示，接受社会监督。公示内容包括养老机构基本设施与条件、服务内容与等级、收费项目与标准等事项。
-/

/- 养老机构收费信息公示地点。收费场所显著位置应公示，有门户网站的还应在网站公示 -/
def feeDisclosureLocations (postedProminently hasPortal postedOnPortal : Bool) : Bool :=
  postedProminently && (!hasPortal || postedOnPortal)

theorem feeDisclosureRequiresPremisesAndExistingPortal
    (postedProminently hasPortal postedOnPortal : Bool)
    (h : feeDisclosureLocations postedProminently hasPortal postedOnPortal = true) :
    postedProminently = true ∧ (hasPortal = true → postedOnPortal = true) := by
  cases postedProminently <;> cases hasPortal <;> cases postedOnPortal <;>
    simp_all [feeDisclosureLocations]

example : feeDisclosureLocations true false false = true := rfl
example : feeDisclosureLocations true true true = true := rfl
example : feeDisclosureLocations true true false = false := rfl
example : feeDisclosureLocations false true true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市养老机构条例»


/- 《太原市养老机构条例》
太原市人民代表大会常务委员会 · 施行日 2017-03-02
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
-/

namespace LocalLaw.«山西省».«太原市».«太原市养老机构条例».Extra27

/- 原文
第二十七条　对非营利性养老机构建设全额免征行政事业性收费，对营利性养老机构建设减半征收行政事业性收费。
-/

/- 全文。非营利养老机构建设全额免行政事业性收费，营利性养老机构建设减半。 -/
def constructionFee27 (nonprofit : Bool) (ordinaryFee : Nat) : Nat :=
  if nonprofit then 0 else ordinaryFee / 2
theorem eldercareConstructionFee27 : constructionFee27 false 100 = 50 := by decide
example : constructionFee27 true 100 = 0 := rfl
example : constructionFee27 false 100 ≠ 0 := by decide

end LocalLaw.«山西省».«太原市».«太原市养老机构条例».Extra27
