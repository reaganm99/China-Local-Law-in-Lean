import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十五条（节选）　乡、镇人民代表大会代表，在人民代表大会会议上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_2cc02d9c2927_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2cc02d9c2927_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2cc02d9c2927_35 × String) :=
  if sameMatter && applies "乡、镇人民代表大会代表，在人民代表大会会议上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_2cc02d9c2927_35 (s : String → Bool) (linked excepted : Bool) :
    check_2cc02d9c2927_35 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "乡、镇人民代表大会代表，在人民代表大会会议上的发言和表决，" = true ∧ excepted = false := by
  simp [check_2cc02d9c2927_35, and_assoc]
example : check_2cc02d9c2927_35 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_2cc02d9c2927_35 (fun _ => true) true true = none := rfl
example : check_2cc02d9c2927_35 (fun _ => false) true false = none := rfl
example : check_2cc02d9c2927_35 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
