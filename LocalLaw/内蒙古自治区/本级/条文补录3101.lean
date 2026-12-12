import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十条（节选）　对不适宜专利保护的工艺、方法等，可以采取技术秘密的方式实施保护。
可选办理方式
-/
def check_ee63266b09b3_50 : Rule := ⟨"对不适宜专利保护的工艺、方法等，", none, none, .method, "采取", "技术秘密的方式实施保护"⟩
theorem rule_ee63266b09b3_50 (e : Evidence) (c : Claim) :
    review check_ee63266b09b3_50 e c = .supported ↔ supported check_ee63266b09b3_50 e c :=
  supported_iff check_ee63266b09b3_50 e c
example : tests check_ee63266b09b3_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第八条（节选）　解放军代表可以参加由自治区人民代表大会常务委员会会同驻军共同组织的地方集中视察，
可选议事与提交程序
-/
def check_353ec9772371_8 : Rule := ⟨"解放军代表", none, none, .convene, "参加", "由自治区人民代表大会常务委员会会同驻军共同组织的地方集中视察"⟩
theorem rule_353ec9772371_8 (e : Evidence) (c : Claim) :
    review check_353ec9772371_8 e c = .supported ↔ supported check_353ec9772371_8 e c :=
  supported_iff check_353ec9772371_8 e c
example : tests check_353ec9772371_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十六条（节选）　自治区人民代表大会常务委员会根据工作需要可以提出调整议案审查委员会组成人员的意见，
可选申请及提议
-/
def check_6e1a6b7767d7_16 : Rule := ⟨"自治区人民代表大会常务委员会根据工作需要", none, none, .request, "提出", "调整议案审查委员会组成人员的意见"⟩
theorem rule_6e1a6b7767d7_16 (e : Evidence) (c : Claim) :
    review check_6e1a6b7767d7_16 e c = .supported ↔ supported check_6e1a6b7767d7_16 e c :=
  supported_iff check_6e1a6b7767d7_16 e c
example : tests check_6e1a6b7767d7_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十六条（节选）　对于暂时不列入会议议程的代表议案，可以建议列入自治区人民代表大会常务委员会的立法规划或者相关工作计划；
可选申请及提议
-/
def check_6e1a6b7767d7_26 : Rule := ⟨"对于暂时不列入会议议程的代表议案，", none, none, .request, "建议", "列入自治区人民代表大会常务委员会的立法规划或者相关工作计划"⟩
theorem rule_6e1a6b7767d7_26 (e : Evidence) (c : Claim) :
    review check_6e1a6b7767d7_26 e c = .supported ↔ supported check_6e1a6b7767d7_26 e c :=
  supported_iff check_6e1a6b7767d7_26 e c
example : tests check_6e1a6b7767d7_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十四条（节选）　必要时，可以成立起草领导小组。
可选组织及规划
-/
def check_da16ed88b4cb_14 : Rule := ⟨"必要时，", some "必要时", none, .organization, "成立", "起草领导小组"⟩
theorem rule_da16ed88b4cb_14 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_14 e c = .supported ↔ supported check_da16ed88b4cb_14 e c :=
  supported_iff check_da16ed88b4cb_14 e c
example : tests check_da16ed88b4cb_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治区人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_da16ed88b4cb_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治区人民代表大会代表参加"⟩
theorem rule_da16ed88b4cb_19 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_19 e c = .supported ↔ supported check_da16ed88b4cb_19 e c :=
  supported_iff check_da16ed88b4cb_19 e c
example : tests check_da16ed88b4cb_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十三条（节选）　主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_da16ed88b4cb_23 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_da16ed88b4cb_23 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_23 e c = .supported ↔ supported check_da16ed88b4cb_23 e c :=
  supported_iff check_da16ed88b4cb_23 e c
example : tests check_da16ed88b4cb_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_da16ed88b4cb_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_da16ed88b4cb_25 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_25 e c = .supported ↔ supported check_da16ed88b4cb_25 e c :=
  supported_iff check_da16ed88b4cb_25 e c
example : tests check_da16ed88b4cb_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_da16ed88b4cb_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_da16ed88b4cb_47 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_47 e c = .supported ↔ supported check_da16ed88b4cb_47 e c :=
  supported_iff check_da16ed88b4cb_47 e c
example : tests check_da16ed88b4cb_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_da16ed88b4cb_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_da16ed88b4cb_48 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_48 e c = .supported ↔ supported check_da16ed88b4cb_48 e c :=
  supported_iff check_da16ed88b4cb_48 e c
example : tests check_da16ed88b4cb_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十三条（节选）　必要的时候，可以作出相应的决议。
可选决策程序
-/
def check_3f6593e7d9cb_13 : Rule := ⟨"必要的时候，", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_3f6593e7d9cb_13 (e : Evidence) (c : Claim) :
    review check_3f6593e7d9cb_13 e c = .supported ↔ supported check_3f6593e7d9cb_13 e c :=
  supported_iff check_3f6593e7d9cb_13 e c
