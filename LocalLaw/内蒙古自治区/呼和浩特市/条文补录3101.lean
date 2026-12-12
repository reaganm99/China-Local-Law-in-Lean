import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十二条（节选）　代表可以参加代表联组、代表小组的集中视察、专题视察，
可选议事与提交程序
-/
def check_271db2382d6f_12 : Rule := ⟨"代表", none, none, .convene, "参加", "代表联组、代表小组的集中视察、专题视察"⟩
theorem rule_271db2382d6f_12 (e : Evidence) (c : Claim) :
    review check_271db2382d6f_12 e c = .supported ↔ supported check_271db2382d6f_12 e c :=
  supported_iff check_271db2382d6f_12 e c
example : tests check_271db2382d6f_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十七条（节选）　常务委员会在举行会议时，根据会议议程，可以邀请有关代表列席会议，
可选委托、授权及邀请
-/
def check_271db2382d6f_27 : Rule := ⟨"常务委员会在举行会议时，根据会议议程，", none, none, .entrust, "邀请", "有关代表列席会议"⟩
theorem rule_271db2382d6f_27 (e : Evidence) (c : Claim) :
    review check_271db2382d6f_27 e c = .supported ↔ supported check_271db2382d6f_27 e c :=
  supported_iff check_271db2382d6f_27 e c
example : tests check_271db2382d6f_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十条（节选）　编制立法规划和立法计划，市人民代表大会代表、各专门委员会、常务委员会各工作机构、市人民政府、市监察委员会、市中级人民法院、市人民检察院、各社会团体、公民和其他有关方面都可以提出立法建议项目。
可选申请及提议
-/
def check_6d9f1df4566d_10 : Rule := ⟨"编制立法规划和立法计划，市人民代表大会代表、各专门委员会、常务委员会各工作机构、市人民政府、市监察委员会、市中级人民法院、市人民检察院、各社会团体、公民和其他有关方面都", none, none, .request, "提出", "立法建议项目"⟩
theorem rule_6d9f1df4566d_10 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_10 e c = .supported ↔ supported check_6d9f1df4566d_10 e c :=
  supported_iff check_6d9f1df4566d_10 e c
example : tests check_6d9f1df4566d_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十一条（节选）　专门委员会审议地方性法规案的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_6d9f1df4566d_21 : Rule := ⟨"专门委员会审议地方性法规案的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_6d9f1df4566d_21 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_21 e c = .supported ↔ supported check_6d9f1df4566d_21 e c :=
  supported_iff check_6d9f1df4566d_21 e c
example : tests check_6d9f1df4566d_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6d9f1df4566d_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_6d9f1df4566d_22 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_22 e c = .supported ↔ supported check_6d9f1df4566d_22 e c :=
  supported_iff check_6d9f1df4566d_22 e c
example : tests check_6d9f1df4566d_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_6d9f1df4566d_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "代表团团长会议"⟩
theorem rule_6d9f1df4566d_26 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_26 e c = .supported ↔ supported check_6d9f1df4566d_26 e c :=
  supported_iff check_6d9f1df4566d_26 e c
example : tests check_6d9f1df4566d_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6d9f1df4566d_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6d9f1df4566d_28 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_28 e c = .supported ↔ supported check_6d9f1df4566d_28 e c :=
  supported_iff check_6d9f1df4566d_28 e c
example : tests check_6d9f1df4566d_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十三条（节选）　单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，
可选决策程序
-/
def check_6d9f1df4566d_43 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，", none, none, .decision, "决定", "将地方性法规草案表决稿和修改地方性法规决定草案交付表决"⟩
theorem rule_6d9f1df4566d_43 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_43 e c = .supported ↔ supported check_6d9f1df4566d_43 e c :=
  supported_iff check_6d9f1df4566d_43 e c
example : tests check_6d9f1df4566d_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十四条（节选）　经研究协调，地方性法规案中的重大问题仍不能解决的，常务委员会主任会议可以决定暂不提请常务委员会会议审议，
可选决策程序
-/
def check_6d9f1df4566d_44 : Rule := ⟨"经研究协调，地方性法规案中的重大问题仍不能解决的，常务委员会主任会议", none, none, .decision, "决定", "暂不提请常务委员会会议审议"⟩
theorem rule_6d9f1df4566d_44 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_44 e c = .supported ↔ supported check_6d9f1df4566d_44 e c :=
  supported_iff check_6d9f1df4566d_44 e c
