import Std

/- 《梅州市客家围龙屋保护条例》
梅州市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2021-10-15
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市客家围龙屋保护条例»

/- 原文
第十一条　市人民政府应当建立客家围龙屋保护名录，将客家围龙屋分为以下三个类别按程序确定后列入保护名录：
（一）第一类客家围龙屋：已公布为不可移动文物的客家围龙屋，包括已核定公布为各级文物保护单位的客家围龙屋和尚未核定公布为文物保护单位的不可移动文物的客家围龙屋；
（二）第二类客家围龙屋：已确定公布为历史建筑的客家围龙屋；
（三）第三类客家围龙屋：除第一类客家围龙屋和第二类客家围龙屋外，历史、艺术、科学、文化和社会价值较高的客家围龙屋。
-/

/- 第三项名录类别。第一类或第二类均排除第三类。 -/
def thirdClass (first second highValue : Bool) : Bool :=
  !first && !second && highValue

theorem thirdClassRule (second highValue : Bool) : thirdClass true second highValue = false := by
  simp [thirdClass]

example : thirdClass false false true = true := by decide
example : thirdClass true false true = false := by decide

/- 原文
第十三条　除第一类客家围龙屋和第二类客家围龙屋外，其他客家围龙屋符合以下情形之一，并经所在地县级人民政府住房城乡建设主管部门会同同级文物主管部门组织专家论证后，可以由客家围龙屋所在地县级人民政府确定为第三类客家围龙屋：
（一）具有比较鲜明的地方特点，现状保存较好，整体建筑完好程度在百分之七十以上，具有可供研究欣赏的各种雕刻、装修、楹联、彩画；
（二）与其他客家历史文化有关的价值较高的客家围龙屋。
-/

/- 第一项认定路径。第一项认定路径要求建筑完好度至少百分之七十，并完成专家论证。 -/
def firstDesignationRoute (first second localCharacter wellPreserved appreciableDecor expertReview : Bool) (intactPercent : Nat) : Bool :=
  !first && !second && localCharacter && wellPreserved && appreciableDecor && expertReview && decide (70 ≤ intactPercent)

theorem firstDesignationRouteRule (first second localCharacter wellPreserved appreciableDecor : Bool) (percent : Nat) : firstDesignationRoute first second localCharacter wellPreserved appreciableDecor false percent = false := by
  simp [firstDesignationRoute]

example : firstDesignationRoute false false true true true true 70 = true := by decide
example : firstDesignationRoute false false true true true true 69 = false := by decide

/- 原文
第十五条　客家围龙屋所有权人认为有保护价值的，或者其他单位和个人发现有保护价值的客家围龙屋，可以向有关部门提出确定客家围龙屋类别和列入保护名录的建议，并提供相关依据。
-/

/- 建议列入名录的条件。所有权人认为有保护价值或者其他主体发现有保护价值时，可提出有依据的类别及列名建议。 -/
def listingSuggestion (ownerAssessment otherDiscovery evidence : Bool) : Bool :=
  (ownerAssessment || otherDiscovery) && evidence

theorem listingSuggestionRule (assessment discovery : Bool) : listingSuggestion assessment discovery false = false := by
  simp [listingSuggestion]

example : listingSuggestion false true true = true := by decide
example : listingSuggestion true false false = false := by decide

/- 原文
第二十五条　列入保护名录的非国有客家围龙屋由所有权人负责维护和修缮，所有权人、使用权人、管理人另有约定的，从其约定；所有权不明的，由县级人民政府负责。
列入保护名录的客家围龙屋有损毁危险，所有权人不具备修缮能力的，当地人民政府应当给予帮助；具备修缮能力而拒不依法履行修缮义务的，市、县级人民政府可以进行抢救修缮，所需费用由所有权人承担。
镇人民政府、街道办事处应当根据保护规划，将客家围龙屋的保护使用要求及权利义务书面告知所有权人或者使用权人、管理人。
所有权人可以通过推选的方式成立客家围龙屋管理小组，也可以委托物业服务企业或者其他管理人进行管理。客家围龙屋管理小组或者委托的物业服务企业和其他管理人应当加强对客家围龙屋的用电、用气、用火管理，保持环境清洁，定期巡查了解情况，并做好防盗工作。
-/

/- 第二款抢救修缮。列入名录且有损毁危险的房屋，所有权人有修缮能力但拒绝依法修缮时，市县政府可抢救修缮。 -/
def rescueRepair (listed endangered able refuses : Bool) : Bool :=
  listed && endangered && able && refuses

theorem rescueRepairRule (listed endangered refuses : Bool) : rescueRepair listed endangered false refuses = false := by
  simp [rescueRepair]

example : rescueRepair true true true true = true := by decide
example : rescueRepair true true false true = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市客家围龙屋保护条例»


/- 《梅州市客家围龙屋保护条例》
梅州市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2021-10-15
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市客家围龙屋保护条例».Extra33

/- 原文
第三十三条　鼓励具备保护发展能力的企业、社会组织和个人与客家围龙屋所有权人签订合作协议，自愿出资对客家围龙屋依法进行保护管理、合理利用。
-/

/- 客家围龙屋的自愿合作。鼓励具备保护发展能力的企业、社会组织和个人同所有权人签订合作协议，自愿出资并依法保护管理、合理利用。 -/
inductive HeritagePartner where
  | enterprise | socialOrganization | individual | other

def cooperationEncouraged (partner : HeritagePartner)
    (capable ownerAgreement voluntaryFunding lawfulProtectionManagement reasonableUse : Bool) : Bool :=
  match partner with
  | .enterprise | .socialOrganization | .individual =>
    capable && ownerAgreement && voluntaryFunding && lawfulProtectionManagement && reasonableUse
  | .other => false

theorem qualifiedIndividualCooperation :
    cooperationEncouraged .individual true true true true true = true := by decide

example : cooperationEncouraged .enterprise true true true true true = true := by decide
example : cooperationEncouraged .socialOrganization true false true true true = false := by decide

/- 原文
第四十三条　本市行政区域内除客家围龙屋外，对已公布为不可移动文物的其他古民居，适用本条例第一类客家围龙屋保护的规定，对已确定公布为历史建筑的其他古民居，适用本条例第二类客家围龙屋保护的规定。
-/

/- 其他古民居的参照保护。本市区域内其他古民居分别依已公布为不可移动文物及已确定公布为历史建筑的状态适用相应保护规定。 -/
def otherDwellingProtections (withinCity otherOldDwelling
    publishedImmovableRelic publishedHistoricBuilding : Bool) : Bool × Bool :=
  (withinCity && otherOldDwelling && publishedImmovableRelic,
    withinCity && otherOldDwelling && publishedHistoricBuilding)

theorem separatePublishedStatuses :
    otherDwellingProtections true true true true = (true, true) := rfl

example : otherDwellingProtections true true true false = (true, false) := rfl
example : otherDwellingProtections true true false true = (false, true) := rfl
example : otherDwellingProtections false true true true = (false, false) := rfl

end LocalLaw.«广东省».«梅州市».«梅州市客家围龙屋保护条例».Extra33