example : tests check_3f6593e7d9cb_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十六条（节选）　主任会议由主任主持，主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_3f6593e7d9cb_36 : Rule := ⟨"主任会议由主任主持，主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_3f6593e7d9cb_36 (e : Evidence) (c : Claim) :
    review check_3f6593e7d9cb_36 e c = .supported ↔ supported check_3f6593e7d9cb_36 e c :=
  supported_iff check_3f6593e7d9cb_36 e c
example : tests check_3f6593e7d9cb_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十九条（节选）　常务委员会主任或者主任委托副主任可以召集主任办公会议，
可选议事与提交程序
-/
def check_3f6593e7d9cb_39 : Rule := ⟨"常务委员会主任或者主任委托副主任", none, none, .convene, "召集", "主任办公会议"⟩
theorem rule_3f6593e7d9cb_39 (e : Evidence) (c : Claim) :
    review check_3f6593e7d9cb_39 e c = .supported ↔ supported check_3f6593e7d9cb_39 e c :=
  supported_iff check_3f6593e7d9cb_39 e c
example : tests check_3f6593e7d9cb_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十二条（节选）　根据需要，办公厅、工作委员会主任或者副主任，可以参加会议。
可选议事与提交程序
-/
def check_3f6593e7d9cb_42 : Rule := ⟨"根据需要，办公厅、工作委员会主任或者副主任，", some "根据需要", none, .convene, "参加", "会议"⟩
theorem rule_3f6593e7d9cb_42 (e : Evidence) (c : Claim) :
    review check_3f6593e7d9cb_42 e c = .supported ↔ supported check_3f6593e7d9cb_42 e c :=
  supported_iff check_3f6593e7d9cb_42 e c
example : tests check_3f6593e7d9cb_42 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第二条（节选）　根据需要，盟工作委员会主任或者副主任可以列席自治区人民代表大会常务委员会主任会议。
可选议事与提交程序
-/
def check_74bbc57e69f8_2 : Rule := ⟨"根据需要，盟工作委员会主任或者副主任", some "根据需要", none, .convene, "列席", "自治区人民代表大会常务委员会主任会议"⟩
theorem rule_74bbc57e69f8_2 (e : Evidence) (c : Claim) :
    review check_74bbc57e69f8_2 e c = .supported ↔ supported check_74bbc57e69f8_2 e c :=
  supported_iff check_74bbc57e69f8_2 e c
example : tests check_74bbc57e69f8_2 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第九条（节选）　听取和审议相关法律、行政法规、地方性法规和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会的决议、决定实施情况报告，盟行政公署及其工作部门工作报告，盟监察委员会、盟中级人民法院、自治区人民检察院盟分院报告以及其他工作报告时，可以开展专题询问工作。
可选组织及规划
-/
def check_74bbc57e69f8_9 : Rule := ⟨"听取和审议相关法律、行政法规、地方性法规和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会的决议、决定实施情况报告，盟行政公署及其工作部门工作报告，盟监察委员会、盟中级人民法院、自治区人民检察院盟分院报告以及其他工作报告时，", none, none, .organization, "开展", "专题询问工作"⟩
theorem rule_74bbc57e69f8_9 (e : Evidence) (c : Claim) :
    review check_74bbc57e69f8_9 e c = .supported ↔ supported check_74bbc57e69f8_9 e c :=
  supported_iff check_74bbc57e69f8_9 e c
example : tests check_74bbc57e69f8_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第二十二条（节选）　盟工作委员会可以根据本条例的规定制定相关具体工作程序。
可选组织及规划
-/
def check_74bbc57e69f8_22 : Rule := ⟨"盟工作委员会", none, some "根据本条例的规定", .organization, "制定", "相关具体工作程序"⟩
theorem rule_74bbc57e69f8_22 (e : Evidence) (c : Claim) :
    review check_74bbc57e69f8_22 e c = .supported ↔ supported check_74bbc57e69f8_22 e c :=
  supported_iff check_74bbc57e69f8_22 e c
example : tests check_74bbc57e69f8_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第八条（节选）　主任会议可以提出由自治区人民代表大会常务委员会会议审议的议案或者报告。
可选申请及提议
-/
def check_6adf3da2e57b_8 : Rule := ⟨"主任会议", none, none, .request, "提出", "由自治区人民代表大会常务委员会会议审议的议案或者报告"⟩
theorem rule_6adf3da2e57b_8 (e : Evidence) (c : Claim) :
    review check_6adf3da2e57b_8 e c = .supported ↔ supported check_6adf3da2e57b_8 e c :=
  supported_iff check_6adf3da2e57b_8 e c
example : tests check_6adf3da2e57b_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十条（节选）　根据会议议程，可以邀请在自治区的全国人民代表大会代表和自治区人民代表大会代表列席会议。
可选委托、授权及邀请
-/
def check_b034799a37f9_10 : Rule := ⟨"根据会议议程，", none, none, .entrust, "邀请", "在自治区的全国人民代表大会代表和自治区人民代表大会代表列席会议"⟩
theorem rule_b034799a37f9_10 (e : Evidence) (c : Claim) :
    review check_b034799a37f9_10 e c = .supported ↔ supported check_b034799a37f9_10 e c :=
  supported_iff check_b034799a37f9_10 e c
