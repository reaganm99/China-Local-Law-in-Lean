import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十七条（节选）　乡镇人民代表大会代表在人民代表大会上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_a5e50f10c443_27 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a5e50f10c443_27 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a5e50f10c443_27 × String) :=
  if sameMatter && applies "乡镇人民代表大会代表在人民代表大会上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_a5e50f10c443_27 (s : String → Bool) (linked excepted : Bool) :
    check_a5e50f10c443_27 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "乡镇人民代表大会代表在人民代表大会上的发言和表决，" = true ∧ excepted = false := by
  simp [check_a5e50f10c443_27, and_assoc]
example : check_a5e50f10c443_27 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_a5e50f10c443_27 (fun _ => true) true true = none := rfl
example : check_a5e50f10c443_27 (fun _ => false) true false = none := rfl
example : check_a5e50f10c443_27 (fun _ => true) false false = none := rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十条（节选）　县、乡两级的选举委员会受县级人民代表大会常务委员会的领导。
领导关系与事项归属
-/
inductive ExpressRelation_187968d4aeae_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_187968d4aeae_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_187968d4aeae_10 × String) :=
  if sameMatter && applies "县、乡两级的选举委员会" && !hasException then some (.leadership, "县级人民代表大会常务委员会的领导") else none
theorem rule_187968d4aeae_10 (s : String → Bool) (linked excepted : Bool) :
    check_187968d4aeae_10 s linked excepted = some (.leadership, "县级人民代表大会常务委员会的领导") ↔
    linked = true ∧ s "县、乡两级的选举委员会" = true ∧ excepted = false := by
  simp [check_187968d4aeae_10, and_assoc]
example : check_187968d4aeae_10 (fun _ => true) true false = some (.leadership, "县级人民代表大会常务委员会的领导") := rfl
example : check_187968d4aeae_10 (fun _ => true) true true = none := rfl
example : check_187968d4aeae_10 (fun _ => false) true false = none := rfl
example : check_187968d4aeae_10 (fun _ => true) false false = none := rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_84ad85b43a94_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_84ad85b43a94_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_84ad85b43a94_10 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_84ad85b43a94_10 (s : String → Bool) (linked excepted : Bool) :
    check_84ad85b43a94_10 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_84ad85b43a94_10, and_assoc]
example : check_84ad85b43a94_10 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_84ad85b43a94_10 (fun _ => true) true true = none := rfl
example : check_84ad85b43a94_10 (fun _ => false) true false = none := rfl
example : check_84ad85b43a94_10 (fun _ => true) false false = none := rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第三十五条（节选）　民办学校收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并接受有关主管部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_22f965fc617c_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_22f965fc617c_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_22f965fc617c_35 × String) :=
  if sameMatter && applies "民办学校收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并" && !hasException then some (.oversight, "有关主管部门的监督") else none
theorem rule_22f965fc617c_35 (s : String → Bool) (linked excepted : Bool) :
    check_22f965fc617c_35 s linked excepted = some (.oversight, "有关主管部门的监督") ↔
    linked = true ∧ s "民办学校收取费用的项目和标准根据办学成本、市场需求等因素确定，向社会公示，并" = true ∧ excepted = false := by
  simp [check_22f965fc617c_35, and_assoc]
example : check_22f965fc617c_35 (fun _ => true) true false = some (.oversight, "有关主管部门的监督") := rfl
example : check_22f965fc617c_35 (fun _ => true) true true = none := rfl
example : check_22f965fc617c_35 (fun _ => false) true false = none := rfl
example : check_22f965fc617c_35 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
