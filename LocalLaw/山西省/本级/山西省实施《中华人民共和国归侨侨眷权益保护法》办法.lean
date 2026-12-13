import Std

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2007-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第八条　归侨、侨眷对其私有房屋，依法享有占有、使用、收益和处分的权利，任何组织或者个人不得侵犯。
依法征用、拆迁归侨、侨眷私有房屋的，征用或者拆迁人应当依法对归侨、侨眷进行妥善安置，给予补偿。补偿可以实行货币补偿，也可以实行房屋产权调换;除国家另有规定外，归侨、侨眷可以自主选择补偿方式。货币补偿的金额和所调换房屋的价格，根据房屋的区位、用途、结构型式、建筑面积、装饰装修等因素，由归侨、侨眷与征用、拆迁人协商确定;协商不成的，以房地产市场评估价格确定。
归侨、侨眷获准出境定居的，出境定居前与其共同居住的配偶、子女、父母，可以继续租用归侨、侨眷原居住的公房，但应当将归侨、侨眷出境定居的情况告知公房出租单位;出境定居前按照国家和本省住房制度改革的规定购买的房屋，出境定居后权属不变。
-/

/- 第二款的补偿定价。依法征用或拆迁归侨、侨眷私有房屋时，货币补偿金额或调换房屋价格经协商确定，协商不成按市场评估价格确定 -/
inductive CompensationPricing where
  | negotiated
  | marketAppraisal
  deriving DecidableEq

def compensationPricing (coveredOwner privateHome lawfulTakingOrDemolition agreement : Bool) :
    Option CompensationPricing :=
  if coveredOwner && privateHome && lawfulTakingOrDemolition then
    some (if agreement then .negotiated else .marketAppraisal)
  else none

theorem failedNegotiationUsesAppraisedPrice :
    compensationPricing true true true false = some .marketAppraisal := by
  rfl

example : compensationPricing true true true true = some .negotiated := by decide
example : compensationPricing true false true false = none := by decide

/- 原文
第九条　归侨学生、归侨子女和华侨在国内的子女，凭侨务行政主管部门出具的身份证明，报考本省由国家举办的非义务教育的中等学校的，其总分加15分，在同等条件下优先录取;报考本省由国家举办的非义务教育的高等学校的，其总分加10分，在同等条件下优先录取。
符合加分条件的考生，教育行政主管部门应当公示，接受公众监督。
-/

/- 招生加分及同等条件下优先录取。所列身份考生持侨务主管部门证明，报考本省国家举办的非义务教育中等或高等学校，分别加十五分或十分，并在同等条件下优先录取 -/
inductive AdmissionLevel where
  | secondary
  | higher

def statutoryAdmissionBenefit
    (coveredStudent officialProof inProvince stateRun nonCompulsory : Bool)
    (level : AdmissionLevel) : Nat × Bool :=
  if coveredStudent && officialProof && inProvince && stateRun && nonCompulsory then
    match level with
    | .secondary => (15, true)
    | .higher => (10, true)
  else (0, false)

theorem secondaryBonusExceedsHigherByFive :
    let secondary := statutoryAdmissionBenefit true true true true true .secondary
    let higher := statutoryAdmissionBenefit true true true true true .higher
    secondary.1 = higher.1 + 5 ∧ secondary.2 = true ∧ higher.2 = true := by
  decide

example : statutoryAdmissionBenefit true true true true true .secondary = (15, true) := by decide
example : statutoryAdmissionBenefit true false true true true .higher = (0, false) := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国归侨侨眷权益保护法》办法»
