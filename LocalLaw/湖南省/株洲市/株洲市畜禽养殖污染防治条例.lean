import Std

/- 《株洲市畜禽养殖污染防治条例》
株洲市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市畜禽养殖污染防治条例»

/- 原文
第二十条　市、县（市、区）农业农村、生态环境等主管部门应当指导畜禽养殖场、养殖小区、养殖户采用下列方式降低畜禽养殖废弃物总量和污染程度，对畜禽养殖废弃物进行综合利用和无害化处理：
（一）通过科学选址，采取场所密闭、生物吸附、过滤、喷洒除臭剂等措施，降低畜禽养殖噪声、恶臭气体对周边居民生活的影响；
（二）用微生物制剂喂养畜禽，降低畜禽养殖废弃物有害程度；
（三）制作有机肥、农家肥、动物蛋白饲料，对畜禽养殖废弃物进行肥料化、基质化、垫料化、饲料化利用以及其他资源化利用；
（四）制取沼气、生物天然气，对畜禽养殖废弃物进行能源化利用；
（五）采取生物降解工艺，将畜禽养殖废弃物分解挥发；
（六）采取工业化处理工艺处理畜禽养殖废水，结合种植高吸附性的植物，实行生态净化法，达标排放；
（七）符合畜禽养殖污染防治技术规范要求的其他方式。
-/

/- 主管部门指导及其他方式的规范条件。市、县（市、区）层级主管部门指导养殖场、养殖小区和养殖户。第七项的其他方式须符合畜禽养殖污染防治技术规范。 -/
inductive GuidanceLevel where
  | city | countyLevel | township

inductive GuidanceRecipient where
  | farm | community | household | unrelated

def article20GuidanceDuty (level : GuidanceLevel) (recipient : GuidanceRecipient) : Bool :=
  match level, recipient with
  | .township, _ => false
  | _, .unrelated => false
  | _, _ => true

def article20OtherMethodWithinGuidance (level : GuidanceLevel)
    (recipient : GuidanceRecipient) (meetsStandards : Bool) : Bool :=
  article20GuidanceDuty level recipient && meetsStandards

theorem countyGuidanceRequiresTechnicalCompliance (complies : Bool) :
    article20OtherMethodWithinGuidance .countyLevel .household complies = complies := by
  cases complies <;> decide

example : article20OtherMethodWithinGuidance .city .community true = true := by decide
example : article20OtherMethodWithinGuidance .countyLevel .farm false = false := by decide
example : article20OtherMethodWithinGuidance .township .household true = false := by decide

/- 原文
第二十八条　其他种类的畜禽养殖规模，按照湖南省人民政府的规定折算为猪的养殖量确定。
-/

/- 其他种类畜禽养殖规模的认定。规模应取按湖南省人民政府规定折算的猪养殖量。 -/
inductive ConversionBasis where
  | hunanProvincialGovernment | other

def article28PigEquivalent (basis : ConversionBasis) (pigEquivalent : Nat) : Option Nat :=
  match basis with
  | .hunanProvincialGovernment => some pigEquivalent
  | .other => none

theorem otherConversionCannotDetermineScale (amount : Nat) :
    article28PigEquivalent .other amount = none := rfl

example : article28PigEquivalent .hunanProvincialGovernment 48 = some 48 := by decide
example : article28PigEquivalent .other 48 = none := by decide

end LocalLaw.«湖南省».«株洲市».«株洲市畜禽养殖污染防治条例»
