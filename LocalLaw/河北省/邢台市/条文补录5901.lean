import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第三条（节选）　历史文化名城保护应当按照保护第一、传承优先的理念，遵循科学规划、严格保护、合理利用、分类管理的原则，
多项原则分项复核
-/
def check_30d470be526d_3 : Rule :=
  ⟨"历史文化名城保护应当按照保护第一、传承优先的理念，", "遵循", "科学规划", "严格保护", ["合理利用", "分类管理"]⟩
theorem rule_30d470be526d_3 (e : Evidence) :
    review check_30d470be526d_3 e = .met ↔ confirmed check_30d470be526d_3 e :=
  met_iff check_30d470be526d_3 e
example : tests check_30d470be526d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第四条（节选）　古树名木保护管理工作坚持中国共产党的领导，坚持保护第一、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_5a1d8e80f35b_4 : Rule :=
  ⟨"古树名木保护管理工作坚持中国共产党的领导，", "坚持", "保护第一", "合理利用", ["分级管理"]⟩
theorem rule_5a1d8e80f35b_4 (e : Evidence) :
    review check_5a1d8e80f35b_4 e = .met ↔ confirmed check_5a1d8e80f35b_4 e :=
  met_iff check_5a1d8e80f35b_4 e
example : tests check_5a1d8e80f35b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四条（节选）　城镇供水用水坚持安全卫生、节约用水、统筹兼顾、优先保障城镇生活用水的原则。
多项原则分项复核
-/
def check_70730fdfe497_4 : Rule :=
  ⟨"城镇供水用水", "坚持", "安全卫生", "节约用水", ["统筹兼顾", "优先保障城镇生活用水"]⟩
theorem rule_70730fdfe497_4 (e : Evidence) :
    review check_70730fdfe497_4 e = .met ↔ confirmed check_70730fdfe497_4 e :=
  met_iff check_70730fdfe497_4 e
example : tests check_70730fdfe497_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第三条（节选）　防治工业企业大气污染，应当以改善大气环境质量为目标，坚持源头治理、规划先行、防治结合、损害担责的原则，
多项原则分项复核
-/
def check_f05aa59b9a07_3 : Rule :=
  ⟨"防治工业企业大气污染，应当以改善大气环境质量为目标，", "坚持", "源头治理", "规划先行", ["防治结合", "损害担责"]⟩
theorem rule_f05aa59b9a07_3 (e : Evidence) :
    review check_f05aa59b9a07_3 e = .met ↔ confirmed check_f05aa59b9a07_3 e :=
  met_iff check_f05aa59b9a07_3 e
example : tests check_f05aa59b9a07_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第三条（节选）　河道采砂实行总量控制、科学规划、有序开采、严格监管、保证安全的原则。
多项原则分项复核
-/
def check_f451e0e16617_3 : Rule :=
  ⟨"河道采砂", "实行", "总量控制", "科学规划", ["有序开采", "严格监管", "保证安全"]⟩
theorem rule_f451e0e16617_3 (e : Evidence) :
    review check_f451e0e16617_3 e = .met ↔ confirmed check_f451e0e16617_3 e :=
  met_iff check_f451e0e16617_3 e
example : tests check_f451e0e16617_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
