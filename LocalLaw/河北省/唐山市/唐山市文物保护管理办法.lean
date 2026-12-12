import Std

/- 《唐山市文物保护管理办法》
唐山市人民代表大会常务委员会 · 索引公布日 2012-04-05，施行日 2012-04-05
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市文物保护管理办法»

/- 原文
第五条　鼓励国内外团体、组织和个人资助我市发展文物事业。但不得接受境外人士附带有损我国利益条件的捐赠。
-/

/- 境外人士附条件捐赠。捐赠同时来自境外人士且附带有损我国利益的条件时，触发本条的禁止接受规则。 -/
def donationBarred (foreignDonor harmfulCondition : Bool) : Bool :=
  foreignDonor && harmfulCondition

theorem foreignDonationWithoutHarmNotBarred :
    donationBarred true false = false := by rfl

example : donationBarred true true = true := by decide
example : donationBarred false true = false := by decide

/- 原文
第十二条　施工单位或者个人施工中，发现文物应当及时向当地文化行政管理部门报告，并负责保护文物和现场。出土的所有文物应当交文化行政管理部门，任何单位和个人不得占有、藏匿、买卖或者赠送。
-/

/- 施工中发现文物及出土文物交接。对施工中发现文物的情形，检查及时报告并保护文物及现场，另对出土文物要求全部移交。 -/
def constructionDiscoveryRequirements
    (timelyReport protectsRelic protectsSite excavated allTransferred : Bool) : Bool :=
  timelyReport && protectsRelic && protectsSite && (!excavated || allTransferred)

theorem siteProtectionRequiredAfterDiscovery (excavated allTransferred : Bool) :
    constructionDiscoveryRequirements true true false excavated allTransferred = false := by
  rfl

example : constructionDiscoveryRequirements true true true true true = true := by decide
example : constructionDiscoveryRequirements true true true true false = false := by decide

/- 原文
第十七条　国内外电影、电视摄制单位利用文物作为场景拍摄影、视片，必须提前一个月提出申请，并附具体拍摄计划。经市文化行政管理部门审核同意，报省文物行政管理部门批准后，与文物保管机构签订协议，拍摄时，不得超越批准范围，不得把文物作为影、视片的道具。
-/

/- 利用文物作为影视拍摄场景。检查提前至少一月申请、提交具体拍摄计划、市级审核同意、省级批准、签订协议以及拍摄范围和用途限制。 -/
def relicFilmingRequirements (monthsAhead : Nat)
    (hasPlan cityAssent provincialApproval agreement withinScope relicUsedAsProp : Bool) : Bool :=
  decide (1 ≤ monthsAhead) && hasPlan && cityAssent && provincialApproval &&
    agreement && withinScope && !relicUsedAsProp

theorem usingRelicAsPropFailsFilmingRequirements (monthsAhead : Nat) :
    relicFilmingRequirements monthsAhead true true true true true true = false := by
  unfold relicFilmingRequirements
  simp

example : relicFilmingRequirements 1 true true true true true false = true := by decide
example : relicFilmingRequirements 0 true true true true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市文物保护管理办法»
