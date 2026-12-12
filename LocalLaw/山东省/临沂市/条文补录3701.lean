import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十四条（节选）　对诉求人提出的诉求，市热线工作机构能够准确答复的，应当直接在线答复；
条件履责分支核对
-/
def check_40881c0ebe39_14 : Rule := ⟨"对诉求人提出的诉求，市热线工作机构能够准确答复的", .caseFact, "", .duty, "直接在线答复"⟩
theorem rule_40881c0ebe39_14 (e : Evidence) :
    favorable (review check_40881c0ebe39_14 e) ↔ supported check_40881c0ebe39_14 e :=
  review_iff check_40881c0ebe39_14 e
example : tests check_40881c0ebe39_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十九条（节选）　对不符合法律、法规、规章、政策规定以及违反社会公序良俗等的诉求，承办单位已经明确解释说明但诉求人仍不满意的，应当向市热线工作机构提供证明材料并经审核后终止办理。
条件履责分支核对
-/
def check_40881c0ebe39_19 : Rule := ⟨"对不符合法律、法规、规章、政策规定以及违反社会公序良俗等的诉求，承办单位已经明确解释说明但诉求人仍不满意的", .caseFact, "", .duty, "向市热线工作机构提供证明材料并经审核后终止办理"⟩
theorem rule_40881c0ebe39_19 (e : Evidence) :
    favorable (review check_40881c0ebe39_19 e) ↔ supported check_40881c0ebe39_19 e :=
  review_iff check_40881c0ebe39_19 e
example : tests check_40881c0ebe39_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十四条（节选）　承办单位及其工作人员在诉求办理过程中存在推诿扯皮、弄虚作假、不作为、乱作为、工作作风粗暴、服务质量差等情形，造成不良影响或者严重后果的，市、县（区）热线工作机构应当按程序将相关问题线索移交同级纪委监委依法依纪进行监督和处理。
条件履责分支核对
-/
def check_40881c0ebe39_34 : Rule := ⟨"承办单位及其工作人员在诉求办理过程中存在推诿扯皮、弄虚作假、不作为、乱作为、工作作风粗暴、服务质量差等情形，造成不良影响或者严重后果的", .caseFact, "市、县（区）热线工作机构", .duty, "按程序将相关问题线索移交同级纪委监委依法依纪进行监督和处理"⟩
theorem rule_40881c0ebe39_34 (e : Evidence) :
    favorable (review check_40881c0ebe39_34 e) ↔ supported check_40881c0ebe39_34 e :=
  review_iff check_40881c0ebe39_34 e
example : tests check_40881c0ebe39_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十八条（节选）　供热设施具备分户控制条件，用户要求暂停供热的，供热企业可以对其供热管道进行隔断处理，隔断和恢复费用由供热企业承担。
条件授权分支核对
-/
def check_48a761f06ac4_28 : Rule := ⟨"供热设施具备分户控制条件，用户要求暂停供热的", .caseFact, "供热企业", .permission, "对其供热管道进行隔断处理，隔断和恢复费用由供热企业承担"⟩
theorem rule_48a761f06ac4_28 (e : Evidence) :
    favorable (review check_48a761f06ac4_28 e) ↔ supported check_48a761f06ac4_28 e :=
  review_iff check_48a761f06ac4_28 e
example : tests check_48a761f06ac4_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十四条（节选）　县（区）人民政府民政部门将社区养老服务设施委托养老服务组织运营的，应当与养老服务组织签订委托协议，明确双方的权利义务，加强对其运营的监督管理。
条件履责分支核对
-/
def check_dfa819ccc36d_34 : Rule := ⟨"县（区）人民政府民政部门将社区养老服务设施委托养老服务组织运营的", .caseFact, "", .duty, "与养老服务组织签订委托协议，明确双方的权利义务，加强对其运营的监督管理"⟩
theorem rule_dfa819ccc36d_34 (e : Evidence) :
    favorable (review check_dfa819ccc36d_34 e) ↔ supported check_dfa819ccc36d_34 e :=
  review_iff check_dfa819ccc36d_34 e
