import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十三条（节选）　对在科研创新、技术改造、品牌创制、解决就业等方面业绩显著、纳税贡献突出的企业，可以给予政策支持。
可选办理方式
-/
def check_34d62b761880_13 : Rule := ⟨"对在科研创新、技术改造、品牌创制、解决就业等方面业绩显著、纳税贡献突出的企业，", none, none, .method, "给予", "政策支持"⟩
theorem rule_34d62b761880_13 (e : Evidence) (c : Claim) :
    review check_34d62b761880_13 e c = .supported ↔ supported check_34d62b761880_13 e c :=
  supported_iff check_34d62b761880_13 e c
example : tests check_34d62b761880_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第九条（节选）　常务委员会副秘书长、市纪委监委驻市人大机关纪检监察组组长、各委室主任、副主任可以列席主任会议。
可选议事与提交程序
-/
def check_9b4706e3e2e7_9 : Rule := ⟨"常务委员会副秘书长、市纪委监委驻市人大机关纪检监察组组长、各委室主任、副主任", none, none, .convene, "列席", "主任会议"⟩
theorem rule_9b4706e3e2e7_9 (e : Evidence) (c : Claim) :
    review check_9b4706e3e2e7_9 e c = .supported ↔ supported check_9b4706e3e2e7_9 e c :=
  supported_iff check_9b4706e3e2e7_9 e c
example : tests check_9b4706e3e2e7_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十一条（节选）　主任会议讨论的重要问题和决定的事项，经常务委员会秘书长审定，报主任或者主持会议的副主任同意后，可以发布新闻。
可选办理方式
-/
def check_9b4706e3e2e7_11 : Rule := ⟨"主任会议讨论的重要问题和决定的事项，经常务委员会秘书长审定，报主任或者主持会议的副主任同意后，", none, none, .method, "发布", "新闻"⟩
theorem rule_9b4706e3e2e7_11 (e : Evidence) (c : Claim) :
    review check_9b4706e3e2e7_11 e c = .supported ↔ supported check_9b4706e3e2e7_11 e c :=
  supported_iff check_9b4706e3e2e7_11 e c
example : tests check_9b4706e3e2e7_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十五条（节选）　对列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，可以提出暂不付表决的建议，
可选申请及提议
-/
def check_9b4706e3e2e7_25 : Rule := ⟨"对列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，", none, none, .request, "提出", "暂不付表决的建议"⟩
theorem rule_9b4706e3e2e7_25 (e : Evidence) (c : Claim) :
    review check_9b4706e3e2e7_25 e c = .supported ↔ supported check_9b4706e3e2e7_25 e c :=
  supported_iff check_9b4706e3e2e7_25 e c
example : tests check_9b4706e3e2e7_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十六条（节选）　对列入常务委员会会议议程的地方性法规草案或者地方性法规修正草案，常务委员会会议审议后，如果多数组成人员认为法规草案或者法规修正草案比较成熟，可以决定交付常务委员会全体会议表决；
可选决策程序
-/
def check_9b4706e3e2e7_26 : Rule := ⟨"对列入常务委员会会议议程的地方性法规草案或者地方性法规修正草案，常务委员会会议审议后，如果多数组成人员认为法规草案或者法规修正草案比较成熟，", none, none, .decision, "决定", "交付常务委员会全体会议表决"⟩
theorem rule_9b4706e3e2e7_26 (e : Evidence) (c : Claim) :
    review check_9b4706e3e2e7_26 e c = .supported ↔ supported check_9b4706e3e2e7_26 e c :=
  supported_iff check_9b4706e3e2e7_26 e c
example : tests check_9b4706e3e2e7_26 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第九条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_f389d2a4726d_9 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_f389d2a4726d_9 (e : Evidence) (c : Claim) :
    review check_f389d2a4726d_9 e c = .supported ↔ supported check_f389d2a4726d_9 e c :=
  supported_iff check_f389d2a4726d_9 e c
example : tests check_f389d2a4726d_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_f389d2a4726d_20 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_f389d2a4726d_20 (e : Evidence) (c : Claim) :
    review check_f389d2a4726d_20 e c = .supported ↔ supported check_f389d2a4726d_20 e c :=
  supported_iff check_f389d2a4726d_20 e c
example : tests check_f389d2a4726d_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十九条（节选）　在会议期间，秘书处可以设立若干临时工作机构。
可选组织及规划
-/
def check_cad2e06e1f75_19 : Rule := ⟨"在会议期间，秘书处", none, none, .organization, "设立", "若干临时工作机构"⟩
theorem rule_cad2e06e1f75_19 (e : Evidence) (c : Claim) :
    review check_cad2e06e1f75_19 e c = .supported ↔ supported check_cad2e06e1f75_19 e c :=
  supported_iff check_cad2e06e1f75_19 e c
