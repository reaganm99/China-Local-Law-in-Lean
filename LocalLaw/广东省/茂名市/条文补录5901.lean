import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三条（节选）　市容和环境卫生管理工作坚持统一领导、分区负责、专业服务、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_7b314c82ae9d_3 : Rule :=
  ⟨"市容和环境卫生管理工作", "坚持", "统一领导", "分区负责", ["专业服务", "公众参与和社会监督"]⟩
theorem rule_7b314c82ae9d_3 (e : Evidence) :
    review check_7b314c82ae9d_3 e = .met ↔ confirmed check_7b314c82ae9d_3 e :=
  met_iff check_7b314c82ae9d_3 e
example : tests check_7b314c82ae9d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第三条（节选）　村庄规划建设管理，应当按照乡村振兴战略的部署，坚持规划先行、合理布局、因地制宜、集约发展的原则。
多项原则分项复核
-/
def check_666a5303770d_3 : Rule :=
  ⟨"村庄规划建设管理，应当按照乡村振兴战略的部署，", "坚持", "规划先行", "合理布局", ["因地制宜", "集约发展"]⟩
theorem rule_666a5303770d_3 (e : Evidence) :
    review check_666a5303770d_3 e = .met ↔ confirmed check_666a5303770d_3 e :=
  met_iff check_666a5303770d_3 e
example : tests check_666a5303770d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第三条（节选）　森林防火联防实行自防为主、联防联控、防消结合、毗邻互助的原则。
多项原则分项复核
-/
def check_5b644322a57e_3 : Rule :=
  ⟨"森林防火联防", "实行", "自防为主", "联防联控", ["防消结合", "毗邻互助"]⟩
theorem rule_5b644322a57e_3 (e : Evidence) :
    review check_5b644322a57e_3 e = .met ↔ confirmed check_5b644322a57e_3 e :=
  met_iff check_5b644322a57e_3 e
example : tests check_5b644322a57e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第三条（节选）　高州水库水质保护坚持政府主导、保护优先、生态补偿、系统治理的原则，
多项原则分项复核
-/
def check_a7ad57ee3bcb_3 : Rule :=
  ⟨"高州水库水质保护", "坚持", "政府主导", "保护优先", ["生态补偿", "系统治理"]⟩
theorem rule_a7ad57ee3bcb_3 (e : Evidence) :
    review check_a7ad57ee3bcb_3 e = .met ↔ confirmed check_a7ad57ee3bcb_3 e :=
  met_iff check_a7ad57ee3bcb_3 e
example : tests check_a7ad57ee3bcb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
