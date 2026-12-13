import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五十条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，全国人民代表大会代表和市人民代表大会代表在常务委员会会议上的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_38835c5162f5_50 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_38835c5162f5_50 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_38835c5162f5_50 × String) :=
  if sameMatter && applies "常务委员会组成人员在常务委员会会议上的发言和表决，全国人民代表大会代表和市人民代表大会代表在常务委员会会议上的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_38835c5162f5_50 (s : String → Bool) (linked excepted : Bool) :
    check_38835c5162f5_50 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "常务委员会组成人员在常务委员会会议上的发言和表决，全国人民代表大会代表和市人民代表大会代表在常务委员会会议上的发言，" = true ∧ excepted = false := by
  simp [check_38835c5162f5_50, and_assoc]
example : check_38835c5162f5_50 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_38835c5162f5_50 (fun _ => true) true true = none := rfl
example : check_38835c5162f5_50 (fun _ => false) true false = none := rfl
example : check_38835c5162f5_50 (fun _ => true) false false = none := rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_862463fa6200_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_862463fa6200_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_862463fa6200_10 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_862463fa6200_10 (s : String → Bool) (linked excepted : Bool) :
    check_862463fa6200_10 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_862463fa6200_10, and_assoc]
example : check_862463fa6200_10 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_862463fa6200_10 (fun _ => true) true true = none := rfl
example : check_862463fa6200_10 (fun _ => false) true false = none := rfl
example : check_862463fa6200_10 (fun _ => true) false false = none := rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第九条（节选）　依法成立的少数民族社会团体的财产和正当活动受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_6ff44c957235_9 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_6ff44c957235_9 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_6ff44c957235_9 × String) :=
  if sameMatter && applies "依法成立的少数民族社会团体的财产和正当活动" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_6ff44c957235_9 (s : String → Bool) (linked excepted : Bool) :
    check_6ff44c957235_9 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "依法成立的少数民族社会团体的财产和正当活动" = true ∧ excepted = false := by
  simp [check_6ff44c957235_9, and_assoc]
example : check_6ff44c957235_9 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_6ff44c957235_9 (fun _ => true) true true = none := rfl
example : check_6ff44c957235_9 (fun _ => false) true false = none := rfl
example : check_6ff44c957235_9 (fun _ => true) false false = none := rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第五条（节选）　捐献人捐献遗体的意愿和遗体的人格尊严受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_ab8a3b0368e8_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_ab8a3b0368e8_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_ab8a3b0368e8_5 × String) :=
  if sameMatter && applies "捐献人捐献遗体的意愿和遗体的人格尊严" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_ab8a3b0368e8_5 (s : String → Bool) (linked excepted : Bool) :
    check_ab8a3b0368e8_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "捐献人捐献遗体的意愿和遗体的人格尊严" = true ∧ excepted = false := by
  simp [check_ab8a3b0368e8_5, and_assoc]
example : check_ab8a3b0368e8_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_ab8a3b0368e8_5 (fun _ => true) true true = none := rfl
example : check_ab8a3b0368e8_5 (fun _ => false) true false = none := rfl
example : check_ab8a3b0368e8_5 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
