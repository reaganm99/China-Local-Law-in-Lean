import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表会议，
可选议事与提交程序
-/
def check_239aa8b2b51d_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表会议"⟩
theorem rule_239aa8b2b51d_13 (e : Evidence) (c : Claim) :
    review check_239aa8b2b51d_13 e c = .supported ↔ supported check_239aa8b2b51d_13 e c :=
  supported_iff check_239aa8b2b51d_13 e c
example : tests check_239aa8b2b51d_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_239aa8b2b51d_15 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_239aa8b2b51d_15 (e : Evidence) (c : Claim) :
    review check_239aa8b2b51d_15 e c = .supported ↔ supported check_239aa8b2b51d_15 e c :=
  supported_iff check_239aa8b2b51d_15 e c
example : tests check_239aa8b2b51d_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十六条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_239aa8b2b51d_36 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_239aa8b2b51d_36 (e : Evidence) (c : Claim) :
    review check_239aa8b2b51d_36 e c = .supported ↔ supported check_239aa8b2b51d_36 e c :=
  supported_iff check_239aa8b2b51d_36 e c
example : tests check_239aa8b2b51d_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十六条（节选）　畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者可以通过种植和养殖相结合的方式对畜禽、水产养殖废弃物进行消纳利用。
可选办理方式
-/
def check_dde632f7bb66_26 : Rule := ⟨"畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者", none, none, .method, "通过", "种植和养殖相结合的方式对畜禽、水产养殖废弃物进行消纳利用"⟩
theorem rule_dde632f7bb66_26 (e : Evidence) (c : Claim) :
    review check_dde632f7bb66_26 e c = .supported ↔ supported check_dde632f7bb66_26 e c :=
  supported_iff check_dde632f7bb66_26 e c
example : tests check_dde632f7bb66_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
