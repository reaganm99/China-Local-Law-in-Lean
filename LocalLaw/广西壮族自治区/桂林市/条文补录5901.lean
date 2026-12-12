import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三条（节选）　本市旅游市场秩序监督管理坚持政府主导、属地管理、部门联动、行业自律、社会监督的原则，
多项原则分项复核
-/
def check_21f5f5333ce7_3 : Rule :=
  ⟨"本市旅游市场秩序监督管理", "坚持", "政府主导", "属地管理", ["部门联动", "行业自律", "社会监督"]⟩
theorem rule_21f5f5333ce7_3 (e : Evidence) :
    review check_21f5f5333ce7_3 e = .met ↔ confirmed check_21f5f5333ce7_3 e :=
  met_iff check_21f5f5333ce7_3 e
example : tests check_21f5f5333ce7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第三条（节选）　桂林米粉产业发展坚持政府引导、市场主导、传承创新、品牌引领、绿色健康、融合发展的原则。
多项原则分项复核
-/
def check_5b2b4ccb410b_3 : Rule :=
  ⟨"桂林米粉产业发展", "坚持", "政府引导", "市场主导", ["传承创新", "品牌引领", "绿色健康", "融合发展"]⟩
theorem rule_5b2b4ccb410b_3 (e : Evidence) :
    review check_5b2b4ccb410b_3 e = .met ↔ confirmed check_5b2b4ccb410b_3 e :=
  met_iff check_5b2b4ccb410b_3 e
example : tests check_5b2b4ccb410b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第三条（节选）　漓江风景名胜区的保护、利用和管理，坚持科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_fdd725fcc9f1_3 : Rule :=
  ⟨"漓江风景名胜区的保护、利用和管理，", "坚持", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_fdd725fcc9f1_3 (e : Evidence) :
    review check_fdd725fcc9f1_3 e = .met ↔ confirmed check_fdd725fcc9f1_3 e :=
  met_iff check_fdd725fcc9f1_3 e
example : tests check_fdd725fcc9f1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三条（节选）　石刻的保护和管理，应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循科学规划、严格保护的原则，
并列原则分项复核
-/
def check_3054a57c1cae_3 : Rule :=
  ⟨"石刻的保护和管理，应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "科学规划", "严格保护", []⟩
theorem rule_3054a57c1cae_3 (e : Evidence) :
    review check_3054a57c1cae_3 e = .met ↔ confirmed check_3054a57c1cae_3 e :=
  met_iff check_3054a57c1cae_3 e
example : tests check_3054a57c1cae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
