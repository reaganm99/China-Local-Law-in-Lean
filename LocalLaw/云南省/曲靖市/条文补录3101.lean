import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十八条（节选）　立法调研活动，可以邀请全国、省、市、县等各级人大代表参加。
可选委托、授权及邀请
-/
def check_79d7e9ae22cb_18 : Rule := ⟨"立法调研活动，", none, none, .entrust, "邀请", "全国、省、市、县等各级人大代表参加"⟩
theorem rule_79d7e9ae22cb_18 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_18 e c = .supported ↔ supported check_79d7e9ae22cb_18 e c :=
  supported_iff check_79d7e9ae22cb_18 e c
example : tests check_79d7e9ae22cb_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十三条（节选）　有关委员会进行立法调研，可以邀请有关的代表参加。
可选委托、授权及邀请
-/
def check_79d7e9ae22cb_23 : Rule := ⟨"有关委员会进行立法调研，", none, none, .entrust, "邀请", "有关的代表参加"⟩
theorem rule_79d7e9ae22cb_23 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_23 e c = .supported ↔ supported check_79d7e9ae22cb_23 e c :=
  supported_iff check_79d7e9ae22cb_23 e c
example : tests check_79d7e9ae22cb_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十八条（节选）　必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_79d7e9ae22cb_28 : Rule := ⟨"必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_79d7e9ae22cb_28 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_28 e c = .supported ↔ supported check_79d7e9ae22cb_28 e c :=
  supported_iff check_79d7e9ae22cb_28 e c
example : tests check_79d7e9ae22cb_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人大常委会根据市人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_79d7e9ae22cb_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人大常委会根据市人民代表大会代表的意见进一步审议"⟩
theorem rule_79d7e9ae22cb_30 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_30 e c = .supported ↔ supported check_79d7e9ae22cb_30 e c :=
  supported_iff check_79d7e9ae22cb_30 e c
example : tests check_79d7e9ae22cb_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十五条（节选）　列入市人大常委会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧意见的，主任会议可以决定搁置审议或者暂不付表决。
可选决策程序
-/
def check_79d7e9ae22cb_55 : Rule := ⟨"列入市人大常委会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧意见的，主任会议", none, none, .decision, "决定", "搁置审议或者暂不付表决"⟩
theorem rule_79d7e9ae22cb_55 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_55 e c = .supported ↔ supported check_79d7e9ae22cb_55 e c :=
  supported_iff check_79d7e9ae22cb_55 e c
example : tests check_79d7e9ae22cb_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十七条（节选）　实行市场化运行的调解组织调解纠纷，可以收取合理费用，
可选办理方式
-/
def check_4a84919ae7a7_47 : Rule := ⟨"实行市场化运行的调解组织调解纠纷，", none, none, .method, "收取", "合理费用"⟩
theorem rule_4a84919ae7a7_47 (e : Evidence) (c : Claim) :
    review check_4a84919ae7a7_47 e c = .supported ↔ supported check_4a84919ae7a7_47 e c :=
  supported_iff check_4a84919ae7a7_47 e c
example : tests check_4a84919ae7a7_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
