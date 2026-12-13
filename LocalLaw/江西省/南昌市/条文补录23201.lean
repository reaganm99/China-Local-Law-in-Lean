import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第八条（节选）　森林公园经营机构的合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_edc15a268f3c_8 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_edc15a268f3c_8 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_edc15a268f3c_8 × String) :=
  if sameMatter && applies "森林公园经营机构的合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_edc15a268f3c_8 (s : String → Bool) (linked excepted : Bool) :
    check_edc15a268f3c_8 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "森林公园经营机构的合法权益" = true ∧ excepted = false := by
  simp [check_edc15a268f3c_8, and_assoc]
example : check_edc15a268f3c_8 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_edc15a268f3c_8 (fun _ => true) true true = none := rfl
example : check_edc15a268f3c_8 (fun _ => false) true false = none := rfl
example : check_edc15a268f3c_8 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
