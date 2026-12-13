import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第十条（节选）　常委会组成人员要密切联系群众和代表，听取他们的意见和要求，向市人大常委会反映情况，自觉接受代表和人民群众的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_bca6aa589918_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_bca6aa589918_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_bca6aa589918_10 × String) :=
  if sameMatter && applies "常委会组成人员要密切联系群众和代表，听取他们的意见和要求，向市人大常委会反映情况，自觉" && !hasException then some (.oversight, "代表和人民群众的监督") else none
theorem rule_bca6aa589918_10 (s : String → Bool) (linked excepted : Bool) :
    check_bca6aa589918_10 s linked excepted = some (.oversight, "代表和人民群众的监督") ↔
    linked = true ∧ s "常委会组成人员要密切联系群众和代表，听取他们的意见和要求，向市人大常委会反映情况，自觉" = true ∧ excepted = false := by
  simp [check_bca6aa589918_10, and_assoc]
example : check_bca6aa589918_10 (fun _ => true) true false = some (.oversight, "代表和人民群众的监督") := rfl
example : check_bca6aa589918_10 (fun _ => true) true true = none := rfl
example : check_bca6aa589918_10 (fun _ => false) true false = none := rfl
example : check_bca6aa589918_10 (fun _ => true) false false = none := rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十一条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，列席会议的市人民代表大会代表、全国人民代表大会代表在常务委员会会议上的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_69b9fa6a7fff_41 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_69b9fa6a7fff_41 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_69b9fa6a7fff_41 × String) :=
  if sameMatter && applies "常务委员会组成人员在常务委员会会议上的发言和表决，列席会议的市人民代表大会代表、全国人民代表大会代表在常务委员会会议上的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_69b9fa6a7fff_41 (s : String → Bool) (linked excepted : Bool) :
    check_69b9fa6a7fff_41 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "常务委员会组成人员在常务委员会会议上的发言和表决，列席会议的市人民代表大会代表、全国人民代表大会代表在常务委员会会议上的发言，" = true ∧ excepted = false := by
  simp [check_69b9fa6a7fff_41, and_assoc]
example : check_69b9fa6a7fff_41 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_69b9fa6a7fff_41 (fun _ => true) true true = none := rfl
example : check_69b9fa6a7fff_41 (fun _ => false) true false = none := rfl
example : check_69b9fa6a7fff_41 (fun _ => true) false false = none := rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十三条（节选）　私营企业和个体工商户的合法财产，依法享有的名称权、知识产权，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_30c186e41709_23 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_30c186e41709_23 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_30c186e41709_23 × String) :=
  if sameMatter && applies "私营企业和个体工商户的合法财产，依法享有的名称权、知识产权，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_30c186e41709_23 (s : String → Bool) (linked excepted : Bool) :
    check_30c186e41709_23 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "私营企业和个体工商户的合法财产，依法享有的名称权、知识产权，" = true ∧ excepted = false := by
  simp [check_30c186e41709_23, and_assoc]
example : check_30c186e41709_23 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_30c186e41709_23 (fun _ => true) true true = none := rfl
example : check_30c186e41709_23 (fun _ => false) true false = none := rfl
example : check_30c186e41709_23 (fun _ => true) false false = none := rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十条（节选）　代表受原选区选民或者原选举单位的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_c2c574d595ee_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_c2c574d595ee_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_c2c574d595ee_10 × String) :=
  if sameMatter && applies "代表" && !hasException then some (.oversight, "原选区选民或者原选举单位的监督") else none
theorem rule_c2c574d595ee_10 (s : String → Bool) (linked excepted : Bool) :
    check_c2c574d595ee_10 s linked excepted = some (.oversight, "原选区选民或者原选举单位的监督") ↔
    linked = true ∧ s "代表" = true ∧ excepted = false := by
  simp [check_c2c574d595ee_10, and_assoc]
example : check_c2c574d595ee_10 (fun _ => true) true false = some (.oversight, "原选区选民或者原选举单位的监督") := rfl
example : check_c2c574d595ee_10 (fun _ => true) true true = none := rfl
example : check_c2c574d595ee_10 (fun _ => false) true false = none := rfl
example : check_c2c574d595ee_10 (fun _ => true) false false = none := rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十一条（节选）　农民工因请求支付劳动报酬或者工伤赔偿申请法律援助的，不受本条例规定的经济困难条件的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_6e07009da71d_11 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_6e07009da71d_11 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_6e07009da71d_11 × String) :=
  if sameMatter && applies "农民工因请求支付劳动报酬或者工伤赔偿申请法律援助的，" && !hasException then some (.restrictionLifted, "本条例规定的经济困难条件的限制") else none
theorem rule_6e07009da71d_11 (s : String → Bool) (linked excepted : Bool) :
    check_6e07009da71d_11 s linked excepted = some (.restrictionLifted, "本条例规定的经济困难条件的限制") ↔
    linked = true ∧ s "农民工因请求支付劳动报酬或者工伤赔偿申请法律援助的，" = true ∧ excepted = false := by
  simp [check_6e07009da71d_11, and_assoc]
example : check_6e07009da71d_11 (fun _ => true) true false = some (.restrictionLifted, "本条例规定的经济困难条件的限制") := rfl
example : check_6e07009da71d_11 (fun _ => true) true true = none := rfl
example : check_6e07009da71d_11 (fun _ => false) true false = none := rfl
example : check_6e07009da71d_11 (fun _ => true) false false = none := rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十八条（节选）　科普工作者依法抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_d02355c26278_28 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d02355c26278_28 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d02355c26278_28 × String) :=
  if sameMatter && applies "科普工作者依法抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_d02355c26278_28 (s : String → Bool) (linked excepted : Bool) :
    check_d02355c26278_28 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "科普工作者依法抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争" = true ∧ excepted = false := by
  simp [check_d02355c26278_28, and_assoc]
example : check_d02355c26278_28 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_d02355c26278_28 (fun _ => true) true true = none := rfl
example : check_d02355c26278_28 (fun _ => false) true false = none := rfl
example : check_d02355c26278_28 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
