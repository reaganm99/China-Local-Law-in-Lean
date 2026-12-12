import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第三条（节选）　养犬管理遵循从严限制、严格管理、禁限结合的原则，
多项原则分项复核
-/
def check_f0827efcffa1_3 : Rule :=
  ⟨"养犬管理", "遵循", "从严限制", "严格管理", ["禁限结合"]⟩
theorem rule_f0827efcffa1_3 (e : Evidence) :
    review check_f0827efcffa1_3 e = .met ↔ confirmed check_f0827efcffa1_3 e :=
  met_iff check_f0827efcffa1_3 e
example : tests check_f0827efcffa1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十二条（节选）　实行市场调节价的景区，应当遵循公平、合法和诚实信用原则，
并列原则分项复核
-/
def check_c815a808ddc9_22 : Rule :=
  ⟨"实行市场调节价的景区，应当", "遵循", "公平", "合法和诚实信用", []⟩
theorem rule_c815a808ddc9_22 (e : Evidence) :
    review check_c815a808ddc9_22 e = .met ↔ confirmed check_c815a808ddc9_22 e :=
  met_iff check_c815a808ddc9_22 e
example : tests check_c815a808ddc9_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第三条（节选）　海水浴场的设立和管理应当坚持公共性、公益性和便民性，遵循政府主导、统一规划、分级负责、属地管理、规范经营的原则，
多项原则分项复核
-/
def check_89e5066661fc_3 : Rule :=
  ⟨"海水浴场的设立和管理应当坚持公共性、公益性和便民性，", "遵循", "政府主导", "统一规划", ["分级负责", "属地管理", "规范经营"]⟩
theorem rule_89e5066661fc_3 (e : Evidence) :
    review check_89e5066661fc_3 e = .met ↔ confirmed check_89e5066661fc_3 e :=
  met_iff check_89e5066661fc_3 e
example : tests check_89e5066661fc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府组织、部门协作、属地管理、预防为主、群防群控、依法治理、科学指导、共建共享的原则。
多项原则分项复核
-/
def check_56ab34e53f30_3 : Rule :=
  ⟨"爱国卫生工作应当以人民健康为中心，", "坚持", "政府组织", "部门协作", ["属地管理", "预防为主", "群防群控", "依法治理", "科学指导", "共建共享"]⟩
theorem rule_56ab34e53f30_3 (e : Evidence) :
    review check_56ab34e53f30_3 e = .met ↔ confirmed check_56ab34e53f30_3 e :=
  met_iff check_56ab34e53f30_3 e
example : tests check_56ab34e53f30_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第三条（节选）　长城保护应当贯彻保护第一、加强管理、挖掘价值、有效利用，让文物活起来的方针，坚持科学规划、原状保护的原则，
并列原则分项复核
-/
def check_c9e49466a76d_3 : Rule :=
  ⟨"长城保护应当贯彻保护第一、加强管理、挖掘价值、有效利用，让文物活起来的方针，", "坚持", "科学规划", "原状保护", []⟩
theorem rule_c9e49466a76d_3 (e : Evidence) :
    review check_c9e49466a76d_3 e = .met ↔ confirmed check_c9e49466a76d_3 e :=
  met_iff check_c9e49466a76d_3 e
example : tests check_c9e49466a76d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第四条（节选）　餐厨废弃物的治理遵循减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_20ee58507ca0_4 : Rule :=
  ⟨"餐厨废弃物的治理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_20ee58507ca0_4 (e : Evidence) :
    review check_20ee58507ca0_4 e = .met ↔ confirmed check_20ee58507ca0_4 e :=
  met_iff check_20ee58507ca0_4 e
example : tests check_20ee58507ca0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
