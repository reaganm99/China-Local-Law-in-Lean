import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第十一条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_db41dffc243e_11 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_db41dffc243e_11 (e : Evidence) (c : Claim) :
    review check_db41dffc243e_11 e c = .supported ↔ supported check_db41dffc243e_11 e c :=
  supported_iff check_db41dffc243e_11 e c
example : tests check_db41dffc243e_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_db41dffc243e_13 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_db41dffc243e_13 (e : Evidence) (c : Claim) :
    review check_db41dffc243e_13 e c = .supported ↔ supported check_db41dffc243e_13 e c :=
  supported_iff check_db41dffc243e_13 e c
example : tests check_db41dffc243e_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十七条（节选）　在老旧小区和电梯更新改造中，业主大会可以采取在管理规约和业主大会议事规则中约定委托表决、异议表决等方式使用专项维修资金。
可选办理方式
-/
def check_f884e4c798b8_47 : Rule := ⟨"在老旧小区和电梯更新改造中，业主大会", none, none, .method, "采取", "在管理规约和业主大会议事规则中约定委托表决、异议表决等方式使用专项维修资金"⟩
theorem rule_f884e4c798b8_47 (e : Evidence) (c : Claim) :
    review check_f884e4c798b8_47 e c = .supported ↔ supported check_f884e4c798b8_47 e c :=
  supported_iff check_f884e4c798b8_47 e c
example : tests check_f884e4c798b8_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
