import Std

/- 《乌海市地下水保护条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例»

/- 原文
第十六条　禁止利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒有害污染物的废水、含病原体的污水和其他废弃物。
-/

/- 含有毒有害污染物废水支路。以借助沟渠、坑塘等输送或贮存该类废水且相应设施未采取防渗漏措施为禁止条件 -/
def wastewaterConductBarred
    (coveredFacility containsToxicPollutants conveys stores hasSeepageControl : Bool) : Bool :=
  coveredFacility && containsToxicPollutants && (conveys || stores) && !hasSeepageControl

theorem coveredWastewaterConduct (conveys stores : Bool) :
    wastewaterConductBarred true true conveys stores false = (conveys || stores) ∧
    wastewaterConductBarred true true conveys stores true = false := by
  cases conveys <;> cases stores <;> decide

example : wastewaterConductBarred true true false true false = true := by decide
example : wastewaterConductBarred true true true false true = false := by decide

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 具体处罚规定的转致。行为违反本条例，且生态环境法典或有关法律、法规已有具体处罚规定时，从其规定 -/
def followSpecificPenalty
    (violatesOrdinance codeSpecifiesPenalty otherLawSpecifiesPenalty : Bool) : Bool :=
  violatesOrdinance && (codeSpecifiesPenalty || otherLawSpecifiesPenalty)

theorem specificPenaltySources (codeRule otherRule : Bool) :
    followSpecificPenalty true codeRule otherRule = (codeRule || otherRule) ∧
    followSpecificPenalty false codeRule otherRule = false := by
  cases codeRule <;> cases otherRule <;> decide

example : followSpecificPenalty true false true = true := by decide
example : followSpecificPenalty false true true = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例»


/- 《乌海市地下水保护条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例».Extra15

/- 原文
第十五条　禁止通过渗井、渗坑、天然裂隙、溶洞或者国家禁止的其他方式排放放射性废液。
-/

/- 以法规规定的方式排放放射性废液。对本条列举以及国家禁止的其他排放方式，禁止以该方式排放放射性废液。 -/
def dischargeProhibited
    (radioactiveWastewater listedMethod nationallyProhibitedMethod : Bool) : Bool :=
  radioactiveWastewater && (listedMethod || nationallyProhibitedMethod)

theorem nationalProhibitionSuffices :
    dischargeProhibited true false true = true := rfl

example : dischargeProhibited true true false = true := rfl
example : dischargeProhibited false true true = false := rfl

/- 原文
第二十三条　饮用水水源一级保护区周边应当设置隔离防护设施，实行封闭式管理。
取水口和一级保护区应当安装视频监控系统，并实现与供水单位、水行政、生态环境、公安等部门联网。
-/

/- 饮用水水源一级保护区的封闭管理。一级保护区实行封闭式管理。本模型限于管理义务。 -/
inductive WaterZone where
  | primary | secondary | other
  deriving DecidableEq

def closedManagementRequired (zone : WaterZone) : Bool :=
  match zone with
  | .primary => true
  | _ => false

theorem primaryZoneRequiresClosedManagement :
    closedManagementRequired .primary = true := rfl

example : closedManagementRequired .primary ≠ false := by decide
example : closedManagementRequired .secondary = false := rfl

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例».Extra15
