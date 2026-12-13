import Std

/- 《大同市电动车管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
-/

namespace LocalLaw.«山西省».«大同市».«大同市电动车管理条例»

/- 原文
第八条　电动车销售者、维修者应当提供电动车废旧电池更换、回收服务，建立台账，并将收集的废旧电池交由生产者回收利用或者交由具有危险废物经营资质的单位统一处理。
-/

/- 销售者和维修者的废旧电池回收。更换服务、回收服务及台账均为必备，收集的电池可交由生产者回收利用或资质单位统一处理 -/
def batteryCompliance (replacement collection ledger toProducer toQualified : Bool) : Bool :=
  replacement && collection && ledger && (toProducer || toQualified)

theorem batteryDuties (toProducer toQualified : Bool) :
    batteryCompliance true true true toProducer toQualified = (toProducer || toQualified) :=
  rfl

example : batteryCompliance true true true false true = true := by decide
example : batteryCompliance true true false true false = false := by decide
example : batteryCompliance true true true false false = false := by decide

/- 原文
第九条　电动车经公安机关交通管理部门登记后，方可上道路行驶。
电动车所有人应当持下列材料到公安机关交通管理部门申请办理登记：
（一）所有人的身份证明；
（二）购车发票等车辆来历证明；
（三）整车出厂合格证明；
（四）法律法规规定应当提交的其他证明、凭证。
-/

/- 登记申请材料。身份证明、车辆来历证明及整车出厂合格证明均须具备，另外需提交适用规定要求的全部证明凭证 -/
def registrationMaterials (identity origin factory otherRequired otherComplete : Bool) : Bool :=
  identity && origin && factory && (!otherRequired || otherComplete)

theorem missingRequiredEvidence (identity origin factory : Bool) :
    registrationMaterials identity origin factory true false = false := by
  cases identity <;> cases origin <;> cases factory <;> decide

example : registrationMaterials true true true false false = true := by decide
example : registrationMaterials true true true true true = true := by decide
example : registrationMaterials true false true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市电动车管理条例»


/- 《大同市电动车管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
-/

namespace LocalLaw.«山西省».«大同市».«大同市电动车管理条例».Extra24

/- 原文
第二十四条　电动三轮低速载货车、小型低速电动汽车的报废期限为从登记之日起满八年或者行驶满二十万公里。
-/

/- 低速电动车报废期限。两类条列低速车辆自登记满八年或行驶满二十万公里时报废 -/
def lowSpeedVehicleRetirementDue (coveredVehicle : Bool) (years kilometers : Nat) : Bool :=
  coveredVehicle && decide (8 ≤ years ∨ 200000 ≤ kilometers)

theorem lowSpeedVehicleRetirementBoundaries :
    lowSpeedVehicleRetirementDue true 8 199999 = true ∧
    lowSpeedVehicleRetirementDue true 7 200000 = true ∧
    lowSpeedVehicleRetirementDue true 7 199999 = false := by decide

example : lowSpeedVehicleRetirementDue true 9 0 = true := by decide
example : lowSpeedVehicleRetirementDue false 9 200000 = false := by decide

end LocalLaw.«山西省».«大同市».«大同市电动车管理条例».Extra24
