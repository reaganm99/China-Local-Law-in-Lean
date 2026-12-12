import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十条（节选）　发生专利纠纷时，专利权人或者利害关系人可以通过自行协商、申请调解、申请行政裁决、提起诉讼等方式维护合法权益。
可选办理方式
-/
def check_aeb4c8f906f4_20 : Rule := ⟨"发生专利纠纷时，专利权人或者利害关系人", none, none, .method, "通过", "自行协商、申请调解、申请行政裁决、提起诉讼等方式维护合法权益"⟩
theorem rule_aeb4c8f906f4_20 (e : Evidence) (c : Claim) :
    review check_aeb4c8f906f4_20 e c = .supported ↔ supported check_aeb4c8f906f4_20 e c :=
  supported_iff check_aeb4c8f906f4_20 e c
example : tests check_aeb4c8f906f4_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十一条（节选）　对涉外、涉港澳台或者在省内有重大影响以及侵权行为地跨两个以上市（州）的专利纠纷，市（州）人民政府专利管理部门可以报请省人民政府专利管理部门处理。
可选申请及提议
-/
def check_aeb4c8f906f4_21 : Rule := ⟨"对涉外、涉港澳台或者在省内有重大影响以及侵权行为地跨两个以上市（州）的专利纠纷，市（州）人民政府专利管理部门", none, none, .request, "报请", "省人民政府专利管理部门处理"⟩
theorem rule_aeb4c8f906f4_21 (e : Evidence) (c : Claim) :
    review check_aeb4c8f906f4_21 e c = .supported ↔ supported check_aeb4c8f906f4_21 e c :=
  supported_iff check_aeb4c8f906f4_21 e c
example : tests check_aeb4c8f906f4_21 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十四条（节选）　其他有关单位的负责人，经主席团决定，可以列席会议。
可选议事与提交程序
-/
def check_9b97a36c3f65_14 : Rule := ⟨"其他有关单位的负责人，经主席团决定，", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_9b97a36c3f65_14 (e : Evidence) (c : Claim) :
    review check_9b97a36c3f65_14 e c = .supported ↔ supported check_9b97a36c3f65_14 e c :=
  supported_iff check_9b97a36c3f65_14 e c
example : tests check_9b97a36c3f65_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十五条（节选）　乡、民族乡、镇人民代表大会举行会议的时候，主席团和人民政府可以提出属于本级人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_9b97a36c3f65_15 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议的时候，主席团和人民政府", none, none, .request, "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_9b97a36c3f65_15 (e : Evidence) (c : Claim) :
    review check_9b97a36c3f65_15 e c = .supported ↔ supported check_9b97a36c3f65_15 e c :=
  supported_iff check_9b97a36c3f65_15 e c
example : tests check_9b97a36c3f65_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十条（节选）　乡、民族乡、镇人民代表大会主席、副主席在本级人民代表大会闭会期间可以召集主席团会议，
可选议事与提交程序
-/
def check_9b97a36c3f65_30 : Rule := ⟨"乡、民族乡、镇人民代表大会主席、副主席在本级人民代表大会闭会期间", none, none, .convene, "召集", "主席团会议"⟩
theorem rule_9b97a36c3f65_30 (e : Evidence) (c : Claim) :
    review check_9b97a36c3f65_30 e c = .supported ↔ supported check_9b97a36c3f65_30 e c :=
  supported_iff check_9b97a36c3f65_30 e c
example : tests check_9b97a36c3f65_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第五条（节选）　省人民代表大会举行会议以前，视工作需要，省人大常委会可以安排代表视察或调查，
可选组织及规划
-/
def check_aab7dead4818_5 : Rule := ⟨"省人民代表大会举行会议以前，视工作需要，省人大常委会", none, none, .organization, "安排", "代表视察或调查"⟩
theorem rule_aab7dead4818_5 (e : Evidence) (c : Claim) :
    review check_aab7dead4818_5 e c = .supported ↔ supported check_aab7dead4818_5 e c :=
  supported_iff check_aab7dead4818_5 e c
