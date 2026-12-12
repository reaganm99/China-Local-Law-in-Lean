import Std

/- 《延边朝鲜族自治州安全生产条例》
延边朝鲜族自治州人民代表大会常务委员会 · 索引公布日 2023-04-20，施行日 2023-04-20
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州安全生产条例»

/- 原文
第十条　生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工在安全生产方面的合法权益。生产经营单位制定或者修改安全生产管理制度、作出有关安全生产的决定，应当听取工会的意见。
-/

/- 第十条第二句。生产经营单位制定或修改安全生产管理制度、作出有关决定时，应听取工会意见 -/
def requiresUnionInput (adoptsRules revisesRules makesSafetyDecision : Bool) : Bool :=
  adoptsRules || revisesRules || makesSafetyDecision

theorem revisionRequiresUnionInput (adoptsRules makesSafetyDecision : Bool) :
    requiresUnionInput adoptsRules true makesSafetyDecision = true := by
  cases adoptsRules <;> rfl

example : requiresUnionInput false false true = true := rfl
example : requiresUnionInput false false false = false := rfl

/- 原文
第三十二条　负有安全生产监督管理职责的部门应当按照国家有关规定建立举报奖励制度，并向社会公布。
任何单位或者个人对事故隐患、安全生产违法行为可以向负有安全生产监督管理职责的部门报告、举报。收到报告、举报的部门应当及时组织核查，并依法处理。
州、县（市）人民政府及其有关部门对报告重大事故隐患或者举报安全生产违法行为的有功人员，按照国家有关规定给予奖励。
-/

/- 第三十二条第三款。奖励规定适用于报告重大事故隐患或举报安全生产违法行为的有功人员 -/
def inRewardScope (meritorious reportsMajorHazard reportsViolation : Bool) : Bool :=
  meritorious && (reportsMajorHazard || reportsViolation)

theorem meritoriousReportsMeetScope (reportsMajorHazard reportsViolation : Bool) :
    inRewardScope true reportsMajorHazard reportsViolation =
      (reportsMajorHazard || reportsViolation) := rfl

example : inRewardScope true false true = true := rfl
example : inRewardScope false true true = false := rfl

/- 原文
第三十四条　负有安全生产监督管理职责的部门在履行安全生产监督管理职责中，对涉及的专业技术问题，可以向社会专业组织等第三方购买专业技术服务。
州、县（市）人民政府将购买第三方服务的相关费用列入本级地方政府财政预算。
-/

/- 第三十四条。在履行监管职责中涉及专业技术问题时，可以向第三方购买专业技术服务 -/
def mayPurchaseTechnicalService (performingOversight hasTechnicalIssue : Bool) : Bool :=
  performingOversight && hasTechnicalIssue

theorem purchaseRequiresTechnicalIssue (hasTechnicalIssue : Bool) :
    mayPurchaseTechnicalService true hasTechnicalIssue = hasTechnicalIssue := rfl

example : mayPurchaseTechnicalService true true = true := rfl
example : mayPurchaseTechnicalService false true = false := rfl

/- 原文
第四十五条　承担安全评价、认证、检测、检验职责的机构，出具失实报告的，责令停业整顿，并处三万元以上十万元以下的罚款；给他人造成损害的，依法承担赔偿责任。
承担安全评价、认证、检测、检验职责的机构租借资质、挂靠、出具虚假报告的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下的罚款，没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任；构成犯罪的，依照刑法有关规定追究刑事责任。
对有前款违法行为的机构及其直接责任人员，吊销其相应资质和资格，五年内不得从事安全评价、认证、检测、检验等工作；情节严重的，实行终身行业和职业禁入。
-/

/- 第四十五条第二款罚款区间。仅抽取租借资质、挂靠或出具虚假报告时以违法所得为基准划分的两档罚款区间 -/
def institutionalFineRange (proceedsYuan : Nat) : Nat × Nat :=
  if proceedsYuan < 100000 then (100000, 200000)
  else (2 * proceedsYuan, 5 * proceedsYuan)

theorem penaltyRangeAtThreshold :
    institutionalFineRange 100000 = (200000, 500000) := by decide

example : institutionalFineRange 0 = (100000, 200000) := by decide
example : institutionalFineRange 99999 ≠ (199998, 499995) := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州安全生产条例»
