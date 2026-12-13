import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第七条（节选）　人才中介服务机构不受区域和所有制等限制，为各类人才和用人单位提供服务。
明示条件下不受特定限制
-/
inductive ExpressRelation_16809ba9a83b_7 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_16809ba9a83b_7 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_16809ba9a83b_7 × String) :=
  if sameMatter && applies "人才中介服务机构" && !hasException then some (.restrictionLifted, "区域和所有制等限制") else none
theorem rule_16809ba9a83b_7 (s : String → Bool) (linked excepted : Bool) :
    check_16809ba9a83b_7 s linked excepted = some (.restrictionLifted, "区域和所有制等限制") ↔
    linked = true ∧ s "人才中介服务机构" = true ∧ excepted = false := by
  simp [check_16809ba9a83b_7, and_assoc]
example : check_16809ba9a83b_7 (fun _ => true) true false = some (.restrictionLifted, "区域和所有制等限制") := rfl
example : check_16809ba9a83b_7 (fun _ => true) true true = none := rfl
example : check_16809ba9a83b_7 (fun _ => false) true false = none := rfl
example : check_16809ba9a83b_7 (fun _ => true) false false = none := rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十三条（节选）　市场主体经营自主权受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_5c38f80eb4a8_13 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_5c38f80eb4a8_13 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_5c38f80eb4a8_13 × String) :=
  if sameMatter && applies "市场主体经营自主权" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_5c38f80eb4a8_13 (s : String → Bool) (linked excepted : Bool) :
    check_5c38f80eb4a8_13 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "市场主体经营自主权" = true ∧ excepted = false := by
  simp [check_5c38f80eb4a8_13, and_assoc]
example : check_5c38f80eb4a8_13 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_5c38f80eb4a8_13 (fun _ => true) true true = none := rfl
example : check_5c38f80eb4a8_13 (fun _ => false) true false = none := rfl
example : check_5c38f80eb4a8_13 (fun _ => true) false false = none := rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第四条（节选）　县级以上人民政府统计部门受本级人民政府和上级统计部门的双重领导，业务上以上级统计部门的领导为主；
领导关系与事项归属
-/
inductive ExpressRelation_08ed4e88bc27_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_08ed4e88bc27_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_08ed4e88bc27_4 × String) :=
  if sameMatter && applies "县级以上人民政府统计部门" && !hasException then some (.leadership, "本级人民政府和上级统计部门的双重领导") else none
theorem rule_08ed4e88bc27_4 (s : String → Bool) (linked excepted : Bool) :
    check_08ed4e88bc27_4 s linked excepted = some (.leadership, "本级人民政府和上级统计部门的双重领导") ↔
    linked = true ∧ s "县级以上人民政府统计部门" = true ∧ excepted = false := by
  simp [check_08ed4e88bc27_4, and_assoc]
example : check_08ed4e88bc27_4 (fun _ => true) true false = some (.leadership, "本级人民政府和上级统计部门的双重领导") := rfl
example : check_08ed4e88bc27_4 (fun _ => true) true true = none := rfl
example : check_08ed4e88bc27_4 (fun _ => false) true false = none := rfl
example : check_08ed4e88bc27_4 (fun _ => true) false false = none := rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十二条（节选）　见义勇为基金会依照有关法律、法规和章程的规定，筹集、使用和管理见义勇为基金，定期公布基金的使用情况，依法接受有关国家机关和社会的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_d13b2347e786_32 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_d13b2347e786_32 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_d13b2347e786_32 × String) :=
  if sameMatter && applies "见义勇为基金会依照有关法律、法规和章程的规定，筹集、使用和管理见义勇为基金，定期公布基金的使用情况，依法" && !hasException then some (.oversight, "有关国家机关和社会的监督") else none
theorem rule_d13b2347e786_32 (s : String → Bool) (linked excepted : Bool) :
    check_d13b2347e786_32 s linked excepted = some (.oversight, "有关国家机关和社会的监督") ↔
    linked = true ∧ s "见义勇为基金会依照有关法律、法规和章程的规定，筹集、使用和管理见义勇为基金，定期公布基金的使用情况，依法" = true ∧ excepted = false := by
  simp [check_d13b2347e786_32, and_assoc]
example : check_d13b2347e786_32 (fun _ => true) true false = some (.oversight, "有关国家机关和社会的监督") := rfl
example : check_d13b2347e786_32 (fun _ => true) true true = none := rfl
example : check_d13b2347e786_32 (fun _ => false) true false = none := rfl
example : check_d13b2347e786_32 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
