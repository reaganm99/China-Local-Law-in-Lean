import Std

/- 《呼和浩特市住宅小区物业管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市住宅小区物业管理条例»

/- 原文
第三十一条　鼓励物业服务人建设智慧物业管理服务平台，采用新技术、新方法，在电梯、消防、给排水等重要设施布设传感器，促进智能化建设与物业管理深度融合，推动物业服务向智能、绿色方向发展，提升物业智慧管理服务水平。
-/

/- 重要设施传感器布设示例。识别条文明示的电梯、消防、给排水设施，并描述物业服务人建设平台时采用新技术或新方法布设传感器的情形。 -/
inductive SensorFacility where
  | elevator | fireProtection | waterSupplyAndDrainage | other
  deriving DecidableEq

def namedSensorPlan (facility : SensorFacility) (serviceProvider platform newTechnology
    newMethod sensors : Bool) : Bool :=
  serviceProvider && platform && (newTechnology || newMethod) && sensors &&
    (decide (facility = .elevator) || decide (facility = .fireProtection) ||
      decide (facility = .waterSupplyAndDrainage))

theorem sensorPlanRequiresPlatform (facility : SensorFacility) (provider technology method sensors : Bool) :
    namedSensorPlan facility provider false technology method sensors = false := by
  cases provider <;> rfl

example : namedSensorPlan .waterSupplyAndDrainage true true false true true = true := by decide
example : namedSensorPlan .elevator true true false false true = false := by decide

/- 原文
第三十二条　鼓励物业服务人探索“物业服务＋生活服务”模式，通过线上线下服务融合发展，向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求。
-/

/- 物业服务延伸的列举领域及服务渠道。所建模的延伸模式同时具有线上和线下服务，并延伸到条文明示领域之一。 -/
inductive ExtensionField where
  | elderCare | childcare | housekeeping | culture | health | brokerage | parcels | other

def namedExtensionField : ExtensionField → Bool
  | .other => false
  | _ => true

def hasIntegratedNamedExtension (field : ExtensionField) (online offline : Bool) : Bool :=
  online && offline && namedExtensionField field

theorem integratedExtensionNeedsOffline (field : ExtensionField) (online : Bool) :
    hasIntegratedNamedExtension field online false = false := by
  cases online <;> rfl

example : hasIntegratedNamedExtension .parcels true true = true := by decide
example : hasIntegratedNamedExtension .childcare true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市住宅小区物业管理条例»
