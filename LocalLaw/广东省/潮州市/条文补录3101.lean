import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十五条（节选）　有关的专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_03071e0ac407_25 : Rule := ⟨"有关的专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_03071e0ac407_25 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_25 e c = .supported ↔ supported check_03071e0ac407_25 e c :=
  supported_iff check_03071e0ac407_25 e c
example : tests check_03071e0ac407_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十六条（节选）　专门委员会和市人民代表大会常务委员会工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_03071e0ac407_26 : Rule := ⟨"专门委员会和市人民代表大会常务委员会工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_03071e0ac407_26 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_26 e c = .supported ↔ supported check_03071e0ac407_26 e c :=
  supported_iff check_03071e0ac407_26 e c
example : tests check_03071e0ac407_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_03071e0ac407_33 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_03071e0ac407_33 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_33 e c = .supported ↔ supported check_03071e0ac407_33 e c :=
  supported_iff check_03071e0ac407_33 e c
example : tests check_03071e0ac407_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_03071e0ac407_35 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_03071e0ac407_35 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_35 e c = .supported ↔ supported check_03071e0ac407_35 e c :=
  supported_iff check_03071e0ac407_35 e c
example : tests check_03071e0ac407_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十二条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开分组会议或者全体会议，
可选议事与提交程序
-/
def check_03071e0ac407_52 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "分组会议或者全体会议"⟩
theorem rule_03071e0ac407_52 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_52 e c = .supported ↔ supported check_03071e0ac407_52 e c :=
  supported_iff check_03071e0ac407_52 e c
example : tests check_03071e0ac407_52 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_03071e0ac407_62 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_03071e0ac407_62 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_62 e c = .supported ↔ supported check_03071e0ac407_62 e c :=
  supported_iff check_03071e0ac407_62 e c
example : tests check_03071e0ac407_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
