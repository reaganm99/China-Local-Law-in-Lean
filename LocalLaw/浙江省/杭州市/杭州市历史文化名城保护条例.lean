import Std

/- 《杭州市历史文化名城保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市历史文化名城保护条例»

/- 原文
第二十四条　编制或者修改国土空间详细规划，应当根据历史文化保护需要，与历史文化名城、街区、名镇、名村保护规划以及历史风貌区保护规划相衔接，并符合历史建筑、传统风貌建筑的保护要求。有条件的地区，历史文化名村保护规划可以和村庄规划合并编制，历史文化街区、历史风貌区保护规划可以和详细规划合并编制。
-/

/- 第二十四条第二句的合并编制。在有条件的地区，仅对本句所列保护规划和对应规划组合建模 -/
inductive ProtectionPlan where
  | historicVillage | historicBlock | historicArea
inductive PartnerPlan where
  | village | detailed

def mayMergePlans (localConditions : Bool) (protection : ProtectionPlan)
    (partner : PartnerPlan) : Bool :=
  localConditions && (match protection, partner with
  | .historicVillage, .village => true
  | .historicBlock, .detailed => true
  | .historicArea, .detailed => true
  | _, _ => false)

theorem historicAreaMayMergeWithDetail :
    mayMergePlans true .historicArea .detailed = true := rfl

example : mayMergePlans true .historicVillage .village = true := rfl
example : mayMergePlans true .historicVillage .detailed = false := rfl
example : mayMergePlans false .historicBlock .detailed = false := rfl

/- 原文
第三十三条　因公共利益需要进行建设活动，对历史建筑无法实施原址保护、必须迁移异地保护或者拆除的，建设单位应当提供迁移或拆除的必要性与可行性论证报告、迁移方案等相关资料，经区、县（市）历史文化名城保护委员会组织论证，向社会公示方案后，依照国家和省有关规定报请批准。
-/

/- 第三十三条的迁移或拆除报批程序。以公共利益建设、无法原址保护和必须迁移或拆除为适用条件，单独检查提交材料、组织论证和向社会公示 -/
def relocationProcedureApplies (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish : Bool) : Bool :=
  publicInterestBuild && cannotPreserveInPlace && (mustRelocate || mustDemolish)

def readyToSeekRelocationApproval (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish documents committeeReview publicNotice : Bool) : Bool :=
  relocationProcedureApplies publicInterestBuild cannotPreserveInPlace mustRelocate
    mustDemolish && documents && committeeReview && publicNotice

theorem missingNoticeBlocksSubmission (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish documents committeeReview : Bool) :
    readyToSeekRelocationApproval publicInterestBuild cannotPreserveInPlace mustRelocate
      mustDemolish documents committeeReview false = false := by
  simp [readyToSeekRelocationApproval]

example : readyToSeekRelocationApproval true true false true true true true = true := rfl
example : readyToSeekRelocationApproval true false true false true true true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市历史文化名城保护条例»