example : tests check_aab7dead4818_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第八条（节选）　省人大各专门委员会在进行视察或调查研究、审议地方性法规、办理议案或研究其他重要事项时，可以邀请有关代表参加座谈，
可选委托、授权及邀请
-/
def check_aab7dead4818_8 : Rule := ⟨"省人大各专门委员会在进行视察或调查研究、审议地方性法规、办理议案或研究其他重要事项时，", none, none, .entrust, "邀请", "有关代表参加座谈"⟩
theorem rule_aab7dead4818_8 (e : Evidence) (c : Claim) :
    review check_aab7dead4818_8 e c = .supported ↔ supported check_aab7dead4818_8 e c :=
  supported_iff check_aab7dead4818_8 e c
example : tests check_aab7dead4818_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_e847b4816944_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_e847b4816944_18 (e : Evidence) (c : Claim) :
    review check_e847b4816944_18 e c = .supported ↔ supported check_e847b4816944_18 e c :=
  supported_iff check_e847b4816944_18 e c
example : tests check_e847b4816944_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进行审议，
可选委托、授权及邀请
-/
def check_e847b4816944_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进行审议"⟩
theorem rule_e847b4816944_24 (e : Evidence) (c : Claim) :
    review check_e847b4816944_24 e c = .supported ↔ supported check_e847b4816944_24 e c :=
  supported_iff check_e847b4816944_24 e c
example : tests check_e847b4816944_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e847b4816944_43 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e847b4816944_43 (e : Evidence) (c : Claim) :
    review check_e847b4816944_43 e c = .supported ↔ supported check_e847b4816944_43 e c :=
  supported_iff check_e847b4816944_43 e c
example : tests check_e847b4816944_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_e847b4816944_44 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_e847b4816944_44 (e : Evidence) (c : Claim) :
    review check_e847b4816944_44 e c = .supported ↔ supported check_e847b4816944_44 e c :=
  supported_iff check_e847b4816944_44 e c
example : tests check_e847b4816944_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十八条（节选）　省人大常委会通过任命的其他国家机关工作人员的任命书，可以委托省监察委员会主任、省高级人民法院院长、省人民检察院检察长颁发。
可选委托、授权及邀请
-/
def check_68dd06430c95_38 : Rule := ⟨"省人大常委会通过任命的其他国家机关工作人员的任命书，", none, none, .entrust, "委托", "省监察委员会主任、省高级人民法院院长、省人民检察院检察长颁发"⟩
theorem rule_68dd06430c95_38 (e : Evidence) (c : Claim) :
    review check_68dd06430c95_38 e c = .supported ↔ supported check_68dd06430c95_38 e c :=
  supported_iff check_68dd06430c95_38 e c
example : tests check_68dd06430c95_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十四条（节选）　常务委员会根据省人民代表大会的授权，听取在省人民代表大会期间组织的特定问题调查委员会的调查报告，可以作出相应的决议，
可选决策程序
-/
def check_07c7abefa00e_14 : Rule := ⟨"常务委员会根据省人民代表大会的授权，听取在省人民代表大会期间组织的特定问题调查委员会的调查报告，", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_07c7abefa00e_14 (e : Evidence) (c : Claim) :
    review check_07c7abefa00e_14 e c = .supported ↔ supported check_07c7abefa00e_14 e c :=
  supported_iff check_07c7abefa00e_14 e c
example : tests check_07c7abefa00e_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第九条（节选）　对存在较大争议的事项，可以举行座谈会、听证会、专家论证会或者通过媒体向社会公开征求意见。
可选议事与提交程序
-/
def check_cd7700c51e5c_9 : Rule := ⟨"对存在较大争议的事项，", none, none, .convene, "举行", "座谈会、听证会、专家论证会或者通过媒体向社会公开征求意见"⟩
theorem rule_cd7700c51e5c_9 (e : Evidence) (c : Claim) :
    review check_cd7700c51e5c_9 e c = .supported ↔ supported check_cd7700c51e5c_9 e c :=
  supported_iff check_cd7700c51e5c_9 e c
