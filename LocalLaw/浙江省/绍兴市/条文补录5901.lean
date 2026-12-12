import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第四条（节选）　名人文化资源的保护利用，应当坚持党委领导、政府负责、部门协同、社会参与的工作机制，遵循尊重史实、属地管理、科学保护、合理利用的原则。
多项原则分项复核
-/
def check_2a953d9968cd_4 : Rule :=
  ⟨"名人文化资源的保护利用，应当坚持党委领导、政府负责、部门协同、社会参与的工作机制，", "遵循", "尊重史实", "属地管理", ["科学保护", "合理利用"]⟩
theorem rule_2a953d9968cd_4 (e : Evidence) :
    review check_2a953d9968cd_4 e = .met ↔ confirmed check_2a953d9968cd_4 e :=
  met_iff check_2a953d9968cd_4 e
example : tests check_2a953d9968cd_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、共建共享、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_77715e9478cf_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "共建共享", ["统筹推进", "奖惩结合"]⟩
theorem rule_77715e9478cf_3 (e : Evidence) :
    review check_77715e9478cf_3 e = .met ↔ confirmed check_77715e9478cf_3 e :=
  met_iff check_77715e9478cf_3 e
example : tests check_77715e9478cf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第三条（节选）　水资源保护应当遵循科学规划、保护优先、系统治理、注重效益、统筹协调的原则，
多项原则分项复核
-/
def check_28af1bb4ab61_3 : Rule :=
  ⟨"水资源保护应当", "遵循", "科学规划", "保护优先", ["系统治理", "注重效益", "统筹协调"]⟩
theorem rule_28af1bb4ab61_3 (e : Evidence) :
    review check_28af1bb4ab61_3 e = .met ↔ confirmed check_28af1bb4ab61_3 e :=
  met_iff check_28af1bb4ab61_3 e
example : tests check_28af1bb4ab61_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第三条（节选）　知识产权保护和促进工作，应当坚持中国共产党的领导，遵循激励创新、有效运用、严格保护、科学管理、优化服务的原则。
多项原则分项复核
-/
def check_aeebc9a1b2d1_3 : Rule :=
  ⟨"知识产权保护和促进工作，应当坚持中国共产党的领导，", "遵循", "激励创新", "有效运用", ["严格保护", "科学管理", "优化服务"]⟩
theorem rule_aeebc9a1b2d1_3 (e : Evidence) :
    review check_aeebc9a1b2d1_3 e = .met ↔ confirmed check_aeebc9a1b2d1_3 e :=
  met_iff check_aeebc9a1b2d1_3 e
example : tests check_aeebc9a1b2d1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第八条（节选）　绍兴老字号申报认定每三年开展一次，应当遵循自愿、公开、公平、公正原则。
多项原则分项复核
-/
def check_bb72ebc40a63_8 : Rule :=
  ⟨"绍兴老字号申报认定每三年开展一次，应当", "遵循", "自愿", "公开", ["公平", "公正"]⟩
theorem rule_bb72ebc40a63_8 (e : Evidence) :
    review check_bb72ebc40a63_8 e = .met ↔ confirmed check_bb72ebc40a63_8 e :=
  met_iff check_bb72ebc40a63_8 e
example : tests check_bb72ebc40a63_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
