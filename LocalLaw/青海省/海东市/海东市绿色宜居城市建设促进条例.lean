import Std

/- 《海东市绿色宜居城市建设促进条例》
海东市人民代表大会常务委员会 · 索引公布日 2019-12-11，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
-/

namespace LocalLaw.«青海省».«海东市».«海东市绿色宜居城市建设促进条例»

/- 原文
第二十八条　除法律法规规定的情形外，中心城区内不得饲养家禽家畜。居民饲养宠物不得影响环境卫生和居民日常生活。
市、区人民政府应当建立健全犬只登记、检疫、免疫、收容、处理等制度，规范犬只管理。
-/

/- 中心城区饲养限制。原则上禁止在中心城区饲养家禽、家畜，但法律法规规定的情形除外。 -/
def livestockKeepingProhibited (centralUrbanArea poultry livestock legalException : Bool) : Bool :=
  centralUrbanArea && (poultry || livestock) && !legalException

theorem statutory_exception_excludes_this_prohibition (central poultry livestock : Bool) : livestockKeepingProhibited central poultry livestock true = false := by
  cases central <;> cases poultry <;> cases livestock <;> rfl

example : livestockKeepingProhibited true true false false = true := by decide
example : livestockKeepingProhibited true true true true = false := by decide

/- 原文
第四十五条　违反本条例第三十一条规定，在城市规划区湿地范围内从事房地产、休闲度假等不符合环境保护的行为，可以由城市管理主管部门查封施工现场或者强制拆除；强制拆除依照相关法定程序进行。
-/

/- 湿地违法建设的强制拆除程序。对违反第三十一条且位于城市规划区湿地范围的不符合环境保护行为，城市管理主管部门可采取强制拆除，须依相关法定程序。 -/
def demolitionEligible (urbanPlanningWetland article31Violation environmentallyIncompatible urbanManagementAuthority lawfulProcedure : Bool) : Bool :=
  urbanPlanningWetland && article31Violation && environmentallyIncompatible && urbanManagementAuthority && lawfulProcedure

theorem demolition_requires_lawful_procedure (wetland violation incompatible authority : Bool) : demolitionEligible wetland violation incompatible authority false = false := by
  cases wetland <;> cases violation <;> cases incompatible <;> cases authority <;> rfl

example : demolitionEligible true true true true true = true := by decide
example : demolitionEligible true true true true false = false := by decide

/- 原文
第五十条　本市中心城区规划区是指乐都区北至引胜河上李家村，南至瞿昙河沈家庄，西至乐都平安交界地区，东至老鸦峡；平安区南起南山，北到机场北和红崖子沟，东至平安与乐都交界处，西到河湟新区（原海东工业园区）西侧三十里堡一带，面积约二百二十四平方公里。
-/

/- 中心城区规划区的分区。按乐都区、平安区分别采用条文列明的边界，模型以位于各自边界内的事实为输入。 -/
def inCentralPlanningArea (inLedu inPingan withinLeduLimits withinPinganLimits : Bool) : Bool :=
  (inLedu && withinLeduLimits) || (inPingan && withinPinganLimits)

theorem pingan_uses_its_own_boundaries (withinLedu withinPingan : Bool) : inCentralPlanningArea false true withinLedu withinPingan = withinPingan := by
  rfl

example : inCentralPlanningArea false true false true = true := by decide
example : inCentralPlanningArea false true true false = false := by decide

end LocalLaw.«青海省».«海东市».«海东市绿色宜居城市建设促进条例»
