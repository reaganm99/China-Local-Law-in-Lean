import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第三条（节选）　行政执法活动和行政执法监督工作受同级人民代表大会及其常务委员会的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_2df6c33edfb3_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2df6c33edfb3_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2df6c33edfb3_3 × String) :=
  if sameMatter && applies "行政执法活动和行政执法监督工作" && !hasException then some (.oversight, "同级人民代表大会及其常务委员会的监督") else none
theorem rule_2df6c33edfb3_3 (s : String → Bool) (linked excepted : Bool) :
    check_2df6c33edfb3_3 s linked excepted = some (.oversight, "同级人民代表大会及其常务委员会的监督") ↔
    linked = true ∧ s "行政执法活动和行政执法监督工作" = true ∧ excepted = false := by
  simp [check_2df6c33edfb3_3, and_assoc]
example : check_2df6c33edfb3_3 (fun _ => true) true false = some (.oversight, "同级人民代表大会及其常务委员会的监督") := rfl
example : check_2df6c33edfb3_3 (fun _ => true) true true = none := rfl
example : check_2df6c33edfb3_3 (fun _ => false) true false = none := rfl
example : check_2df6c33edfb3_3 (fun _ => true) false false = none := rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第六条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_476f77a6b93b_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_476f77a6b93b_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_476f77a6b93b_6 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_476f77a6b93b_6 (s : String → Bool) (linked excepted : Bool) :
    check_476f77a6b93b_6 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_476f77a6b93b_6, and_assoc]
example : check_476f77a6b93b_6 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_476f77a6b93b_6 (fun _ => true) true true = none := rfl
example : check_476f77a6b93b_6 (fun _ => false) true false = none := rfl
example : check_476f77a6b93b_6 (fun _ => true) false false = none := rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十七条（节选）　代表在人民代表大会各种会议上的发言和表决，闭会期间统一组织的各种执行代表职务活动中的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_476f77a6b93b_27 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_476f77a6b93b_27 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_476f77a6b93b_27 × String) :=
  if sameMatter && applies "代表在人民代表大会各种会议上的发言和表决，闭会期间统一组织的各种执行代表职务活动中的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_476f77a6b93b_27 (s : String → Bool) (linked excepted : Bool) :
    check_476f77a6b93b_27 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "代表在人民代表大会各种会议上的发言和表决，闭会期间统一组织的各种执行代表职务活动中的发言，" = true ∧ excepted = false := by
  simp [check_476f77a6b93b_27, and_assoc]
example : check_476f77a6b93b_27 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_476f77a6b93b_27 (fun _ => true) true true = none := rfl
example : check_476f77a6b93b_27 (fun _ => false) true false = none := rfl
example : check_476f77a6b93b_27 (fun _ => true) false false = none := rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十条（节选）　县级以上红十字会的履职行为依法接受同级人民政府的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_2f95ac4c9517_40 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2f95ac4c9517_40 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2f95ac4c9517_40 × String) :=
  if sameMatter && applies "县级以上红十字会的履职行为依法" && !hasException then some (.oversight, "同级人民政府的监督") else none
theorem rule_2f95ac4c9517_40 (s : String → Bool) (linked excepted : Bool) :
    check_2f95ac4c9517_40 s linked excepted = some (.oversight, "同级人民政府的监督") ↔
    linked = true ∧ s "县级以上红十字会的履职行为依法" = true ∧ excepted = false := by
  simp [check_2f95ac4c9517_40, and_assoc]
example : check_2f95ac4c9517_40 (fun _ => true) true false = some (.oversight, "同级人民政府的监督") := rfl
example : check_2f95ac4c9517_40 (fun _ => true) true true = none := rfl
example : check_2f95ac4c9517_40 (fun _ => false) true false = none := rfl
example : check_2f95ac4c9517_40 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
