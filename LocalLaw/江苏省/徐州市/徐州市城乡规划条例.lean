import Std

/- 《徐州市城乡规划条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城乡规划条例»

/- 原文
第十条　市人民政府根据发展需要确定的部分镇，其总体规划由所在地的县（市）人民政府审查后报市人民政府审批。
城市、镇总体规划确定的规划区范围内的村庄，可以不再单独制定村庄规划。
-/

/- 指定镇总体规划审批和村庄规划例外。市政府确定的镇须经所在地县市政府审查再报市政府审批，城市或镇总体规划确定的规划区内村庄可免单独编制 -/
def designatedTownPlanComplete (cityDesignated countyReviewed cityApproved : Bool) : Bool :=
  cityDesignated && countyReviewed && cityApproved

def separateVillagePlanMayBeOmitted (withinCityPlanArea withinTownPlanArea : Bool) : Bool :=
  withinCityPlanArea || withinTownPlanArea

theorem townPlanningAreaAllowsOmission (withinCityPlanArea : Bool) :
    separateVillagePlanMayBeOmitted withinCityPlanArea true = true := by
  cases withinCityPlanArea <;> rfl

example : designatedTownPlanComplete true true true = true := rfl
example : designatedTownPlanComplete true false true = false := rfl
example : separateVillagePlanMayBeOmitted false false = false := rfl

/- 原文
第二十七条　建设单位或者个人在取得建设用地规划许可证后，方可申请办理国有土地使用权证。
建设单位或者个人取得建设用地规划许可证后，因转让以出让方式取得的国有土地使用权等原因，致使建设单位或者个人发生变更的，应当持下列材料向自然资源和规划主管部门申请换发建设用地规划许可证：
（一）国有土地使用权转让证明文件；
（二）变更后的建设项目批准、核准、备案文件；
（三）原建设用地规划许可证。
转让国有土地使用权不得变更规划条件。
-/

/- 规划许可证前置条件、换发材料及规划条件。申请国有土地使用权证须先取得建设用地规划许可证，持证主体变更时须申请换发并提交三类材料，土地使用权转让禁止变更规划条件 -/
/-- 仅核对已提出申请时是否事先取得规划许可证。满足前置条件不代表申请获准。 -/
def landCertificatePrerequisiteMet (applied priorPlanningPermit : Bool) : Bool :=
  !applied || priorPlanningPermit

def mustApplyForPlanningPermitReissue (hasLandUsePlanningPermit applicantChanged : Bool) :
    Bool :=
  hasLandUsePlanningPermit && applicantChanged

def reissueDocumentsComplete (landTransferProof updatedProjectDocument originalPermit : Bool) :
    Bool :=
  landTransferProof && updatedProjectDocument && originalPermit

def transferPreservesPlanningConditions (planningConditionsChanged : Bool) : Bool :=
  !planningConditionsChanged

theorem reissueMissingProjectDocument (transferProof originalPermit : Bool) :
    reissueDocumentsComplete transferProof false originalPermit = false := by
  cases transferProof <;> rfl

example : mustApplyForPlanningPermitReissue true true = true := rfl
example : reissueDocumentsComplete true true true = true := rfl
example : landCertificatePrerequisiteMet true false = false := rfl
example : landCertificatePrerequisiteMet true true = true := rfl
example : landCertificatePrerequisiteMet false false = true := rfl
example : transferPreservesPlanningConditions true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市城乡规划条例»
