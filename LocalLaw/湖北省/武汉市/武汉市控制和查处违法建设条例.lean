import Std

/- 《武汉市控制和查处违法建设条例》
武汉市人民代表大会常务委员会 · 索引公布日 2021-09-18，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市控制和查处违法建设条例»

/- 原文
第八条　城市管理执法部门、街道办事处、乡镇人民政府（以下统称为执法机关）按照各自职责查处违法建设。
-/

/- 全文。城管执法部门、街道办、乡镇政府按各自职责查处违法建设。 -/
def constructionEnforcement8 (cityManagementEnforcer streetOffice townshipGovernment assignedDuty unlawfulConstruction : Bool) : Bool := (cityManagementEnforcer || streetOffice || townshipGovernment) && assignedDuty && unlawfulConstruction
theorem constructionEnforcement8Positive : constructionEnforcement8 false true false true true = true := rfl
example : constructionEnforcement8 false true false true true = true := rfl
example : constructionEnforcement8 true false false false true = false := rfl

/- 原文
第三十四条　法律、法规对铁路线路安全保护区、城市桥下空间及桥梁隧道安全保护区、民用机场、军事管理区等区域内的违法建设查处另有规定的，从其规定。
-/

/- 全文。列举区域违法建设查处另有法律法规规定的，从其规定。 -/
def specialConstructionRule34 (specifiedProtectedArea unlawfulConstruction lawOrRegulation providesOtherProcedure : Bool) : Bool := specifiedProtectedArea && unlawfulConstruction && lawOrRegulation && providesOtherProcedure
theorem specialConstructionRule34Positive : specialConstructionRule34 true true true true = true := rfl
example : specialConstructionRule34 true true true true = true := rfl
example : specialConstructionRule34 true true true false = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市控制和查处违法建设条例»
