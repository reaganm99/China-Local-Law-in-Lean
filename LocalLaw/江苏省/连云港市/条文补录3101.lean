import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f3d48d5c2350_34 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f3d48d5c2350_34 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_34 e c = .supported ↔ supported check_f3d48d5c2350_34 e c :=
  supported_iff check_f3d48d5c2350_34 e c
example : tests check_f3d48d5c2350_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f3d48d5c2350_36 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f3d48d5c2350_36 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_36 e c = .supported ↔ supported check_f3d48d5c2350_36 e c :=
  supported_iff check_f3d48d5c2350_36 e c
example : tests check_f3d48d5c2350_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十七条（节选）　有关的专门委员会审议或者常务委员会工作机构审查地方性法规案时，可以邀请其他专门委员会或者常务委员会工作机构成员列席会议，
可选委托、授权及邀请
-/
def check_f3d48d5c2350_47 : Rule := ⟨"有关的专门委员会审议或者常务委员会工作机构审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会工作机构成员列席会议"⟩
theorem rule_f3d48d5c2350_47 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_47 e c = .supported ↔ supported check_f3d48d5c2350_47 e c :=
  supported_iff check_f3d48d5c2350_47 e c
example : tests check_f3d48d5c2350_47 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十七条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_f3d48d5c2350_57 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_f3d48d5c2350_57 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_57 e c = .supported ↔ supported check_f3d48d5c2350_57 e c :=
  supported_iff check_f3d48d5c2350_57 e c
example : tests check_f3d48d5c2350_57 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_f3d48d5c2350_58 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_f3d48d5c2350_58 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_58 e c = .supported ↔ supported check_f3d48d5c2350_58 e c :=
  supported_iff check_f3d48d5c2350_58 e c
example : tests check_f3d48d5c2350_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十一条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_f3d48d5c2350_71 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_f3d48d5c2350_71 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_71 e c = .supported ↔ supported check_f3d48d5c2350_71 e c :=
  supported_iff check_f3d48d5c2350_71 e c
example : tests check_f3d48d5c2350_71 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
