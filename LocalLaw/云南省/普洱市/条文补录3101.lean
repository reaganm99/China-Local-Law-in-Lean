import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第二十条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_d7c735d0cee7_20 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_d7c735d0cee7_20 (e : Evidence) (c : Claim) :
    review check_d7c735d0cee7_20 e c = .supported ↔ supported check_d7c735d0cee7_20 e c :=
  supported_iff check_d7c735d0cee7_20 e c
example : tests check_d7c735d0cee7_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d7c735d0cee7_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人大代表的意见进一步审议"⟩
theorem rule_d7c735d0cee7_25 (e : Evidence) (c : Claim) :
    review check_d7c735d0cee7_25 e c = .supported ↔ supported check_d7c735d0cee7_25 e c :=
  supported_iff check_d7c735d0cee7_25 e c
example : tests check_d7c735d0cee7_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_d7c735d0cee7_30 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_d7c735d0cee7_30 (e : Evidence) (c : Claim) :
    review check_d7c735d0cee7_30 e c = .supported ↔ supported check_d7c735d0cee7_30 e c :=
  supported_iff check_d7c735d0cee7_30 e c
example : tests check_d7c735d0cee7_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