example : tests check_b034799a37f9_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第九条（节选）　常务委员会主任会议认为必要时，可以决定在常务委员会审议有关报告时开展专题询问。
可选决策程序
-/
def check_84ac6b8d23b8_9 : Rule := ⟨"常务委员会主任会议认为必要时，", none, none, .decision, "决定", "在常务委员会审议有关报告时开展专题询问"⟩
theorem rule_84ac6b8d23b8_9 (e : Evidence) (c : Claim) :
    review check_84ac6b8d23b8_9 e c = .supported ↔ supported check_84ac6b8d23b8_9 e c :=
  supported_iff check_84ac6b8d23b8_9 e c
example : tests check_84ac6b8d23b8_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十九条（节选）　主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_f3c0ede61e6b_19 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_f3c0ede61e6b_19 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_19 e c = .supported ↔ supported check_f3c0ede61e6b_19 e c :=
  supported_iff check_f3c0ede61e6b_19 e c
example : tests check_f3c0ede61e6b_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十三条（节选）　自治区选举产生的全国人民代表大会代表，可以列席自治区人民代表大会会议；
可选议事与提交程序
-/
def check_f3c0ede61e6b_23 : Rule := ⟨"自治区选举产生的全国人民代表大会代表，", none, none, .convene, "列席", "自治区人民代表大会会议"⟩
theorem rule_f3c0ede61e6b_23 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_23 e c = .supported ↔ supported check_f3c0ede61e6b_23 e c :=
  supported_iff check_f3c0ede61e6b_23 e c
example : tests check_f3c0ede61e6b_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十六条（节选）　自治区人民代表大会在必要的时候，由主席团决定，可以举行秘密会议。
可选议事与提交程序
-/
def check_f3c0ede61e6b_26 : Rule := ⟨"自治区人民代表大会在必要的时候，由主席团决定，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_f3c0ede61e6b_26 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_26 e c = .supported ↔ supported check_f3c0ede61e6b_26 e c :=
  supported_iff check_f3c0ede61e6b_26 e c
example : tests check_f3c0ede61e6b_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十六条（节选）　自治区人民代表大会举行会议的时候，一个代表团或者十人以上代表联名，可以提出对自治区人民政府和它所属各工作部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
可选申请及提议
-/
def check_f3c0ede61e6b_56 : Rule := ⟨"自治区人民代表大会举行会议的时候，一个代表团或者十人以上代表联名，", none, none, .request, "提出", "对自治区人民政府和它所属各工作部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案"⟩
theorem rule_f3c0ede61e6b_56 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_56 e c = .supported ↔ supported check_f3c0ede61e6b_56 e c :=
  supported_iff check_f3c0ede61e6b_56 e c
example : tests check_f3c0ede61e6b_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十九条（节选）　对涉及重大问题的质询案，由主席团决定，可以授权自治区人民代表大会常务委员会进一步调查研究，
可选委托、授权及邀请
-/
def check_f3c0ede61e6b_59 : Rule := ⟨"对涉及重大问题的质询案，由主席团决定，", none, none, .entrust, "授权", "自治区人民代表大会常务委员会进一步调查研究"⟩
theorem rule_f3c0ede61e6b_59 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_59 e c = .supported ↔ supported check_f3c0ede61e6b_59 e c :=
  supported_iff check_f3c0ede61e6b_59 e c
example : tests check_f3c0ede61e6b_59 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十一条（节选）　一般农村牧区公路建设项目可以直接进行施工图设计，
可选办理方式
-/
def check_96b796410faf_21 : Rule := ⟨"一般农村牧区公路建设项目", none, some "直接", .method, "进行", "施工图设计"⟩
theorem rule_96b796410faf_21 (e : Evidence) (c : Claim) :
    review check_96b796410faf_21 e c = .supported ↔ supported check_96b796410faf_21 e c :=
  supported_iff check_96b796410faf_21 e c
example : tests check_96b796410faf_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十五条（节选）　农牧业机械生产者、销售者可以委托农牧业机械产品检测鉴定机构对其生产、销售的产品的质量、适用性、安全性、可靠性等做出技术评价，
可选委托、授权及邀请
-/
def check_f030eb92fbd2_15 : Rule := ⟨"农牧业机械生产者、销售者", none, none, .entrust, "委托", "农牧业机械产品检测鉴定机构对其生产、销售的产品的质量、适用性、安全性、可靠性等做出技术评价"⟩
theorem rule_f030eb92fbd2_15 (e : Evidence) (c : Claim) :
    review check_f030eb92fbd2_15 e c = .supported ↔ supported check_f030eb92fbd2_15 e c :=
  supported_iff check_f030eb92fbd2_15 e c
example : tests check_f030eb92fbd2_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十二条（节选）　必要时，可以委托依法设立的具有相关资质的机构进行调查或者检验、检测。
可选委托、授权及邀请
-/
def check_1c0ce60d7837_12 : Rule := ⟨"必要时，", some "必要时", none, .entrust, "委托", "依法设立的具有相关资质的机构进行调查或者检验、检测"⟩
theorem rule_1c0ce60d7837_12 (e : Evidence) (c : Claim) :
    review check_1c0ce60d7837_12 e c = .supported ↔ supported check_1c0ce60d7837_12 e c :=
  supported_iff check_1c0ce60d7837_12 e c
