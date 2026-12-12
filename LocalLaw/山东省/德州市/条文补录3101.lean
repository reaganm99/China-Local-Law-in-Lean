import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十八条（节选）　市、县（市、区）人民政府可以根据气象情况决定提前供热或者延期停热时间，
可选决策程序
-/
def check_43aa2e61ea56_18 : Rule := ⟨"市、县（市、区）人民政府", none, some "根据气象情况", .decision, "决定", "提前供热或者延期停热时间"⟩
theorem rule_43aa2e61ea56_18 (e : Evidence) (c : Claim) :
    review check_43aa2e61ea56_18 e c = .supported ↔ supported check_43aa2e61ea56_18 e c :=
  supported_iff check_43aa2e61ea56_18 e c
example : tests check_43aa2e61ea56_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四十五条（节选）　供用热双方发生供热争议的，可以协商解决，
可选办理方式
-/
def check_43aa2e61ea56_45 : Rule := ⟨"供用热双方发生供热争议的，", none, none, .method, "协商", "解决"⟩
theorem rule_43aa2e61ea56_45 (e : Evidence) (c : Claim) :
    review check_43aa2e61ea56_45 e c = .supported ↔ supported check_43aa2e61ea56_45 e c :=
  supported_iff check_43aa2e61ea56_45 e c
example : tests check_43aa2e61ea56_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第五十一条（节选）　供热企业供热能力不能满足其供热范围内热负荷或者供热企业提出申请的，供热主管部门可以报请同级人民政府调整其供热范围，
可选申请及提议
-/
def check_43aa2e61ea56_51 : Rule := ⟨"供热企业供热能力不能满足其供热范围内热负荷或者供热企业提出申请的，供热主管部门", none, none, .request, "报请", "同级人民政府调整其供热范围"⟩
theorem rule_43aa2e61ea56_51 (e : Evidence) (c : Claim) :
    review check_43aa2e61ea56_51 e c = .supported ↔ supported check_43aa2e61ea56_51 e c :=
  supported_iff check_43aa2e61ea56_51 e c
example : tests check_43aa2e61ea56_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十条（节选）　有条件的可以举办职工运动会。
可选组织及规划
-/
def check_01a8c92a13f5_30 : Rule := ⟨"有条件的", none, none, .organization, "举办", "职工运动会"⟩
theorem rule_01a8c92a13f5_30 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_30 e c = .supported ↔ supported check_01a8c92a13f5_30 e c :=
  supported_iff check_01a8c92a13f5_30 e c
example : tests check_01a8c92a13f5_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十四条（节选）　市、县（市、区）人民政府对免费或者低收费向公众开放的公共体育场地设施、学校体育场地设施和社会体育设施，可以通过政府购买服务、补贴等形式给予支持。
可选办理方式
-/
def check_01a8c92a13f5_34 : Rule := ⟨"市、县（市、区）人民政府对免费或者低收费向公众开放的公共体育场地设施、学校体育场地设施和社会体育设施，", none, none, .method, "通过", "政府购买服务、补贴等形式给予支持"⟩
theorem rule_01a8c92a13f5_34 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_34 e c = .supported ↔ supported check_01a8c92a13f5_34 e c :=
  supported_iff check_01a8c92a13f5_34 e c
example : tests check_01a8c92a13f5_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十四条（节选）　非营利性养老服务设施建设用地，可以依法使用国有划拨土地和农村集体土地；
可选办理方式
-/
def check_ea2533851d58_54 : Rule := ⟨"非营利性养老服务设施建设用地，", none, some "依法", .method, "使用", "国有划拨土地和农村集体土地"⟩
theorem rule_ea2533851d58_54 (e : Evidence) (c : Claim) :
    review check_ea2533851d58_54 e c = .supported ↔ supported check_ea2533851d58_54 e c :=
  supported_iff check_ea2533851d58_54 e c
example : tests check_ea2533851d58_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_36473c9b213a_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_36473c9b213a_21 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_21 e c = .supported ↔ supported check_36473c9b213a_21 e c :=
  supported_iff check_36473c9b213a_21 e c
example : tests check_36473c9b213a_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_36473c9b213a_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_36473c9b213a_26 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_26 e c = .supported ↔ supported check_36473c9b213a_26 e c :=
  supported_iff check_36473c9b213a_26 e c
example : tests check_36473c9b213a_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_36473c9b213a_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_36473c9b213a_28 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_28 e c = .supported ↔ supported check_36473c9b213a_28 e c :=
  supported_iff check_36473c9b213a_28 e c
example : tests check_36473c9b213a_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十四条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_36473c9b213a_34 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_36473c9b213a_34 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_34 e c = .supported ↔ supported check_36473c9b213a_34 e c :=
  supported_iff check_36473c9b213a_34 e c
example : tests check_36473c9b213a_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_36473c9b213a_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_36473c9b213a_47 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_47 e c = .supported ↔ supported check_36473c9b213a_47 e c :=
  supported_iff check_36473c9b213a_47 e c
example : tests check_36473c9b213a_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四十九条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_36473c9b213a_49 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_36473c9b213a_49 (e : Evidence) (c : Claim) :
    review check_36473c9b213a_49 e c = .supported ↔ supported check_36473c9b213a_49 e c :=
  supported_iff check_36473c9b213a_49 e c
example : tests check_36473c9b213a_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第七条（节选）　鼓励、引导单位和个人通过认建认养、捐资捐物、志愿服务等方式参与城市绿化工作，认建认养、捐资捐物的单位或者个人可以享有绿地、树木一定期限的冠名权。
可选办理方式
-/
def check_fc2b1d646032_7 : Rule := ⟨"鼓励、引导单位和个人通过认建认养、捐资捐物、志愿服务等方式参与城市绿化工作，认建认养、捐资捐物的单位或者个人", none, none, .method, "享有", "绿地、树木一定期限的冠名权"⟩
theorem rule_fc2b1d646032_7 (e : Evidence) (c : Claim) :
    review check_fc2b1d646032_7 e c = .supported ↔ supported check_fc2b1d646032_7 e c :=
  supported_iff check_fc2b1d646032_7 e c
example : tests check_fc2b1d646032_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十二条（节选）　任何单位和个人发现与大运河相关的文化遗产，可以提出列入保护名录建议，
可选申请及提议
-/
def check_c277aa3a10cc_12 : Rule := ⟨"任何单位和个人发现与大运河相关的文化遗产，", none, none, .request, "提出", "列入保护名录建议"⟩
theorem rule_c277aa3a10cc_12 (e : Evidence) (c : Claim) :
    review check_c277aa3a10cc_12 e c = .supported ↔ supported check_c277aa3a10cc_12 e c :=
  supported_iff check_c277aa3a10cc_12 e c
example : tests check_c277aa3a10cc_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十五条（节选）　对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_c277aa3a10cc_35 : Rule := ⟨"对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_c277aa3a10cc_35 (e : Evidence) (c : Claim) :
    review check_c277aa3a10cc_35 e c = .supported ↔ supported check_c277aa3a10cc_35 e c :=
  supported_iff check_c277aa3a10cc_35 e c
example : tests check_c277aa3a10cc_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
