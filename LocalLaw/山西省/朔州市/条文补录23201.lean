import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四十条（节选）　列席会议的各级人民代表大会代表在常务委员会会议上的发言不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_75b84e53d7f9_40 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_75b84e53d7f9_40 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_75b84e53d7f9_40 × String) :=
  if sameMatter && applies "列席会议的各级人民代表大会代表在常务委员会会议上的发言" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_75b84e53d7f9_40 (s : String → Bool) (linked excepted : Bool) :
    check_75b84e53d7f9_40 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "列席会议的各级人民代表大会代表在常务委员会会议上的发言" = true ∧ excepted = false := by
  simp [check_75b84e53d7f9_40, and_assoc]
example : check_75b84e53d7f9_40 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_75b84e53d7f9_40 (fun _ => true) true true = none := rfl
example : check_75b84e53d7f9_40 (fun _ => false) true false = none := rfl
example : check_75b84e53d7f9_40 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
