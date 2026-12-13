import Std

/- 《徐州市养犬管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市养犬管理条例»

/- 原文
第十一条　个人申请养犬的，应当向其住所地的县（市、区）公安部门提出书面申请，并符合下列条件：
（一）有完全民事行为能力；
（二）有单独的住房；
（三）与所在住宅小区物业服务企业签订了遵守小区养犬公约的协议，或者与住所地社区居民委员会签订了养犬责任书；
（四）所养犬只符合本条例第十条有关犬只数量、品种、标准的规定。
-/

/- 个人申请的条件与文书。书面申请提交住所地的县级公安部门，申请人须有完全民事行为能力、单独住房、两项替代文书至少一项，犬只须符合第十条要求。 -/
def personalDogApplication
    (writtenToLocalPolice fullCapacity separateHome propertyAgreement
      communityUndertaking conformingDog : Bool) : Bool :=
  writtenToLocalPolice && fullCapacity && separateHome &&
    (propertyAgreement || communityUndertaking) && conformingDog

theorem eitherUndertakingSuffices (propertyAgreement communityUndertaking : Bool) :
    personalDogApplication true true true propertyAgreement communityUndertaking true =
      (propertyAgreement || communityUndertaking) := by
  cases propertyAgreement <;> cases communityUndertaking <;> decide

example : personalDogApplication true true true false true true = true := by decide
example : personalDogApplication true true true true false true = true := by decide
example : personalDogApplication true true true false false true = false := by decide

/- 原文
第十四条　外来人员携带犬只进入本市的，应当持有免疫证明。
外来人员不得携带大型犬和烈性犬进入本市重点管理区，经依法批准的除外。
外来人员携带小型观赏犬进入本市超过一个月的，应当办理养犬登记。
-/

/- 外来人员携小型观赏犬的登记。外来人员携小型观赏犬入市超过一个月须登记。以是否超过一个月作为已核定的期限事实。 -/
def visitorDogRegistrationRequired
    (visitorEnteredWithDog smallCompanionDog longerThanOneMonth : Bool) : Bool :=
  visitorEnteredWithDog && smallCompanionDog && longerThanOneMonth

theorem visitorRegistrationUsesStrictThreshold (longerThanOneMonth : Bool) :
    visitorDogRegistrationRequired true true longerThanOneMonth = longerThanOneMonth := by
  rfl

example : visitorDogRegistrationRequired true true true = true := by decide
example : visitorDogRegistrationRequired true true false = false := by decide
example : visitorDogRegistrationRequired true false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市养犬管理条例»


/- 《徐州市养犬管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市养犬管理条例».Extra36

/- 原文
第三十六条　未按本条例规定对犬只进行狂犬病等疾病免疫的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定处理。
-/

/- 行政处分主体。未履行犬只免疫行政义务，由农业农村部门依动物防疫法处理。 -/
def dogImmunizationEnforcement36 (dog requiredImmunizationOmitted agricultureDepartment animalEpidemicLaw : Bool) : Bool := dog && requiredImmunizationOmitted && agricultureDepartment && animalEpidemicLaw
theorem dogImmunizationEnforcement36Positive : dogImmunizationEnforcement36 true true true true = true := rfl
example : dogImmunizationEnforcement36 true true true true = true := rfl
example : dogImmunizationEnforcement36 true true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市养犬管理条例».Extra36
