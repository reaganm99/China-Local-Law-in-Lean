import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d463517bf8b4_35 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d463517bf8b4_35 (e : Evidence) (c : Claim) :
    review check_d463517bf8b4_35 e c = .supported ↔ supported check_d463517bf8b4_35 e c :=
  supported_iff check_d463517bf8b4_35 e c
example : tests check_d463517bf8b4_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d463517bf8b4_37 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_d463517bf8b4_37 (e : Evidence) (c : Claim) :
    review check_d463517bf8b4_37 e c = .supported ↔ supported check_d463517bf8b4_37 e c :=
  supported_iff check_d463517bf8b4_37 e c
example : tests check_d463517bf8b4_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d463517bf8b4_59 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d463517bf8b4_59 (e : Evidence) (c : Claim) :
    review check_d463517bf8b4_59 e c = .supported ↔ supported check_d463517bf8b4_59 e c :=
  supported_iff check_d463517bf8b4_59 e c
example : tests check_d463517bf8b4_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十条（节选）　必要时，可以召开新闻发布会予以公布。
可选议事与提交程序
-/
def check_d463517bf8b4_70 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "新闻发布会予以公布"⟩
theorem rule_d463517bf8b4_70 (e : Evidence) (c : Claim) :
    review check_d463517bf8b4_70 e c = .supported ↔ supported check_d463517bf8b4_70 e c :=
  supported_iff check_d463517bf8b4_70 e c
example : tests check_d463517bf8b4_70 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十三条（节选）　业主委员会可以设置候补委员，
可选组织及规划
-/
def check_9f4dbcbcf9e2_13 : Rule := ⟨"业主委员会", none, none, .organization, "设置", "候补委员"⟩
theorem rule_9f4dbcbcf9e2_13 (e : Evidence) (c : Claim) :
    review check_9f4dbcbcf9e2_13 e c = .supported ↔ supported check_9f4dbcbcf9e2_13 e c :=
  supported_iff check_9f4dbcbcf9e2_13 e c
example : tests check_9f4dbcbcf9e2_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二十条（节选）　利用共有部分开展经营活动，经业主共同决定，可以授权业主委员会管理，
可选委托、授权及邀请
-/
def check_9f4dbcbcf9e2_20 : Rule := ⟨"利用共有部分开展经营活动，经业主共同决定，", some "经业主共同决定", none, .entrust, "授权", "业主委员会管理"⟩
theorem rule_9f4dbcbcf9e2_20 (e : Evidence) (c : Claim) :
    review check_9f4dbcbcf9e2_20 e c = .supported ↔ supported check_9f4dbcbcf9e2_20 e c :=
  supported_iff check_9f4dbcbcf9e2_20 e c
example : tests check_9f4dbcbcf9e2_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
