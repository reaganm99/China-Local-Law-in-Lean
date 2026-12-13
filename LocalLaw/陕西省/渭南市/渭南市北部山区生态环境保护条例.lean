import Std

/- 《渭南市北部山区生态环境保护条例》
渭南市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市北部山区生态环境保护条例»

/- 原文
第三条　北部山区生态环境保护遵循保护优先、节约优先、自然恢复为主的方针，坚持统筹规划、科学利用、综合治理、严格监管、公众参与、损害担责的原则。
-/

/- 北部山区生态环境保护。将保护优先、节约优先、自然恢复为主作为并行要求。 -/
def protectionPolicy (protectionFirst conservationFirst naturalRecoveryPrimary : Bool) : Bool :=
  protectionFirst && conservationFirst && naturalRecoveryPrimary

theorem naturalRecoveryIsPrimary (protectionFirst conservationFirst : Bool) :
    protectionPolicy protectionFirst conservationFirst false = false := by
  cases protectionFirst <;> cases conservationFirst <;> decide

example : protectionPolicy true true true = true := by decide
example : protectionPolicy true false true = false := by decide

/- 原文
第六条　市、县（市）人民政府发展改革、民族宗教、公安、民政、财政、自然资源、生态环境、住房城乡建设、交通运输、水务、农业农村、文化旅游、应急管理、市场监督管理、林业、行政审批、气象等行政主管部门，依法履行各自职责，共同做好北部山区生态环境保护工作。
北部山区范围内的自然保护区、森林公园、野生植物原生境保护区（点）、野生动物重要栖息地以及饮用水水源保护区、国有林场、文物保护单位等的管理机构，按照其职责做好管理范围内的生态环境保护工作。
-/

/- 主管部门及保护对象管理机构。市、县（市）主管部门按各自法定职责承担工作，管理机构按职责及管理范围承担工作。 -/
def environmentalDuty (competentDepartment managementBody assignedDuty withinManagedArea : Bool) :
    Bool :=
  assignedDuty && (competentDepartment || (managementBody && withinManagedArea))

theorem managementScopeLimitsDuty (assignedDuty : Bool) :
    environmentalDuty false true assignedDuty false = false := by
  cases assignedDuty <;> decide

example : environmentalDuty false true true true = true := by decide
example : environmentalDuty true false false true = false := by decide

/- 原文
第十六条　北部山区范围下列区域，除核心保护区、国土空间规划确定的城镇开发边界范围外，应当划为重点保护区：
（一）自然保护区的一般控制区，饮用水水源二级保护区；
（二）国家级和省级森林公园、湿地公园等自然公园的重要功能区，水利风景区；
（三）水产种质资源保护区、野生植物原生境保护区（点）、野生动物重要栖息地，国有天然林分布区，生态公益林，重要湿地，重要的大中型水库、天然湖泊；
（四）全国重点文物保护单位、省级文物保护单位。
-/

/- 北部山区重点保护区划定。法定列举区域应划为重点保护区，但核心保护区和规划城镇开发边界范围除外。 -/
def mustClassifyKey (inNorthernMountains listed core urbanBoundary : Bool) : Bool :=
  inNorthernMountains && listed && !core && !urbanBoundary

theorem coreExcludesKeyClassification (inNorthernMountains listed urbanBoundary : Bool) :
    mustClassifyKey inNorthernMountains listed true urbanBoundary = false := by
  cases inNorthernMountains <;> cases listed <;> cases urbanBoundary <;> decide

example : mustClassifyKey true true false false = true := by decide
example : mustClassifyKey true true false true = false := by decide

/- 原文
第十七条　北部山区范围内除核心保护区、重点保护区以外的区域，为一般保护区。
-/

/- 北部山区一般保护区划定。北部山区内剔除核心保护区及重点保护区后的区域划为一般保护区。 -/
def generalZone (inNorthernMountains core key : Bool) : Bool :=
  inNorthernMountains && !core && !key

theorem remainingMountainAreaIsGeneral :
    generalZone true false false = true := by decide

example : generalZone true true false = false := by decide
example : generalZone false false false = false := by decide

/- 原文
第十八条　核心保护区内，实施生态功能全方位保护，除法律、法规另有规定外，不得进行与生态保护、科学研究无关的活动。
-/

/- 核心保护区活动限制。与生态保护和科学研究均无关的活动原则上禁止，法律法规另有规定除外。 -/
def prohibitedCoreActivity (core ecologicalProtection scientificResearch statutoryException : Bool) :
    Bool :=
  core && !ecologicalProtection && !scientificResearch && !statutoryException

theorem unrelatedCoreActivityProhibited :
    prohibitedCoreActivity true false false false = true := by decide

example : prohibitedCoreActivity true false true false = false := by decide
example : prohibitedCoreActivity true false false true = false := by decide

