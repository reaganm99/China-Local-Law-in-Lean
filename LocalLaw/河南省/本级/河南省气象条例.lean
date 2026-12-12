import Std

/- 《河南省气象条例》
河南省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-05-28
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
-/

namespace LocalLaw.«河南省».«本级».«河南省气象条例»

/- 原文
第七条　发展地方气象事业所需基本建设投资、事业经费、专项经费等，应当列入同级人民政府财政预算，并按照国家有关规定逐年增加投入。
-/

/- 地方气象事业经费。发展地方气象事业所需投资和经费列入同级财政预算，并按国家规定逐年增加投入。 -/
def article7FundingRequirements (inSameLevelBudget increasesAsPrescribed : Bool) : Bool :=
  inSameLevelBudget && increasesAsPrescribed

theorem fundingRequirementsOfIncrease (increasesAsPrescribed : Bool) :
    article7FundingRequirements true increasesAsPrescribed = increasesAsPrescribed := by
  rfl

example : article7FundingRequirements true true = true := by decide
example : article7FundingRequirements true false = false := by decide

/- 原文
第十六条　广播、电视、报纸、电信、计算机网络等媒体向社会传播气象信息，必须使用当地气象主管机构所属的气象台站直接提供的适时气象信息，注明发布台站的名称和时间，并不得改变气象信息内容。通过传播气象信息获得的收益，应当按照国家规定提取一部分支持气象事业发展。
-/

/- 媒体传播气象信息所得收益。媒体通过传播气象信息获得收益，应当按国家规定提取一部分支持气象事业发展。 -/
def article16AllocationRequired (isMedia earnedFromWeatherInformation : Bool) : Bool :=
  isMedia && earnedFromWeatherInformation

theorem allocationRequiredForMediaRevenue (earnedFromWeatherInformation : Bool) :
    article16AllocationRequired true earnedFromWeatherInformation = earnedFromWeatherInformation := by
  rfl

example : article16AllocationRequired true true = true := by decide
example : article16AllocationRequired true false = false := by decide

end LocalLaw.«河南省».«本级».«河南省气象条例»
