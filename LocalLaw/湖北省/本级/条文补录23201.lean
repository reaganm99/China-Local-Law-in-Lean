import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_8ce4bcdbcd26_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_8ce4bcdbcd26_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_8ce4bcdbcd26_10 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_8ce4bcdbcd26_10 (s : String → Bool) (linked excepted : Bool) :
    check_8ce4bcdbcd26_10 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_8ce4bcdbcd26_10, and_assoc]
example : check_8ce4bcdbcd26_10 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_8ce4bcdbcd26_10 (fun _ => true) true true = none := rfl
example : check_8ce4bcdbcd26_10 (fun _ => false) true false = none := rfl
example : check_8ce4bcdbcd26_10 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
