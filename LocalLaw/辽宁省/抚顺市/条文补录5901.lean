import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第五条（节选）　体育市场的管理坚持公开、公平、公正的原则，
多项原则分项复核
-/
def check_cb23beb2c0ac_5 : Rule :=
  ⟨"体育市场的管理", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_cb23beb2c0ac_5 (e : Evidence) :
    review check_cb23beb2c0ac_5 e = .met ↔ confirmed check_cb23beb2c0ac_5 e :=
  met_iff check_cb23beb2c0ac_5 e
example : tests check_cb23beb2c0ac_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三条（节选）　促进民营经济发展应当坚持政府引导、市场主导、保障权益、依法规范的基本原则，
多项原则分项复核
-/
def check_80aaaaa7d9dc_3 : Rule :=
  ⟨"促进民营经济发展应当", "坚持", "政府引导", "市场主导", ["保障权益", "依法规范的基本"]⟩
theorem rule_80aaaaa7d9dc_3 (e : Evidence) :
    review check_80aaaaa7d9dc_3 e = .met ↔ confirmed check_80aaaaa7d9dc_3 e :=
  met_iff check_80aaaaa7d9dc_3 e
example : tests check_80aaaaa7d9dc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第三条（节选）　市文明行为促进工作以创建文明城市为引领，以培养市民形成文明礼仪习惯为目标，以促进城市提升现代化建设水平为依托，坚持以人为本、统筹推进、倡导为主、奖惩并举的原则，
多项原则分项复核
-/
def check_87b01219eacf_3 : Rule :=
  ⟨"市文明行为促进工作以创建文明城市为引领，以培养市民形成文明礼仪习惯为目标，以促进城市提升现代化建设水平为依托，", "坚持", "以人为本", "统筹推进", ["倡导为主", "奖惩并举"]⟩
theorem rule_87b01219eacf_3 (e : Evidence) :
    review check_87b01219eacf_3 e = .met ↔ confirmed check_87b01219eacf_3 e :=
  met_iff check_87b01219eacf_3 e
example : tests check_87b01219eacf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第三条（节选）　本市机动车停放坚持文明停放、社会共治、资源共享、有偿使用、严格执法的原则，
多项原则分项复核
-/
def check_6ed75a1ca7b4_3 : Rule :=
  ⟨"本市机动车停放", "坚持", "文明停放", "社会共治", ["资源共享", "有偿使用", "严格执法"]⟩
theorem rule_6ed75a1ca7b4_3 (e : Evidence) :
    review check_6ed75a1ca7b4_3 e = .met ↔ confirmed check_6ed75a1ca7b4_3 e :=
  met_iff check_6ed75a1ca7b4_3 e
example : tests check_6ed75a1ca7b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第三条（节选）　水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，坚持谁开发谁保护、谁造成水土流失谁治理和补偿的原则。
并列原则分项复核
-/
def check_6a6006ead327_3 : Rule :=
  ⟨"水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，", "坚持", "谁开发谁保护", "谁造成水土流失谁治理和补偿", []⟩
theorem rule_6a6006ead327_3 (e : Evidence) :
    review check_6a6006ead327_3 e = .met ↔ confirmed check_6a6006ead327_3 e :=
  met_iff check_6a6006ead327_3 e
example : tests check_6a6006ead327_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第四条（节选）　红色资源的保护利用，必须坚持中国共产党的领导，坚持辩证唯物主义和历史唯物主义世界观和方法论，坚持尊重史实、科学认定、规范管理、合理运用、强化教育、赓续传承的原则，
多项原则分项复核
-/
def check_b828ce1a951d_4 : Rule :=
  ⟨"红色资源的保护利用，必须坚持中国共产党的领导，坚持辩证唯物主义和历史唯物主义世界观和方法论，", "坚持", "尊重史实", "科学认定", ["规范管理", "合理运用", "强化教育", "赓续传承"]⟩
theorem rule_b828ce1a951d_4 (e : Evidence) :
    review check_b828ce1a951d_4 e = .met ↔ confirmed check_b828ce1a951d_4 e :=
  met_iff check_b828ce1a951d_4 e
example : tests check_b828ce1a951d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
