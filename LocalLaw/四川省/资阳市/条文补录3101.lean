import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十七条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_463c8cd5aa99_37 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关市人民代表大会代表参加"⟩
theorem rule_463c8cd5aa99_37 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_37 e c = .supported ↔ supported check_463c8cd5aa99_37 e c :=
  supported_iff check_463c8cd5aa99_37 e c
example : tests check_463c8cd5aa99_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_463c8cd5aa99_42 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_463c8cd5aa99_42 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_42 e c = .supported ↔ supported check_463c8cd5aa99_42 e c :=
  supported_iff check_463c8cd5aa99_42 e c
example : tests check_463c8cd5aa99_42 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_463c8cd5aa99_44 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_463c8cd5aa99_44 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_44 e c = .supported ↔ supported check_463c8cd5aa99_44 e c :=
  supported_iff check_463c8cd5aa99_44 e c
example : tests check_463c8cd5aa99_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第六十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂时不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_463c8cd5aa99_64 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂时不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_463c8cd5aa99_64 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_64 e c = .supported ↔ supported check_463c8cd5aa99_64 e c :=
  supported_iff check_463c8cd5aa99_64 e c
example : tests check_463c8cd5aa99_64 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第六十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_463c8cd5aa99_67 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_463c8cd5aa99_67 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_67 e c = .supported ↔ supported check_463c8cd5aa99_67 e c :=
  supported_iff check_463c8cd5aa99_67 e c
example : tests check_463c8cd5aa99_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
