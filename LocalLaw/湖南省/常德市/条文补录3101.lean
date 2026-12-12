import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_5754e60f6ea6_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_5754e60f6ea6_13 (e : Evidence) (c : Claim) :
    review check_5754e60f6ea6_13 e c = .supported ↔ supported check_5754e60f6ea6_13 e c :=
  supported_iff check_5754e60f6ea6_13 e c
example : tests check_5754e60f6ea6_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十九条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开全体会议，
可选议事与提交程序
-/
def check_5754e60f6ea6_19 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "全体会议"⟩
theorem rule_5754e60f6ea6_19 (e : Evidence) (c : Claim) :
    review check_5754e60f6ea6_19 e c = .supported ↔ supported check_5754e60f6ea6_19 e c :=
  supported_iff check_5754e60f6ea6_19 e c
example : tests check_5754e60f6ea6_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第三十二条（节选）　列入常务委员会会议审议的地方性法规案，因对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_5754e60f6ea6_32 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_5754e60f6ea6_32 (e : Evidence) (c : Claim) :
    review check_5754e60f6ea6_32 e c = .supported ↔ supported check_5754e60f6ea6_32 e c :=
  supported_iff check_5754e60f6ea6_32 e c
example : tests check_5754e60f6ea6_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
