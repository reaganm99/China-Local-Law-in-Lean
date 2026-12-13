import Std

/- 《秦皇岛市停车场管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市停车场管理条例»

/- 原文
第二十六条　停车场经营者应当遵守下列规定：
（一）在停车场入口显著位置设置停车场管理工作主管部门监制的停车场标志牌、公示牌，公示牌上应当标明经营管理人名称或者姓名、营业时间、泊位数量、收费依据以及标准、监督电话等；
（二）制定车辆停放、安全防范、消防、文明服务等管理制度，保持场内环境卫生整洁；
（三）根据公共停车场设置的技术规范和标准，配置照明、监控等完备的停车设施设备；
（四）工作人员佩戴停车场管理工作主管部门监制的统一服务标志，负责车辆进出登记，指挥车辆有序进出和停放；
（五）按照价格主管部门核定的标准收取停车费，并对按照国家规定免收停车费的车辆和残疾人代步车提供免费停车服务；
（六）出具税务部门监制的发票；
（七）在停车场发生交通事故和治安、刑事案件等情形时，提供现场影像等资料并协助调查。违反法定或者约定义务的，依法承担相应的法律责任；
（八）禁止停放载运爆炸物品、易燃易爆化学物品以及剧毒、放射性等危险物品的车辆；
（九）国家、省和本市有关停车场管理服务的其他规定。
-/

/- 第五项免费停车服务。按照国家规定免收停车费的车辆或者残疾人代步车应获得免费停车服务 -/
def freeParkingRequired (nationalExemption disabilityTransport : Bool) : Bool :=
  nationalExemption || disabilityTransport

theorem freeParkingForEitherProtectedClass (nationalExemption disabilityTransport : Bool) :
    freeParkingRequired nationalExemption disabilityTransport = true ↔
      nationalExemption = true ∨ disabilityTransport = true := by
  cases nationalExemption <;> cases disabilityTransport <;> decide

example : freeParkingRequired true false = true := by decide
example : freeParkingRequired false true = true := by decide
example : freeParkingRequired false false = false := by decide

/- 原文
第三十四条　单位和个人违反本条例第十四条第二款的规定，擅自在道路上设置或者调整停车泊位的，由公安机关责令限期改正，并处以二百元罚款。
-/

/- 擅自设置或者调整道路停车泊位。在道路上擅自设置或者调整停车泊位的单位和个人，由公安机关责令限期改正并处罚款二百元 -/
inductive RoadBayAction
  | install | adjust
  deriving DecidableEq

def roadBayMeasures (onRoad authorized : Bool) (_action : RoadBayAction) :
    Option (Bool × Nat) :=
  if onRoad && !authorized then some (true, 200) else none

theorem unauthorizedRoadChangesRequireBothMeasures
    (action : RoadBayAction) (onRoad authorized : Bool) :
    roadBayMeasures onRoad authorized action = some (true, 200) ↔
      onRoad = true ∧ authorized = false := by
  cases action <;> cases onRoad <;> cases authorized <;> decide

example : roadBayMeasures true false .adjust = some (true, 200) := by decide
example : roadBayMeasures true true .install = none := by decide
example : roadBayMeasures false false .install = none := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市停车场管理条例»


/- 《秦皇岛市停车场管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市停车场管理条例».Extra44

/- 原文
第四十四条　公共交通、道路客货运输车辆专用停车场的管理和危险物品运输车辆的停放管理，适用国家、省和本市其他有关规定。
-/

/- 全文。专用公交及客货运输停车场和危险物品运输车辆停车管理适用国家、省和本市其他规定。 -/
def otherParkingRules44 (publicTransitDedicated roadPassengerFreightDedicated dangerousGoodsVehicle : Bool) : Bool := publicTransitDedicated || roadPassengerFreightDedicated || dangerousGoodsVehicle
theorem otherParkingRules44Positive : otherParkingRules44 false false true = true := rfl
example : otherParkingRules44 false false true = true := rfl
example : otherParkingRules44 false false false = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市停车场管理条例».Extra44
