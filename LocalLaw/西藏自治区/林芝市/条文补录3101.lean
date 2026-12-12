import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十二条（节选）　主任会议认为必要时，可以邀请公民或者社会组织旁听常务委员会全体会议。
可选委托、授权及邀请
-/
def check_31051b4ec6b7_12 : Rule := ⟨"主任会议认为必要时，", none, none, .entrust, "邀请", "公民或者社会组织旁听常务委员会全体会议"⟩
theorem rule_31051b4ec6b7_12 (e : Evidence) (c : Claim) :
    review check_31051b4ec6b7_12 e c = .supported ↔ supported check_31051b4ec6b7_12 e c :=
  supported_iff check_31051b4ec6b7_12 e c
example : tests check_31051b4ec6b7_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十三条（节选）　常务委员会会议期间，常务委员会主任或者副主任可以召集列席会议的人大代表、县（市、区）人民代表大会常务委员会负责人、乡（镇）人大负责人、街道办事处人大工委负责人进行座谈。
可选议事与提交程序
-/
def check_31051b4ec6b7_13 : Rule := ⟨"常务委员会会议期间，常务委员会主任或者副主任", none, none, .convene, "召集", "列席会议的人大代表、县（市、区）人民代表大会常务委员会负责人、乡（镇）人大负责人、街道办事处人大工委负责人进行座谈"⟩
theorem rule_31051b4ec6b7_13 (e : Evidence) (c : Claim) :
    review check_31051b4ec6b7_13 e c = .supported ↔ supported check_31051b4ec6b7_13 e c :=
  supported_iff check_31051b4ec6b7_13 e c
example : tests check_31051b4ec6b7_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第三十七条（节选）　常务委员会会议对审议的议案，可以作出决议、决定。
可选决策程序
-/
def check_31051b4ec6b7_37 : Rule := ⟨"常务委员会会议对审议的议案，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_31051b4ec6b7_37 (e : Evidence) (c : Claim) :
    review check_31051b4ec6b7_37 e c = .supported ↔ supported check_31051b4ec6b7_37 e c :=
  supported_iff check_31051b4ec6b7_37 e c
example : tests check_31051b4ec6b7_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十七条（节选）　主席团第一次会议由市人民代表大会常务委员会主任召集，主任因故不能出席，可以委托副主任召集。
可选委托、授权及邀请
-/
def check_bbf407120c28_17 : Rule := ⟨"主席团第一次会议由市人民代表大会常务委员会主任召集，主任因故不能出席，", none, none, .entrust, "委托", "副主任召集"⟩
theorem rule_bbf407120c28_17 (e : Evidence) (c : Claim) :
    review check_bbf407120c28_17 e c = .supported ↔ supported check_bbf407120c28_17 e c :=
  supported_iff check_bbf407120c28_17 e c
example : tests check_bbf407120c28_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_50e926db5f3d_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_50e926db5f3d_25 (e : Evidence) (c : Claim) :
    review check_50e926db5f3d_25 e c = .supported ↔ supported check_50e926db5f3d_25 e c :=
  supported_iff check_50e926db5f3d_25 e c
example : tests check_50e926db5f3d_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_50e926db5f3d_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_50e926db5f3d_27 (e : Evidence) (c : Claim) :
    review check_50e926db5f3d_27 e c = .supported ↔ supported check_50e926db5f3d_27 e c :=
  supported_iff check_50e926db5f3d_27 e c
example : tests check_50e926db5f3d_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
