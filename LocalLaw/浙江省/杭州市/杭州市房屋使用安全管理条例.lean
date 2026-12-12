import Std

/- 《杭州市房屋使用安全管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市房屋使用安全管理条例»

/- 原文
第十五条　房屋使用安全责任人、房屋受让人可以向城市建设档案机构、建设单位、设计单位以及物业服务人等查询房屋结构形式、设计使用年限等基本事项，有关单位应当配合查询。城市建设档案机构应当采取措施方便公众查阅、利用已开放的城市建设档案。
用于生产经营、公益事业或者出租的自建房屋，房屋使用安全责任人应当按照规定在相应房屋显著位置如实公开其房屋安全相关信息。
-/

/- 第二款自建房屋安全信息公开。自建房屋用于生产经营、公益事业或出租之一时，责任人须按规定在该房屋显著位置如实公开安全信息 -/
def hasSelfBuiltSafetyDisclosureDuty (selfBuilt business publicWelfare rented : Bool) : Bool :=
  selfBuilt && (business || publicWelfare || rented)

theorem useTriggersSelfBuiltSafetyDisclosure (business publicWelfare rented : Bool)
    (useCase : business = true ∨ publicWelfare = true ∨ rented = true) :
    hasSelfBuiltSafetyDisclosureDuty true business publicWelfare rented = true := by
  rcases useCase with h | h | h
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]

example : hasSelfBuiltSafetyDisclosureDuty true false true false = true := by decide
example : hasSelfBuiltSafetyDisclosureDuty true false false false = false := by decide
example : hasSelfBuiltSafetyDisclosureDuty false true true true = false := by decide

/- 原文
第三十条　对危险房屋实施维修加固或者拆除后重建的，房屋所有权人应当依法办理建设审批手续。
-/

/- 危险房屋维修加固或拆除重建的审批义务。危险房屋维修加固或者拆除后重建时，所有权人依法办理建设审批 -/
def ownerMustObtainConstructionApproval (dangerous repairAndReinforce rebuildAfterDemolition : Bool) :
    Bool :=
  dangerous && (repairAndReinforce || rebuildAfterDemolition)

theorem dangerousHouseRebuildingRequiresApproval (repairAndReinforce : Bool) :
    ownerMustObtainConstructionApproval true repairAndReinforce true = true := by
  simp [ownerMustObtainConstructionApproval]

example : ownerMustObtainConstructionApproval true true false = true := by decide
example : ownerMustObtainConstructionApproval true false false = false := by decide
example : ownerMustObtainConstructionApproval false false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市房屋使用安全管理条例»
