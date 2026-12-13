import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第七条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_2b47bed82cb9_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2b47bed82cb9_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2b47bed82cb9_7 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_2b47bed82cb9_7 (s : String → Bool) (linked excepted : Bool) :
    check_2b47bed82cb9_7 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_2b47bed82cb9_7, and_assoc]
example : check_2b47bed82cb9_7 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_2b47bed82cb9_7 (fun _ => true) true true = none := rfl
example : check_2b47bed82cb9_7 (fun _ => false) true false = none := rfl
example : check_2b47bed82cb9_7 (fun _ => true) false false = none := rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十五条（节选）　地方各级人民代表大会的代表，受选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_9dd5f7b353fc_55 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_9dd5f7b353fc_55 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_9dd5f7b353fc_55 × String) :=
  if sameMatter && applies "地方各级人民代表大会的代表，" && !hasException then some (.oversight, "选民或者原选举单位的监督") else none
theorem rule_9dd5f7b353fc_55 (s : String → Bool) (linked excepted : Bool) :
    check_9dd5f7b353fc_55 s linked excepted = some (.oversight, "选民或者原选举单位的监督") ↔
    linked = true ∧ s "地方各级人民代表大会的代表，" = true ∧ excepted = false := by
  simp [check_9dd5f7b353fc_55, and_assoc]
example : check_9dd5f7b353fc_55 (fun _ => true) true false = some (.oversight, "选民或者原选举单位的监督") := rfl
example : check_9dd5f7b353fc_55 (fun _ => true) true true = none := rfl
example : check_9dd5f7b353fc_55 (fun _ => false) true false = none := rfl
example : check_9dd5f7b353fc_55 (fun _ => true) false false = none := rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十九条（节选）　农村机电提灌设施受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_b6471b7a2ca4_29 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_b6471b7a2ca4_29 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_b6471b7a2ca4_29 × String) :=
  if sameMatter && applies "农村机电提灌设施" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_b6471b7a2ca4_29 (s : String → Bool) (linked excepted : Bool) :
    check_b6471b7a2ca4_29 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "农村机电提灌设施" = true ∧ excepted = false := by
  simp [check_b6471b7a2ca4_29, and_assoc]
example : check_b6471b7a2ca4_29 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_b6471b7a2ca4_29 (fun _ => true) true true = none := rfl
example : check_b6471b7a2ca4_29 (fun _ => false) true false = none := rfl
example : check_b6471b7a2ca4_29 (fun _ => true) false false = none := rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十六条（节选）　街道办事处、各类开发区（工业园区、产业园区）、功能区管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，接受本级人民代表大会及其常务委员会的审查监督。
监督主体与受监督对象
-/
inductive ExpressRelation_d224da2c6165_66 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d224da2c6165_66 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d224da2c6165_66 × String) :=
  if sameMatter && applies "街道办事处、各类开发区（工业园区、产业园区）、功能区管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，" && !hasException then some (.oversight, "本级人民代表大会及其常务委员会的审查监督") else none
theorem rule_d224da2c6165_66 (s : String → Bool) (linked excepted : Bool) :
    check_d224da2c6165_66 s linked excepted = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") ↔
    linked = true ∧ s "街道办事处、各类开发区（工业园区、产业园区）、功能区管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，" = true ∧ excepted = false := by
  simp [check_d224da2c6165_66, and_assoc]
example : check_d224da2c6165_66 (fun _ => true) true false = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") := rfl
example : check_d224da2c6165_66 (fun _ => true) true true = none := rfl
example : check_d224da2c6165_66 (fun _ => false) true false = none := rfl
example : check_d224da2c6165_66 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
