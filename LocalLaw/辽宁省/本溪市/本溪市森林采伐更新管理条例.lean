import Std

/- 《本溪市森林采伐更新管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2026-03-01，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市森林采伐更新管理条例»

/- 原文
第九条　申请林木采伐许可证，除应当提交申请采伐林木的所有权证书或者使用权证书、其它林木权属证明外，还应当按照下列规定提交其他有关证明文件：
（一）国有林业企业事业单位还应当提交采伐区调查设计文件和上年度采伐更新验收证明；
（二）其他单位还应当提交包括采伐林木的目的、地点、林种、林况、面积、蓄积量、方式和更新措施等内容的文件；
（三）个人还应当提交包括采伐林木的地点、面积、树种、株数、蓄积量、更新时间等内容的文件。
-/

/- 林木采伐许可证的申请材料。权属证明与对应申请人类别的附加材料均须提交。附加材料的输入表示原文要求的成套文件或内容具备。 -/
inductive HarvestApplicant where
  | stateForestryEntity
  | otherEntity
  | individual

def harvestApplicationDocumentsComplete (applicant : HarvestApplicant)
    (ownershipCertificate useCertificate otherTitleProof surveyAndDesign priorAcceptance
      otherEntityFile individualFile : Bool) : Bool :=
  (ownershipCertificate || useCertificate || otherTitleProof) &&
    (match applicant with
    | .stateForestryEntity => surveyAndDesign && priorAcceptance
    | .otherEntity => otherEntityFile
    | .individual => individualFile)

theorem stateForestryApplicationNeedsPriorAcceptance
    (ownershipCertificate useCertificate otherTitleProof surveyAndDesign otherEntityFile individualFile : Bool) :
    harvestApplicationDocumentsComplete .stateForestryEntity
      ownershipCertificate useCertificate otherTitleProof surveyAndDesign false otherEntityFile individualFile =
      false := by
  simp [harvestApplicationDocumentsComplete]

example : harvestApplicationDocumentsComplete .individual false true false false false false true = true := by decide
example : harvestApplicationDocumentsComplete .otherEntity false false false false false true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市森林采伐更新管理条例»


/- 《本溪市森林采伐更新管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2026-03-01，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市森林采伐更新管理条例».Extra17

/- 原文
第十七条　采伐林木的单位和个人，应当按照优先发展人工更新，人工更新、人工促进天然更新、天然更新相结合原则，在采伐后的当年或者次年内必须完成更新造林任务。
-/

/- 更新原则和期限。采伐单位和个人须于采伐当年或次年完成更新，更新遵循人工优先与三种方式相结合的原则。 -/
def withinRegenerationWindow (harvestYear completionYear : Nat) : Bool :=
  completionYear == harvestYear || completionYear == harvestYear + 1

def meetsRegenerationRequirement
    (harvestYear completionYear : Nat) (artificialPriority combinedMethods : Bool) : Bool :=
  withinRegenerationWindow harvestYear completionYear && artificialPriority && combinedMethods

theorem followingYearMeetsDeadline (harvestYear : Nat) :
    withinRegenerationWindow harvestYear (harvestYear + 1) = true := by
  simp [withinRegenerationWindow]

example : meetsRegenerationRequirement 2026 2026 true true = true := rfl
example : meetsRegenerationRequirement 2026 2028 true true = false := rfl
example : meetsRegenerationRequirement 2026 2027 false true = false := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪市森林采伐更新管理条例».Extra17
