import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_77da23ff9927_56 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_77da23ff9927_56 (e : Evidence) :
    favorable (review check_77da23ff9927_56 e) ↔ supported check_77da23ff9927_56 e :=
  review_iff check_77da23ff9927_56 e
example : tests check_77da23ff9927_56 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十三条（节选）　国有土地上房屋征收决定、集体土地征收决定、拒不交回集体土地使用权的处理决定已经生效，且补偿费用已足额支付或者已足额公证提存的，市人民政府或者镇人民政府应当书面嘱托不动产登记机构办理原不动产权权利注销或者变更登记。
条件履责分支核对
-/
def check_6f9e7ad19338_23 : Rule := ⟨"国有土地上房屋征收决定、集体土地征收决定、拒不交回集体土地使用权的处理决定已经生效，且补偿费用已足额支付或者已足额公证提存的", .caseFact, "市人民政府或者镇人民政府", .duty, "书面嘱托不动产登记机构办理原不动产权权利注销或者变更登记"⟩
theorem rule_6f9e7ad19338_23 (e : Evidence) :
    favorable (review check_6f9e7ad19338_23 e) ↔ supported check_6f9e7ad19338_23 e :=
  review_iff check_6f9e7ad19338_23 e
example : tests check_6f9e7ad19338_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十九条（节选）　已批未建的，镇人民政府应当与村民积极协商，妥善解决村民居住问题。
条件履责分支核对
-/
def check_6f9e7ad19338_29 : Rule := ⟨"已批未建的", .caseFact, "镇人民政府", .duty, "与村民积极协商，妥善解决村民居住问题"⟩
theorem rule_6f9e7ad19338_29 (e : Evidence) :
    favorable (review check_6f9e7ad19338_29 e) ↔ supported check_6f9e7ad19338_29 e :=
  review_iff check_6f9e7ad19338_29 e
example : tests check_6f9e7ad19338_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十一条（节选）　在开展城市管理综合执法重大专项执法行动时，城市管理综合执法部门需要相关部门协助的，相关部门应当在职责范围内依法协助。
条件履责分支核对
-/
def check_ddb2befdfc25_31 : Rule := ⟨"在开展城市管理综合执法重大专项执法行动时，城市管理综合执法部门需要相关部门协助的", .caseFact, "相关部门", .duty, "在职责范围内依法协助"⟩
theorem rule_ddb2befdfc25_31 (e : Evidence) :
    favorable (review check_ddb2befdfc25_31 e) ↔ supported check_ddb2befdfc25_31 e :=
  review_iff check_ddb2befdfc25_31 e
example : tests check_ddb2befdfc25_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十五条（节选）　自然人、法人和非法人组织发现城市管理综合执法部门及其执法人员有违法执法行为或者行政不作为的，可以依法向有关部门检举、控告。
条件授权分支核对
-/
def check_ddb2befdfc25_35 : Rule := ⟨"自然人、法人和非法人组织发现城市管理综合执法部门及其执法人员有违法执法行为或者行政不作为的", .caseFact, "", .permission, "依法向有关部门检举、控告"⟩
theorem rule_ddb2befdfc25_35 (e : Evidence) :
    favorable (review check_ddb2befdfc25_35 e) ↔ supported check_ddb2befdfc25_35 e :=
  review_iff check_ddb2befdfc25_35 e
example : tests check_ddb2befdfc25_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十九条（节选）　非公共载体大型户外广告设施许可权人，在许可期限内转让设置权的，应当与受让人一起，持转让申请、户外广告设施设置许可证件、转让协议、转让双方主体资格证明等资料，向原审批部门申请办理变更登记手续。
条件履责分支核对
-/
def check_4e484efeb2e1_19 : Rule := ⟨"非公共载体大型户外广告设施许可权人，在许可期限内转让设置权的", .caseFact, "", .duty, "与受让人一起，持转让申请、户外广告设施设置许可证件、转让协议、转让双方主体资格证明等资料，向原审批部门申请办理变更登记手续"⟩
theorem rule_4e484efeb2e1_19 (e : Evidence) :
    favorable (review check_4e484efeb2e1_19 e) ↔ supported check_4e484efeb2e1_19 e :=
  review_iff check_4e484efeb2e1_19 e
example : tests check_4e484efeb2e1_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第四十八条（节选）　车位、车库不足，确需利用业主共有的道路或者其他公共场地用作停车位或者改建、重建为停车设施的，应当经业主共同决定，并依法办理相关手续，所得收益在扣除合理成本之后归全体业主共有。
条件履责分支核对
-/
def check_0c0536d35958_48 : Rule := ⟨"车位、车库不足，确需利用业主共有的道路或者其他公共场地用作停车位或者改建、重建为停车设施的", .caseFact, "", .duty, "经业主共同决定，并依法办理相关手续，所得收益在扣除合理成本之后归全体业主共有"⟩
theorem rule_0c0536d35958_48 (e : Evidence) :
    favorable (review check_0c0536d35958_48 e) ↔ supported check_0c0536d35958_48 e :=
  review_iff check_0c0536d35958_48 e
example : tests check_0c0536d35958_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第七条（节选）　市人民政府及有关部门、长安镇和黄江镇人民政府编制涉及茅洲河流域治理与保护等规划时，应当与深圳市人民政府及有关部门、相关区人民政府加强沟通协商，确保规划目标协调统一、规划措施相互衔接。
当时履责分支核对
-/
def check_5f2ea196e95c_7 : Rule := ⟨"市人民政府及有关部门、长安镇和黄江镇人民政府编制涉及茅洲河流域治理与保护等规划时", .atEvent, "", .duty, "与深圳市人民政府及有关部门、相关区人民政府加强沟通协商，确保规划目标协调统一、规划措施相互衔接"⟩
theorem rule_5f2ea196e95c_7 (e : Evidence) :
    favorable (review check_5f2ea196e95c_7 e) ↔ supported check_5f2ea196e95c_7 e :=
  review_iff check_5f2ea196e95c_7 e
example : tests check_5f2ea196e95c_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十五条（节选）　零散工业废水产生单位、零散工业废水处理单位违反本条例规定，造成生态环境损害的，应当依法承担生态环境损害赔偿责任。
条件履责分支核对
-/
def check_5075cc15ef91_35 : Rule := ⟨"零散工业废水产生单位、零散工业废水处理单位违反本条例规定，造成生态环境损害的", .caseFact, "", .duty, "依法承担生态环境损害赔偿责任"⟩
theorem rule_5075cc15ef91_35 (e : Evidence) :
    favorable (review check_5075cc15ef91_35 e) ↔ supported check_5075cc15ef91_35 e :=
  review_iff check_5075cc15ef91_35 e
example : tests check_5075cc15ef91_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