example : tests check_1c0ce60d7837_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十五条（节选）　备案审查工作机构与制定机关沟通，不能取得一致意见的，或者制定机关没有提出书面处理计划的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_db7642a8880c_35 : Rule := ⟨"备案审查工作机构与制定机关沟通，不能取得一致意见的，或者制定机关没有提出书面处理计划的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_db7642a8880c_35 (e : Evidence) (c : Claim) :
    review check_db7642a8880c_35 e c = .supported ↔ supported check_db7642a8880c_35 e c :=
  supported_iff check_db7642a8880c_35 e c
example : tests check_db7642a8880c_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十条（节选）　被征收人可以选择货币补偿，
可选办理方式
-/
def check_ffa789dfe62e_20 : Rule := ⟨"被征收人", none, none, .method, "选择", "货币补偿"⟩
theorem rule_ffa789dfe62e_20 (e : Evidence) (c : Claim) :
    review check_ffa789dfe62e_20 e c = .supported ↔ supported check_ffa789dfe62e_20 e c :=
  supported_iff check_ffa789dfe62e_20 e c
example : tests check_ffa789dfe62e_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十八条（节选）　鼓励相邻旗县（市、区）、苏木乡镇终端处置设施共建共享，人口规模较大、运输距离较远的苏木乡镇可以建设区域性终端处置设施。
可选组织及规划
-/
def check_e14b1fca1121_38 : Rule := ⟨"鼓励相邻旗县（市、区）、苏木乡镇终端处置设施共建共享，人口规模较大、运输距离较远的苏木乡镇", none, none, .organization, "建设", "区域性终端处置设施"⟩
theorem rule_e14b1fca1121_38 (e : Evidence) (c : Claim) :
    review check_e14b1fca1121_38 e c = .supported ↔ supported check_e14b1fca1121_38 e c :=
  supported_iff check_e14b1fca1121_38 e c
example : tests check_e14b1fca1121_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十五条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求，
可选办理方式
-/
def check_527de15b9cc5_25 : Rule := ⟨"代表", none, none, .method, "通过", "多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_527de15b9cc5_25 (e : Evidence) (c : Claim) :
    review check_527de15b9cc5_25 e c = .supported ↔ supported check_527de15b9cc5_25 e c :=
  supported_iff check_527de15b9cc5_25 e c
example : tests check_527de15b9cc5_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十四条（节选）　公共服务行业以规范汉字为基本服务用字，根据需要，可以同时使用规范汉字和当地通用的少数民族文字。
可选办理方式
-/
def check_8b478eeaee30_14 : Rule := ⟨"公共服务行业以规范汉字为基本服务用字，根据需要，", some "根据需要", some "同时", .method, "使用", "规范汉字和当地通用的少数民族文字"⟩
theorem rule_8b478eeaee30_14 (e : Evidence) (c : Claim) :
    review check_8b478eeaee30_14 e c = .supported ↔ supported check_8b478eeaee30_14 e c :=
  supported_iff check_8b478eeaee30_14 e c
example : tests check_8b478eeaee30_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第八条（节选）　归国华侨联合会可以依法推荐归侨代表候选人。
可选申请及提议
-/
def check_a6b2de6fe3bb_8 : Rule := ⟨"归国华侨联合会", none, some "依法", .request, "推荐", "归侨代表候选人"⟩
theorem rule_a6b2de6fe3bb_8 (e : Evidence) (c : Claim) :
    review check_a6b2de6fe3bb_8 e c = .supported ↔ supported check_a6b2de6fe3bb_8 e c :=
  supported_iff check_a6b2de6fe3bb_8 e c
example : tests check_a6b2de6fe3bb_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五十条（节选）　人数较多或者居住分散的嘎查村，可以设立嘎查村民代表会议，
可选组织及规划
-/
def check_701d4899eb57_50 : Rule := ⟨"人数较多或者居住分散的嘎查村，", none, none, .organization, "设立", "嘎查村民代表会议"⟩
theorem rule_701d4899eb57_50 (e : Evidence) (c : Claim) :
    review check_701d4899eb57_50 e c = .supported ↔ supported check_701d4899eb57_50 e c :=
  supported_iff check_701d4899eb57_50 e c
example : tests check_701d4899eb57_50 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十四条（节选）　消费者权益保护委员会在受理消费投诉过程中，发现该消费争议已由其他消费者组织或者有关行政管理部门受理或者处理的，可以终止受理。
可选决策程序
-/
def check_ea70e8b522a3_54 : Rule := ⟨"消费者权益保护委员会在受理消费投诉过程中，发现该消费争议已由其他消费者组织或者有关行政管理部门受理或者处理的，", none, none, .decision, "终止", "受理"⟩
theorem rule_ea70e8b522a3_54 (e : Evidence) (c : Claim) :
    review check_ea70e8b522a3_54 e c = .supported ↔ supported check_ea70e8b522a3_54 e c :=
  supported_iff check_ea70e8b522a3_54 e c
example : tests check_ea70e8b522a3_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第十二条（节选）　申请人可以自行申请行政复议，
可选申请及提议
-/
def check_87f5d04844de_12 : Rule := ⟨"申请人", none, some "自行", .request, "申请", "行政复议"⟩
theorem rule_87f5d04844de_12 (e : Evidence) (c : Claim) :
    review check_87f5d04844de_12 e c = .supported ↔ supported check_87f5d04844de_12 e c :=
  supported_iff check_87f5d04844de_12 e c
