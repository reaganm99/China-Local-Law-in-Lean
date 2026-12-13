import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二条（节选）　老年人依法享有的政治权利、人身权、受赡养扶助权、财产权、继承权、居住权、婚姻自由权、知识产权、从国家和社会获得物质帮助权以及其他合法权益，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_80470668d3a0_2 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_80470668d3a0_2 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_80470668d3a0_2 × String) :=
  if sameMatter && applies "老年人依法享有的政治权利、人身权、受赡养扶助权、财产权、继承权、居住权、婚姻自由权、知识产权、从国家和社会获得物质帮助权以及其他合法权益，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_80470668d3a0_2 (s : String → Bool) (linked excepted : Bool) :
    check_80470668d3a0_2 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "老年人依法享有的政治权利、人身权、受赡养扶助权、财产权、继承权、居住权、婚姻自由权、知识产权、从国家和社会获得物质帮助权以及其他合法权益，" = true ∧ excepted = false := by
  simp [check_80470668d3a0_2, and_assoc]
example : check_80470668d3a0_2 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_80470668d3a0_2 (fun _ => true) true true = none := rfl
example : check_80470668d3a0_2 (fun _ => false) true false = none := rfl
example : check_80470668d3a0_2 (fun _ => true) false false = none := rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十七条（节选）　保护老年人的劳动权，鼓励和支持老年人参加力所能及的劳动和社会公益活动，其合法收入受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_80470668d3a0_17 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_80470668d3a0_17 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_80470668d3a0_17 × String) :=
  if sameMatter && applies "保护老年人的劳动权，鼓励和支持老年人参加力所能及的劳动和社会公益活动，其合法收入" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_80470668d3a0_17 (s : String → Bool) (linked excepted : Bool) :
    check_80470668d3a0_17 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "保护老年人的劳动权，鼓励和支持老年人参加力所能及的劳动和社会公益活动，其合法收入" = true ∧ excepted = false := by
  simp [check_80470668d3a0_17, and_assoc]
example : check_80470668d3a0_17 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_80470668d3a0_17 (fun _ => true) true true = none := rfl
example : check_80470668d3a0_17 (fun _ => false) true false = none := rfl
example : check_80470668d3a0_17 (fun _ => true) false false = none := rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第九条（节选）　市、县级农业技术推广机构受同级农业技术推广行政部门领导；
领导关系与事项归属
-/
inductive ExpressRelation_f2cfa542b52f_9 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_f2cfa542b52f_9 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_f2cfa542b52f_9 × String) :=
  if sameMatter && applies "市、县级农业技术推广机构" && !hasException then some (.leadership, "同级农业技术推广行政部门领导") else none
theorem rule_f2cfa542b52f_9 (s : String → Bool) (linked excepted : Bool) :
    check_f2cfa542b52f_9 s linked excepted = some (.leadership, "同级农业技术推广行政部门领导") ↔
    linked = true ∧ s "市、县级农业技术推广机构" = true ∧ excepted = false := by
  simp [check_f2cfa542b52f_9, and_assoc]
example : check_f2cfa542b52f_9 (fun _ => true) true false = some (.leadership, "同级农业技术推广行政部门领导") := rfl
example : check_f2cfa542b52f_9 (fun _ => true) true true = none := rfl
example : check_f2cfa542b52f_9 (fun _ => false) true false = none := rfl
example : check_f2cfa542b52f_9 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
