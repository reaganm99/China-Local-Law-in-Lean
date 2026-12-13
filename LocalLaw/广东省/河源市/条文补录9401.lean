import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三十八条（节选）　畜禽养殖规模标准按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_55b6f8f85cc9_38 : Rule :=
  ⟨"畜禽养殖规模标准", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_55b6f8f85cc9_38 (e : Evidence) :
    review check_55b6f8f85cc9_38 e = success check_55b6f8f85cc9_38.mode ↔
    e.scope check_55b6f8f85cc9_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_55b6f8f85cc9_38.authority = .yes ∧ e.version check_55b6f8f85cc9_38.authority = .yes ∧
    route check_55b6f8f85cc9_38 e = .yes ∧ e.performed check_55b6f8f85cc9_38.act = .yes ∧
    e.conformity check_55b6f8f85cc9_38.authority check_55b6f8f85cc9_38.act = .yes :=
  success_iff check_55b6f8f85cc9_38 e
example : tests check_55b6f8f85cc9_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十七条（节选）　属于第一类、第二类和第三类的革命旧址，依照有关法律法规的规定开展维护修缮工作。
按明文援引核对办理
-/
def check_3639ae57cd04_27 : Rule :=
  ⟨"属于第一类、第二类和第三类的革命旧址，", "依照", "有关法律法规的规定", "开展维护修缮工作", .direct⟩
theorem rule_3639ae57cd04_27 (e : Evidence) :
    review check_3639ae57cd04_27 e = success check_3639ae57cd04_27.mode ↔
    e.scope check_3639ae57cd04_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3639ae57cd04_27.authority = .yes ∧ e.version check_3639ae57cd04_27.authority = .yes ∧
    route check_3639ae57cd04_27 e = .yes ∧ e.performed check_3639ae57cd04_27.act = .yes ∧
    e.conformity check_3639ae57cd04_27.authority check_3639ae57cd04_27.act = .yes :=
  success_iff check_3639ae57cd04_27 e
example : tests check_3639ae57cd04_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
