import Std

/- 《甘南藏族自治州住宅物业管理条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2024-06-20，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州住宅物业管理条例»

/- 原文
第九条　商品房预（销）售前、保障性住房及各类政策性安置住房分配入住前，建设单位应当公开招标选聘前期物业服务人，签订前期物业服务合同，并约定服务期限；合同约定的服务期限未满，但业主委员会与物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
-/

/- 前期物业服务合同提前终止。约定期限未满且业主委员会签订的物业服务合同已经生效时，前期合同终止。 -/
def earlyTermination (termUnexpired successorContractEffective : Bool) : Bool :=
  termUnexpired && successorContractEffective

theorem earlyTermination_requiresEffectiveContract (unexpired : Bool) :
    earlyTermination unexpired false = false := by cases unexpired <;> rfl

example : earlyTermination true true = true := by decide
example : earlyTermination true false = false := by decide

/- 原文
第十六条　业主大会可以决定采用招投标或者协议的方式选聘物业服务人。
业主大会决定采用招投标方式选聘物业服务人的，由业主委员会依照有关法律法规的规定组织招投标。
业主大会决定采用协议方式选聘物业服务人的，业主委员会应当将两家以上备选物业服务人的基本情况、拟签订的物业服务合同主要内容在物业管理区域内显著位置公示后，提请业主大会决定。
-/

/- 协议选聘物业服务人的公示程序。提请业主大会决定前，应在管理区域显著位置公示至少两家备选服务人的基本情况和拟签合同主要内容。 -/
def negotiatedSelection (candidateCount : Nat)
    (publishedCandidateDetails publishedContractTerms prominentLocation beforeSubmission : Bool) : Bool :=
  decide (2 ≤ candidateCount) && publishedCandidateDetails && publishedContractTerms &&
    prominentLocation && beforeSubmission

theorem negotiatedSelection_rejectsOneCandidate (details terms location timing : Bool) :
    negotiatedSelection 1 details terms location timing = false := by rfl

example : negotiatedSelection 2 true true true true = true := by decide
example : negotiatedSelection 3 true true true false = false := by decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州住宅物业管理条例»