example : tests check_cad2e06e1f75_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十二条（节选）　业主大会可以设立监事委员会，
可选组织及规划
-/
def check_60b93c32470a_22 : Rule := ⟨"业主大会", none, none, .organization, "设立", "监事委员会"⟩
theorem rule_60b93c32470a_22 (e : Evidence) (c : Claim) :
    review check_60b93c32470a_22 e c = .supported ↔ supported check_60b93c32470a_22 e c :=
  supported_iff check_60b93c32470a_22 e c
example : tests check_60b93c32470a_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第五条（节选）　居（村）民委员会、业主委员会可以根据本区域养犬实际制定养犬公约，
可选组织及规划
-/
def check_d1a1f976935f_5 : Rule := ⟨"居（村）民委员会、业主委员会", none, some "根据本区域养犬实际", .organization, "制定", "养犬公约"⟩
theorem rule_d1a1f976935f_5 (e : Evidence) (c : Claim) :
    review check_d1a1f976935f_5 e c = .supported ↔ supported check_d1a1f976935f_5 e c :=
  supported_iff check_d1a1f976935f_5 e c
example : tests check_d1a1f976935f_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_1eeca84e8c15_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_1eeca84e8c15_21 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_21 e c = .supported ↔ supported check_1eeca84e8c15_21 e c :=
  supported_iff check_1eeca84e8c15_21 e c
example : tests check_1eeca84e8c15_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1eeca84e8c15_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1eeca84e8c15_26 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_26 e c = .supported ↔ supported check_1eeca84e8c15_26 e c :=
  supported_iff check_1eeca84e8c15_26 e c
example : tests check_1eeca84e8c15_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1eeca84e8c15_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1eeca84e8c15_27 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_27 e c = .supported ↔ supported check_1eeca84e8c15_27 e c :=
  supported_iff check_1eeca84e8c15_27 e c
example : tests check_1eeca84e8c15_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十条（节选）　法规案经常务委员会会议第一次审议后，主任会议认为有必要的，可以决定交有关的专门委员会进一步审议，
可选决策程序
-/
def check_1eeca84e8c15_40 : Rule := ⟨"法规案经常务委员会会议第一次审议后，主任会议认为有必要的，", none, none, .decision, "决定", "交有关的专门委员会进一步审议"⟩
theorem rule_1eeca84e8c15_40 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_40 e c = .supported ↔ supported check_1eeca84e8c15_40 e c :=
  supported_iff check_1eeca84e8c15_40 e c
example : tests check_1eeca84e8c15_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十一条（节选）　常务委员会审议法规案时，根据需要，主任会议可以决定召开联组会议或者全体会议，
可选决策程序
-/
def check_1eeca84e8c15_41 : Rule := ⟨"常务委员会审议法规案时，根据需要，主任会议", some "根据需要", none, .decision, "决定", "召开联组会议或者全体会议"⟩
theorem rule_1eeca84e8c15_41 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_41 e c = .supported ↔ supported check_1eeca84e8c15_41 e c :=
  supported_iff check_1eeca84e8c15_41 e c
example : tests check_1eeca84e8c15_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十八条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1eeca84e8c15_48 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1eeca84e8c15_48 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_48 e c = .supported ↔ supported check_1eeca84e8c15_48 e c :=
  supported_iff check_1eeca84e8c15_48 e c
example : tests check_1eeca84e8c15_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1eeca84e8c15_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1eeca84e8c15_49 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_49 e c = .supported ↔ supported check_1eeca84e8c15_49 e c :=
  supported_iff check_1eeca84e8c15_49 e c
example : tests check_1eeca84e8c15_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十三条（节选）　城乡规划主管部门和其他有关主管部门或者镇人民政府，可以根据总体规划组织编制环境保护、综合交通、公共服务设施、市政基础设施、综合防灾等专项规划，
可选组织及规划
-/
def check_b6e1b55a61ba_13 : Rule := ⟨"城乡规划主管部门和其他有关主管部门或者镇人民政府，", none, some "根据总体规划", .organization, "组织编制", "环境保护、综合交通、公共服务设施、市政基础设施、综合防灾等专项规划"⟩
theorem rule_b6e1b55a61ba_13 (e : Evidence) (c : Claim) :
    review check_b6e1b55a61ba_13 e c = .supported ↔ supported check_b6e1b55a61ba_13 e c :=
  supported_iff check_b6e1b55a61ba_13 e c
example : tests check_b6e1b55a61ba_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十五条（节选）　对污染环境、破坏生态、损害社会公共利益的行为，法律规定的机关和有关组织可以依法提起公益诉讼，
可选申请及提议
-/
def check_8f5c0d76b74b_15 : Rule := ⟨"对污染环境、破坏生态、损害社会公共利益的行为，法律规定的机关和有关组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_8f5c0d76b74b_15 (e : Evidence) (c : Claim) :
    review check_8f5c0d76b74b_15 e c = .supported ↔ supported check_8f5c0d76b74b_15 e c :=
  supported_iff check_8f5c0d76b74b_15 e c
example : tests check_8f5c0d76b74b_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
