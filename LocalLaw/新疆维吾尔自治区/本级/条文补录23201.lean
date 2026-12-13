import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十条（节选）　社会力量举办的中医诊所和只提供传统中医药服务的中医门诊部不受医疗机构设置规划布局限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_731d4972a73f_10 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_731d4972a73f_10 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_731d4972a73f_10 × String) :=
  if sameMatter && applies "社会力量举办的中医诊所和只提供传统中医药服务的中医门诊部" && !hasException then some (.restrictionLifted, "医疗机构设置规划布局限制") else none
theorem rule_731d4972a73f_10 (s : String → Bool) (linked excepted : Bool) :
    check_731d4972a73f_10 s linked excepted = some (.restrictionLifted, "医疗机构设置规划布局限制") ↔
    linked = true ∧ s "社会力量举办的中医诊所和只提供传统中医药服务的中医门诊部" = true ∧ excepted = false := by
  simp [check_731d4972a73f_10, and_assoc]
example : check_731d4972a73f_10 (fun _ => true) true false = some (.restrictionLifted, "医疗机构设置规划布局限制") := rfl
example : check_731d4972a73f_10 (fun _ => true) true true = none := rfl
example : check_731d4972a73f_10 (fun _ => false) true false = none := rfl
example : check_731d4972a73f_10 (fun _ => true) false false = none := rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十五条（节选）　宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_bffa01816302_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_bffa01816302_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_bffa01816302_35 × String) :=
  if sameMatter && applies "宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_bffa01816302_35 (s : String → Bool) (linked excepted : Bool) :
    check_bffa01816302_35 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "宗教教职人员主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究、开展公益慈善等活动，" = true ∧ excepted = false := by
  simp [check_bffa01816302_35, and_assoc]
example : check_bffa01816302_35 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_bffa01816302_35 (fun _ => true) true true = none := rfl
example : check_bffa01816302_35 (fun _ => false) true false = none := rfl
example : check_bffa01816302_35 (fun _ => true) false false = none := rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十条（节选）　数据基础设施受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_2f1dadf24251_20 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2f1dadf24251_20 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2f1dadf24251_20 × String) :=
  if sameMatter && applies "数据基础设施" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_2f1dadf24251_20 (s : String → Bool) (linked excepted : Bool) :
    check_2f1dadf24251_20 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "数据基础设施" = true ∧ excepted = false := by
  simp [check_2f1dadf24251_20, and_assoc]
example : check_2f1dadf24251_20 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_2f1dadf24251_20 (fun _ => true) true true = none := rfl
example : check_2f1dadf24251_20 (fun _ => false) true false = none := rfl
example : check_2f1dadf24251_20 (fun _ => true) false false = none := rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第三条（节选）　街道人大工作坚持党的领导、人民当家作主、依法治国有机统一，完整准确贯彻新时代党的治疆方略，坚持和发展全过程人民民主，保证宪法和法律法规在街道辖区内的实施，为人民服务，对人民负责，受人民监督。
监督主体与受监督对象
-/
inductive ExpressRelation_1c65f2acec7a_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1c65f2acec7a_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1c65f2acec7a_3 × String) :=
  if sameMatter && applies "街道人大工作坚持党的领导、人民当家作主、依法治国有机统一，完整准确贯彻新时代党的治疆方略，坚持和发展全过程人民民主，保证宪法和法律法规在街道辖区内的实施，为人民服务，对人民负责，" && !hasException then some (.oversight, "人民监督") else none
theorem rule_1c65f2acec7a_3 (s : String → Bool) (linked excepted : Bool) :
    check_1c65f2acec7a_3 s linked excepted = some (.oversight, "人民监督") ↔
    linked = true ∧ s "街道人大工作坚持党的领导、人民当家作主、依法治国有机统一，完整准确贯彻新时代党的治疆方略，坚持和发展全过程人民民主，保证宪法和法律法规在街道辖区内的实施，为人民服务，对人民负责，" = true ∧ excepted = false := by
  simp [check_1c65f2acec7a_3, and_assoc]
example : check_1c65f2acec7a_3 (fun _ => true) true false = some (.oversight, "人民监督") := rfl
example : check_1c65f2acec7a_3 (fun _ => true) true true = none := rfl
example : check_1c65f2acec7a_3 (fun _ => false) true false = none := rfl
example : check_1c65f2acec7a_3 (fun _ => true) false false = none := rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十二条（节选）　辅警的招聘按照自愿报名、资格审查、考试、体能测试、体检、考察、公示等程序实施，并接受社会监督。
监督主体与受监督对象
-/
inductive ExpressRelation_9287342dd5f6_12 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_9287342dd5f6_12 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_9287342dd5f6_12 × String) :=
  if sameMatter && applies "辅警的招聘按照自愿报名、资格审查、考试、体能测试、体检、考察、公示等程序实施，并" && !hasException then some (.oversight, "社会监督") else none
theorem rule_9287342dd5f6_12 (s : String → Bool) (linked excepted : Bool) :
    check_9287342dd5f6_12 s linked excepted = some (.oversight, "社会监督") ↔
    linked = true ∧ s "辅警的招聘按照自愿报名、资格审查、考试、体能测试、体检、考察、公示等程序实施，并" = true ∧ excepted = false := by
  simp [check_9287342dd5f6_12, and_assoc]
example : check_9287342dd5f6_12 (fun _ => true) true false = some (.oversight, "社会监督") := rfl
example : check_9287342dd5f6_12 (fun _ => true) true true = none := rfl
example : check_9287342dd5f6_12 (fun _ => false) true false = none := rfl
example : check_9287342dd5f6_12 (fun _ => true) false false = none := rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三条（节选）　公民的通信自由和通信秘密受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_2a37d639f7de_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_2a37d639f7de_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_2a37d639f7de_3 × String) :=
  if sameMatter && applies "公民的通信自由和通信秘密" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_2a37d639f7de_3 (s : String → Bool) (linked excepted : Bool) :
    check_2a37d639f7de_3 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "公民的通信自由和通信秘密" = true ∧ excepted = false := by
  simp [check_2a37d639f7de_3, and_assoc]
example : check_2a37d639f7de_3 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_2a37d639f7de_3 (fun _ => true) true true = none := rfl
example : check_2a37d639f7de_3 (fun _ => false) true false = none := rfl
example : check_2a37d639f7de_3 (fun _ => true) false false = none := rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第四条（节选）　投资者在开发区内的投资、财产、收益和其他合法权益，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_5e04ada246c0_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_5e04ada246c0_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_5e04ada246c0_4 × String) :=
  if sameMatter && applies "投资者在开发区内的投资、财产、收益和其他合法权益，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_5e04ada246c0_4 (s : String → Bool) (linked excepted : Bool) :
    check_5e04ada246c0_4 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "投资者在开发区内的投资、财产、收益和其他合法权益，" = true ∧ excepted = false := by
  simp [check_5e04ada246c0_4, and_assoc]
example : check_5e04ada246c0_4 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_5e04ada246c0_4 (fun _ => true) true true = none := rfl
example : check_5e04ada246c0_4 (fun _ => false) true false = none := rfl
example : check_5e04ada246c0_4 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
