import Std

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州爱国卫生工作若干规定»

/- 原文
第五条　州、县（市）卫生健康部门应当组织开展吸烟危害和控制吸烟宣传教育。
禁止向未成年人销售烟草制品。经营者应当在经营场所显著位置设置不向未成年人销售烟草制品的标志。
-/

/- 烟草制品销售场所。禁止向未成年人销售烟草制品，经营者应在经营场所显著位置设置不向未成年人销售烟草制品的标志。 -/
def tobaccoRulesSatisfied (soldTobaccoToMinor prominentNoMinorSalesSign : Bool) : Bool :=
  !soldTobaccoToMinor && prominentNoMinorSalesSign

theorem saleToMinorFailsTobaccoRules (prominentSign : Bool) :
    tobaccoRulesSatisfied true prominentSign = false := by
  rfl

example : tobaccoRulesSatisfied false true = true := by decide
example : tobaccoRulesSatisfied false false = false := by decide

/- 原文
第十一条　任何单位和个人有权通过政务服务热线、信箱、电子邮箱等途径对违反本规定的行为进行投诉、举报。有关部门对投诉、举报事项应当及时处理和反馈，并对投诉人、举报人的信息予以保密。
-/

/- 有关部门收到违反本规定行为的投诉或举报。有关部门应当及时处理和反馈，并对投诉人、举报人的信息予以保密。 -/
def complaintHandlingSatisfied (timelyHandling timelyFeedback identityInfoKeptConfidential : Bool) :
    Bool :=
  timelyHandling && timelyFeedback && identityInfoKeptConfidential

theorem timelyResponseStillRequiresConfidentiality (infoKeptConfidential : Bool) :
    complaintHandlingSatisfied true true infoKeptConfidential = infoKeptConfidential := by
  rfl

example : complaintHandlingSatisfied true true true = true := by decide
example : complaintHandlingSatisfied true false true = false := by decide
example : complaintHandlingSatisfied true true false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州爱国卫生工作若干规定»
