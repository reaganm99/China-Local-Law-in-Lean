import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第二条（节选）　凡对在本省的单位和个人违纪、违法和犯罪的行为，依法进行控告、检举的公民（以下简称举报人），其举报权利及其他合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_a748fcf009d4_2 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a748fcf009d4_2 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a748fcf009d4_2 × String) :=
  if sameMatter && applies "凡对在本省的单位和个人违纪、违法和犯罪的行为，依法进行控告、检举的公民（以下简称举报人），其举报权利及其他合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_a748fcf009d4_2 (s : String → Bool) (linked excepted : Bool) :
    check_a748fcf009d4_2 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "凡对在本省的单位和个人违纪、违法和犯罪的行为，依法进行控告、检举的公民（以下简称举报人），其举报权利及其他合法权益" = true ∧ excepted = false := by
  simp [check_a748fcf009d4_2, and_assoc]
example : check_a748fcf009d4_2 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_a748fcf009d4_2 (fun _ => true) true true = none := rfl
example : check_a748fcf009d4_2 (fun _ => false) true false = none := rfl
example : check_a748fcf009d4_2 (fun _ => true) false false = none := rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十六条（节选）　代表在人民代表大会各种会议上的发言和表决，在人民代表大会常务委员会会议及其组织的各种会议上的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_edbfb52739d6_26 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_edbfb52739d6_26 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_edbfb52739d6_26 × String) :=
  if sameMatter && applies "代表在人民代表大会各种会议上的发言和表决，在人民代表大会常务委员会会议及其组织的各种会议上的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_edbfb52739d6_26 (s : String → Bool) (linked excepted : Bool) :
    check_edbfb52739d6_26 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "代表在人民代表大会各种会议上的发言和表决，在人民代表大会常务委员会会议及其组织的各种会议上的发言，" = true ∧ excepted = false := by
  simp [check_edbfb52739d6_26, and_assoc]
example : check_edbfb52739d6_26 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_edbfb52739d6_26 (fun _ => true) true true = none := rfl
example : check_edbfb52739d6_26 (fun _ => false) true false = none := rfl
example : check_edbfb52739d6_26 (fun _ => true) false false = none := rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第九条（节选）　广播电视工作者依法从事广播电视活动受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_3c7c0a43d31e_9 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_3c7c0a43d31e_9 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_3c7c0a43d31e_9 × String) :=
  if sameMatter && applies "广播电视工作者依法从事广播电视活动" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_3c7c0a43d31e_9 (s : String → Bool) (linked excepted : Bool) :
    check_3c7c0a43d31e_9 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "广播电视工作者依法从事广播电视活动" = true ∧ excepted = false := by
  simp [check_3c7c0a43d31e_9, and_assoc]
example : check_3c7c0a43d31e_9 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_3c7c0a43d31e_9 (fun _ => true) true true = none := rfl
example : check_3c7c0a43d31e_9 (fun _ => false) true false = none := rfl
example : check_3c7c0a43d31e_9 (fun _ => true) false false = none := rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第五条（节选）　县级以上人民政府统计机构和乡（镇）、街道统计人员受本级人民政府和上级人民政府统计机构的双重领导，在统计业务上以上级人民政府统计机构的领导为主。
领导关系与事项归属
-/
inductive ExpressRelation_a56f8a6a5c0d_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a56f8a6a5c0d_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a56f8a6a5c0d_5 × String) :=
  if sameMatter && applies "县级以上人民政府统计机构和乡（镇）、街道统计人员" && !hasException then some (.leadership, "本级人民政府和上级人民政府统计机构的双重领导") else none
theorem rule_a56f8a6a5c0d_5 (s : String → Bool) (linked excepted : Bool) :
    check_a56f8a6a5c0d_5 s linked excepted = some (.leadership, "本级人民政府和上级人民政府统计机构的双重领导") ↔
    linked = true ∧ s "县级以上人民政府统计机构和乡（镇）、街道统计人员" = true ∧ excepted = false := by
  simp [check_a56f8a6a5c0d_5, and_assoc]
example : check_a56f8a6a5c0d_5 (fun _ => true) true false = some (.leadership, "本级人民政府和上级人民政府统计机构的双重领导") := rfl
example : check_a56f8a6a5c0d_5 (fun _ => true) true true = none := rfl
example : check_a56f8a6a5c0d_5 (fun _ => false) true false = none := rfl
example : check_a56f8a6a5c0d_5 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
