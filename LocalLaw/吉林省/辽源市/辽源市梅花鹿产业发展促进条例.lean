import Std

/- 《辽源市梅花鹿产业发展促进条例》
辽源市人民代表大会常务委员会 · 索引公布日 2024-06-18，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市梅花鹿产业发展促进条例»

/- 原文
第三条　本条例所称东丰梅花鹿，是指收录在《国家畜禽遗传资源品种名录》中，具备特有生理遗传特征的东丰梅花鹿培育品种。
-/

/- 品种名录及特征条件。将名录收录和特有特征作为并列条件。 -/
def dongfengDeerCriteria (listed distinctive : Bool) : Bool := listed && distinctive

theorem dongfengDeerCriteriaRule : dongfengDeerCriteria false true = false := rfl

example : dongfengDeerCriteria true true = true := by decide
example : dongfengDeerCriteria false true = false := by decide

/- 原文
第十一条　在主要生态功能区、幼龄林地、未成林造林地以及封山禁牧区以外，可以利用林下土地资源适度开展梅花鹿养殖，但不得改变地表形态、林地用途，不得影响林木正常生长。
-/

/- 林下养殖的区位和林地保护。林下适度养殖须位于排除区外且保持地表形态、林地用途及林木正常生长。 -/
def forestUseConditions (outside moderate surface use trees : Bool) : Bool := outside && moderate && surface && use && trees

theorem forestUseConditionsRule (a b c d : Bool) : forestUseConditions a b c false d = false := by cases d <;> simp [forestUseConditions]

example : forestUseConditions true true true true true = true := by decide
example : forestUseConditions true true true false true = false := by decide

/- 原文
第十七条　未经检验、检疫或者经检验、检疫不合格的梅花鹿产品不得销售。
-/

/- 销售前检验检疫要求。以检验合格、检疫合格表示相应手续和结果均满足。 -/
def marketGate (inspectionPassed quarantinePassed : Bool) : Bool := inspectionPassed && quarantinePassed

theorem marketGateRule (i : Bool) : marketGate i false = false := by simp [marketGate]

example : marketGate true true = true := by decide
example : marketGate true false = false := by decide

/- 原文
第二十八条　加强资源整合，突出东丰梅花鹿特色文化，开发东丰梅花鹿标志文化旅游纪念品、精装梅花鹿产品、精品文化旅游线路。
-/

/- 地方特色旅游开发事项。列示原文点名的三类开发对象。 -/
def namedTourismItem (souvenir packagedProduct route : Bool) : Bool := souvenir || packagedProduct || route

theorem namedTourismItemRule (s p : Bool) : namedTourismItem s p true = true := by simp [namedTourismItem]

example : namedTourismItem false false true = true := by decide
example : namedTourismItem false false false = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市梅花鹿产业发展促进条例»


/- 《辽源市梅花鹿产业发展促进条例》
辽源市人民代表大会常务委员会 · 索引公布日 2024-06-18，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市梅花鹿产业发展促进条例».Extra8

/- 原文
第八条　支持建立东丰梅花鹿种质资源保护基地。支持梅花鹿基因库、种公鹿站、遗传资源保种场、核心育种场和净化场建设，提高梅花鹿良种纯度及种用生产性能。
-/

/- 支持对象。本条支持建立东丰保护基地并支持五类明列设施建设；模型核对支持范围。 -/
inductive DeerProject where
  | dongfengProtectionBase | geneticResourceBank | studStation | conservationFarm
  | coreBreedingFarm | purificationFarm | other
  deriving DecidableEq
def deerFacilityEligibleForSupport (project : DeerProject) : Bool := project != .other
theorem deerResourceFacilitySupportIff (project : DeerProject) :
    deerFacilityEligibleForSupport project = true ↔ project ≠ .other := by
  cases project <;> decide
example : deerFacilityEligibleForSupport .dongfengProtectionBase = true := by decide
example : deerFacilityEligibleForSupport .other = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市梅花鹿产业发展促进条例».Extra8
