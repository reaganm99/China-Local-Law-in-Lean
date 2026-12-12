import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十四条（节选）　当事人不愿协商或者协商不成的，专利权人或者利害关系人可以请求市管理专利工作的部门调解或者处理，
可选申请及提议
-/
def check_d30c9db2523d_14 : Rule := ⟨"当事人不愿协商或者协商不成的，专利权人或者利害关系人", none, none, .request, "请求", "市管理专利工作的部门调解或者处理"⟩
theorem rule_d30c9db2523d_14 (e : Evidence) (c : Claim) :
    review check_d30c9db2523d_14 e c = .supported ↔ supported check_d30c9db2523d_14 e c :=
  supported_iff check_d30c9db2523d_14 e c
example : tests check_d30c9db2523d_14 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十六条（节选）　在处理专利侵权纠纷过程中，市管理专利工作的部门可以根据需要或者当事人的申请，委托专利技术鉴定咨询委员会对专利技术进行鉴定。
可选委托、授权及邀请
-/
def check_d30c9db2523d_16 : Rule := ⟨"在处理专利侵权纠纷过程中，市管理专利工作的部门", none, some "根据需要或者当事人的申请", .entrust, "委托", "专利技术鉴定咨询委员会对专利技术进行鉴定"⟩
theorem rule_d30c9db2523d_16 (e : Evidence) (c : Claim) :
    review check_d30c9db2523d_16 e c = .supported ↔ supported check_d30c9db2523d_16 e c :=
  supported_iff check_d30c9db2523d_16 e c
example : tests check_d30c9db2523d_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定。
可选决策程序
-/
def check_9a18f0e06cd7_8 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_9a18f0e06cd7_8 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_8 e c = .supported ↔ supported check_9a18f0e06cd7_8 e c :=
  supported_iff check_9a18f0e06cd7_8 e c
example : tests check_9a18f0e06cd7_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十条（节选）　有关专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_9a18f0e06cd7_20 : Rule := ⟨"有关专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_9a18f0e06cd7_20 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_20 e c = .supported ↔ supported check_9a18f0e06cd7_20 e c :=
  supported_iff check_9a18f0e06cd7_20 e c
example : tests check_9a18f0e06cd7_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9a18f0e06cd7_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9a18f0e06cd7_25 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_25 e c = .supported ↔ supported check_9a18f0e06cd7_25 e c :=
  supported_iff check_9a18f0e06cd7_25 e c
example : tests check_9a18f0e06cd7_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_9a18f0e06cd7_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_9a18f0e06cd7_27 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_27 e c = .supported ↔ supported check_9a18f0e06cd7_27 e c :=
  supported_iff check_9a18f0e06cd7_27 e c
example : tests check_9a18f0e06cd7_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，根据需要可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_9a18f0e06cd7_35 : Rule := ⟨"常务委员会会议审议法规案时，根据需要", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_9a18f0e06cd7_35 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_35 e c = .supported ↔ supported check_9a18f0e06cd7_35 e c :=
  supported_iff check_9a18f0e06cd7_35 e c
example : tests check_9a18f0e06cd7_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十五条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_9a18f0e06cd7_45 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_9a18f0e06cd7_45 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_45 e c = .supported ↔ supported check_9a18f0e06cd7_45 e c :=
  supported_iff check_9a18f0e06cd7_45 e c
example : tests check_9a18f0e06cd7_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十七条（节选）　列入常务委员会会议议程审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_9a18f0e06cd7_47 : Rule := ⟨"列入常务委员会会议议程审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_9a18f0e06cd7_47 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_47 e c = .supported ↔ supported check_9a18f0e06cd7_47 e c :=
  supported_iff check_9a18f0e06cd7_47 e c
example : tests check_9a18f0e06cd7_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十二条（节选）　有关专门委员会、常务委员会有关工作机构认为必要时，可以召开会议对备案规章进行审查，
可选议事与提交程序
-/
def check_9a18f0e06cd7_62 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构认为必要时，", none, none, .convene, "召开会议", "对备案规章进行审查"⟩
theorem rule_9a18f0e06cd7_62 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_62 e c = .supported ↔ supported check_9a18f0e06cd7_62 e c :=
  supported_iff check_9a18f0e06cd7_62 e c
example : tests check_9a18f0e06cd7_62 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十一条（节选）　通过市人大常委会代表资格审查委员会或者特定问题调查委员会组成人员的人选，可以合并表决。
可选办理方式
-/
def check_06b594e3f5ab_21 : Rule := ⟨"通过市人大常委会代表资格审查委员会或者特定问题调查委员会组成人员的人选，", none, none, .method, "合并", "表决"⟩
theorem rule_06b594e3f5ab_21 (e : Evidence) (c : Claim) :
    review check_06b594e3f5ab_21 e c = .supported ↔ supported check_06b594e3f5ab_21 e c :=
  supported_iff check_06b594e3f5ab_21 e c