example : tests check_87f5d04844de_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十二条（节选）　主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，
可选决策程序
-/
def check_c1c170cfee18_12 : Rule := ⟨"主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的时间、地点、路线"⟩
theorem rule_c1c170cfee18_12 (e : Evidence) (c : Claim) :
    review check_c1c170cfee18_12 e c = .supported ↔ supported check_c1c170cfee18_12 e c :=
  supported_iff check_c1c170cfee18_12 e c
example : tests check_c1c170cfee18_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十七条（节选）　建设国家重要能源和战略资源基地，可以通过租赁、入股分红等方式使用农村牧区集体所有土地；
可选办理方式
-/
def check_ef5c8663406c_67 : Rule := ⟨"建设国家重要能源和战略资源基地，", none, none, .method, "通过", "租赁、入股分红等方式使用农村牧区集体所有土地"⟩
theorem rule_ef5c8663406c_67 (e : Evidence) (c : Claim) :
    review check_ef5c8663406c_67 e c = .supported ↔ supported check_ef5c8663406c_67 e c :=
  supported_iff check_ef5c8663406c_67 e c
example : tests check_ef5c8663406c_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第九十五条（节选）　人民检察院依法提起环境民事公益诉讼，可以提起惩罚性赔偿诉讼请求。
可选申请及提议
-/
def check_32c322bcd58d_95 : Rule := ⟨"人民检察院依法提起环境民事公益诉讼，", none, none, .request, "提起", "惩罚性赔偿诉讼请求"⟩
theorem rule_32c322bcd58d_95 (e : Evidence) (c : Claim) :
    review check_32c322bcd58d_95 e c = .supported ↔ supported check_32c322bcd58d_95 e c :=
  supported_iff check_32c322bcd58d_95 e c
example : tests check_32c322bcd58d_95 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十六条（节选）　必要的时候，常务委员会可以作出相应的决议。
可选决策程序
-/
def check_af4a7468d5b3_16 : Rule := ⟨"必要的时候，常务委员会", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_af4a7468d5b3_16 (e : Evidence) (c : Claim) :
    review check_af4a7468d5b3_16 e c = .supported ↔ supported check_af4a7468d5b3_16 e c :=
  supported_iff check_af4a7468d5b3_16 e c
example : tests check_af4a7468d5b3_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十九条（节选）　主任会议由主任主持，主任可以委托副主任主持。
可选委托、授权及邀请
-/
def check_af4a7468d5b3_39 : Rule := ⟨"主任会议由主任主持，主任", none, none, .entrust, "委托", "副主任主持"⟩
theorem rule_af4a7468d5b3_39 (e : Evidence) (c : Claim) :
    review check_af4a7468d5b3_39 e c = .supported ↔ supported check_af4a7468d5b3_39 e c :=
  supported_iff check_af4a7468d5b3_39 e c
example : tests check_af4a7468d5b3_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十一条（节选）　根据会议议题，人民代表大会专门委员会主任委员或者副主任委员和常务委员会办公室、各工作委员会主任或者副主任，可以列席主任会议。
可选议事与提交程序
-/
def check_af4a7468d5b3_41 : Rule := ⟨"根据会议议题，人民代表大会专门委员会主任委员或者副主任委员和常务委员会办公室、各工作委员会主任或者副主任，", none, none, .convene, "列席", "主任会议"⟩
theorem rule_af4a7468d5b3_41 (e : Evidence) (c : Claim) :
    review check_af4a7468d5b3_41 e c = .supported ↔ supported check_af4a7468d5b3_41 e c :=
  supported_iff check_af4a7468d5b3_41 e c
example : tests check_af4a7468d5b3_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第八条（节选）　对于会议议程草案中的有关问题，可以组织常务委员会组成人员或者常务委员会办事机构在会议举行前进行调查研究，
可选组织及规划
-/
def check_875b7914b391_8 : Rule := ⟨"对于会议议程草案中的有关问题，", none, none, .organization, "组织", "常务委员会组成人员或者常务委员会办事机构在会议举行前进行调查研究"⟩
theorem rule_875b7914b391_8 (e : Evidence) (c : Claim) :
    review check_875b7914b391_8 e c = .supported ↔ supported check_875b7914b391_8 e c :=
  supported_iff check_875b7914b391_8 e c
example : tests check_875b7914b391_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第九条（节选）　经主任会议决定，可以邀请在本行政区域内的上一级人民代表大会代表、本级人民代表大会代表和苏木、乡、民族乡、镇人民代表大会主席或者副主席，
可选委托、授权及邀请
-/
def check_875b7914b391_9 : Rule := ⟨"经主任会议决定，", some "经主任会议决定", none, .entrust, "邀请", "在本行政区域内的上一级人民代表大会代表、本级人民代表大会代表和苏木、乡、民族乡、镇人民代表大会主席或者副主席"⟩
theorem rule_875b7914b391_9 (e : Evidence) (c : Claim) :
    review check_875b7914b391_9 e c = .supported ↔ supported check_875b7914b391_9 e c :=
  supported_iff check_875b7914b391_9 e c
