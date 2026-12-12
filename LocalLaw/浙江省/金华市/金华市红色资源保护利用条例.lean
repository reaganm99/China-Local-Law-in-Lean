import Std

/- 《金华市红色资源保护利用条例》
金华市人民代表大会常务委员会 · 索引公布日 2023-06-25，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
-/

namespace LocalLaw.«浙江省».«金华市».«金华市红色资源保护利用条例»

/- 原文
第三条　本条例所称红色资源，是指中国共产党领导全国各族人民，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代实践中所形成的具有历史文化价值和教育纪念意义的下列资源：
（一）重要的旧址、遗址、纪念设施和场所等不可移动资源；
（二）重要的档案、著作、手稿、报刊、声像资料以及其他实物等可移动资源；
（三）具有代表性的其他资源。
-/

/- 红色资源的法定定义。实践来源、历史文化价值、教育纪念意义和所列资源类别须一并满足 -/
inductive ResourceCategory where
  | importantImmovable | importantMovable | representativeOther | outsideList

def listedResource : ResourceCategory → Bool
  | .outsideList => false
  | _ => true

def redResource (fromCoveredPractice historicalValue memorialMeaning : Bool)
    (category : ResourceCategory) : Bool :=
  fromCoveredPractice && historicalValue && memorialMeaning && listedResource category

theorem noRedResourceWithoutMemorialMeaning
    (fromCoveredPractice historicalValue : Bool) (category : ResourceCategory) :
    redResource fromCoveredPractice historicalValue false category = false := by
  simp [redResource]

example : redResource true true true .representativeOther = true := by decide
example : redResource true true false .importantMovable = false := by decide
example : redResource true true true .outsideList = false := by decide

/- 原文
第十一条　红色资源实行保护责任人制度。
红色资源的所有权人为保护责任人，所有权人、使用权人、实际管理人另有约定的，从其约定。红色资源权属不明的，由县（市、区）人民政府指定其所在地乡（镇）人民政府、街道办事处或者确定相关自然人、法人和非法人组织为保护责任人。市、县（市、区）人民政府可以依法通过购买、租赁或者接受捐赠等方式对红色资源进行保护利用。
保护责任人应当对红色资源提供妥善的保存环境，进行日常保养和维护，采取防火、防盗、防自然损坏等措施，及时消除安全隐患。
-/

/- 保护责任人确定。权属明确时原则上由所有权人负责，有另行约定的依约定。权属不明时由县级人民政府指定或确定 -/
inductive ResponsibilityBasis where
  | owner | agreement | countyDesignation
  deriving DecidableEq

def responsibilityBasis (ownershipKnown separateAgreement : Bool) : ResponsibilityBasis :=
  if ownershipKnown then
    if separateAgreement then .agreement else .owner
  else .countyDesignation

theorem agreementControlsWhenOwnershipKnown (ownershipKnown separateAgreement : Bool)
    (known : ownershipKnown = true) (agreed : separateAgreement = true) :
    responsibilityBasis ownershipKnown separateAgreement = .agreement := by
  simp [responsibilityBasis, known, agreed]

example : responsibilityBasis true true = .agreement := by decide
example : responsibilityBasis true false = .owner := by decide
example : responsibilityBasis false false = .countyDesignation := by decide

end LocalLaw.«浙江省».«金华市».«金华市红色资源保护利用条例»
