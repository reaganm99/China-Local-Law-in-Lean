import Std

/- 《海西蒙古族藏族自治州城镇管理条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2017-10-11，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州城镇管理条例»

/- 原文
第二十三条　城镇公共设施在验收合格后应当按合同约定的时间或者规定的时间办理移交接管手续。未完成移交的，由建设单位负责养护管理；已完成移交的，由城镇管理主管部门直接负责管理或者通过招标等方式确定的管理单位负责管理。
-/

/- 公共设施移交及养护管理。验收合格后按合同约定或规定时间办理移交接管。未移交由建设单位养护管理，已移交由主管部门或依法确定的管理单位管理。 -/
inductive Article23Manager where
  | builder
  | authority
  | selectedOperator
  deriving DecidableEq

def facilityHandoverDue (accepted deadlineReached : Bool) : Bool :=
  accepted && deadlineReached

def facilityManagerAllowed (handedOver : Bool) (manager : Article23Manager) : Bool :=
  if handedOver then
    decide (manager = .authority ∨ manager = .selectedOperator)
  else
    decide (manager = .builder)

theorem builderMaintainsBeforeHandover (manager : Article23Manager) :
    facilityManagerAllowed false manager = true ↔ manager = .builder := by
  cases manager <;> decide

example : facilityManagerAllowed true .selectedOperator = true := by decide
example : facilityManagerAllowed true .builder = false := by decide

/- 原文
第三十四条　市、县人民政府、行委应当建立养犬检疫、免疫和登记制度。
饲养犬只不得影响公共环境卫生和他人生活；携带犬只外出应当束犬绳。
禁止携带犬只进入学校、医院、博物馆、图书馆、体育馆、商场以及县级以上人民政府确定的其他公共场所，但盲人携带导盲犬或者肢体重残人携带辅助犬的除外。公共场所的管理者或者经营者应当明确提示并劝阻携犬进入。
-/

/- 第三款携犬进入公共场所禁令及例外。所列及依法确定的公共场所一般禁止携犬进入，盲人携带导盲犬和肢体重残人携带辅助犬除外。 -/
def dogEntryProhibited
    (coveredPlace blind handlerHasGuideDog severePhysicalDisability handlerHasAssistanceDog : Bool) : Bool :=
  coveredPlace && !((blind && handlerHasGuideDog) ||
    (severePhysicalDisability && handlerHasAssistanceDog))

theorem guideDogException (coveredPlace severePhysicalDisability handlerHasAssistanceDog : Bool) :
    dogEntryProhibited coveredPlace true true severePhysicalDisability handlerHasAssistanceDog = false := by
  cases coveredPlace <;> rfl

example : dogEntryProhibited true false false true true = false := by decide
example : dogEntryProhibited true false true false false = true := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州城镇管理条例»


/- 《海西蒙古族藏族自治州城镇管理条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2017-10-11，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州城镇管理条例».Extra30

/- 原文
第三十条　危险化学品的运输，应当按照规定的时间和路线运行，运输途中不得随意停车。装载剧毒、易燃易爆物品的车辆，禁止在居民区、集市等人口稠密处以及学校、机关、水源保护地、风景名胜区等地停放。
-/

/- 行政通行及停放条件。危险化学品运输遵守规定时间路线，不得随意停车；法定危险货物车辆不得在列举地点停放。 -/
def hazardTransportCompliance30 (hazardousChemicalTransport requiredTime requiredRoute arbitraryStop : Bool) : Bool := hazardousChemicalTransport && requiredTime && requiredRoute && !arbitraryStop
theorem hazardTransportCompliance30Positive : hazardTransportCompliance30 true true true false = true := rfl
example : hazardTransportCompliance30 true true true false = true := rfl
example : hazardTransportCompliance30 true true true true = false := rfl
def parkingProhibited30 (loadsHighlyToxicOrCombustible denselyPopulatedOrListedPlace : Bool) : Bool :=
  loadsHighlyToxicOrCombustible && denselyPopulatedOrListedPlace
example : parkingProhibited30 true true = true := rfl
example : parkingProhibited30 false true = false := rfl

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州城镇管理条例».Extra30
