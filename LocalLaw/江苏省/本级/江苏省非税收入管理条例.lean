import Std

/- 《江苏省非税收入管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省非税收入管理条例»

/- 原文
第八条　设立涉企行政事业性收费，应当有法律、行政法规依据或者经国务院批准。
省人民政府及其财政、价格主管部门设立前款规定以外的行政事业性收费项目，应当遵循法律、法规和国务院及其财政、价格主管部门的规定，并根据经济社会发展情况适时取消、停止执行本省设立的行政事业性收费项目或者降低执收标准，减轻公民、法人和其他组织的负担。
对依法设立的行政事业性收费，实行目录清单管理。目录清单之外的，一律不得收取。
-/

/- 第一、三款。涉企收费项目须有法律或行政法规依据，或者经国务院批准；收费项目一律受目录清单约束。 -/
def meetsEnterpriseFeeRequirements
    (statutoryBasis stateCouncilApproval listed : Bool) : Bool :=
  (statutoryBasis || stateCouncilApproval) && listed

theorem unlistedEnterpriseFeeBarred (statutoryBasis stateCouncilApproval : Bool) :
    meetsEnterpriseFeeRequirements statutoryBasis stateCouncilApproval false = false := by
  simp [meetsEnterpriseFeeRequirements]

example : meetsEnterpriseFeeRequirements false true true = true := by decide
example : meetsEnterpriseFeeRequirements false false true = false := by decide
example : meetsEnterpriseFeeRequirements true false false = false := by decide

/- 原文
第十二条　公民、法人或者其他组织（以下简称缴款人）应当按照规定履行非税收入缴纳义务，不得拒绝缴纳。
对违法设立非税收入项目、扩大执收范围、提高执收标准以及违法使用票据执收非税收入的，缴款人有权拒绝缴纳并向有关部门举报。
-/

/- 第二款。违法设立项目、扩大执收范围、提高执收标准、违法使用票据执收四种事由任一成立，缴款人即有权拒缴并举报。 -/
def hasArticle12RefusalAndReportGround
    (unlawfulEstablishment expandedScope raisedStandard unlawfulReceipt : Bool) : Bool :=
  unlawfulEstablishment || expandedScope || raisedStandard || unlawfulReceipt

theorem unlawfulReceiptSuffices
    (unlawfulEstablishment expandedScope raisedStandard : Bool) :
    hasArticle12RefusalAndReportGround
      unlawfulEstablishment expandedScope raisedStandard true = true := by
  simp [hasArticle12RefusalAndReportGround]

example : hasArticle12RefusalAndReportGround false false true false = true := by decide
example : hasArticle12RefusalAndReportGround false false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省非税收入管理条例»
