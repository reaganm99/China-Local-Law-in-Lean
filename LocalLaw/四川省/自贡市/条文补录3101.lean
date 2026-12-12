import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十四条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ae10cae5e257_24 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ae10cae5e257_24 (e : Evidence) (c : Claim) :
    review check_ae10cae5e257_24 e c = .supported ↔ supported check_ae10cae5e257_24 e c :=
  supported_iff check_ae10cae5e257_24 e c
example : tests check_ae10cae5e257_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ae10cae5e257_29 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ae10cae5e257_29 (e : Evidence) (c : Claim) :
    review check_ae10cae5e257_29 e c = .supported ↔ supported check_ae10cae5e257_29 e c :=
  supported_iff check_ae10cae5e257_29 e c
example : tests check_ae10cae5e257_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ae10cae5e257_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ae10cae5e257_31 (e : Evidence) (c : Claim) :
    review check_ae10cae5e257_31 e c = .supported ↔ supported check_ae10cae5e257_31 e c :=
  supported_iff check_ae10cae5e257_31 e c
example : tests check_ae10cae5e257_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ae10cae5e257_47 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ae10cae5e257_47 (e : Evidence) (c : Claim) :
    review check_ae10cae5e257_47 e c = .supported ↔ supported check_ae10cae5e257_47 e c :=
  supported_iff check_ae10cae5e257_47 e c
example : tests check_ae10cae5e257_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ae10cae5e257_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ae10cae5e257_49 (e : Evidence) (c : Claim) :
    review check_ae10cae5e257_49 e c = .supported ↔ supported check_ae10cae5e257_49 e c :=
  supported_iff check_ae10cae5e257_49 e c
example : tests check_ae10cae5e257_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第二十四条（节选）　建设单位可以邀请专业经营单位、物业服务人或者物业咨询机构等提前介入项目的开发建设，
可选委托、授权及邀请
-/
def check_7e556fc8ed1b_24 : Rule := ⟨"建设单位", none, none, .entrust, "邀请", "专业经营单位、物业服务人或者物业咨询机构等提前介入项目的开发建设"⟩
theorem rule_7e556fc8ed1b_24 (e : Evidence) (c : Claim) :
    review check_7e556fc8ed1b_24 e c = .supported ↔ supported check_7e556fc8ed1b_24 e c :=
  supported_iff check_7e556fc8ed1b_24 e c
example : tests check_7e556fc8ed1b_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第二十七条（节选）　前期物业服务期间，首套住宅物业交付满一年的，建设单位可以委托第三方专业机构对前期物业服务人服务等级进行评定。
可选委托、授权及邀请
-/
def check_7e556fc8ed1b_27 : Rule := ⟨"前期物业服务期间，首套住宅物业交付满一年的，建设单位", none, none, .entrust, "委托", "第三方专业机构对前期物业服务人服务等级进行评定"⟩
theorem rule_7e556fc8ed1b_27 (e : Evidence) (c : Claim) :
    review check_7e556fc8ed1b_27 e c = .supported ↔ supported check_7e556fc8ed1b_27 e c :=
  supported_iff check_7e556fc8ed1b_27 e c
example : tests check_7e556fc8ed1b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十条（节选）　经业主共同决定，利用共有部分开展经营活动，可以授权业主委员会管理，
可选委托、授权及邀请
-/
def check_7e556fc8ed1b_40 : Rule := ⟨"经业主共同决定，利用共有部分开展经营活动，", some "经业主共同决定", none, .entrust, "授权", "业主委员会管理"⟩
theorem rule_7e556fc8ed1b_40 (e : Evidence) (c : Claim) :
    review check_7e556fc8ed1b_40 e c = .supported ↔ supported check_7e556fc8ed1b_40 e c :=
  supported_iff check_7e556fc8ed1b_40 e c
example : tests check_7e556fc8ed1b_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
