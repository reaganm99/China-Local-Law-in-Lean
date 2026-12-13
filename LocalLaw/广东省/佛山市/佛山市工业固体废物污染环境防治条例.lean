import Std

/- 《佛山市工业固体废物污染环境防治条例》
佛山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市工业固体废物污染环境防治条例»

/- 原文
第二条　本条例所称工业固体废物，是指工业生产活动中产生的固体废物，包括一般工业固体废物和工业危险废物。工业危险废物是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物。
-/

/- 第一款定义。工业生产活动产生的固体废物属于工业固体废物。 -/
def industrialSolidWaste (industrialProduction solidWaste : Bool) : Bool := industrialProduction && solidWaste
theorem industrialSolidWasteCases : industrialSolidWaste true true = true ∧ industrialSolidWaste false true = false := by decide
example : industrialSolidWaste true true = true := by decide
example : industrialSolidWaste false true = false := by decide

/- 原文
第九条　市人民政府生态环境主管部门应当会同交通运输、商务、市场监督管理等部门，将本行政区域内从事工业固体废物收集、贮存、运输、利用、处置单位和其他生产经营者的经营范围、环境影响评价文件、排污许可、运输证照和危险废物经营资质等主体资格信息，以及工业固体废物收集、贮存、运输、利用、处置要求的工艺技术方案、污染防治措施、处理方式等技术能力信息，通过合理方式集中统一公开，方便产生工业固体废物的单位和其他生产经营者进行查询。
-/

/- 统一公开事项。集中公开同时包含主体资格信息和技术能力信息。 -/
def publicationIncludesBoth (qualification technicalCapacity : Bool) : Bool := qualification && technicalCapacity
theorem publicationIncludesBothCases : publicationIncludesBoth true true = true ∧ publicationIncludesBoth true false = false := by decide
example : publicationIncludesBoth true true = true := by decide
example : publicationIncludesBoth true false = false := by decide

/- 原文
第十九条　生态环境主管部门会同有关主管部门建立健全工业危险废物收集管理机制，统筹规划布局合理、规范安全、交售方便的工业危险废物收集网络，加强对工业危险废物收集单位的监督管理；可以根据产生工业危险废物单位的生产工艺、物耗、能耗等情况，按照有关规定的方法对产生工业危险废物单位申报的工业危险废物种类和数量进行核定。
工业危险废物收集单位应当符合前款工业危险废物收集网络的布设要求，依法对收集贮存设施开展建设项目环境影响评价，并配备气体报警装置、火灾报警装置和静电接地装置等安全设施。
工业危险废物收集单位在收集废铅蓄电池、废矿物油等工业危险废物的过程中应当采取有效措施，防止工业危险废物污染环境，防范环境风险。
-/

/- 第一款申报核定权限。生态环境主管部门可按有关规定的方法核定申报种类及数量。 -/
def mayVerifyWasteDeclaration (environmentAuthority prescribedMethod : Bool) : Bool := environmentAuthority && prescribedMethod
theorem mayVerifyWasteDeclarationCases : mayVerifyWasteDeclaration true true = true ∧ mayVerifyWasteDeclaration true false = false := by decide
example : mayVerifyWasteDeclaration true true = true := by decide
example : mayVerifyWasteDeclaration true false = false := by decide

/- 原文
第二十条　工业危险废物的综合利用，除按照本条例第十四条规定，还应当开展危险特性监测，未消除危险特性的仍按工业危险废物进行管理。
生态环境主管部门应当对工业危险废物综合利用产物的危险特性开展抽样检测，抽样检测不得收取任何费用。
-/

/- 第二款抽样检测费用。主管部门对综合利用产物危险特性抽样检测不得收费。 -/
def samplingFeeComplies (fee : Nat) : Bool := fee == 0
theorem samplingFeeCompliesCases : samplingFeeComplies 0 = true ∧ samplingFeeComplies 1 = false := by decide
example : samplingFeeComplies 0 = true := by decide
example : samplingFeeComplies 1 = false := by decide

/- 原文
第二十四条　生态环境、公安、自然资源、城市管理和综合执法、交通运输、应急管理、市场监督管理等有关部门应当建立联合执法机制，实现信息及时、充分、有效共享，形成执法合力。
行政机关在行政执法中应当加强与司法机关的协调联动；发现违法行为涉嫌犯罪的，应当及时将案件移送司法机关，依法追究刑事责任。
-/

/- 第二款案件移送。行政执法发现涉嫌犯罪时，应及时移送司法机关。 -/
def timelyJudicialReferral (suspectedCrime referredPromptly : Bool) : Bool := !suspectedCrime || referredPromptly
theorem timelyJudicialReferralCases : timelyJudicialReferral true true = true ∧ timelyJudicialReferral true false = false := by decide
example : timelyJudicialReferral true true = true := by decide
example : timelyJudicialReferral true false = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市工业固体废物污染环境防治条例»
