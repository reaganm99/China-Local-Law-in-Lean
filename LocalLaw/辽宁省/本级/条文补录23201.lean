import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第六条（节选）　农业集体经济组织的发包权和承包者的承包经营权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_77494c24e603_6 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_77494c24e603_6 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_77494c24e603_6 × String) :=
  if sameMatter && applies "农业集体经济组织的发包权和承包者的承包经营权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_77494c24e603_6 (s : String → Bool) (linked excepted : Bool) :
    check_77494c24e603_6 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "农业集体经济组织的发包权和承包者的承包经营权" = true ∧ excepted = false := by
  simp [check_77494c24e603_6, and_assoc]
example : check_77494c24e603_6 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_77494c24e603_6 (fun _ => true) true true = none := rfl
example : check_77494c24e603_6 (fun _ => false) true false = none := rfl
example : check_77494c24e603_6 (fun _ => true) false false = none := rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十五条（节选）　红十字会建立健全经费审查监督制度和财务管理制度，并将经费来源和使用情况以及财产管理状况等每年向理事会报告，依法接受本级人民政府财政、审计部门的检查监督。
监督主体与受监督对象
-/
inductive ExpressRelation_1a986b50da23_15 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1a986b50da23_15 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1a986b50da23_15 × String) :=
  if sameMatter && applies "红十字会建立健全经费审查监督制度和财务管理制度，并将经费来源和使用情况以及财产管理状况等每年向理事会报告，依法" && !hasException then some (.oversight, "本级人民政府财政、审计部门的检查监督") else none
theorem rule_1a986b50da23_15 (s : String → Bool) (linked excepted : Bool) :
    check_1a986b50da23_15 s linked excepted = some (.oversight, "本级人民政府财政、审计部门的检查监督") ↔
    linked = true ∧ s "红十字会建立健全经费审查监督制度和财务管理制度，并将经费来源和使用情况以及财产管理状况等每年向理事会报告，依法" = true ∧ excepted = false := by
  simp [check_1a986b50da23_15, and_assoc]
example : check_1a986b50da23_15 (fun _ => true) true false = some (.oversight, "本级人民政府财政、审计部门的检查监督") := rfl
example : check_1a986b50da23_15 (fun _ => true) true true = none := rfl
example : check_1a986b50da23_15 (fun _ => false) true false = none := rfl
example : check_1a986b50da23_15 (fun _ => true) false false = none := rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第七条（节选）　流动人口的人身权利、财产权利以及其他合法权益受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_b3c01b660b25_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_b3c01b660b25_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_b3c01b660b25_7 × String) :=
  if sameMatter && applies "流动人口的人身权利、财产权利以及其他合法权益" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_b3c01b660b25_7 (s : String → Bool) (linked excepted : Bool) :
    check_b3c01b660b25_7 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "流动人口的人身权利、财产权利以及其他合法权益" = true ∧ excepted = false := by
  simp [check_b3c01b660b25_7, and_assoc]
example : check_b3c01b660b25_7 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_b3c01b660b25_7 (fun _ => true) true true = none := rfl
example : check_b3c01b660b25_7 (fun _ => false) true false = none := rfl
example : check_b3c01b660b25_7 (fun _ => true) false false = none := rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第八条（节选）　行政执法活动依法接受社会和有关国家机关的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_3c0159d4cd24_8 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_3c0159d4cd24_8 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_3c0159d4cd24_8 × String) :=
  if sameMatter && applies "行政执法活动依法" && !hasException then some (.oversight, "社会和有关国家机关的监督") else none
theorem rule_3c0159d4cd24_8 (s : String → Bool) (linked excepted : Bool) :
    check_3c0159d4cd24_8 s linked excepted = some (.oversight, "社会和有关国家机关的监督") ↔
    linked = true ∧ s "行政执法活动依法" = true ∧ excepted = false := by
  simp [check_3c0159d4cd24_8, and_assoc]
example : check_3c0159d4cd24_8 (fun _ => true) true false = some (.oversight, "社会和有关国家机关的监督") := rfl
example : check_3c0159d4cd24_8 (fun _ => true) true true = none := rfl
example : check_3c0159d4cd24_8 (fun _ => false) true false = none := rfl
example : check_3c0159d4cd24_8 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
