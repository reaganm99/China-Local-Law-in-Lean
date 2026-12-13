import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第二十一条（节选）　县级以上红十字会履行职责等情况，依法接受同级人民政府的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_91d7f8d04b25_21 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_91d7f8d04b25_21 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_91d7f8d04b25_21 × String) :=
  if sameMatter && applies "县级以上红十字会履行职责等情况，依法" && !hasException then some (.oversight, "同级人民政府的监督") else none
theorem rule_91d7f8d04b25_21 (s : String → Bool) (linked excepted : Bool) :
    check_91d7f8d04b25_21 s linked excepted = some (.oversight, "同级人民政府的监督") ↔
    linked = true ∧ s "县级以上红十字会履行职责等情况，依法" = true ∧ excepted = false := by
  simp [check_91d7f8d04b25_21, and_assoc]
example : check_91d7f8d04b25_21 (fun _ => true) true false = some (.oversight, "同级人民政府的监督") := rfl
example : check_91d7f8d04b25_21 (fun _ => true) true true = none := rfl
example : check_91d7f8d04b25_21 (fun _ => false) true false = none := rfl
example : check_91d7f8d04b25_21 (fun _ => true) false false = none := rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第四条（节选）　公民、法人和其他组织均可在本省行政区域内依法从事技术交易活动，不受地域、行业和经营范围的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_ddacd40fa304_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_ddacd40fa304_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_ddacd40fa304_4 × String) :=
  if sameMatter && applies "公民、法人和其他组织均可在本省行政区域内依法从事技术交易活动，" && !hasException then some (.restrictionLifted, "地域、行业和经营范围的限制") else none
theorem rule_ddacd40fa304_4 (s : String → Bool) (linked excepted : Bool) :
    check_ddacd40fa304_4 s linked excepted = some (.restrictionLifted, "地域、行业和经营范围的限制") ↔
    linked = true ∧ s "公民、法人和其他组织均可在本省行政区域内依法从事技术交易活动，" = true ∧ excepted = false := by
  simp [check_ddacd40fa304_4, and_assoc]
example : check_ddacd40fa304_4 (fun _ => true) true false = some (.restrictionLifted, "地域、行业和经营范围的限制") := rfl
example : check_ddacd40fa304_4 (fun _ => true) true true = none := rfl
example : check_ddacd40fa304_4 (fun _ => false) true false = none := rfl
example : check_ddacd40fa304_4 (fun _ => true) false false = none := rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第二十一条（节选）　科协经费的使用执行国家有关规定，专款专用，并接受有关部门的审计、检查和监督。
监督主体与受监督对象
-/
inductive ExpressRelation_ac090430a75e_21 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_ac090430a75e_21 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_ac090430a75e_21 × String) :=
  if sameMatter && applies "科协经费的使用执行国家有关规定，专款专用，并" && !hasException then some (.oversight, "有关部门的审计、检查和监督") else none
theorem rule_ac090430a75e_21 (s : String → Bool) (linked excepted : Bool) :
    check_ac090430a75e_21 s linked excepted = some (.oversight, "有关部门的审计、检查和监督") ↔
    linked = true ∧ s "科协经费的使用执行国家有关规定，专款专用，并" = true ∧ excepted = false := by
  simp [check_ac090430a75e_21, and_assoc]
example : check_ac090430a75e_21 (fun _ => true) true false = some (.oversight, "有关部门的审计、检查和监督") := rfl
example : check_ac090430a75e_21 (fun _ => true) true true = none := rfl
example : check_ac090430a75e_21 (fun _ => false) true false = none := rfl
example : check_ac090430a75e_21 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
