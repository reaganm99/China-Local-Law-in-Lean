import Std

/- 《上海市文物保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2014-06-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
-/

namespace LocalLaw.«上海市».«上海市文物保护条例»

/- 原文
第二十二条　非国有不可移动文物由其所有人负责修缮、保养。所有人对不可移动文物进行修缮、保养的，可以向市或者区、县文物行政管理部门申请经费补助。
非国有不可移动文物有损毁危险，所有人不具备修缮能力的，经市或者区、县文物行政管理部门组织专家评估确需抢救性修缮的，市或者区、县文物行政管理部门应当实施抢救性修缮。所有人具备修缮能力而拒不履行修缮义务的，市或者区、县文物行政管理部门可以给予抢救性修缮，所需费用由所有人负担。
-/

/- 非国有不可移动文物的强制抢救性修缮。文物有损毁危险、所有人无修缮能力，且经市或区县文物行政管理部门组织专家评估确需抢救性修缮时，该部门应实施抢救性修缮。 -/
def mandatoryRescue (atRisk ownerCanRepair expertFinding : Bool) : Bool :=
  atRisk && !ownerCanRepair && expertFinding

theorem noRequiredRescueWithoutExpertFinding (atRisk ownerCanRepair : Bool) :
    mandatoryRescue atRisk ownerCanRepair false = false := by
  simp [mandatoryRescue]

example : mandatoryRescue true false true = true := by decide
example : mandatoryRescue true true true = false := by decide

end LocalLaw.«上海市».«上海市文物保护条例»


/- 《上海市文物保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2014-06-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
-/

namespace LocalLaw.«上海市».«本级».«上海市文物保护条例».Extra25

/- 原文
第二十五条　水下文物保护区范围内，不得进行危及水下文物安全的捕捞、爆破、钻探、挖掘、养殖等活动。
-/

/- 区域和行政禁令。水下文物保护区禁止危及文物安全的列举活动。 -/
def underwaterHeritageRestriction25 (underwaterProtectionArea coveredActivity endangersHeritage : Bool) : Bool := underwaterProtectionArea && coveredActivity && endangersHeritage
theorem underwaterHeritageRestriction25Positive : underwaterHeritageRestriction25 true true true = true := rfl
example : underwaterHeritageRestriction25 true true true = true := rfl
example : underwaterHeritageRestriction25 false true true = false := rfl

/- 原文
第三十三条　文物、工商等相关行政管理部门依法对文物经营活动实施监督检查，对未经批准开展的文物经营行为进行查处，对收购、销售、拍卖国家禁止买卖的文物的行为进行处罚。
-/

/- 全文。主管机关查处未经批准经营及国家禁止买卖的文物交易。 -/
def culturalPropertyEnforcement33 (competentAgency unauthorizedTrade stateProhibitedSale lawfulProcedure : Bool) : Bool := competentAgency && (unauthorizedTrade || stateProhibitedSale) && lawfulProcedure
theorem culturalPropertyEnforcement33Positive : culturalPropertyEnforcement33 true false true true = true := rfl
example : culturalPropertyEnforcement33 true false true true = true := rfl
example : culturalPropertyEnforcement33 true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市文物保护条例».Extra25
