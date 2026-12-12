import Std

/- 《广西壮族自治区渔港渔业船舶管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区渔港渔业船舶管理条例»

/- 原文
第五条　经批准认定的渔港，应当依法制定渔港港章。
渔港港章按渔港隶属关系由县级以上人民政府渔业行政主管部门制定，报同级人民政府批准后颁布施行。
-/

/- 经批准认定的渔港港章。沿渔港隶属关系由县级以上渔业行政主管部门制定，并经同级政府批准后颁布施行。 -/
def mayIssuePortCharter (recognized competentDraft sameLevelApproval : Bool) : Bool :=
  recognized && competentDraft && sameLevelApproval

theorem portCharterNeedsApproval (recognized competentDraft : Bool) :
    mayIssuePortCharter recognized competentDraft false = false := by
  cases recognized <;> cases competentDraft <;> decide

example : mayIssuePortCharter true true true = true := by decide
example : mayIssuePortCharter true false true = false := by decide

/- 原文
第十一条　渔港所在地人民政府应当将渔港建设纳入国民经济和社会发展计划，增加对渔港及其基础设施建设的投入。
渔港建设应当遵守国家和自治区的统一规划，实行谁投资谁受益的原则。鼓励中外投资者参与渔港建设；投资者的合法权益受法律保护。
-/

/- 渔港建设的地方政府规划和投入。渔港所在地政府应同时将建设纳入发展计划并增加渔港及其基础设施建设投入。 -/
def localPortDutiesMet (inDevelopmentPlan morePortFunding moreInfrastructureFunding : Bool) : Bool :=
  inDevelopmentPlan && morePortFunding && moreInfrastructureFunding

theorem investmentAloneInsufficient :
    localPortDutiesMet false true true = false := by decide

example : localPortDutiesMet true true true = true := by decide
example : localPortDutiesMet true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区渔港渔业船舶管理条例»