example : tests check_6d9f1df4566d_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_6d9f1df4566d_46 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_6d9f1df4566d_46 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_46 e c = .supported ↔ supported check_6d9f1df4566d_46 e c :=
  supported_iff check_6d9f1df4566d_46 e c
example : tests check_6d9f1df4566d_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十二条（节选）　常务委员会会议由主任召集并主持，主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_1e6d29cf4ee6_22 : Rule := ⟨"常务委员会会议由主任召集并主持，主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_1e6d29cf4ee6_22 (e : Evidence) (c : Claim) :
    review check_1e6d29cf4ee6_22 e c = .supported ↔ supported check_1e6d29cf4ee6_22 e c :=
  supported_iff check_1e6d29cf4ee6_22 e c
example : tests check_1e6d29cf4ee6_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十七条（节选）　常务委员会主任会议由主任主持，主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_1e6d29cf4ee6_37 : Rule := ⟨"常务委员会主任会议由主任主持，主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_1e6d29cf4ee6_37 (e : Evidence) (c : Claim) :
    review check_1e6d29cf4ee6_37 e c = .supported ↔ supported check_1e6d29cf4ee6_37 e c :=
  supported_iff check_1e6d29cf4ee6_37 e c
example : tests check_1e6d29cf4ee6_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十一条（节选）　根据需要办公室主任、副主任，工作委员会主任、副主任，专门委员会办公室主任，可以参加会议。
可选议事与提交程序
-/
def check_1e6d29cf4ee6_41 : Rule := ⟨"根据需要办公室主任、副主任，工作委员会主任、副主任，专门委员会办公室主任，", none, none, .convene, "参加", "会议"⟩
theorem rule_1e6d29cf4ee6_41 (e : Evidence) (c : Claim) :
    review check_1e6d29cf4ee6_41 e c = .supported ↔ supported check_1e6d29cf4ee6_41 e c :=
  supported_iff check_1e6d29cf4ee6_41 e c
example : tests check_1e6d29cf4ee6_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十九条（节选）　常务委员会主任会议，可以委托专门委员会或者办事机构拟定议案草案，
可选委托、授权及邀请
-/
def check_225dcff0277c_19 : Rule := ⟨"常务委员会主任会议，", none, none, .entrust, "委托", "专门委员会或者办事机构拟定议案草案"⟩
theorem rule_225dcff0277c_19 (e : Evidence) (c : Claim) :
    review check_225dcff0277c_19 e c = .supported ↔ supported check_225dcff0277c_19 e c :=
  supported_iff check_225dcff0277c_19 e c
example : tests check_225dcff0277c_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十三条（节选）　常务委员会认为必要时，可以组织有关特定问题的调查委员会，
可选组织及规划
-/
def check_225dcff0277c_23 : Rule := ⟨"常务委员会认为必要时，", none, none, .organization, "组织", "有关特定问题的调查委员会"⟩
theorem rule_225dcff0277c_23 (e : Evidence) (c : Claim) :
    review check_225dcff0277c_23 e c = .supported ↔ supported check_225dcff0277c_23 e c :=
  supported_iff check_225dcff0277c_23 e c
example : tests check_225dcff0277c_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十二条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面代表和专家列席会议，
可选委托、授权及邀请
-/
def check_c55ad1cb84af_32 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面代表和专家列席会议"⟩
theorem rule_c55ad1cb84af_32 (e : Evidence) (c : Claim) :
    review check_c55ad1cb84af_32 e c = .supported ↔ supported check_c55ad1cb84af_32 e c :=
  supported_iff check_c55ad1cb84af_32 e c
example : tests check_c55ad1cb84af_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十八条（节选）　业主大会可以依法委托社会审计机构对业主共有部分经营所得收益的使用情况以及业主委员会工作经费、工作补贴进行财务审计。
可选委托、授权及邀请
-/
def check_09efb66b2d87_28 : Rule := ⟨"业主大会", none, some "依法", .entrust, "委托", "社会审计机构对业主共有部分经营所得收益的使用情况以及业主委员会工作经费、工作补贴进行财务审计"⟩
theorem rule_09efb66b2d87_28 (e : Evidence) (c : Claim) :
    review check_09efb66b2d87_28 e c = .supported ↔ supported check_09efb66b2d87_28 e c :=
  supported_iff check_09efb66b2d87_28 e c
