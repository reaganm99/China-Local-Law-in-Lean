import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十五条（节选）　物业服务企业按照物业服务合同，对物业及其环境、秩序进行管理，提供相应服务，依照合同约定收取物业管理服务费，接受业主和业主委员会对履行物业服务合同情况的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_d020bc3e5b24_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d020bc3e5b24_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d020bc3e5b24_35 × String) :=
  if sameMatter && applies "物业服务企业按照物业服务合同，对物业及其环境、秩序进行管理，提供相应服务，依照合同约定收取物业管理服务费，" && !hasException then some (.oversight, "业主和业主委员会对履行物业服务合同情况的监督") else none
theorem rule_d020bc3e5b24_35 (s : String → Bool) (linked excepted : Bool) :
    check_d020bc3e5b24_35 s linked excepted = some (.oversight, "业主和业主委员会对履行物业服务合同情况的监督") ↔
    linked = true ∧ s "物业服务企业按照物业服务合同，对物业及其环境、秩序进行管理，提供相应服务，依照合同约定收取物业管理服务费，" = true ∧ excepted = false := by
  simp [check_d020bc3e5b24_35, and_assoc]
example : check_d020bc3e5b24_35 (fun _ => true) true false = some (.oversight, "业主和业主委员会对履行物业服务合同情况的监督") := rfl
example : check_d020bc3e5b24_35 (fun _ => true) true true = none := rfl
example : check_d020bc3e5b24_35 (fun _ => false) true false = none := rfl
example : check_d020bc3e5b24_35 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
