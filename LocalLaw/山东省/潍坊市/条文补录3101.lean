import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十六条（节选）　市人民代表大会专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_644c50a64345_16 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_644c50a64345_16 (e : Evidence) (c : Claim) :
    review check_644c50a64345_16 e c = .supported ↔ supported check_644c50a64345_16 e c :=
  supported_iff check_644c50a64345_16 e c
example : tests check_644c50a64345_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_644c50a64345_22 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_644c50a64345_22 (e : Evidence) (c : Claim) :
    review check_644c50a64345_22 e c = .supported ↔ supported check_644c50a64345_22 e c :=
  supported_iff check_644c50a64345_22 e c
example : tests check_644c50a64345_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_644c50a64345_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_644c50a64345_24 (e : Evidence) (c : Claim) :
    review check_644c50a64345_24 e c = .supported ↔ supported check_644c50a64345_24 e c :=
  supported_iff check_644c50a64345_24 e c
example : tests check_644c50a64345_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_644c50a64345_42 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_644c50a64345_42 (e : Evidence) (c : Claim) :
    review check_644c50a64345_42 e c = .supported ↔ supported check_644c50a64345_42 e c :=
  supported_iff check_644c50a64345_42 e c
example : tests check_644c50a64345_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十五条（节选）　市、县（市、区）人民政府按照有关规定组织调查处理的火灾事故，可以直接组织火灾事故调查组进行调查，
可选组织及规划
-/
def check_7e65bc0b89c6_45 : Rule := ⟨"市、县（市、区）人民政府按照有关规定组织调查处理的火灾事故，", none, some "直接", .organization, "组织", "火灾事故调查组进行调查"⟩
theorem rule_7e65bc0b89c6_45 (e : Evidence) (c : Claim) :
    review check_7e65bc0b89c6_45 e c = .supported ↔ supported check_7e65bc0b89c6_45 e c :=
  supported_iff check_7e65bc0b89c6_45 e c
example : tests check_7e65bc0b89c6_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
