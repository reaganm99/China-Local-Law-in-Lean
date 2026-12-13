import Std

/- 《商丘市文明行为促进条例》
商丘市人民代表大会常务委员会 · 索引公布日 2022-11-15，施行日 2022-11-15
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市文明行为促进条例»

/- 原文
第四条　文明行为促进工作在党委统一领导下，坚持倡导、鼓励、教育相结合的原则，构建政府主导、部门推进、社会共建、全民参与的工作机制。
-/

/- 文明行为促进工作机制。工作在党委统一领导下进行，原则结合倡导、鼓励、教育，机制包括政府主导、部门推进、社会共建和全民参与。 -/
def promotionFramework (partyLeadership advocacy encouragement education governmentLead departmentAction socialCollaboration publicParticipation : Bool) : Bool :=
  partyLeadership && advocacy && encouragement && education && governmentLead &&
    departmentAction && socialCollaboration && publicParticipation

theorem noUnifiedLeadership (a b c d e f g : Bool) :
    promotionFramework false a b c d e f g = false := rfl

example : promotionFramework true true true true true true true true = true := rfl
example : promotionFramework true true true true true true true false = false := rfl

/- 原文
第八条　公民应当弘扬社会正能量，争做助人为乐、诚实守信、见义勇为、敬业奉献、孝老爱亲的"商丘好人"。
-/

/- 商丘好人倡导。将助人为乐、诚实守信、见义勇为、敬业奉献和孝老爱亲列为公民应当弘扬的行为取向。 -/
inductive CivicTrait where
  | helpfulness | honesty | courage | dedication | careForFamily | personalFame

def encouragedTrait : CivicTrait → Bool
  | .helpfulness | .honesty | .courage | .dedication | .careForFamily => true
  | .personalFame => false

theorem honestyIsEncouraged : encouragedTrait .honesty = true := rfl

example : encouragedTrait .careForFamily = true := rfl
example : encouragedTrait .personalFame = false := rfl

/- 原文
第三十七条　违反本条例规定应当受到罚款处罚的行为人，自愿向行政执法部门申请参加与文明行为促进工作相关的社会服务的，可以从轻、减轻或者免予罚款。
-/

/- 罚款裁量的申请条件。应受罚款者自愿向行政执法部门申请参与相关社会服务的，行政执法部门可以从轻、减轻或者免予罚款。 -/
def mayAdjustFine (liable voluntary appliedToEnforcer relevantService : Bool) : Bool :=
  liable && voluntary && appliedToEnforcer && relevantService

theorem voluntaryApplicationRequired (applied related : Bool) :
    mayAdjustFine true false applied related = false := rfl

example : mayAdjustFine true true true true = true := rfl
example : mayAdjustFine true true true false = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘市文明行为促进条例»
