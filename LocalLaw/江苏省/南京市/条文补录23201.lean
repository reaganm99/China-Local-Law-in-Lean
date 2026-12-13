import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十八条（节选）　国家公祭场所内的国家公祭鼎、和平大钟、灾难之墙、标志碑等设施及其名称、碑题、碑文、浮雕、图形、标志等受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_b818cb4a569f_18 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_b818cb4a569f_18 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_b818cb4a569f_18 × String) :=
  if sameMatter && applies "国家公祭场所内的国家公祭鼎、和平大钟、灾难之墙、标志碑等设施及其名称、碑题、碑文、浮雕、图形、标志等" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_b818cb4a569f_18 (s : String → Bool) (linked excepted : Bool) :
    check_b818cb4a569f_18 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "国家公祭场所内的国家公祭鼎、和平大钟、灾难之墙、标志碑等设施及其名称、碑题、碑文、浮雕、图形、标志等" = true ∧ excepted = false := by
  simp [check_b818cb4a569f_18, and_assoc]
example : check_b818cb4a569f_18 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_b818cb4a569f_18 (fun _ => true) true true = none := rfl
example : check_b818cb4a569f_18 (fun _ => false) true false = none := rfl
example : check_b818cb4a569f_18 (fun _ => true) false false = none := rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十七条（节选）　红色精神的传承、弘扬、传播受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_95c5d8b0a110_27 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_95c5d8b0a110_27 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_95c5d8b0a110_27 × String) :=
  if sameMatter && applies "红色精神的传承、弘扬、传播" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_95c5d8b0a110_27 (s : String → Bool) (linked excepted : Bool) :
    check_95c5d8b0a110_27 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "红色精神的传承、弘扬、传播" = true ∧ excepted = false := by
  simp [check_95c5d8b0a110_27, and_assoc]
example : check_95c5d8b0a110_27 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_95c5d8b0a110_27 (fun _ => true) true true = none := rfl
example : check_95c5d8b0a110_27 (fun _ => false) true false = none := rfl
example : check_95c5d8b0a110_27 (fun _ => true) false false = none := rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十一条（节选）　依法设立的南京市台湾同胞投资企业协会，其合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_d2c817345546_31 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d2c817345546_31 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d2c817345546_31 × String) :=
  if sameMatter && applies "依法设立的南京市台湾同胞投资企业协会，其合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_d2c817345546_31 (s : String → Bool) (linked excepted : Bool) :
    check_d2c817345546_31 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "依法设立的南京市台湾同胞投资企业协会，其合法权益" = true ∧ excepted = false := by
  simp [check_d2c817345546_31, and_assoc]
example : check_d2c817345546_31 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_d2c817345546_31 (fun _ => true) true true = none := rfl
example : check_d2c817345546_31 (fun _ => false) true false = none := rfl
example : check_d2c817345546_31 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
