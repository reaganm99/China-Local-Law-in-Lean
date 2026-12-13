import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第四条（节选）　乡镇人民代表大会由选民直接选举的代表组成，对人民负责，受人民监督。
监督主体与受监督对象
-/
inductive ExpressRelation_adb475454362_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_adb475454362_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_adb475454362_4 × String) :=
  if sameMatter && applies "乡镇人民代表大会由选民直接选举的代表组成，对人民负责，" && !hasException then some (.oversight, "人民监督") else none
theorem rule_adb475454362_4 (s : String → Bool) (linked excepted : Bool) :
    check_adb475454362_4 s linked excepted = some (.oversight, "人民监督") ↔
    linked = true ∧ s "乡镇人民代表大会由选民直接选举的代表组成，对人民负责，" = true ∧ excepted = false := by
  simp [check_adb475454362_4, and_assoc]
example : check_adb475454362_4 (fun _ => true) true false = some (.oversight, "人民监督") := rfl
example : check_adb475454362_4 (fun _ => true) true true = none := rfl
example : check_adb475454362_4 (fun _ => false) true false = none := rfl
example : check_adb475454362_4 (fun _ => true) false false = none := rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十条（节选）　乡镇人民代表大会代表在人民代表大会上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_adb475454362_30 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_adb475454362_30 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_adb475454362_30 × String) :=
  if sameMatter && applies "乡镇人民代表大会代表在人民代表大会上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_adb475454362_30 (s : String → Bool) (linked excepted : Bool) :
    check_adb475454362_30 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "乡镇人民代表大会代表在人民代表大会上的发言和表决，" = true ∧ excepted = false := by
  simp [check_adb475454362_30, and_assoc]
example : check_adb475454362_30 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_adb475454362_30 (fun _ => true) true true = none := rfl
example : check_adb475454362_30 (fun _ => false) true false = none := rfl
example : check_adb475454362_30 (fun _ => true) false false = none := rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第四条（节选）　农民工的宅基地使用权和土地承包经营权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_452f45bcf5e9_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_452f45bcf5e9_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_452f45bcf5e9_4 × String) :=
  if sameMatter && applies "农民工的宅基地使用权和土地承包经营权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_452f45bcf5e9_4 (s : String → Bool) (linked excepted : Bool) :
    check_452f45bcf5e9_4 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "农民工的宅基地使用权和土地承包经营权" = true ∧ excepted = false := by
  simp [check_452f45bcf5e9_4, and_assoc]
example : check_452f45bcf5e9_4 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_452f45bcf5e9_4 (fun _ => true) true true = none := rfl
example : check_452f45bcf5e9_4 (fun _ => false) true false = none := rfl
example : check_452f45bcf5e9_4 (fun _ => true) false false = none := rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十四条（节选）　红十字会财产的收入和使用情况依法接受人民政府审计等部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_a338067dce67_14 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a338067dce67_14 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a338067dce67_14 × String) :=
  if sameMatter && applies "红十字会财产的收入和使用情况依法" && !hasException then some (.oversight, "人民政府审计等部门的监督") else none
theorem rule_a338067dce67_14 (s : String → Bool) (linked excepted : Bool) :
    check_a338067dce67_14 s linked excepted = some (.oversight, "人民政府审计等部门的监督") ↔
    linked = true ∧ s "红十字会财产的收入和使用情况依法" = true ∧ excepted = false := by
  simp [check_a338067dce67_14, and_assoc]
example : check_a338067dce67_14 (fun _ => true) true false = some (.oversight, "人民政府审计等部门的监督") := rfl
example : check_a338067dce67_14 (fun _ => true) true true = none := rfl
example : check_a338067dce67_14 (fun _ => false) true false = none := rfl
example : check_a338067dce67_14 (fun _ => true) false false = none := rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十二条（节选）　单位和个人参加海域使用权的招标、拍卖出让，不受单位住所地或者个人户籍所在地的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_67c069c82dd8_22 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_67c069c82dd8_22 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_67c069c82dd8_22 × String) :=
  if sameMatter && applies "单位和个人参加海域使用权的招标、拍卖出让，" && !hasException then some (.restrictionLifted, "单位住所地或者个人户籍所在地的限制") else none
theorem rule_67c069c82dd8_22 (s : String → Bool) (linked excepted : Bool) :
    check_67c069c82dd8_22 s linked excepted = some (.restrictionLifted, "单位住所地或者个人户籍所在地的限制") ↔
    linked = true ∧ s "单位和个人参加海域使用权的招标、拍卖出让，" = true ∧ excepted = false := by
  simp [check_67c069c82dd8_22, and_assoc]
example : check_67c069c82dd8_22 (fun _ => true) true false = some (.restrictionLifted, "单位住所地或者个人户籍所在地的限制") := rfl
example : check_67c069c82dd8_22 (fun _ => true) true true = none := rfl
example : check_67c069c82dd8_22 (fun _ => false) true false = none := rfl
example : check_67c069c82dd8_22 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
