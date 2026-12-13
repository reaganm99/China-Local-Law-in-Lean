import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十九条（节选）　乡、民族乡、镇人民代表大会主席、副主席的工作受本级人民代表大会的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_d4a1151fe19d_39 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d4a1151fe19d_39 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d4a1151fe19d_39 × String) :=
  if sameMatter && applies "乡、民族乡、镇人民代表大会主席、副主席的工作" && !hasException then some (.oversight, "本级人民代表大会的监督") else none
theorem rule_d4a1151fe19d_39 (s : String → Bool) (linked excepted : Bool) :
    check_d4a1151fe19d_39 s linked excepted = some (.oversight, "本级人民代表大会的监督") ↔
    linked = true ∧ s "乡、民族乡、镇人民代表大会主席、副主席的工作" = true ∧ excepted = false := by
  simp [check_d4a1151fe19d_39, and_assoc]
example : check_d4a1151fe19d_39 (fun _ => true) true false = some (.oversight, "本级人民代表大会的监督") := rfl
example : check_d4a1151fe19d_39 (fun _ => true) true true = none := rfl
example : check_d4a1151fe19d_39 (fun _ => false) true false = none := rfl
example : check_d4a1151fe19d_39 (fun _ => true) false false = none := rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十三条（节选）　乡、民族乡、镇人民代表大会代表，在人民代表大会上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_d4a1151fe19d_43 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d4a1151fe19d_43 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d4a1151fe19d_43 × String) :=
  if sameMatter && applies "乡、民族乡、镇人民代表大会代表，在人民代表大会上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_d4a1151fe19d_43 (s : String → Bool) (linked excepted : Bool) :
    check_d4a1151fe19d_43 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "乡、民族乡、镇人民代表大会代表，在人民代表大会上的发言和表决，" = true ∧ excepted = false := by
  simp [check_d4a1151fe19d_43, and_assoc]
example : check_d4a1151fe19d_43 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_d4a1151fe19d_43 (fun _ => true) true true = none := rfl
example : check_d4a1151fe19d_43 (fun _ => false) true false = none := rfl
example : check_d4a1151fe19d_43 (fun _ => true) false false = none := rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十九条（节选）　县级以上红十字会履行职责等情况，依法接受人民政府的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_bedbd3cbe742_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_bedbd3cbe742_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_bedbd3cbe742_19 × String) :=
  if sameMatter && applies "县级以上红十字会履行职责等情况，依法" && !hasException then some (.oversight, "人民政府的监督") else none
theorem rule_bedbd3cbe742_19 (s : String → Bool) (linked excepted : Bool) :
    check_bedbd3cbe742_19 s linked excepted = some (.oversight, "人民政府的监督") ↔
    linked = true ∧ s "县级以上红十字会履行职责等情况，依法" = true ∧ excepted = false := by
  simp [check_bedbd3cbe742_19, and_assoc]
example : check_bedbd3cbe742_19 (fun _ => true) true false = some (.oversight, "人民政府的监督") := rfl
example : check_bedbd3cbe742_19 (fun _ => true) true true = none := rfl
example : check_bedbd3cbe742_19 (fun _ => false) true false = none := rfl
example : check_bedbd3cbe742_19 (fun _ => true) false false = none := rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第六十一条（节选）　街道办事处、各类开发区（工业园区、产业园区等）管委会等政府的派出机关，根据本级人民政府授权开展预算管理活动，按照规定编制预算决算，并纳入本级人民政府预算决算，接受本级人民代表大会及其常务委员会的审查监督。
监督主体与受监督对象
-/
inductive ExpressRelation_716111822760_61 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_716111822760_61 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_716111822760_61 × String) :=
  if sameMatter && applies "街道办事处、各类开发区（工业园区、产业园区等）管委会等政府的派出机关，根据本级人民政府授权开展预算管理活动，按照规定编制预算决算，并纳入本级人民政府预算决算，" && !hasException then some (.oversight, "本级人民代表大会及其常务委员会的审查监督") else none
theorem rule_716111822760_61 (s : String → Bool) (linked excepted : Bool) :
    check_716111822760_61 s linked excepted = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") ↔
    linked = true ∧ s "街道办事处、各类开发区（工业园区、产业园区等）管委会等政府的派出机关，根据本级人民政府授权开展预算管理活动，按照规定编制预算决算，并纳入本级人民政府预算决算，" = true ∧ excepted = false := by
  simp [check_716111822760_61, and_assoc]
example : check_716111822760_61 (fun _ => true) true false = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") := rfl
example : check_716111822760_61 (fun _ => true) true true = none := rfl
example : check_716111822760_61 (fun _ => false) true false = none := rfl
example : check_716111822760_61 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
