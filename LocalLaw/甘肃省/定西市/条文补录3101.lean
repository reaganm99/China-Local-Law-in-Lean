import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十一条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织法规草案的调研活动，
可选组织及规划
-/
def check_fe4c05c628f2_11 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", none, none, .organization, "组织", "法规草案的调研活动"⟩
theorem rule_fe4c05c628f2_11 (e : Evidence) (c : Claim) :
    review check_fe4c05c628f2_11 e c = .supported ↔ supported check_fe4c05c628f2_11 e c :=
  supported_iff check_fe4c05c628f2_11 e c
example : tests check_fe4c05c628f2_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_fe4c05c628f2_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_fe4c05c628f2_25 (e : Evidence) (c : Claim) :
    review check_fe4c05c628f2_25 e c = .supported ↔ supported check_fe4c05c628f2_25 e c :=
  supported_iff check_fe4c05c628f2_25 e c
example : tests check_fe4c05c628f2_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经市人民代表大会主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fe4c05c628f2_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经市人民代表大会主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_fe4c05c628f2_27 (e : Evidence) (c : Claim) :
    review check_fe4c05c628f2_27 e c = .supported ↔ supported check_fe4c05c628f2_27 e c :=
  supported_iff check_fe4c05c628f2_27 e c
example : tests check_fe4c05c628f2_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十五条（节选）　市人民代表大会常务委员会会议审议法规案时，根据需要，可以召开分组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_fe4c05c628f2_35 : Rule := ⟨"市人民代表大会常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "分组会议或者全体会议进行审议"⟩
theorem rule_fe4c05c628f2_35 (e : Evidence) (c : Claim) :
    review check_fe4c05c628f2_35 e c = .supported ↔ supported check_fe4c05c628f2_35 e c :=
  supported_iff check_fe4c05c628f2_35 e c
example : tests check_fe4c05c628f2_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十五条（节选）　必要时，可以延期审议。
可选决策程序
-/
def check_fe4c05c628f2_45 : Rule := ⟨"必要时，", some "必要时", none, .decision, "延期", "审议"⟩
theorem rule_fe4c05c628f2_45 (e : Evidence) (c : Claim) :
    review check_fe4c05c628f2_45 e c = .supported ↔ supported check_fe4c05c628f2_45 e c :=
  supported_iff check_fe4c05c628f2_45 e c
example : tests check_fe4c05c628f2_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十二条（节选）　必要时，可以设置保护围墙、护栏或者其他保护设施。
可选组织及规划
-/
def check_cc4364dfccc8_12 : Rule := ⟨"必要时，", some "必要时", none, .organization, "设置", "保护围墙、护栏或者其他保护设施"⟩
theorem rule_cc4364dfccc8_12 (e : Evidence) (c : Claim) :
    review check_cc4364dfccc8_12 e c = .supported ↔ supported check_cc4364dfccc8_12 e c :=
  supported_iff check_cc4364dfccc8_12 e c
example : tests check_cc4364dfccc8_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
