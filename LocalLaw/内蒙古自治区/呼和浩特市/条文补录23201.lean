import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十四条（节选）　常务委员会举行会议或者组织重大活动，通过代表联组、代表小组、专业代表小组向代表通报情况，接受代表监督。
监督主体与受监督对象
-/
inductive ExpressRelation_271db2382d6f_24 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_271db2382d6f_24 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_271db2382d6f_24 × String) :=
  if sameMatter && applies "常务委员会举行会议或者组织重大活动，通过代表联组、代表小组、专业代表小组向代表通报情况，" && !hasException then some (.oversight, "代表监督") else none
theorem rule_271db2382d6f_24 (s : String → Bool) (linked excepted : Bool) :
    check_271db2382d6f_24 s linked excepted = some (.oversight, "代表监督") ↔
    linked = true ∧ s "常务委员会举行会议或者组织重大活动，通过代表联组、代表小组、专业代表小组向代表通报情况，" = true ∧ excepted = false := by
  simp [check_271db2382d6f_24, and_assoc]
example : check_271db2382d6f_24 (fun _ => true) true false = some (.oversight, "代表监督") := rfl
example : check_271db2382d6f_24 (fun _ => true) true true = none := rfl
example : check_271db2382d6f_24 (fun _ => false) true false = none := rfl
example : check_271db2382d6f_24 (fun _ => true) false false = none := rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十五条（节选）　市人民代表大会法制、内务司法、财政经济、教育科学文化卫生、城乡建设环境保护、民族宗教侨务、农业、社会建设委员会，在市人民代表大会闭会期间，受常务委员会领导。
领导关系与事项归属
-/
inductive ExpressRelation_1e6d29cf4ee6_45 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1e6d29cf4ee6_45 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1e6d29cf4ee6_45 × String) :=
  if sameMatter && applies "市人民代表大会法制、内务司法、财政经济、教育科学文化卫生、城乡建设环境保护、民族宗教侨务、农业、社会建设委员会，在市人民代表大会闭会期间，" && !hasException then some (.leadership, "常务委员会领导") else none
theorem rule_1e6d29cf4ee6_45 (s : String → Bool) (linked excepted : Bool) :
    check_1e6d29cf4ee6_45 s linked excepted = some (.leadership, "常务委员会领导") ↔
    linked = true ∧ s "市人民代表大会法制、内务司法、财政经济、教育科学文化卫生、城乡建设环境保护、民族宗教侨务、农业、社会建设委员会，在市人民代表大会闭会期间，" = true ∧ excepted = false := by
  simp [check_1e6d29cf4ee6_45, and_assoc]
example : check_1e6d29cf4ee6_45 (fun _ => true) true false = some (.leadership, "常务委员会领导") := rfl
example : check_1e6d29cf4ee6_45 (fun _ => true) true true = none := rfl
example : check_1e6d29cf4ee6_45 (fun _ => false) true false = none := rfl
example : check_1e6d29cf4ee6_45 (fun _ => true) false false = none := rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十九条（节选）　市人民代表大会代表在市人民代表大会上的发言和表决，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_c55ad1cb84af_59 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_c55ad1cb84af_59 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_c55ad1cb84af_59 × String) :=
  if sameMatter && applies "市人民代表大会代表在市人民代表大会上的发言和表决，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_c55ad1cb84af_59 (s : String → Bool) (linked excepted : Bool) :
    check_c55ad1cb84af_59 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "市人民代表大会代表在市人民代表大会上的发言和表决，" = true ∧ excepted = false := by
  simp [check_c55ad1cb84af_59, and_assoc]
example : check_c55ad1cb84af_59 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_c55ad1cb84af_59 (fun _ => true) true true = none := rfl
example : check_c55ad1cb84af_59 (fun _ => false) true false = none := rfl
example : check_c55ad1cb84af_59 (fun _ => true) false false = none := rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二十八条（节选）　住房城乡建设主管部门对房地产经纪机构从业人员进行实名登记管理，对符合从业要求的人员颁发实名登记卡，从业人员持卡上岗，接受社会监督。
监督主体与受监督对象
-/
inductive ExpressRelation_fc7e751185bc_28 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_fc7e751185bc_28 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_fc7e751185bc_28 × String) :=
  if sameMatter && applies "住房城乡建设主管部门对房地产经纪机构从业人员进行实名登记管理，对符合从业要求的人员颁发实名登记卡，从业人员持卡上岗，" && !hasException then some (.oversight, "社会监督") else none
theorem rule_fc7e751185bc_28 (s : String → Bool) (linked excepted : Bool) :
    check_fc7e751185bc_28 s linked excepted = some (.oversight, "社会监督") ↔
    linked = true ∧ s "住房城乡建设主管部门对房地产经纪机构从业人员进行实名登记管理，对符合从业要求的人员颁发实名登记卡，从业人员持卡上岗，" = true ∧ excepted = false := by
  simp [check_fc7e751185bc_28, and_assoc]
example : check_fc7e751185bc_28 (fun _ => true) true false = some (.oversight, "社会监督") := rfl
example : check_fc7e751185bc_28 (fun _ => true) true true = none := rfl
example : check_fc7e751185bc_28 (fun _ => false) true false = none := rfl
example : check_fc7e751185bc_28 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
