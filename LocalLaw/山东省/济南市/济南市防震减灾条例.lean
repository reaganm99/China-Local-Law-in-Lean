import Std

/- 《济南市防震减灾条例》
济南市人民代表大会常务委员会 · 索引公布日 2011-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
-/

namespace LocalLaw.«山东省».«济南市».«济南市防震减灾条例»

/- 原文
第一条　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》、《山东省防震减灾条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。档案正文列出防减震灾、生命财产安全和可持续发展目的。 -/
def coversPurposes (disaster lifeProperty sustainability : Bool) : Bool :=
  disaster && lifeProperty && sustainability
theorem purposeNeedsSustainability : coversPurposes true true false = false := by decide
example : coversPurposes true true true = true := by decide
example : coversPurposes true false true = false := by decide

/- 原文
第九条　全市地震监测台网由市地震监测台网、县（市、区）地震监测台网组成。
专用地震监测台网和有关单位、个人建设的强震动监测设施等社会地震监测台站（点）是全市地震监测台网的补充。
-/

/- 台网组成。市与县级台网构成全市台网。 -/
inductive NetworkKind where
  | municipal | county | social
def isConstituent : NetworkKind → Bool
  | .municipal | .county => true
  | .social => false
theorem socialStationIsSupplement : isConstituent .social = false := by decide
example : isConstituent .municipal = true := by decide
example : isConstituent .social = false := by decide

/- 原文
第十条　全市地震监测台网实行统一规划，分级、分类建设和管理，其建设、改造资金和运行经费列入本级财政预算，日常管理由本级地震工作主管部门负责。
-/

/- 经费预算。建设、改造及运行经费均列入本级财政预算。 -/
def budgetCoversNetwork (construction renovation operation : Bool) : Bool :=
  construction && renovation && operation
theorem operatingBudgetRequired : budgetCoversNetwork true true false = false := by decide
example : budgetCoversNetwork true true true = true := by decide
example : budgetCoversNetwork false true true = false := by decide

/- 原文
第十九条　地震灾害预防包括工程性防御措施和非工程性防御措施。
-/

/- 预防措施类型。工程性和非工程性防御措施均属地震灾害预防。 -/
inductive MeasureKind where
  | engineeringDefense | nonEngineeringDefense | postDisasterRecovery
def isPrevention : MeasureKind → Bool
  | .engineeringDefense | .nonEngineeringDefense => true
  | .postDisasterRecovery => false
theorem nonEngineeringDefenseIncluded : isPrevention .nonEngineeringDefense = true := by decide
example : isPrevention .engineeringDefense = true := by decide
example : isPrevention .postDisasterRecovery = false := by decide

end LocalLaw.«山东省».«济南市».«济南市防震减灾条例»
