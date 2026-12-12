import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第三条（节选）　不动产登记服务遵循统一登记、科学管理、安全稳定、便民高效的原则。
多项原则分项复核
-/
def check_6aed884532a2_3 : Rule :=
  ⟨"不动产登记服务", "遵循", "统一登记", "科学管理", ["安全稳定", "便民高效"]⟩
theorem rule_6aed884532a2_3 (e : Evidence) :
    review check_6aed884532a2_3 e = .met ↔ confirmed check_6aed884532a2_3 e :=
  met_iff check_6aed884532a2_3 e
example : tests check_6aed884532a2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第三条（节选）　专利促进和保护工作遵循激励创造、有效运用、依法保护、完善服务的原则。
多项原则分项复核
-/
def check_9e9baa383560_3 : Rule :=
  ⟨"专利促进和保护工作", "遵循", "激励创造", "有效运用", ["依法保护", "完善服务"]⟩
theorem rule_9e9baa383560_3 (e : Evidence) :
    review check_9e9baa383560_3 e = .met ↔ confirmed check_9e9baa383560_3 e :=
  met_iff check_9e9baa383560_3 e
example : tests check_9e9baa383560_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第四条（节选）　停车场的建设和管理遵循政府主导、统筹规划、社会共治、便民高效的原则。
多项原则分项复核
-/
def check_35b11c7e1a24_4 : Rule :=
  ⟨"停车场的建设和管理", "遵循", "政府主导", "统筹规划", ["社会共治", "便民高效"]⟩
theorem rule_35b11c7e1a24_4 (e : Evidence) :
    review check_35b11c7e1a24_4 e = .met ↔ confirmed check_35b11c7e1a24_4 e :=
  met_iff check_35b11c7e1a24_4 e
example : tests check_35b11c7e1a24_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第二条（节选）　本市公共场所禁止吸烟实行限定场所、单位负责、加强教育、严格管理的原则。
多项原则分项复核
-/
def check_c7120acc21f7_2 : Rule :=
  ⟨"本市公共场所禁止吸烟", "实行", "限定场所", "单位负责", ["加强教育", "严格管理"]⟩
theorem rule_c7120acc21f7_2 (e : Evidence) :
    review check_c7120acc21f7_2 e = .met ↔ confirmed check_c7120acc21f7_2 e :=
  met_iff check_c7120acc21f7_2 e
example : tests check_c7120acc21f7_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第三条（节选）　本市对养犬实行严格限制、严格管理、限管结合的原则，
多项原则分项复核
-/
def check_09c82f26625d_3 : Rule :=
  ⟨"本市对养犬", "实行", "严格限制", "严格管理", ["限管结合"]⟩
theorem rule_09c82f26625d_3 (e : Evidence) :
    review check_09c82f26625d_3 e = .met ↔ confirmed check_09c82f26625d_3 e :=
  met_iff check_09c82f26625d_3 e
example : tests check_09c82f26625d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第四条（节选）　客运出租汽车行业坚持统筹规划、统一管理、公平竞争、总量控制、协调发展的原则。
多项原则分项复核
-/
def check_ab3eb89e0c19_4 : Rule :=
  ⟨"客运出租汽车行业", "坚持", "统筹规划", "统一管理", ["公平竞争", "总量控制", "协调发展"]⟩
theorem rule_ab3eb89e0c19_4 (e : Evidence) :
    review check_ab3eb89e0c19_4 e = .met ↔ confirmed check_ab3eb89e0c19_4 e :=
  met_iff check_ab3eb89e0c19_4 e
example : tests check_ab3eb89e0c19_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第五条（节选）　嵩山历史建筑群的保护和管理应当坚持科学规划、有效保护、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_77057484193a_5 : Rule :=
  ⟨"嵩山历史建筑群的保护和管理应当", "坚持", "科学规划", "有效保护", ["合理利用", "加强管理"]⟩
theorem rule_77057484193a_5 (e : Evidence) :
    review check_77057484193a_5 e = .met ↔ confirmed check_77057484193a_5 e :=
  met_iff check_77057484193a_5 e
example : tests check_77057484193a_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十七条（节选）　拟建地下管线可能影响已建成的排水设施的，按照后建让先建、压力管让无压管的原则，
并列原则分项复核
-/
def check_dacd27a390c5_27 : Rule :=
  ⟨"拟建地下管线可能影响已建成的排水设施的，", "按照", "后建让先建", "压力管让无压管", []⟩
theorem rule_dacd27a390c5_27 (e : Evidence) :
    review check_dacd27a390c5_27 e = .met ↔ confirmed check_dacd27a390c5_27 e :=
  met_iff check_dacd27a390c5_27 e
example : tests check_dacd27a390c5_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三条（节选）　建设工程施工安全管理应当以人为本，坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_679eae8673c3_3 : Rule :=
  ⟨"建设工程施工安全管理应当以人为本，", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_679eae8673c3_3 (e : Evidence) :
    review check_679eae8673c3_3 e = .met ↔ confirmed check_679eae8673c3_3 e :=
  met_iff check_679eae8673c3_3 e
example : tests check_679eae8673c3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第四条（节选）　教育督导应当以有关教育法律、法规、规章为依据，坚持实事求是、客观公正的原则。
并列原则分项复核
-/
def check_e4da6c259e93_4 : Rule :=
  ⟨"教育督导应当以有关教育法律、法规、规章为依据，", "坚持", "实事求是", "客观公正", []⟩
theorem rule_e4da6c259e93_4 (e : Evidence) :
    review check_e4da6c259e93_4 e = .met ↔ confirmed check_e4da6c259e93_4 e :=
  met_iff check_e4da6c259e93_4 e
example : tests check_e4da6c259e93_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第五条（节选）　涉案物品价格鉴证遵循合法、科学、客观、公正的原则。
多项原则分项复核
-/
def check_0db41c3d6b38_5 : Rule :=
  ⟨"涉案物品价格鉴证", "遵循", "合法", "科学", ["客观", "公正"]⟩
theorem rule_0db41c3d6b38_5 (e : Evidence) :
    review check_0db41c3d6b38_5 e = .met ↔ confirmed check_0db41c3d6b38_5 e :=
  met_iff check_0db41c3d6b38_5 e
example : tests check_0db41c3d6b38_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第五条（节选）　燃气事业的发展应当实行统筹规划、合理利用能源和安全供用、保障供应、规范服务的原则。
多项原则分项复核
-/
def check_c436ee3d9097_5 : Rule :=
  ⟨"燃气事业的发展应当", "实行", "统筹规划", "合理利用能源和安全供用", ["保障供应", "规范服务"]⟩
theorem rule_c436ee3d9097_5 (e : Evidence) :
    review check_c436ee3d9097_5 e = .met ↔ confirmed check_c436ee3d9097_5 e :=
  met_iff check_c436ee3d9097_5 e
example : tests check_c436ee3d9097_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三条（节选）　郑韩故城遗址的保护，应当遵循保持原貌、生态养护、加强管理和合理利用的原则，
多项原则分项复核
-/
def check_bfe2488d6c84_3 : Rule :=
  ⟨"郑韩故城遗址的保护，应当", "遵循", "保持原貌", "生态养护", ["加强管理和合理利用"]⟩
theorem rule_bfe2488d6c84_3 (e : Evidence) :
    review check_bfe2488d6c84_3 e = .met ↔ confirmed check_bfe2488d6c84_3 e :=
  met_iff check_bfe2488d6c84_3 e
example : tests check_bfe2488d6c84_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
