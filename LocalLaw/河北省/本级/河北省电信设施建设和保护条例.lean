import Std

/- 《河北省电信设施建设和保护条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a64555b5d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
-/

namespace LocalLaw.«河北省».«本级».«河北省电信设施建设和保护条例»

/- 原文
第十三条　下列建设项目应当配套建设电信设施：
（一）城市道路、高速公路、轨道交通、铁路；
（二）机场、车站、港口、码头；
（三）学校、医院、文化体育场馆；
（四）公共机构办公场所、商务楼宇、城镇居民住宅小区、具备条件的农村居民住宅小区；
（五）旅游景区；
（六）其他大型建设项目。
前款所列建设项目内的电信设施建设应当纳入建设项目设计文件，统一施工和验收。所需经费纳入建设项目概算。
居民住宅小区应当按照国家标准设置光纤入户通信设施，未按照国家标准设置的，不予办理竣工验收备案。
-/

/- 住宅小区竣工验收备案。居民住宅小区未按国家标准设置光纤入户通信设施的，不予办理竣工验收备案 -/
def filingBar (residentialComplex meetsNationalStandard : Bool) : Bool :=
  residentialComplex && !meetsNationalStandard

theorem filingBarRequiresBoth (residentialComplex meetsNationalStandard : Bool)
    (bar : filingBar residentialComplex meetsNationalStandard = true) :
    residentialComplex = true ∧ meetsNationalStandard = false := by
  cases residentialComplex <;> cases meetsNationalStandard <;> simp_all [filingBar]

example : filingBar true false = true := rfl
example : filingBar true true = false := rfl
example : filingBar false false = false := rfl

/- 原文
第十五条　电信设施建设单位在民用建筑物上设置通信线路、配套设备等电信设施的，应当事先与民用建筑物产权人或者使用人协商支付使用费，并满足建筑物的荷载条件，维护建筑物的安全性，保证建筑物的正常使用。
公共机构办公场所或者政府投资为主的建设项目，应当为电信设施建设免费提供必要的场地。
通信铁塔、基站、地下管道、光缆、杆路等电信设施建设不改变其用地范围内土地的权属和使用性质，电信设施建设单位应当采用租赁等方式协商解决。需要征收土地的，依法办理相关手续。
-/

/- 第二款免费提供场地义务。公共机构办公场所或政府投资为主的建设项目，应为电信设施建设免费提供必要场地 -/
def mustProvideFreeSite (publicOffice primarilyGovernmentFunded necessarySite : Bool) : Bool :=
  (publicOffice || primarilyGovernmentFunded) && necessarySite

theorem eitherSiteCategoryTriggersDuty (publicOffice primarilyGovernmentFunded : Bool) :
    mustProvideFreeSite publicOffice primarilyGovernmentFunded true =
      (publicOffice || primarilyGovernmentFunded) := by
  cases publicOffice <;> cases primarilyGovernmentFunded <;> rfl

example : mustProvideFreeSite false true true = true := rfl
example : mustProvideFreeSite true false true = true := rfl
example : mustProvideFreeSite true false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省电信设施建设和保护条例»
