import Std

/- 《普洱市物业管理条例》
普洱市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市物业管理条例»

/- 原文
第十九条　物业管理区域内的以下设施设备及场所属于业主共有：
（一）物业服务用房、门卫房、监控室、共用设施设备使用的房屋；
（二）共用的架空层、共用走廊、楼梯间、电梯间；
（三）道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的道路、绿地除外；
（四）占用业主共有的道路或者其他场地用于停放汽车的车位；
（五）法律、法规规定的其他共有部分。
-/

/- 物业管理区域内列举设施与场所的共有认定。区分列举房屋与共用部分、道路绿地的例外以及占用共有场地的车位。 -/
inductive PropertyFacility where
  | serviceRoom | gatehouse | monitoringRoom | sharedEquipmentRoom
  | sharedRaisedFloor | sharedCorridor | sharedStairwell | sharedElevatorRoom
  | road (municipalPublic expresslyPrivate : Bool)
  | greenSpace (municipalPublic expresslyPrivate : Bool)
  | parkingSpace (occupiesOwnerCommonGround : Bool)
  | other (designatedCommonByLaw : Bool)

def jointlyOwnedInManagementArea : PropertyFacility → Bool
  | .road municipalPublic expresslyPrivate
  | .greenSpace municipalPublic expresslyPrivate =>
      !(municipalPublic || expresslyPrivate)
  | .parkingSpace occupiesOwnerCommonGround => occupiesOwnerCommonGround
  | .other designatedCommonByLaw => designatedCommonByLaw
  | _ => true

theorem expresslyPrivateRoadExcluded (municipalPublic : Bool) :
    jointlyOwnedInManagementArea (.road municipalPublic true) = false := by
  cases municipalPublic <;> rfl

example : jointlyOwnedInManagementArea (.parkingSpace true) = true := rfl
example : jointlyOwnedInManagementArea (.greenSpace true false) = false := rfl

/- 原文
第二十条　业主依法享有的物业共用部位、共用设施设备的所有权或者使用权，建设单位不得擅自处分。
-/

/- 建设单位对业主依法享有的物业共有权益的处分。处分涉及物业共用部分或设施设备，业主依法享有任一项所列权利，且建设单位处分未经授权时，触发限制。 -/
def barsDeveloperDisposal
    (commonProperty lawfulOwnership lawfulUse authorized : Bool) : Bool :=
  commonProperty && (lawfulOwnership || lawfulUse) && !authorized

theorem lawfulUseRightSuffices (lawfulOwnership : Bool) :
    barsDeveloperDisposal true lawfulOwnership true false = true := by
  cases lawfulOwnership <;> rfl

example : barsDeveloperDisposal true true false false = true := rfl
example : barsDeveloperDisposal true true true true = false := rfl

end LocalLaw.«云南省».«普洱市».«普洱市物业管理条例»
