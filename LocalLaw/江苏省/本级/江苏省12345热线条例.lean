import Std

/- 《江苏省12345热线条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
-/

namespace LocalLaw.«江苏省».«本级».«江苏省12345热线条例»

/- 原文
第七条　诉求人为了维护自身、他人合法权益或者公共利益，可以就本省行政区域内经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的非紧急诉求事项，通过12345热线提出诉求。
诉求事项应当符合法律、法规规定，不得违背公序良俗，不得涉及获取国家秘密、工作秘密、商业秘密、个人隐私、个人信息。
-/

/- 热线诉求提出条件。维护法定利益的省内非紧急诉求须符合法律法规与公序良俗，且不得涉及获取条文列明的秘密、隐私和个人信息。 -/
def hotlineRequestEligible (protectsInterests inProvince nonUrgent lawful
    respectsPublicOrder seeksProtectedInformation : Bool) : Prop :=
  protectsInterests = true ∧ inProvince = true ∧ nonUrgent = true ∧ lawful = true ∧
    respectsPublicOrder = true ∧ seeksProtectedInformation = false

theorem protectedInformationBlocksRequest (protectsInterests inProvince nonUrgent lawful
    respectsPublicOrder : Bool) :
    ¬ hotlineRequestEligible protectsInterests inProvince nonUrgent lawful respectsPublicOrder true :=
  fun eligible => Bool.noConfusion eligible.2.2.2.2.2

example : hotlineRequestEligible true true true true true false := by
  unfold hotlineRequestEligible
  decide
example : ¬ hotlineRequestEligible true true false true true false := by
  unfold hotlineRequestEligible
  decide

/- 原文
第十三条　法律、法规、部门规章以及国家有关规定对诉求事项办理程序已有规定的，依照其规定执行；没有规定的，承办单位应当按照本单位诉求事项办理流程，及时了解诉求事项具体情况，听取诉求人意见，依法办理诉求事项。
诉求事项涉及多个承办单位的，主要承办单位应当牵头协调办理，其他承办单位应当配合。
-/

/- 诉求办理程序与多单位协作。已有规定时适用所规定的程序，未有规定时按本单位流程依法办理。多个承办单位涉及同一诉求时，主要单位牵头，其他单位配合。 -/
def hotlineHandlingCompliant (hasPrescribedProcedure followsPrescribedProcedure
    followsUnitProcedure multipleUnits leadCoordinates othersCooperate : Bool) : Prop :=
  (if hasPrescribedProcedure then followsPrescribedProcedure = true
   else followsUnitProcedure = true) ∧
  (multipleUnits = true → leadCoordinates = true ∧ othersCooperate = true)

theorem jointHandlingRequiresLeadAndCooperation
    (hasPrescribedProcedure followsPrescribedProcedure followsUnitProcedure
      leadCoordinates othersCooperate : Bool)
    (compliant : hotlineHandlingCompliant hasPrescribedProcedure followsPrescribedProcedure
      followsUnitProcedure true leadCoordinates othersCooperate) :
    leadCoordinates = true ∧ othersCooperate = true :=
  compliant.2 rfl

example : hotlineHandlingCompliant true true false true true true := by
  unfold hotlineHandlingCompliant
  decide
example : ¬ hotlineHandlingCompliant false false true true true false := by
  unfold hotlineHandlingCompliant
  decide

end LocalLaw.«江苏省».«本级».«江苏省12345热线条例»
