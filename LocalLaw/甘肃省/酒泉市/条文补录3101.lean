import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十一条（节选）　市人民代表大会各专门委员会、常务委员会工作机构可以组织起草法规草案的有关调研论证活动，
可选组织及规划
-/
def check_c3732a083d8c_11 : Rule := ⟨"市人民代表大会各专门委员会、常务委员会工作机构", none, none, .organization, "组织", "起草法规草案的有关调研论证活动"⟩
theorem rule_c3732a083d8c_11 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_11 e c = .supported ↔ supported check_c3732a083d8c_11 e c :=
  supported_iff check_c3732a083d8c_11 e c
example : tests check_c3732a083d8c_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请相关全国、省、市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_c3732a083d8c_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "相关全国、省、市人民代表大会代表参加"⟩
theorem rule_c3732a083d8c_15 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_15 e c = .supported ↔ supported check_c3732a083d8c_15 e c :=
  supported_iff check_c3732a083d8c_15 e c
example : tests check_c3732a083d8c_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c3732a083d8c_21 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c3732a083d8c_21 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_21 e c = .supported ↔ supported check_c3732a083d8c_21 e c :=
  supported_iff check_c3732a083d8c_21 e c
example : tests check_c3732a083d8c_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c3732a083d8c_23 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c3732a083d8c_23 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_23 e c = .supported ↔ supported check_c3732a083d8c_23 e c :=
  supported_iff check_c3732a083d8c_23 e c
example : tests check_c3732a083d8c_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十一条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_c3732a083d8c_31 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_c3732a083d8c_31 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_31 e c = .supported ↔ supported check_c3732a083d8c_31 e c :=
  supported_iff check_c3732a083d8c_31 e c
example : tests check_c3732a083d8c_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_c3732a083d8c_45 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_c3732a083d8c_45 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_45 e c = .supported ↔ supported check_c3732a083d8c_45 e c :=
  supported_iff check_c3732a083d8c_45 e c
example : tests check_c3732a083d8c_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十一条（节选）　对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，可以采用审议修正案并表决通过修改决定的形式进行修正。
可选办理方式
-/
def check_c3732a083d8c_51 : Rule := ⟨"对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，", none, none, .method, "采用", "审议修正案并表决通过修改决定的形式进行修正"⟩
theorem rule_c3732a083d8c_51 (e : Evidence) (c : Claim) :
    review check_c3732a083d8c_51 e c = .supported ↔ supported check_c3732a083d8c_51 e c :=
  supported_iff check_c3732a083d8c_51 e c
example : tests check_c3732a083d8c_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
