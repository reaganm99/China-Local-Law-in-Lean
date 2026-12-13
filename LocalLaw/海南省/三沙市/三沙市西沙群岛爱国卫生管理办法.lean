import Std

/- 《三沙市西沙群岛爱国卫生管理办法》
三沙市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市西沙群岛爱国卫生管理办法»

/- 原文
第三条　本办法所称爱国卫生工作，包括健康教育与健康促进、公共环境卫生管理、城乡环境卫生整治、饮用水安全保障和病媒生物预防控制等工作。
-/

/- 健康教育与健康促进的范围。将健康教育和健康促进识别为爱国卫生工作的列举事项。 -/
inductive HealthWork where
  | education | promotion | unrelated
def enumeratedHealthEducation : HealthWork → Bool
  | .education | .promotion => true
  | .unrelated => false
theorem healthPromotionIncluded : enumeratedHealthEducation .promotion = true := rfl
example : enumeratedHealthEducation .education = true := rfl
example : enumeratedHealthEducation .unrelated = false := rfl

/- 原文
第十九条　市人民政府应当全面组织开展禁烟、控烟工作：
（一）禁止在室内公共场所吸烟；
（二）禁止未成年人吸烟。
-/

/- 室内公共场所及未成年人禁烟。在室内公共场所吸烟或者由未成年人吸烟，触发禁烟。 -/
def smokingProhibited (indoorPublicPlace minor : Bool) : Bool :=
  indoorPublicPlace || minor
theorem minorSmokingProhibited (indoorPublicPlace : Bool) :
    smokingProhibited indoorPublicPlace true = true := by
  cases indoorPublicPlace <;> rfl
example : smokingProhibited true false = true := rfl
example : smokingProhibited false false = false := rfl

/- 原文
第二十二条　对运送或携带上岛礁的动植物应当按照有关规定接受检验检疫，防止动物传染病、寄生虫病和植物危险性病、虫、杂草以及其他有害生物的传入，保障公民生命和公共卫生安全。
-/

/- 上岛礁程序义务的触发。动植物以运输或者随身携带方式上岛礁，触发依有关规定受检的义务。 -/
def arrivalReviewRequired (animalOrPlant transported carried : Bool) : Bool :=
  animalOrPlant && (transported || carried)
theorem carriageRequiresReview (transported : Bool) :
    arrivalReviewRequired true transported true = true := by
  cases transported <;> rfl
example : arrivalReviewRequired true true false = true := rfl
example : arrivalReviewRequired true false false = false := rfl

/- 原文
第二十四条　在传染病疫情爆发、流行时，市爱卫办应当协调有关部门采取下列预防、控制措施：
（一）加强对公共场所的消毒；
（二）加强粪便管理，清除垃圾、污物；
（三）加强自来水和其他饮用水的管理，保护饮用水源；
（四）开展防病知识的宣传；
（五）加强易使传染病传播扩散活动的卫生管理；
（六）其他有利于传染病疫情预防、控制的措施。
-/

/- 市爱卫办的协调程序。疫情暴发或者流行时触发协调有关部门的职责。 -/
def coordinationRequired (outbreak epidemic : Bool) : Bool :=
  outbreak || epidemic
theorem epidemicTriggersCoordination (outbreak : Bool) :
    coordinationRequired outbreak true = true := by
  cases outbreak <;> rfl
example : coordinationRequired true false = true := rfl
example : coordinationRequired false false = false := rfl

end LocalLaw.«海南省».«三沙市».«三沙市西沙群岛爱国卫生管理办法»
