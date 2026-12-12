import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第三条（节选）　传统村落的保护和发展应当坚持政府主导、村（居）民主体、社会参与，遵循科学规划、整体保护、活态传承、可持续发展的原则。
多项原则分项复核
-/
def check_4ad65a9a9418_3 : Rule :=
  ⟨"传统村落的保护和发展应当坚持政府主导、村（居）民主体、社会参与，", "遵循", "科学规划", "整体保护", ["活态传承", "可持续发展"]⟩
theorem rule_4ad65a9a9418_3 (e : Evidence) :
    review check_4ad65a9a9418_3 e = .met ↔ confirmed check_4ad65a9a9418_3 e :=
  met_iff check_4ad65a9a9418_3 e
example : tests check_4ad65a9a9418_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第三条（节选）　本市会展业发展遵循市场运作、政府引导、公平竞争、行业自律的原则，
多项原则分项复核
-/
def check_a0e81457488b_3 : Rule :=
  ⟨"本市会展业发展", "遵循", "市场运作", "政府引导", ["公平竞争", "行业自律"]⟩
theorem rule_a0e81457488b_3 (e : Evidence) :
    review check_a0e81457488b_3 e = .met ↔ confirmed check_a0e81457488b_3 e :=
  met_iff check_a0e81457488b_3 e
example : tests check_a0e81457488b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第五条（节选）　市政设施建设和管理应当以建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市为目标，遵循热带海岛滨海滨江和热带季风气候城市建设管理规律，坚持统一规划、配套建设、协调发展、保障安全的原则，
多项原则分项复核
-/
def check_49e1a0e23cd7_5 : Rule :=
  ⟨"市政设施建设和管理应当以建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市为目标，遵循热带海岛滨海滨江和热带季风气候城市建设管理规律，", "坚持", "统一规划", "配套建设", ["协调发展", "保障安全"]⟩
theorem rule_49e1a0e23cd7_5 (e : Evidence) :
    review check_49e1a0e23cd7_5 e = .met ↔ confirmed check_49e1a0e23cd7_5 e :=
  met_iff check_49e1a0e23cd7_5 e
example : tests check_49e1a0e23cd7_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第四条（节选）　房屋租赁活动应当遵循自愿、公平和诚实信用原则。
并列原则分项复核
-/
def check_817aa7a2d896_4 : Rule :=
  ⟨"房屋租赁活动应当", "遵循", "自愿", "公平和诚实信用", []⟩
theorem rule_817aa7a2d896_4 (e : Evidence) :
    review check_817aa7a2d896_4 e = .met ↔ confirmed check_817aa7a2d896_4 e :=
  met_iff check_817aa7a2d896_4 e
example : tests check_817aa7a2d896_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三条（节选）　智慧城市建设应当遵循以人为本、统筹规划、创新驱动、协同共享、安全可控的原则。
多项原则分项复核
-/
def check_43fca26123dc_3 : Rule :=
  ⟨"智慧城市建设应当", "遵循", "以人为本", "统筹规划", ["创新驱动", "协同共享", "安全可控"]⟩
theorem rule_43fca26123dc_3 (e : Evidence) :
    review check_43fca26123dc_3 e = .met ↔ confirmed check_43fca26123dc_3 e :=
  met_iff check_43fca26123dc_3 e
example : tests check_43fca26123dc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第四条（节选）　防控和处置违法建筑，应当坚持统一领导、属地管理、防控为主、依法处置、综合治理的原则。
多项原则分项复核
-/
def check_8ed4966f512e_4 : Rule :=
  ⟨"防控和处置违法建筑，应当", "坚持", "统一领导", "属地管理", ["防控为主", "依法处置", "综合治理"]⟩
theorem rule_8ed4966f512e_4 (e : Evidence) :
    review check_8ed4966f512e_4 e = .met ↔ confirmed check_8ed4966f512e_4 e :=
  met_iff check_8ed4966f512e_4 e
example : tests check_8ed4966f512e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第四条（节选）　革命历史文化保护传承坚持尊重史实、有效保护、合理利用、赓续传承的原则，
多项原则分项复核
-/
def check_b695aa2c037e_4 : Rule :=
  ⟨"革命历史文化保护传承", "坚持", "尊重史实", "有效保护", ["合理利用", "赓续传承"]⟩
theorem rule_b695aa2c037e_4 (e : Evidence) :
    review check_b695aa2c037e_4 e = .met ↔ confirmed check_b695aa2c037e_4 e :=
  met_iff check_b695aa2c037e_4 e
example : tests check_b695aa2c037e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
