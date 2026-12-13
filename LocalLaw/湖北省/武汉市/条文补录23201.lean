import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十九条（节选）　红十字会财产的收入和使用情况，依法接受人民政府审计、财政等部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_40b5b63a820c_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_40b5b63a820c_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_40b5b63a820c_19 × String) :=
  if sameMatter && applies "红十字会财产的收入和使用情况，依法" && !hasException then some (.oversight, "人民政府审计、财政等部门的监督") else none
theorem rule_40b5b63a820c_19 (s : String → Bool) (linked excepted : Bool) :
    check_40b5b63a820c_19 s linked excepted = some (.oversight, "人民政府审计、财政等部门的监督") ↔
    linked = true ∧ s "红十字会财产的收入和使用情况，依法" = true ∧ excepted = false := by
  simp [check_40b5b63a820c_19, and_assoc]
example : check_40b5b63a820c_19 (fun _ => true) true false = some (.oversight, "人民政府审计、财政等部门的监督") := rfl
example : check_40b5b63a820c_19 (fun _ => true) true true = none := rfl
example : check_40b5b63a820c_19 (fun _ => false) true false = none := rfl
example : check_40b5b63a820c_19 (fun _ => true) false false = none := rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第五条（节选）　前款规定不受第四条规定限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_26b473cc0db1_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_26b473cc0db1_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_26b473cc0db1_5 × String) :=
  if sameMatter && applies "前款规定" && !hasException then some (.restrictionLifted, "第四条规定限制") else none
theorem rule_26b473cc0db1_5 (s : String → Bool) (linked excepted : Bool) :
    check_26b473cc0db1_5 s linked excepted = some (.restrictionLifted, "第四条规定限制") ↔
    linked = true ∧ s "前款规定" = true ∧ excepted = false := by
  simp [check_26b473cc0db1_5, and_assoc]
example : check_26b473cc0db1_5 (fun _ => true) true false = some (.restrictionLifted, "第四条规定限制") := rfl
example : check_26b473cc0db1_5 (fun _ => true) true true = none := rfl
example : check_26b473cc0db1_5 (fun _ => false) true false = none := rfl
example : check_26b473cc0db1_5 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
