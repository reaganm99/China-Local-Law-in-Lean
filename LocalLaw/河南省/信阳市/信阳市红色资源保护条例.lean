import Std

/- 《信阳市红色资源保护条例》
信阳市人民代表大会常务委员会 · 索引公布日 2021-08-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市红色资源保护条例»

/- 原文
第二条　本市行政区域内红色资源的认定、保护、管理、传承和利用，适用本条例。
本条例未作规定，有关法律、法规另有规定的，从其规定。
-/

/- 地域及事项。认定、保护、管理、传承和利用均受地域限制。 -/
inductive ResourceActivity where
  | identification | protection | management | transmission | use | other
def resourceOrdinanceApplies (inCity : Bool) (activity : ResourceActivity) : Bool :=
  inCity && (match activity with
  | .other => false
  | _ => true)
theorem localProtectionApplies : resourceOrdinanceApplies true .protection = true := rfl
example : resourceOrdinanceApplies true .transmission = true := rfl
example : resourceOrdinanceApplies false .management = false := rfl

/- 原文
第三条　本条例所称红色资源，是指本行政区域内在新民主主义革命时期，中国共产党团结带领各族人民进行革命活动所形成的具有历史意义、纪念意义、教育意义的旧址、遗址、遗迹、文献资料、实物和纪念设施及其所承载的革命精神：
（一）重要机构、重要会议旧址；
（二）重要人物故居、旧居、活动地；
（三）重要事件、重要战斗的遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或者烈士陵园、墓地；
（五）其他反映革命历史、革命精神的场所、史迹、重要文献资料和代表性实物，以及纪念碑等纪念建（构）筑物。
-/

/- 地域、时期、历史意义和列举形态。将形成背景、价值和列举形态作为定性条件。 -/
inductive ResourceForm where
  | meetingSite | personSite | eventSite | martyrSite | historyMaterial | memorial | unrelated
def qualifiesAsRedResource (inCity correctPeriod formedThroughRelevantActivity meaningful : Bool)
    (form : ResourceForm) : Bool :=
  inCity && correctPeriod && formedThroughRelevantActivity && meaningful &&
    (match form with
     | .unrelated => false
     | _ => true)
theorem qualifyingMeetingSiteIsResource :
    qualifiesAsRedResource true true true true .meetingSite = true := rfl
example : qualifiesAsRedResource true true true true .memorial = true := rfl
example : qualifiesAsRedResource true false true true .personSite = false := rfl

/- 原文
第十二条　已经登记公布为文物保护单位或者文物的红色资源直接列入保护名录。
-/

/- 文物登记公布后的直接列入。红色资源已经登记公布为文物或文物保护单位时直接列入。 -/
def directlyListed (redResource registeredCulturalRelic registeredProtectionUnit : Bool) : Bool :=
  redResource && (registeredCulturalRelic || registeredProtectionUnit)
theorem registeredUnitEntersDirectly : directlyListed true false true = true := rfl
example : directlyListed true true false = true := rfl
example : directlyListed true false false = false := rfl

/- 原文
第十三条　任何单位或者个人认为有价值的红色资源应当列入保护名录的，可以向所在地的市、县（区）人民政府文化文物旅游主管部门提出申报建议，并提供相关依据。
-/

/- 保护名录申报建议。单位和个人均可以向所在地市或县区主管部门提交有相关依据的申报建议。 -/
inductive ListingRecipient where
  | localCityDepartment | localCountyDepartment | other
def supportedListingSuggestion (considersWorthy providesBasis : Bool)
    (recipient : ListingRecipient) : Bool :=
  considersWorthy && providesBasis &&
    (match recipient with
     | .other => false
     | _ => true)
theorem individualMaySuggestToCounty :
    supportedListingSuggestion true true .localCountyDepartment = true := rfl
example : supportedListingSuggestion true true .localCityDepartment = true := rfl
example : supportedListingSuggestion true false .localCountyDepartment = false := rfl

/- 原文
第十九条　在尚未登记公布为文物的不可移动红色资源保护范围内，禁止进行爆破、钻探、挖掘等作业或者其他工程建设。因特殊情况需要在保护范围内进行上述作业的，应当事先确定保护措施，保证不可移动红色资源的安全，开工前应当由所在地县（区）人民政府文化文物旅游主管部门组织专家进行风险评估和征求公众意见，并经本级人民政府批准，批准前应当征得市人民政府文化文物旅游主管部门的同意。
在尚未登记公布为文物的不可移动红色资源建设控制地带内进行工程建设的，不得破坏不可移动红色资源的历史风貌，工程规划设计方案应当经县（区）人民政府自然资源和规划主管部门批准，批准前应当征求同级文化文物旅游主管部门的意见，批准后由县（区）人民政府文化文物旅游主管部门报市人民政府文化文物旅游主管部门备案。
-/

/- 建设控制地带审批与备案。对未登记公布为文物的不可移动红色资源，控制地带工程须保持历史风貌，履行征求意见、审批和市级备案程序。 -/
def controlZoneRequirementsMet
    (appearancePreserved consultedBeforeApproval planningApproval filedAfterApproval : Bool) : Bool :=
  appearancePreserved && consultedBeforeApproval && planningApproval && filedAfterApproval
theorem controlZoneProcedureComplete : controlZoneRequirementsMet true true true true = true := rfl
example : controlZoneRequirementsMet true false true true = false := rfl
example : controlZoneRequirementsMet true true true false = false := rfl

end LocalLaw.«河南省».«信阳市».«信阳市红色资源保护条例»
