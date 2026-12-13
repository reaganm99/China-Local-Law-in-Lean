import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十九条（节选）　运送遗体的殡仪车辆在城市市区内通行不受时间限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_db227fe0cec8_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_db227fe0cec8_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_db227fe0cec8_19 × String) :=
  if sameMatter && applies "运送遗体的殡仪车辆在城市市区内通行" && !hasException then some (.restrictionLifted, "时间限制") else none
theorem rule_db227fe0cec8_19 (s : String → Bool) (linked excepted : Bool) :
    check_db227fe0cec8_19 s linked excepted = some (.restrictionLifted, "时间限制") ↔
    linked = true ∧ s "运送遗体的殡仪车辆在城市市区内通行" = true ∧ excepted = false := by
  simp [check_db227fe0cec8_19, and_assoc]
example : check_db227fe0cec8_19 (fun _ => true) true false = some (.restrictionLifted, "时间限制") := rfl
example : check_db227fe0cec8_19 (fun _ => true) true true = none := rfl
example : check_db227fe0cec8_19 (fun _ => false) true false = none := rfl
example : check_db227fe0cec8_19 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
