import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十条（节选）　情况紧急需要施工的，可以安排学生放假或者采取必要的隔离防护措施，
可选组织及规划
-/
def check_b76a7efce8a9_20 : Rule := ⟨"情况紧急需要施工的，", none, none, .organization, "安排", "学生放假或者采取必要的隔离防护措施"⟩
theorem rule_b76a7efce8a9_20 (e : Evidence) (c : Claim) :
    review check_b76a7efce8a9_20 e c = .supported ↔ supported check_b76a7efce8a9_20 e c :=
  supported_iff check_b76a7efce8a9_20 e c
example : tests check_b76a7efce8a9_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_9a8ce6c14dde_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_9a8ce6c14dde_22 (e : Evidence) (c : Claim) :
    review check_9a8ce6c14dde_22 e c = .supported ↔ supported check_9a8ce6c14dde_22 e c :=
  supported_iff check_9a8ce6c14dde_22 e c
example : tests check_9a8ce6c14dde_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9a8ce6c14dde_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9a8ce6c14dde_26 (e : Evidence) (c : Claim) :
    review check_9a8ce6c14dde_26 e c = .supported ↔ supported check_9a8ce6c14dde_26 e c :=
  supported_iff check_9a8ce6c14dde_26 e c
example : tests check_9a8ce6c14dde_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_9a8ce6c14dde_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_9a8ce6c14dde_28 (e : Evidence) (c : Claim) :
    review check_9a8ce6c14dde_28 e c = .supported ↔ supported check_9a8ce6c14dde_28 e c :=
  supported_iff check_9a8ce6c14dde_28 e c
example : tests check_9a8ce6c14dde_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_9a8ce6c14dde_48 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_9a8ce6c14dde_48 (e : Evidence) (c : Claim) :
    review check_9a8ce6c14dde_48 e c = .supported ↔ supported check_9a8ce6c14dde_48 e c :=
  supported_iff check_9a8ce6c14dde_48 e c
example : tests check_9a8ce6c14dde_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_9a8ce6c14dde_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_9a8ce6c14dde_50 (e : Evidence) (c : Claim) :
    review check_9a8ce6c14dde_50 e c = .supported ↔ supported check_9a8ce6c14dde_50 e c :=
  supported_iff check_9a8ce6c14dde_50 e c
example : tests check_9a8ce6c14dde_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十八条（节选）　政务服务大厅可以根据申请人的实际情况提供代办帮办便利服务。
可选办理方式
-/
def check_6e673c210492_28 : Rule := ⟨"政务服务大厅", none, some "根据申请人的实际情况", .method, "提供", "代办帮办便利服务"⟩
theorem rule_6e673c210492_28 (e : Evidence) (c : Claim) :
    review check_6e673c210492_28 e c = .supported ↔ supported check_6e673c210492_28 e c :=
  supported_iff check_6e673c210492_28 e c
example : tests check_6e673c210492_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
