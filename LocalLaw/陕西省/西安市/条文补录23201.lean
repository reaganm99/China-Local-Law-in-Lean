import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十八条（节选）　土地储备专项资金的使用，接受财政、审计部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_24c136789d16_18 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_24c136789d16_18 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_24c136789d16_18 × String) :=
  if sameMatter && applies "土地储备专项资金的使用，" && !hasException then some (.oversight, "财政、审计部门的监督") else none
theorem rule_24c136789d16_18 (s : String → Bool) (linked excepted : Bool) :
    check_24c136789d16_18 s linked excepted = some (.oversight, "财政、审计部门的监督") ↔
    linked = true ∧ s "土地储备专项资金的使用，" = true ∧ excepted = false := by
  simp [check_24c136789d16_18, and_assoc]
example : check_24c136789d16_18 (fun _ => true) true false = some (.oversight, "财政、审计部门的监督") := rfl
example : check_24c136789d16_18 (fun _ => true) true true = none := rfl
example : check_24c136789d16_18 (fun _ => false) true false = none := rfl
example : check_24c136789d16_18 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