example : tests check_06b594e3f5ab_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三条（节选）　遇有特殊情况，常务委员会可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_89354d4785b3_3 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_89354d4785b3_3 (e : Evidence) (c : Claim) :
    review check_89354d4785b3_3 e c = .supported ↔ supported check_89354d4785b3_3 e c :=
  supported_iff check_89354d4785b3_3 e c
example : tests check_89354d4785b3_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第十二条（节选）　常务委员会主任会议根据各代表团提出的意见，可以提出调整意见，
可选申请及提议
-/
def check_89354d4785b3_12 : Rule := ⟨"常务委员会主任会议根据各代表团提出的意见，", none, none, .request, "提出", "调整意见"⟩
theorem rule_89354d4785b3_12 (e : Evidence) (c : Claim) :
    review check_89354d4785b3_12 e c = .supported ↔ supported check_89354d4785b3_12 e c :=
  supported_iff check_89354d4785b3_12 e c
example : tests check_89354d4785b3_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十九条（节选）　专门委员会审议议案，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_89354d4785b3_29 : Rule := ⟨"专门委员会审议议案，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_89354d4785b3_29 (e : Evidence) (c : Claim) :
    review check_89354d4785b3_29 e c = .supported ↔ supported check_89354d4785b3_29 e c :=
  supported_iff check_89354d4785b3_29 e c
example : tests check_89354d4785b3_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十一条（节选）　具备办学条件，达到设置标准的，可以直接申请正式设立。
可选申请及提议
-/
def check_03b79c1e8901_11 : Rule := ⟨"具备办学条件，达到设置标准的，", none, some "直接", .request, "申请", "正式设立"⟩
theorem rule_03b79c1e8901_11 (e : Evidence) (c : Claim) :
    review check_03b79c1e8901_11 e c = .supported ↔ supported check_03b79c1e8901_11 e c :=
  supported_iff check_03b79c1e8901_11 e c
example : tests check_03b79c1e8901_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第七条（节选）　乡(镇)、村可以根据当地农业发展的需要，成立专业性农民技术组织。
可选组织及规划
-/
def check_10ebe3a58610_7 : Rule := ⟨"乡(镇)、村", none, some "根据当地农业发展的需要", .organization, "成立", "专业性农民技术组织"⟩
theorem rule_10ebe3a58610_7 (e : Evidence) (c : Claim) :
    review check_10ebe3a58610_7 e c = .supported ↔ supported check_10ebe3a58610_7 e c :=
  supported_iff check_10ebe3a58610_7 e c
example : tests check_10ebe3a58610_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第十七条（节选）　限制民事行为能力人，经其监护人同意，可以参加与其年龄、智力状况相适应的志愿服务活动。
可选议事与提交程序
-/
def check_7493a0f21be0_17 : Rule := ⟨"限制民事行为能力人，经其监护人同意，", some "经其监护人同意", none, .convene, "参加", "与其年龄、智力状况相适应的志愿服务活动"⟩
theorem rule_7493a0f21be0_17 (e : Evidence) (c : Claim) :
    review check_7493a0f21be0_17 e c = .supported ↔ supported check_7493a0f21be0_17 e c :=
  supported_iff check_7493a0f21be0_17 e c
example : tests check_7493a0f21be0_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十四条（节选）　鼓励公民、法人和其他组织向市文物行政主管部门提供未列入摩崖石刻保护名录的摩崖石刻信息，其所提供信息的摩崖石刻被列入保护名录的，市文物行政主管部门可以给予奖励。
可选办理方式
-/
def check_f727615c6232_14 : Rule := ⟨"鼓励公民、法人和其他组织向市文物行政主管部门提供未列入摩崖石刻保护名录的摩崖石刻信息，其所提供信息的摩崖石刻被列入保护名录的，市文物行政主管部门", none, none, .method, "给予", "奖励"⟩
theorem rule_f727615c6232_14 (e : Evidence) (c : Claim) :
    review check_f727615c6232_14 e c = .supported ↔ supported check_f727615c6232_14 e c :=
  supported_iff check_f727615c6232_14 e c
