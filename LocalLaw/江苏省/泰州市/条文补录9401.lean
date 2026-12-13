import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十四条（节选）　市人民代表大会修改、废止其制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_d069e9d7b926_34 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_d069e9d7b926_34 (e : Evidence) :
    review check_d069e9d7b926_34 e = success check_d069e9d7b926_34.mode ↔
    e.scope check_d069e9d7b926_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d069e9d7b926_34.authority = .yes ∧ e.version check_d069e9d7b926_34.authority = .yes ∧
    route check_d069e9d7b926_34 e = .yes ∧ e.performed check_d069e9d7b926_34.act = .yes ∧
    e.conformity check_d069e9d7b926_34.authority check_d069e9d7b926_34.act = .yes :=
  success_iff check_d069e9d7b926_34 e
example : tests check_d069e9d7b926_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十条（节选）　市人民代表大会及其常务委员会修改或者废止地方性法规的报请批准程序，依照本章的有关规定执行。
按明文援引核对办理
-/
def check_d069e9d7b926_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改或者废止地方性法规的报请批准程序，", "依照", "本章的有关规定", "执行", .direct⟩
theorem rule_d069e9d7b926_60 (e : Evidence) :
    review check_d069e9d7b926_60 e = success check_d069e9d7b926_60.mode ↔
    e.scope check_d069e9d7b926_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d069e9d7b926_60.authority = .yes ∧ e.version check_d069e9d7b926_60.authority = .yes ∧
    route check_d069e9d7b926_60 e = .yes ∧ e.performed check_d069e9d7b926_60.act = .yes ∧
    e.conformity check_d069e9d7b926_60.authority check_d069e9d7b926_60.act = .yes :=
  success_iff check_d069e9d7b926_60 e
example : tests check_d069e9d7b926_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十条（节选）　协同立法的方式和程序等要求，参照《江苏省制定和批准地方性法规条例》的规定执行。
按参照援引核对办理
-/
def check_d069e9d7b926_70 : Rule :=
  ⟨"协同立法的方式和程序等要求，", "参照", "《江苏省制定和批准地方性法规条例》的规定", "执行", .analogous⟩
theorem rule_d069e9d7b926_70 (e : Evidence) :
    review check_d069e9d7b926_70 e = success check_d069e9d7b926_70.mode ↔
    e.scope check_d069e9d7b926_70.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d069e9d7b926_70.authority = .yes ∧ e.version check_d069e9d7b926_70.authority = .yes ∧
    route check_d069e9d7b926_70 e = .yes ∧ e.performed check_d069e9d7b926_70.act = .yes ∧
    e.conformity check_d069e9d7b926_70.authority check_d069e9d7b926_70.act = .yes :=
  success_iff check_d069e9d7b926_70 e
example : tests check_d069e9d7b926_70 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