example : tests check_cd7700c51e5c_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十四条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_e2000a668a9f_14 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_e2000a668a9f_14 (e : Evidence) (c : Claim) :
    review check_e2000a668a9f_14 e c = .supported ↔ supported check_e2000a668a9f_14 e c :=
  supported_iff check_e2000a668a9f_14 e c
example : tests check_e2000a668a9f_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_e2000a668a9f_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_e2000a668a9f_24 (e : Evidence) (c : Claim) :
    review check_e2000a668a9f_24 e c = .supported ↔ supported check_e2000a668a9f_24 e c :=
  supported_iff check_e2000a668a9f_24 e c
example : tests check_e2000a668a9f_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十五条（节选）　因特殊情况，省人民政府可以委托有关部门或者单位主要负责人报告；
可选委托、授权及邀请
-/
def check_e2000a668a9f_35 : Rule := ⟨"因特殊情况，省人民政府", none, none, .entrust, "委托", "有关部门或者单位主要负责人报告"⟩
theorem rule_e2000a668a9f_35 (e : Evidence) (c : Claim) :
    review check_e2000a668a9f_35 e c = .supported ↔ supported check_e2000a668a9f_35 e c :=
  supported_iff check_e2000a668a9f_35 e c
example : tests check_e2000a668a9f_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十六条（节选）　在常务委员会会议召开之前，主任会议可以决定将报告交有关的专门委员会审议，
可选决策程序
-/
def check_e2000a668a9f_36 : Rule := ⟨"在常务委员会会议召开之前，主任会议", none, none, .decision, "决定", "将报告交有关的专门委员会审议"⟩
theorem rule_e2000a668a9f_36 (e : Evidence) (c : Claim) :
    review check_e2000a668a9f_36 e c = .supported ↔ supported check_e2000a668a9f_36 e c :=
  supported_iff check_e2000a668a9f_36 e c
example : tests check_e2000a668a9f_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十一条（节选）　大会秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_b84ce2eb02a2_21 : Rule := ⟨"大会秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_b84ce2eb02a2_21 (e : Evidence) (c : Claim) :
    review check_b84ce2eb02a2_21 e c = .supported ↔ supported check_b84ce2eb02a2_21 e c :=
  supported_iff check_b84ce2eb02a2_21 e c
example : tests check_b84ce2eb02a2_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十八条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_b84ce2eb02a2_28 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_b84ce2eb02a2_28 (e : Evidence) (c : Claim) :
    review check_b84ce2eb02a2_28 e c = .supported ↔ supported check_b84ce2eb02a2_28 e c :=
  supported_iff check_b84ce2eb02a2_28 e c
example : tests check_b84ce2eb02a2_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十七条（节选）　必要时，省人大常委会可以安排听取审议省人民政府关于研究处理和整改问责情况的报告。
可选组织及规划
-/
def check_cf03917619ca_17 : Rule := ⟨"必要时，省人大常委会", some "必要时", none, .organization, "安排", "听取审议省人民政府关于研究处理和整改问责情况的报告"⟩
theorem rule_cf03917619ca_17 (e : Evidence) (c : Claim) :
    review check_cf03917619ca_17 e c = .supported ↔ supported check_cf03917619ca_17 e c :=
  supported_iff check_cf03917619ca_17 e c
example : tests check_cf03917619ca_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十一条（节选）　自然村、小区（楼院）、车间等可以根据需要设立调解小组，
可选组织及规划
-/
def check_b40bb51e2733_11 : Rule := ⟨"自然村、小区（楼院）、车间等", none, some "根据需要", .organization, "设立", "调解小组"⟩
theorem rule_b40bb51e2733_11 (e : Evidence) (c : Claim) :
    review check_b40bb51e2733_11 e c = .supported ↔ supported check_b40bb51e2733_11 e c :=
  supported_iff check_b40bb51e2733_11 e c
