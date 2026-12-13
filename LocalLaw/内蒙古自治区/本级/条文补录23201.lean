import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十一条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_527de15b9cc5_11 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_527de15b9cc5_11 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_527de15b9cc5_11 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_527de15b9cc5_11 (s : String → Bool) (linked excepted : Bool) :
    check_527de15b9cc5_11 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_527de15b9cc5_11, and_assoc]
example : check_527de15b9cc5_11 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_527de15b9cc5_11 (fun _ => true) true true = none := rfl
example : check_527de15b9cc5_11 (fun _ => false) true false = none := rfl
example : check_527de15b9cc5_11 (fun _ => true) false false = none := rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第三条（节选）　科协的权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_f5fc88e3f300_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_f5fc88e3f300_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_f5fc88e3f300_3 × String) :=
  if sameMatter && applies "科协的权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_f5fc88e3f300_3 (s : String → Bool) (linked excepted : Bool) :
    check_f5fc88e3f300_3 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "科协的权益" = true ∧ excepted = false := by
  simp [check_f5fc88e3f300_3, and_assoc]
example : check_f5fc88e3f300_3 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_f5fc88e3f300_3 (fun _ => true) true true = none := rfl
example : check_f5fc88e3f300_3 (fun _ => false) true false = none := rfl
example : check_f5fc88e3f300_3 (fun _ => true) false false = none := rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十七条（节选）　苏木、乡、民族乡、镇人民代表大会代表，在人民代表大会各种会议上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_5f6b287f57d4_17 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_5f6b287f57d4_17 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_5f6b287f57d4_17 × String) :=
  if sameMatter && applies "苏木、乡、民族乡、镇人民代表大会代表，在人民代表大会各种会议上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_5f6b287f57d4_17 (s : String → Bool) (linked excepted : Bool) :
    check_5f6b287f57d4_17 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "苏木、乡、民族乡、镇人民代表大会代表，在人民代表大会各种会议上的发言和表决，" = true ∧ excepted = false := by
  simp [check_5f6b287f57d4_17, and_assoc]
example : check_5f6b287f57d4_17 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_5f6b287f57d4_17 (fun _ => true) true true = none := rfl
example : check_5f6b287f57d4_17 (fun _ => false) true false = none := rfl
example : check_5f6b287f57d4_17 (fun _ => true) false false = none := rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第六条（节选）　从事高速公路经营管理活动的企业或者其他组织（以下简称高速公路经营者），依法取得的高速公路收费权、广告经营权、服务设施经营权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_3e52f676acb8_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_3e52f676acb8_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_3e52f676acb8_6 × String) :=
  if sameMatter && applies "从事高速公路经营管理活动的企业或者其他组织（以下简称高速公路经营者），依法取得的高速公路收费权、广告经营权、服务设施经营权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_3e52f676acb8_6 (s : String → Bool) (linked excepted : Bool) :
    check_3e52f676acb8_6 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "从事高速公路经营管理活动的企业或者其他组织（以下简称高速公路经营者），依法取得的高速公路收费权、广告经营权、服务设施经营权" = true ∧ excepted = false := by
  simp [check_3e52f676acb8_6, and_assoc]
example : check_3e52f676acb8_6 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_3e52f676acb8_6 (fun _ => true) true true = none := rfl
example : check_3e52f676acb8_6 (fun _ => false) true false = none := rfl
example : check_3e52f676acb8_6 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
