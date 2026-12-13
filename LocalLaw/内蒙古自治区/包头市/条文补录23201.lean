import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十五条（节选）　开发区财政按一级财政管理，金库独立运作，单独进行财政年度预决算，依法接受有关部门监督。
监督主体与受监督对象
-/
inductive ExpressRelation_5fef78e1f209_15 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_5fef78e1f209_15 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_5fef78e1f209_15 × String) :=
  if sameMatter && applies "开发区财政按一级财政管理，金库独立运作，单独进行财政年度预决算，依法" && !hasException then some (.oversight, "有关部门监督") else none
theorem rule_5fef78e1f209_15 (s : String → Bool) (linked excepted : Bool) :
    check_5fef78e1f209_15 s linked excepted = some (.oversight, "有关部门监督") ↔
    linked = true ∧ s "开发区财政按一级财政管理，金库独立运作，单独进行财政年度预决算，依法" = true ∧ excepted = false := by
  simp [check_5fef78e1f209_15, and_assoc]
example : check_5fef78e1f209_15 (fun _ => true) true false = some (.oversight, "有关部门监督") := rfl
example : check_5fef78e1f209_15 (fun _ => true) true true = none := rfl
example : check_5fef78e1f209_15 (fun _ => false) true false = none := rfl
example : check_5fef78e1f209_15 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
