import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第四条（节选）　专门委员会受省人民代表大会领导；
领导关系与事项归属
-/
inductive ExpressRelation_e2fabd448f96_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_e2fabd448f96_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_e2fabd448f96_4 × String) :=
  if sameMatter && applies "专门委员会" && !hasException then some (.leadership, "省人民代表大会领导") else none
theorem rule_e2fabd448f96_4 (s : String → Bool) (linked excepted : Bool) :
    check_e2fabd448f96_4 s linked excepted = some (.leadership, "省人民代表大会领导") ↔
    linked = true ∧ s "专门委员会" = true ∧ excepted = false := by
  simp [check_e2fabd448f96_4, and_assoc]
example : check_e2fabd448f96_4 (fun _ => true) true false = some (.leadership, "省人民代表大会领导") := rfl
example : check_e2fabd448f96_4 (fun _ => true) true true = none := rfl
example : check_e2fabd448f96_4 (fun _ => false) true false = none := rfl
example : check_e2fabd448f96_4 (fun _ => true) false false = none := rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第八条（节选）　县级选举委员会受本级人民代表大会常务委员会的领导。
领导关系与事项归属
-/
inductive ExpressRelation_85a0262c198f_8 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_85a0262c198f_8 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_85a0262c198f_8 × String) :=
  if sameMatter && applies "县级选举委员会" && !hasException then some (.leadership, "本级人民代表大会常务委员会的领导") else none
theorem rule_85a0262c198f_8 (s : String → Bool) (linked excepted : Bool) :
    check_85a0262c198f_8 s linked excepted = some (.leadership, "本级人民代表大会常务委员会的领导") ↔
    linked = true ∧ s "县级选举委员会" = true ∧ excepted = false := by
  simp [check_85a0262c198f_8, and_assoc]
example : check_85a0262c198f_8 (fun _ => true) true false = some (.leadership, "本级人民代表大会常务委员会的领导") := rfl
example : check_85a0262c198f_8 (fun _ => true) true true = none := rfl
example : check_85a0262c198f_8 (fun _ => false) true false = none := rfl
example : check_85a0262c198f_8 (fun _ => true) false false = none := rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十三条（节选）　因整治河道、航道进行采砂的，不受河道采砂规划限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_8acff79b0580_43 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_8acff79b0580_43 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_8acff79b0580_43 × String) :=
  if sameMatter && applies "因整治河道、航道进行采砂的，" && !hasException then some (.restrictionLifted, "河道采砂规划限制") else none
theorem rule_8acff79b0580_43 (s : String → Bool) (linked excepted : Bool) :
    check_8acff79b0580_43 s linked excepted = some (.restrictionLifted, "河道采砂规划限制") ↔
    linked = true ∧ s "因整治河道、航道进行采砂的，" = true ∧ excepted = false := by
  simp [check_8acff79b0580_43, and_assoc]
example : check_8acff79b0580_43 (fun _ => true) true false = some (.restrictionLifted, "河道采砂规划限制") := rfl
example : check_8acff79b0580_43 (fun _ => true) true true = none := rfl
example : check_8acff79b0580_43 (fun _ => false) true false = none := rfl
example : check_8acff79b0580_43 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
