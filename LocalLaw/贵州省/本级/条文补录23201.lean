import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第七条（节选）　归侨、侨眷依法成立的归国华侨联合会、归侨侨眷联合会和依法设立的企业事业单位、社会团体、其他组织及其拥有的合法财产，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_a0ab15c35129_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a0ab15c35129_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a0ab15c35129_7 × String) :=
  if sameMatter && applies "归侨、侨眷依法成立的归国华侨联合会、归侨侨眷联合会和依法设立的企业事业单位、社会团体、其他组织及其拥有的合法财产，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_a0ab15c35129_7 (s : String → Bool) (linked excepted : Bool) :
    check_a0ab15c35129_7 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "归侨、侨眷依法成立的归国华侨联合会、归侨侨眷联合会和依法设立的企业事业单位、社会团体、其他组织及其拥有的合法财产，" = true ∧ excepted = false := by
  simp [check_a0ab15c35129_7, and_assoc]
example : check_a0ab15c35129_7 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_a0ab15c35129_7 (fun _ => true) true true = none := rfl
example : check_a0ab15c35129_7 (fun _ => false) true false = none := rfl
example : check_a0ab15c35129_7 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
