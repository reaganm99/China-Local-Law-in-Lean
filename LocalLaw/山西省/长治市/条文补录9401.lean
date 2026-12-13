import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二条（节选）　市人民政府制定、修改、废止规章，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_ff67299ea24b_2 : Rule :=
  ⟨"市人民政府制定、修改、废止规章，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_ff67299ea24b_2 (e : Evidence) :
    review check_ff67299ea24b_2 e = success check_ff67299ea24b_2.mode ↔
    e.scope check_ff67299ea24b_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff67299ea24b_2.authority = .yes ∧ e.version check_ff67299ea24b_2.authority = .yes ∧
    route check_ff67299ea24b_2 e = .yes ∧ e.performed check_ff67299ea24b_2.act = .yes ∧
    e.conformity check_ff67299ea24b_2.authority check_ff67299ea24b_2.act = .yes :=
  success_iff check_ff67299ea24b_2 e
example : tests check_ff67299ea24b_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十三条（节选）　市人民代表大会的立法程序参照立法法以及山西省地方立法条例的有关规定执行。
按参照援引核对办理
-/
def check_ff67299ea24b_23 : Rule :=
  ⟨"市人民代表大会的立法程序", "参照", "立法法以及山西省地方立法条例的有关规定", "执行", .analogous⟩
theorem rule_ff67299ea24b_23 (e : Evidence) :
    review check_ff67299ea24b_23 e = success check_ff67299ea24b_23.mode ↔
    e.scope check_ff67299ea24b_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff67299ea24b_23.authority = .yes ∧ e.version check_ff67299ea24b_23.authority = .yes ∧
    route check_ff67299ea24b_23 e = .yes ∧ e.performed check_ff67299ea24b_23.act = .yes ∧
    e.conformity check_ff67299ea24b_23.authority check_ff67299ea24b_23.act = .yes :=
  success_iff check_ff67299ea24b_23 e
example : tests check_ff67299ea24b_23 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十五条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第三十三条的规定办理。
按明文援引核对办理
-/
def check_ff67299ea24b_35 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第三十三条的规定", "办理", .direct⟩
theorem rule_ff67299ea24b_35 (e : Evidence) :
    review check_ff67299ea24b_35 e = success check_ff67299ea24b_35.mode ↔
    e.scope check_ff67299ea24b_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff67299ea24b_35.authority = .yes ∧ e.version check_ff67299ea24b_35.authority = .yes ∧
    route check_ff67299ea24b_35 e = .yes ∧ e.performed check_ff67299ea24b_35.act = .yes ∧
    e.conformity check_ff67299ea24b_35.authority check_ff67299ea24b_35.act = .yes :=
  success_iff check_ff67299ea24b_35 e
example : tests check_ff67299ea24b_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十五条（节选）　市人民政府制定的规章的备案审查，依照《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_ff67299ea24b_55 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", "依照", "《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_ff67299ea24b_55 (e : Evidence) :
    review check_ff67299ea24b_55 e = success check_ff67299ea24b_55.mode ↔
    e.scope check_ff67299ea24b_55.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff67299ea24b_55.authority = .yes ∧ e.version check_ff67299ea24b_55.authority = .yes ∧
    route check_ff67299ea24b_55 e = .yes ∧ e.performed check_ff67299ea24b_55.act = .yes ∧
    e.conformity check_ff67299ea24b_55.authority check_ff67299ea24b_55.act = .yes :=
  success_iff check_ff67299ea24b_55 e
example : tests check_ff67299ea24b_55 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的法规的修改和废止程序，按照本条例有关规定执行。
按明文援引核对办理
-/
def check_ff67299ea24b_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规的修改和废止程序，", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_ff67299ea24b_65 (e : Evidence) :
    review check_ff67299ea24b_65 e = success check_ff67299ea24b_65.mode ↔
    e.scope check_ff67299ea24b_65.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff67299ea24b_65.authority = .yes ∧ e.version check_ff67299ea24b_65.authority = .yes ∧
    route check_ff67299ea24b_65 e = .yes ∧ e.performed check_ff67299ea24b_65.act = .yes ∧
    e.conformity check_ff67299ea24b_65.authority check_ff67299ea24b_65.act = .yes :=
  success_iff check_ff67299ea24b_65 e
example : tests check_ff67299ea24b_65 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
