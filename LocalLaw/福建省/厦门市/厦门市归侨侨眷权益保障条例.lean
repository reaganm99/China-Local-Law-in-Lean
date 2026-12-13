import Std

/- 《厦门市归侨侨眷权益保障条例》
厦门市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286803f126b5
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市归侨侨眷权益保障条例»

/- 原文
第三条　各级归国华侨联合会是归侨、侨眷依法成立的人民团体，对本条例的实施实行民主监督。
各级归国华侨联合会和归侨、侨眷依法成立的其它社会团体，其合法拥有的财产，任何单位和个人不得侵犯；其所从事的正当活动，地方各级国家机关应予以支持。
-/

/- 归国华侨联合会的民主监督。各级归国华侨联合会对条例实施实行民主监督 -/
def conductsDemocraticOversight (legallyEstablishedFederation overseesImplementation : Bool) : Bool := legallyEstablishedFederation && overseesImplementation

theorem oversightConcernsImplementation (federation : Bool) : conductsDemocraticOversight federation false = false := by cases federation <;> decide

example : conductsDemocraticOversight true true = true := by decide
example : conductsDemocraticOversight false true = false := by decide

/- 原文
第十一条　离、退休的归侨、侨眷出国（境）定居后，原租住的单位自管房或者直管公房，可以由其直系亲属继续租用或者按照有关规定购买。
-/

/- 出国境定居后由直系亲属续租公房。归侨或侨眷离退休人员出国境定居后，直系亲属可以继续租用原单位自管房或直管公房 -/
def mayContinuePublicHousingLease (retiredReturneeOrRelative settledAbroad coveredOriginalLease directKin : Bool) : Bool := retiredReturneeOrRelative && settledAbroad && coveredOriginalLease && directKin

theorem continuingLeaseRequiresDirectKin (retired abroad lease : Bool) : mayContinuePublicHousingLease retired abroad lease false = false := by cases retired <;> cases abroad <;> cases lease <;> decide

example : mayContinuePublicHousingLease true true true true = true := by decide
example : mayContinuePublicHousingLease true true true false = false := by decide

/- 原文
第十三条　对回国定居并参加工作的行政、事业、企业单位的归侨离、退休人员，按照有关规定增发生活补助。
-/

/- 离退休归侨生活补助。回国定居并在行政、事业或企业单位参加工作的归侨离退休人员，按有关规定增发生活补助 -/
def qualifiesForAdditionalAllowance (settledInChina employedThere retiredReturnee meetsApplicableRules : Bool) (employerType : String) : Bool := settledInChina && employedThere && retiredReturnee && meetsApplicableRules && ["行政", "事业", "企业"].contains employerType

theorem publicInstitutionIsCovered : qualifiesForAdditionalAllowance true true true true "事业" = true := by decide

example : qualifiesForAdditionalAllowance true true true true "企业" = true := by decide
example : qualifiesForAdditionalAllowance true true false true "企业" = false := by decide

/- 原文
第二十三条　归侨、侨眷的侨汇收入受法律保护。任何单位和个人不得非法冻结、没收侨汇和查阅侨汇凭证，不得侵占、冒领、克扣和摊派。经办侨汇的银行应及时解付侨汇，并为归侨、侨眷兴办企业使用的侨汇投资出具来源证明。
-/

/- 银行出具侨汇投资来源证明。经办银行应为归侨、侨眷兴办企业使用的侨汇投资出具来源证明 -/
def mustIssueRemittanceSourceProof (handlingBank protectedInvestor usedToEstablishEnterprise : Bool) : Bool := handlingBank && protectedInvestor && usedToEstablishEnterprise

theorem sourceProofRequiresEnterpriseUse (bank investor : Bool) : mustIssueRemittanceSourceProof bank investor false = false := by cases bank <;> cases investor <;> decide

example : mustIssueRemittanceSourceProof true true true = true := by decide
example : mustIssueRemittanceSourceProof true true false = false := by decide

/- 原文
第二十九条　本条例自公布之日起施行。
-/

/- 施行日。档案无具体公布日期，使用已知公布日的连续日序作为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterAnnouncement (publicationDay day : Nat) : Bool := decide (publicationDay ≤ day)

theorem announcementCommencementBoundary (previousDay : Nat) : onOrAfterAnnouncement (previousDay + 1) (previousDay + 1) = true ∧ onOrAfterAnnouncement (previousDay + 1) previousDay = false := by simp [onOrAfterAnnouncement]

example : onOrAfterAnnouncement 1 1 = true := by decide
example : onOrAfterAnnouncement 1 0 = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市归侨侨眷权益保障条例»