example : tests check_b40bb51e2733_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十四条（节选）　人民调解委员会调解纠纷，根据需要并经双方当事人同意，可以邀请有关单位负责人或者个人参加，
可选委托、授权及邀请
-/
def check_b40bb51e2733_24 : Rule := ⟨"人民调解委员会调解纠纷，根据需要并经双方当事人同意，", none, none, .entrust, "邀请", "有关单位负责人或者个人参加"⟩
theorem rule_b40bb51e2733_24 (e : Evidence) (c : Claim) :
    review check_b40bb51e2733_24 e c = .supported ↔ supported check_b40bb51e2733_24 e c :=
  supported_iff check_b40bb51e2733_24 e c
example : tests check_b40bb51e2733_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十六条（节选）　人民调解委员会调解纠纷，经双方当事人同意，可以公开进行。
可选办理方式
-/
def check_b40bb51e2733_26 : Rule := ⟨"人民调解委员会调解纠纷，经双方当事人同意，", some "经双方当事人同意", none, .method, "公开", "进行"⟩
theorem rule_b40bb51e2733_26 (e : Evidence) (c : Claim) :
    review check_b40bb51e2733_26 e c = .supported ↔ supported check_b40bb51e2733_26 e c :=
  supported_iff check_b40bb51e2733_26 e c
example : tests check_b40bb51e2733_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十三条（节选）　小型企业较多的地区和行业，可以建立区域性、行业性职工代表大会制度。
可选组织及规划
-/
def check_33061315807e_13 : Rule := ⟨"小型企业较多的地区和行业，", none, none, .organization, "建立", "区域性、行业性职工代表大会制度"⟩
theorem rule_33061315807e_13 (e : Evidence) (c : Claim) :
    review check_33061315807e_13 e c = .supported ↔ supported check_33061315807e_13 e c :=
  supported_iff check_33061315807e_13 e c
example : tests check_33061315807e_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十七条（节选）　职工代表大会可以根据需要设立若干专门委员会（专门小组）。
可选组织及规划
-/
def check_33061315807e_17 : Rule := ⟨"职工代表大会", none, some "根据需要", .organization, "设立", "若干专门委员会（专门小组）"⟩
theorem rule_33061315807e_17 (e : Evidence) (c : Claim) :
    review check_33061315807e_17 e c = .supported ↔ supported check_33061315807e_17 e c :=
  supported_iff check_33061315807e_17 e c
example : tests check_33061315807e_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十二条（节选）　失信市场主体依法纠正失信行为、消除不利影响的，可以提出信用修复申请，
可选申请及提议
-/
def check_b0874dab98fa_42 : Rule := ⟨"失信市场主体依法纠正失信行为、消除不利影响的，", none, none, .request, "提出", "信用修复申请"⟩
theorem rule_b0874dab98fa_42 (e : Evidence) (c : Claim) :
    review check_b0874dab98fa_42 e c = .supported ↔ supported check_b0874dab98fa_42 e c :=
  supported_iff check_b0874dab98fa_42 e c
example : tests check_b0874dab98fa_42 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第四十一条（节选）　高等院校、研究开发机构在科技成果完成人提出签订科技成果转化协议之日起超过三个月无正当理由不与其签订科技成果转化协议的，经科学技术主管部门备案后，科技成果完成人可以自行组织实施转化。
可选组织及规划
-/
def check_ea0b539ec18d_41 : Rule := ⟨"高等院校、研究开发机构在科技成果完成人提出签订科技成果转化协议之日起超过三个月无正当理由不与其签订科技成果转化协议的，经科学技术主管部门备案后，科技成果完成人", none, some "自行", .organization, "组织实施", "转化"⟩
theorem rule_ea0b539ec18d_41 (e : Evidence) (c : Claim) :
    review check_ea0b539ec18d_41 e c = .supported ↔ supported check_ea0b539ec18d_41 e c :=
  supported_iff check_ea0b539ec18d_41 e c
