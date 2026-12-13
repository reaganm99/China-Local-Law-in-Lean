import Std

/- 《无锡市产品质量监督管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2004-06-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市产品质量监督管理条例»

/- 原文
第十条　产品质量监督行政执法人员，必须经培训考核合格，取得行政执法资格。对产品质量进行监督检查时，应当有两名以上的行政执法人员参加，并出示有效的执法证件，按照规定的程序行使监督检查权。
对不符合前款规定的监督检查，被检查者有权拒绝。
-/

/- 产品质量监督检查及拒绝权。监督检查须由至少两名经培训考核合格且取得执法资格的人员参加，出示有效执法证件并遵守程序。不符合任一要求时被检查者有权拒绝。 -/
def inspectionRefusable (officers : Nat) (trainingPassed qualified validCredentials procedureFollowed : Bool) : Bool :=
  !(decide (2 ≤ officers) && trainingPassed && qualified && validCredentials && procedureFollowed)

theorem oneOfficerAllowsRefusal :
    inspectionRefusable 1 true true true true = true := by decide

example : inspectionRefusable 2 true true false true = true := by decide
example : inspectionRefusable 2 true true true true = false := by decide

/- 原文
第二十二条　销售的进口产品，应当用中文标明产品名称、产地以及进口商或者总经销者名称、地址；可能危及人体健康和人身、财产安全或者对使用、维护有特殊要求的产品，应当附有中文说明书；限期使用的产品，应当有中文注明的失效日期；用进口散件组装或者分装的产品，应当在产品或者包装上用中文注明组装或者分装厂的厂名、厂址。
-/

/- 销售进口产品的中文标注义务。中文基础标注须含产品名称、产地以及进口商或总经销者名称与地址。安全风险或使用维护特殊要求触发中文说明书义务，限期使用触发中文失效日期义务，进口散件组装或分装触发中文厂名厂址义务。 -/
def importedProductLabelsComply
    (chineseName chineseOrigin chineseImporterOrDistributorNameAndAddress
      safetyRisk specialUseOrMaintenance chineseInstructions limitedLife chineseExpiry
      assembledFromImportedPartsOrRepacked chineseFactoryNameAndAddress : Bool) : Bool :=
  chineseName && chineseOrigin && chineseImporterOrDistributorNameAndAddress &&
    (!(safetyRisk || specialUseOrMaintenance) || chineseInstructions) &&
    (!limitedLife || chineseExpiry) &&
    (!assembledFromImportedPartsOrRepacked || chineseFactoryNameAndAddress)

theorem unsafeProductRequiresChineseInstructions :
    importedProductLabelsComply true true true true false false false true false true = false := by decide

example : importedProductLabelsComply true true true false false false false false false false = true := by decide
example : importedProductLabelsComply true true true false false false true false false false = false := by decide
example : importedProductLabelsComply true true true false false false false false true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市产品质量监督管理条例»


/- 《无锡市产品质量监督管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2004-06-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市产品质量监督管理条例».Extra25

/- 原文
第二十五条　产品质量达不到规定标准等级，仍具有使用价值并符合保障人体健康和人身、财产安全要求的，除国家另有规定的外应当在产品或者其包装的显著位置标明"处理品"字样，方可出厂或者销售。
-/

/- 处理品出厂销售条件。不达等级仍有用且满足安全的产品，国家没有另行规定时，显著标明处理品后才可出厂销售。 -/
def subgradeProductReleaseAllowed (belowGrade useful safe nationalException prominentMark : Bool) : Bool :=
  belowGrade && useful && safe && !nationalException && prominentMark
theorem subgradeProductReleaseConditions (useful safe prominentMark : Bool) :
    subgradeProductReleaseAllowed true useful safe false prominentMark = true ↔
    useful = true ∧ safe = true ∧ prominentMark = true := by
  simp [subgradeProductReleaseAllowed, Bool.and_eq_true, and_assoc]
example : subgradeProductReleaseAllowed true true true false true = true := by decide
example : subgradeProductReleaseAllowed true true true false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市产品质量监督管理条例».Extra25
