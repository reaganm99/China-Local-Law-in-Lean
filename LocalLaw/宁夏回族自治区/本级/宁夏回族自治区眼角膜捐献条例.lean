import Std

/- 《宁夏回族自治区眼角膜捐献条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-07-28，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区眼角膜捐献条例»

/- 原文
第四条　县级以上人民政府应当建立健全眼角膜捐献工作机制，保障眼角膜捐献工作有关经费。
-/

/- 县级以上人民政府的行政保障。同时建立健全工作机制并保障有关经费。 -/
def administrativeSupport (mechanism funding : Bool) : Bool :=
  mechanism && funding

theorem missingFundingFailsArticle4 (mechanism : Bool) :
    administrativeSupport mechanism false = false := by
  cases mechanism <;> decide

example : administrativeSupport true true = true := by decide
example : administrativeSupport true false = false := by decide

/- 原文
第六条　红十字会应当向社会公布眼角膜捐献登记机构的地址、联系方式、工作时间和工作流程。
-/

/- 红十字会的登记服务信息公开。面向社会公布登记机构地址、联系方式、工作时间和工作流程。 -/
def registrationDisclosure (publicNotice address contact hours workflow : Bool) : Bool :=
  publicNotice && address && contact && hours && workflow

theorem missingWorkflowFailsArticle6
    (publicNotice address contact hours : Bool) :
    registrationDisclosure publicNotice address contact hours false = false := by
  simp [registrationDisclosure]

example : registrationDisclosure true true true true true = true := by decide
example : registrationDisclosure true true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区眼角膜捐献条例»