example : tests check_dfa819ccc36d_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十五条（节选）　养老服务组织在利用社区养老服务设施开展养老服务过程中，违反法律、法规规定和协议约定，符合协议解除条件的，县（区）人民政府民政部门应当依法及时解除委托协议，收回相关设施。
条件履责分支核对
-/
def check_dfa819ccc36d_35 : Rule := ⟨"养老服务组织在利用社区养老服务设施开展养老服务过程中，违反法律、法规规定和协议约定，符合协议解除条件的", .caseFact, "县（区）人民政府民政部门", .duty, "依法及时解除委托协议，收回相关设施"⟩
theorem rule_dfa819ccc36d_35 (e : Evidence) :
    favorable (review check_dfa819ccc36d_35 e) ↔ supported check_dfa819ccc36d_35 e :=
  review_iff check_dfa819ccc36d_35 e
example : tests check_dfa819ccc36d_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决；
条件授权分支核对
-/
def check_a839ff582847_25 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_a839ff582847_25 (e : Evidence) :
    favorable (review check_a839ff582847_25 e) ↔ supported check_a839ff582847_25 e :=
  review_iff check_a839ff582847_25 e
example : tests check_a839ff582847_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第三十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a839ff582847_34 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a839ff582847_34 (e : Evidence) :
    favorable (review check_a839ff582847_34 e) ↔ supported check_a839ff582847_34 e :=
  review_iff check_a839ff582847_34 e
example : tests check_a839ff582847_34 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十条（节选）　修改乡规划、村庄规划的，应当依照本条例第十一条规定的审批程序报批。
条件履责分支核对
-/
def check_d85671a16a8c_20 : Rule := ⟨"修改乡规划、村庄规划的", .caseFact, "", .duty, "依照本条例第十一条规定的审批程序报批"⟩
theorem rule_d85671a16a8c_20 (e : Evidence) :
    favorable (review check_d85671a16a8c_20 e) ↔ supported check_d85671a16a8c_20 e :=
  review_iff check_d85671a16a8c_20 e
example : tests check_d85671a16a8c_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三十一条（节选）　举办文化、体育、公益、商业等活动的，举办单位应当设置环境卫生设施，在活动结束后及时清除临时设施和废弃物。
条件履责分支核对
-/
def check_0321c164980a_31 : Rule := ⟨"举办文化、体育、公益、商业等活动的", .caseFact, "举办单位", .duty, "设置环境卫生设施，在活动结束后及时清除临时设施和废弃物"⟩
theorem rule_0321c164980a_31 (e : Evidence) :
    favorable (review check_0321c164980a_31 e) ↔ supported check_0321c164980a_31 e :=
  review_iff check_0321c164980a_31 e
example : tests check_0321c164980a_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十四条（节选）　婚姻登记机关在办理结婚登记时，应当发放婚事新办倡议书，对结婚当事人进行移风易俗政策宣传。
当时履责分支核对
-/
def check_5697bfb4a235_14 : Rule := ⟨"婚姻登记机关在办理结婚登记时", .atEvent, "", .duty, "发放婚事新办倡议书，对结婚当事人进行移风易俗政策宣传"⟩
theorem rule_5697bfb4a235_14 (e : Evidence) :
    favorable (review check_5697bfb4a235_14 e) ↔ supported check_5697bfb4a235_14 e :=
  review_iff check_5697bfb4a235_14 e
example : tests check_5697bfb4a235_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十二条（节选）　因场地条件、项目类型等因素制约而不能完全遵循海绵城市建设技术标准和规范的建设项目，经市、县（区）住房城乡建设部门组织专家论证后，可以适当降低海绵城市建设相关要求。
事后授权分支核对
-/
def check_8e079a8d6a6a_22 : Rule := ⟨"因场地条件、项目类型等因素制约而不能完全遵循海绵城市建设技术标准和规范的建设项目，经市、县（区）住房城乡建设部门组织专家论证后", .after, "", .permission, "适当降低海绵城市建设相关要求"⟩
theorem rule_8e079a8d6a6a_22 (e : Evidence) :
    favorable (review check_8e079a8d6a6a_22 e) ↔ supported check_8e079a8d6a6a_22 e :=
  review_iff check_8e079a8d6a6a_22 e
example : tests check_8e079a8d6a6a_22 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
