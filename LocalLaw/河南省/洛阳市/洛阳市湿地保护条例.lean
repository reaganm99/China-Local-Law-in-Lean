import Std

/- 《洛阳市湿地保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市湿地保护条例»

/- 原文
第二十四条　湿地修复按照自然恢复为主，自然恢复与人工修复相结合的原则，恢复湿地面积和湿地生态功能，提高湿地生态系统质量。
对破碎化严重或者功能退化的自然湿地采取修复措施，优先修复生态功能严重退化的重要湿地。
-/

/- 修复优先顺序。严重破碎或退化自然湿地应修复，其中重要且生态功能严重退化者优先。 -/
def wetlandPriority24 (naturalWetland importantWetland seriousFunctionalDecline : Bool) : Bool := naturalWetland && importantWetland && seriousFunctionalDecline
theorem wetlandPriority24Positive : wetlandPriority24 true true true = true := rfl
example : wetlandPriority24 true true true = true := rfl
example : wetlandPriority24 true false true = false := rfl

/- 原文
第三十八条　高新、伊滨（经开）、龙门等功能区管委会按照管理权限和职能，参照本条例规定，履行湿地的保护管理职责。
-/

/- 全文。所列功能区管委会依权限和职能参照履行湿地保护管理职责。 -/
def functionalZoneWetland38 (functionalZoneCommittee withinManagementPower wetlandProtection : Bool) : Bool := functionalZoneCommittee && withinManagementPower && wetlandProtection
theorem functionalZoneWetland38Positive : functionalZoneWetland38 true true true = true := rfl
example : functionalZoneWetland38 true true true = true := rfl
example : functionalZoneWetland38 true false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市湿地保护条例»
