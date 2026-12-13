import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十一条（节选）　国家机关、企业事业单位、社会组织、农村集体经济组织、农民用水合作组织或者个人所有的水利工程由其自行维护和管理，并依法接受当地水行政主管部门的监督管理。
监督主体与受监督对象
-/
inductive ExpressRelation_9b95c1a0a03f_11 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_9b95c1a0a03f_11 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_9b95c1a0a03f_11 × String) :=
  if sameMatter && applies "国家机关、企业事业单位、社会组织、农村集体经济组织、农民用水合作组织或者个人所有的水利工程由其自行维护和管理，并依法" && !hasException then some (.oversight, "当地水行政主管部门的监督管理") else none
theorem rule_9b95c1a0a03f_11 (s : String → Bool) (linked excepted : Bool) :
    check_9b95c1a0a03f_11 s linked excepted = some (.oversight, "当地水行政主管部门的监督管理") ↔
    linked = true ∧ s "国家机关、企业事业单位、社会组织、农村集体经济组织、农民用水合作组织或者个人所有的水利工程由其自行维护和管理，并依法" = true ∧ excepted = false := by
  simp [check_9b95c1a0a03f_11, and_assoc]
example : check_9b95c1a0a03f_11 (fun _ => true) true false = some (.oversight, "当地水行政主管部门的监督管理") := rfl
example : check_9b95c1a0a03f_11 (fun _ => true) true true = none := rfl
example : check_9b95c1a0a03f_11 (fun _ => false) true false = none := rfl
example : check_9b95c1a0a03f_11 (fun _ => true) false false = none := rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十九条（节选）　县级以上红十字会接受社会捐赠及其使用情况，依法接受民政部门的监督；
监督主体与受监督对象
-/
inductive ExpressRelation_73c3d006b287_29 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_73c3d006b287_29 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_73c3d006b287_29 × String) :=
  if sameMatter && applies "县级以上红十字会接受社会捐赠及其使用情况，依法" && !hasException then some (.oversight, "民政部门的监督") else none
theorem rule_73c3d006b287_29 (s : String → Bool) (linked excepted : Bool) :
    check_73c3d006b287_29 s linked excepted = some (.oversight, "民政部门的监督") ↔
    linked = true ∧ s "县级以上红十字会接受社会捐赠及其使用情况，依法" = true ∧ excepted = false := by
  simp [check_73c3d006b287_29, and_assoc]
example : check_73c3d006b287_29 (fun _ => true) true false = some (.oversight, "民政部门的监督") := rfl
example : check_73c3d006b287_29 (fun _ => true) true true = none := rfl
example : check_73c3d006b287_29 (fun _ => false) true false = none := rfl
example : check_73c3d006b287_29 (fun _ => true) false false = none := rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第五条（节选）　县级以上人民政府的行政执法监督工作受同级人民代表大会及其常务委员会的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_c082dad216e7_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_c082dad216e7_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_c082dad216e7_5 × String) :=
  if sameMatter && applies "县级以上人民政府的行政执法监督工作" && !hasException then some (.oversight, "同级人民代表大会及其常务委员会的监督") else none
theorem rule_c082dad216e7_5 (s : String → Bool) (linked excepted : Bool) :
    check_c082dad216e7_5 s linked excepted = some (.oversight, "同级人民代表大会及其常务委员会的监督") ↔
    linked = true ∧ s "县级以上人民政府的行政执法监督工作" = true ∧ excepted = false := by
  simp [check_c082dad216e7_5, and_assoc]
example : check_c082dad216e7_5 (fun _ => true) true false = some (.oversight, "同级人民代表大会及其常务委员会的监督") := rfl
example : check_c082dad216e7_5 (fun _ => true) true true = none := rfl
example : check_c082dad216e7_5 (fun _ => false) true false = none := rfl
example : check_c082dad216e7_5 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