/- 原文
第十九条　重点保护区内，应当以植被、水资源和生物多样性保护为主，除法律、法规另有规定外，不得进行与其保护功能不相符的开发建设活动。
-/

/- 重点保护区开发建设限制。与保护功能不相符的开发建设活动原则上禁止，法律法规另有规定除外。 -/
def prohibitedKeyDevelopment (key development compatible statutoryException : Bool) : Bool :=
  key && development && !compatible && !statutoryException

theorem exceptionRemovesKeyZoneBan (key development compatible : Bool) :
    prohibitedKeyDevelopment key development compatible true = false := by
  cases key <;> cases development <;> cases compatible <;> decide

example : prohibitedKeyDevelopment true true false false = true := by decide
example : prohibitedKeyDevelopment true true true false = false := by decide

/- 原文
第二十八条　农业农村、林业主管部门应当加强对北部山区范围内动物疫病疫情和有害生物、植物病虫害的调查、监测、预报、通报，及时提出防治方案。
发生动物疫病疫情、植物病虫害，市、县（市）人民政府及其农业农村、林业主管部门和有关单位、个人，应当按照有关规定采取综合治理措施，及时除治。
-/

/- 主管部门的监测信息程序。农业农村、林业主管部门承担北部山区内条例所列事项的调查、监测、预报和通报职责。 -/
def monitoringDuty (agricultureDepartment forestryDepartment inNorthernMountains listedMatter : Bool) :
    Bool :=
  (agricultureDepartment || forestryDepartment) && inNorthernMountains && listedMatter

theorem forestryHasMonitoringDuty (agricultureDepartment : Bool) :
    monitoringDuty agricultureDepartment true true true = true := by
  cases agricultureDepartment <;> decide

example : monitoringDuty true false true true = true := by decide
example : monitoringDuty false true false true = false := by decide

/- 原文
第四十八条　山体修复治理应当与建设项目主体建设同步规划、同步设计、同步实施、同步验收，未验收或者验收不合格的，相关部门不得办理建设项目竣工验收备案手续。
-/

/- 山体修复治理验收与竣工备案。修复治理未验收或者验收不合格时，相关部门不得办理建设项目竣工验收备案。 -/
def restorationBlocksFiling (inspected passed : Bool) : Bool :=
  !(inspected && passed)

theorem missingAcceptanceBlocksFiling (passed : Bool) :
    restorationBlocksFiling false passed = true := by
  cases passed <;> decide

example : restorationBlocksFiling true false = true := by decide
example : restorationBlocksFiling true true = false := by decide

/- 原文
第六十一条　依照本条例第五十六条、第五十八条、第五十九条规定，对单位作出一百万元以上、对个人作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
依照本条例其他规定对单位作出五万元以上、对个人作出三万元以上的罚款处罚决定前，应当告知当事人有要求举行听证的权利。
-/

/- 罚款处罚前的听证权告知。依五十六、五十八、五十九条处罚采用单位一百万元、个人十万元的含本数门槛，依据本条例其他规定分别采用五万元、三万元。 -/
def hearingNotice (usesSpecifiedArticles organization : Bool) (yuan : Nat) : Bool :=
  let threshold :=
    if usesSpecifiedArticles then
      if organization then 1000000 else 100000
    else
      if organization then 50000 else 30000
  decide (threshold ≤ yuan)

theorem individualOtherThresholdIncluded :
    hearingNotice false false 30000 = true := by decide

example : hearingNotice true true 1000000 = true := by decide
example : hearingNotice true false 99999 = false := by decide
example : hearingNotice false true 49999 = false := by decide
example : hearingNotice false false 29999 = false := by decide

/- 原文
第六十二条　违反本条例规定，造成北部山区生态环境损害的单位或者个人，应当依法承担生态环境损害赔偿责任。
行为人因同一生态环境损害行为违反法律、法规规定，需要承担行政责任或者刑事责任的，不影响其依法承担生态损害赔偿责任。
-/

/- 北部山区生态环境损害赔偿。违法造成生态环境损害的单位或个人依法负赔偿责任，同行为的行政或刑事责任不解除赔偿。 -/
def compensationDuty (organization individual violation environmentalDamage : Bool) : Bool :=
  (organization || individual) && violation && environmentalDamage

theorem otherLiabilityPreservesCompensation (organization individual : Bool)
    (_administrativeOrCriminalLiability : Bool) (covered : (organization || individual) = true) :
    compensationDuty organization individual true true = true := by
  simp only [compensationDuty, covered, Bool.true_and]

example : compensationDuty true false true true = true := by decide
example : compensationDuty false true true false = false := by decide

end LocalLaw.«陕西省».«渭南市».«渭南市北部山区生态环境保护条例»
