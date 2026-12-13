import Std

/- 《太原市崛山围山景区建设和管理办法》
太原市人民代表大会常务委员会 · 施行日 2008-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
-/

namespace LocalLaw.«山西省».«太原市».«太原市崛山围山景区建设和管理办法»

/- 原文
第三条　崛山围山景区（以下简称景区），是指本市西北部多福寺、净因寺、窦大夫祠、汾河二库（柳林河）、悬泉寺等已开放的景观区域和二龙山、烈石寒泉、来龙湾等区域。景区的具体范围，由市人民政府划定。
多福寺、净因寺、窦大夫祠等全国重点文物保护单位的保护范围为景区的核心景观区域。
-/

/- 已划定景区内的核心景观区域。市人民政府划定景区具体范围，条例所指全国重点文物保护单位的保护范围为核心景观区域。 -/
def coreLandscapeFor (withinScenicArea protectedSite withinProtectionBoundary : Bool) : Bool :=
  withinScenicArea && protectedSite && withinProtectionBoundary

theorem withinScenicAreaOutsideProtectionBoundary (protectedSite : Bool) :
    coreLandscapeFor true protectedSite false = false := by
  cases protectedSite <;> decide

example : coreLandscapeFor true true true = true := by decide
example : coreLandscapeFor true false true = false := by decide

/- 原文
第二十五条　在景区内举办集会、庙会、文化、体育等大型活动，应当依法报公安机关批准。
-/

/- 景区内的大型活动。在景区内举办集会、庙会、文化、体育等大型活动，应当依法报公安机关批准。 -/
def eventApprovalRequired (inScenicArea large coveredType : Bool) : Bool :=
  inScenicArea && large && coveredType

theorem coveredEventRequiresBothLocationAndScale (inScenicArea large : Bool) :
    eventApprovalRequired inScenicArea large true = true ↔
      inScenicArea = true ∧ large = true := by
  cases inScenicArea <;> cases large <;> decide

example : eventApprovalRequired true true true = true := by decide
example : eventApprovalRequired true false true = false := by decide
example : eventApprovalRequired false true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市崛山围山景区建设和管理办法»
