import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第三条（节选）　技术交易活动不受地区、行业、隶属关系、经济性质和专业范围的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_24e467591258_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_24e467591258_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_24e467591258_3 × String) :=
  if sameMatter && applies "技术交易活动" && !hasException then some (.restrictionLifted, "地区、行业、隶属关系、经济性质和专业范围的限制") else none
theorem rule_24e467591258_3 (s : String → Bool) (linked excepted : Bool) :
    check_24e467591258_3 s linked excepted = some (.restrictionLifted, "地区、行业、隶属关系、经济性质和专业范围的限制") ↔
    linked = true ∧ s "技术交易活动" = true ∧ excepted = false := by
  simp [check_24e467591258_3, and_assoc]
example : check_24e467591258_3 (fun _ => true) true false = some (.restrictionLifted, "地区、行业、隶属关系、经济性质和专业范围的限制") := rfl
example : check_24e467591258_3 (fun _ => true) true true = none := rfl
example : check_24e467591258_3 (fun _ => false) true false = none := rfl
example : check_24e467591258_3 (fun _ => true) false false = none := rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十五条（节选）　在增养殖功能区从事特种海产品养殖的单位和个人，采捕人工底播的特种海产品，不受本条例第七条关于禁渔期规定的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_dd30426d3c99_15 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_dd30426d3c99_15 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_dd30426d3c99_15 × String) :=
  if sameMatter && applies "在增养殖功能区从事特种海产品养殖的单位和个人，采捕人工底播的特种海产品，" && !hasException then some (.restrictionLifted, "本条例第七条关于禁渔期规定的限制") else none
theorem rule_dd30426d3c99_15 (s : String → Bool) (linked excepted : Bool) :
    check_dd30426d3c99_15 s linked excepted = some (.restrictionLifted, "本条例第七条关于禁渔期规定的限制") ↔
    linked = true ∧ s "在增养殖功能区从事特种海产品养殖的单位和个人，采捕人工底播的特种海产品，" = true ∧ excepted = false := by
  simp [check_dd30426d3c99_15, and_assoc]
example : check_dd30426d3c99_15 (fun _ => true) true false = some (.restrictionLifted, "本条例第七条关于禁渔期规定的限制") := rfl
example : check_dd30426d3c99_15 (fun _ => true) true true = none := rfl
example : check_dd30426d3c99_15 (fun _ => false) true false = none := rfl
example : check_dd30426d3c99_15 (fun _ => true) false false = none := rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十七条（节选）　利用陆地工厂、虾池、围堰、吊笼、网箱等设施进行人工养殖的特种海产品，不受本条例规定的禁渔期时限、采捕规格的限制。
明示条件下不受特定限制
-/
inductive ExpressRelation_dd30426d3c99_27 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_dd30426d3c99_27 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_dd30426d3c99_27 × String) :=
  if sameMatter && applies "利用陆地工厂、虾池、围堰、吊笼、网箱等设施进行人工养殖的特种海产品，" && !hasException then some (.restrictionLifted, "本条例规定的禁渔期时限、采捕规格的限制") else none
theorem rule_dd30426d3c99_27 (s : String → Bool) (linked excepted : Bool) :
    check_dd30426d3c99_27 s linked excepted = some (.restrictionLifted, "本条例规定的禁渔期时限、采捕规格的限制") ↔
    linked = true ∧ s "利用陆地工厂、虾池、围堰、吊笼、网箱等设施进行人工养殖的特种海产品，" = true ∧ excepted = false := by
  simp [check_dd30426d3c99_27, and_assoc]
example : check_dd30426d3c99_27 (fun _ => true) true false = some (.restrictionLifted, "本条例规定的禁渔期时限、采捕规格的限制") := rfl
example : check_dd30426d3c99_27 (fun _ => true) true true = none := rfl
example : check_dd30426d3c99_27 (fun _ => false) true false = none := rfl
example : check_dd30426d3c99_27 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
