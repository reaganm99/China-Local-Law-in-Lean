import Std

/- 《辽宁省就业促进条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612862ca1421d6
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省就业促进条例»

/- 原文
第六条　工会、共青团、妇联、残联以及其他社会组织，协助人民政府开展促进就业工作，组织职业培训、职业介绍、就业见习、劳务对接等就业服务，引导劳动者树立正确就业观念，鼓励和帮助劳动者实现就业和自主创业，依法维护劳动者的劳动权利。
-/

/- 列举组织及服务事项。工会、共青团、妇联、残联和其他社会组织协助政府组织就业服务 -/
inductive EmploymentBody where
  | union | youthLeague | womensFederation | disabledFederation | otherSocialOrganization | outside
  deriving DecidableEq

inductive EmploymentService where
  | training | placement | internship | laborMatching | other
  deriving DecidableEq

def article6EnumeratedAssistance (body : EmploymentBody) (service : EmploymentService) : Prop :=
  body ≠ .outside ∧ service ≠ .other

theorem article6EnumeratedEmploymentService (body : EmploymentBody) (service : EmploymentService)
    (hBody : body ≠ .outside) (hService : service ≠ .other) :
    article6EnumeratedAssistance body service := ⟨hBody, hService⟩

example : article6EnumeratedAssistance .womensFederation .internship := by
  unfold article6EnumeratedAssistance
  decide

example : ¬ article6EnumeratedAssistance .outside .training := by
  unfold article6EnumeratedAssistance
  decide

/- 原文
第三十七条　违反本条例规定，由人力资源社会保障等有关行政部门按照《中华人民共和国就业促进法》等相关法律、法规的规定予以处罚。
-/

/- 行政处罚依据。对违反本条例的行为，由有权行政部门依适用法律、法规规定处罚 -/
def article37PenaltyConditionsMet (violation competent statutoryBasis : Bool) : Bool :=
  violation && competent && statutoryBasis

theorem article37PenaltyConditions (violation competent statutoryBasis : Bool)
    (h : article37PenaltyConditionsMet violation competent statutoryBasis = true) :
    violation = true ∧ competent = true ∧ statutoryBasis = true := by
  cases violation <;> cases competent <;> cases statutoryBasis <;> simp_all [article37PenaltyConditionsMet]

example : article37PenaltyConditionsMet true true true = true := by decide
example : article37PenaltyConditionsMet true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省就业促进条例»
