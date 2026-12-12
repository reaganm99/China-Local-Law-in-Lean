import Std

/- 《广西壮族自治区林木种苗条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区林木种苗条例»

/- 原文
第十条　单位和个人因林业主管部门建立林木种质资源库、种质资源保护区、种质资源保护地等而减少经济收入的，批准建立的林业主管部门应当按照国家和自治区有关规定给予经济补偿。
-/

/- 设立保护场所导致收入减少的经济补偿。单位或个人因林业主管部门建立条文所述场所而减少经济收入时，由批准建立的林业主管部门依法给予经济补偿。 -/
def compensationRequired (qualifyingSiteEstablished incomeReduced causedByEstablishment : Bool) : Bool :=
  qualifyingSiteEstablished && incomeReduced && causedByEstablishment

theorem noCompensationWithoutCausation (site reduction : Bool) :
    compensationRequired site reduction false = false := by
  simp [compensationRequired]

example : compensationRequired true true true = true := by decide
example : compensationRequired true true false = false := by decide

/- 原文
第二十四条　通过网络销售林木种苗的，经营者应当在其首页显著位置持续公示营业执照、生产经营许可证或者备案文件，向购买者提供林木种苗的标签、使用说明、检疫证书等信息。公示的信息发生变更的，应当及时更新。
-/

/- 网络销售经营者的信息公示和提供义务。首页显著位置应持续公示营业执照及生产经营许可证或备案文件，并向购买者提供种苗相关信息。公示信息变更应及时更新。 -/
def onlineDisclosureComplete
    (prominentContinuousHomepage businessLicense permit filing buyerInformation changed updated : Bool) : Bool :=
  prominentContinuousHomepage && businessLicense && (permit || filing) &&
    buyerInformation && (!changed || updated)

theorem filingSatisfiesPermitDisclosure (permit : Bool) :
    onlineDisclosureComplete true true permit true true false false = true := by
  simp [onlineDisclosureComplete]

example : onlineDisclosureComplete true true false true true true true = true := by decide
example : onlineDisclosureComplete true true true false true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区林木种苗条例»
