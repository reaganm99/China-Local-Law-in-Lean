import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三条（节选）　冰雪产业实行党委领导、政府推动、市场运作、行业自律、社会参与的发展机制，遵循绿色发展、创新驱动、产业协同、开放合作、统筹推进的原则。
多项原则分项复核
-/
def check_da4e42fac18c_3 : Rule :=
  ⟨"冰雪产业实行党委领导、政府推动、市场运作、行业自律、社会参与的发展机制，", "遵循", "绿色发展", "创新驱动", ["产业协同", "开放合作", "统筹推进"]⟩
theorem rule_da4e42fac18c_3 (e : Evidence) :
    review check_da4e42fac18c_3 e = .met ↔ confirmed check_da4e42fac18c_3 e :=
  met_iff check_da4e42fac18c_3 e
example : tests check_da4e42fac18c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、共建共享、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_4bd7faafca9d_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "共建共享", ["统筹推进", "奖惩结合"]⟩
theorem rule_4bd7faafca9d_3 (e : Evidence) :
    review check_4bd7faafca9d_3 e = .met ↔ confirmed check_4bd7faafca9d_3 e :=
  met_iff check_4bd7faafca9d_3 e
example : tests check_4bd7faafca9d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第三条（节选）　柞蚕产业发展遵循政府引导、市场主导、因地制宜、绿色高效的原则，
多项原则分项复核
-/
def check_70e8aa592c56_3 : Rule :=
  ⟨"柞蚕产业发展", "遵循", "政府引导", "市场主导", ["因地制宜", "绿色高效"]⟩
theorem rule_70e8aa592c56_3 (e : Evidence) :
    review check_70e8aa592c56_3 e = .met ↔ confirmed check_70e8aa592c56_3 e :=
  met_iff check_70e8aa592c56_3 e
example : tests check_70e8aa592c56_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
