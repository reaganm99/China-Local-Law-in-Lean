import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第五十四条（节选）　盲人、肢体重残人士携带的导盲犬、扶助犬，不受本条例关于禁养犬、禁止携带犬只进入有关场所、携带犬只出户时间和乘坐公共交通工具的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_6bfb76cfe082_54 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_6bfb76cfe082_54 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_6bfb76cfe082_54 × String) :=
  if sameMatter && applies "盲人、肢体重残人士携带的导盲犬、扶助犬，" && !hasException then some (.restrictionLifted, "本条例关于禁养犬、禁止携带犬只进入有关场所、携带犬只出户时间和乘坐公共交通工具的限制") else none
theorem rule_6bfb76cfe082_54 (s : String → Bool) (linked excepted : Bool) :
    check_6bfb76cfe082_54 s linked excepted = some (.restrictionLifted, "本条例关于禁养犬、禁止携带犬只进入有关场所、携带犬只出户时间和乘坐公共交通工具的限制") ↔
    linked = true ∧ s "盲人、肢体重残人士携带的导盲犬、扶助犬，" = true ∧ excepted = false := by
  simp [check_6bfb76cfe082_54, and_assoc]
example : check_6bfb76cfe082_54 (fun _ => true) true false = some (.restrictionLifted, "本条例关于禁养犬、禁止携带犬只进入有关场所、携带犬只出户时间和乘坐公共交通工具的限制") := rfl
example : check_6bfb76cfe082_54 (fun _ => true) true true = none := rfl
example : check_6bfb76cfe082_54 (fun _ => false) true false = none := rfl
example : check_6bfb76cfe082_54 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
