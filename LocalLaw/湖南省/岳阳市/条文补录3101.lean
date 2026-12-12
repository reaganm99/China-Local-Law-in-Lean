import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表会议，
可选议事与提交程序
-/
def check_0cdb35d78054_14 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表会议"⟩
theorem rule_0cdb35d78054_14 (e : Evidence) (c : Claim) :
    review check_0cdb35d78054_14 e c = .supported ↔ supported check_0cdb35d78054_14 e c :=
  supported_iff check_0cdb35d78054_14 e c
example : tests check_0cdb35d78054_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0cdb35d78054_16 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_0cdb35d78054_16 (e : Evidence) (c : Claim) :
    review check_0cdb35d78054_16 e c = .supported ↔ supported check_0cdb35d78054_16 e c :=
  supported_iff check_0cdb35d78054_16 e c
example : tests check_0cdb35d78054_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第三十四条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0cdb35d78054_34 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0cdb35d78054_34 (e : Evidence) (c : Claim) :
    review check_0cdb35d78054_34 e c = .supported ↔ supported check_0cdb35d78054_34 e c :=
  supported_iff check_0cdb35d78054_34 e c
example : tests check_0cdb35d78054_34 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第五条（节选）　业主大会可以决定采用招标或者协议方式选聘物业服务人。
可选决策程序
-/
def check_a526aa6d5d14_5 : Rule := ⟨"业主大会", none, none, .decision, "决定", "采用招标或者协议方式选聘物业服务人"⟩
theorem rule_a526aa6d5d14_5 (e : Evidence) (c : Claim) :
    review check_a526aa6d5d14_5 e c = .supported ↔ supported check_a526aa6d5d14_5 e c :=
  supported_iff check_a526aa6d5d14_5 e c
example : tests check_a526aa6d5d14_5 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
