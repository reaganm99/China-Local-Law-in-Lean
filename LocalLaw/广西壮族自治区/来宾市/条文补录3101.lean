import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十六条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_7e25c278474b_26 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_7e25c278474b_26 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_26 e c = .supported ↔ supported check_7e25c278474b_26 e c :=
  supported_iff check_7e25c278474b_26 e c
example : tests check_7e25c278474b_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_7e25c278474b_32 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_7e25c278474b_32 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_32 e c = .supported ↔ supported check_7e25c278474b_32 e c :=
  supported_iff check_7e25c278474b_32 e c
example : tests check_7e25c278474b_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_7e25c278474b_34 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_7e25c278474b_34 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_34 e c = .supported ↔ supported check_7e25c278474b_34 e c :=
  supported_iff check_7e25c278474b_34 e c
example : tests check_7e25c278474b_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十九条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_7e25c278474b_39 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_7e25c278474b_39 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_39 e c = .supported ↔ supported check_7e25c278474b_39 e c :=
  supported_iff check_7e25c278474b_39 e c
example : tests check_7e25c278474b_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_7e25c278474b_51 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_7e25c278474b_51 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_51 e c = .supported ↔ supported check_7e25c278474b_51 e c :=
  supported_iff check_7e25c278474b_51 e c
example : tests check_7e25c278474b_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_7e25c278474b_53 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大原则分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_7e25c278474b_53 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_53 e c = .supported ↔ supported check_7e25c278474b_53 e c :=
  supported_iff check_7e25c278474b_53 e c
example : tests check_7e25c278474b_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十四条（节选）　市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动可以委托第三方机构进行。
可选委托、授权及邀请
-/
def check_7e25c278474b_74 : Rule := ⟨"市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动", none, none, .entrust, "委托", "第三方机构进行"⟩
theorem rule_7e25c278474b_74 (e : Evidence) (c : Claim) :
    review check_7e25c278474b_74 e c = .supported ↔ supported check_7e25c278474b_74 e c :=
  supported_iff check_7e25c278474b_74 e c
example : tests check_7e25c278474b_74 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
