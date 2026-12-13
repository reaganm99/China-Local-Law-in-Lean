import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十九条（节选）　科学技术工作者依法取得的知识产权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_a73b39daba73_19 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a73b39daba73_19 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a73b39daba73_19 × String) :=
  if sameMatter && applies "科学技术工作者依法取得的知识产权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_a73b39daba73_19 (s : String → Bool) (linked excepted : Bool) :
    check_a73b39daba73_19 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "科学技术工作者依法取得的知识产权" = true ∧ excepted = false := by
  simp [check_a73b39daba73_19, and_assoc]
example : check_a73b39daba73_19 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_a73b39daba73_19 (fun _ => true) true true = none := rfl
example : check_a73b39daba73_19 (fun _ => false) true false = none := rfl
example : check_a73b39daba73_19 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
