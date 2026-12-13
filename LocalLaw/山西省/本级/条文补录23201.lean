import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十四条（节选）　省人民代表大会各专门委员会受省人民代表大会领导，闭会期间在常务委员会领导下工作。
领导关系与事项归属
-/
inductive ExpressRelation_091aa65d4696_44 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_091aa65d4696_44 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_091aa65d4696_44 × String) :=
  if sameMatter && applies "省人民代表大会各专门委员会" && !hasException then some (.leadership, "省人民代表大会领导") else none
theorem rule_091aa65d4696_44 (s : String → Bool) (linked excepted : Bool) :
    check_091aa65d4696_44 s linked excepted = some (.leadership, "省人民代表大会领导") ↔
    linked = true ∧ s "省人民代表大会各专门委员会" = true ∧ excepted = false := by
  simp [check_091aa65d4696_44, and_assoc]
example : check_091aa65d4696_44 (fun _ => true) true false = some (.leadership, "省人民代表大会领导") := rfl
example : check_091aa65d4696_44 (fun _ => true) true true = none := rfl
example : check_091aa65d4696_44 (fun _ => false) true false = none := rfl
example : check_091aa65d4696_44 (fun _ => true) false false = none := rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三条（节选）　代表大会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
监督主体与受监督对象
-/
inductive ExpressRelation_0e2a86c0d302_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_0e2a86c0d302_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_0e2a86c0d302_3 × String) :=
  if sameMatter && applies "代表大会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，" && !hasException then some (.oversight, "人民监督") else none
theorem rule_0e2a86c0d302_3 (s : String → Bool) (linked excepted : Bool) :
    check_0e2a86c0d302_3 s linked excepted = some (.oversight, "人民监督") ↔
    linked = true ∧ s "代表大会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，" = true ∧ excepted = false := by
  simp [check_0e2a86c0d302_3, and_assoc]
example : check_0e2a86c0d302_3 (fun _ => true) true false = some (.oversight, "人民监督") := rfl
example : check_0e2a86c0d302_3 (fun _ => true) true true = none := rfl
example : check_0e2a86c0d302_3 (fun _ => false) true false = none := rfl
example : check_0e2a86c0d302_3 (fun _ => true) false false = none := rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第六条（节选）　公民、法人和其他组织参与技术贸易活动，其知识产权和其他合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_6dd7ebcc7278_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_6dd7ebcc7278_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_6dd7ebcc7278_6 × String) :=
  if sameMatter && applies "公民、法人和其他组织参与技术贸易活动，其知识产权和其他合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_6dd7ebcc7278_6 (s : String → Bool) (linked excepted : Bool) :
    check_6dd7ebcc7278_6 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "公民、法人和其他组织参与技术贸易活动，其知识产权和其他合法权益" = true ∧ excepted = false := by
  simp [check_6dd7ebcc7278_6, and_assoc]
example : check_6dd7ebcc7278_6 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_6dd7ebcc7278_6 (fun _ => true) true true = none := rfl
example : check_6dd7ebcc7278_6 (fun _ => false) true false = none := rfl
example : check_6dd7ebcc7278_6 (fun _ => true) false false = none := rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第五条（节选）　科协及所属学会（含协会、研究会，下同）的合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_07071f8c04c6_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_07071f8c04c6_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_07071f8c04c6_5 × String) :=
  if sameMatter && applies "科协及所属学会（含协会、研究会，下同）的合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_07071f8c04c6_5 (s : String → Bool) (linked excepted : Bool) :
    check_07071f8c04c6_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "科协及所属学会（含协会、研究会，下同）的合法权益" = true ∧ excepted = false := by
  simp [check_07071f8c04c6_5, and_assoc]
example : check_07071f8c04c6_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_07071f8c04c6_5 (fun _ => true) true true = none := rfl
example : check_07071f8c04c6_5 (fun _ => false) true false = none := rfl
example : check_07071f8c04c6_5 (fun _ => true) false false = none := rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十一条（节选）　科协经费的支出执行国家有关规定，接受有关部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_07071f8c04c6_21 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_07071f8c04c6_21 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_07071f8c04c6_21 × String) :=
  if sameMatter && applies "科协经费的支出执行国家有关规定，" && !hasException then some (.oversight, "有关部门的监督") else none
theorem rule_07071f8c04c6_21 (s : String → Bool) (linked excepted : Bool) :
    check_07071f8c04c6_21 s linked excepted = some (.oversight, "有关部门的监督") ↔
    linked = true ∧ s "科协经费的支出执行国家有关规定，" = true ∧ excepted = false := by
  simp [check_07071f8c04c6_21, and_assoc]
example : check_07071f8c04c6_21 (fun _ => true) true false = some (.oversight, "有关部门的监督") := rfl
example : check_07071f8c04c6_21 (fun _ => true) true true = none := rfl
example : check_07071f8c04c6_21 (fun _ => false) true false = none := rfl
example : check_07071f8c04c6_21 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