example : tests check_875b7914b391_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十一条（节选）　必要的时候，常务委员会可以作出相应的决议。
可选决策程序
-/
def check_875b7914b391_21 : Rule := ⟨"必要的时候，常务委员会", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_875b7914b391_21 (e : Evidence) (c : Claim) :
    review check_875b7914b391_21 e c = .supported ↔ supported check_875b7914b391_21 e c :=
  supported_iff check_875b7914b391_21 e c
example : tests check_875b7914b391_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十二条（节选）　本级人民代表大会选举产生的上一级人民代表大会代表，可以列席会议；
可选议事与提交程序
-/
def check_b0bcb7d13d80_12 : Rule := ⟨"本级人民代表大会选举产生的上一级人民代表大会代表，", none, none, .convene, "列席", "会议"⟩
theorem rule_b0bcb7d13d80_12 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_12 e c = .supported ↔ supported check_b0bcb7d13d80_12 e c :=
  supported_iff check_b0bcb7d13d80_12 e c
example : tests check_b0bcb7d13d80_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十四条（节选）　主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_b0bcb7d13d80_14 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_b0bcb7d13d80_14 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_14 e c = .supported ↔ supported check_b0bcb7d13d80_14 e c :=
  supported_iff check_b0bcb7d13d80_14 e c
example : tests check_b0bcb7d13d80_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十五条（节选）　旗县级人民代表大会举行会议的时候，代表十人以上联名，可以提出对本级人民政府和它所属各工作部门、监察委员会、人民法院、人民检察院的质询案。
可选申请及提议
-/
def check_b0bcb7d13d80_45 : Rule := ⟨"旗县级人民代表大会举行会议的时候，代表十人以上联名，", none, none, .request, "提出", "对本级人民政府和它所属各工作部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_b0bcb7d13d80_45 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_45 e c = .supported ↔ supported check_b0bcb7d13d80_45 e c :=
  supported_iff check_b0bcb7d13d80_45 e c
example : tests check_b0bcb7d13d80_45 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十六条（节选）　旗县级以上人民政府可以定期委托第三方机构开展无障碍环境建设评估，
可选委托、授权及邀请
-/
def check_98fb0441b9e6_36 : Rule := ⟨"旗县级以上人民政府", none, some "定期", .entrust, "委托", "第三方机构开展无障碍环境建设评估"⟩
theorem rule_98fb0441b9e6_36 (e : Evidence) (c : Claim) :
    review check_98fb0441b9e6_36 e c = .supported ↔ supported check_98fb0441b9e6_36 e c :=
  supported_iff check_98fb0441b9e6_36 e c
example : tests check_98fb0441b9e6_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十九条（节选）　档案馆可以根据需要按照国家有关规定采用电台、电视台、新媒体平台、报纸、刊物、图书以及声像、电子出版物等载体，
可选办理方式
-/
def check_83290b3f8b79_39 : Rule := ⟨"档案馆", none, some "根据需要按照国家有关规定", .method, "采用", "电台、电视台、新媒体平台、报纸、刊物、图书以及声像、电子出版物等载体"⟩
theorem rule_83290b3f8b79_39 (e : Evidence) (c : Claim) :
    review check_83290b3f8b79_39 e c = .supported ↔ supported check_83290b3f8b79_39 e c :=
  supported_iff check_83290b3f8b79_39 e c
example : tests check_83290b3f8b79_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十一条（节选）　必要时，旗县级以上人民政府可以发布命令，
可选办理方式
-/
def check_462d6246078b_31 : Rule := ⟨"必要时，旗县级以上人民政府", some "必要时", none, .method, "发布", "命令"⟩
theorem rule_462d6246078b_31 (e : Evidence) (c : Claim) :
    review check_462d6246078b_31 e c = .supported ↔ supported check_462d6246078b_31 e c :=
  supported_iff check_462d6246078b_31 e c
example : tests check_462d6246078b_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十五条（节选）　消防车在执行灭火救援任务时优先通行，必要时可以实行交通管制。
可选办理方式
-/
def check_f1006d1b24f5_55 : Rule := ⟨"消防车在执行灭火救援任务时优先通行，必要时", some "必要时", none, .method, "实行", "交通管制"⟩
theorem rule_f1006d1b24f5_55 (e : Evidence) (c : Claim) :
    review check_f1006d1b24f5_55 e c = .supported ↔ supported check_f1006d1b24f5_55 e c :=
  supported_iff check_f1006d1b24f5_55 e c
example : tests check_f1006d1b24f5_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十条（节选）　物业服务人根据业主大会决定或者物业服务合同约定，可以利用物业管理区域内共用部位、共用设施设备进行经营，
可选办理方式
-/
def check_3a4804a65aff_70 : Rule := ⟨"物业服务人根据业主大会决定或者物业服务合同约定，", none, none, .method, "利用", "物业管理区域内共用部位、共用设施设备进行经营"⟩
theorem rule_3a4804a65aff_70 (e : Evidence) (c : Claim) :
    review check_3a4804a65aff_70 e c = .supported ↔ supported check_3a4804a65aff_70 e c :=
  supported_iff check_3a4804a65aff_70 e c
