import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第三条（节选）　风景名胜区的保护工作遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_b07c18552faf_3 : Rule :=
  ⟨"风景名胜区的保护工作", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_b07c18552faf_3 (e : Evidence) :
    review check_b07c18552faf_3 e = .met ↔ confirmed check_b07c18552faf_3 e :=
  met_iff check_b07c18552faf_3 e
example : tests check_b07c18552faf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四条（节选）　住房公积金管理实行决策、运作、监督相对分离的原则。
多项原则分项复核
-/
def check_1d3b17c1168b_4 : Rule :=
  ⟨"住房公积金管理", "实行", "决策", "运作", ["监督相对分离"]⟩
theorem rule_1d3b17c1168b_4 (e : Evidence) :
    review check_1d3b17c1168b_4 e = .met ↔ confirmed check_1d3b17c1168b_4 e :=
  met_iff check_1d3b17c1168b_4 e
example : tests check_1d3b17c1168b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第四条（节选）　历史文化名城的保护坚持统筹规划、有效保护、抢救第一、合理利用、科学管理的原则，
多项原则分项复核
-/
def check_8cd18d6a2722_4 : Rule :=
  ⟨"历史文化名城的保护", "坚持", "统筹规划", "有效保护", ["抢救第一", "合理利用", "科学管理"]⟩
theorem rule_8cd18d6a2722_4 (e : Evidence) :
    review check_8cd18d6a2722_4 e = .met ↔ confirmed check_8cd18d6a2722_4 e :=
  met_iff check_8cd18d6a2722_4 e
example : tests check_8cd18d6a2722_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十七条（节选）　绿道建设应当依托自然资源和人文特色，坚持生态化、本土化、多样化、人性化的原则，
多项原则分项复核
-/
def check_d1bb891ad64f_27 : Rule :=
  ⟨"绿道建设应当依托自然资源和人文特色，", "坚持", "生态化", "本土化", ["多样化", "人性化"]⟩
theorem rule_d1bb891ad64f_27 (e : Evidence) :
    review check_d1bb891ad64f_27 e = .met ↔ confirmed check_d1bb891ad64f_27 e :=
  met_iff check_d1bb891ad64f_27 e
example : tests check_d1bb891ad64f_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三条（节选）　文明行为促进坚持党委领导、政府主导、社会协同的工作原则，
多项原则分项复核
-/
def check_e183ce488332_3 : Rule :=
  ⟨"文明行为促进", "坚持", "党委领导", "政府主导", ["社会协同的工作"]⟩
theorem rule_e183ce488332_3 (e : Evidence) :
    review check_e183ce488332_3 e = .met ↔ confirmed check_e183ce488332_3 e :=
  met_iff check_e183ce488332_3 e
example : tests check_e183ce488332_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三条（节选）　殡葬活动及其管理坚持维护逝者尊严、全域火化、节约用地、保护环境和文明节俭的原则。
多项原则分项复核
-/
def check_7017398b2769_3 : Rule :=
  ⟨"殡葬活动及其管理", "坚持", "维护逝者尊严", "全域火化", ["节约用地", "保护环境和文明节俭"]⟩
theorem rule_7017398b2769_3 (e : Evidence) :
    review check_7017398b2769_3 e = .met ↔ confirmed check_7017398b2769_3 e :=
  met_iff check_7017398b2769_3 e
example : tests check_7017398b2769_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第三条（节选）　沩山风景名胜区的规划、保护、利用和管理，应当突出沩山风景名胜区资源的自然风貌和文化内涵，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_169b04385274_3 : Rule :=
  ⟨"沩山风景名胜区的规划、保护、利用和管理，应当突出沩山风景名胜区资源的自然风貌和文化内涵，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_169b04385274_3 (e : Evidence) :
    review check_169b04385274_3 e = .met ↔ confirmed check_169b04385274_3 e :=
  met_iff check_169b04385274_3 e
example : tests check_169b04385274_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三条（节选）　灰汤地热资源的保护坚持统一规划、科学保护、合理开采和综合利用的原则。
多项原则分项复核
-/
def check_6e79316bbad8_3 : Rule :=
  ⟨"灰汤地热资源的保护", "坚持", "统一规划", "科学保护", ["合理开采和综合利用"]⟩
theorem rule_6e79316bbad8_3 (e : Evidence) :
    review check_6e79316bbad8_3 e = .met ↔ confirmed check_6e79316bbad8_3 e :=
  met_iff check_6e79316bbad8_3 e
example : tests check_6e79316bbad8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三条（节选）　本市自动驾驶汽车的发展遵循市场主导、政府引导、创新驱动、安全有序的原则，
多项原则分项复核
-/
def check_4f34282a3343_3 : Rule :=
  ⟨"本市自动驾驶汽车的发展", "遵循", "市场主导", "政府引导", ["创新驱动", "安全有序"]⟩
theorem rule_4f34282a3343_3 (e : Evidence) :
    review check_4f34282a3343_3 e = .met ↔ confirmed check_4f34282a3343_3 e :=
  met_iff check_4f34282a3343_3 e
example : tests check_4f34282a3343_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
