import Std

/- 《辽宁省客运出租汽车管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2016-11-11
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省客运出租汽车管理条例»

/- 原文
第三十六条　从事汽车租赁服务的经营者，应当遵守下列规定:
（一）在经营场所显著位置明示服务项目、收费标准、车辆保险、租车流程及监督电话；
（二）按照约定的价格收取租赁费用；
（三）保证租赁车辆技术性能良好，符合安全行驶条件；
（四）建立并完善救援服务体系，对租赁期间发生故障或者事故的车辆，及时按照约定提供救援服务；
（五）建立租赁经营管理档案和车辆管理档案，并按照规定报送管理数据信息；
（六）建立健全经营服务、安全保卫、消防等管理制度；
（七）履行法律、法规规定的其他义务。
-/

/- 第一、二项。汽车租赁经营者须在经营场所显著位置明示五类信息，并按约定价格收取租赁费用 -/
def rentalDisclosureAndPrice
    (prominent services fees insurance process hotline agreedPrice : Bool) : Bool :=
  prominent && services && fees && insurance && process && hotline && agreedPrice

theorem rentalDisclosureAndPriceNecessary
    (prominent services fees insurance process hotline agreedPrice : Bool)
    (h : rentalDisclosureAndPrice prominent services fees insurance process hotline agreedPrice = true) :
    prominent = true ∧ services = true ∧ fees = true ∧ insurance = true ∧
      process = true ∧ hotline = true ∧ agreedPrice = true := by
  simpa [rentalDisclosureAndPrice, Bool.and_eq_true, and_assoc] using h

example : rentalDisclosureAndPrice true true true true true true true = true := rfl
example : rentalDisclosureAndPrice true true true true true false true = false := rfl

/- 原文
第五十二条　违反本条例规定，在非出租汽车上设置出租汽车顶灯、待租、计程计价设备等营运设施、标志的，由道路运输管理机构没收营运设施、标志，并处三千元罚款。
-/

/- 第五十二条的处罚。非出租汽车设置所列营运设施或标志时，由道路运输管理机构没收并处三千元罚款 -/
def nonTaxiInstallationSanctions (isTaxi hasOperatingFacilityOrMark : Bool) :
    Option (Bool × Nat) :=
  if !isTaxi && hasOperatingFacilityOrMark then some (true, 3000) else none

theorem coveredInstallationTriggersBothSanctions (isTaxi hasOperatingFacilityOrMark : Bool)
    (hVehicle : isTaxi = false) (hFacility : hasOperatingFacilityOrMark = true) :
    nonTaxiInstallationSanctions isTaxi hasOperatingFacilityOrMark = some (true, 3000) := by
  simp [nonTaxiInstallationSanctions, hVehicle, hFacility]

example : nonTaxiInstallationSanctions false true = some (true, 3000) := rfl
example : nonTaxiInstallationSanctions true true = none := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省客运出租汽车管理条例»
