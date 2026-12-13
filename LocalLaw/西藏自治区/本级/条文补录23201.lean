import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第四条（节选）　自治区人民代表大会常务委员会组成人员在常务委员会评议会议上的发言和表决及应邀参加评议会议的自治区人民代表大会代表在常务委员会评议会议上的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_015693da6be6_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_015693da6be6_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_015693da6be6_4 × String) :=
  if sameMatter && applies "自治区人民代表大会常务委员会组成人员在常务委员会评议会议上的发言和表决及应邀参加评议会议的自治区人民代表大会代表在常务委员会评议会议上的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_015693da6be6_4 (s : String → Bool) (linked excepted : Bool) :
    check_015693da6be6_4 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "自治区人民代表大会常务委员会组成人员在常务委员会评议会议上的发言和表决及应邀参加评议会议的自治区人民代表大会代表在常务委员会评议会议上的发言，" = true ∧ excepted = false := by
  simp [check_015693da6be6_4, and_assoc]
example : check_015693da6be6_4 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_015693da6be6_4 (fun _ => true) true true = none := rfl
example : check_015693da6be6_4 (fun _ => false) true false = none := rfl
example : check_015693da6be6_4 (fun _ => true) false false = none := rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十五条（节选）　各级各类档案馆业务受本级和上级人民政府档案行政部门的监督和指导。
监督主体与受监督对象
-/
inductive ExpressRelation_2baa97a9bbce_15 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2baa97a9bbce_15 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2baa97a9bbce_15 × String) :=
  if sameMatter && applies "各级各类档案馆业务" && !hasException then some (.oversight, "本级和上级人民政府档案行政部门的监督和指导") else none
theorem rule_2baa97a9bbce_15 (s : String → Bool) (linked excepted : Bool) :
    check_2baa97a9bbce_15 s linked excepted = some (.oversight, "本级和上级人民政府档案行政部门的监督和指导") ↔
    linked = true ∧ s "各级各类档案馆业务" = true ∧ excepted = false := by
  simp [check_2baa97a9bbce_15, and_assoc]
example : check_2baa97a9bbce_15 (fun _ => true) true false = some (.oversight, "本级和上级人民政府档案行政部门的监督和指导") := rfl
example : check_2baa97a9bbce_15 (fun _ => true) true true = none := rfl
example : check_2baa97a9bbce_15 (fun _ => false) true false = none := rfl
example : check_2baa97a9bbce_15 (fun _ => true) false false = none := rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十二条（节选）　各级教育机构对有特殊困难的残疾学生不受学区限制，入学年龄可适度放宽。
明示条件下不受特定限制
-/
inductive ExpressRelation_1dfd55235607_32 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1dfd55235607_32 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1dfd55235607_32 × String) :=
  if sameMatter && applies "各级教育机构对有特殊困难的残疾学生" && !hasException then some (.restrictionLifted, "学区限制") else none
theorem rule_1dfd55235607_32 (s : String → Bool) (linked excepted : Bool) :
    check_1dfd55235607_32 s linked excepted = some (.restrictionLifted, "学区限制") ↔
    linked = true ∧ s "各级教育机构对有特殊困难的残疾学生" = true ∧ excepted = false := by
  simp [check_1dfd55235607_32, and_assoc]
example : check_1dfd55235607_32 (fun _ => true) true false = some (.restrictionLifted, "学区限制") := rfl
example : check_1dfd55235607_32 (fun _ => true) true true = none := rfl
example : check_1dfd55235607_32 (fun _ => false) true false = none := rfl
example : check_1dfd55235607_32 (fun _ => true) false false = none := rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十九条（节选）　取得旅游资源经营权的法人、其他组织和个人，受旅游主管部门的监督管理。
监督主体与受监督对象
-/
inductive ExpressRelation_88912db05c36_39 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_88912db05c36_39 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_88912db05c36_39 × String) :=
  if sameMatter && applies "取得旅游资源经营权的法人、其他组织和个人，" && !hasException then some (.oversight, "旅游主管部门的监督管理") else none
theorem rule_88912db05c36_39 (s : String → Bool) (linked excepted : Bool) :
    check_88912db05c36_39 s linked excepted = some (.oversight, "旅游主管部门的监督管理") ↔
    linked = true ∧ s "取得旅游资源经营权的法人、其他组织和个人，" = true ∧ excepted = false := by
  simp [check_88912db05c36_39, and_assoc]
example : check_88912db05c36_39 (fun _ => true) true false = some (.oversight, "旅游主管部门的监督管理") := rfl
example : check_88912db05c36_39 (fun _ => true) true true = none := rfl
example : check_88912db05c36_39 (fun _ => false) true false = none := rfl
example : check_88912db05c36_39 (fun _ => true) false false = none := rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第五条（节选）　公民的通信自由和通信秘密受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_0d2d1d5d9e34_5 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_0d2d1d5d9e34_5 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_0d2d1d5d9e34_5 × String) :=
  if sameMatter && applies "公民的通信自由和通信秘密" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_0d2d1d5d9e34_5 (s : String → Bool) (linked excepted : Bool) :
    check_0d2d1d5d9e34_5 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "公民的通信自由和通信秘密" = true ∧ excepted = false := by
  simp [check_0d2d1d5d9e34_5, and_assoc]
example : check_0d2d1d5d9e34_5 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_0d2d1d5d9e34_5 (fun _ => true) true true = none := rfl
example : check_0d2d1d5d9e34_5 (fun _ => false) true false = none := rfl
example : check_0d2d1d5d9e34_5 (fun _ => true) false false = none := rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第五十二条（节选）　街道办事处、各类开发区（工业园区、产业园区）管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，接受本级人民代表大会及其常务委员会的审查监督。
监督主体与受监督对象
-/
inductive ExpressRelation_fff913ea8e78_52 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_fff913ea8e78_52 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_fff913ea8e78_52 × String) :=
  if sameMatter && applies "街道办事处、各类开发区（工业园区、产业园区）管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，" && !hasException then some (.oversight, "本级人民代表大会及其常务委员会的审查监督") else none
theorem rule_fff913ea8e78_52 (s : String → Bool) (linked excepted : Bool) :
    check_fff913ea8e78_52 s linked excepted = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") ↔
    linked = true ∧ s "街道办事处、各类开发区（工业园区、产业园区）管委会等政府的派出机关和派出机构，根据本级人民政府授权进行预算管理活动，按规定编制预算决算，并纳入本级人民政府预算决算，" = true ∧ excepted = false := by
  simp [check_fff913ea8e78_52, and_assoc]
example : check_fff913ea8e78_52 (fun _ => true) true false = some (.oversight, "本级人民代表大会及其常务委员会的审查监督") := rfl
example : check_fff913ea8e78_52 (fun _ => true) true true = none := rfl
example : check_fff913ea8e78_52 (fun _ => false) true false = none := rfl
example : check_fff913ea8e78_52 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