example : tests check_f727615c6232_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十八条（节选）　拒不公布的，经业主提议，乡（镇）人民政府或者街道办事处可以组织业主代表对其收支情况进行审查并公布。
可选组织及规划
-/
def check_e2cc5eec283e_28 : Rule := ⟨"拒不公布的，经业主提议，乡（镇）人民政府或者街道办事处", none, none, .organization, "组织", "业主代表对其收支情况进行审查并公布"⟩
theorem rule_e2cc5eec283e_28 (e : Evidence) (c : Claim) :
    review check_e2cc5eec283e_28 e c = .supported ↔ supported check_e2cc5eec283e_28 e c :=
  supported_iff check_e2cc5eec283e_28 e c
example : tests check_e2cc5eec283e_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十六条（节选）　移交小组认为清理债权债务有困难时，可以委托有资质的中介机构进行清算，
可选委托、授权及邀请
-/
def check_e2cc5eec283e_36 : Rule := ⟨"移交小组认为清理债权债务有困难时，", none, none, .entrust, "委托", "有资质的中介机构进行清算"⟩
theorem rule_e2cc5eec283e_36 (e : Evidence) (c : Claim) :
    review check_e2cc5eec283e_36 e c = .supported ↔ supported check_e2cc5eec283e_36 e c :=
  supported_iff check_e2cc5eec283e_36 e c
example : tests check_e2cc5eec283e_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十二条（节选）　私营企业取得的科研成果和开发的新产品，可以申请评审鉴定，
可选申请及提议
-/
def check_25865606be1a_12 : Rule := ⟨"私营企业取得的科研成果和开发的新产品，", none, none, .request, "申请", "评审鉴定"⟩
theorem rule_25865606be1a_12 (e : Evidence) (c : Claim) :
    review check_25865606be1a_12 e c = .supported ↔ supported check_25865606be1a_12 e c :=
  supported_iff check_25865606be1a_12 e c
example : tests check_25865606be1a_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十一条（节选）　企业于年度中间开业，当年获得利润而实际生产经营期不足六个月的，可以选择从下一年度起计算免征、减征企业所得税的期限；
可选办理方式
-/
def check_de5e858c9b1f_11 : Rule := ⟨"企业于年度中间开业，当年获得利润而实际生产经营期不足六个月的，", none, none, .method, "选择", "从下一年度起计算免征、减征企业所得税的期限"⟩
theorem rule_de5e858c9b1f_11 (e : Evidence) (c : Claim) :
    review check_de5e858c9b1f_11 e c = .supported ↔ supported check_de5e858c9b1f_11 e c :=
  supported_iff check_de5e858c9b1f_11 e c
example : tests check_de5e858c9b1f_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第二十三条（节选）　华侨、港澳同胞和台湾同胞在开发区投资兴办企业或公益事业，可以按规定安排其农村的亲属在所投资的企业事业单位中就业，
可选组织及规划
-/
def check_de5e858c9b1f_23 : Rule := ⟨"华侨、港澳同胞和台湾同胞在开发区投资兴办企业或公益事业，", none, some "按规定", .organization, "安排", "其农村的亲属在所投资的企业事业单位中就业"⟩
theorem rule_de5e858c9b1f_23 (e : Evidence) (c : Claim) :
    review check_de5e858c9b1f_23 e c = .supported ↔ supported check_de5e858c9b1f_23 e c :=
  supported_iff check_de5e858c9b1f_23 e c
example : tests check_de5e858c9b1f_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十条（节选）　轨道交通因故不能正常运行的，乘客可以要求按照规定退还票款。
可选申请及提议
-/
def check_c1c8ed7b74ac_30 : Rule := ⟨"轨道交通因故不能正常运行的，乘客", none, none, .request, "要求", "按照规定退还票款"⟩
theorem rule_c1c8ed7b74ac_30 (e : Evidence) (c : Claim) :
    review check_c1c8ed7b74ac_30 e c = .supported ↔ supported check_c1c8ed7b74ac_30 e c :=
  supported_iff check_c1c8ed7b74ac_30 e c
example : tests check_c1c8ed7b74ac_30 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第二十四条（节选）　外商投资企业于年度中间开业，当年获得利润而实际生产经营不足6个月的，可以选择从下一年度起计算免征、减征企业所得税的期限；
可选办理方式
-/
def check_30687452a989_24 : Rule := ⟨"外商投资企业于年度中间开业，当年获得利润而实际生产经营不足6个月的，", none, none, .method, "选择", "从下一年度起计算免征、减征企业所得税的期限"⟩
theorem rule_30687452a989_24 (e : Evidence) (c : Claim) :
    review check_30687452a989_24 e c = .supported ↔ supported check_30687452a989_24 e c :=
  supported_iff check_30687452a989_24 e c
example : tests check_30687452a989_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