example : tests check_ea0b539ec18d_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第十七条（节选）　在证据可能被伪造、变造、损毁、灭失或者事后难以取得的情况下，经人力资源社会保障部门负责人批准，可以先行登记保存。
可选办理方式
-/
def check_8f6298c8bfef_17 : Rule := ⟨"在证据可能被伪造、变造、损毁、灭失或者事后难以取得的情况下，经人力资源社会保障部门负责人批准，", some "经人力资源社会保障部门负责人批准", some "先行", .method, "登记", "保存"⟩
theorem rule_8f6298c8bfef_17 (e : Evidence) (c : Claim) :
    review check_8f6298c8bfef_17 e c = .supported ↔ supported check_8f6298c8bfef_17 e c :=
  supported_iff check_8f6298c8bfef_17 e c
example : tests check_8f6298c8bfef_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十五条（节选）　代表对承办单位的办理结果不满意的，可以提出意见，
可选申请及提议
-/
def check_19b73bc83fbb_25 : Rule := ⟨"代表对承办单位的办理结果不满意的，", none, none, .request, "提出", "意见"⟩
theorem rule_19b73bc83fbb_25 (e : Evidence) (c : Claim) :
    review check_19b73bc83fbb_25 e c = .supported ↔ supported check_19b73bc83fbb_25 e c :=
  supported_iff check_19b73bc83fbb_25 e c
example : tests check_19b73bc83fbb_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十五条（节选）　经审查并沟通，不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_b29b9a103b77_35 : Rule := ⟨"经审查并沟通，不能取得一致意见的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_b29b9a103b77_35 (e : Evidence) (c : Claim) :
    review check_b29b9a103b77_35 e c = .supported ↔ supported check_b29b9a103b77_35 e c :=
  supported_iff check_b29b9a103b77_35 e c
example : tests check_b29b9a103b77_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十二条（节选）　被征收人可以选择货币补偿，
可选办理方式
-/
def check_4379b9a28128_32 : Rule := ⟨"被征收人", none, none, .method, "选择", "货币补偿"⟩
theorem rule_4379b9a28128_32 (e : Evidence) (c : Claim) :
    review check_4379b9a28128_32 e c = .supported ↔ supported check_4379b9a28128_32 e c :=
  supported_iff check_4379b9a28128_32 e c
example : tests check_4379b9a28128_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十八条（节选）　人均土地少、不能保障一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，可以采取措施，
可选办理方式
-/
def check_97e01ac587f5_48 : Rule := ⟨"人均土地少、不能保障一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，", none, none, .method, "采取", "措施"⟩
theorem rule_97e01ac587f5_48 (e : Evidence) (c : Claim) :
    review check_97e01ac587f5_48 e c = .supported ↔ supported check_97e01ac587f5_48 e c :=
  supported_iff check_97e01ac587f5_48 e c
example : tests check_97e01ac587f5_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十二条（节选）　旅居国外的中华人民共和国公民，在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
可选议事与提交程序
-/
def check_3f133be2ef77_32 : Rule := ⟨"旅居国外的中华人民共和国公民，在县级以下人民代表大会代表选举期间在国内的，", none, none, .convene, "参加", "原籍地或者出国前居住地的选举"⟩
theorem rule_3f133be2ef77_32 (e : Evidence) (c : Claim) :
    review check_3f133be2ef77_32 e c = .supported ↔ supported check_3f133be2ef77_32 e c :=
  supported_iff check_3f133be2ef77_32 e c
example : tests check_3f133be2ef77_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表进行视察或者专题调查研究。
可选组织及规划
-/
def check_29cdf146ee94_10 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表进行视察或者专题调查研究"⟩
theorem rule_29cdf146ee94_10 (e : Evidence) (c : Claim) :
    review check_29cdf146ee94_10 e c = .supported ↔ supported check_29cdf146ee94_10 e c :=
  supported_iff check_29cdf146ee94_10 e c
