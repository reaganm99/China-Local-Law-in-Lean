import Std

/- 《宁波市气象灾害防御条例》
宁波市人民代表大会常务委员会 · 索引公布日 2018-08-16，施行日 2018-08-16
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市气象灾害防御条例»

/- 原文
第二十一条　台风可能登陆的地区和可能严重影响的地区，当地人民政府应当根据台风警报和预警信号，及时启动台风应急预案，组织有关部门和单位做好各项防御工作。
-/

/- 台风可能登陆或严重影响地区的政府义务。对可能登陆的地区或可能严重影响的地区，当地政府应根据警报和预警信号及时启动预案并组织相关部门和单位开展防御。 -/
def typhoonResponseComplies
    (possibleLandfall possibleSevereImpact timelyPlan organizedDefense : Bool) : Bool :=
  !(possibleLandfall || possibleSevereImpact) || (timelyPlan && organizedDefense)

theorem typhoonResponseRequiresBothActions
    (landfall impact plan defense : Bool)
    (affected : (landfall || impact) = true) :
    typhoonResponseComplies landfall impact plan defense = true ↔
      plan = true ∧ defense = true := by
  have applicable : (landfall || impact) = true := affected
  change (!(landfall || impact) || (plan && defense)) = true ↔ _
  simp [applicable]

example : typhoonResponseComplies false true true true = true := by decide
example : typhoonResponseComplies true false true false = false := by decide

/- 原文
第二十七条　各类建（构）筑物、场所或者设施安装的雷电防护装置（以下简称防雷装置）应当符合国家有关防雷标准的规定，并与主体工程同时设计、同时施工、同时投入使用。
-/

/- 防雷装置与主体工程同步要求。安装的防雷装置须符合国家有关防雷标准，且设计、施工和投入使用三个环节均须与主体工程同步。 -/
def lightningProtectionComplies
    (meetsNationalStandards concurrentDesign concurrentConstruction concurrentCommissioning : Bool) :
    Bool :=
  meetsNationalStandards && concurrentDesign && concurrentConstruction && concurrentCommissioning

theorem lightningProtectionNeedsConcurrentCommissioning :
    lightningProtectionComplies true true true false = false := by decide

example : lightningProtectionComplies true true true true = true := by decide
example : lightningProtectionComplies true false true true = false := by decide
example : lightningProtectionComplies false true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市气象灾害防御条例»
