import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表会议，
可选议事与提交程序
-/
def check_1085f4ddfce7_12 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表会议"⟩
theorem rule_1085f4ddfce7_12 (e : Evidence) (c : Claim) :
    review check_1085f4ddfce7_12 e c = .supported ↔ supported check_1085f4ddfce7_12 e c :=
  supported_iff check_1085f4ddfce7_12 e c
example : tests check_1085f4ddfce7_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1085f4ddfce7_14 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_1085f4ddfce7_14 (e : Evidence) (c : Claim) :
    review check_1085f4ddfce7_14 e c = .supported ↔ supported check_1085f4ddfce7_14 e c :=
  supported_iff check_1085f4ddfce7_14 e c
example : tests check_1085f4ddfce7_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第三十三条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1085f4ddfce7_33 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1085f4ddfce7_33 (e : Evidence) (c : Claim) :
    review check_1085f4ddfce7_33 e c = .supported ↔ supported check_1085f4ddfce7_33 e c :=
  supported_iff check_1085f4ddfce7_33 e c
example : tests check_1085f4ddfce7_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第十九条（节选）　承担文明行为促进工作职责的有关部门和单位，可以聘请劝导员、监督员，
可选委托、授权及邀请
-/
def check_5c08062ae83b_19 : Rule := ⟨"承担文明行为促进工作职责的有关部门和单位，", none, none, .entrust, "聘请", "劝导员、监督员"⟩
theorem rule_5c08062ae83b_19 (e : Evidence) (c : Claim) :
    review check_5c08062ae83b_19 e c = .supported ↔ supported check_5c08062ae83b_19 e c :=
  supported_iff check_5c08062ae83b_19 e c
example : tests check_5c08062ae83b_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
