import Std

/- 《广西壮族自治区风景名胜区管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区风景名胜区管理条例»

/- 原文
第十九条　风景名胜区经审定公布后，应当在两年内编制规划。风景名胜区总体规划经批准生效后3个月内，风景名胜区管理机构应当将其主要内容公布。
-/

/- 风景名胜区规划期限。审定公布后两年内编制规划；总体规划批准生效后三个月内由管理机构公布主要内容。两个间隔分别以年和月表示。 -/
def planningDeadlines (yearsFromDesignation monthsFromApproval : Nat) : Prop :=
  yearsFromDesignation ≤ 2 ∧ monthsFromApproval ≤ 3

theorem planningDeadlinesIncludeBoundary : planningDeadlines 2 3 := by
  unfold planningDeadlines
  decide

example : planningDeadlines 1 3 := by
  unfold planningDeadlines
  decide

example : ¬ planningDeadlines 2 4 := by
  unfold planningDeadlines
  decide

/- 原文
第二十四条　风景名胜区的建设项目，其选址应当按照建设项目管理权限，经县级以上建设行政主管部门批准后，方可依法办理其他手续。
在国家级风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当报自治区人民政府建设行政主管部门核准。
-/

/- 风景名胜区建设项目选址。办理其他手续前须依项目管理权限取得县级以上建设行政主管部门的选址批准。国家级景区内缆车、索道等重大工程的选址方案还须报自治区人民政府建设行政主管部门核准。 -/
def siteApprovals (nationalArea majorProject competentAuthorityApproved regionalAuthorityApproved : Prop) : Prop :=
  competentAuthorityApproved ∧ (nationalArea ∧ majorProject → regionalAuthorityApproved)

theorem majorNationalProjectNeedsRegionalApproval
    (h : siteApprovals n m c r) (hn : n) (hm : m) : r :=
  h.2 ⟨hn, hm⟩

example : siteApprovals True False True False := by
  unfold siteApprovals
  decide

example : ¬ siteApprovals True True True False := by
  unfold siteApprovals
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区风景名胜区管理条例»
