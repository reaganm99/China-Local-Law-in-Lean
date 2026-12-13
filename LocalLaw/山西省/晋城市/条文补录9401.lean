import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二条（节选）　市人民政府制定、修改、废止地方政府规章，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_a4984693d1e8_2 : Rule :=
  ⟨"市人民政府制定、修改、废止地方政府规章，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_a4984693d1e8_2 (e : Evidence) :
    review check_a4984693d1e8_2 e = success check_a4984693d1e8_2.mode ↔
    e.scope check_a4984693d1e8_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4984693d1e8_2.authority = .yes ∧ e.version check_a4984693d1e8_2.authority = .yes ∧
    route check_a4984693d1e8_2 e = .yes ∧ e.performed check_a4984693d1e8_2.act = .yes ∧
    e.conformity check_a4984693d1e8_2.authority check_a4984693d1e8_2.act = .yes :=
  success_iff check_a4984693d1e8_2 e
example : tests check_a4984693d1e8_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第十四条（节选）　市人民政府制定规章的程序依照国务院《规章制定程序条例》等有关规定执行。
按明文援引核对办理
-/
def check_a4984693d1e8_14 : Rule :=
  ⟨"市人民政府制定规章的程序", "依照", "国务院《规章制定程序条例》等有关规定", "执行", .direct⟩
theorem rule_a4984693d1e8_14 (e : Evidence) :
    review check_a4984693d1e8_14 e = success check_a4984693d1e8_14.mode ↔
    e.scope check_a4984693d1e8_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4984693d1e8_14.authority = .yes ∧ e.version check_a4984693d1e8_14.authority = .yes ∧
    route check_a4984693d1e8_14 e = .yes ∧ e.performed check_a4984693d1e8_14.act = .yes ∧
    e.conformity check_a4984693d1e8_14.authority check_a4984693d1e8_14.act = .yes :=
  success_iff check_a4984693d1e8_14 e
example : tests check_a4984693d1e8_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第四十八条的规定办理。
按明文援引核对办理
-/
def check_a4984693d1e8_50 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第四十八条的规定", "办理", .direct⟩
theorem rule_a4984693d1e8_50 (e : Evidence) :
    review check_a4984693d1e8_50 e = success check_a4984693d1e8_50.mode ↔
    e.scope check_a4984693d1e8_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4984693d1e8_50.authority = .yes ∧ e.version check_a4984693d1e8_50.authority = .yes ∧
    route check_a4984693d1e8_50 e = .yes ∧ e.performed check_a4984693d1e8_50.act = .yes ∧
    e.conformity check_a4984693d1e8_50.authority check_a4984693d1e8_50.act = .yes :=
  success_iff check_a4984693d1e8_50 e
example : tests check_a4984693d1e8_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十八条（节选）　市人民政府制定的规章的备案审查，依照《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_a4984693d1e8_78 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", "依照", "《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_a4984693d1e8_78 (e : Evidence) :
    review check_a4984693d1e8_78 e = success check_a4984693d1e8_78.mode ↔
    e.scope check_a4984693d1e8_78.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4984693d1e8_78.authority = .yes ∧ e.version check_a4984693d1e8_78.authority = .yes ∧
    route check_a4984693d1e8_78 e = .yes ∧ e.performed check_a4984693d1e8_78.act = .yes ∧
    e.conformity check_a4984693d1e8_78.authority check_a4984693d1e8_78.act = .yes :=
  success_iff check_a4984693d1e8_78 e
example : tests check_a4984693d1e8_78 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
