import Std

/- 《河北省城乡生活垃圾分类管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
-/

namespace LocalLaw.«河北省».«本级».«河北省城乡生活垃圾分类管理条例»

/- 原文
第二十条　电子商务、快递、外卖等行业应当提高包装绿色化、减量化水平，优先使用电子运单和可重复使用、易回收利用的环保包装材料，并积极回收利用包装物。电子商务企业应当使用包装规格、强度符合快递封装用品要求的包装材料，减少快递企业的二次包装。
-/

/- 电子商务企业的包装材料。包装规格与强度均须符合快递封装用品要求 -/
def packagingFits (sizeFits strengthFits : Bool) : Bool :=
  sizeFits && strengthFits

theorem packagingFitsIff (sizeFits strengthFits : Bool) :
    packagingFits sizeFits strengthFits = true ↔
      sizeFits = true ∧ strengthFits = true := by
  cases sizeFits <;> cases strengthFits <;> decide

example : packagingFits true true = true := rfl
example : packagingFits true false = false := rfl

/- 原文
第三十二条　生活垃圾收集、运输单位应当对厨余垃圾实行定时收集、运输，对其他垃圾根据实际需求实行定期收集、运输，对可回收物、有害垃圾实行定期或者预约收集、运输。
建立非居民厨余垃圾排放登记台账和联单制度，实行收集、运输、处理联单管理，逐步实现电子联单信息化管理。
-/

/- 生活垃圾收集和运输的安排。厨余垃圾定时办理，其他垃圾按实际需求定期办理，可回收物和有害垃圾可以定期或预约办理 -/
inductive WasteKind where
  | food | other | recyclable | hazardous

inductive CollectionPlan where
  | scheduled | regular (basedOnDemand : Bool) | byAppointment

def collectionPlanAllowed : WasteKind → CollectionPlan → Bool
  | .food, .scheduled => true
  | .other, .regular basedOnDemand => basedOnDemand
  | .recyclable, .regular _ | .hazardous, .regular _ => true
  | .recyclable, .byAppointment | .hazardous, .byAppointment => true
  | _, _ => false

theorem appointmentAllowedIff (kind : WasteKind) :
    collectionPlanAllowed kind .byAppointment = true ↔
      kind = .recyclable ∨ kind = .hazardous := by
  cases kind <;> simp [collectionPlanAllowed]

example : collectionPlanAllowed .hazardous .byAppointment = true := rfl
example : collectionPlanAllowed .food .byAppointment = false := rfl
example : collectionPlanAllowed .other (.regular false) = false := rfl

end LocalLaw.«河北省».«本级».«河北省城乡生活垃圾分类管理条例»
