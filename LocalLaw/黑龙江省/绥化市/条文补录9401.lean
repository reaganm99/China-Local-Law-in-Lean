import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_6afa2c987780_10 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_6afa2c987780_10 (e : Evidence) :
    review check_6afa2c987780_10 e = success check_6afa2c987780_10.mode ↔
    e.scope check_6afa2c987780_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6afa2c987780_10.authority = .yes ∧ e.version check_6afa2c987780_10.authority = .yes ∧
    route check_6afa2c987780_10 e = .yes ∧ e.performed check_6afa2c987780_10.act = .yes ∧
    e.conformity check_6afa2c987780_10.authority check_6afa2c987780_10.act = .yes :=
  success_iff check_6afa2c987780_10 e
example : tests check_6afa2c987780_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十九条（节选）　常务委员会会议实行三次审议的地方性法规案，常务委员会会议第一次审议法规案时，依照本条例第五十八条第一款的规定执行。
按明文援引核对办理
-/
def check_6afa2c987780_59 : Rule :=
  ⟨"常务委员会会议实行三次审议的地方性法规案，常务委员会会议第一次审议法规案时，", "依照", "本条例第五十八条第一款的规定", "执行", .direct⟩
theorem rule_6afa2c987780_59 (e : Evidence) :
    review check_6afa2c987780_59 e = success check_6afa2c987780_59.mode ↔
    e.scope check_6afa2c987780_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6afa2c987780_59.authority = .yes ∧ e.version check_6afa2c987780_59.authority = .yes ∧
    route check_6afa2c987780_59 e = .yes ∧ e.performed check_6afa2c987780_59.act = .yes ∧
    e.conformity check_6afa2c987780_59.authority check_6afa2c987780_59.act = .yes :=
  success_iff check_6afa2c987780_59 e
example : tests check_6afa2c987780_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
