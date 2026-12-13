import Std

/- 《南昌市人民代表大会常务委员会议事规则》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612876abe03498
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市人民代表大会常务委员会议事规则»

/- 原文
第一条　根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》及其他有关法律法规的规定，结合工作实际，制定本规则。
-/

/- 制定依据。制定规则结合工作实际，并依据宪法、地方组织法和人大常委会监督法。 -/
def article1Rule (constitution organizationLaw supervisionLaw workContext : Bool) : Bool :=
  constitution && organizationLaw && supervisionLaw && workContext

theorem workContextRequired (constitution organizationLaw supervisionLaw workContext : Bool) : article1Rule constitution organizationLaw supervisionLaw workContext = true → workContext = true := by
  cases workContext <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true = true := by decide
example : article1Rule true true true false = false := by decide

/- 原文
第二条　南昌市人民代表大会常务委员会（以下简称常务委员会）审议议案和报告，作出决议、决定，应当充分发扬民主，实行民主集中制的原则。
-/

/- 议事原则。审议议案和报告、作出决议和决定，应发扬民主并实行民主集中制。 -/
def article2Rule (democracy centralism : Bool) : Bool :=
  democracy && centralism

theorem centralismRequired (democracy centralism : Bool) : article2Rule democracy centralism = true → centralism = true := by
  cases centralism <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide

/- 原文
第二十四条　常务委员会听取和审议专项工作报告、执法检查报告及其他报告的年度计划，经主任会议通过，印发常务委员会组成人员并向社会公布。
-/

/- 年度计划程序。主任会议通过后，年度计划印发常委会组成人员并向社会公布。 -/
def article24Rule (approved circulated published : Bool) : Bool :=
  approved && circulated && published

theorem annualPlanPublication (approved circulated published : Bool) : article24Rule approved circulated published = true → published = true := by
  cases published <;> simp [article24Rule, Bool.and_false]

example : article24Rule true true true = true := by decide
example : article24Rule true true false = false := by decide

/- 原文
第三十一条　常务委员会听取的专项工作报告、国民经济和社会发展计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告及审议意见，市人民政府、市中级人民法院、市人民检察院对审议意见研究处理情况或者执行决议情况的报告，向市人民代表大会代表通报并向社会公布。
-/

/- 报告审议情况公开。所列报告及审议意见等向市人大代表通报并向社会公布。 -/
def article31Rule (delegatesInformed publicInformed : Bool) : Bool :=
  delegatesInformed && publicInformed

theorem reportsPublished (delegatesInformed publicInformed : Bool) : article31Rule delegatesInformed publicInformed = true → publicInformed = true := by
  cases publicInformed <;> simp [article31Rule, Bool.and_false]

example : article31Rule true true = true := by decide
example : article31Rule true false = false := by decide

/- 原文
第三十七条　质询案在主任会议决定前，提议案人要求撤回的，质询案即行终止。
经主任会议决定，受质询机关答复尚未作出，提议案人要求撤回的，经主任会议同意，该质询案即行终止。
-/

/- 质询案撤回。提议案人请求撤回，主任会议决定前即终止；决定后答复未作出且主任会议同意时终止。 -/
def article37Rule (requested decided answered consent : Bool) : Bool :=
  requested && (!decided || (!answered && consent))

theorem answeredQuestionNotTerminated (requested consent : Bool) : article37Rule requested true true consent = false := by
  simp [article37Rule]

example : article37Rule true false false false = true := by decide
example : article37Rule true true false false = false := by decide

/- 原文
第四十一条　常务委员会组成人员在常务委员会各种会议上的发言和表决，不受法律追究。
列席常务委员会会议的省、市人民代表大会代表在常务委员会各种会议上的发言，不受法律追究。
-/

/- 会议发言与表决。常委会组成人员的发言和表决受保护，列席省市人大代表的发言受保护。 -/
def article41Rule (inMeeting member attendingDelegate speech vote : Bool) : Bool :=
  inMeeting && ((member && (speech || vote)) || (attendingDelegate && speech))

theorem attendingDelegateSpeechProtected : article41Rule true false true true false = true := by
  decide

example : article41Rule true false true true false = true := by decide
example : article41Rule true false true false true = false := by decide

/- 原文
第四十五条　撤职案采用无记名投票方式，任免案采用无记名投票或者按表决器方式，逐人表决。
-/

/- 表决方式。撤职案采用无记名投票，任免案允许无记名投票或表决器，逐人表决。 -/
def article45Rule (removal secret device individual : Bool) : Bool :=
  individual && (secret || (!removal && device))

theorem removalRequiresSecretBallot (individual : Bool) : article45Rule true false true individual = false := by
  simp [article45Rule]

example : article45Rule false false true true = true := by decide
example : article45Rule true false true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市人民代表大会常务委员会议事规则»
