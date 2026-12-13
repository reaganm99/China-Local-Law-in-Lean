import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十五条（节选）　从事闽台职业教育合作且符合相关规定的台湾同胞可以受聘于相关单位任职，不受本单位现有编制的限制，聘任时不受评聘时限和岗位职数的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_52a10519b3e4_15 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_52a10519b3e4_15 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_52a10519b3e4_15 × String) :=
  if sameMatter && applies "从事闽台职业教育合作且符合相关规定的台湾同胞可以受聘于相关单位任职，" && !hasException then some (.restrictionLifted, "本单位现有编制的限制") else none
theorem rule_52a10519b3e4_15 (s : String → Bool) (linked excepted : Bool) :
    check_52a10519b3e4_15 s linked excepted = some (.restrictionLifted, "本单位现有编制的限制") ↔
    linked = true ∧ s "从事闽台职业教育合作且符合相关规定的台湾同胞可以受聘于相关单位任职，" = true ∧ excepted = false := by
  simp [check_52a10519b3e4_15, and_assoc]
example : check_52a10519b3e4_15 (fun _ => true) true false = some (.restrictionLifted, "本单位现有编制的限制") := rfl
example : check_52a10519b3e4_15 (fun _ => true) true true = none := rfl
example : check_52a10519b3e4_15 (fun _ => false) true false = none := rfl
example : check_52a10519b3e4_15 (fun _ => true) false false = none := rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第四条（节选）　依法登记的房屋产权受国家法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_ce545c71258e_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_ce545c71258e_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_ce545c71258e_4 × String) :=
  if sameMatter && applies "依法登记的房屋产权" && !hasException then some (.protectedMatter, "国家法律保护") else none
theorem rule_ce545c71258e_4 (s : String → Bool) (linked excepted : Bool) :
    check_ce545c71258e_4 s linked excepted = some (.protectedMatter, "国家法律保护") ↔
    linked = true ∧ s "依法登记的房屋产权" = true ∧ excepted = false := by
  simp [check_ce545c71258e_4, and_assoc]
example : check_ce545c71258e_4 (fun _ => true) true false = some (.protectedMatter, "国家法律保护") := rfl
example : check_ce545c71258e_4 (fun _ => true) true true = none := rfl
example : check_ce545c71258e_4 (fun _ => false) true false = none := rfl
example : check_ce545c71258e_4 (fun _ => true) false false = none := rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第八条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_79188b42c64e_8 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_79188b42c64e_8 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_79188b42c64e_8 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_79188b42c64e_8 (s : String → Bool) (linked excepted : Bool) :
    check_79188b42c64e_8 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_79188b42c64e_8, and_assoc]
example : check_79188b42c64e_8 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_79188b42c64e_8 (fun _ => true) true true = none := rfl
example : check_79188b42c64e_8 (fun _ => false) true false = none := rfl
example : check_79188b42c64e_8 (fun _ => true) false false = none := rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十一条（节选）　台湾同胞投资者的人身权、财产权和台湾同胞投资企业的合法经营权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_c72ec35c080a_21 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_c72ec35c080a_21 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_c72ec35c080a_21 × String) :=
  if sameMatter && applies "台湾同胞投资者的人身权、财产权和台湾同胞投资企业的合法经营权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_c72ec35c080a_21 (s : String → Bool) (linked excepted : Bool) :
    check_c72ec35c080a_21 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "台湾同胞投资者的人身权、财产权和台湾同胞投资企业的合法经营权" = true ∧ excepted = false := by
  simp [check_c72ec35c080a_21, and_assoc]
example : check_c72ec35c080a_21 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_c72ec35c080a_21 (fun _ => true) true true = none := rfl
example : check_c72ec35c080a_21 (fun _ => false) true false = none := rfl
example : check_c72ec35c080a_21 (fun _ => true) false false = none := rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第八条（节选）　归侨、侨眷以及各级归国华侨联合会依法兴办的企业或者事业组织，其合法权益和正当的经营活动，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_1d876f5b6e0a_8 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1d876f5b6e0a_8 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1d876f5b6e0a_8 × String) :=
  if sameMatter && applies "归侨、侨眷以及各级归国华侨联合会依法兴办的企业或者事业组织，其合法权益和正当的经营活动，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_1d876f5b6e0a_8 (s : String → Bool) (linked excepted : Bool) :
    check_1d876f5b6e0a_8 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "归侨、侨眷以及各级归国华侨联合会依法兴办的企业或者事业组织，其合法权益和正当的经营活动，" = true ∧ excepted = false := by
  simp [check_1d876f5b6e0a_8, and_assoc]
example : check_1d876f5b6e0a_8 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_1d876f5b6e0a_8 (fun _ => true) true true = none := rfl
example : check_1d876f5b6e0a_8 (fun _ => false) true false = none := rfl
example : check_1d876f5b6e0a_8 (fun _ => true) false false = none := rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四条（节选）　依法必须进行招标的项目，其招标投标活动不受地区或者部门的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_e6718b0a6d5c_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_e6718b0a6d5c_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_e6718b0a6d5c_4 × String) :=
  if sameMatter && applies "依法必须进行招标的项目，其招标投标活动" && !hasException then some (.restrictionLifted, "地区或者部门的限制") else none
theorem rule_e6718b0a6d5c_4 (s : String → Bool) (linked excepted : Bool) :
    check_e6718b0a6d5c_4 s linked excepted = some (.restrictionLifted, "地区或者部门的限制") ↔
    linked = true ∧ s "依法必须进行招标的项目，其招标投标活动" = true ∧ excepted = false := by
  simp [check_e6718b0a6d5c_4, and_assoc]
example : check_e6718b0a6d5c_4 (fun _ => true) true false = some (.restrictionLifted, "地区或者部门的限制") := rfl
example : check_e6718b0a6d5c_4 (fun _ => true) true true = none := rfl
example : check_e6718b0a6d5c_4 (fun _ => false) true false = none := rfl
example : check_e6718b0a6d5c_4 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
