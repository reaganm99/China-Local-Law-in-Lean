import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十八条（节选）　乡镇人民代表大会主席、副主席向本级人民代表大会负责，接受代表和选民的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_771f7932214d_28 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_771f7932214d_28 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_771f7932214d_28 × String) :=
  if sameMatter && applies "乡镇人民代表大会主席、副主席向本级人民代表大会负责，" && !hasException then some (.oversight, "代表和选民的监督") else none
theorem rule_771f7932214d_28 (s : String → Bool) (linked excepted : Bool) :
    check_771f7932214d_28 s linked excepted = some (.oversight, "代表和选民的监督") ↔
    linked = true ∧ s "乡镇人民代表大会主席、副主席向本级人民代表大会负责，" = true ∧ excepted = false := by
  simp [check_771f7932214d_28, and_assoc]
example : check_771f7932214d_28 (fun _ => true) true false = some (.oversight, "代表和选民的监督") := rfl
example : check_771f7932214d_28 (fun _ => true) true true = none := rfl
example : check_771f7932214d_28 (fun _ => false) true false = none := rfl
example : check_771f7932214d_28 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
