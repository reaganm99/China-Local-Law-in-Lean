import Std

/- 《张家口市城市市容和环境卫生管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市城市市容和环境卫生管理条例»

/- 原文
第十七条　城市雕塑及其他景观设施应当保持整洁美观，出现残缺污损、色彩剥蚀等情形的，应当及时更新、修复或者清理。
-/

/- 城市雕塑及其他景观设施的瑕疵处置。残缺、污损或色彩剥蚀时，及时更新、修复或清理 -/
def landscapeResponse (incomplete soiled faded renewed repaired cleaned : Bool) : Bool :=
  !(incomplete || soiled || faded) || renewed || repaired || cleaned

theorem landscape_defect_requires_response (incomplete soiled faded : Bool)
    (h : (incomplete || soiled || faded) = true) :
    landscapeResponse incomplete soiled faded false false false = false := by
  simp [landscapeResponse, h]

example : landscapeResponse false true false false false true = true := by decide
example : landscapeResponse false false true false false false = false := by decide

/- 原文
第二十八条　利用城市道路、公共场地停放机动车、非机动车的，应当按照政府职能部门统一划定的区域进行有序停放，不得随意停放，影响市容环境。
-/

/- 城市道路或公共场地上的车辆停放。机动车与非机动车均应在统一划定区域内有序停放 -/
def publicParking (onRoad onPublicGround inDesignatedArea orderly : Bool) : Bool :=
  !(onRoad || onPublicGround) || (inDesignatedArea && orderly)

theorem orderly_parking_requires_designated_area (onRoad onPublicGround inDesignatedArea : Bool)
    (h : (onRoad || onPublicGround) = true) :
    publicParking onRoad onPublicGround inDesignatedArea true = inDesignatedArea := by
  simp [publicParking, h]

example : publicParking true false true true = true := by decide
example : publicParking false true false true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市城市市容和环境卫生管理条例»


/- 《张家口市城市市容和环境卫生管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市城市市容和环境卫生管理条例».Extra15

/- 原文
第十五条　在建筑物外立面或者顶部安装的太阳能板、空调外机、防盗网等设施设备，应当保持安全、整洁、美观。
-/

/- 建筑外立面或顶部设备。在外立面或顶部安装的设备应当保持安全、整洁和美观。 -/
def equipmentCompliant (exteriorOrRoof safe clean visuallyOrderly : Bool) : Bool :=
  !exteriorOrRoof || (safe && clean && visuallyOrderly)

theorem equipmentCompliantRule : equipmentCompliant true false true true = false := by decide

example : equipmentCompliant true true true true = true := by decide
example : equipmentCompliant true true false true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市城市市容和环境卫生管理条例».Extra15
