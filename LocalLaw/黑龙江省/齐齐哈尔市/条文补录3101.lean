import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_10332f7df3b4_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_10332f7df3b4_26 (e : Evidence) (c : Claim) :
    review check_10332f7df3b4_26 e c = .supported ↔ supported check_10332f7df3b4_26 e c :=
  supported_iff check_10332f7df3b4_26 e c
example : tests check_10332f7df3b4_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十一条（节选）　常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_10332f7df3b4_41 : Rule := ⟨"常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_10332f7df3b4_41 (e : Evidence) (c : Claim) :
    review check_10332f7df3b4_41 e c = .supported ↔ supported check_10332f7df3b4_41 e c :=
  supported_iff check_10332f7df3b4_41 e c
example : tests check_10332f7df3b4_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十条（节选）　常务委员会举行会议，可以邀请有关的市人民代表大会代表列席会议。
可选委托、授权及邀请
-/
def check_1d64eb3027bf_10 : Rule := ⟨"常务委员会举行会议，", none, none, .entrust, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_1d64eb3027bf_10 (e : Evidence) (c : Claim) :
    review check_1d64eb3027bf_10 e c = .supported ↔ supported check_1d64eb3027bf_10 e c :=
  supported_iff check_1d64eb3027bf_10 e c
example : tests check_1d64eb3027bf_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十六条（节选）　主任会议根据工作需要，可以委托专门委员会或者常务委员会工作机构、办事机构起草议案草案，
可选委托、授权及邀请
-/
def check_1d64eb3027bf_16 : Rule := ⟨"主任会议根据工作需要，", none, none, .entrust, "委托", "专门委员会或者常务委员会工作机构、办事机构起草议案草案"⟩
theorem rule_1d64eb3027bf_16 (e : Evidence) (c : Claim) :
    review check_1d64eb3027bf_16 e c = .supported ↔ supported check_1d64eb3027bf_16 e c :=
  supported_iff check_1d64eb3027bf_16 e c
example : tests check_1d64eb3027bf_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十八条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_1d64eb3027bf_18 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_1d64eb3027bf_18 (e : Evidence) (c : Claim) :
    review check_1d64eb3027bf_18 e c = .supported ↔ supported check_1d64eb3027bf_18 e c :=
  supported_iff check_1d64eb3027bf_18 e c
example : tests check_1d64eb3027bf_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
