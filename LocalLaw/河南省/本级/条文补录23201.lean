import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十一条（节选）　技术贸易机构在经核准的经营范围内依法自主经营，其合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_d08c58887238_11 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d08c58887238_11 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d08c58887238_11 × String) :=
  if sameMatter && applies "技术贸易机构在经核准的经营范围内依法自主经营，其合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_d08c58887238_11 (s : String → Bool) (linked excepted : Bool) :
    check_d08c58887238_11 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "技术贸易机构在经核准的经营范围内依法自主经营，其合法权益" = true ∧ excepted = false := by
  simp [check_d08c58887238_11, and_assoc]
example : check_d08c58887238_11 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_d08c58887238_11 (fun _ => true) true true = none := rfl
example : check_d08c58887238_11 (fun _ => false) true false = none := rfl
example : check_d08c58887238_11 (fun _ => true) false false = none := rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第七条（节选）　水利工程受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_f39e607db339_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_f39e607db339_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_f39e607db339_7 × String) :=
  if sameMatter && applies "水利工程" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_f39e607db339_7 (s : String → Bool) (linked excepted : Bool) :
    check_f39e607db339_7 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "水利工程" = true ∧ excepted = false := by
  simp [check_f39e607db339_7, and_assoc]
example : check_f39e607db339_7 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_f39e607db339_7 (fun _ => true) true true = none := rfl
example : check_f39e607db339_7 (fun _ => false) true false = none := rfl
example : check_f39e607db339_7 (fun _ => true) false false = none := rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十九条（节选）　科普组织和科普工作者的合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_0f80bf35f19a_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_0f80bf35f19a_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_0f80bf35f19a_19 × String) :=
  if sameMatter && applies "科普组织和科普工作者的合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_0f80bf35f19a_19 (s : String → Bool) (linked excepted : Bool) :
    check_0f80bf35f19a_19 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "科普组织和科普工作者的合法权益" = true ∧ excepted = false := by
  simp [check_0f80bf35f19a_19, and_assoc]
example : check_0f80bf35f19a_19 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_0f80bf35f19a_19 (fun _ => true) true true = none := rfl
example : check_0f80bf35f19a_19 (fun _ => false) true false = none := rfl
example : check_0f80bf35f19a_19 (fun _ => true) false false = none := rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第三十五条（节选）　民办职业培训机构收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并接受审批机关监督。
监督主体与受监督对象
-/
inductive ExpressRelation_04015588d653_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_04015588d653_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_04015588d653_35 × String) :=
  if sameMatter && applies "民办职业培训机构收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并" && !hasException then some (.oversight, "审批机关监督") else none
theorem rule_04015588d653_35 (s : String → Bool) (linked excepted : Bool) :
    check_04015588d653_35 s linked excepted = some (.oversight, "审批机关监督") ↔
    linked = true ∧ s "民办职业培训机构收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并" = true ∧ excepted = false := by
  simp [check_04015588d653_35, and_assoc]
example : check_04015588d653_35 (fun _ => true) true false = some (.oversight, "审批机关监督") := rfl
example : check_04015588d653_35 (fun _ => true) true true = none := rfl
example : check_04015588d653_35 (fun _ => false) true false = none := rfl
example : check_04015588d653_35 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