example : tests check_3a4804a65aff_70 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第四条（节选）　旗县级以上人民政府根据需要可以成立电力设施保护领导组织，
可选组织及规划
-/
def check_cf1ce8b61574_4 : Rule := ⟨"旗县级以上人民政府根据需要", none, none, .organization, "成立", "电力设施保护领导组织"⟩
theorem rule_cf1ce8b61574_4 (e : Evidence) (c : Claim) :
    review check_cf1ce8b61574_4 e c = .supported ↔ supported check_cf1ce8b61574_4 e c :=
  supported_iff check_cf1ce8b61574_4 e c
example : tests check_cf1ce8b61574_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三十一条（节选）　行政机关对符合法定条件的争议事项，可以依法进行调解；
可选办理方式
-/
def check_e2f459ca545e_31 : Rule := ⟨"行政机关对符合法定条件的争议事项，", none, some "依法", .method, "进行", "调解"⟩
theorem rule_e2f459ca545e_31 (e : Evidence) (c : Claim) :
    review check_e2f459ca545e_31 e c = .supported ↔ supported check_e2f459ca545e_31 e c :=
  supported_iff check_e2f459ca545e_31 e c
example : tests check_e2f459ca545e_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二十七条（节选）　矿业权人可以依法通过划拨、出让、租赁、作价出资等方式使用国有土地，
可选办理方式
-/
def check_4b2c6d067d90_27 : Rule := ⟨"矿业权人", none, some "依法", .method, "通过", "划拨、出让、租赁、作价出资等方式使用国有土地"⟩
theorem rule_4b2c6d067d90_27 (e : Evidence) (c : Claim) :
    review check_4b2c6d067d90_27 e c = .supported ↔ supported check_4b2c6d067d90_27 e c :=
  supported_iff check_4b2c6d067d90_27 e c
example : tests check_4b2c6d067d90_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第五条（节选）　科学技术工作者集中的高等学校、科研院所、医院、企业、园区和具备条件的苏木乡镇(街道)、嘎查村(社区)等可以根据需要建立科协基层组织。
可选组织及规划
-/
def check_f5fc88e3f300_5 : Rule := ⟨"科学技术工作者集中的高等学校、科研院所、医院、企业、园区和具备条件的苏木乡镇(街道)、嘎查村(社区)等", none, some "根据需要", .organization, "建立", "科协基层组织"⟩
theorem rule_f5fc88e3f300_5 (e : Evidence) (c : Claim) :
    review check_f5fc88e3f300_5 e c = .supported ↔ supported check_f5fc88e3f300_5 e c :=
  supported_iff check_f5fc88e3f300_5 e c
example : tests check_f5fc88e3f300_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十条（节选）　其他有关部门和团体的负责人，经主席团决定，可以列席会议。
可选议事与提交程序
-/
def check_5f6b287f57d4_10 : Rule := ⟨"其他有关部门和团体的负责人，经主席团决定，", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_5f6b287f57d4_10 (e : Evidence) (c : Claim) :
    review check_5f6b287f57d4_10 e c = .supported ↔ supported check_5f6b287f57d4_10 e c :=
  supported_iff check_5f6b287f57d4_10 e c
example : tests check_5f6b287f57d4_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十七条（节选）　因抢险救灾等急需使用草原的建设项目，依据土地管理法律、法规的有关规定，可以先行使用草原。
可选办理方式
-/
def check_0a9b6a3c3d84_37 : Rule := ⟨"因抢险救灾等急需使用草原的建设项目，依据土地管理法律、法规的有关规定，", none, some "先行", .method, "使用", "草原"⟩
theorem rule_0a9b6a3c3d84_37 (e : Evidence) (c : Claim) :
    review check_0a9b6a3c3d84_37 e c = .supported ↔ supported check_0a9b6a3c3d84_37 e c :=
  supported_iff check_0a9b6a3c3d84_37 e c
example : tests check_0a9b6a3c3d84_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十二条（节选）　专项调查组可以邀请有关专家、公民代表参加。
可选委托、授权及邀请
-/
def check_b978bc9677f3_22 : Rule := ⟨"专项调查组", none, none, .entrust, "邀请", "有关专家、公民代表参加"⟩
theorem rule_b978bc9677f3_22 (e : Evidence) (c : Claim) :
    review check_b978bc9677f3_22 e c = .supported ↔ supported check_b978bc9677f3_22 e c :=
  supported_iff check_b978bc9677f3_22 e c
example : tests check_b978bc9677f3_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十一条（节选）　烈士家属可以享受有关烈属抚恤规定的待遇。
可选办理方式
-/
def check_3e34661575be_11 : Rule := ⟨"烈士家属", none, none, .method, "享受", "有关烈属抚恤规定的待遇"⟩
theorem rule_3e34661575be_11 (e : Evidence) (c : Claim) :
    review check_3e34661575be_11 e c = .supported ↔ supported check_3e34661575be_11 e c :=
  supported_iff check_3e34661575be_11 e c
