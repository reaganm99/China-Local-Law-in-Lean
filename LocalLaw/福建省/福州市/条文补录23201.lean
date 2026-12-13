import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十条（节选）　出让新增土地使用权的收入，由同级财政专户存储，专项用于防洪工程的建设、维护和管理，并接受审计、财政部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_934be0f954a0_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_934be0f954a0_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_934be0f954a0_10 × String) :=
  if sameMatter && applies "出让新增土地使用权的收入，由同级财政专户存储，专项用于防洪工程的建设、维护和管理，并" && !hasException then some (.oversight, "审计、财政部门的监督") else none
theorem rule_934be0f954a0_10 (s : String → Bool) (linked excepted : Bool) :
    check_934be0f954a0_10 s linked excepted = some (.oversight, "审计、财政部门的监督") ↔
    linked = true ∧ s "出让新增土地使用权的收入，由同级财政专户存储，专项用于防洪工程的建设、维护和管理，并" = true ∧ excepted = false := by
  simp [check_934be0f954a0_10, and_assoc]
example : check_934be0f954a0_10 (fun _ => true) true false = some (.oversight, "审计、财政部门的监督") := rfl
example : check_934be0f954a0_10 (fun _ => true) true true = none := rfl
example : check_934be0f954a0_10 (fun _ => false) true false = none := rfl
example : check_934be0f954a0_10 (fun _ => true) false false = none := rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第九条（节选）　经营者的合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_f7de1b83eb1d_9 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_f7de1b83eb1d_9 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_f7de1b83eb1d_9 × String) :=
  if sameMatter && applies "经营者的合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_f7de1b83eb1d_9 (s : String → Bool) (linked excepted : Bool) :
    check_f7de1b83eb1d_9 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "经营者的合法权益" = true ∧ excepted = false := by
  simp [check_f7de1b83eb1d_9, and_assoc]
example : check_f7de1b83eb1d_9 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_f7de1b83eb1d_9 (fun _ => true) true true = none := rfl
example : check_f7de1b83eb1d_9 (fun _ => false) true false = none := rfl
example : check_f7de1b83eb1d_9 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
