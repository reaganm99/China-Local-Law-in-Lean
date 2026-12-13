import Std

/- 《雅安市文明行为促进条例》
雅安市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市文明行为促进条例»

/- 原文
第四条　文明行为促进工作应当传承中华民族优秀传统文化、革命文化和社会主义先进文化，弘扬长征精神和抗震救灾精神，发扬"大熊猫文化"和"茶文化"等本土特色优秀文化，树立雅安文明形象。
-/

/- 文化传承与弘扬。规定传统文化、革命文化、社会主义先进文化和列明的精神及地方文化方向 -/
inductive CivilCultureTopic where
  | traditional | revolutionary | advancedSocialist | longMarch | disasterRelief
  | pandaCulture | teaCulture | unrelatedFiscalPolicy

def listedCultureTopic : CivilCultureTopic → Bool
  | .traditional | .revolutionary | .advancedSocialist | .longMarch | .disasterRelief
  | .pandaCulture | .teaCulture => true
  | .unrelatedFiscalPolicy => false

theorem teaCultureNamed : listedCultureTopic .teaCulture = true := rfl
example : listedCultureTopic .longMarch = true := rfl
example : listedCultureTopic .unrelatedFiscalPolicy = false := rfl

/- 原文
第十五条　有关主管部门应当公布举报、投诉的方式和途径，及时依法调查处理不文明行为，对举报人、投诉人的信息应当保密。
-/

/- 主管部门办理义务。应公开举报投诉方式和途径、及时依法调查处理并保密 -/
def complaintHandlingCompliant (channelsPublished handledPromptlyAndLawfully informationConfidential : Bool) : Bool :=
  channelsPublished && handledPromptlyAndLawfully && informationConfidential

theorem confidentialityRemainsRequired (published handled : Bool) :
    complaintHandlingCompliant published handled false = false := by
  cases published <;> cases handled <;> rfl
example : complaintHandlingCompliant true true true = true := rfl
example : complaintHandlingCompliant false true true = false := rfl

/- 原文
第三十条　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
-/

/- 既有处罚规定的援引。行为属于本条例规定的不文明行为且法律法规已有处罚规定时，从其规定 -/
def applyExistingPenaltyRule (conductCovered priorPenaltyEstablished : Bool) : Bool :=
  conductCovered && priorPenaltyEstablished

theorem existingPenaltyNeededForReferral (covered : Bool) :
    applyExistingPenaltyRule covered false = false := by
  cases covered <;> rfl
example : applyExistingPenaltyRule true true = true := rfl
example : applyExistingPenaltyRule false true = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市文明行为促进条例»


/- 《雅安市文明行为促进条例》
雅安市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市文明行为促进条例».Extra23

/- 原文
第二十三条　发挥国家工作人员、先进模范人物和社会公众人物等在文明行为促进工作中的表率作用。
-/

/- 全文。文明行为促进工作发挥所列三类人物的表率作用。 -/
def civilConductRoleModel23 (stateWorker exemplaryPerson publicFigure civilConductPromotion : Bool) : Bool := (stateWorker || exemplaryPerson || publicFigure) && civilConductPromotion
theorem civilConductRoleModel23Positive : civilConductRoleModel23 false true false true = true := rfl
example : civilConductRoleModel23 false true false true = true := rfl
example : civilConductRoleModel23 true true true false = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市文明行为促进条例».Extra23
