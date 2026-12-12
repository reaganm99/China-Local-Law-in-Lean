import Std

/- 《宁夏回族自治区建设工程勘察设计管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-06-09，施行日 2020-06-09
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建设工程勘察设计管理条例»

/- 原文
第八条　建设工程勘察、设计单位变更名称、地址、隶属关系、法定代表人的，应当在变更后三十日内向自治区建设行政主管部门备案。
建设工程勘察、设计单位分立、合并以及终止业务活动的，应当在分立、合并、终止业务后三十日内向原发证机关申请重新办理资质审查手续或者注销资质证书。
-/

/- 单位变更备案期限。名称等事项变更应在三十日内向自治区建设行政主管部门备案。 -/
def changeFilingCompliant (elapsedDays : Nat) (filedWithRegionalAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && filedWithRegionalAuthority

theorem filingDeadlineBoundary :
    changeFilingCompliant 30 true = true ∧ changeFilingCompliant 31 true = false := by decide

example : changeFilingCompliant 20 true = true := by decide
example : changeFilingCompliant 20 false = false := by decide

/- 原文
第十六条　公开招标的，招标人应当在招标公告中明确是否给予未中标单位经济补偿及补偿金额；邀请招标的，应当给未中标单位经济补偿，补偿金额应当在邀请书中明确。
招标单位或者中标单位使用投标单位未中标的勘察、设计方案的，应当征得投标单位同意并付给使用费。
-/

/- 未中标方案的使用。招标单位或中标单位使用未中标方案时须取得投标单位同意并支付使用费。 -/
def proposalUseCompliant (used consent feePaid : Bool) : Bool :=
  !used || (consent && feePaid)

theorem useRequiresConsentAndPayment (consent feePaid : Bool)
    (h : consent = false ∨ feePaid = false) :
    proposalUseCompliant true consent feePaid = false := by
  rcases h with h | h
  · simp [proposalUseCompliant, h]
  · simp [proposalUseCompliant, h]

example : proposalUseCompliant true true true = true := by decide
example : proposalUseCompliant true false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建设工程勘察设计管理条例»