example : tests check_3e34661575be_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二十一条（节选）　已经发布地震短期预报的地区，发现明显临震异常，在紧急情况下，当地盟行政公署、设区的市人民政府、旗县级人民政府可以发布四十八小时临震预报，
可选办理方式
-/
def check_92768b507d8b_21 : Rule := ⟨"已经发布地震短期预报的地区，发现明显临震异常，在紧急情况下，当地盟行政公署、设区的市人民政府、旗县级人民政府", none, none, .method, "发布", "四十八小时临震预报"⟩
theorem rule_92768b507d8b_21 (e : Evidence) (c : Claim) :
    review check_92768b507d8b_21 e c = .supported ↔ supported check_92768b507d8b_21 e c :=
  supported_iff check_92768b507d8b_21 e c
example : tests check_92768b507d8b_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三十八条（节选）　对非物质文化遗产资源丰富、代表性项目相对集中、形式和内涵保持相对完整、自然环境和人文环境比较好的特定区域，当地旗县级以上人民政府文化主管部门可以制定专项保护规划，
可选组织及规划
-/
def check_6aff1fe5dfaf_38 : Rule := ⟨"对非物质文化遗产资源丰富、代表性项目相对集中、形式和内涵保持相对完整、自然环境和人文环境比较好的特定区域，当地旗县级以上人民政府文化主管部门", none, none, .organization, "制定", "专项保护规划"⟩
theorem rule_6aff1fe5dfaf_38 (e : Evidence) (c : Claim) :
    review check_6aff1fe5dfaf_38 e c = .supported ↔ supported check_6aff1fe5dfaf_38 e c :=
  supported_iff check_6aff1fe5dfaf_38 e c
example : tests check_6aff1fe5dfaf_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十四条（节选）　苏木乡级人民代表大会举行会议期间，可以设立由本级人民代表大会代表组成的财政预算审查委员会，
可选组织及规划
-/
def check_2d1d29bf5950_24 : Rule := ⟨"苏木乡级人民代表大会举行会议期间，", none, none, .organization, "设立", "由本级人民代表大会代表组成的财政预算审查委员会"⟩
theorem rule_2d1d29bf5950_24 (e : Evidence) (c : Claim) :
    review check_2d1d29bf5950_24 e c = .supported ↔ supported check_2d1d29bf5950_24 e c :=
  supported_iff check_2d1d29bf5950_24 e c
example : tests check_2d1d29bf5950_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十八条（节选）　旗县级以上人民代表大会常务委员会监督预算执行时，可以要求本级人民政府对重点支出和重大投资项目进行审计或者专项审计调查，
可选申请及提议
-/
def check_2d1d29bf5950_28 : Rule := ⟨"旗县级以上人民代表大会常务委员会监督预算执行时，", none, none, .request, "要求", "本级人民政府对重点支出和重大投资项目进行审计或者专项审计调查"⟩
theorem rule_2d1d29bf5950_28 (e : Evidence) (c : Claim) :
    review check_2d1d29bf5950_28 e c = .supported ↔ supported check_2d1d29bf5950_28 e c :=
  supported_iff check_2d1d29bf5950_28 e c
example : tests check_2d1d29bf5950_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第九条（节选）　电力用户可以要求供电企业对用电计量装置进行检定。
可选申请及提议
-/
def check_e2c2f9f0e4c1_9 : Rule := ⟨"电力用户", none, none, .request, "要求", "供电企业对用电计量装置进行检定"⟩
theorem rule_e2c2f9f0e4c1_9 (e : Evidence) (c : Claim) :
    review check_e2c2f9f0e4c1_9 e c = .supported ↔ supported check_e2c2f9f0e4c1_9 e c :=
  supported_iff check_e2c2f9f0e4c1_9 e c
example : tests check_e2c2f9f0e4c1_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四十一条（节选）　因处置突发事件、抢险救援和缓解收费道口拥堵，确需快速疏导、分流车辆的，自治区人民政府交通运输主管部门可以决定临时免费放行车辆。
可选决策程序
-/
def check_3e52f676acb8_41 : Rule := ⟨"因处置突发事件、抢险救援和缓解收费道口拥堵，确需快速疏导、分流车辆的，自治区人民政府交通运输主管部门", none, none, .decision, "决定", "临时免费放行车辆"⟩
theorem rule_3e52f676acb8_41 (e : Evidence) (c : Claim) :
    review check_3e52f676acb8_41 e c = .supported ↔ supported check_3e52f676acb8_41 e c :=
  supported_iff check_3e52f676acb8_41 e c
example : tests check_3e52f676acb8_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第四十四条（节选）　对破坏黑土地资源和生态环境等损害社会公共利益的行为，国家规定的机关或者法律规定的组织可以依照有关法律规定提起公益诉讼。
可选申请及提议
-/
def check_25dcaf5699e7_44 : Rule := ⟨"对破坏黑土地资源和生态环境等损害社会公共利益的行为，国家规定的机关或者法律规定的组织", none, some "依照有关法律规定", .request, "提起", "公益诉讼"⟩
theorem rule_25dcaf5699e7_44 (e : Evidence) (c : Claim) :
    review check_25dcaf5699e7_44 e c = .supported ↔ supported check_25dcaf5699e7_44 e c :=
  supported_iff check_25dcaf5699e7_44 e c
example : tests check_25dcaf5699e7_44 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
