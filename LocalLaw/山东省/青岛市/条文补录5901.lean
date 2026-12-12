import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第四条（节选）　农村集体资产管理实行民主、公开、公正的原则。
多项原则分项复核
-/
def check_1673aa77b109_4 : Rule :=
  ⟨"农村集体资产管理", "实行", "民主", "公开", ["公正"]⟩
theorem rule_1673aa77b109_4 (e : Evidence) :
    review check_1673aa77b109_4 e = .met ↔ confirmed check_1673aa77b109_4 e :=
  met_iff check_1673aa77b109_4 e
example : tests check_1673aa77b109_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三条（节选）　品牌建设坚持质量第一、创新引领的原则，
并列原则分项复核
-/
def check_c76aa3e69189_3 : Rule :=
  ⟨"品牌建设", "坚持", "质量第一", "创新引领", []⟩
theorem rule_c76aa3e69189_3 (e : Evidence) :
    review check_c76aa3e69189_3 e = .met ↔ confirmed check_c76aa3e69189_3 e :=
  met_iff check_c76aa3e69189_3 e
example : tests check_c76aa3e69189_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第八条（节选）　应缴公物的拍卖，应当按照公开、公正、公平的原则，
多项原则分项复核
-/
def check_d24206c59446_8 : Rule :=
  ⟨"应缴公物的拍卖，应当", "按照", "公开", "公正", ["公平"]⟩
theorem rule_d24206c59446_8 (e : Evidence) :
    review check_d24206c59446_8 e = .met ↔ confirmed check_d24206c59446_8 e :=
  met_iff check_d24206c59446_8 e
example : tests check_d24206c59446_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第五条（节选）　建筑废弃物资源化利用遵循统筹规划、政府推动、市场引导、物尽其用的原则，
多项原则分项复核
-/
def check_47a0a6bebe7d_5 : Rule :=
  ⟨"建筑废弃物资源化利用", "遵循", "统筹规划", "政府推动", ["市场引导", "物尽其用"]⟩
theorem rule_47a0a6bebe7d_5 (e : Evidence) :
    review check_47a0a6bebe7d_5 e = .met ↔ confirmed check_47a0a6bebe7d_5 e :=
  met_iff check_47a0a6bebe7d_5 e
example : tests check_47a0a6bebe7d_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三条（节选）　气象灾害防御应当遵循以人为本、科学防御、预防为主、防治结合的原则，
多项原则分项复核
-/
def check_b8060134f688_3 : Rule :=
  ⟨"气象灾害防御应当", "遵循", "以人为本", "科学防御", ["预防为主", "防治结合"]⟩
theorem rule_b8060134f688_3 (e : Evidence) :
    review check_b8060134f688_3 e = .met ↔ confirmed check_b8060134f688_3 e :=
  met_iff check_b8060134f688_3 e
example : tests check_b8060134f688_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第四条（节选）　胶州湾保护遵循保护优先、规划先行、海陆统筹、综合防治的原则。
多项原则分项复核
-/
def check_d42550b1628a_4 : Rule :=
  ⟨"胶州湾保护", "遵循", "保护优先", "规划先行", ["海陆统筹", "综合防治"]⟩
theorem rule_d42550b1628a_4 (e : Evidence) :
    review check_d42550b1628a_4 e = .met ↔ confirmed check_d42550b1628a_4 e :=
  met_iff check_d42550b1628a_4 e
example : tests check_d42550b1628a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二条（节选）　金融发展工作坚持政府推动、政策引导、统筹规划、合作开放、提升服务、防范风险的原则，
多项原则分项复核
-/
def check_c7aa265ed432_2 : Rule :=
  ⟨"金融发展工作", "坚持", "政府推动", "政策引导", ["统筹规划", "合作开放", "提升服务", "防范风险"]⟩
theorem rule_c7aa265ed432_2 (e : Evidence) :
    review check_c7aa265ed432_2 e = .met ↔ confirmed check_c7aa265ed432_2 e :=
  met_iff check_c7aa265ed432_2 e
example : tests check_c7aa265ed432_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
