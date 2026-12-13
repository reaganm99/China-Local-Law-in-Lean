import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十条（节选）　依法设立的宁波市台湾同胞投资企业协会，其合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_3009c9eba3c9_20 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_3009c9eba3c9_20 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_3009c9eba3c9_20 × String) :=
  if sameMatter && applies "依法设立的宁波市台湾同胞投资企业协会，其合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_3009c9eba3c9_20 (s : String → Bool) (linked excepted : Bool) :
    check_3009c9eba3c9_20 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "依法设立的宁波市台湾同胞投资企业协会，其合法权益" = true ∧ excepted = false := by
  simp [check_3009c9eba3c9_20, and_assoc]
example : check_3009c9eba3c9_20 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_3009c9eba3c9_20 (fun _ => true) true true = none := rfl
example : check_3009c9eba3c9_20 (fun _ => false) true false = none := rfl
example : check_3009c9eba3c9_20 (fun _ => true) false false = none := rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第四条（节选）　宗教活动场所的合法权益和宗教活动场所内正常的宗教活动受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_674c77bc9eb8_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_674c77bc9eb8_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_674c77bc9eb8_4 × String) :=
  if sameMatter && applies "宗教活动场所的合法权益和宗教活动场所内正常的宗教活动" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_674c77bc9eb8_4 (s : String → Bool) (linked excepted : Bool) :
    check_674c77bc9eb8_4 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "宗教活动场所的合法权益和宗教活动场所内正常的宗教活动" = true ∧ excepted = false := by
  simp [check_674c77bc9eb8_4, and_assoc]
example : check_674c77bc9eb8_4 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_674c77bc9eb8_4 (fun _ => true) true true = none := rfl
example : check_674c77bc9eb8_4 (fun _ => false) true false = none := rfl
example : check_674c77bc9eb8_4 (fun _ => true) false false = none := rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第五条（节选）　捐献人捐献遗体的意愿和人格尊严受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_9b3b24247644_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_9b3b24247644_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_9b3b24247644_5 × String) :=
  if sameMatter && applies "捐献人捐献遗体的意愿和人格尊严" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_9b3b24247644_5 (s : String → Bool) (linked excepted : Bool) :
    check_9b3b24247644_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "捐献人捐献遗体的意愿和人格尊严" = true ∧ excepted = false := by
  simp [check_9b3b24247644_5, and_assoc]
example : check_9b3b24247644_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_9b3b24247644_5 (fun _ => true) true true = none := rfl
example : check_9b3b24247644_5 (fun _ => false) true false = none := rfl
example : check_9b3b24247644_5 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
