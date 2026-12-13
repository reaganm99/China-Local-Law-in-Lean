import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十九条（节选）　宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_4bc68c1b298e_49 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_4bc68c1b298e_49 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_4bc68c1b298e_49 × String) :=
  if sameMatter && applies "宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_4bc68c1b298e_49 (s : String → Bool) (linked excepted : Bool) :
    check_4bc68c1b298e_49 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，" = true ∧ excepted = false := by
  simp [check_4bc68c1b298e_49, and_assoc]
example : check_4bc68c1b298e_49 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_4bc68c1b298e_49 (fun _ => true) true true = none := rfl
example : check_4bc68c1b298e_49 (fun _ => false) true false = none := rfl
example : check_4bc68c1b298e_49 (fun _ => true) false false = none := rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十五条（节选）　归侨、侨眷的宗教信仰受法律保护，其宗教事务按我国现行有关法律、法规管理。
受保护事项及适用前提
-/
inductive ExpressRelation_0bada2df6129_25 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_0bada2df6129_25 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_0bada2df6129_25 × String) :=
  if sameMatter && applies "归侨、侨眷的宗教信仰" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_0bada2df6129_25 (s : String → Bool) (linked excepted : Bool) :
    check_0bada2df6129_25 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "归侨、侨眷的宗教信仰" = true ∧ excepted = false := by
  simp [check_0bada2df6129_25, and_assoc]
example : check_0bada2df6129_25 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_0bada2df6129_25 (fun _ => true) true true = none := rfl
example : check_0bada2df6129_25 (fun _ => false) true false = none := rfl
example : check_0bada2df6129_25 (fun _ => true) false false = none := rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十二条（节选）　界标和边防基础设施受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_1ee18854a5aa_12 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1ee18854a5aa_12 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1ee18854a5aa_12 × String) :=
  if sameMatter && applies "界标和边防基础设施" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_1ee18854a5aa_12 (s : String → Bool) (linked excepted : Bool) :
    check_1ee18854a5aa_12 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "界标和边防基础设施" = true ∧ excepted = false := by
  simp [check_1ee18854a5aa_12, and_assoc]
example : check_1ee18854a5aa_12 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_1ee18854a5aa_12 (fun _ => true) true true = none := rfl
example : check_1ee18854a5aa_12 (fun _ => false) true false = none := rfl
example : check_1ee18854a5aa_12 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
