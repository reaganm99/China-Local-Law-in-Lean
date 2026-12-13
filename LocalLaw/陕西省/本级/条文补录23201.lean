import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第六条（节选）　个体工商户和私营企业的合法权益和正当生产经营活动受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_2b3f3302ce0d_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2b3f3302ce0d_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2b3f3302ce0d_6 × String) :=
  if sameMatter && applies "个体工商户和私营企业的合法权益和正当生产经营活动" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_2b3f3302ce0d_6 (s : String → Bool) (linked excepted : Bool) :
    check_2b3f3302ce0d_6 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "个体工商户和私营企业的合法权益和正当生产经营活动" = true ∧ excepted = false := by
  simp [check_2b3f3302ce0d_6, and_assoc]
example : check_2b3f3302ce0d_6 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_2b3f3302ce0d_6 (fun _ => true) true true = none := rfl
example : check_2b3f3302ce0d_6 (fun _ => false) true false = none := rfl
example : check_2b3f3302ce0d_6 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
