import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十八条（节选）　城市道路照明设施维护、抢修专用车辆执行紧急抢修任务时，在保证交通安全畅通的情况下，不受行驶路线和行驶方向的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_8486c41c8afe_18 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_8486c41c8afe_18 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_8486c41c8afe_18 × String) :=
  if sameMatter && applies "城市道路照明设施维护、抢修专用车辆执行紧急抢修任务时，在保证交通安全畅通的情况下，" && !hasException then some (.restrictionLifted, "行驶路线和行驶方向的限制") else none
theorem rule_8486c41c8afe_18 (s : String → Bool) (linked excepted : Bool) :
    check_8486c41c8afe_18 s linked excepted = some (.restrictionLifted, "行驶路线和行驶方向的限制") ↔
    linked = true ∧ s "城市道路照明设施维护、抢修专用车辆执行紧急抢修任务时，在保证交通安全畅通的情况下，" = true ∧ excepted = false := by
  simp [check_8486c41c8afe_18, and_assoc]
example : check_8486c41c8afe_18 (fun _ => true) true false = some (.restrictionLifted, "行驶路线和行驶方向的限制") := rfl
example : check_8486c41c8afe_18 (fun _ => true) true true = none := rfl
example : check_8486c41c8afe_18 (fun _ => false) true false = none := rfl
example : check_8486c41c8afe_18 (fun _ => true) false false = none := rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十八条（节选）　城市道路养护、维修的专用车辆在执行任务时，凭公安交通管理部门核发的城市道路养护、维修的专用证件，在保证交通安全畅通情况下，不受行驶路线和行驶方向的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_5263dfcf94ea_18 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_5263dfcf94ea_18 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_5263dfcf94ea_18 × String) :=
  if sameMatter && applies "城市道路养护、维修的专用车辆在执行任务时，凭公安交通管理部门核发的城市道路养护、维修的专用证件，在保证交通安全畅通情况下，" && !hasException then some (.restrictionLifted, "行驶路线和行驶方向的限制") else none
theorem rule_5263dfcf94ea_18 (s : String → Bool) (linked excepted : Bool) :
    check_5263dfcf94ea_18 s linked excepted = some (.restrictionLifted, "行驶路线和行驶方向的限制") ↔
    linked = true ∧ s "城市道路养护、维修的专用车辆在执行任务时，凭公安交通管理部门核发的城市道路养护、维修的专用证件，在保证交通安全畅通情况下，" = true ∧ excepted = false := by
  simp [check_5263dfcf94ea_18, and_assoc]
example : check_5263dfcf94ea_18 (fun _ => true) true false = some (.restrictionLifted, "行驶路线和行驶方向的限制") := rfl
example : check_5263dfcf94ea_18 (fun _ => true) true true = none := rfl
example : check_5263dfcf94ea_18 (fun _ => false) true false = none := rfl
example : check_5263dfcf94ea_18 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
