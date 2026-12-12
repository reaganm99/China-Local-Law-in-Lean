import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三条（节选）　文明行为促进工作坚持以人为本、共建共享、倡导为主、重在养成、奖惩并举、统筹推进的原则，
多项原则分项复核
-/
def check_7e89b130f6b0_3 : Rule :=
  ⟨"文明行为促进工作", "坚持", "以人为本", "共建共享", ["倡导为主", "重在养成", "奖惩并举", "统筹推进"]⟩
theorem rule_7e89b130f6b0_3 (e : Evidence) :
    review check_7e89b130f6b0_3 e = .met ↔ confirmed check_7e89b130f6b0_3 e :=
  met_iff check_7e89b130f6b0_3 e
example : tests check_7e89b130f6b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第三条（节选）　漾弓江流域水生态环境保护坚持保护优先、绿色发展、防治结合、统筹规划、系统治理、协同联动的原则。
多项原则分项复核
-/
def check_05e1837b6982_3 : Rule :=
  ⟨"漾弓江流域水生态环境保护", "坚持", "保护优先", "绿色发展", ["防治结合", "统筹规划", "系统治理", "协同联动"]⟩
theorem rule_05e1837b6982_3 (e : Evidence) :
    review check_05e1837b6982_3 e = .met ↔ confirmed check_05e1837b6982_3 e :=
  met_iff check_05e1837b6982_3 e
example : tests check_05e1837b6982_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
