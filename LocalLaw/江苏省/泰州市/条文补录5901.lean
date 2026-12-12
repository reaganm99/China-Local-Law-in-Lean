import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三条（节选）　全民健身坚持以人民为中心，遵循因地制宜、共建共享、科学文明、保障安全的原则，
多项原则分项复核
-/
def check_213cdfb1590b_3 : Rule :=
  ⟨"全民健身坚持以人民为中心，", "遵循", "因地制宜", "共建共享", ["科学文明", "保障安全"]⟩
theorem rule_213cdfb1590b_3 (e : Evidence) :
    review check_213cdfb1590b_3 e = .met ↔ confirmed check_213cdfb1590b_3 e :=
  met_iff check_213cdfb1590b_3 e
example : tests check_213cdfb1590b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第四条（节选）　垛田保护应当坚持保护优先，遵循科学规划、严格管理、合理利用、注重传承的原则。
多项原则分项复核
-/
def check_3da8cfe813da_4 : Rule :=
  ⟨"垛田保护应当坚持保护优先，", "遵循", "科学规划", "严格管理", ["合理利用", "注重传承"]⟩
theorem rule_3da8cfe813da_4 (e : Evidence) :
    review check_3da8cfe813da_4 e = .met ↔ confirmed check_3da8cfe813da_4 e :=
  met_iff check_3da8cfe813da_4 e
example : tests check_3da8cfe813da_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第三条（节选）　房屋安全管理遵循属地管理、预防为主、防治结合、确保安全的原则。
多项原则分项复核
-/
def check_37e02e8eeca7_3 : Rule :=
  ⟨"房屋安全管理", "遵循", "属地管理", "预防为主", ["防治结合", "确保安全"]⟩
theorem rule_37e02e8eeca7_3 (e : Evidence) :
    review check_37e02e8eeca7_3 e = .met ↔ confirmed check_37e02e8eeca7_3 e :=
  met_iff check_37e02e8eeca7_3 e
example : tests check_37e02e8eeca7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三条（节选）　文明行为规范与倡导工作应当坚持以人为本、共建共享、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_d81e3b84bb66_3 : Rule :=
  ⟨"文明行为规范与倡导工作应当", "坚持", "以人为本", "共建共享", ["统筹推进", "奖惩结合"]⟩
theorem rule_d81e3b84bb66_3 (e : Evidence) :
    review check_d81e3b84bb66_3 e = .met ↔ confirmed check_d81e3b84bb66_3 e :=
  met_iff check_d81e3b84bb66_3 e
example : tests check_d81e3b84bb66_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第三条（节选）　水环境保护应当坚持政府主导、公众参与，遵循保护优先、预防为主、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_91529792f64c_3 : Rule :=
  ⟨"水环境保护应当坚持政府主导、公众参与，", "遵循", "保护优先", "预防为主", ["综合治理", "损害担责"]⟩
theorem rule_91529792f64c_3 (e : Evidence) :
    review check_91529792f64c_3 e = .met ↔ confirmed check_91529792f64c_3 e :=
  met_iff check_91529792f64c_3 e
example : tests check_91529792f64c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第三条（节选）　绿化应当坚持政府主导、社会参与，遵循以人为本、因地制宜、生态优先、科学规划的原则，
多项原则分项复核
-/
def check_737f61e9ffd7_3 : Rule :=
  ⟨"绿化应当坚持政府主导、社会参与，", "遵循", "以人为本", "因地制宜", ["生态优先", "科学规划"]⟩
theorem rule_737f61e9ffd7_3 (e : Evidence) :
    review check_737f61e9ffd7_3 e = .met ↔ confirmed check_737f61e9ffd7_3 e :=
  met_iff check_737f61e9ffd7_3 e
example : tests check_737f61e9ffd7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
