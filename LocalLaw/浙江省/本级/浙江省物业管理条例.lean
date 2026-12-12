import Std

/- 《浙江省物业管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-26
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
-/

namespace LocalLaw.«浙江省».«本级».«浙江省物业管理条例»

/- 原文
第二十条　建设单位应当在取得商品房预售证前选聘物业服务人，对物业进行前期管理。
提倡建设单位按照房地产开发与物业管理相分离的原则，通过招标投标方式选聘物业服务人。
住宅物业的建设单位应当通过招标投标方式选聘物业服务人。但是，投标人少于三个或者物业管理区域的建筑面积较小的，经所在地县（市、区）物业主管部门同意，建设单位可以采取协议方式选聘物业服务人。
前款规定的物业管理区域的建筑面积标准由市、县人民政府具体规定。
-/

/- 住宅物业前期管理的协议选聘。投标人不足三家或建筑面积较小，并取得所在地县级物业主管部门同意，建设单位才可采用协议方式 -/
def residentialAgreementSelection (bidders : Nat) (smallUnderLocalStandard countyApproval : Bool) :
    Prop :=
  (bidders < 3 ∨ smallUnderLocalStandard = true) ∧ countyApproval = true

theorem threeBiddersRequireSmallArea (smallUnderLocalStandard : Bool) :
    residentialAgreementSelection 3 smallUnderLocalStandard true ↔
      smallUnderLocalStandard = true := by
  cases smallUnderLocalStandard <;> unfold residentialAgreementSelection <;> decide

example : residentialAgreementSelection 2 false true := by
  unfold residentialAgreementSelection
  decide
example : ¬ residentialAgreementSelection 1 true false := by
  unfold residentialAgreementSelection
  decide

/- 原文
第四十七条　利用物业共用部位、共用设施设备进行经营活动的，在征得相关业主、业主大会、物业服务人同意后，方可向有关部门申请办理审批手续。业主所得收益可以按照业主大会决定用于补充专项维修资金或者物业管理方面的其他需要。
-/

/- 就利用物业共用部位或设施设备经营申请审批。必须先同时征得相关业主、业主大会和物业服务人同意 -/
def canApplyForCommonPropertyBusinessApproval
    (affectedOwners ownersAssembly propertyServiceProvider : Bool) : Bool :=
  affectedOwners && ownersAssembly && propertyServiceProvider

theorem noApplicationWithoutAffectedOwners (ownersAssembly propertyServiceProvider : Bool) :
    canApplyForCommonPropertyBusinessApproval false ownersAssembly propertyServiceProvider = false :=
  rfl

example : canApplyForCommonPropertyBusinessApproval true true true = true := by decide
example : canApplyForCommonPropertyBusinessApproval true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省物业管理条例»
