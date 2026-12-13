import Std

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
蚌埠市人民代表大会 · 施行日 2016-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市人民代表大会及其常务委员会立法程序规定»

/- 原文
第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
-/

/- 制定依据。列举原文明示的两部制定依据。 -/
inductive LegislativeBasisCase where
  | legislationLaw | localOrganizationLaw | civilCode

def LegislativeBasisMatches : LegislativeBasisCase → Bool
  | .legislationLaw => true
  | .localOrganizationLaw => true
  | .civilCode => false

theorem LegislativeBasisListedCase : LegislativeBasisMatches .legislationLaw = true := by decide

example : LegislativeBasisMatches .localOrganizationLaw = true := by decide
example : LegislativeBasisMatches .civilCode = false := by decide

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
-/

/- 活动适用范围。市人大及其常委会的法规制定、修改、解释和废止属于适用范围。 -/
inductive LegislativeScopeCase where
  | enact | amend | interpret | repeal | enforce

def LegislativeScopeMatches : LegislativeScopeCase → Bool
  | .enact => true
  | .amend => true
  | .interpret => true
  | .repeal => true
  | .enforce => false

theorem LegislativeScopeListedCase : LegislativeScopeMatches .enact = true := by decide

example : LegislativeScopeMatches .repeal = true := by decide
example : LegislativeScopeMatches .enforce = false := by decide

/- 原文
第十八条　对拟提请常务委员会审议的法规案，有关的专门委员会或者工作委员会应当就立法的必要性、可行性和合法性，立法条件是否成熟、立法内容是否科学合理，进行审查，提出意见，向主任会议报告。
-/

/- 法规案前置审查。审查涵盖必要性、可行性、合法性、条件成熟度及内容科学合理性。 -/
inductive CommitteeReviewCase where
  | necessity | feasibility | legality | readiness | soundness | publication

def CommitteeReviewMatches : CommitteeReviewCase → Bool
  | .necessity => true
  | .feasibility => true
  | .legality => true
  | .readiness => true
  | .soundness => true
  | .publication => false

theorem CommitteeReviewListedCase : CommitteeReviewMatches .necessity = true := by decide

example : CommitteeReviewMatches .soundness = true := by decide
example : CommitteeReviewMatches .publication = false := by decide

/- 原文
第二十二条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。
-/

/- 全文宣读节点。分组审议和全体会议表决前应在相应会议全文宣读。 -/
inductive FullReadingCase where
  | groupDeliberation | plenaryBeforeVote | plenaryAfterVote

def FullReadingMatches : FullReadingCase → Bool
  | .groupDeliberation => true
  | .plenaryBeforeVote => true
  | .plenaryAfterVote => false

theorem FullReadingListedCase : FullReadingMatches .groupDeliberation = true := by decide

example : FullReadingMatches .plenaryBeforeVote = true := by decide
example : FullReadingMatches .plenaryAfterVote = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市人民代表大会及其常务委员会立法程序规定»
