import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三条（节选）　供水工作坚持科学规划、城乡统筹、节约用水、确保安全的原则，
多项原则分项复核
-/
def check_e6bc8387b3b0_3 : Rule :=
  ⟨"供水工作", "坚持", "科学规划", "城乡统筹", ["节约用水", "确保安全"]⟩
theorem rule_e6bc8387b3b0_3 (e : Evidence) :
    review check_e6bc8387b3b0_3 e = .met ↔ confirmed check_e6bc8387b3b0_3 e :=
  met_iff check_e6bc8387b3b0_3 e
example : tests check_e6bc8387b3b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第二条（节选）　全市的义务植树，在市绿化委员会统一领导下，按照条块结合、以块为主的原则，
并列原则分项复核
-/
def check_dfee331216e8_2 : Rule :=
  ⟨"全市的义务植树，在市绿化委员会统一领导下，", "按照", "条块结合", "以块为主", []⟩
theorem rule_dfee331216e8_2 (e : Evidence) :
    review check_dfee331216e8_2 e = .met ↔ confirmed check_dfee331216e8_2 e :=
  met_iff check_dfee331216e8_2 e
example : tests check_dfee331216e8_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十条（节选）　南北两山绿化应当按照因地制宜、适地适树的原则，
并列原则分项复核
-/
def check_c7b9dc5af577_10 : Rule :=
  ⟨"南北两山绿化应当", "按照", "因地制宜", "适地适树", []⟩
theorem rule_c7b9dc5af577_10 (e : Evidence) :
    review check_c7b9dc5af577_10 e = .met ↔ confirmed check_c7b9dc5af577_10 e :=
  met_iff check_c7b9dc5af577_10 e
example : tests check_c7b9dc5af577_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四条（节选）　市政设施管理坚持以人为本、统筹规划、配套建设、科学养护、安全便民的原则。
多项原则分项复核
-/
def check_2d08586e9de8_4 : Rule :=
  ⟨"市政设施管理", "坚持", "以人为本", "统筹规划", ["配套建设", "科学养护", "安全便民"]⟩
theorem rule_2d08586e9de8_4 (e : Evidence) :
    review check_2d08586e9de8_4 e = .met ↔ confirmed check_2d08586e9de8_4 e :=
  met_iff check_2d08586e9de8_4 e
example : tests check_2d08586e9de8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第三条（节选）　气象灾害防御遵循以人为本、科学防御、预防为主、防治结合、综合减灾的原则，
多项原则分项复核
-/
def check_dd3e8bf2a08b_3 : Rule :=
  ⟨"气象灾害防御", "遵循", "以人为本", "科学防御", ["预防为主", "防治结合", "综合减灾"]⟩
theorem rule_dd3e8bf2a08b_3 (e : Evidence) :
    review check_dd3e8bf2a08b_3 e = .met ↔ confirmed check_dd3e8bf2a08b_3 e :=
  met_iff check_dd3e8bf2a08b_3 e
example : tests check_dd3e8bf2a08b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三条（节选）　河道管理应当落实重在保护、要在治理的要求，遵循自然规律，服从防洪总体安排，坚持科学规划、统筹兼顾、综合利用、讲求效益、绿色发展的原则。
多项原则分项复核
-/
def check_f772148ff8c2_3 : Rule :=
  ⟨"河道管理应当落实重在保护、要在治理的要求，遵循自然规律，服从防洪总体安排，", "坚持", "科学规划", "统筹兼顾", ["综合利用", "讲求效益", "绿色发展"]⟩
theorem rule_f772148ff8c2_3 (e : Evidence) :
    review check_f772148ff8c2_3 e = .met ↔ confirmed check_f772148ff8c2_3 e :=
  met_iff check_f772148ff8c2_3 e
example : tests check_f772148ff8c2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第三条（节选）　道路交通安全管理工作坚持以人为本、安全第一、绿色发展、高效便民、依法管理、协同共治的原则。
多项原则分项复核
-/
def check_8e6dd975685d_3 : Rule :=
  ⟨"道路交通安全管理工作", "坚持", "以人为本", "安全第一", ["绿色发展", "高效便民", "依法管理", "协同共治"]⟩
theorem rule_8e6dd975685d_3 (e : Evidence) :
    review check_8e6dd975685d_3 e = .met ↔ confirmed check_8e6dd975685d_3 e :=
  met_iff check_8e6dd975685d_3 e
example : tests check_8e6dd975685d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
