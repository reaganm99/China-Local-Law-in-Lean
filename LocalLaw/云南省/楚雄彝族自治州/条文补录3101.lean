import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第十八条（节选）　有关委员会进行立法调研，可以邀请有关的州人大代表参加。
可选委托、授权及邀请
-/
def check_8758a9f61eb9_18 : Rule := ⟨"有关委员会进行立法调研，", none, none, .entrust, "邀请", "有关的州人大代表参加"⟩
theorem rule_8758a9f61eb9_18 (e : Evidence) (c : Claim) :
    review check_8758a9f61eb9_18 e c = .supported ↔ supported check_8758a9f61eb9_18 e c :=
  supported_iff check_8758a9f61eb9_18 e c
example : tests check_8758a9f61eb9_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据州人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8758a9f61eb9_24 : Rule := ⟨"法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据州人大代表的意见进一步审议"⟩
theorem rule_8758a9f61eb9_24 (e : Evidence) (c : Claim) :
    review check_8758a9f61eb9_24 e c = .supported ↔ supported check_8758a9f61eb9_24 e c :=
  supported_iff check_8758a9f61eb9_24 e c
example : tests check_8758a9f61eb9_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十一条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，
可选决策程序
-/
def check_8758a9f61eb9_31 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将地方性法规草案表决稿交付表决"⟩
theorem rule_8758a9f61eb9_31 (e : Evidence) (c : Claim) :
    review check_8758a9f61eb9_31 e c = .supported ↔ supported check_8758a9f61eb9_31 e c :=
  supported_iff check_8758a9f61eb9_31 e c
example : tests check_8758a9f61eb9_31 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8758a9f61eb9_32 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8758a9f61eb9_32 (e : Evidence) (c : Claim) :
    review check_8758a9f61eb9_32 e c = .supported ↔ supported check_8758a9f61eb9_32 e c :=
  supported_iff check_8758a9f61eb9_32 e c
example : tests check_8758a9f61eb9_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