example : tests check_29cdf146ee94_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十五条（节选）　居民委员会成员离开工作岗位后无固定收入的可以享受生活补贴。
可选办理方式
-/
def check_2e3d8934cd13_25 : Rule := ⟨"居民委员会成员离开工作岗位后无固定收入的", none, none, .method, "享受", "生活补贴"⟩
theorem rule_2e3d8934cd13_25 (e : Evidence) (c : Claim) :
    review check_2e3d8934cd13_25 e c = .supported ↔ supported check_2e3d8934cd13_25 e c :=
  supported_iff check_2e3d8934cd13_25 e c
example : tests check_2e3d8934cd13_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第九条（节选）　企业职工较多的乡镇、街道，可以建立基层工会的联合会。
可选组织及规划
-/
def check_caa763980188_9 : Rule := ⟨"企业职工较多的乡镇、街道，", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_caa763980188_9 (e : Evidence) (c : Claim) :
    review check_caa763980188_9 e c = .supported ↔ supported check_caa763980188_9 e c :=
  supported_iff check_caa763980188_9 e c
example : tests check_caa763980188_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十六条（节选）　同一区域、同一行业或者性质相近的行业内的企业，可以建立区域性或者行业性的职工代表大会制度。
可选组织及规划
-/
def check_caa763980188_36 : Rule := ⟨"同一区域、同一行业或者性质相近的行业内的企业，", none, none, .organization, "建立", "区域性或者行业性的职工代表大会制度"⟩
theorem rule_caa763980188_36 (e : Evidence) (c : Claim) :
    review check_caa763980188_36 e c = .supported ↔ supported check_caa763980188_36 e c :=
  supported_iff check_caa763980188_36 e c
example : tests check_caa763980188_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十二条（节选）　县级以上人民政府可以根据本地实际设立综合性或者专题性博物馆等文物收藏单位，
可选组织及规划
-/
def check_b050fcd417b2_32 : Rule := ⟨"县级以上人民政府", none, some "根据本地实际", .organization, "设立", "综合性或者专题性博物馆等文物收藏单位"⟩
theorem rule_b050fcd417b2_32 (e : Evidence) (c : Claim) :
    review check_b050fcd417b2_32 e c = .supported ↔ supported check_b050fcd417b2_32 e c :=
  supported_iff check_b050fcd417b2_32 e c
example : tests check_b050fcd417b2_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十六条（节选）　村民委员会下属委员会成员、村民小组组长可以列席村民委员会会议。
可选议事与提交程序
-/
def check_655de84c6799_26 : Rule := ⟨"村民委员会下属委员会成员、村民小组组长", none, none, .convene, "列席", "村民委员会会议"⟩
theorem rule_655de84c6799_26 (e : Evidence) (c : Claim) :
    review check_655de84c6799_26 e c = .supported ↔ supported check_655de84c6799_26 e c :=
  supported_iff check_655de84c6799_26 e c
example : tests check_655de84c6799_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十六条（节选）　婚前医学检查可以收取必要的费用。
可选办理方式
-/
def check_6fb228e6e27c_16 : Rule := ⟨"婚前医学检查", none, none, .method, "收取", "必要的费用"⟩
theorem rule_6fb228e6e27c_16 (e : Evidence) (c : Claim) :
    review check_6fb228e6e27c_16 e c = .supported ↔ supported check_6fb228e6e27c_16 e c :=
  supported_iff check_6fb228e6e27c_16 e c
example : tests check_6fb228e6e27c_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十条（节选）　旅行社与旅游者订立旅游服务合同，可以使用文化和旅游主管部门和市场监管部门共同推荐的合同示范文本。
可选办理方式
-/
def check_6b7d01b36648_30 : Rule := ⟨"旅行社与旅游者订立旅游服务合同，", none, none, .method, "使用", "文化和旅游主管部门和市场监管部门共同推荐的合同示范文本"⟩
theorem rule_6b7d01b36648_30 (e : Evidence) (c : Claim) :
    review check_6b7d01b36648_30 e c = .supported ↔ supported check_6b7d01b36648_30 e c :=
  supported_iff check_6b7d01b36648_30 e c
