import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十八条（节选）　农业技术推广人员进行技术咨询、技术培训、技术转让、技术承包等服务所得的合法收入受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_207bebde888f_18 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_207bebde888f_18 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_207bebde888f_18 × String) :=
  if sameMatter && applies "农业技术推广人员进行技术咨询、技术培训、技术转让、技术承包等服务所得的合法收入" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_207bebde888f_18 (s : String → Bool) (linked excepted : Bool) :
    check_207bebde888f_18 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "农业技术推广人员进行技术咨询、技术培训、技术转让、技术承包等服务所得的合法收入" = true ∧ excepted = false := by
  simp [check_207bebde888f_18, and_assoc]
example : check_207bebde888f_18 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_207bebde888f_18 (fun _ => true) true true = none := rfl
example : check_207bebde888f_18 (fun _ => false) true false = none := rfl
example : check_207bebde888f_18 (fun _ => true) false false = none := rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_23bea56af515_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_23bea56af515_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_23bea56af515_10 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_23bea56af515_10 (s : String → Bool) (linked excepted : Bool) :
    check_23bea56af515_10 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_23bea56af515_10, and_assoc]
example : check_23bea56af515_10 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_23bea56af515_10 (fun _ => true) true true = none := rfl
example : check_23bea56af515_10 (fun _ => false) true false = none := rfl
example : check_23bea56af515_10 (fun _ => true) false false = none := rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第五条（节选）　归侨、侨眷享有的合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_91da483a32ec_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_91da483a32ec_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_91da483a32ec_5 × String) :=
  if sameMatter && applies "归侨、侨眷享有的合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_91da483a32ec_5 (s : String → Bool) (linked excepted : Bool) :
    check_91da483a32ec_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "归侨、侨眷享有的合法权益" = true ∧ excepted = false := by
  simp [check_91da483a32ec_5, and_assoc]
example : check_91da483a32ec_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_91da483a32ec_5 (fun _ => true) true true = none := rfl
example : check_91da483a32ec_5 (fun _ => false) true false = none := rfl
example : check_91da483a32ec_5 (fun _ => true) false false = none := rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十七条（节选）　红十字会财产的收入和使用情况依法接受人民政府审计等部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_4a2b9f1a077d_37 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_4a2b9f1a077d_37 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_4a2b9f1a077d_37 × String) :=
  if sameMatter && applies "红十字会财产的收入和使用情况依法" && !hasException then some (.oversight, "人民政府审计等部门的监督") else none
theorem rule_4a2b9f1a077d_37 (s : String → Bool) (linked excepted : Bool) :
    check_4a2b9f1a077d_37 s linked excepted = some (.oversight, "人民政府审计等部门的监督") ↔
    linked = true ∧ s "红十字会财产的收入和使用情况依法" = true ∧ excepted = false := by
  simp [check_4a2b9f1a077d_37, and_assoc]
example : check_4a2b9f1a077d_37 (fun _ => true) true false = some (.oversight, "人民政府审计等部门的监督") := rfl
example : check_4a2b9f1a077d_37 (fun _ => true) true true = none := rfl
example : check_4a2b9f1a077d_37 (fun _ => false) true false = none := rfl
example : check_4a2b9f1a077d_37 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
