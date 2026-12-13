import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十六条（节选）　乡、民族乡、镇人民代表大会主席、副主席的工作受本级人民代表大会的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_2469a33f4d6e_36 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2469a33f4d6e_36 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2469a33f4d6e_36 × String) :=
  if sameMatter && applies "乡、民族乡、镇人民代表大会主席、副主席的工作" && !hasException then some (.oversight, "本级人民代表大会的监督") else none
theorem rule_2469a33f4d6e_36 (s : String → Bool) (linked excepted : Bool) :
    check_2469a33f4d6e_36 s linked excepted = some (.oversight, "本级人民代表大会的监督") ↔
    linked = true ∧ s "乡、民族乡、镇人民代表大会主席、副主席的工作" = true ∧ excepted = false := by
  simp [check_2469a33f4d6e_36, and_assoc]
example : check_2469a33f4d6e_36 (fun _ => true) true false = some (.oversight, "本级人民代表大会的监督") := rfl
example : check_2469a33f4d6e_36 (fun _ => true) true true = none := rfl
example : check_2469a33f4d6e_36 (fun _ => false) true false = none := rfl
example : check_2469a33f4d6e_36 (fun _ => true) false false = none := rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十二条（节选）　乡、民族乡、镇人民代表大会代表，在人民代表大会及其各种会议上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_2469a33f4d6e_42 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2469a33f4d6e_42 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2469a33f4d6e_42 × String) :=
  if sameMatter && applies "乡、民族乡、镇人民代表大会代表，在人民代表大会及其各种会议上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_2469a33f4d6e_42 (s : String → Bool) (linked excepted : Bool) :
    check_2469a33f4d6e_42 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "乡、民族乡、镇人民代表大会代表，在人民代表大会及其各种会议上的发言和表决，" = true ∧ excepted = false := by
  simp [check_2469a33f4d6e_42, and_assoc]
example : check_2469a33f4d6e_42 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_2469a33f4d6e_42 (fun _ => true) true true = none := rfl
example : check_2469a33f4d6e_42 (fun _ => false) true false = none := rfl
example : check_2469a33f4d6e_42 (fun _ => true) false false = none := rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第七条（节选）　常委会组成人员在会议上的发言和表决、列席会议的人大代表的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_e4757f3902c2_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_e4757f3902c2_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_e4757f3902c2_7 × String) :=
  if sameMatter && applies "常委会组成人员在会议上的发言和表决、列席会议的人大代表的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_e4757f3902c2_7 (s : String → Bool) (linked excepted : Bool) :
    check_e4757f3902c2_7 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "常委会组成人员在会议上的发言和表决、列席会议的人大代表的发言，" = true ∧ excepted = false := by
  simp [check_e4757f3902c2_7, and_assoc]
example : check_e4757f3902c2_7 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_e4757f3902c2_7 (fun _ => true) true true = none := rfl
example : check_e4757f3902c2_7 (fun _ => false) true false = none := rfl
example : check_e4757f3902c2_7 (fun _ => true) false false = none := rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第五条（节选）　电网规划建设、供用电设施、供用电关系受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_9b38fdc929af_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_9b38fdc929af_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_9b38fdc929af_5 × String) :=
  if sameMatter && applies "电网规划建设、供用电设施、供用电关系" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_9b38fdc929af_5 (s : String → Bool) (linked excepted : Bool) :
    check_9b38fdc929af_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "电网规划建设、供用电设施、供用电关系" = true ∧ excepted = false := by
  simp [check_9b38fdc929af_5, and_assoc]
example : check_9b38fdc929af_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_9b38fdc929af_5 (fun _ => true) true true = none := rfl
example : check_9b38fdc929af_5 (fun _ => false) true false = none := rfl
example : check_9b38fdc929af_5 (fun _ => true) false false = none := rfl

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第十条（节选）　人大街道工委的工作受本辖区代表和人民群众的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_678f18e02841_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_678f18e02841_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_678f18e02841_10 × String) :=
  if sameMatter && applies "人大街道工委的工作" && !hasException then some (.oversight, "本辖区代表和人民群众的监督") else none
theorem rule_678f18e02841_10 (s : String → Bool) (linked excepted : Bool) :
    check_678f18e02841_10 s linked excepted = some (.oversight, "本辖区代表和人民群众的监督") ↔
    linked = true ∧ s "人大街道工委的工作" = true ∧ excepted = false := by
  simp [check_678f18e02841_10, and_assoc]
example : check_678f18e02841_10 (fun _ => true) true false = some (.oversight, "本辖区代表和人民群众的监督") := rfl
example : check_678f18e02841_10 (fun _ => true) true true = none := rfl
example : check_678f18e02841_10 (fun _ => false) true false = none := rfl
example : check_678f18e02841_10 (fun _ => true) false false = none := rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十一条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_a75e051f3c19_11 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_a75e051f3c19_11 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_a75e051f3c19_11 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_a75e051f3c19_11 (s : String → Bool) (linked excepted : Bool) :
    check_a75e051f3c19_11 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_a75e051f3c19_11, and_assoc]
example : check_a75e051f3c19_11 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_a75e051f3c19_11 (fun _ => true) true true = none := rfl
example : check_a75e051f3c19_11 (fun _ => false) true false = none := rfl
example : check_a75e051f3c19_11 (fun _ => true) false false = none := rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第六条（节选）　依法设置和发布的户外广告受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_48c03fe9e630_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_48c03fe9e630_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_48c03fe9e630_6 × String) :=
  if sameMatter && applies "依法设置和发布的户外广告" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_48c03fe9e630_6 (s : String → Bool) (linked excepted : Bool) :
    check_48c03fe9e630_6 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "依法设置和发布的户外广告" = true ∧ excepted = false := by
  simp [check_48c03fe9e630_6, and_assoc]
example : check_48c03fe9e630_6 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_48c03fe9e630_6 (fun _ => true) true true = none := rfl
example : check_48c03fe9e630_6 (fun _ => false) true false = none := rfl
example : check_48c03fe9e630_6 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