example : tests check_6b7d01b36648_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十条（节选）　涉及国家安全或者重大利益以及其他到期不宜开放的档案，经同级档案主管部门同意，可以延期开放。
可选决策程序
-/
def check_fe9300b3a859_20 : Rule := ⟨"涉及国家安全或者重大利益以及其他到期不宜开放的档案，经同级档案主管部门同意，", some "经同级档案主管部门同意", none, .decision, "延期", "开放"⟩
theorem rule_fe9300b3a859_20 (e : Evidence) (c : Claim) :
    review check_fe9300b3a859_20 e c = .supported ↔ supported check_fe9300b3a859_20 e c :=
  supported_iff check_fe9300b3a859_20 e c
example : tests check_fe9300b3a859_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十一条（节选）　国家安全机关对涉及国家安全事项的建设项目许可申请进行审查时，对涉及的专业领域问题，可以组织相关部门和专家进行检测、鉴定、专家评审和部门会商。
可选组织及规划
-/
def check_74002ef5e9ea_11 : Rule := ⟨"国家安全机关对涉及国家安全事项的建设项目许可申请进行审查时，对涉及的专业领域问题，", none, none, .organization, "组织", "相关部门和专家进行检测、鉴定、专家评审和部门会商"⟩
theorem rule_74002ef5e9ea_11 (e : Evidence) (c : Claim) :
    review check_74002ef5e9ea_11 e c = .supported ↔ supported check_74002ef5e9ea_11 e c :=
  supported_iff check_74002ef5e9ea_11 e c
example : tests check_74002ef5e9ea_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十九条（节选）　探矿权人在勘查许可证有效期内进行勘查时，发现符合国家边探边采规定要求的复杂类型矿床的，可以申请边探边采。
可选申请及提议
-/
def check_06a1ef19c08b_19 : Rule := ⟨"探矿权人在勘查许可证有效期内进行勘查时，发现符合国家边探边采规定要求的复杂类型矿床的，", none, none, .request, "申请", "边探边采"⟩
theorem rule_06a1ef19c08b_19 (e : Evidence) (c : Claim) :
    review check_06a1ef19c08b_19 e c = .supported ↔ supported check_06a1ef19c08b_19 e c :=
  supported_iff check_06a1ef19c08b_19 e c
example : tests check_06a1ef19c08b_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第八条（节选）　行政执法监督机构根据工作需要建立健全特邀监督员制度，可以邀请人大代表、政协委员、专家学者、律师、行业代表、新闻工作者、群众代表等参与行政执法监督活动。
可选委托、授权及邀请
-/
def check_5b672b06cc6b_8 : Rule := ⟨"行政执法监督机构根据工作需要建立健全特邀监督员制度，", none, none, .entrust, "邀请", "人大代表、政协委员、专家学者、律师、行业代表、新闻工作者、群众代表等参与行政执法监督活动"⟩
theorem rule_5b672b06cc6b_8 (e : Evidence) (c : Claim) :
    review check_5b672b06cc6b_8 e c = .supported ↔ supported check_5b672b06cc6b_8 e c :=
  supported_iff check_5b672b06cc6b_8 e c
example : tests check_5b672b06cc6b_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十四条（节选）　市、县人民政府根据饮用水水源开采年限、水质状况或者因供水规划、保护方案重新调整，可以提出调整饮用水水源保护区范围的方案，
可选申请及提议
-/
def check_138ffd036f79_14 : Rule := ⟨"市、县人民政府根据饮用水水源开采年限、水质状况或者因供水规划、保护方案重新调整，", none, none, .request, "提出", "调整饮用水水源保护区范围的方案"⟩
theorem rule_138ffd036f79_14 (e : Evidence) (c : Claim) :
    review check_138ffd036f79_14 e c = .supported ↔ supported check_138ffd036f79_14 e c :=
  supported_iff check_138ffd036f79_14 e c
example : tests check_138ffd036f79_14 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
