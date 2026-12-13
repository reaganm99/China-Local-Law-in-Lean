import Std

/- 《广州市市容环境卫生管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-05-18
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
-/

namespace LocalLaw.«广东省».«广州市».«广州市市容环境卫生管理规定»

/- 原文
第二十二条　新建、改建建筑物的阳台和窗户的护栏、防盗网、空调设备托架、遮阳（雨）篷、公用电视接收系统等设施应当按照城市容貌标准设置，已建成但不符合城市容貌标准的应逐步改造。
-/

/- 全文。新改建筑外设施符合城市容貌标准，存量不达标逐步改造。 -/
def buildingAppearanceStandards22 (listedExteriorFacility newBuilding alteredBuilding meetsAppearanceStandards existingNoncompliant progressivelyRetrofits : Bool) : Bool := listedExteriorFacility && (((newBuilding || alteredBuilding) && meetsAppearanceStandards) || (existingNoncompliant && progressivelyRetrofits))
theorem buildingAppearanceStandards22Positive : buildingAppearanceStandards22 true true false true false false = true := rfl
example : buildingAppearanceStandards22 true true false true false false = true := rfl
example : buildingAppearanceStandards22 true true false false false false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市市容环境卫生管理规定»
