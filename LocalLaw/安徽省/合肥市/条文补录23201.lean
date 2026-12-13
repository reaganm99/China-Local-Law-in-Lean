import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十九条（节选）　城市轨道交通建设运营单位依法对城市轨道交通设施用地的地上、地下空间实施土地综合开发，其收益用于城市轨道交通发展，并接受财政、审计等部门监督。
监督主体与受监督对象
-/
inductive ExpressRelation_e1d4b77b5a38_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_e1d4b77b5a38_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_e1d4b77b5a38_19 × String) :=
  if sameMatter && applies "城市轨道交通建设运营单位依法对城市轨道交通设施用地的地上、地下空间实施土地综合开发，其收益用于城市轨道交通发展，并" && !hasException then some (.oversight, "财政、审计等部门监督") else none
theorem rule_e1d4b77b5a38_19 (s : String → Bool) (linked excepted : Bool) :
    check_e1d4b77b5a38_19 s linked excepted = some (.oversight, "财政、审计等部门监督") ↔
    linked = true ∧ s "城市轨道交通建设运营单位依法对城市轨道交通设施用地的地上、地下空间实施土地综合开发，其收益用于城市轨道交通发展，并" = true ∧ excepted = false := by
  simp [check_e1d4b77b5a38_19, and_assoc]
example : check_e1d4b77b5a38_19 (fun _ => true) true false = some (.oversight, "财政、审计等部门监督") := rfl
example : check_e1d4b77b5a38_19 (fun _ => true) true true = none := rfl
example : check_e1d4b77b5a38_19 (fun _ => false) true false = none := rfl
example : check_e1d4b77b5a38_19 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