example : tests check_09efb66b2d87_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十六条（节选）　市、旗县人民政府城乡规划主管部门和镇人民政府可以组织编制城镇重要地段和地块的修建性详细规划，
可选组织及规划
-/
def check_24cb41f81f3e_16 : Rule := ⟨"市、旗县人民政府城乡规划主管部门和镇人民政府", none, none, .organization, "组织编制", "城镇重要地段和地块的修建性详细规划"⟩
theorem rule_24cb41f81f3e_16 (e : Evidence) (c : Claim) :
    review check_24cb41f81f3e_16 e c = .supported ↔ supported check_24cb41f81f3e_16 e c :=
  supported_iff check_24cb41f81f3e_16 e c
example : tests check_24cb41f81f3e_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第四十一条（节选）　用水户对水表准确性提出异议的，可以委托具有法定资质的计量检测机构检测，
可选委托、授权及邀请
-/
def check_b3d531296679_41 : Rule := ⟨"用水户对水表准确性提出异议的，", none, none, .entrust, "委托", "具有法定资质的计量检测机构检测"⟩
theorem rule_b3d531296679_41 (e : Evidence) (c : Claim) :
    review check_b3d531296679_41 e c = .supported ↔ supported check_b3d531296679_41 e c :=
  supported_iff check_b3d531296679_41 e c
example : tests check_b3d531296679_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第十一条（节选）　取得道路运输经营许可证的经营者对车辆可以实行承包经营，
可选办理方式
-/
def check_36f1bc958b6e_11 : Rule := ⟨"取得道路运输经营许可证的经营者对车辆", none, none, .method, "实行", "承包经营"⟩
theorem rule_36f1bc958b6e_11 (e : Evidence) (c : Claim) :
    review check_36f1bc958b6e_11 e c = .supported ↔ supported check_36f1bc958b6e_11 e c :=
  supported_iff check_36f1bc958b6e_11 e c
example : tests check_36f1bc958b6e_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十一条（节选）　新建、改建、扩建农业灌溉工程要同步建设计量设施，农业灌溉用水暂不具备计量条件的，可以采用以电折水等间接方式进行计量。
可选办理方式
-/
def check_f1a076bad943_31 : Rule := ⟨"新建、改建、扩建农业灌溉工程要同步建设计量设施，农业灌溉用水暂不具备计量条件的，", none, none, .method, "采用", "以电折水等间接方式进行计量"⟩
theorem rule_f1a076bad943_31 (e : Evidence) (c : Claim) :
    review check_f1a076bad943_31 e c = .supported ↔ supported check_f1a076bad943_31 e c :=
  supported_iff check_f1a076bad943_31 e c
example : tests check_f1a076bad943_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十四条（节选）　街道办事处可以组织辖区居民、企业事业单位和其他社会组织对水、电、气、热、通讯、物业等服务企业的服务情况进行评价，
可选组织及规划
-/
def check_f0d140b1bfe4_44 : Rule := ⟨"街道办事处", none, none, .organization, "组织", "辖区居民、企业事业单位和其他社会组织对水、电、气、热、通讯、物业等服务企业的服务情况进行评价"⟩
theorem rule_f0d140b1bfe4_44 (e : Evidence) (c : Claim) :
    review check_f0d140b1bfe4_44 e c = .supported ↔ supported check_f0d140b1bfe4_44 e c :=
  supported_iff check_f0d140b1bfe4_44 e c
example : tests check_f0d140b1bfe4_44 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第三十一条（节选）　执业助理医师在执业医师的指导下可以开展院前医疗急救服务工作。
可选组织及规划
-/
def check_46212efc5109_31 : Rule := ⟨"执业助理医师在执业医师的指导下", none, none, .organization, "开展", "院前医疗急救服务工作"⟩
theorem rule_46212efc5109_31 (e : Evidence) (c : Claim) :
    review check_46212efc5109_31 e c = .supported ↔ supported check_46212efc5109_31 e c :=
  supported_iff check_46212efc5109_31 e c
example : tests check_46212efc5109_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
