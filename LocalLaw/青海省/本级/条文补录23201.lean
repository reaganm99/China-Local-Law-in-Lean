import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十六条（节选）　地方各级人民代表大会代表，在人民代表大会各种会议上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_934efe060df5_36 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_934efe060df5_36 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_934efe060df5_36 × String) :=
  if sameMatter && applies "地方各级人民代表大会代表，在人民代表大会各种会议上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_934efe060df5_36 (s : String → Bool) (linked excepted : Bool) :
    check_934efe060df5_36 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "地方各级人民代表大会代表，在人民代表大会各种会议上的发言和表决，" = true ∧ excepted = false := by
  simp [check_934efe060df5_36, and_assoc]
example : check_934efe060df5_36 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_934efe060df5_36 (fun _ => true) true true = none := rfl
example : check_934efe060df5_36 (fun _ => false) true false = none := rfl
example : check_934efe060df5_36 (fun _ => true) false false = none := rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第九条（节选）　高速公路经营者依法从事高速公路投资建设以及收费、养护、经营等活动，其合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_32250ed8d37c_9 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_32250ed8d37c_9 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_32250ed8d37c_9 × String) :=
  if sameMatter && applies "高速公路经营者依法从事高速公路投资建设以及收费、养护、经营等活动，其合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_32250ed8d37c_9 (s : String → Bool) (linked excepted : Bool) :
    check_32250ed8d37c_9 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "高速公路经营者依法从事高速公路投资建设以及收费、养护、经营等活动，其合法权益" = true ∧ excepted = false := by
  simp [check_32250ed8d37c_9, and_assoc]
example : check_32250ed8d37c_9 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_32250ed8d37c_9 (fun _ => true) true true = none := rfl
example : check_32250ed8d37c_9 (fun _ => false) true false = none := rfl
example : check_32250ed8d37c_9 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
