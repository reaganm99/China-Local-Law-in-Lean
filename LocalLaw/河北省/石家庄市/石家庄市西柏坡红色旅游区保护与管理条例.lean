import Std

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市西柏坡红色旅游区保护与管理条例»

/- 原文
第二十条　平山县人民政府和西柏坡纪念馆应当分别加强一般控制区和核心区内环境卫生的监督管理，按照本市生活垃圾分类的有关规定，统一配置环境卫生设施，保持红色旅游区的卫生整洁。
西柏坡红色旅游区内的单位以及从事经营活动的个人，应当负责占用范围内的绿化美化和环境卫生。
-/

/- 第二款占用范围内的管护。旅游区内的单位和经营个人负有占用范围内的绿化美化及环境卫生责任 -/
def siteMaintenance (inside occupied unit operator : Bool) : Bool :=
  inside && occupied && (unit || operator)

theorem operatorMaintainsOccupiedArea :
    siteMaintenance true true false true = true := by decide

example : siteMaintenance true true true false = true := by decide
example : siteMaintenance true false true false = false := by decide
example : siteMaintenance true true false false = false := by decide

/- 原文
第二十三条　西柏坡红色旅游区内从事导游活动的人员，应当持有文化旅游部门依法颁发的导游证。
核心区内从事讲解服务的人员，应当经过专业培训，按照有关规定佩戴标识上岗服务，具体管理办法由平山县人民政府和西柏坡纪念馆共同制定。
-/

/- 核心区讲解服务和旅游区导游活动。导游活动须持法定证件，核心区讲解服务另须经专业培训并按规定佩戴标识 -/
def tourStaffCompliant
    (guidingInArea interpretingInCore licensed professionallyTrained marked : Bool) : Bool :=
  (!guidingInArea || licensed) &&
    (!interpretingInCore || (professionallyTrained && marked))

theorem guideAndInterpreterNeedBadge (marked : Bool) :
    tourStaffCompliant true true true true marked = marked := by cases marked <;> decide

example : tourStaffCompliant true false true false false = true := by decide
example : tourStaffCompliant false true false false true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市西柏坡红色旅游区保护与管理条例»


/- 《石家庄市西柏坡红色旅游区保护与管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市西柏坡红色旅游区保护与管理条例».Extra18

/- 原文
第十八条　根据西柏坡红色旅游区核心区停车泊位数量，对进入核心区的机动车辆采取限量通行措施。
-/

/- 西柏坡核心区的机动车通行限量。依核心区停车泊位数量对进入核心区的机动车限量通行 -/
def xibaipoVehicleQuota (motorVehicle enteringXibaipoCore designatedCapacityBasedQuota : Bool) : Bool :=
  motorVehicle && enteringXibaipoCore && designatedCapacityBasedQuota

theorem xibaipoVehicleQuotaBoundary :
    xibaipoVehicleQuota true true true = true ∧ xibaipoVehicleQuota true true false = false := by decide

example : xibaipoVehicleQuota true true true = true := by decide
example : xibaipoVehicleQuota true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市西柏坡红色旅游区保护与管理条例».Extra18
