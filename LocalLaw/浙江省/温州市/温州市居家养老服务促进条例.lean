import Std

/- 《温州市居家养老服务促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
-/

namespace LocalLaw.«浙江省».«温州市».«温州市居家养老服务促进条例»

/- 原文
第十八条　市、县（市、区）人民政府建立养老服务需求评估制度，对居家老年人的家庭经济情况、身体状况、养老服务需求等进行评估。
县（市、区）民政部门会同乡镇人民政府、街道办事处，根据养老服务需求评估结果，确定居家养老基本公共服务对象名单及其照护等级、服务标准，并向社会公示。
-/

/- 第二款的评估结果与公示。根据评估确定对象名单及其照护等级和服务标准，并向社会公示 -/
def article18ListedSteps (assessmentUsed listSet careLevelSet serviceStandardSet published :
    Bool) : Bool :=
  assessmentUsed && listSet && careLevelSet && serviceStandardSet && published

theorem article18_publication_required :
    article18ListedSteps true true true true false = false := rfl

example : article18ListedSteps true true true true true = true := rfl
example : article18ListedSteps true true false true true = false := rfl

/- 原文
第三十三条　市、县（市、区）人民政府按照规定对居家养老服务机构给予相应建设补助。
县（市、区）人民政府对符合条件的居家养老服务机构给予日常运营补贴。
-/

/- 第二款日常运营补贴的对象。补贴对象须同时是居家养老服务机构且符合条件，具体条件作为输入 -/
def article33OperatingSubsidyRecipient (homeCareInstitution eligible : Bool) : Bool :=
  homeCareInstitution && eligible

theorem article33_eligibility_required (homeCareInstitution : Bool) :
    article33OperatingSubsidyRecipient homeCareInstitution false = false := by
  cases homeCareInstitution <;> rfl

example : article33OperatingSubsidyRecipient true true = true := rfl
example : article33OperatingSubsidyRecipient false true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市居家养老服务促进条例»


/- 《温州市居家养老服务促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
-/

namespace LocalLaw.«浙江省».«温州市».«温州市居家养老服务促进条例».Extra34

/- 原文
第三十四条　居家养老服务设施用水、用电、用气等价格，按照居民生活类价格执行。
-/

/- 养老设施价格。居家养老服务设施水、电、气等价格按居民生活类执行。 -/
inductive UtilitySupply where
  | water | electricity | gas | otherSimilarSupply | unrelated
  deriving DecidableEq

def residentialTariffRequired (homeCareFacility : Bool) (supply : UtilitySupply) : Bool :=
  homeCareFacility && (supply != .unrelated)

theorem homeCareUtilityTariffs :
    residentialTariffRequired true .water = true ∧
    residentialTariffRequired true .electricity = true ∧
    residentialTariffRequired true .gas = true := by decide

example : residentialTariffRequired true .gas = true := by decide
example : residentialTariffRequired false .gas = false := by decide
example : residentialTariffRequired true .unrelated = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市居家养老服务促进条例».Extra34
